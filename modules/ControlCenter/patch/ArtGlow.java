package dev.flexy.controlcenter;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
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

    private ArtGlow() {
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
            float in = Math.min(w, h) * 0.004f;
            // 3.17: the glass's own outline (its continuous corner, at its radius): a plain
            // round rect stood out past the glass along the edges and fell short at the corner.
            IN.set(tile.left + in, tile.top + in, tile.right - in, tile.bottom - in);
            Capsule.path(CLIP, IN, Math.max(0f, r - in));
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
