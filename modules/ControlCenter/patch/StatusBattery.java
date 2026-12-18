/*
 * OneGlass — proprietary. Copyright (c) 2026 OneGlass. All rights reserved.
 * Licensed, not sold; see the LICENSE at the repository root. No reverse
 * engineering, derivative works or redistribution, including ports or
 * adaptations to other vendor firmwares such as Transsion HiOS / XOS / itel OS.
 */
package dev.flexy.controlcenter;

import android.graphics.Canvas;
import android.graphics.CornerPathEffect;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.RectF;

/**
 * Added by a local patch (3.33). The Control Center status row's battery, measured on the user's iPad screenshots
 * (2 px per pt, the battery 56 x 28 px). The body was already right (W = 2.0 H, corner 0.32 H), so it keeps its size:
 * <ul>
 * <li>the empty part is white at 50 % (charging: 30 %), the nub the same colour, 0.072 H after the body;</li>
 * <li>charging: the fill is green #34C759 and a white bolt as tall as the body stands in the middle, cut out of the
 * battery with a 0.072 H gap all round (iOS draws it that way, the background shows through the outline).</li>
 * </ul>
 * StatusRow.drawBattery calls draw() in place of its old body.
 * <p>3.34: StatusRow.drawExtras calls extras() in place of its old body: the same alarm and headphones, and right of
 * the headphones the iPad's small upright battery of the connected Bluetooth headset (HeadsetBattery): on the iPad it is
 * 8 x 20 px with the cap (body 18 px, 1 px outline, the cap 4 x 1 px), the level filled from the bottom 1 px inside,
 * 4 px after the headphones; scaled here by our battery's height (13.4 / 14 pt).
 */
final class StatusBattery {
    private static final int EMPTY = 0x80ffffff;
    private static final int EMPTY_CHARGING = 0x4dffffff;
    private static final int GREEN = 0xff34c759;
    private static final int YELLOW = 0xffffcc00;
    private static final int RED = 0xffff3b30;
    private static final float R = 0.321f;
    private static final float NUB_GAP = 0.0714f;
    private static final float NUB_W = 0.143f;
    private static final float NUB_HALF_H = 0.173f;
    private static final float CUT = 0.072f;
    /** The bolt in battery heights, from the body's centre: x right, y down (traced on the iPad, 75 % charging). */
    private static final float[] BOLT = {
        0.179f, -0.507f,
        0.093f, -0.075f,
        0.357f, -0.075f,
        -0.157f, 0.507f,
        -0.050f, 0.075f,
        -0.350f, 0.075f,
    };

    private static final Paint FILL = new Paint(Paint.ANTI_ALIAS_FLAG);
    private static final Paint CLEAR = new Paint(Paint.ANTI_ALIAS_FLAG);
    private static final Path BOLT_PATH = new Path();
    private static final RectF NUB = new RectF();
    private static final RectF LAYER = new RectF();
    private static float boltFor = -1f;

    static {
        CLEAR.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.CLEAR));
        CLEAR.setStyle(Paint.Style.FILL_AND_STROKE);
        CLEAR.setStrokeJoin(Paint.Join.ROUND);
    }

    // the headset's battery, pt
    private static final float MINI_W = 3.83f;
    private static final float MINI_BODY_H = 8.62f;
    private static final float MINI_CAP_W = 1.91f;
    private static final float MINI_CAP_H = 0.62f;
    private static final float MINI_STROKE = 0.48f;
    private static final float MINI_R = 0.72f;
    private static final float MINI_INSET = 0.96f;
    private static final float MINI_GAP = 1.91f;
    private static final float MINI_DY = -0.48f;
    // StatusRow's own values
    private static final float EXTRA_GAP = 6.52f;
    private static final float[] INK_ALARM = {10.85f, 11.9f};
    private static final float ALARM_DY = -0.72f;
    private static final float[] INK_HEADPHONES = {11.73f, 12.08f};
    private static final float HEADPHONES_DY = -0.24f;

    private static final Paint LINE = new Paint(Paint.ANTI_ALIAS_FLAG);
    private static final RectF MINI = new RectF();

    static {
        LINE.setStyle(Paint.Style.STROKE);
    }

    private StatusBattery() {
    }

    /** StatusRow.drawExtras: right to left the alarm, the headset's battery and the headphones; the left edge back. */
    static float extras(Canvas c, CCView v, float right, float cy, boolean headphones, boolean alarm, int color) {
        float pt = v.pt();
        float x = right;
        float left = right;
        if (alarm) {
            float w = INK_ALARM[0] * pt;
            Glyphs.drawInkFit(c, "status.alarm", x - w / 2.0f, cy + ALARM_DY * pt, w, INK_ALARM[1] * pt, color);
            left = x - w;
            x = left - EXTRA_GAP * pt;
        }
        if (headphones) {
            int level = -1;
            try {
                level = HeadsetBattery.level(v);
            } catch (Throwable th) {
                XLog.e("headset battery", th);
            }
            if (level >= 0) {
                mini(c, pt, x, cy + MINI_DY * pt, level, color);
                x -= (MINI_W + MINI_GAP) * pt;
            }
            float w = INK_HEADPHONES[0] * pt;
            Glyphs.drawInkFit(c, "route.headphones", x - w / 2.0f, cy + HEADPHONES_DY * pt, w,
                    INK_HEADPHONES[1] * pt, color);
            left = x - w;
        }
        return left;
    }

    /** The upright battery, its right edge at right, centred (with the cap) on cy. */
    private static void mini(Canvas c, float pt, float right, float cy, int level, int color) {
        float w = MINI_W * pt;
        float bodyH = MINI_BODY_H * pt;
        float capH = MINI_CAP_H * pt;
        float top = cy - (bodyH + capH) / 2.0f + capH;
        float left = right - w;
        float s = Math.max(1.0f, MINI_STROKE * pt);
        LINE.setStrokeWidth(s);
        LINE.setColor(color);
        MINI.set(left + s / 2.0f, top + s / 2.0f, right - s / 2.0f, top + bodyH - s / 2.0f);
        float r = MINI_R * pt;
        c.drawRoundRect(MINI, r, r, LINE);
        float capW = MINI_CAP_W * pt;
        float mid = left + w / 2.0f;
        MINI.set(mid - capW / 2.0f, top - capH, mid + capW / 2.0f, top + s / 2.0f);
        float cr = capH * 0.6f;
        c.drawRoundRect(MINI, cr, cr, paint(color));
        float in = MINI_INSET * pt;
        float innerTop = top + in;
        float innerBottom = top + bodyH - in;
        float lv = Math.max(0, Math.min(100, level)) / 100.0f;
        if (lv > 0.0f) {
            float ft = innerBottom - (innerBottom - innerTop) * Math.max(lv, 0.08f);
            MINI.set(left + in, ft, right - in, innerBottom);
            c.drawRect(MINI, paint(color));
        }
    }

    static void draw(Canvas canvas, CCView cc, RectF box, Controls.State state, float alpha) {
        float h = box.height();
        int level = Math.max(0, Math.min(100, state.battery < 0 ? 100 : state.battery));
        boolean charging = state.charging;
        int fill = charging ? GREEN : state.powerSave ? YELLOW : level <= 20 ? RED : 0xffffffff;
        int empty = charging ? EMPTY_CHARGING : EMPTY;
        float r = R * h;
        float split = box.left + box.width() * level / 100.0f;
        float nubLeft = box.right + NUB_GAP * h;
        float nubW = NUB_W * h;
        float nubH = NUB_HALF_H * h;
        NUB.set(nubLeft - nubW, box.centerY() - nubH, nubLeft + nubW, box.centerY() + nubH);

        int save = -1;
        if (charging) {
            float m = 0.6f * h;
            LAYER.set(box.left - m, box.top - m, NUB.right + m, box.bottom + m);
            save = canvas.saveLayer(LAYER, null);
        }
        if (split < box.right) {
            int s = canvas.save();
            canvas.clipRect(split, box.top, box.right, box.bottom);
            canvas.drawRoundRect(box, r, r, paint(Style.alpha(empty, alpha)));
            canvas.restoreToCount(s);
        }
        if (split > box.left) {
            int s = canvas.save();
            canvas.clipRect(box.left, box.top, split, box.bottom);
            canvas.drawRoundRect(box, r, r, paint(Style.alpha(fill, alpha)));
            canvas.restoreToCount(s);
        }
        canvas.drawArc(NUB, -90.0f, 180.0f, true, paint(Style.alpha(empty, alpha)));
        if (charging) {
            Path bolt = bolt(box.centerX(), box.centerY(), h);
            CLEAR.setStrokeWidth(2.0f * CUT * h);
            canvas.drawPath(bolt, CLEAR);
            canvas.restoreToCount(save);
            canvas.drawPath(bolt, paint(Style.alpha(0xffffffff, alpha)));
        }
    }

    private static Paint paint(int color) {
        FILL.setStyle(Paint.Style.FILL);
        FILL.setColor(color);
        return FILL;
    }

    private static Path bolt(float cx, float cy, float h) {
        if (h != boltFor) {
            boltFor = h;
            CLEAR.setPathEffect(new CornerPathEffect(0.03f * h));
            FILL.setPathEffect(null);
        }
        BOLT_PATH.rewind();
        for (int i = 0; i < BOLT.length; i += 2) {
            float x = cx + BOLT[i] * h;
            float y = cy + BOLT[i + 1] * h;
            if (i == 0) {
                BOLT_PATH.moveTo(x, y);
            } else {
                BOLT_PATH.lineTo(x, y);
            }
        }
        BOLT_PATH.close();
        return BOLT_PATH;
    }
}