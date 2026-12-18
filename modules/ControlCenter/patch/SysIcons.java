/*
 * OneGlass — proprietary. Copyright (c) 2026 OneGlass. All rights reserved.
 * Licensed, not sold; see the LICENSE at the repository root. No reverse
 * engineering, derivative works or redistribution, including ports or
 * adaptations to other vendor firmwares such as Transsion HiOS / XOS / itel OS.
 */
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
            float w = v.getWidth();
            float h = v.getHeight();
            float left = right - w;
            float top = cy - h / 2.0f;
            LAYER.setAlpha(Math.round(Math.max(0.0f, Math.min(1.0f, alpha)) * 255.0f));
            LAYER.setColorFilter(darkIcons() ? INVERT_FILTER : null);
            // 3.26: each icon drawn on its own, whole, at rest, and Wi-Fi and cellular simply not
            // drawn (the rest closing up on the battery). Before, the group was drawn as the
            // status bar has it, in slices between the cut-outs: when the status bar hides or
            // slides its icons (its alpha and translation while a system event chip shows,
            // or while the shade is open), the row showed nothing but the battery, and a
            // slice's edge could leave a sliver of an icon.
            leafCount = 0;
            leaves(g, 0.0f, 0.0f, 0);
            float[] cut = cuts(w);
            float minLeft = w;
            int save = canvas.saveLayer(left - w * 0.1f, top - h * 0.2f, right + w * 0.1f, top + h * 1.2f, LAYER);
            try {
            for (int i = 0; i < leafCount; i++) {
                if (leafNet[i]) {
                    continue;
                }
                View c = leafView[i];
                float x = leafX[i] + c.getTranslationX();
                float shift = cut == null ? 0.0f : shiftAt(cut, x);
                minLeft = Math.min(minLeft, x + shift);
                int s = canvas.save();
                canvas.translate(left + leafX[i] + shift, top + leafY[i]);
                android.graphics.Matrix m = c.getMatrix();
                if (!m.isIdentity()) {
                    canvas.concat(m);
                }
                c.draw(canvas);
                canvas.restoreToCount(s);
            }
            } finally {
                // The canvas as it was even if an icon throws (an unbalanced layer breaks the whole panel's frame).
                canvas.restoreToCount(save);
                for (int i = 0; i < leafCount; i++) {
                    leafView[i] = null;
                }
            }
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
    private static View[] leafView = new View[16];
    private static float[] leafX = new float[16];
    private static float[] leafY = new float[16];
    private static boolean[] leafNet = new boolean[16];
    private static int leafCount;

    /** The group's icons (leaves), in its frame, by their layout alone (no alpha or translation of their own). */
    private static void leaves(ViewGroup g, float x, float y, int depth) {
        for (int i = 0; i < g.getChildCount(); i++) {
            View c = g.getChildAt(i);
            if (c.getVisibility() != View.VISIBLE || c.getWidth() <= 0) {
                continue;
            }
            float l = x + c.getLeft() - g.getScrollX();
            float t = y + c.getTop() - g.getScrollY();
            boolean net = isNetwork(c);
            if (!net && depth < 3 && c instanceof ViewGroup && !isIcon(c)) {
                leaves((ViewGroup) c, l, t, depth + 1);
                continue;
            }
            if (leafCount == leafView.length) {
                int n = leafCount * 2;
                leafView = java.util.Arrays.copyOf(leafView, n);
                leafX = java.util.Arrays.copyOf(leafX, n);
                leafY = java.util.Arrays.copyOf(leafY, n);
                leafNet = java.util.Arrays.copyOf(leafNet, n);
            }
            leafView[leafCount] = c;
            leafX[leafCount] = l;
            leafY[leafCount] = t;
            leafNet[leafCount] = net;
            leafCount++;
        }
    }

    /**
     * The ranges Wi-Fi and cellular take (each to where the next icon starts), merged, sorted, or null: the icons right
     * of a range move right by its width.
     */
    private static float[] cuts(float w) {
        java.util.ArrayList<float[]> items = new java.util.ArrayList<>();
        for (int i = 0; i < leafCount; i++) {
            float l = leafX[i] + leafView[i].getTranslationX();
            items.add(new float[] {l, l + leafView[i].getWidth(), leafNet[i] ? 1.0f : 0.0f});
        }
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
    private static boolean isIcon(View c) {
        String n = c.getClass().getSimpleName().toLowerCase(java.util.Locale.ROOT);
        return n.contains("icon") && !n.contains("container") || n.contains("battery");
    }

    private static boolean isNetwork(View c) {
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