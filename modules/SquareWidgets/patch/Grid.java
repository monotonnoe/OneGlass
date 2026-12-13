package dev.flexy.squarewidgets;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.os.SystemClock;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.widget.TextView;
import java.io.File;
import java.io.FileInputStream;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Map;
import java.util.WeakHashMap;

/**
 * One icon for every Home screen page (SquareWidgets 1.29 - 1.31).
 *
 * <p>1.28 measured "the icon" on each page: the first child with an icon, by the opaque rows
 * of its picture. That could be a folder, whose translucent background counts as empty (its
 * "icon" was the small previews inside, about 96 px high and lower down, against 209), so the
 * page's widgets came out small and the folder sat higher than the apps; and a page without
 * icons centred its widgets in One UI's cells. 1.30 took the largest icon instead, which could
 * be a square picture filling its whole box (226 px), a little larger than the icons.
 *
 * <p>1.31: the icon is the usual app icon: among the icons with the largest picture, the
 * opaque margin above the squircle that most of them have (a badge below it changes nothing;
 * a glyph, a folder's previews or a picture that cannot be read are fewer), the squircle
 * centred in its picture. Every widget is sized and placed by it and every child of a page
 * (apps, folders, widgets) is lined up in its row by it. When it changes, the widgets and the
 * pages are laid out again. When all icons get a smaller picture (another grid), it starts
 * again from them.
 *
 * <p>1.32: two iOS grids, as on the iPhone. One UI Home's large icons keep the grid of 1.31
 * (iOS's large icons); its small and medium icons get iOS's small-icon grid, measured on an
 * iOS 26 small-icon iPhone home screen. The icon size is read from One UI Home's settings
 * ({@code files/datastore/com.sec.android.app.launcher.common.prefs.preferences_pb}, key
 * {@code pref_item_size_level_key}: 0 small, 1 medium, 2 large); Entry's grid constants are
 * read from here ({@link #colPitch()} and the others).
 */
final class Grid {
    /** Large icons (1.31), shares of the screen's width (FIRST_ROW, DOCK_Y: of its height). */
    private static final float[] LARGE = {0.2371f, 0.23519f, 0.1476f, 0.07906f, 0.2239f, 0.2208f, 0.922f};
    /**
     * Small icons (iOS 26, 943 x 2048 px): icons 145 px, columns at 148.5 + 215.5 n, rows
     * from 203 every 232.5; the dock's icons at 1886 every 206.25.
     */
    private static final float[] SMALL = {0.2285f, 0.2466f, 0.1575f, 0.0991f, 0.2218f, 0.2187f, 0.9209f};
    private static final int COL_PITCH = 0;
    private static final int ROW_PITCH = 1;
    private static final int FIRST_COL = 2;
    private static final int FIRST_ROW = 3;
    private static final int DOCK_PITCH_3 = 4;
    private static final int DOCK_PITCH_4 = 5;
    private static final int DOCK_Y = 6;

    private static final String SETTINGS = "datastore/com.sec.android.app.launcher.common.prefs.preferences_pb";
    private static final String SIZE_KEY = "pref_item_size_level_key";
    private static final long SIZE_CHECK_MS = 1000;
    private static long sizeCheckedAt = -SIZE_CHECK_MS;
    private static long sizeFileTime = -1;
    private static long sizeFileLength = -1;
    /** One UI's icon size: -1 unknown, 0 small, 1 medium, 2 large. */
    private static int sizeLevel = -1;
    private static float[] grid = LARGE;

    /** A smaller picture for this long, in this many icons: the icons changed size. */
    private static final long RESET_MS = 2000;
    private static final int RESET_SAMPLES = 6;
    private static final int MAX_DEPTH = 3;
    /** Where no picture can be read: One UI's squircle fills 92 % of its picture's height. */
    private static final float DEFAULT_MARGIN = 0.04f;

    /** {top of the icon in its cell, its height}: the icon every page is laid out by. */
    private static float[] best;
    private static final Tally TALLY = new Tally();
    private static final Tally SMALLER = new Tally();
    private static long bestSeenAt;
    private static final Map<ViewGroup, Boolean> PAGES = new WeakHashMap<>();

    private Grid() {
    }

    static float colPitch() {
        return grid()[COL_PITCH];
    }

    static float rowPitch() {
        return grid()[ROW_PITCH];
    }

    static float firstCol() {
        return grid()[FIRST_COL];
    }

    static float firstRow() {
        return grid()[FIRST_ROW];
    }

    static float dockPitch3() {
        return grid()[DOCK_PITCH_3];
    }

    static float dockPitch4() {
        return grid()[DOCK_PITCH_4];
    }

    static float dockY() {
        return grid()[DOCK_Y];
    }

    /** iOS's small-icon grid for One UI's small and medium icons, its large-icon one otherwise. */
    private static float[] grid() {
        long now = SystemClock.uptimeMillis();
        if (now - sizeCheckedAt < SIZE_CHECK_MS) return grid;
        sizeCheckedAt = now;
        int was = sizeLevel;
        sizeLevel = readSize();
        float[] g = sizeLevel == 0 || sizeLevel == 1 ? SMALL : LARGE;
        if (was != sizeLevel || g != grid) {
            boolean changed = g != grid;
            grid = g;
            Entry.access$100("1.32: One UI's icons " + (sizeLevel == 0 ? "small" : sizeLevel == 1 ? "medium"
                    : sizeLevel == 2 ? "large" : "of unknown size") + " -> iOS " + (g == SMALL ? "small" : "large")
                    + "-icon grid", null);
            if (changed) layOutAgain();
        }
        return grid;
    }

    private static int readSize() {
        try {
            Context c = (Context) Class.forName("android.app.ActivityThread")
                    .getMethod("currentApplication").invoke(null);
            if (c == null) return sizeLevel;
            File f = new File(c.getFilesDir(), SETTINGS);
            if (!f.isFile()) return -1;
            long t = f.lastModified();
            long n = f.length();
            if (t == sizeFileTime && n == sizeFileLength) return sizeLevel;
            byte[] b = new byte[(int) Math.min(n, 1 << 20)];
            int got = 0;
            try (InputStream in = new FileInputStream(f)) {
                int r;
                while (got < b.length && (r = in.read(b, got, b.length - got)) > 0) got += r;
            }
            sizeFileTime = t;
            sizeFileLength = n;
            int v = sizeIn(b, got);
            // One UI's default: medium.
            return v < 0 ? 1 : Math.min(2, v);
        } catch (Throwable t) {
            return -1;
        }
    }

    /** The PreferenceMap's {1: key, 2: Value} entry for SIZE_KEY: the Value's integer (field 3). */
    private static int sizeIn(byte[] b, int end) {
        int[] p = {0};
        while (p[0] < end) {
            long tag = varint(b, p, end);
            if (tag < 0) return -1;
            if ((tag & 7) != 2) {
                if (!skip(b, p, end, (int) (tag & 7))) return -1;
                continue;
            }
            long len = varint(b, p, end);
            if (len < 0 || p[0] + len > end) return -1;
            int e = (int) (p[0] + len);
            if ((tag >>> 3) == 1) {
                boolean ours = false;
                int value = -1;
                int[] q = {p[0]};
                while (q[0] < e) {
                    long t = varint(b, q, e);
                    if (t < 0) break;
                    if ((t & 7) == 2) {
                        long l = varint(b, q, e);
                        if (l < 0 || q[0] + l > e) break;
                        int ee = (int) (q[0] + l);
                        if ((t >>> 3) == 1) {
                            ours = l == SIZE_KEY.length()
                                    && SIZE_KEY.equals(new String(b, q[0], (int) l, StandardCharsets.UTF_8));
                        } else if ((t >>> 3) == 2) {
                            int[] r = {q[0]};
                            while (r[0] < ee) {
                                long vt = varint(b, r, ee);
                                if (vt < 0) break;
                                if ((vt >>> 3) == 3 && (vt & 7) == 0) {
                                    value = (int) varint(b, r, ee);
                                    break;
                                }
                                if (!skip(b, r, ee, (int) (vt & 7))) break;
                            }
                        }
                        q[0] = ee;
                    } else if (!skip(b, q, e, (int) (t & 7))) {
                        break;
                    }
                }
                if (ours && value >= 0) return value;
            }
            p[0] = e;
        }
        return -1;
    }

    private static boolean skip(byte[] b, int[] p, int end, int type) {
        if (type == 0) return varint(b, p, end) >= 0;
        if (type == 1) p[0] += 8;
        else if (type == 5) p[0] += 4;
        else if (type == 2) {
            long len = varint(b, p, end);
            if (len < 0) return false;
            p[0] += (int) len;
        } else return false;
        return p[0] <= end;
    }

    private static long varint(byte[] b, int[] p, int end) {
        long v = 0;
        for (int shift = 0; shift < 64; shift += 7) {
            if (p[0] >= end) return -1;
            int c = b[p[0]++] & 0xff;
            v |= (long) (c & 0x7f) << shift;
            if ((c & 0x80) == 0) return v;
        }
        return -1;
    }

    /** Entry.square(): the icon to size and place a widget by. */
    static float[] metrics(ViewGroup cellLayout, View cellChild) {
        float[] b = best;
        return b != null ? b : Entry.access$1200(cellLayout, cellChild);
    }

    /**
     * Entry.evenRows(), for each child of a page as it is laid out ({@code own}: its own icon,
     * null when it has none): the icon it is lined up by.
     */
    static float[] child(View view, float[] own) {
        ViewParent parent = view.getParent();
        if (parent instanceof ViewGroup) PAGES.put((ViewGroup) parent, Boolean.TRUE);
        if (own != null && own.length >= 2 && own[1] > 0f) {
            float[] p = picture(view, 0f, 0);
            if (p != null) sample(Math.round(p[0]), p[1], own[0]);
        }
        float[] b = best;
        return b != null ? b : own;
    }

    /** One icon: the height of its picture, the picture's top and its opaque top in its cell. */
    private static void sample(int tile, float top, float opaqueTop) {
        if (tile <= 0) return;
        long now = SystemClock.uptimeMillis();
        int margin = Math.max(0, Math.round(opaqueTop - top));
        if (tile > TALLY.tile) {
            TALLY.restart(tile);
            SMALLER.restart(-1);
        }
        if (tile == TALLY.tile) {
            TALLY.add(margin, top);
            bestSeenAt = now;
            SMALLER.restart(-1);
        } else {
            if (tile > SMALLER.tile) SMALLER.restart(tile);
            if (tile == SMALLER.tile) SMALLER.add(margin, top);
            if (SMALLER.count >= RESET_SAMPLES && now - bestSeenAt > RESET_MS) {
                TALLY.copy(SMALLER);
                SMALLER.restart(-1);
                bestSeenAt = now;
            }
        }
        float[] was = best;
        float[] icon = TALLY.icon();
        if (icon == null) return;
        if (was == null || Math.abs(was[0] - icon[0]) > 0.5f || Math.abs(was[1] - icon[1]) > 0.5f) {
            best = icon;
            Entry.access$100("1.31: icon for every page: top " + Math.round(icon[0]) + ", size "
                    + Math.round(icon[1]) + " (picture " + TALLY.tile + " px, margin "
                    + TALLY.margin() + (was == null ? "" : "; was top " + Math.round(was[0])
                    + ", size " + Math.round(was[1])) + ")", null);
            layOutAgain();
        }
    }

    /** The icons with one picture size: how often each margin was seen. */
    private static final class Tally {
        int tile = -1;
        int count;
        float top;
        final Map<Integer, int[]> margins = new HashMap<>();

        void restart(int t) {
            tile = t;
            count = 0;
            margins.clear();
        }

        void add(int margin, float pictureTop) {
            count++;
            top = pictureTop;
            int[] n = margins.get(margin);
            if (n == null) margins.put(margin, new int[]{1});
            else n[0]++;
        }

        void copy(Tally o) {
            tile = o.tile;
            count = o.count;
            top = o.top;
            margins.clear();
            for (Map.Entry<Integer, int[]> e : o.margins.entrySet()) {
                margins.put(e.getKey(), new int[]{e.getValue()[0]});
            }
        }

        /** The margin most icons have (a picture that could not be read counts last). */
        int margin() {
            int bestMargin = -1;
            int bestCount = 0;
            for (Map.Entry<Integer, int[]> e : margins.entrySet()) {
                int m = e.getKey();
                int n = e.getValue()[0];
                if (m <= 1) continue;
                if (n > bestCount || (n == bestCount && m < bestMargin)) {
                    bestMargin = m;
                    bestCount = n;
                }
            }
            return bestMargin >= 0 ? bestMargin : Math.round(DEFAULT_MARGIN * tile);
        }

        /** {top, height} of the squircle in its cell: centred in its picture. */
        float[] icon() {
            if (tile <= 0 || count == 0) return null;
            int m = Math.min(margin(), tile / 3);
            return new float[]{top + m, tile - 2f * m};
        }
    }

    /** The icon's picture in this child, found as Entry.findIcon finds it: {height, top}. */
    private static float[] picture(View v, float offset, int depth) {
        if (v.getVisibility() != View.VISIBLE) return null;
        if (v instanceof TextView) {
            Drawable d = ((TextView) v).getCompoundDrawables()[1];
            if (d == null || d.getBounds().isEmpty()) return null;
            return new float[]{d.getBounds().height(), v.getPaddingTop() + offset};
        }
        if (depth >= MAX_DEPTH || !(v instanceof ViewGroup)) return null;
        ViewGroup g = (ViewGroup) v;
        for (int i = 0; i < g.getChildCount(); i++) {
            View c = g.getChildAt(i);
            float[] p = picture(c, c.getTop() + offset, depth + 1);
            if (p != null) return p;
        }
        return null;
    }

    /** The icon changed: the widgets measured again and the pages laid out again. */
    private static void layOutAgain() {
        Map<View, int[]> frames = Entry.access$700();
        for (View v : new ArrayList<>(frames.keySet())) {
            if (v != null) v.post(new Relayout(v));
        }
        for (ViewGroup g : new ArrayList<>(PAGES.keySet())) {
            if (g != null) {
                g.post(new Relayout(g));
                View root = g.getRootView();
                if (root != null) docks(root, 0);
            }
        }
    }

    /** The docks laid out again too (their icons stand on the grid's pitch). */
    private static void docks(View v, int depth) {
        if (v.getClass().getName().endsWith("HotseatCellLayout")) {
            v.post(new Relayout(v));
            return;
        }
        if (depth >= 14 || !(v instanceof ViewGroup)) return;
        ViewGroup g = (ViewGroup) v;
        for (int i = 0; i < g.getChildCount(); i++) docks(g.getChildAt(i), depth + 1);
    }

    private static final class Relayout implements Runnable {
        private final View view;

        Relayout(View view) {
            this.view = view;
        }

        @Override
        public void run() {
            view.requestLayout();
        }
    }
}
