/*
 * OneGlass — proprietary. Copyright (c) 2026 OneGlass. All rights reserved.
 * Licensed, not sold; see the LICENSE at the repository root. No reverse
 * engineering, derivative works or redistribution, including ports or
 * adaptations to other vendor firmwares such as Transsion HiOS / XOS / itel OS.
 */
package dev.flexy.controlcenter;

import android.graphics.BlendMode;
import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.RecordingCanvas;
import android.graphics.RenderEffect;
import android.graphics.RenderNode;
import android.graphics.Shader;
import android.os.SystemClock;
import android.text.TextPaint;

/**
 * The scrolling title of the player (rewritten as Java by a local patch, 3.37, from the original's
 * code). A title wider than its room holds 2.5 s, then runs left at 30 pt/s until its second copy
 * (40 pt behind) stands where it began, and so on; both ends fade out, sharp text into its blurred
 * copy.
 * <p>3.37, from the user's recording:
 * <ul>
 * <li>the run no longer starts and stops at full speed: it speeds up over its first 0.5 s and slows
 * down over its last 0.5 s, and the left fade goes as it came, by the room left to run (it vanished
 * in one frame when the run ended);</li>
 * <li>the fades' layers have whole-pixel edges: a fractional edge was rounded out by the layer while
 * its mask stopped short, and the extra pixel column kept the blurred copy unmasked, a thin
 * vertical line through the letters at the inner end of each fade.</li>
 * </ul>
 */
final class Marquee {
    static final float BLUR = 4.0f;
    static final float EDGE = 26.0f;
    static final float GAP = 40.0f;
    static final long HOLD_MS = 2500;
    static final float SPEED = 30.0f;
    /** Seconds to reach full speed, and to stop from it. */
    static final float RAMP = 0.5f;

    private Shader blurL;
    private Shader blurR;
    private boolean failed;
    private Shader sharpL;
    private Shader sharpR;
    private long t0;
    private String text;
    private float textSize;
    private float textW;
    private int textWeight;
    private final RenderNode sharp = new RenderNode("marquee");
    private final RenderNode blurred = new RenderNode("marquee-blur");
    private final Paint cut = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint layer = new Paint();
    private int openSeen = -1;
    private float shW = -1.0f;
    private float shEdge = -1.0f;
    private float blurPx = -1.0f;

    Marquee() {
    }

    float draw(Canvas canvas, CCView v, String str, float x, float baseline, float size, int weight, int color,
            float max) {
        if (str == null || str.isEmpty()) {
            return 0.0f;
        }
        TextPaint tp = v.text(size, weight, color);
        if (!str.equals(text) || size != textSize || weight != textWeight) {
            text = str;
            textSize = size;
            textWeight = weight;
            textW = tp.measureText(str);
            t0 = SystemClock.uptimeMillis();
        }
        if (textW <= max || max <= 0.0f || failed || !canvas.isHardwareAccelerated()) {
            return v.drawText(canvas, str, x, baseline, size, weight, color, max, true);
        }
        try {
            drawRunning(canvas, v, tp, str, x, baseline, max);
            return max;
        } catch (Throwable th) {
            failed = true;
            XLog.e("marquee: the fade-out from now on", th);
            return v.drawText(canvas, str, x, baseline, size, weight, color, max, true);
        }
    }

    /** Where the run is after {@code t} s: eased in and out, full speed {@code speed} in between. */
    private static float offset(float t, float dist, float speed) {
        float lin = dist / speed;
        float ramp = Math.min(RAMP, lin);
        float total = lin + ramp;
        if (t <= 0.0f) {
            return 0.0f;
        }
        if (t >= total) {
            return dist;
        }
        float a = speed / ramp;
        if (t < ramp) {
            return 0.5f * a * t * t;
        }
        if (t <= lin) {
            return speed * (t - 0.5f * ramp);
        }
        float r = total - t;
        return dist - 0.5f * a * r * r;
    }

    private void drawRunning(Canvas canvas, CCView v, TextPaint tp, String str, float x, float baseline,
            float max) {
        float pt = v.pt();
        int open = Features.openCount();
        if (open != openSeen) {
            openSeen = open;
            t0 = SystemClock.uptimeMillis();
        }
        float dist = textW + GAP * pt;
        float speed = SPEED * pt;
        float lin = dist / speed;
        long runMs = Math.max(1L, (long) ((lin + Math.min(RAMP, lin)) * 1000.0f));
        long t = (SystemClock.uptimeMillis() - t0) % (runMs + HOLD_MS);
        float off = t < HOLD_MS ? 0.0f : offset((t - HOLD_MS) / 1000.0f, dist, speed);
        if (v.shown()) {
            if (t < HOLD_MS) {
                v.postInvalidateDelayed(Math.max(16L, HOLD_MS - t));
            } else {
                v.invalidateSoon();
            }
        }
        float size = tp.getTextSize();
        float pad = BLUR * pt * 2.0f;
        // whole pixels: the layers below round their bounds out, their masks must reach as far
        float top = (float) Math.floor(baseline - 1.2f * size - pad);
        float h = (float) Math.ceil(pad * 2.0f + size * 1.6f + (baseline - 1.2f * size - pad - top));
        float w = (float) Math.floor(max);
        float left = Math.round(x);
        int nw = Math.max(1, (int) w);
        int nh = Math.max(1, (int) h);
        float base = baseline - top;
        sharp.setPosition(0, 0, nw, nh);
        RecordingCanvas rc = sharp.beginRecording(nw, nh);
        try {
            rc.drawText(str, -off, base, tp);
            if (dist - off < textW + w) {
                rc.drawText(str, dist - off, base, tp);
            }
        } finally {
            sharp.endRecording();
        }
        float b = BLUR * pt;
        if (b != blurPx) {
            blurPx = b;
            blurred.setRenderEffect(RenderEffect.createBlurEffect(b, b, Shader.TileMode.DECAL));
        }
        blurred.setPosition(0, 0, nw, nh);
        RecordingCanvas bc = blurred.beginRecording(nw, nh);
        try {
            bc.drawRenderNode(sharp);
        } finally {
            blurred.endRecording();
        }
        float edge = Math.max(1.0f, Math.round(Math.min(pt * EDGE, 0.3f * w)));
        shaders(w, edge);
        // the left fade comes in as the text leaves and goes as its copy arrives
        float k = Style.clamp01(Math.min(off, dist - off) / Math.max(1.0f, edge));
        int save = canvas.save();
        try {
            canvas.translate(left, top);
            canvas.clipRect(0.0f, 0.0f, w, h);
            int l1 = canvas.saveLayer(0.0f, 0.0f, w, h, null);
            canvas.drawRenderNode(sharp);
            cut.setBlendMode(BlendMode.DST_OUT);
            cut.setShader(sharpR);
            cut.setAlpha(255);
            canvas.drawRect(w - edge - 1.0f, -1.0f, w + BLUR, h + 1.0f, cut);
            if (k > 0.0f) {
                cut.setShader(sharpL);
                cut.setAlpha(Math.round(255.0f * k));
                canvas.drawRect(-BLUR, -1.0f, edge + 1.0f, h + 1.0f, cut);
            }
            canvas.restoreToCount(l1);
            cut.setBlendMode(BlendMode.DST_IN);
            cut.setAlpha(255);
            int l2 = canvas.saveLayer(w - edge, 0.0f, w, h, null);
            canvas.drawRenderNode(blurred);
            cut.setShader(blurR);
            canvas.drawRect(w - edge - 1.0f, -1.0f, w + 1.0f, h + 1.0f, cut);
            canvas.restoreToCount(l2);
            if (k > 0.0f) {
                layer.setAlpha(Math.round(255.0f * k));
                int l3 = canvas.saveLayer(0.0f, 0.0f, edge, h, layer);
                canvas.drawRenderNode(blurred);
                cut.setShader(blurL);
                canvas.drawRect(-1.0f, -1.0f, edge + 1.0f, h + 1.0f, cut);
                canvas.restoreToCount(l3);
            }
        } finally {
            cut.setShader(null);
            cut.setBlendMode(null);
            canvas.restoreToCount(save);
        }
    }

    private void shaders(float w, float edge) {
        if (w != shW || edge != shEdge) {
            shW = w;
            shEdge = edge;
            int[] sharpCols = {0, 0xff000000, 0xff000000};
            float[] sharpPos = {0.0f, 0.6f, 1.0f};
            int[] blurCols = {0, 0xff000000, 0x80000000, 0};
            float[] blurPos = {0.0f, 0.4f, 0.75f, 1.0f};
            sharpR = new LinearGradient(w - edge, 0.0f, w, 0.0f, sharpCols, sharpPos, Shader.TileMode.CLAMP);
            sharpL = new LinearGradient(edge, 0.0f, 0.0f, 0.0f, sharpCols, sharpPos, Shader.TileMode.CLAMP);
            blurR = new LinearGradient(w - edge, 0.0f, w, 0.0f, blurCols, blurPos, Shader.TileMode.CLAMP);
            blurL = new LinearGradient(edge, 0.0f, 0.0f, 0.0f, blurCols, blurPos, Shader.TileMode.CLAMP);
        }
    }
}