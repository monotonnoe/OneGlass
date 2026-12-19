/*
 * OneGlass — proprietary. Copyright (c) 2026 OneGlass. All rights reserved.
 * Licensed, not sold; see the LICENSE at the repository root. No reverse
 * engineering, derivative works or redistribution, including ports or
 * adaptations to other vendor firmwares such as Transsion HiOS / XOS / itel OS.
 */
package dev.flexy.controlcenter;

import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.os.SystemClock;
import java.util.WeakHashMap;

/**
 * 3.60: the round tiles as on the iPad recording 12:02:56 (60 fps, measured frame by frame).
 *
 * Press: a 1×1 module grows to ×1.152 on a spring (response 0.18 s, ζ 0.45) and on release comes back on
 * a bouncy one (response 0.39 s, ζ 0.36: dips to ×0.955, then a small rebound); fitted to the tile width
 * (rms 0.5 px).
 *
 * State change: the glyph's color turns first (ease-out, 75 ms), then the fill: switching on it fills
 * after 30 ms over 170 ms, switching off it holds white for 95 ms and fades over 150 ms (ease-out).
 *
 * Dark mode: the glyph turns 180° (as iOS: the "on" glyph is the "off" one turned round), counterclockwise
 * when switching off, clockwise when switching on, on a spring (response 0.92 s, ζ 0.9, start speed
 * 600°/s), fitted on both flips (rms 1.6°).
 *
 * Screen recording: while it records, the dot fades to pink and back once a second (the recorded curve).
 *
 * 3.62: the state glyphs cross over without shrinking; the orientation lock turns its arrow ring and snaps
 * its lock.
 *
 * 3.63 (from the S23 recording of 3.62 next to the iPad): the tile turns on the tap, not when the system
 * reports the new state (dark mode took 0.45 s); the press glow is cut to the iPad's (36 → 86); the dark
 * mode symbol's outer band comes apart while it turns.
 *
 * 3.66: dark mode switches the system only after the tile's animation has played (0.9 s).
 *
 * The caption at the top ("Тёмный режим: выкл.") is Caption.
 */
final class TileAnim {
    private static final float GROW = 0.152f;
    private static final float PRESS_K = stiffness(0.18f);
    private static final float PRESS_Z = 0.45f;
    private static final float RELEASE_K = stiffness(0.39f);
    private static final float RELEASE_Z = 0.36f;

    private static final float GLYPH_S = 0.075f;
    private static final float ON_DELAY = 0.03f;
    private static final float ON_S = 0.17f;
    private static final float OFF_DELAY = 0.095f;
    private static final float OFF_S = 0.15f;

    private static final double ROT_W = 2.0 * Math.PI / 0.92;
    private static final double ROT_A = 0.9 * ROT_W;
    private static final double ROT_WD = ROT_W * Math.sqrt(1.0 - 0.81);
    private static final double ROT_V0 = -600.0 / 180.0;
    private static final float ROT_S = 1.6f;

    /** The dot's whitening over one second of recording, 0 red .. 1 pink (60 frames). */
    private static final float[] PULSE = {0.008f, 0.008f, 0.000f, 0.000f, 0.000f, 0.000f, 0.000f, 0.000f,
        0.006f, 0.006f, 0.006f, 0.009f, 0.023f, 0.016f, 0.026f, 0.038f, 0.045f, 0.060f, 0.069f, 0.078f,
        0.083f, 0.096f, 0.108f, 0.125f, 0.144f, 0.161f, 0.175f, 0.197f, 0.222f, 0.262f, 0.295f, 0.339f,
        0.383f, 0.418f, 0.474f, 0.541f, 0.617f, 0.705f, 0.771f, 0.837f, 0.872f, 0.906f, 0.939f, 0.973f,
        0.973f, 0.992f, 1.000f, 1.000f, 1.000f, 0.994f, 0.795f, 0.644f, 0.571f, 0.369f, 0.295f, 0.231f,
        0.160f, 0.097f, 0.070f, 0.039f};
    private static final float PULSE_WHITE = 0.46f;
    private static final float DOT_R = 6.0f;

    /**
     * The glass' own press glow, scaled for the round tiles: on the iPad a held off tile goes from 36 to 86
     * (of 255); 3.62 went from 61 to 169 on the S23 recording.
     */
    private static final float PRESS_GLOW = 0.5f;

    /** Dark mode: the system switches when the symbol's turn has played out (within 1°). */
    private static final long DEFER_MS = 900L;

    /** How long the tile shows the tapped state before it gives up on the system. */
    private static final long WANT_NS = 3000000000L;

    /** The dark mode symbol: radius in glyph units (Glyphs.controlInk 32.6 across), its thick arc from 0.86. */
    private static final float DM_R = 16.3f;
    private static final float DM_SPLIT = 0.84f;
    private static final float DM_PUSH = 0.1f;
    private static final float DM_THIN = 0.08f;
    private static final float DM_BAND_FROM = 0.08f;
    private static final float DM_BAND_S = 0.45f;

    /** The orientation lock symbol's ink box (Glyphs.controlInk) and its lock layer inside it (Glyphs' SF layer). */
    private static final float LOCK_INK_W = 36.49f;
    private static final float LOCK_INK_H = 32.59f;
    private static final float LOCK_L = 0.275f - 0.5f;
    private static final float LOCK_R = 0.64f - 0.5f;
    private static final float LOCK_T = 0.22f - 0.5f;
    private static final float LOCK_B = 0.765f - 0.5f;
    private static final float LOCK_SQUEEZE = 0.14f;
    private static final float LOCK_SQUEEZE_S = 0.3f;

    private static final class St {
        boolean on;
        long flipNs;
        long seenNs;
        float bgFrom;
        float glyphFrom;
        float rotFrom;
        float bg;
        float glyph;
        float rot;
        long tapNs;
        long onNs;
        boolean want;
        long wantNs;
        Deferred pending;
    }

    /** The tile's own action, run once its animation has played (dark mode). */
    private static final class Deferred implements Runnable {
        final ToggleModule m;
        final CCView v;
        final String part;
        final Fn.ModuleAction action;

        Deferred(ToggleModule m, CCView v, String part, Fn.ModuleAction action) {
            this.m = m;
            this.v = v;
            this.part = part;
            this.action = action;
        }

        @Override
        public void run() {
            St s = STATES.get(m);
            if (s != null && s.pending == this) {
                s.pending = null;
                // the system gets as long again to catch up, the tile keeps showing the new state meanwhile
                s.wantNs = now();
            }
            try {
                action.run(v, m, part);
            } catch (Throwable th) {
                XLog.e("tile deferred tap", th);
            }
            v.invalidate();
        }
    }

    private static final WeakHashMap<Module, St> STATES = new WeakHashMap<>();
    private static final Paint DOT = new Paint(Paint.ANTI_ALIAS_FLAG);
    private static final Path PATH = new Path();
    private static final android.os.Handler MAIN = new android.os.Handler(android.os.Looper.getMainLooper());
    private static CCView lastView;

    private TileAnim() {
    }

    private static float stiffness(float response) {
        double w = 2.0 * Math.PI / response;
        return (float) (w * w);
    }

    // ---- press

    /** CCView.placeShape, before the press is applied: the 1×1 modules' grow and springs. */
    static void press(CCView v, Module m) {
        try {
            Glass.Press p = m.press;
            if (m instanceof SliderModule) {
                // 3.64: a slider stays put under the finger (only its rubber band stretches it): the press
                // offset toward the finger moved it by up to 30 px onto the tiles around it
                p.dx.snap(0.0f);
                p.dy.snap(0.0f);
            }
            if (!Motion.legacy && m.w == 1 && m.h == 1 && v.pt() > 0.0f) {
                p.bounce = true;
                p.grow = GROW * m.bounds.height() / v.pt();
                p.glow = PRESS_GLOW;
            } else {
                if (p.bounce) {
                    // back to Glass.Press' own spring (ζ 0.5, stiffness 300)
                    p.progress.stiffness = 300.0f;
                    p.progress.damping = 0.5f;
                }
                p.bounce = false;
                p.grow = 5.0f;
                p.glow = 1.0f;
            }
        } catch (Throwable th) {
            XLog.e("tile press", th);
        }
    }

    /**
     * CCView.drawContent: the module drawn last, over all the others. The one being edited stays on top;
     * otherwise a slider that is held or stretched, else the tile pressed hardest (a pressed module grows
     * over its neighbours instead of under them).
     */
    static Module top(java.util.List<Module> list, Module cur) {
        if (cur != null || list == null) {
            return cur;
        }
        try {
            Module best = null;
            float bestK = 0.001f;
            for (int i = 0; i < list.size(); i++) {
                Module m = list.get(i);
                if (m == null) {
                    continue;
                }
                float k = m.press.progress.value;
                if (m instanceof SliderModule && (k > 0.001f || Math.abs(m.stretchY - 1.0f) > 0.0005f)) {
                    k += 2.0f;
                }
                if (k > bestK) {
                    bestK = k;
                    best = m;
                }
            }
            return best;
        } catch (Throwable th) {
            XLog.e("tile top", th);
            return null;
        }
    }

    /** Glass.Press.down: the spring toward the pressed size. */
    static void down(Glass.Press p) {
        if (p.bounce) {
            p.progress.stiffness = PRESS_K;
            p.progress.damping = PRESS_Z;
        }
    }

    /** Glass.Press.up: the bouncy way back. */
    static void up(Glass.Press p) {
        if (p.bounce) {
            p.progress.stiffness = RELEASE_K;
            p.progress.damping = RELEASE_Z;
        }
    }

    // ---- state

    /**
     * ToggleModule.onTap, after tapped(): true when the action is held back. Dark mode switches the system
     * only once the tile has played its animation (the turn of the symbol); a second tap before that
     * calls it off, so nothing changes.
     */
    static boolean defer(ToggleModule m, CCView v, String part) {
        try {
            if (Motion.legacy || !"darkmode".equals(m.glyphOff) || m.tap == null) {
                return false;
            }
            St s = st(m);
            if (s.pending != null) {
                MAIN.removeCallbacks(s.pending);
                s.pending = null;
                return true;
            }
            Deferred d = new Deferred(m, v, part, m.tap);
            s.pending = d;
            // the main looper, not the view: the panel may close before it runs
            MAIN.postDelayed(d, DEFER_MS);
            v.invalidate();
            return true;
        } catch (Throwable th) {
            XLog.e("tile defer", th);
            return false;
        }
    }

    /** ToggleModule.onTap: the next state change is the user's (it gets the caption). */
    static void tapped(ToggleModule m) {
        try {
            St s = st(m);
            s.tapNs = SystemClock.uptimeMillis() * 1000000L;
            if (!Motion.legacy && !"record.on".equals(m.glyphOn)) {
                // as on the iPad the tile turns at once; the system (dark mode takes ~0.45 s) catches up
                s.want = !s.on;
                s.wantNs = now();
            }
        } catch (Throwable th) {
            XLog.e("tile tap", th);
        }
    }

    private static St st(Module m) {
        St s = STATES.get(m);
        if (s == null) {
            s = new St();
            s.on = m.active();
            s.bg = s.glyph = s.rot = s.on ? 1.0f : 0.0f;
            s.flipNs = 0L;
            s.onNs = now();
            STATES.put(m, s);
        }
        return s;
    }

    private static long now() {
        try {
            long t = android.view.Choreographer.getInstance().getFrameTimeNanos();
            if (t > 0L) {
                return t;
            }
        } catch (Throwable th) {
            // not on a looper thread
        }
        return System.nanoTime();
    }

    private static St tick(ToggleModule m, CCView v) {
        St s = st(m);
        long t = now();
        boolean sys = m.active();
        boolean on = sys;
        if (s.wantNs != 0L) {
            if (sys == s.want || t - s.wantNs > WANT_NS) {
                s.wantNs = 0L;
            } else {
                on = s.want;
            }
        }
        // away (the panel closed, another page): no animation for what changed meanwhile
        boolean fresh = s.seenNs != 0L && t - s.seenNs < 500000000L;
        s.seenNs = t;
        if (on != s.on) {
            s.on = on;
            if (on) {
                s.onNs = t;
            }
            if (fresh) {
                s.bgFrom = s.bg;
                s.glyphFrom = s.glyph;
                s.rotFrom = s.rot;
                s.flipNs = t;
                long tap = s.tapNs;
                s.tapNs = 0L;
                if (tap != 0L && SystemClock.uptimeMillis() * 1000000L - tap < 2500000000L
                        && !"record.on".equals(m.glyphOn)) {
                    Caption.show(caption(m, on));
                }
            } else {
                s.flipNs = 0L;
            }
        }
        float target = on ? 1.0f : 0.0f;
        if (s.flipNs == 0L) {
            s.bg = s.glyph = s.rot = target;
            return s;
        }
        float e = (t - s.flipNs) / 1.0e9f;
        float g = easeOut(e / GLYPH_S);
        float b;
        if (on) {
            float x = clamp((e - ON_DELAY) / ON_S);
            b = 0.5f * x + 0.5f * x * x * (3.0f - 2.0f * x);
        } else {
            b = easeOut((e - OFF_DELAY) / OFF_S);
        }
        s.glyph = s.glyphFrom + (target - s.glyphFrom) * g;
        s.bg = s.bgFrom + (target - s.bgFrom) * b;
        float r = 1.0f;
        if (e < ROT_S) {
            double env = Math.exp(-ROT_A * e);
            r = (float) (1.0 - env * (Math.cos(ROT_WD * e) + (ROT_V0 + ROT_A) / ROT_WD * Math.sin(ROT_WD * e)));
        }
        s.rot = s.rotFrom + (target - s.rotFrom) * r;
        if (e < ROT_S) {
            v.postInvalidateOnAnimation();
        } else {
            s.flipNs = 0L;
            s.bg = s.glyph = s.rot = target;
        }
        return s;
    }

    private static String caption(ToggleModule m, boolean on) {
        String title = m.title();
        if (title == null) {
            title = "";
        }
        return Lang.t(title + ": " + (on ? "вкл." : "выкл."), title + ": " + (on ? "On" : "Off"));
    }

    /** ToggleModule.look: the fill, 0 off .. 1 on. */
    static float bg(ToggleModule m) {
        if (Motion.legacy) {
            return m.stateT;
        }
        St s = STATES.get(m);
        return s == null ? m.stateT : s.bg;
    }

    /** ToggleModule.drawContent: the glyph's (and the titles') state, 0 off .. 1 on. */
    static float glyph(ToggleModule m, CCView v) {
        if (Motion.legacy) {
            return m.stateT;
        }
        try {
            lastView = v;
            return tick(m, v).glyph;
        } catch (Throwable th) {
            XLog.e("tile state", th);
            return m.stateT;
        }
    }

    // ---- glyph

    /** ToggleModule.drawGlyph: ToggleModule.drawStates, plus the dark mode turn and the recording dot. */
    static void states(Canvas c, String off, String onGlyph, float x, float y, float size, int color,
            float alpha, float t, ToggleModule m) {
        if (Motion.legacy) {
            ToggleModule.drawStates(c, off, onGlyph, x, y, size, color, alpha, t);
            return;
        }
        try {
            if ("rotation".equals(off) && "rotation.locked".equals(onGlyph)) {
                rotationLock(c, off, onGlyph, x, y, size, color, alpha, t, m);
                return;
            }
            if ("darkmode".equals(off)) {
                darkMode(c, off, x, y, size, Style.alpha(color, alpha), m);
                return;
            }
            crossfade(c, off, onGlyph, x, y, size, color, alpha, t);
            if ("record.on".equals(onGlyph) && m.active()) {
                St s = STATES.get(m);
                if (s != null && s.bg >= 0.999f) {
                    float p = pulse((now() - s.onNs) / 1.0e9f);
                    if (p > 0.002f) {
                        DOT.setColor(Style.alpha(-1, PULSE_WHITE * p * alpha));
                        c.drawCircle(x, y, DOT_R * size, DOT);
                    }
                    CCView v = lastView;
                    if (v != null) {
                        v.postInvalidateOnAnimation();
                    }
                }
            }
        } catch (Throwable th) {
            XLog.e("tile glyph", th);
            ToggleModule.drawStates(c, off, onGlyph, x, y, size, color, alpha, t);
        }
    }

    /**
     * Dark mode: the symbol turns 180° (the "on" glyph is the "off" one turned round). While it turns, the
     * outer band comes apart as on the iPad: on the filled side it moves out and leaves a gap over the half
     * disc, on the empty side the thick arc thins down; both are back by the end of the turn.
     */
    private static void darkMode(Canvas c, String glyph, float x, float y, float size, int color, ToggleModule m) {
        St s = STATES.get(m);
        float rot = s == null ? (m.active() ? 1.0f : 0.0f) : s.rot;
        float e = s == null || s.flipNs == 0L ? -1.0f : (now() - s.flipNs) / 1.0e9f;
        float deg = 180.0f * rot;
        float b = e < 0.0f ? 0.0f : bandBump(e);
        int save = c.save();
        if (b < 0.002f) {
            c.rotate(deg, x, y);
            Glyphs.drawControl(c, glyph, x, y, size, color);
            c.restoreToCount(save);
            return;
        }
        float r = DM_R * size;
        float split = DM_SPLIT * r;
        Path path = PATH;
        // the half disc and the dot
        path.rewind();
        path.addCircle(x, y, split, Path.Direction.CW);
        c.clipPath(path);
        c.rotate(deg, x, y);
        Glyphs.drawControl(c, glyph, x, y, size, color);
        c.restoreToCount(save);
        // the band on the filled side (the glyph's own right), pushed out
        float k = 1.0f + DM_PUSH * b;
        save = c.save();
        c.rotate(deg, x, y);
        c.clipRect(x, y - 2.0f * r, x + 2.0f * r, y + 2.0f * r);
        path.rewind();
        path.addCircle(x, y, split * k, Path.Direction.CW);
        c.clipOutPath(path);
        c.scale(k, k, x, y);
        Glyphs.drawControl(c, glyph, x, y, size, color);
        c.restoreToCount(save);
        // the thick arc on the empty side, thinned
        save = c.save();
        c.rotate(deg, x, y);
        c.clipRect(x - 2.0f * r, y - 2.0f * r, x, y + 2.0f * r);
        path.rewind();
        path.addCircle(x, y, r * (DM_SPLIT + DM_THIN * b), Path.Direction.CW);
        c.clipOutPath(path);
        Glyphs.drawControl(c, glyph, x, y, size, color);
        c.restoreToCount(save);
    }

    /** 0 .. 1 .. 0: how far the outer band is apart, from the iPad (shows 0.16 s .. 0.46 s, most at 0.3 s). */
    private static float bandBump(float e) {
        float x = (e - DM_BAND_FROM) / DM_BAND_S;
        if (x <= 0.0f || x >= 1.0f) {
            return 0.0f;
        }
        float v = (float) Math.sin(Math.PI * x);
        return v * v;
    }

    /** The state glyphs cross over in place: on the iPad neither changes size when the state flips. */
    private static void crossfade(Canvas c, String off, String onGlyph, float x, float y, float size, int color,
            float alpha, float t) {
        String a = off == null ? onGlyph : off;
        String b = onGlyph == null ? a : onGlyph;
        if (b == null) {
            return;
        }
        if (b.equals(a) || t <= 0.0f || t >= 1.0f) {
            Glyphs.drawControl(c, t >= 0.5f ? b : a, x, y, size, Style.alpha(color, alpha));
            return;
        }
        Glyphs.drawControl(c, a, x, y, size, Style.alpha(color, alpha * (1.0f - t)));
        Glyphs.drawControl(c, b, x, y, size, Style.alpha(color, alpha * t));
    }

    /**
     * Orientation lock: the glyph comes apart into its two layers (the same split the symbol's colors use).
     * The arrow ring turns a full round on the dark mode spring, clockwise when it locks and back when it
     * unlocks; the lock in the middle closes (or opens) its shackle with a short squeeze.
     */
    private static void rotationLock(Canvas c, String off, String onGlyph, float x, float y, float size,
            int color, float alpha, float t, ToggleModule m) {
        St s = STATES.get(m);
        float rot = s == null ? t : s.rot;
        float e = s == null || s.flipNs == 0L ? -1.0f : (now() - s.flipNs) / 1.0e9f;
        float w = LOCK_INK_W * size;
        float h = LOCK_INK_H * size;
        float l = x + LOCK_L * w;
        float r = x + LOCK_R * w;
        float top = y + LOCK_T * h;
        float bottom = y + LOCK_B * h;
        float px = (l + r) / 2.0f;
        float py = (top + bottom) / 2.0f;
        int ring = Style.alpha(color, alpha);
        int save = c.save();
        c.clipOutRect(l, top, r, bottom);
        float deg = 360.0f * rot;
        if (deg != 0.0f && deg != 360.0f) {
            c.rotate(deg, px, py);
            c.clipOutRect(l, top, r, bottom);
        }
        Glyphs.drawControl(c, t >= 0.5f ? onGlyph : off, x, y, size, ring);
        c.restoreToCount(save);
        save = c.save();
        c.clipRect(l, top, r, bottom);
        if (e >= 0.0f && e < LOCK_SQUEEZE_S) {
            float k = 1.0f - LOCK_SQUEEZE * (float) Math.sin(Math.PI * e / LOCK_SQUEEZE_S);
            c.scale(k, k, px, bottom);
        }
        crossfade(c, off, onGlyph, x, y, size, color, alpha, t);
        c.restoreToCount(save);
    }

    private static float pulse(float t) {
        if (t < 0.0f) {
            return 0.0f;
        }
        float f = (t % 1.0f) * PULSE.length;
        int i = (int) f;
        float a = PULSE[i % PULSE.length];
        float b = PULSE[(i + 1) % PULSE.length];
        return a + (b - a) * (f - i);
    }

    private static float clamp(float x) {
        return x < 0.0f ? 0.0f : (x > 1.0f ? 1.0f : x);
    }

    private static float easeOut(float x) {
        x = clamp(x);
        return 1.0f - (1.0f - x) * (1.0f - x);
    }
}
