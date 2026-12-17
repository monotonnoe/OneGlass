package com.monotonnoe.oneglass.engine;

import android.graphics.Outline;
import android.graphics.Path;
import android.os.Build;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewOutlineProvider;

import java.lang.reflect.Field;
import java.util.HashMap;
import java.util.Map;
import java.util.WeakHashMap;

/**
 * iPhone widget corners for One UI's widgets. 9.33: measured on the user's iPhone reference
 * (small widget 449 px wide on the 1080 px screen): each corner is a superellipse
 * |x|^3 + |y|^3 = R^3 that leaves the straight side 0.238 of the small widget's side from the
 * corner (0.34 px RMS from the screenshot's edge). Larger widgets keep the small one's
 * corner. The widget itself is clipped to that shape, and its glass takes the same shape.
 */
final class WidgetCorners {
    /** How far the corner reaches along each side, over the side of a small (2×2) widget. */
    static final float RATIO = 0.238f;
    /** The corner's superellipse exponent. */
    static final float N = 3.0f;
    /**
     * The circular radius with the same inset at the diagonal, over R: (1 - 2^(-1/3)) /
     * (1 - 2^(-1/2)). For outlines that can only be circular, and the glass's base radius.
     */
    static final float CIRCLE = 0.7037f;
    private static final int STEPS = 32;
    private static final float[] COS = new float[STEPS + 1];
    private static final float[] SIN = new float[STEPS + 1];

    static {
        for (int i = 0; i <= STEPS; i++) {
            double t = Math.PI / 2 * i / STEPS;
            COS[i] = (float) Math.pow(Math.cos(t), 2.0 / N);
            SIN[i] = (float) Math.pow(Math.sin(t), 2.0 / N);
        }
        COS[STEPS] = 0f;
        SIN[0] = 0f;
    }
    private static final Map<View, Provider> PROVIDERS = new WeakHashMap<>();
    private static final Map<Class<?>, Field[]> SPAN_FIELDS = new HashMap<>();

    private WidgetCorners() {
    }

    /** The corner radius for a widget of this size and span (cells across and down). */
    static float radius(float w, float h, int[] span) {
        float cells = Math.max(1, Math.min(span[0], span[1]));
        // The side of a 2×2 widget on this grid: iOS keeps the radius of the small widget.
        float small = Math.min(w / span[0], h / span[1]) * 2f;
        if (cells < 2) small = Math.min(w, h);
        return Math.min(RATIO * small, Math.min(w, h) / 2f);
    }

    /** The rect (0, 0, w, h) with superellipse corners reaching r along each side. */
    static Path path(float w, float h, float r) {
        Path p = new Path();
        r = Math.min(r, Math.min(w, h) / 2f);
        if (r <= 0f) {
            p.addRect(0, 0, w, h, Path.Direction.CW);
            return p;
        }
        // Clockwise from the top-left corner's end on the top side; each corner is drawn
        // from the side it comes from to the next: (cx + ux*r*c + vx*r*s, ...).
        p.moveTo(r, 0);
        corner(p, w - r, r, 0, -1, 1, 0, r);
        corner(p, w - r, h - r, 1, 0, 0, 1, r);
        corner(p, r, h - r, 0, 1, -1, 0, r);
        corner(p, r, r, -1, 0, 0, -1, r);
        p.close();
        return p;
    }

    /** A corner about (cx, cy) from the direction u to the direction v. */
    private static void corner(Path p, float cx, float cy, int ux, int uy, int vx, int vy, float r) {
        for (int i = 0; i <= STEPS; i++) {
            float a = r * COS[i];
            float b = r * SIN[i];
            p.lineTo(cx + ux * a + vx * b, cy + uy * a + vy * b);
        }
    }

    private static Path lastPath;
    private static float lastW;
    private static float lastH;
    private static float lastR;

    /**
     * {@link #path}, kept for the last size asked: widgets are redrawn often, and most are
     * the same size. Main thread; the path must not be changed.
     */
    static Path cachedPath(float w, float h, float r) {
        if (lastPath == null || w != lastW || h != lastH || r != lastR) {
            lastPath = path(w, h, r);
            lastW = w;
            lastH = h;
            lastR = r;
        }
        return lastPath;
    }

    /** A widget's span in cells from its cell's layout params, 2×2 when they do not say. */
    static int[] span(ViewGroup.LayoutParams lp) {
        if (lp == null) return new int[]{2, 2};
        Class<?> c = lp.getClass();
        Field[] f = SPAN_FIELDS.get(c);
        if (f == null) {
            f = new Field[2];
            for (Class<?> k = c; k != null && k != Object.class; k = k.getSuperclass()) {
                for (Field field : k.getDeclaredFields()) {
                    String n = field.getName();
                    if (field.getType() != int.class) continue;
                    int axis = n.equals("cellHSpan") ? 0 : n.equals("cellVSpan") ? 1 : -1;
                    if (axis >= 0 && f[axis] == null) {
                        field.setAccessible(true);
                        f[axis] = field;
                    }
                }
            }
            SPAN_FIELDS.put(c, f);
        }
        try {
            if (f[0] != null && f[1] != null) {
                int x = f[0].getInt(lp);
                int y = f[1].getInt(lp);
                if (x > 0 && y > 0) return new int[]{x, y};
            }
        } catch (Throwable ignored) {
            // Fall back to a small widget.
        }
        return new int[]{2, 2};
    }

    /**
     * Clips {@code host} to the iOS shape (or gives it back One UI's outline when the setting
     * is off). One UI may set its own outline again: checked at every draw.
     */
    static void apply(View host, int[] span, boolean on) {
        ViewOutlineProvider current = host.getOutlineProvider();
        Provider mine = PROVIDERS.get(host);
        if (!on) {
            if (mine != null && current == mine) {
                host.setOutlineProvider(mine.previous);
                host.invalidateOutline();
            }
            return;
        }
        if (mine == null || current != mine) {
            mine = new Provider(current == mine ? null : current);
            PROVIDERS.put(host, mine);
            host.setOutlineProvider(mine);
            host.setClipToOutline(true);
        }
        if (mine.span[0] != span[0] || mine.span[1] != span[1]) {
            mine.span = span;
            host.invalidateOutline();
        }
        if (!host.getClipToOutline()) host.setClipToOutline(true);
    }

    private static final class Provider extends ViewOutlineProvider {
        final ViewOutlineProvider previous;
        int[] span = {2, 2};

        Provider(ViewOutlineProvider previous) {
            this.previous = previous;
        }

        @Override
        public void getOutline(View v, Outline o) {
            float w = v.getWidth();
            float h = v.getHeight();
            float r = radius(w, h, span);
            if (Build.VERSION.SDK_INT >= 33) {
                // Clipping to a path outline works from Android 13.
                o.setPath(cachedPath(w, h, r));
            } else {
                o.setRoundRect(0, 0, Math.round(w), Math.round(h), r * CIRCLE);
            }
        }
    }
}
