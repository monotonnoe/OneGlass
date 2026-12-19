package dev.flexy.controlcenter;

import android.graphics.Canvas;
import android.graphics.Path;
import android.graphics.RecordingCanvas;
import android.graphics.RectF;
import android.graphics.RenderNode;
import android.graphics.RuntimeShader;

import com.owegv.glass.Glass;
import com.owegv.glass.GlassParams;

/**
 * 3.73: Glass by Owegv on the search field of the controls gallery, and nowhere else.
 *
 * GalleryGlass records the gallery (the list scrolling under the field) into its content
 * RenderNode. Here a node around the field replays that content and gets the SDK shader as
 * its RenderEffect, so the field refracts the live list like in the SDK demo. The shader is
 * compiled once; per frame only its uniforms change. Without the licence, with the style
 * "off" or after any error the stock blurred capsule draws as before.
 */
final class OwegvSearch {
    /** IOS: the stock search field values (blur, ground, veil), only the refraction from the SDK. */
    static final int OFF = 0, IOS = 1, LIQUID = 2, CLEAR = 3, FROSTED = 4, DARK = 5;

    private static final RenderNode NODE = new RenderNode("owegv-search");
    private static final Path CLIP = new Path();
    private static final RectF LOCAL = new RectF();
    private static RuntimeShader shader;
    private static boolean broken;

    private OwegvSearch() {}

    static boolean capsule(GalleryGlass g, Canvas c, RectF r, float radius, float blurPx, int ground,
                           int veil, float alpha, int w, int h) {
        if (broken || Owegv.preset == OFF || !Owegv.ready()) return false;
        if (g.content == null || r.width() <= 0f || r.height() <= 0f || !c.isHardwareAccelerated()) return false;
        if (alpha <= 0.001f) return true;
        try {
            float rad = Math.max(0f, Math.min(radius, Math.min(r.width(), r.height()) * 0.5f));
            GlassParams p = params(rad, r.width(), r.height(), blurPx);

            // the node covers the field plus room for the refracted and blurred samples
            float m = p.refraction + p.blur * 2f + p.thickness * 0.25f + 4f;
            int left = (int) Math.floor(Math.max(0f, r.left - m));
            int top = (int) Math.floor(Math.max(0f, r.top - m));
            int right = (int) Math.ceil(Math.min(Math.max(1, w), r.right + m));
            int bottom = (int) Math.ceil(Math.min(Math.max(1, h), r.bottom + m));
            if (right - left < 1 || bottom - top < 1) return false;
            LOCAL.set(r.left - left, r.top - top, r.right - left, r.bottom - top);

            if (shader == null) shader = Glass.createRuntimeShader(LOCAL, p);
            else Glass.updateShader(shader, LOCAL, p);

            NODE.setPosition(left, top, right, bottom);
            RecordingCanvas rc = NODE.beginRecording(right - left, bottom - top);
            try {
                rc.drawColor(ground);
                rc.translate(-left, -top);
                rc.drawRenderNode(g.content);
            } finally {
                NODE.endRecording();
            }
            NODE.setRenderEffect(Glass.createEffect(shader));

            int save = c.save();
            try {
                CLIP.rewind();
                CLIP.addRoundRect(r, rad, rad, Path.Direction.CW);
                c.clipPath(CLIP);
                if (alpha < 0.999f) c.saveLayerAlpha(r, Math.round(255f * alpha));
                c.drawRenderNode(NODE);
                // the stock veil over the glass, as GalleryGlass draws it over its blur
                if (Owegv.preset == IOS && (veil >>> 24) != 0) c.drawColor(veil);
            } finally {
                c.restoreToCount(save);
            }
            return true;
        } catch (Throwable t) {
            broken = true;
            XLog.e("owegv search", t);
            return false;
        }
    }

    private static GlassParams params(float rad, float w, float h, float blurPx) {
        float min = Math.min(w, h);
        if (Owegv.preset == IOS) {
            // EditGallery.drawSearch draws its own 0.68 pt outline and lit rim on top, so the
            // SDK adds no border, highlight or shadow: only its refraction and blur
            return GlassParams.builder()
                    .radius(rad)
                    .thickness(min * 0.3f)
                    .refraction(min * 0.14f)
                    .refractionCurve(1.6f)
                    .blur(Math.max(0f, blurPx * 0.5f))
                    .blurMix(1f)
                    .blurEdge(0.3f)
                    .tint(0)
                    .tintMix(0f)
                    .saturation(1f)
                    .brightness(1f)
                    .contrast(1f)
                    .opacity(1f)
                    .highlightStrength(0f)
                    .shadowStrength(0f)
                    .borderWidth(0f)
                    .borderStrength(0f)
                    .build();
        }
        GlassParams base;
        switch (Owegv.preset) {
            case CLEAR:
                base = GlassParams.clear(rad);
                break;
            case FROSTED:
                base = GlassParams.frosted(rad);
                break;
            case DARK:
                base = GlassParams.dark(rad, android.content.res.Resources.getSystem().getDisplayMetrics().density);
                break;
            default:
                base = GlassParams.liquid(rad);
                break;
        }
        // the field draws its own outline: no second border from the preset
        return base.toBuilder()
                .radius(rad)
                .thickness(Math.min(base.thickness, min * 0.3f))
                .refraction(Math.min(base.refraction, min * 0.2f))
                .borderWidth(0f)
                .borderStrength(0f)
                .build();
    }
}
