package dev.flexy.controlcenter;

import android.graphics.Canvas;
import android.graphics.Path;
import android.graphics.RecordingCanvas;
import android.graphics.RectF;
import android.graphics.RenderEffect;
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
    /** IOS (shown as "Owegv"): the SDK owner's own example settings from the integration guide. */
    static final int OFF = 0, IOS = 1, LIQUID = 2, CLEAR = 3, FROSTED = 4, DARK = 5;

    private static final RenderNode NODE = new RenderNode("owegv-search");
    private static final Path CLIP = new Path();
    private static final RectF LOCAL = new RectF();
    private static RuntimeShader shader;
    private static boolean broken;
    private static boolean drew;

    /** True when the last capsule() was drawn by the SDK (EditGallery skips its own rim). */
    static boolean drew() {
        return drew;
    }

    private OwegvSearch() {}

    static boolean capsule(GalleryGlass g, Canvas c, RectF r, float radius, float blurPx, int ground,
                           int veil, float alpha, int w, int h) {
        drew = false;
        if (Owegv.preset == OFF) return false;
        // 3.78: the GPU SDK (own Vulkan renderer in a TextureView over the field) goes first
        if (OwegvGpu.capsule(g, c, r, ground, alpha)) {
            drew = true;
            return true;
        }
        if (broken || !Owegv.ready()) return false;
        if (g.content == null || r.width() <= 0f || r.height() <= 0f || !c.isHardwareAccelerated()) return false;
        if (alpha <= 0.001f) return true;
        try {
            float rad = Math.max(0f, Math.min(radius, Math.min(r.width(), r.height()) * 0.5f));
            GlassParams p = params(rad, r.width(), r.height(), blurPx, veil);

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
            RenderEffect glass = Glass.createEffect(shader);
            NODE.setRenderEffect(glass);

            int save = c.save();
            try {
                CLIP.rewind();
                CLIP.addRoundRect(r, rad, rad, Path.Direction.CW);
                c.clipPath(CLIP);
                if (alpha < 0.999f) c.saveLayerAlpha(r, Math.round(255f * alpha));
                c.drawRenderNode(NODE);
            } finally {
                c.restoreToCount(save);
            }
            drew = true;
            return true;
        } catch (Throwable t) {
            broken = true;
            XLog.e("owegv search", t);
            return false;
        }
    }

    private static GlassParams params(float rad, float w, float h, float blurPx, int veil) {
        if (Owegv.preset == IOS) {
            // exactly the SDK owner's example ("Настройка внешнего вида" in the integration
            // guide); only the corners are the field's own capsule radius
            return GlassParams.liquid(rad).toBuilder()
                    .radius(rad)
                    .thickness(42f)
                    .refraction(22f)
                    .refractionCurve(1f)
                    .blur(10f)
                    .blurMix(0.85f)
                    .blurEdge(0.6f)
                    .tint(0x331A2130)
                    .tintMix(0.55f)
                    .saturation(1.15f)
                    .brightness(1.05f)
                    .contrast(1f)
                    .opacity(0.95f)
                    .lightAngle(270f)
                    .highlightWidth(16f)
                    .highlightStrength(0.3f)
                    .highlightFalloff(2.6f)
                    .highlightColor(0xFFFFFFFF)
                    .shadowWidth(16f)
                    .shadowStrength(0.16f)
                    .shadowFalloff(2.2f)
                    .shadowColor(0xFF000000)
                    .borderWidth(2f)
                    .borderStrength(0.35f)
                    .borderColors(0xFFFFFFFF, 0xFF737373)
                    .build();
        }
        // the SDK presets as they come, only the corners are the field's
        switch (Owegv.preset) {
            case CLEAR:
                return GlassParams.clear(rad);
            case FROSTED:
                return GlassParams.frosted(rad);
            case DARK:
                return GlassParams.dark(rad, android.content.res.Resources.getSystem().getDisplayMetrics().density);
            default:
                return GlassParams.liquid(rad);
        }
    }
}
