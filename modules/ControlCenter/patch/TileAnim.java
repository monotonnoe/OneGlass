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

    /** The bell's ink (Glyphs.controlInk): it swings from the middle of its top edge. */
    private static final float BELL_INK_H = 28.67f;
    /** bell.slash's ink, and its slash in it (from the iPad: ends, half width and the cut around it, of the width). */
    private static final float SLASH_INK_W = 26.83f;
    private static final float SLASH_INK_H = 28.67f;
    private static final float SLASH_AX = 0.051f - 0.5f;
    private static final float SLASH_AY = 0.043f - 0.5f;
    private static final float SLASH_BX = 0.949f - 0.5f;
    private static final float SLASH_BY = 0.957f - 0.5f;
    private static final float SLASH_R = 0.043f;
    private static final float SLASH_CUT = 0.096f;
    private static final float SLASH_BAND = 0.07f;

    private static final int PLAIN = 0;
    private static final int BELL = 1;
    private static final int LOCK = 2;

    /*
     * 3.67: the silent mode and orientation lock tiles, frame by frame from the iPad recording 15:34:57 (60 fps;
     * one value per frame, read in between). Angles in degrees, clockwise.
     *
     * BELL_RING: sound back on: the bell rings, from the release (it is white on the still white tile for the
     * first 11 frames, so that part is drawn in). BELL_NUDGE: silenced: the bell swings back once while the
     * slash draws in (SLASH_DRAW, its length), from the moment the tile starts to fill.
     * BG_ON / BG_OFF: the fill (0 off .. 1 on), BG_OFF from the release: the tile stays white for 10 frames.
     * GLYPH_OFF: the symbol's color turning to the off one. LOCK_TILT_*: the lock's tilt. RING_TURN: unlocked,
     * the arrow ring makes a full turn; RING_ALPHA / RING_TINT: its opacity and how much of the red is left.
     */
    private static final float[] BELL_RING = {0.00f, 0.00f, 0.00f, 0.00f, 0.00f, 0.00f, 4.15f, 8.06f, 11.53f, 14.33f, 16.33f, 17.42f, 16.50f, 12.00f, 3.50f, -6.25f, -15.00f, -21.00f, -23.00f, -21.25f, -16.50f, -9.50f, -1.75f, 4.75f, 8.75f, 10.00f, 8.75f, 5.75f, 1.75f, -2.50f, -6.00f, -7.75f, -7.75f, -6.50f, -4.25f, -1.25f, 1.75f, 4.00f, 5.00f, 4.75f, 3.50f, 1.50f, -0.50f, -2.25f, -3.25f, -3.75f, -3.50f, -2.50f, -1.00f, 0.50f, 1.25f, 2.00f, 2.50f, 2.00f, 1.50f, 1.00f, 0.00f, -0.75f, -1.25f, -1.50f, -1.50f, -1.00f, -0.50f, -0.25f, 0.25f, 0.50f, 0.75f, 1.00f, 0.75f, 0.50f, 0.50f, 0.00f, -0.50f, -0.25f, 0.00f, 0.00f, 0.00f, 0.00f};
    private static final float[] BELL_NUDGE = {0.00f, -1.30f, -2.92f, -5.20f, -7.95f, -10.30f, -11.82f, -12.62f, -12.73f, -12.20f, -11.25f, -9.90f, -8.13f, -6.28f, -4.53f, -2.80f, -1.20f, 0.27f, 1.57f, 2.50f, 3.08f, 3.45f, 3.64f, 3.68f, 3.55f, 3.28f, 2.89f, 2.45f, 2.09f, 1.78f, 1.38f, 0.90f, 0.41f, 0.02f, -0.23f, -0.36f, -0.40f, -0.40f, -0.40f, -0.40f, -0.40f, -0.40f, -0.40f, -0.40f, -0.40f, -0.39f, -0.32f, -0.17f, 0.00f};
    private static final float[] SLASH_DRAW = {0.000f, 0.000f, 0.062f, 0.172f, 0.286f, 0.416f, 0.564f, 0.792f, 1.000f};
    private static final float[] BG_ON = {0.000f, 0.112f, 0.222f, 0.332f, 0.450f, 0.596f, 0.732f, 0.888f, 1.000f};
    private static final float[] BG_OFF = {0.000f, 0.000f, 0.000f, 0.000f, 0.000f, 0.000f, 0.000f, 0.000f, 0.000f, 0.000f, 0.000f, 0.275f, 0.490f, 0.650f, 0.765f, 0.843f, 0.895f, 0.923f, 0.935f, 0.945f, 0.955f, 0.962f, 0.968f, 0.972f, 0.978f, 0.981f, 0.984f, 0.986f, 0.989f, 0.991f, 0.992f, 0.993f, 0.994f, 0.995f, 0.996f, 0.998f, 0.999f, 1.000f};
    private static final float[] GLYPH_OFF = {0.000f, 0.265f, 0.315f, 0.490f, 0.782f, 0.972f, 1.000f};
    private static final float[] LOCK_TILT_ON = {0.00f, 0.00f, 0.00f, 0.00f, 0.00f, 0.00f, 0.66f, 2.49f, 4.31f, 5.35f, 6.06f, 6.61f, 6.91f, 6.96f, 6.72f, 6.15f, 5.44f, 4.85f, 4.35f, 3.89f, 3.51f, 3.06f, 2.44f, 1.85f, 1.39f, 1.05f, 0.79f, 0.55f, 0.39f, 0.31f, 0.21f, 0.11f, 0.00f};
    private static final float[] LOCK_TILT_OFF = {0.00f, -0.42f, -0.83f, -1.25f, -1.67f, -2.08f, -2.40f, -2.50f, -2.50f, -2.50f, -2.50f, -2.50f, -2.50f, -2.50f, -2.50f, -2.50f, -2.44f, -2.25f, -2.00f, -1.69f, -1.25f, -0.80f, -0.48f, -0.30f, -0.14f, 0.00f};
    private static final float[] RING_TURN = {0.0f, 0.6f, 3.3f, 9.8f, 20.1f, 32.5f, 45.5f, 58.5f, 71.5f, 84.5f, 97.5f, 110.2f, 122.3f, 134.8f, 148.0f, 161.4f, 174.4f, 186.9f, 198.8f, 209.8f, 220.0f, 230.0f, 240.0f, 249.8f, 258.6f, 266.5f, 274.0f, 281.2f, 287.9f, 294.0f, 299.8f, 304.9f, 309.6f, 314.2f, 318.4f, 322.0f, 325.5f, 328.9f, 331.9f, 334.5f, 336.8f, 338.8f, 340.8f, 342.6f, 344.2f, 345.7f, 347.0f, 348.2f, 349.4f, 350.5f, 351.5f, 352.4f, 353.1f, 353.7f, 354.4f, 355.1f, 356.0f, 356.5f, 356.9f, 357.1f, 357.4f, 357.6f, 357.9f, 358.1f, 358.2f, 358.4f, 358.6f, 358.8f, 358.9f, 359.1f, 359.4f, 359.6f, 359.8f, 360.0f};
    private static final float[] RING_ALPHA = {1.000f, 1.000f, 1.000f, 1.000f, 1.000f, 1.000f, 1.000f, 1.000f, 1.000f, 1.000f, 1.000f, 0.995f, 0.985f, 0.890f, 0.735f, 0.630f, 0.565f, 0.520f, 0.490f, 0.470f, 0.450f, 0.432f, 0.417f, 0.407f, 0.403f, 0.397f, 0.391f, 0.385f, 0.379f, 0.374f, 0.371f, 0.368f, 0.365f, 0.364f, 0.363f, 0.362f, 0.360f, 0.359f, 0.358f, 0.357f, 0.356f, 0.355f};
    private static final float[] RING_TINT = {0.000f, 0.000f, 0.000f, 0.000f, 0.000f, 0.000f, 0.000f, 0.000f, 0.000f, 0.000f, 0.000f, 0.090f, 0.245f, 0.320f, 0.325f, 0.310f, 0.275f, 0.220f, 0.185f, 0.167f, 0.143f, 0.122f, 0.108f, 0.095f, 0.085f, 0.076f, 0.069f, 0.061f, 0.054f, 0.050f, 0.050f, 0.050f, 0.047f, 0.042f, 0.036f, 0.031f, 0.025f, 0.019f, 0.014f, 0.008f, 0.003f, 0.000f};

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
    private static final Path PATH2 = new Path();
    private static final Path PATH3 = new Path();
    private static final android.graphics.Matrix MATRIX = new android.graphics.Matrix();
    private static final android.graphics.RectF RECT = new android.graphics.RectF();
    private static final Paint SLASH = new Paint(Paint.ANTI_ALIAS_FLAG);
    private static final android.graphics.Picture PICTURE = new android.graphics.Picture();
    private static final android.graphics.RectF INK = new android.graphics.RectF();

    static {
        SLASH.setStyle(Paint.Style.STROKE);
        SLASH.setStrokeCap(Paint.Cap.ROUND);
    }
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
        int kind = kind(m);
        if (kind != PLAIN) {
            // 3.67: the iPad's own curves for these two tiles (15:34:57)
            float f = e * 60.0f;
            if (on) {
                b = tab(BG_ON, f);
                g = kind == BELL ? expFrom(f, 5.6f, 4.8f) : expFrom(f, 5.95f, 3.6f);
            } else {
                b = tab(BG_OFF, f);
                g = tab(GLYPH_OFF, f);
            }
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
            if ("bell".equals(off) && "bell.slash".equals(onGlyph)) {
                bell(c, x, y, size, color, alpha, t, m);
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

    /** Frames since the tile flipped, or -1 at rest. */
    private static float frames(St s) {
        if (s == null || s.flipNs == 0L) {
            return -1.0f;
        }
        return (now() - s.flipNs) / 1.0e9f * 60.0f;
    }

    /**
     * Silent mode, as on the iPad. Silenced: the slash draws in from the top left end, cutting its gap into the
     * bell as it goes, and the bell swings back once (on its top, 13° against the clock, then 4° over). Sound
     * back: the slashed bell fades out in place while the plain one rings (23°, 10°, 8°, 5° … for 1.2 s).
     */
    private static void bell(Canvas c, float x, float y, float size, int color, float alpha, float t, ToggleModule m) {
        St s = STATES.get(m);
        float f = frames(s);
        if (f < 0.0f) {
            crossfade(c, "bell", "bell.slash", x, y, size, color, alpha, t);
            return;
        }
        float py = y - BELL_INK_H * size / 2.0f;
        int save = c.save();
        if (s.on) {
            c.rotate(tab(BELL_NUDGE, f), x, py);
            int col = Style.alpha(color, alpha);
            float q = f < 1.45f ? -1.0f : tab(SLASH_DRAW, f);
            if (q < 0.0f) {
                Glyphs.drawControl(c, "bell", x, y, size, col);
            } else if (q >= 1.0f) {
                Glyphs.drawControl(c, "bell.slash", x, y, size, col);
            } else {
                // the slash is a deep pink while it draws, paling as the tile turns white
                float k = clamp(0.79f - 0.1f * (f - 1.8f));
                int slash = Style.alpha(Style.mix(-1, m.glyphColor(1.0f), Math.max(k, 0.29f)), alpha);
                slashIn(c, x, y, size, col, slash, q);
            }
        } else {
            if (t > 0.0f) {
                Glyphs.drawControl(c, "bell.slash", x, y, size, Style.alpha(color, alpha * t));
            }
            c.rotate(tab(BELL_RING, f), x, py);
            Glyphs.drawControl(c, "bell", x, y, size, Style.alpha(color, alpha * (1.0f - t)));
        }
        c.restoreToCount(save);
    }

    /**
     * bell.slash with its slash drawn up to q (0 .. 1 of its length): behind the slash's tip the slashed glyph
     * (without its own slash), ahead of it the plain bell with the gap's round end cut out, and the slash on top.
     */
    private static void slashIn(Canvas c, float x, float y, float size, int col, int slashCol, float q) {
        // where the glyph really puts its ink (a symbol is fitted to its box, it may come out a little larger)
        float w = SLASH_INK_W * size;
        float h = SLASH_INK_H * size;
        float cx = x;
        float cy = y;
        android.graphics.RectF ink = inkOf("bell.slash", x, y, size);
        if (ink != null) {
            w = ink.width();
            h = ink.height();
            cx = ink.centerX();
            cy = ink.centerY();
        }
        float ax = cx + SLASH_AX * w;
        float ay = cy + SLASH_AY * h;
        float bx = cx + SLASH_BX * w;
        float by = cy + SLASH_BY * h;
        float len = (float) Math.hypot(bx - ax, by - ay);
        if (len < 0.5f) {
            Glyphs.drawControl(c, "bell.slash", x, y, size, col);
            return;
        }
        float deg = (float) Math.toDegrees(Math.atan2(by - ay, bx - ax));
        float tip = q * len;
        float tx = ax + (bx - ax) * q;
        float ty = ay + (by - ay) * q;
        float big = 4.0f * Math.max(w, h);
        // behind the tip, in the slash's own frame (x along it from its top left end)
        Path behind = PATH;
        behind.rewind();
        behind.addRect(-big, -big, tip, big, Path.Direction.CW);
        MATRIX.setRotate(deg);
        MATRIX.postTranslate(ax, ay);
        behind.transform(MATRIX);
        Path band = PATH2;
        band.rewind();
        float bw = SLASH_BAND * w;
        RECT.set(-bw, -bw, len + bw, bw);
        band.addRoundRect(RECT, bw, bw, Path.Direction.CW);
        band.transform(MATRIX);
        int save = c.save();
        c.clipPath(behind);
        c.clipOutPath(band);
        Glyphs.drawControl(c, "bell.slash", x, y, size, col);
        c.restoreToCount(save);
        save = c.save();
        c.clipOutPath(behind);
        PATH3.rewind();
        PATH3.addCircle(tx, ty, SLASH_CUT * w, Path.Direction.CW);
        c.clipOutPath(PATH3);
        Glyphs.drawControl(c, "bell", x, y, size, col);
        c.restoreToCount(save);
        SLASH.setStrokeWidth(2.0f * SLASH_R * w);
        SLASH.setColor(slashCol);
        c.drawLine(ax, ay, tx, ty, SLASH);
    }

    /**
     * A layered glyph's ink box at this place and size, as it lays it out (recorded, not drawn): a symbol from
     * the font is placed by its advance, so its ink is not centred on (x, y). Null for a glyph of our own,
     * which is centred on its ink.
     */
    private static android.graphics.RectF inkOf(String glyph, float x, float y, float size) {
        try {
            android.graphics.RectF sf = Symbols.lastInk();
            android.graphics.RectF own = Glyphs.layerInk();
            if (sf == null || own == null) {
                return null;
            }
            sf.setEmpty();
            own.setEmpty();
            android.graphics.Picture pic = PICTURE;
            Canvas rec = pic.beginRecording(1, 1);
            Glyphs.drawControl(rec, glyph, x, y, size, -1);
            pic.endRecording();
            android.graphics.RectF r = !sf.isEmpty() ? sf : (!own.isEmpty() ? own : null);
            if (r == null || r.width() < 1.0f || r.height() < 1.0f) {
                return null;
            }
            INK.set(r);
            return INK;
        } catch (Throwable th) {
            return null;
        }
    }

    /**
     * Orientation lock, as on the iPad. Locking: the arrow ring stays white (gone on the white tile), the lock
     * turns red, tilts 7° and snaps its shackle shut; 0.23 s in the red ring fades in. Unlocking: the lock
     * opens and turns white with a 2.5° tilt the other way, and the ring, white, then pink, then grey, makes a
     * full turn with the clock (fast, then easing out over 1.2 s).
     */
    private static void rotationLock(Canvas c, String off, String onGlyph, float x, float y, float size,
            int color, float alpha, float t, ToggleModule m) {
        St s = STATES.get(m);
        float f = frames(s);
        if (f < 0.0f) {
            crossfade(c, off, onGlyph, x, y, size, color, alpha, t);
            return;
        }
        // 3.68: the real ink box: the font's symbol is not centred on (x, y), and the ring turned round the
        // wrong point (on the S23 it swung round the lock instead of turning in place)
        float w = LOCK_INK_W * size;
        float h = LOCK_INK_H * size;
        float cx = x;
        float cy = y;
        android.graphics.RectF ink = inkOf(off, x, y, size);
        if (ink != null) {
            w = ink.width();
            h = ink.height();
            cx = ink.centerX();
            cy = ink.centerY();
        }
        float l = cx + LOCK_L * w;
        float r = cx + LOCK_R * w;
        float top = cy + LOCK_T * h;
        float bottom = cy + LOCK_B * h;
        float px = (l + r) / 2.0f;
        float py = (top + bottom) / 2.0f;
        int offCol = m.glyphColor(0.0f);
        int onCol = m.glyphColor(1.0f);
        // the ring
        int save = c.save();
        c.clipOutRect(l, top, r, bottom);
        if (s.on) {
            if (f < 14.0f) {
                Glyphs.drawControl(c, off, x, y, size, Style.alpha(offCol, alpha));
            } else {
                float a = 1.0f - (float) Math.exp(-(f - 14.0f) / 6.0f);
                Glyphs.drawControl(c, onGlyph, x, y, size, Style.alpha(onCol, alpha * a));
            }
        } else {
            // round its own centre: the ink is the ring plus the arrow's tip to the right
            float rx = cx - (w - h) / 2.0f;
            c.rotate(tab(RING_TURN, f), rx, cy);
            // the turned glyph's own lock: a point wider, its edge would show beside the still lock
            float pad = size;
            c.clipOutRect(l - pad, top - pad, r + pad, bottom + pad);
            // the iPad's opacity, taken to ours (its grey ring is 0.355 over the tile, ours 0.45)
            float a = 1.0f - (1.0f - tab(RING_ALPHA, f)) * (0.55f / 0.645f);
            secondary(c, off, x, y, size, Style.mix(offCol, onCol, tab(RING_TINT, f)), a * alpha);
        }
        c.restoreToCount(save);
        // the lock
        save = c.save();
        c.rotate(tab(s.on ? LOCK_TILT_ON : LOCK_TILT_OFF, f), px, py);
        c.clipRect(l, top, r, bottom);
        if (s.on) {
            // the shackle shuts over one frame, 0.15 s in
            float k = clamp(f - 8.7f);
            if (k < 1.0f) {
                Glyphs.drawControl(c, off, x, y, size, Style.alpha(color, alpha * (1.0f - k)));
            }
            if (k > 0.0f) {
                Glyphs.drawControl(c, onGlyph, x, y, size, Style.alpha(color, alpha * k));
            }
        } else {
            Glyphs.drawControl(c, f < 5.0f ? onGlyph : off, x, y, size, Style.alpha(color, alpha));
        }
        c.restoreToCount(save);
    }

    /**
     * A symbol's secondary layer (drawn at 0.45 by the glyph itself) at opacity a, up to 1: drawn over itself
     * as often as it takes.
     */
    private static void secondary(Canvas c, String glyph, float x, float y, float size, int color, float a) {
        float acc = 0.0f;
        for (int i = 0; i < 6 && a - acc > 0.004f; i++) {
            float need = (a - acc) / (1.0f - acc);
            float k = Math.min(1.0f, need / 0.45f);
            Glyphs.drawControl(c, glyph, x, y, size, Style.alpha(color, k));
            acc += (1.0f - acc) * 0.45f * k;
        }
    }

    private static int kind(ToggleModule m) {
        if ("bell".equals(m.glyphOff) && "bell.slash".equals(m.glyphOn)) {
            return BELL;
        }
        if ("rotation".equals(m.glyphOff) && "rotation.locked".equals(m.glyphOn)) {
            return LOCK;
        }
        return PLAIN;
    }

    /** One value per frame, read in between; past the end, the last. */
    private static float tab(float[] a, float f) {
        if (f <= 0.0f) {
            return a[0];
        }
        int i = (int) f;
        if (i >= a.length - 1) {
            return a[a.length - 1];
        }
        return a[i] + (a[i + 1] - a[i]) * (f - i);
    }

    private static float expFrom(float f, float start, float tau) {
        return f <= start ? 0.0f : 1.0f - (float) Math.exp(-(f - start) / tau);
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
