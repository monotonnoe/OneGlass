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

    private StatusBattery() {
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
