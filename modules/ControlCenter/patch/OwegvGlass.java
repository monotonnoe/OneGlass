package dev.flexy.controlcenter;

import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.BitmapShader;
import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.RuntimeShader;
import android.graphics.Shader;

import com.owegv.glass.GlassParams;

/**
 * 3.71: the Control Center glass drawn by Glass by Owegv.
 *
 * Glass.draw / drawMerged ask here first. When the licence is loaded in System UI, a style is
 * chosen in the settings and the Glass has pixels of what lies under the panel (the screen
 * capture backdrop, or the blurred edge snapshot of the system blur mode), the shape is drawn
 * by the SDK shader over that backdrop and Glass skips its own material. Otherwise (no licence,
 * style "off", solid mode, no snapshot yet, any error) the stock glass draws as before.
 *
 * One RuntimeShader is compiled once and reused for every shape: its uniforms and the
 * backdrop input are set per draw, which gives each draw its own native shader instance.
 */
final class OwegvGlass {
    /** IOS: the SDK shader with the module's own (iPad-measured) glass values. */
    static final int OFF = 0, IOS = 1, LIQUID = 2, CLEAR = 3, FROSTED = 4, DARK = 5;
    /** CCView's scrim (0x61000000) over the raw edge snapshot in the system blur mode. */
    private static final float SCRIM = 1f - 0x61 / 255f;

    private static RuntimeShader shader;
    private static boolean broken;
    private static final Paint PAINT = new Paint(Paint.ANTI_ALIAS_FLAG);
    private static final Paint FILL = new Paint(Paint.ANTI_ALIAS_FLAG);
    private static final Matrix MATRIX = new Matrix();
    private static final RectF R = new RectF();

    // Glass.setEdgeBackdrop keeps only a BitmapShader; the bitmap is remembered here.
    private static Glass edgeOwner;
    private static Bitmap edgeBitmap;
    private static final RectF EDGE_ON_SCREEN = new RectF();

    private static BitmapShader bdShader;
    private static Bitmap bdShaderFor;

    private OwegvGlass() {}

    static void edge(Glass g, Bitmap b, RectF onScreen) {
        if (b == null || onScreen == null) {
            clearEdge(g);
            return;
        }
        edgeOwner = g;
        edgeBitmap = b;
        EDGE_ON_SCREEN.set(onScreen);
    }

    static void clearEdge(Glass g) {
        if (edgeOwner == g) {
            edgeOwner = null;
            edgeBitmap = null;
        }
    }

    /** True when the SDK draws this Glass now (the batched group path is then skipped). */
    static boolean active(Glass g) {
        if (broken || Owegv.preset == OFF || !Owegv.ready()) return false;
        return source(g) != null;
    }

    private static Bitmap source(Glass g) {
        if (g.mode == 0) return g.real && g.backdrop != null && !g.backdrop.isRecycled() ? g.backdrop : null;
        if (g.mode == 1 && edgeOwner == g && edgeBitmap != null && !edgeBitmap.isRecycled()) return edgeBitmap;
        return null;
    }

    static boolean draw(Glass g, Canvas c, Glass.Look look, RectF r, float radius, boolean smooth,
                        float alpha, Glass.Press press) {
        if (!active(g)) return false;
        if (r.width() <= 0f || r.height() <= 0f || alpha <= 0f) return true;
        try {
            return shape(g, c, look, r, radius, alpha, press);
        } catch (Throwable t) {
            broken = true;
            XLog.e("owegv glass", t);
            return false;
        }
    }

    static boolean drawMerged(Glass g, Canvas c, Glass.Look look, RectF a, float ra, boolean sa,
                              RectF b, float rb, boolean sb, float k, float alpha, Glass.Press press) {
        if (!active(g)) return false;
        if (alpha <= 0f) return true;
        try {
            boolean ok = true;
            if (a.width() > 0f && a.height() > 0f) ok = shape(g, c, look, a, ra, alpha, press);
            if (ok && k > 0f && b != null && b.width() > 0f && b.height() > 0f) {
                ok = shape(g, c, look, b, rb, alpha, null);
            }
            return ok;
        } catch (Throwable t) {
            broken = true;
            XLog.e("owegv glass", t);
            return false;
        }
    }

    private static boolean shape(Glass g, Canvas c, Glass.Look look, RectF r, float radius, float alpha,
                                 Glass.Press press) {
        Bitmap bmp = source(g);
        if (bmp == null || !c.isHardwareAccelerated()) return false;
        RectF on = g.mode == 0 ? g.backdropOnScreen : EDGE_ON_SCREEN;
        if (on.width() <= 0f || on.height() <= 0f) return false;

        if (bdShader == null || bdShaderFor != bmp) {
            bdShader = new BitmapShader(bmp, Shader.TileMode.CLAMP, Shader.TileMode.CLAMP);
            bdShader.setFilterMode(BitmapShader.FILTER_MODE_LINEAR);
            bdShaderFor = bmp;
        }
        // canvas point p -> screen p * localScale + localT + view -> bitmap (screen - on.left) * k
        float kx = bmp.getWidth() / on.width();
        float ky = bmp.getHeight() / on.height();
        float sx = g.localScaleX * kx, sy = g.localScaleY * ky;
        if (sx == 0f || sy == 0f) return false;
        float tx = (g.localTx + g.viewX - on.left) * kx;
        float ty = (g.localTy + g.viewY - on.top) * ky;
        MATRIX.setTranslate(-tx, -ty);
        MATRIX.postScale(1f / sx, 1f / sy);
        bdShader.setLocalMatrix(MATRIX);

        float w = r.width(), h = r.height();
        float min = Math.min(w, h);
        float rad = Math.max(0f, Math.min(radius, min * 0.5f));
        GlassParams p = params(rad, min, alpha, g, look, press);

        if (shader == null) shader = com.owegv.glass.Glass.createRuntimeShader(r, p);
        else com.owegv.glass.Glass.updateShader(shader, r, p);
        shader.setInputShader("background", bdShader);
        PAINT.setShader(shader);
        c.drawRect(r, PAINT);

        // the element's own colour over the glass (a lit tile, a dark veil, the tint)
        int tint = look != null ? look.tint : 0;
        int surface = look != null ? (look.veil != 0 ? look.veil : look.surface) : 0;
        overlay(c, r, rad, tint, 0.75f * alpha);
        overlay(c, r, rad, surface, alpha);
        return true;
    }

    private static void overlay(Canvas c, RectF r, float rad, int color, float alpha) {
        int a = Math.round((color >>> 24) * Math.max(0f, Math.min(1f, alpha)));
        if (a <= 0) return;
        FILL.setColor((color & 0xFFFFFF) | (a << 24));
        c.drawRoundRect(r, rad, rad, FILL);
    }

    private static GlassParams params(float rad, float min, float alpha, Glass g, Glass.Look look,
                                      Glass.Press press) {
        float deg = (float) Math.toDegrees(Math.atan2(g.lightY, g.lightX));
        if (!(deg == deg)) deg = 270f;
        float pressed = press != null && press.progress != null ? clamp(press.progress.value, 0f, 1f) : 0f;
        float dim = g.mode == 1 ? SCRIM : 1f;
        float half = min * 0.5f;
        float pt = g.pt > 0f ? g.pt : 1f;
        int preset = Owegv.preset;

        if (preset == IOS || look == null) {
            // the stock look: a thin refracting rim, no extra tint, the backdrop's own blur
            Glass.Look l = look;
            float thick = l != null ? Math.min(l.refractionHeight * pt, l.heightShare * half) : 6f * pt;
            float refr = l != null ? Math.min(l.refractionAmount * pt, l.amountShare * half) : 0.3f * half;
            int tint = l != null ? l.tint : 0;
            float gain = l != null ? l.gain : 1f;
            GlassParams.Builder b = GlassParams.builder()
                    .radius(rad)
                    .thickness(Math.max(0f, thick))
                    .refraction(Math.max(0f, refr))
                    .refractionCurve(2f)
                    .blur(2f)
                    .blurMix(1f)
                    .blurEdge(0f)
                    .tint(tint)
                    .tintMix((tint >>> 24) != 0 ? 0.75f : 0f)
                    .saturation(clamp(l != null ? l.saturation : 1.2f, 0f, 3f))
                    .contrast(clamp(l != null ? l.contrast : 1f, 0f, 3f))
                    .brightness(clamp(gain * dim * (1f + 0.12f * pressed), 0f, 3f))
                    .opacity(clamp(alpha, 0f, 1f))
                    .lightAngle(deg)
                    .highlightWidth(Math.max(1f, (l != null ? l.rimWidth : 0.67f) * pt * 2f))
                    .highlightStrength(clamp((l != null ? l.rimAlpha : 0.6f) * 0.5f, 0f, 2f))
                    .highlightFalloff(clamp(l != null ? l.rimFalloff : 3.5f, 0.05f, 10f))
                    .shadowWidth(Math.max(0f, (l != null ? l.innerRadius : 0f) * pt))
                    .shadowStrength(clamp(l != null ? l.innerAlpha : 0f, 0f, 2f))
                    .borderWidth(Math.max(0f, (l != null ? l.ringWidth : 1f) * pt * 0.5f))
                    .borderStrength(clamp(l != null ? l.ringAlpha : 0.35f, 0f, 1f));
            return b.build();
        }

        GlassParams base;
        switch (preset) {
            case CLEAR:
                base = GlassParams.clear(rad);
                break;
            case FROSTED:
                base = GlassParams.frosted(rad);
                break;
            case DARK:
                base = GlassParams.dark(rad, Resources.getSystem().getDisplayMetrics().density);
                break;
            default:
                base = GlassParams.liquid(rad);
                break;
        }
        // the presets are made for big panels: keep the refracting rim a rim on small buttons
        return base.toBuilder()
                .radius(rad)
                .thickness(Math.min(base.thickness, min * 0.25f))
                .refraction(Math.min(base.refraction, min * 0.15f))
                .brightness(clamp(base.brightness * dim * (1f + 0.12f * pressed), 0f, 3f))
                .opacity(clamp(alpha * base.opacity, 0f, 1f))
                .lightAngle(deg)
                .build();
    }

    private static float clamp(float v, float lo, float hi) {
        return v != v ? lo : Math.max(lo, Math.min(hi, v));
    }
}
