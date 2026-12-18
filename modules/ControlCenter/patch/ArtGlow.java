/*
 * OneGlass — proprietary. Copyright (c) 2026 OneGlass. All rights reserved.
 * Licensed, not sold; see the LICENSE at the repository root. No reverse
 * engineering, derivative works or redistribution, including ports or
 * adaptations to other vendor firmwares such as Transsion HiOS / XOS / itel OS.
 */
package dev.flexy.controlcenter;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RadialGradient;
import android.graphics.RectF;
import android.graphics.Shader;

/**
 * Added by a local patch (3.16). The Now Playing tile takes a glow of its cover's colour, as
 * iOS's Control Center does: measured on the user's iOS screenshot, the tile's grey turns
 * toward the cover's mean colour by 0.65 at most, in an elliptic Gaussian centred at 25 % of
 * the tile's width and 15 % of its height (by the cover), 0.45 of its width by 0.40 of its
 * height to 1/e. Drawn over the tile's glass, under its contents.
 * <p>3.36: the large player, whose cover fills the tile but for a 25 pt margin, gets an even
 * tint instead (the Gaussian left a grey strip along the cover's far sides and round its lower
 * corners): the cover's colour at 0.6 down to 25 pt below the cover, then fading out over the
 * controls by a half Gaussian.
 * <p>3.38: that tint reaches the glass's very edge (it stopped 0.4 % short of it, a grey ring
 * along the edge and round the corners), is stronger (0.7, the background showed through in
 * patches), and the expanded player (opened by a long press, MediaExpanded) gets it too.
 * <p>3.39: the small tiles' glow too reaches the glass's edge (the same grey ring).
 */
final class ArtGlow {
    private static final float CX = 0.25f;
    private static final float CY = 0.15f;
    private static final float SX = 0.45f;
    private static final float SY = 0.40f;
    private static final float PEAK = 0.65f;
    /** The glow's ring stops (in 1/e radii) and their Gaussian weights. */
    private static final float[] STOPS = {0f, 0.25f, 0.5f, 0.75f, 1f, 1.25f, 1.5f, 1.75f, 2f, 2.5f};

    private static Bitmap colourOf;
    private static int colour;
    private static final Paint PAINT = new Paint(Paint.ANTI_ALIAS_FLAG);
    private static final Path CLIP = new Path();
    private static final RectF IN = new RectF();
    private static final Matrix M = new Matrix();
    private static RadialGradient shader;
    private static int shaderColour;
    private static final float EVEN = 0.7f;
    private static final RectF ART = new RectF();
    private static LinearGradient even;
    private static int evenColour;
    private static float evenTop = Float.NaN;
    private static float evenFull = Float.NaN;
    private static float evenEnd = Float.NaN;

    private ArtGlow() {
    }

    /**
     * MediaExpanded.drawContent: the expanded player's panel {@code rect} (laid out at {@code to},
     * its cover {@code art} there), corner {@code radius}, at the content's {@code alpha}.
     */
    static void drawPanel(Canvas c, RectF rect, RectF to, float radius, float alpha, RectF art) {
        try {
            if (rect == null || to == null || art == null || rect.isEmpty()) return;
            float dx = rect.centerX() - to.centerX();
            float dy = rect.top - to.top;
            ART.set(art.left + dx, art.top + dy, art.right + dx, art.bottom + dy);
            float r = Math.min(radius, Math.min(rect.width(), rect.height()) / 2f);
            draw(c, rect, r, alpha, ART);
        } catch (Throwable t) {
            // no glow
        }
    }

    /** As below; {@code art} is the player's cover: a large one gets the even tint round it. */
    static void draw(Canvas c, RectF tile, float r, float alpha, RectF art) {
        if (art == null || tile == null || art.isEmpty() || art.width() < 0.5f * tile.width()) {
            draw(c, tile, r, alpha);
            return;
        }
        try {
            if (tile.isEmpty() || alpha <= 0.001f) return;
            Bitmap bmp = Media.art();
            if (bmp == null || bmp.isRecycled()) return;
            int col = colourOf(bmp);
            float m = Math.max(0f, art.left - tile.left);
            float full = Math.min(tile.bottom, art.bottom + m);
            float end = Math.min(tile.bottom + 1f, full + Math.max(2f * m, 0.5f * art.height()));
            if (end <= full) end = full + 1f;
            if (even == null || evenColour != col || evenTop != tile.top || evenFull != full
                    || evenEnd != end) {
                int n = 8;
                int[] cols = new int[n + 2];
                float[] pos = new float[n + 2];
                float span = end - tile.top;
                cols[0] = Color.argb(Math.round(255f * EVEN), Color.red(col), Color.green(col), Color.blue(col));
                pos[0] = 0f;
                for (int i = 0; i <= n; i++) {
                    float k = i / (float) n;
                    float w = i == n ? 0f : (float) Math.exp(-4.0 * k * k);
                    cols[i + 1] = Color.argb(Math.round(255f * EVEN * w), Color.red(col),
                            Color.green(col), Color.blue(col));
                    pos[i + 1] = (full - tile.top + k * (end - full)) / span;
                }
                even = new LinearGradient(0f, tile.top, 0f, end, cols, pos, Shader.TileMode.CLAMP);
                evenColour = col;
                evenTop = tile.top;
                evenFull = full;
                evenEnd = end;
            }
            PAINT.setShader(even);
            PAINT.setAlpha(Math.round(255f * Math.min(1f, alpha)));
            int save = c.save();
            // to the glass's own edge, under its dark hairline: no grey ring left inside it
            IN.set(tile);
            Capsule.path(CLIP, IN, Math.max(0f, r));
            c.clipPath(CLIP);
            c.drawRect(tile, PAINT);
            c.restoreToCount(save);
        } catch (Throwable t) {
            // no glow
        }
    }

    /** The glow over {@code tile} (its glass's corner radius {@code r}), at the tile's {@code alpha}. */
    static void draw(Canvas c, RectF tile, float r, float alpha) {
        try {
            if (tile == null || tile.isEmpty() || alpha <= 0.001f) return;
            Bitmap art = Media.art();
            if (art == null || art.isRecycled()) return;
            int col = colourOf(art);
            if (shader == null || shaderColour != col) {
                int[] cols = new int[STOPS.length];
                for (int i = 0; i < STOPS.length; i++) {
                    float w = (float) Math.exp(-STOPS[i] * STOPS[i]);
                    if (i == STOPS.length - 1) w = 0f;
                    cols[i] = Color.argb(Math.round(255f * PEAK * w), Color.red(col),
                            Color.green(col), Color.blue(col));
                }
                float[] pos = new float[STOPS.length];
                for (int i = 0; i < pos.length; i++) pos[i] = STOPS[i] / STOPS[STOPS.length - 1];
                shader = new RadialGradient(0f, 0f, STOPS[STOPS.length - 1], cols, pos,
                        Shader.TileMode.CLAMP);
                shaderColour = col;
            }
            float w = tile.width();
            float h = tile.height();
            M.reset();
            M.setScale(SX * w, SY * h);
            M.postTranslate(tile.left + CX * w, tile.top + CY * h);
            shader.setLocalMatrix(M);
            PAINT.setShader(shader);
            PAINT.setAlpha(Math.round(255f * Math.min(1f, alpha)));
            int save = c.save();
            // 3.17: the glass's own outline (its continuous corner, at its radius): a plain
            // round rect stood out past the glass along the edges and fell short at the corner.
            // 3.39: right on that outline, no inset (it left a grey ring along the edge).
            IN.set(tile);
            Capsule.path(CLIP, IN, Math.max(0f, r));
            c.clipPath(CLIP);
            c.drawRect(tile, PAINT);
            c.restoreToCount(save);
        } catch (Throwable t) {
            // no glow
        }
    }

    /** The cover's mean colour (bright covers held down, so the glow stays a tint). */
    private static int colourOf(Bitmap art) {
        if (art == colourOf) return colour;
        long r = 0;
        long g = 0;
        long b = 0;
        int n = 0;
        // 3.26: a hardware cover's software copy is given back too (it was left to the GC, a
        // full-size bitmap for every new cover).
        Bitmap soft = art.getConfig() == Bitmap.Config.HARDWARE
                ? art.copy(Bitmap.Config.ARGB_8888, false) : art;
        if (soft == null) return colour;
        Bitmap s = Bitmap.createScaledBitmap(soft, 16, 16, true);
        if (soft != art && soft != s) soft.recycle();
        for (int y = 0; y < 16; y++) {
            for (int x = 0; x < 16; x++) {
                int p = s.getPixel(x, y);
                if (Color.alpha(p) < 128) continue;
                r += Color.red(p);
                g += Color.green(p);
                b += Color.blue(p);
                n++;
            }
        }
        if (s != art) s.recycle();
        float fr = n > 0 ? r / (float) n : 0f;
        float fg = n > 0 ? g / (float) n : 0f;
        float fb = n > 0 ? b / (float) n : 0f;
        float lum = 0.299f * fr + 0.587f * fg + 0.114f * fb;
        if (lum > 140f) {
            float k = 140f / lum;
            fr *= k;
            fg *= k;
            fb *= k;
        }
        colour = Color.rgb(Math.round(fr), Math.round(fg), Math.round(fb));
        colourOf = art;
        return colour;
    }
}