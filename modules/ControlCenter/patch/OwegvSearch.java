package dev.flexy.controlcenter;

import android.graphics.Canvas;
import android.graphics.Path;
import android.graphics.RecordingCanvas;
import android.graphics.RectF;
import android.graphics.RenderEffect;
import android.graphics.RenderNode;
import android.graphics.Shader;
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
    private static boolean drew;
    private static RenderEffect frost;
    private static float frostPx = -1f;

    /** True when the last capsule() was drawn by the SDK (EditGallery skips its own rim). */
    static boolean drew() {
        return drew;
    }

    private OwegvSearch() {}

    static boolean capsule(GalleryGlass g, Canvas c, RectF r, float radius, float blurPx, int ground,
                           int veil, float alpha, int w, int h) {
        drew = false;
        if (broken || Owegv.preset == OFF || !Owegv.ready()) return false;
        if (g.content == null || r.width() <= 0f || r.height() <= 0f || !c.isHardwareAccelerated()) return false;
        if (alpha <= 0.001f) return true;
        try {
            float rad = Math.max(0f, Math.min(radius, Math.min(r.width(), r.height()) * 0.5f));
            GlassParams p = params(rad, r.width(), r.height(), blurPx, veil);

            // the node covers the field plus room for the refracted and blurred samples
            boolean stockBlur = Owegv.preset == IOS && blurPx > 0f;
            float m = p.refraction + p.blur * 2f + p.thickness * 0.25f + 4f + (stockBlur ? blurPx * 2f : 0f);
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
            if (stockBlur) {
                // the stock field's 17 pt frost first, then the SDK glass over the frosted list:
                // what scrolls under the field stays a soft blur, not readable doubled text
                if (frost == null || frostPx != blurPx) {
                    frost = RenderEffect.createBlurEffect(blurPx, blurPx, Shader.TileMode.CLAMP);
                    frostPx = blurPx;
                }
                glass = RenderEffect.createChainEffect(glass, frost);
            }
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
        float min = Math.min(w, h);
        float pt = blurPx / 17f; // GalleryGlass gets 17 pt of blur
        if (Owegv.preset == IOS) {
            // everything from the SDK, with the stock field's values: its 17 pt blur, its grey
            // veil as the glass colour, its 0.68 pt outline as the border, the lit top rim
            // as the highlight; plus the SDK refraction and inner shadow
            return GlassParams.builder()
                    .radius(rad)
                    .thickness(min * 0.3f)
                    .refraction(min * 0.14f)
                    .refractionCurve(1.6f)
                    .blur(2f)
                    .blurMix(1f)
                    .blurEdge(0.3f)
                    .tint(veil != 0 ? veil : 0x66616161)
                    .tintMix(0.6f)
                    .saturation(1f)
                    .brightness(1f)
                    .contrast(1f)
                    .opacity(1f)
                    .lightAngle(270f)
                    .highlightWidth(Math.max(1f, 3f * pt))
                    .highlightStrength(0.3f)
                    .highlightFalloff(2.6f)
                    .highlightColor(0xFFFFFFFF)
                    .shadowWidth(Math.max(1f, 6f * pt))
                    .shadowStrength(0.16f)
                    .shadowFalloff(2.2f)
                    .shadowColor(0xFF000000)
                    .borderWidth(Math.max(1f, 0.68f * pt))
                    .borderStrength(0.35f)
                    .borderColors(0xFFFFFFFF, 0xFF737373)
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
        return base.toBuilder()
                .radius(rad)
                .thickness(Math.min(base.thickness, min * 0.3f))
                .refraction(Math.min(base.refraction, min * 0.2f))
                .build();
    }
}
