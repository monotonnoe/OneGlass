/*
 * OneGlass — proprietary. Copyright (c) 2026 OneGlass. All rights reserved.
 * Licensed, not sold; see the LICENSE at the repository root. No reverse
 * engineering, derivative works or redistribution, including ports or
 * adaptations to other vendor firmwares such as Transsion HiOS / XOS / itel OS.
 */
package dev.flexy.squarewidgets;

import android.appwidget.AppWidgetHostView;
import android.content.Context;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.text.TextUtils;
import android.util.TypedValue;
import android.os.SystemClock;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.widget.TextView;
import java.io.File;
import java.io.FileInputStream;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import de.robv.android.xposed.XC_MethodHook;
import de.robv.android.xposed.XposedBridge;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Map;
import java.util.Set;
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
 *
 * <p>1.34: the large-icon grid measured on an iOS 26 large-icon iPhone home screen (1.31's
 * was where 1.28 drew it): icons 0.1872 of the width, columns 0.2361 apart and centred, rows
 * 0.2357 apart from 0.1020 of the height (a widget's top is a row's), the dock's icons 0.2230
 * apart at 0.9233 of the height.
 *
 * <p>1.35: with that grid every icon on the pages is drawn at iOS's large-icon size (0.1872 of
 * the width), scaled about its middle; rows and widgets are lined up and sized by that icon.
 *
 * <p>1.36: a third grid for One UI's medium icons, copied from the iPhone home screen the user
 * laid over their own ({@link #MEDIUM}); every grid scales its icons to its own iOS size, the
 * app names in the icons' views set so that they show at iOS's size and place once scaled.
 */
final class Grid {
    /**
     * Large icons (1.34: iOS 26, measured on a large-icon iPhone home screen, 942 x 2048 px):
     * icons 176.3 px, columns every 222.4 px centred on the screen, rows from 209.0 every 222.0;
     * the dock's icons at 1891.0, 210.1 apart. Shares of the screen's width (FIRST_ROW, DOCK_Y:
     * of its height).
     */
    private static final float[] LARGE = {0.2361f, 0.2357f, 0.14585f, 0.1020f, 0.2230f, 0.2230f, 0.9233f,
            0.1872f, 0.01912f, 0.0374f, 0.0383f, 1f, 0f};
    /**
     * Small icons (iOS 26, 943 x 2048 px): icons 145 px, columns at 148.5 + 215.5 n, rows
     * from 203 every 232.5; the dock's icons at 1886 every 206.25.
     */
    private static final float[] SMALL = {0.2285f, 0.2466f, 0.1575f, 0.0991f, 0.2218f, 0.2187f, 0.9209f,
            0.1538f, 0.01912f, 0.0374f, 0.0383f, 1.0204f, 0f};
    /**
     * 1.36: One UI's medium icons, copied from the iPhone home screen the user laid over their
     * own (an iOS small-icon screen with app names, as it shows on a 1080 x 2340 screen): icons
     * 179.1 px, columns at 166.4 + 248.7 n (centred), rows from 187.0 every 271.1; small widgets
     * 450 px square, a medium one 948 px wide (22.4 px wider than its icons); app names'
     * capitals 23.6 px, their baseline 44.7 px below the icon, a widget's name's 44 px below
     * it; the dock's icons under the columns, their middle at 2170.0.
     */
    private static final float[] MEDIUM = {0.2303f, 0.2510f, 0.15455f, 0.0799f, 0.2303f, 0.2303f, 0.9274f,
            0.1658f, 0.02185f, 0.0414f, 0.0408f, 1f, 0.0207f};
    private static final int COL_PITCH = 0;
    private static final int ROW_PITCH = 1;
    private static final int FIRST_COL = 2;
    private static final int FIRST_ROW = 3;
    private static final int DOCK_PITCH_3 = 4;
    private static final int DOCK_PITCH_4 = 5;
    private static final int DOCK_Y = 6;
    /** 1.36: the icon (share of the width) and the app names, per grid. */
    private static final int ICON = 7;
    private static final int CAP = 8;
    private static final int BASELINE = 9;
    private static final int WIDGET_BASELINE = 10;
    /** A widget's width over its icons: times this, plus this share of the screen's width. */
    private static final int WIDE_TIMES = 11;
    private static final int WIDE_PLUS = 12;

    private static final String SETTINGS = "datastore/com.sec.android.app.launcher.common.prefs.preferences_pb";
    private static final String SIZE_KEY = "pref_item_size_level_key";
    private static final String LABEL_KEY = "pref_icon_label_key";
    private static final long SIZE_CHECK_MS = 1000;
    private static long sizeCheckedAt = -SIZE_CHECK_MS;
    private static long sizeFileTime = -1;
    private static long sizeFileLength = -1;
    /** One UI's icon size: -1 unknown, 0 small, 1 medium, 2 large. */
    private static int sizeLevel = -1;
    /** One UI's "Show app names" (icon labels), shown unless the setting says otherwise. */
    private static boolean labels = true;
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

    // Small icons (1.33, iOS 26 at 1080 x 2346 px): widgets 926 px wide over icons spanning
    // 907.5 px; app names' capitals 20.65 px, their baseline 40.4 px below the squircle, a
    // widget's name's 41.4 px below the widget (SMALL's CAP, BASELINE, WIDGET_BASELINE).
    private static final Map<TextView, State> STATE = new WeakHashMap<>();
    private static final Map<TextView, Float> TRANSLATED = new WeakHashMap<>();
    private static final Map<View, Boolean> PENDING = new WeakHashMap<>();
    private static final Map<View, Float> SCALED = new WeakHashMap<>();
    private static boolean scaleLogged;
    private static boolean scaleFailed;
    private static final Map<Object, Float> CAPS = new HashMap<>();
    private static final Set<Class<?>> HOOKED_CLASSES = new HashSet<>();
    private static final Set<Method> HOOKED_METHODS = new HashSet<>();
    private static final Map<Class<?>, Method> SIZE_METHOD = new HashMap<>();
    private static boolean labelFailed;
    private static boolean labelLogged;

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
        boolean labelsWere = labels;
        sizeLevel = readSize();
        float[] g = sizeLevel == 0 ? SMALL : sizeLevel == 1 ? MEDIUM : LARGE;
        if (labelsWere != labels) {
            Entry.access$100("1.33: One UI's app names " + (labels ? "shown" : "hidden"), null);
            if (g == grid) layOutAgain();
        }
        if (was != sizeLevel || g != grid) {
            boolean changed = g != grid;
            grid = g;
            Entry.access$100("1.32: One UI's icons " + (sizeLevel == 0 ? "small" : sizeLevel == 1 ? "medium"
                    : sizeLevel == 2 ? "large" : "of unknown size") + " -> iOS " + (g == SMALL ? "small" : g == MEDIUM ? "small (the user's medium)" : "large")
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
            if (!f.isFile()) {
                labels = true;
                return -1;
            }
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
            // One UI's defaults: labels shown.
            labels = valueIn(b, got, LABEL_KEY, 1) != 0;
            long v = valueIn(b, got, SIZE_KEY, 3);
            // One UI's default: medium.
            return v < 0 ? 1 : (int) Math.min(2, v);
        } catch (Throwable t) {
            return -1;
        }
    }

    /**
     * The PreferenceMap's {1: key, 2: Value} entry for {@code key}: the Value's varint field
     * {@code field} (1 boolean, 3 integer), -1 when the entry is not there.
     */
    private static long valueIn(byte[] b, int end, String key, int field) {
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
                long value = -1;
                int[] q = {p[0]};
                while (q[0] < e) {
                    long t = varint(b, q, e);
                    if (t < 0) break;
                    if ((t & 7) == 2) {
                        long l = varint(b, q, e);
                        if (l < 0 || q[0] + l > e) break;
                        int ee = (int) (q[0] + l);
                        if ((t >>> 3) == 1) {
                            ours = l == key.length()
                                    && key.equals(new String(b, q[0], (int) l, StandardCharsets.UTF_8));
                        } else if ((t >>> 3) == 2) {
                            int[] r = {q[0]};
                            while (r[0] < ee) {
                                long vt = varint(b, r, ee);
                                if (vt < 0) break;
                                if ((vt >>> 3) == field && (vt & 7) == 0) {
                                    value = varint(b, r, ee);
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
        return b != null ? iosIcon(b, cellChild) : Entry.access$1200(cellLayout, cellChild);
    }

    /**
     * 1.35: with the large-icon grid the icons are drawn at iOS's size (0.1872 of the width: One
     * UI's large icons are about 209 px on a 1080 px screen, iOS's 202). The icon, scaled about
     * its middle, is the one rows and widgets are lined up and sized by: {top, height}.
     */
    private static float[] iosIcon(float[] icon, View v) {
        float s = iosScale(icon, v);
        if (s == 1f) return icon;
        float h = icon[1] * s;
        return new float[]{icon[0] + (icon[1] - h) / 2f, h};
    }

    /** How much an icon of this size is scaled to iOS's large icon (1 when it is not). */
    private static float iosScale(float[] icon, View v) {
        if (icon == null || icon.length < 2 || icon[1] <= 0f) return 1f;
        View root = v != null ? v.getRootView() : null;
        if (root == null || root.getWidth() <= 0 || root.getHeight() <= root.getWidth()) return 1f;
        float s = grid()[ICON] * root.getWidth() / icon[1];
        if (s < 0.85f || s > 1.1f || Math.abs(s - 1f) < 0.004f) return 1f;
        return s;
    }

    /** A page's child with an icon drawn at iOS's size, scaled about its icon's middle. */
    private static void scaleIcon(View view, float[] icon, boolean hasIcon) {
        float s = hasIcon ? iosScale(icon, view) : 1f;
        Float was = SCALED.get(view);
        if (s == 1f) {
            if (was != null) {
                if (Math.abs(view.getScaleX() - was) < 0.001f) {
                    view.setScaleX(1f);
                    view.setScaleY(1f);
                }
                SCALED.remove(view);
            }
            return;
        }
        if (was != null && Math.abs(view.getScaleX() - was) > 0.001f && Math.abs(view.getScaleX() - 1f) > 0.001f) {
            return; // One UI is animating it (a folder being made, a drop): leave it.
        }
        float px = view.getWidth() / 2f;
        float py = icon[0] + icon[1] / 2f;
        if (view.getPivotX() != px) view.setPivotX(px);
        if (view.getPivotY() != py) view.setPivotY(py);
        if (view.getScaleX() != s) view.setScaleX(s);
        if (view.getScaleY() != s) view.setScaleY(s);
        if (was == null || was != s) {
            if (!scaleLogged) {
                scaleLogged = true;
                Entry.access$100("1.35: icons " + Math.round(icon[1]) + " -> " + Math.round(icon[1] * s)
                        + " px (iOS's large icon)", null);
            }
            SCALED.put(view, s);
        }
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
        float[] icon = b != null ? b : own;
        try {
            scaleIcon(view, icon, own != null && own.length >= 2 && own[1] > 0f);
        } catch (Throwable t) {
            if (!scaleFailed) {
                scaleFailed = true;
                Entry.access$100("1.35: icon size", t);
            }
        }
        try {
            label(view, icon);
        } catch (Throwable t) {
            if (!labelFailed) {
                labelFailed = true;
                Entry.access$100("1.33: app name", t);
            }
        }
        return iosIcon(icon, view);
    }

    /**
     * Entry.square(): a widget's width. iOS's widgets are 2 % wider than the icons they span
     * (iOS 26, 1080 x 2346 px: a 4 x 2 widget 926 px wide over icons spanning 907.5 px), as tall.
     */
    static int wide(int width, int[] spans) {
        float[] g = grid();
        if (g == LARGE || spans == null || spans.length < 1 || spans[0] < 2) return width;
        android.util.DisplayMetrics dm = android.content.res.Resources.getSystem().getDisplayMetrics();
        float plus = g[WIDE_PLUS] * Math.min(dm.widthPixels, dm.heightPixels);
        return Math.round(width * g[WIDE_TIMES] + plus);
    }

    /** On while One UI shows app names and its icons are small or medium (iOS's small icons). */
    private static boolean iosLabels() {
        return grid() != LARGE && labels;
    }

    /**
     * The app name under an icon, or the name under a widget, as iOS 26 draws it (1080 x 2346
     * px): capitals 20.65 px tall (SF Pro at about 29 px), no shadow, one line; the baseline
     * 40.4 px below the icon's squircle, 41.4 px below the widget.
     */
    private static void label(View cellChild, float[] icon) {
        View root = cellChild.getRootView();
        if (root == null || root.getHeight() <= root.getWidth()) return;
        int w = root.getWidth();
        boolean on = iosLabels();
        View host = widgetIn(cellChild, 0);
        if (host != null) {
            TextView name = widgetName(cellChild);
            if (name != null) {
                style(name, on, w, 1f);
                if (on || TRANSLATED.containsKey(name)) {
                    if (PENDING.put(cellChild, Boolean.TRUE) == null) {
                        cellChild.post(new WidgetName(cellChild));
                    }
                }
            }
            return;
        }
        TextView tv = iconView(cellChild, 0);
        if (tv == null) return;
        if (!style(tv, on, w, iosScale(icon, cellChild)) || icon == null || icon.length < 2) return;
        Drawable d = tv.getCompoundDrawables()[1];
        if (d == null || d.getBounds().isEmpty()) return;
        float squircleBottom = icon[0] + icon[1] - topIn(tv, cellChild);
        // 1.36: the name is in the icon's view, scaled with it about the icon's middle: its
        // distance below the icon is set so that it shows at iOS's once scaled.
        float sc = iosScale(icon, cellChild);
        Paint.FontMetricsInt fm = tv.getPaint().getFontMetricsInt();
        int firstBaseline = tv.getIncludeFontPadding() ? -fm.top : -fm.ascent;
        int pad = Math.round(squircleBottom + grid()[BASELINE] * w / sc - tv.getPaddingTop()
                - d.getBounds().height() - firstBaseline);
        State s = STATE.get(tv);
        if (s != null) {
            s.pad = pad;
            if (tv.getCompoundDrawablePadding() != pad) tv.setCompoundDrawablePadding(pad);
        }
    }

    /**
     * iOS's type on an app name (on) or One UI's back (off, if it was ours). True when the
     * name is in iOS's type now.
     */
    private static boolean style(TextView tv, boolean on, int w, float scale) {
        State s = STATE.get(tv);
        if (!on) {
            if (s != null) {
                // One UI's own type back, where it is still ours.
                STATE.remove(tv);
                Method resize = SIZE_METHOD.get(tv.getClass());
                if (resize != null) {
                    try {
                        resize.invoke(tv, tv.getHeight());
                    } catch (Throwable t) {
                        tv.setTextSize(TypedValue.COMPLEX_UNIT_PX, s.oneUiSize);
                    }
                } else if (Math.abs(tv.getTextSize() - s.size) < 0.5f) {
                    tv.setTextSize(TypedValue.COMPLEX_UNIT_PX, s.oneUiSize);
                }
                if (s.pad != Integer.MIN_VALUE && tv.getCompoundDrawablePadding() == s.pad) {
                    tv.setCompoundDrawablePadding(s.oneUiPad);
                }
                if (tv.getShadowRadius() == 0f && s.shadowRadius != 0f) {
                    tv.setShadowLayer(s.shadowRadius, s.shadowDx, s.shadowDy, s.shadowColor);
                }
                if (tv.getMaxLines() == 1 && s.maxLines != 1) tv.setMaxLines(s.maxLines);
                if (tv.getEllipsize() == TextUtils.TruncateAt.END) tv.setEllipsize(s.ellipsize);
            }
            return false;
        }
        float size = tv.getTextSize();
        if (tv.getVisibility() != View.VISIBLE || size < 1f || tv.getText() == null
                || tv.getText().length() == 0) {
            return false;
        }
        if (s == null) {
            hookClass(tv.getClass());
            s = new State();
            s.size = -1f;
            s.oneUiSize = size;
            s.oneUiPad = tv.getCompoundDrawablePadding();
            s.shadowRadius = tv.getShadowRadius();
            s.shadowDx = tv.getShadowDx();
            s.shadowDy = tv.getShadowDy();
            s.shadowColor = tv.getShadowColor();
            s.maxLines = tv.getMaxLines();
            s.ellipsize = tv.getEllipsize();
            STATE.put(tv, s);
        } else {
            keepOneUi(tv, s);
        }
        s.size = grid()[CAP] * w / capRatio(tv.getPaint()) / scale;
        if (tv.getCompoundDrawables()[1] != null && s.pad == Integer.MIN_VALUE) {
            s.pad = tv.getCompoundDrawablePadding();
        }
        applyOurs(tv, s);
        if (!labelLogged) {
            labelLogged = true;
            Entry.access$100("1.33: app names as iOS's: " + Math.round(s.size) + " px (One UI "
                    + Math.round(s.oneUiSize) + " px), " + tv.getClass().getName(), null);
        }
        return true;
    }

    /** What One UI set since we last did is its own: kept, to give back. */
    private static void keepOneUi(TextView tv, State s) {
        if (s.size > 0f && Math.abs(tv.getTextSize() - s.size) >= 0.5f) s.oneUiSize = tv.getTextSize();
        if (s.pad != Integer.MIN_VALUE && tv.getCompoundDrawablePadding() != s.pad) {
            s.oneUiPad = tv.getCompoundDrawablePadding();
        }
        if (tv.getShadowRadius() != 0f) {
            s.shadowRadius = tv.getShadowRadius();
            s.shadowDx = tv.getShadowDx();
            s.shadowDy = tv.getShadowDy();
            s.shadowColor = tv.getShadowColor();
        }
        if (tv.getMaxLines() != 1) s.maxLines = tv.getMaxLines();
        if (tv.getEllipsize() != TextUtils.TruncateAt.END) s.ellipsize = tv.getEllipsize();
    }

    /** iOS's type: each setting only where it differs (a TextView lays out again on each). */
    private static void applyOurs(TextView tv, State s) {
        if (s.size > 0f && Math.abs(tv.getTextSize() - s.size) >= 0.5f) {
            tv.setTextSize(TypedValue.COMPLEX_UNIT_PX, s.size);
        }
        if (tv.getShadowRadius() != 0f) tv.setShadowLayer(0f, 0f, 0f, 0);
        if (tv.getMaxLines() != 1) tv.setMaxLines(1);
        if (tv.getEllipsize() != TextUtils.TruncateAt.END) tv.setEllipsize(TextUtils.TruncateAt.END);
        if (s.pad != Integer.MIN_VALUE && tv.getCompoundDrawablePadding() != s.pad) {
            tv.setCompoundDrawablePadding(s.pad);
        }
    }

    /**
     * One UI sets an app name's size again on every layout (IconViewImpl.onLayout ->
     * setSizeWithHideOption), its gap under the icon with each icon (setIconIntoPosition) and its
     * type with each style (setItemStyle; a widget name's LabelView.setStyleData). While a name
     * is in iOS's type, the size is not set again and the rest is set back to ours at once
     * (setting it from the layout would lay the page out again and again).
     */
    private static void hookClass(Class<?> c) {
        if (!HOOKED_CLASSES.add(c)) return;
        Method size = find(c, "setSizeWithHideOption", Integer.TYPE);
        if (size != null) {
            SIZE_METHOD.put(c, size);
            hookOnce(size, KEEP_SIZE);
        }
        for (String name : new String[]{"setIconIntoPosition", "setItemStyle", "setStyleData"}) {
            for (Class<?> k = c; k != null && k != TextView.class; k = k.getSuperclass()) {
                for (Method m : k.getDeclaredMethods()) {
                    if (m.getName().equals(name) && !Modifier.isAbstract(m.getModifiers())) {
                        hookOnce(m, RESTYLE);
                    }
                }
            }
        }
    }

    private static Method find(Class<?> c, String name, Class<?>... args) {
        for (Class<?> k = c; k != null && k != TextView.class; k = k.getSuperclass()) {
            try {
                Method m = k.getDeclaredMethod(name, args);
                m.setAccessible(true);
                return m;
            } catch (NoSuchMethodException e) {
                // the superclass
            }
        }
        return null;
    }

    private static void hookOnce(Method m, XC_MethodHook hook) {
        if (!HOOKED_METHODS.add(m)) return;
        try {
            XposedBridge.hookMethod(m, hook);
            Entry.access$100("1.33: app names kept in iOS's type in " + m.getDeclaringClass().getName()
                    + "#" + m.getName(), null);
        } catch (Throwable t) {
            Entry.access$100("1.33: hook " + m, t);
        }
    }

    private static final XC_MethodHook KEEP_SIZE = new XC_MethodHook() {
        @Override
        protected void beforeHookedMethod(MethodHookParam param) {
            Object o = param.thisObject;
            if (!(o instanceof TextView)) return;
            State s = STATE.get(o);
            if (s == null || s.size <= 0f || !iosLabels()) return;
            param.setResult(null);
            TextView tv = (TextView) o;
            if (Math.abs(tv.getTextSize() - s.size) >= 0.5f) tv.setTextSize(TypedValue.COMPLEX_UNIT_PX, s.size);
        }
    };

    private static final XC_MethodHook RESTYLE = new XC_MethodHook() {
        @Override
        protected void afterHookedMethod(MethodHookParam param) {
            Object o = param.thisObject;
            if (!(o instanceof TextView)) return;
            State s = STATE.get(o);
            if (s == null || !iosLabels()) return;
            try {
                keepOneUi((TextView) o, s);
                applyOurs((TextView) o, s);
            } catch (Throwable t) {
                if (!labelFailed) {
                    labelFailed = true;
                    Entry.access$100("1.33: app name style", t);
                }
            }
        }
    };

    /** Capital height / text size of this paint's typeface. */
    private static float capRatio(Paint paint) {
        Typeface tf = paint.getTypeface();
        Object key = tf != null ? tf : Typeface.DEFAULT;
        Float r = CAPS.get(key);
        if (r != null) return r;
        Paint p = new Paint(paint);
        p.setTextSize(200f);
        Rect b = new Rect();
        p.getTextBounds("H", 0, 1, b);
        float ratio = b.height() > 0 ? b.height() / 200f : 0.705f;
        if (ratio < 0.4f || ratio > 0.95f) ratio = 0.705f;
        CAPS.put(key, ratio);
        return ratio;
    }

    /** The app name of an app or folder: its TextView with the icon on top. */
    private static TextView iconView(View v, int depth) {
        if (v.getVisibility() != View.VISIBLE) return null;
        if (v instanceof TextView) {
            Drawable d = ((TextView) v).getCompoundDrawables()[1];
            return d != null ? (TextView) v : null;
        }
        if (depth >= MAX_DEPTH || !(v instanceof ViewGroup)) return null;
        ViewGroup g = (ViewGroup) v;
        for (int i = 0; i < g.getChildCount(); i++) {
            TextView t = iconView(g.getChildAt(i), depth + 1);
            if (t != null) return t;
        }
        return null;
    }

    private static View widgetIn(View v, int depth) {
        if (v instanceof AppWidgetHostView) return v;
        if (depth >= MAX_DEPTH || !(v instanceof ViewGroup)) return null;
        ViewGroup g = (ViewGroup) v;
        for (int i = 0; i < g.getChildCount(); i++) {
            View h = widgetIn(g.getChildAt(i), depth + 1);
            if (h != null) return h;
        }
        return null;
    }

    /** One UI's widget name (LabeledContainerView's LabelView): a TextView child of the cell. */
    private static TextView widgetName(View cellChild) {
        if (!(cellChild instanceof ViewGroup)) return null;
        ViewGroup g = (ViewGroup) cellChild;
        for (int i = 0; i < g.getChildCount(); i++) {
            View c = g.getChildAt(i);
            if (c instanceof TextView && c.getClass().getName().endsWith("LabelView")) return (TextView) c;
        }
        return null;
    }

    /** Top of {@code v} in {@code ancestor}, as laid out. */
    private static float topIn(View v, View ancestor) {
        float y = 0;
        while (v != null && v != ancestor) {
            y += v.getTop();
            Object p = v.getParent();
            v = p instanceof View ? (View) p : null;
        }
        return y;
    }

    /** After the widget's cell is laid out: its name moved under the widget, as on iOS. */
    private static final class WidgetName implements Runnable {
        private final View cellChild;

        WidgetName(View cellChild) {
            this.cellChild = cellChild;
        }

        @Override
        public void run() {
            PENDING.remove(cellChild);
            try {
                TextView name = widgetName(cellChild);
                View host = widgetIn(cellChild, 0);
                if (name == null) return;
                float dy = 0f;
                View root = cellChild.getRootView();
                if (host != null && iosLabels() && STATE.containsKey(name) && root != null
                        && root.getHeight() > root.getWidth() && name.getBaseline() > 0) {
                    float pivot = host.isPivotSet() ? host.getPivotY() : host.getHeight() / 2f;
                    float bottom = topIn(host, cellChild) + host.getTranslationY() + pivot
                            + (host.getHeight() - pivot) * host.getScaleY();
                    dy = Math.round(bottom + grid()[WIDGET_BASELINE] * root.getWidth()
                            - (topIn(name, cellChild) + name.getBaseline()));
                }
                Float was = TRANSLATED.get(name);
                if (dy == 0f && was == null) return;
                if (was != null && Math.abs(name.getTranslationY() - was) > 0.5f) {
                    // Something else moved the name since (an animation): leave it.
                    TRANSLATED.remove(name);
                    return;
                }
                if (name.getTranslationY() != dy) name.setTranslationY(dy);
                if (dy == 0f) TRANSLATED.remove(name);
                else TRANSLATED.put(name, dy);
            } catch (Throwable t) {
                if (!labelFailed) {
                    labelFailed = true;
                    Entry.access$100("1.33: widget name", t);
                }
            }
        }
    }

    /** An app name in iOS's type: what One UI had, to give back, and what was set. */
    private static final class State {
        float size;
        int pad = Integer.MIN_VALUE;
        float oneUiSize;
        int oneUiPad;
        float shadowRadius;
        float shadowDx;
        float shadowDy;
        int shadowColor;
        int maxLines;
        TextUtils.TruncateAt ellipsize;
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