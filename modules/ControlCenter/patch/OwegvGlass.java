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
    static final int OFF = 0, LIQUID = 1, CLEAR = 2, FROSTED = 3, DARK = 4;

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
        GlassParams p = params(rad, min, alpha, g, press);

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

    private static GlassParams params(float rad, float min, float alpha, Glass g, Glass.Press press) {
        GlassParams base;
        switch (Owegv.preset) {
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
        float deg = (float) Math.toDegrees(Math.atan2(g.lightY, g.lightX));
        if (!(deg == deg)) deg = 270f;
        float pressed = press != null && press.progress != null ? Math.max(0f, Math.min(1f, press.progress.value)) : 0f;
        GlassParams.Builder b = base.toBuilder()
                .radius(rad)
                .thickness(Math.min(base.thickness, min * 0.5f))
                .refraction(Math.min(base.refraction, min * 0.35f))
                .opacity(Math.max(0f, Math.min(1f, alpha * base.opacity)))
                .lightAngle(deg);
        if (pressed > 0f) b.brightness(base.brightness * (1f + 0.12f * pressed));
        return b.build();
    }
}
