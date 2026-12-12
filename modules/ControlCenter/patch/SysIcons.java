package dev.flexy.controlcenter;

import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorMatrix;
import android.graphics.ColorMatrixColorFilter;
import android.graphics.Paint;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import java.lang.ref.WeakReference;
import java.util.List;

/**
 * Added by a local patch. The Control Center's and the notification center's status rows draw the real status bar's
 * right group (system_icons: speed, icons, battery, as the icon module styles them; Wi-Fi and cellular left out)
 * instead of their own icons, light on the dark panels (inverted when the status bar's icons are dark).
 */
final class SysIcons {
    private static WeakReference<View> icons = new WeakReference<>(null);
    private static WeakReference<View> clock = new WeakReference<>(null);
    private static boolean ok;
    private static long lookedAt;
    private static final Paint LAYER = new Paint();
    private static final ColorMatrix INVERT = new ColorMatrix(new float[] {
        -1, 0, 0, 0, 255, 0, -1, 0, 0, 255, 0, 0, -1, 0, 255, 0, 0, 0, 1, 0});
    /** 3.24: one filter for good instead of a new one every frame. */
    private static final ColorMatrixColorFilter INVERT_FILTER = new ColorMatrixColorFilter(INVERT);
    /**
     * 3.24: whether an icon view is Wi-Fi or cellular, found once per view (class name and a reflective
     * getSlot() call were looked up for every icon on every frame).
     */
    private static final java.util.WeakHashMap<View, Boolean> NET = new java.util.WeakHashMap<>();
    /** 3.24: the cut-outs and the kept left edge, until the icons' layout changes. */
    private static View cutFor;
    private static int cutSig;
    private static float[] cut;
    private static float cutKept;

    private SysIcons() {
    }

    static boolean ok() {
        return ok;
    }

    /** Draws the group with its right edge at right and its middle at cy; returns its left edge (ok() tells if drawn). */
    static float drawRight(Canvas canvas, CCView cc, float right, float cy, float alpha) {
        ok = false;
        try {
            View v = icons.get();
            if (v == null || !v.isAttachedToWindow()) {
                long now = android.os.SystemClock.uptimeMillis();
                if (now - lookedAt < 2000L) {
                    return right;
                }
                lookedAt = now;
                find();
                v = icons.get();
            }
            if (v == null || v.getWidth() <= 0 || v.getHeight() <= 0 || !(v instanceof ViewGroup)) {
                return right;
            }
            ViewGroup g = (ViewGroup) v;
            float minLeft = v.getWidth();
            for (int i = 0; i < g.getChildCount(); i++) {
                View c = g.getChildAt(i);
                if (c.getVisibility() == View.VISIBLE && c.getWidth() > 0) {
                    minLeft = Math.min(minLeft, c.getLeft() + c.getTranslationX());
                }
            }
            float w = v.getWidth();
            float h = v.getHeight();
            float left = right - w;
            float top = cy - h / 2.0f;
            LAYER.setAlpha(Math.round(Math.max(0.0f, Math.min(1.0f, alpha)) * 255.0f));
            LAYER.setColorFilter(darkIcons() ? INVERT_FILTER : null);
            int sig = sig(g, 0) * 31 + Float.floatToIntBits(w);
            if (v != cutFor || sig != cutSig) {
                cut = network(g, w);
                cutKept = w;
                if (cut != null) {
                    java.util.ArrayList<float[]> items = new java.util.ArrayList<>();
                    collect(g, 0.0f, 0, items);
                    for (float[] it : items) {
                        if (it[2] == 0.0f) {
                            cutKept = Math.min(cutKept, it[0] + shiftAt(cut, it[0]));
                        }
                    }
                }
                cutFor = v;
                cutSig = sig;
            }
            float[] cut = SysIcons.cut;
            int save = canvas.saveLayer(left - w * 0.1f, top - h * 0.2f, right + w * 0.1f, top + h * 1.2f, LAYER);
            if (cut == null) {
                canvas.translate(left, top);
                v.draw(canvas);
            } else {
                // Wi-Fi and cellular are left out: the group is drawn piece by piece between the cut-out ranges, each
                // piece moved right by the room the cut-outs to its right freed, so the rest closes up on the battery.
                float shift = 0.0f;
                float end = w * 1.1f;
                for (int i = cut.length - 2; i >= -2; i -= 2) {
                    float start = i >= 0 ? cut[i + 1] : -w * 0.1f;
                    if (end > start) {
                        int s = canvas.save();
                        canvas.translate(left + shift, top);
                        canvas.clipRect(start, -h * 0.2f, end, h * 1.2f);
                        v.draw(canvas);
                        canvas.restoreToCount(s);
                    }
                    if (i < 0) {
                        break;
                    }
                    shift += cut[i + 1] - cut[i];
                    end = cut[i];
                }
                minLeft = cutKept;
            }
            canvas.restoreToCount(save);
            ok = true;
            return left + minLeft;
        } catch (Throwable th) {
            XLog.e("sys icons", th);
            return right;
        }
    }

    /**
     * The x ranges (group coordinates, sorted, as start/end pairs) of the Wi-Fi and cellular icons, each running up to
     * the next visible icon to its right so the spacing goes with it; null when there are none.
     */
    private static float[] network(ViewGroup g, float w) {
        java.util.ArrayList<float[]> items = new java.util.ArrayList<>();
        collect(g, 0.0f, 0, items);
        if (items.isEmpty()) {
            return null;
        }
        java.util.Collections.sort(items, (a, b) -> Float.compare(a[0], b[0]));
        java.util.ArrayList<Float> out = new java.util.ArrayList<>();
        for (int i = 0; i < items.size(); i++) {
            float[] it = items.get(i);
            if (it[2] == 0.0f) {
                continue;
            }
            float start = it[0];
            float end = i + 1 < items.size() ? Math.max(it[1], items.get(i + 1)[0]) : it[1];
            if (!out.isEmpty() && start <= out.get(out.size() - 1)) {
                out.set(out.size() - 1, Math.max(end, out.get(out.size() - 1)));
            } else {
                out.add(start);
                out.add(end);
            }
        }
        if (out.isEmpty()) {
            return null;
        }
        float[] r = new float[out.size()];
        for (int i = 0; i < r.length; i++) {
            r[i] = Math.max(0.0f, Math.min(w, out.get(i)));
        }
        return r;
    }

    /** Visible icons as {left, right, isNetwork}; descends into containers that are not icons themselves. */
    private static void collect(ViewGroup g, float x, int depth, java.util.List<float[]> items) {
        for (int i = 0; i < g.getChildCount(); i++) {
            View c = g.getChildAt(i);
            if (c.getVisibility() != View.VISIBLE || c.getWidth() <= 0 || c.getAlpha() <= 0.0f) {
                continue;
            }
            float l = x + c.getLeft() + c.getTranslationX() - g.getScrollX();
            boolean net = isNetwork(c);
            if (!net && depth < 3 && c instanceof ViewGroup && !isIcon(c)) {
                collect((ViewGroup) c, l, depth + 1, items);
            } else {
                items.add(new float[] {l, l + c.getWidth(), net ? 1.0f : 0.0f});
            }
        }
    }

    private static boolean isIcon(View c) {
        String n = c.getClass().getSimpleName().toLowerCase(java.util.Locale.ROOT);
        return n.contains("icon") && !n.contains("container") || n.contains("battery");
    }

    /** A cheap fingerprint of the icons' layout (positions, sizes, visibility), allocation-free. */
    private static int sig(ViewGroup g, int depth) {
        int h = g.getChildCount();
        for (int i = 0; i < g.getChildCount(); i++) {
            View c = g.getChildAt(i);
            h = h * 31 + c.getVisibility();
            h = h * 31 + c.getLeft();
            h = h * 31 + c.getWidth();
            h = h * 31 + Float.floatToIntBits(c.getTranslationX());
            h = h * 31 + (c.getAlpha() > 0.0f ? 1 : 0);
            h = h * 31 + System.identityHashCode(c);
            if (depth < 3 && c instanceof ViewGroup) {
                h = h * 31 + sig((ViewGroup) c, depth + 1);
            }
        }
        return h * 31 + g.getScrollX();
    }

    private static boolean isNetwork(View c) {
        Boolean known = NET.get(c);
        if (known != null) {
            return known;
        }
        boolean net = isNetworkSlow(c);
        NET.put(c, net);
        return net;
    }

    private static boolean isNetworkSlow(View c) {
        String n = c.getClass().getSimpleName().toLowerCase(java.util.Locale.ROOT);
        if (n.contains("container")) {
            return false;
        }
        if (n.contains("wifi") || n.contains("mobile")) {
            return true;
        }
        String slot = slot(c);
        return slot != null && (slot.startsWith("wifi") || slot.startsWith("mobile"));
    }

    private static String slot(View c) {
        try {
            Object s = c.getClass().getMethod("getSlot").invoke(c);
            return s instanceof String ? (String) s : null;
        } catch (Throwable ignored) {
            return null;
        }
    }

    /** How far a point at x moves right once the cut-outs to its right are closed up. */
    private static float shiftAt(float[] cut, float x) {
        float s = 0.0f;
        for (int i = 0; i + 1 < cut.length; i += 2) {
            if (cut[i] >= x) {
                s += cut[i + 1] - cut[i];
            }
        }
        return s;
    }

    private static boolean darkIcons() {
        View c = clock.get();
        if (c instanceof TextView) {
            int color = ((TextView) c).getCurrentTextColor();
            float lum = (0.299f * Color.red(color) + 0.587f * Color.green(color) + 0.114f * Color.blue(color)) / 255.0f;
            return lum < 0.5f;
        }
        return false;
    }

    private static void find() throws Exception {
        Class<?> g = Class.forName("android.view.WindowManagerGlobal");
        Object wmg = g.getMethod("getInstance").invoke(null);
        java.lang.reflect.Field f = g.getDeclaredField("mRoots");
        f.setAccessible(true);
        List<?> roots = (List<?>) f.get(wmg);
        for (Object r : roots) {
            View root = (View) r.getClass().getMethod("getView").invoke(r);
            if (root == null || !root.getClass().getName().endsWith("StatusBarWindowView")) {
                continue;
            }
            View i = byId(root, "system_icons");
            if (i != null) {
                icons = new WeakReference<>(i);
                clock = new WeakReference<>(byId(root, "clock"));
                XLog.i("sys icons: the status bar's system_icons drawn in the panels' status rows");
                return;
            }
        }
    }

    private static View byId(View v, String name) {
        try {
            if (v.getId() > 0 && name.equals(v.getResources().getResourceEntryName(v.getId()))) {
                return v;
            }
        } catch (Throwable ignored) {
        }
        if (v instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) v;
            for (int i = 0; i < g.getChildCount(); i++) {
                View r = byId(g.getChildAt(i), name);
                if (r != null) {
                    return r;
                }
            }
        }
        return null;
    }
}
