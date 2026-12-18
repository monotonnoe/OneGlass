/*
 * OneGlass — proprietary. Copyright (c) 2026 OneGlass. All rights reserved.
 * Licensed, not sold; see the LICENSE at the repository root. No reverse
 * engineering, derivative works or redistribution, including ports or
 * adaptations to other vendor firmwares such as Transsion HiOS / XOS / itel OS.
 */
package dev.flexy.controlcenter;

import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;

/**
 * 2.73: the pressed knob of Control Center's switches over One UI's system blur. There the
 * window behind is blurred by the system, so the knob had nothing to refract and was left a
 * flat grey rim. It now refracts its own switch: the track (and the module's glass round it)
 * is drawn as the backdrop of the same lens the settings' switches use.
 */
final class LiquidKnob {
    private LiquidKnob() {
    }

    /** The share of the knob's opacity left by the caller (the module's own fade). */
    static float alpha = 1f;
    private static GlassPaint glass;
    private static float glassPt;
    private static final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private static final RectF panel = new RectF();
    private static final RectF pill = new RectF();
    private static int trackColor;
    private static float pt = 1f;
    private static final GlassPaint.Backdrop BACKDROP = new GlassPaint.Backdrop() {
        @Override
        public void draw(Canvas c) {
            paint.setStyle(Paint.Style.FILL);
            paint.setColor(0x24FFFFFF);
            float r = pill.height() / 2f;
            c.drawRoundRect(panel, r, r, paint);
            paint.setColor(trackColor);
            c.drawRoundRect(pill, r, r, paint);
        }
    };

    /** Draws the pressed knob; false when this canvas or system can not (the caller draws it). */
    static boolean draw(Canvas c, RectF thumb, RectF track, int color, float press) {
        try {
            if (!GlassPaint.live() || !c.isHardwareAccelerated() || press <= 0.001f) return false;
            pt = Math.max(0.5f, track.height() / 28f);
            if (glass == null || glassPt != pt) {
                glass = new GlassPaint(pt);
                glassPt = pt;
            }
            trackColor = color;
            pill.set(track);
            panel.set(track.left - 20f * pt, track.top - 20f * pt, track.right + 20f * pt, track.bottom + 20f * pt);
            float p = Math.max(0f, Math.min(1f, press));
            GlassPaint g = glass;
            g.surface = ((Math.round(255f * (1f - p)) & 255) << 24) | 0xFFFFFF;
            g.lensHeight = 5f * pt * p;
            g.lensAmount = 10f * pt * p;
            g.dispersion = true;
            g.blur = 0f;
            g.rimAlpha = p;
            g.innerRadius = 4f * pt * p;
            g.innerOffset = 4f * pt * p;
            g.innerAlpha = 0.15f * p;
            g.shadowRadius = 4f * pt;
            g.shadowOffset = 1f * pt;
            g.shadowAlpha = 0.12f;
            g.pressAlpha = 0f;
            float a = Math.max(0f, Math.min(1f, alpha));
            int save = -1;
            if (a < 0.999f) {
                float m = 8f * pt;
                save = c.saveLayerAlpha(thumb.left - m, thumb.top - m, thumb.right + m, thumb.bottom + m, Math.round(255f * a));
            }
            g.draw(c, thumb, thumb.height() / 2f, BACKDROP);
            if (save >= 0) c.restoreToCount(save);
            return true;
        } catch (Throwable t) {
            XLog.e("knob glass", t);
            return false;
        }
    }
}