/*
 * OneGlass — proprietary. Copyright (c) 2026 OneGlass. All rights reserved.
 * Licensed, not sold; see the LICENSE at the repository root. No reverse
 * engineering, derivative works or redistribution, including ports or
 * adaptations to other vendor firmwares such as Transsion HiOS / XOS / itel OS.
 */
package dev.flexy.controlcenter;

import android.graphics.Canvas;
import android.graphics.RectF;

/**
 * 3.61: the flashlight panel as on the iPad recording 12:03:52 (60 fps).
 *
 * Five segments, as before, but the bottom one is the "off" step: it never fills and stays a lighter
 * grey (white 13.5 % over the glass), and the four above it are the four brightness steps. A step
 * switches at once (one frame on the recording, no spring), the filled segments are white, the lines
 * between two filled segments dark (black 14 %), between two empty ones light (white 13 %), 1 pt; at
 * the fill's edge there is none.
 *
 * The panel keeps One UI's five torch levels underneath (DSTorchPanel.level, DSState): the four steps
 * are levels 1, 2, 4, 5.
 */
final class TorchLevels {
    static final int STEPS = 4;
    private static final int SEGMENTS = 5;
    private static final int[] HW = {0, 1, 2, 4, 5};
    private static final int FILL = 0xf8ffffff;
    private static final float OFF_STEP = 0.135f;
    private static final float LINE_DARK = 0.14f;
    private static final float LINE_LIGHT = 0.13f;

    private TorchLevels() {
    }

    /** One UI level (0..5) → step (0..4). */
    static int step(int level) {
        if (level <= 0) {
            return 0;
        }
        if (level <= 2) {
            return level;
        }
        return level >= 5 ? 4 : 3;
    }

    /** Step (0..4) → One UI level. */
    static int level(int step) {
        return HW[Math.max(0, Math.min(STEPS, step))];
    }

    /** DSTorchPanel.value: the slider position of the current level (the drag starts from it). */
    static float value(int level) {
        return step(level) / (float) STEPS;
    }

    /** DSTorchPanel.onValue: the level for a dragged position. */
    static int fromValue(float f) {
        return level(Math.round(Math.max(0.0f, Math.min(1.0f, f)) * STEPS));
    }

    /** DSTorchPanel.onTrackTap: the tapped segment's level (the bottom one is off). */
    static int fromTap(RectF track, float y) {
        float seg = Math.max(1.0f, track.height() / SEGMENTS);
        int i = (int) Math.floor((track.bottom - y) / seg);
        return level(Math.max(0, Math.min(STEPS, i)));
    }

    /** DSTorchPanel's fill spring: the step switches at once. */
    static void snap(Glass.Spring s, float target, float response, float damping) {
        s.snap(target);
    }

    /** DSTorchPanel.drawTrack: the segments. */
    static void draw(Canvas c, CCView v, RectF r, float a, int level, boolean usable, float content) {
        if (!usable) {
            a *= 0.4f;
        }
        if (a <= 0.001f) {
            return;
        }
        float seg = r.height() / SEGMENTS;
        int u = step(level);
        c.drawRect(r.left - 1.0f, r.bottom - seg, r.right + 1.0f, r.bottom + 1.0f, v.flat(Style.alpha(-1, OFF_STEP * a)));
        if (u > 0) {
            c.drawRect(r.left - 1.0f, r.bottom - (u + 1) * seg, r.right + 1.0f, r.bottom - seg, v.flat(Style.alpha(FILL, a)));
        }
        float la = content * a;
        if (la <= 0.001f) {
            return;
        }
        float half = Math.max(1.0f, v.pt()) / 2.0f;
        for (int i = 2; i <= STEPS; i++) {
            // line i: between segment i-1 and i (0 is the bottom one)
            boolean below = i - 1 <= u;
            boolean above = i <= u;
            int color;
            if (below && above) {
                color = Style.alpha(0xff000000, LINE_DARK * la);
            } else if (!below && !above) {
                color = Style.alpha(-1, LINE_LIGHT * la);
            } else {
                continue;
            }
            float y = r.bottom - i * seg;
            c.drawRect(r.left - 1.0f, y - half, r.right + 1.0f, y + half, v.flat(color));
        }
    }
}
