/*
 * OneGlass — proprietary. Copyright (c) 2026 OneGlass. All rights reserved.
 * Licensed, not sold; see the LICENSE at the repository root. No reverse
 * engineering, derivative works or redistribution, including ports or
 * adaptations to other vendor firmwares such as Transsion HiOS / XOS / itel OS.
 */
package dev.flexy.controlcenter;

import android.graphics.Canvas;
import android.graphics.Paint;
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
 * 3.62: a held tile lightens (off: 36 → 86 of 255), the state glyphs cross over without shrinking, and the
 * orientation lock turns its arrow ring and snaps its lock.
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

    private static final float PRESS_WHITE = 0.2f;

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
    }

    private static final WeakHashMap<Module, St> STATES = new WeakHashMap<>();
    private static final Paint DOT = new Paint(Paint.ANTI_ALIAS_FLAG);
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
            if (!Motion.legacy && m.w == 1 && m.h == 1 && v.pt() > 0.0f) {
                p.bounce = true;
                p.grow = GROW * m.bounds.height() / v.pt();
            } else {
                if (p.bounce) {
                    // back to Glass.Press' own spring (ζ 0.5, stiffness 300)
                    p.progress.stiffness = 300.0f;
                    p.progress.damping = 0.5f;
                }
                p.bounce = false;
                p.grow = 5.0f;
            }
        } catch (Throwable th) {
            XLog.e("tile press", th);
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

    /** ToggleModule.onTap: the next state change is the user's (it gets the caption). */
    static void tapped(ToggleModule m) {
        try {
            st(m).tapNs = SystemClock.uptimeMillis() * 1000000L;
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
        boolean on = m.active();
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
            lighten(c, m);
            if ("rotation".equals(off) && "rotation.locked".equals(onGlyph)) {
                rotationLock(c, off, onGlyph, x, y, size, color, alpha, t, m);
                return;
            }
            if ("darkmode".equals(off)) {
                St s = STATES.get(m);
                float rot = s == null ? t : s.rot;
                int save = c.save();
                c.rotate(180.0f * rot, x, y);
                Glyphs.drawControl(c, off, x, y, size, Style.alpha(color, alpha));
                c.restoreToCount(save);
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
     * While a round tile is held, it lightens: on the iPad the off fill goes from 36 to 86 (of 255) at the
     * full press, about a fifth of white over the glass; nothing shows on a white (on) fill.
     */
    private static void lighten(Canvas c, ToggleModule m) {
        Glass.Press p = m.press;
        if (!p.bounce) {
            return;
        }
        St s = STATES.get(m);
        float bg = s == null ? m.stateT : s.bg;
        float a = PRESS_WHITE * clamp(p.progress.value) * (1.0f - clamp(bg));
        if (a < 0.003f) {
            return;
        }
        DOT.setColor(Style.alpha(-1, a));
        float r = Math.min(m.bounds.width(), m.bounds.height()) / 2.0f;
        c.drawCircle(m.bounds.centerX(), m.bounds.centerY(), r, DOT);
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
