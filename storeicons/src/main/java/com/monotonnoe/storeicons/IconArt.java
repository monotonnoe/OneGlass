package com.monotonnoe.storeicons;

import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.BitmapShader;
import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.Shader;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.util.List;

/**
 * The App Store icon (a square picture) cut to the iPhone's icon shape: a rounded square with
 * continuous corners of 0.2237 of its side, filling the picture, transparent outside it.
 */
final class IconArt {
    static final int PACK_SIZE = 432;
    private static final float CORNER = 0.2237f;

    private IconArt() {
    }

    /** The shaped icon, {@code size} px square, or null when the picture cannot be read. */
    static Bitmap shaped(File art, int size) {
        BitmapFactory.Options o = new BitmapFactory.Options();
        o.inJustDecodeBounds = true;
        BitmapFactory.decodeFile(art.getPath(), o);
        if (o.outWidth <= 0) return null;
        o.inJustDecodeBounds = false;
        o.inSampleSize = 1;
        while (o.outWidth / (o.inSampleSize * 2) >= size) o.inSampleSize *= 2;
        Bitmap src = BitmapFactory.decodeFile(art.getPath(), o);
        if (src == null) return null;
        Bitmap out = shape(src, size);
        src.recycle();
        return out;
    }

    static Bitmap shape(Bitmap src, int size) {
        Bitmap out = Bitmap.createBitmap(size, size, Bitmap.Config.ARGB_8888);
        Canvas c = new Canvas(out);
        BitmapShader shader = new BitmapShader(src, Shader.TileMode.CLAMP, Shader.TileMode.CLAMP);
        Matrix m = new Matrix();
        m.setScale(size / (float) src.getWidth(), size / (float) src.getHeight());
        shader.setLocalMatrix(m);
        Paint p = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
        p.setShader(shader);
        RectF r = new RectF(0, 0, size, size);
        c.drawPath(ContinuousCorners.path(new Path(), r, CORNER * size), p);
        return out;
    }

    static byte[] png(Bitmap b) {
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        b.compress(Bitmap.CompressFormat.PNG, 100, out);
        return out.toByteArray();
    }

    /** The pack's own icon: up to four of its icons in a grid, as an iPhone folder. */
    static Bitmap mosaic(List<Bitmap> icons, int size) {
        Bitmap out = Bitmap.createBitmap(size, size, Bitmap.Config.ARGB_8888);
        Canvas c = new Canvas(out);
        Paint bg = new Paint(Paint.ANTI_ALIAS_FLAG);
        bg.setColor(0xFFE9ECF2);
        c.drawPath(ContinuousCorners.path(new Path(), new RectF(0, 0, size, size), CORNER * size), bg);
        float pad = size * 0.14f;
        float gap = size * 0.06f;
        float cell = (size - 2 * pad - gap) / 2f;
        Paint p = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
        for (int i = 0; i < Math.min(4, icons.size()); i++) {
            float x = pad + (i % 2) * (cell + gap);
            float y = pad + (i / 2) * (cell + gap);
            c.drawBitmap(icons.get(i), null, new RectF(x, y, x + cell, y + cell), p);
        }
        return out;
    }
}
