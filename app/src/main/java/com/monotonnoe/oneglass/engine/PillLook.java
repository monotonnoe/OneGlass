package com.monotonnoe.oneglass.engine;

import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.Typeface;
import android.view.View;
import android.view.ViewGroup;
import de.robv.android.xposed.XposedBridge;
import java.lang.reflect.Field;
import java.lang.reflect.Method;

/**
 * 9.34: the Search Pill (dev.flexy.searchpill) in iOS 26's own shape, measured on the user's
 * iPhone reference (the "Cerca" pill, 1080 px wide screenshot), whenever OneGlass draws it in
 * iOS's clear glass. Everything is in units of the pill's height H (73.6 px there):
 * <ul>
 * <li>the pill: H = 0.06815 of the screen's short side (Search Pill makes it 0.0714), half
 * circle ends, 0.4142 H from the ends to the ink of the magnifier and of the label;</li>
 * <li>the magnifier, one shape (ring and handle together, so no brighter joint): the ring's
 * centre line of radius 0.1082 H, 0.0399 H thick; the handle 0.0558 H thick with round ends, at
 * 45°, from 0.1147 H to 0.2183 H from the ring's centre (fitted to 4.6 levels of 255 rms);</li>
 * <li>0.1609 H from the handle's end to the label's ink;</li>
 * <li>the label: capital height 0.288 H, both it and the magnifier centred 0.0149 H above
 * the pill's middle;</li>
 * <li>both white at 71 %.</li>
 * </ul>
 * The label's size setting in Search Pill (44 by default) still scales the label and the
 * magnifier; its font and weight are kept.
 */
final class PillLook {
    private static final String PILL = "dev.flexy.searchpill.PillView";
    static final float HEIGHT = 0.06815f;
    private static final float THEIR_HEIGHT = 0.0714f;
    private static final float THEIR_TEXT = 0.871f * 0.44f;
    private static final float PAD = 0.4142f;
    private static final float GAP = 0.1609f;
    private static final float CAP = 0.288f;
    private static final float RAISE = 0.0149f;
    private static final float RING_R = 0.1082f;
    private static final float RING_W = 0.0399f;
    private static final float HANDLE_W = 0.0558f;
    private static final float HANDLE_FROM = 0.1147f;
    private static final float HANDLE_TO = 0.2183f;
    private static final int INK = 181;

    private static boolean hooked;
    private static boolean failed;
    private static Field fLabel, fInk, fTextSize, fPages, fDots;
    private static Method mDrawDots;

    private static final Paint ICON = new Paint(Paint.ANTI_ALIAS_FLAG);
    private static final Paint STROKE = new Paint(Paint.ANTI_ALIAS_FLAG);
    private static final Rect BOUNDS = new Rect();
    private static Path icon;
    private static float iconUnit = -1f;
    private static Typeface capFace;
    private static float capPer100;

    private PillLook() {
    }

    /** Hooks Search Pill once its pill is first seen (it lives in its own class loader). */
    static void install(View pill) {
        if (hooked || failed || !PILL.equals(pill.getClass().getName())) return;
        hooked = true;
        try {
            ClassLoader cl = pill.getClass().getClassLoader();
            Class<?> content = cl.loadClass(PILL + "$Content");
            fLabel = field(content, "label");
            fInk = field(content, "ink");
            fTextSize = field(content, "textSize");
            fPages = field(content, "pages");
            fDots = field(content, "dots");
            mDrawDots = content.getDeclaredMethod("drawDots", Canvas.class, float.class,
                    float.class, float.class);
            mDrawDots.setAccessible(true);
            XposedBridge.hookAllMethods(content, "onDraw", SafeHook.before("pill draw", p -> {
                if (p.args.length == 1 && p.args[0] instanceof Canvas
                        && draw((View) p.thisObject, (Canvas) p.args[0])) {
                    p.setResult(null);
                }
            }));
            XposedBridge.hookAllMethods(pill.getClass(), "setSize", SafeHook.before("pill size",
                    p -> {
                        if (p.args.length == 2 && p.args[1] instanceof Integer && on()) {
                            int h = Math.round((Integer) p.args[1] * HEIGHT / THEIR_HEIGHT);
                            int w = width((ViewGroup) p.thisObject, h);
                            if (w > 0) {
                                p.args[0] = w;
                                p.args[1] = h;
                            }
                        }
                    }));
            XLog.i("search pill: iOS shape hooked");
        } catch (Throwable t) {
            failed = true;
            XLog.e("search pill shape", t);
        }
    }

    private static Field field(Class<?> c, String name) throws NoSuchFieldException {
        Field f = c.getDeclaredField(name);
        f.setAccessible(true);
        return f;
    }

    /** Whether the pill is drawn in iOS's clear glass (as SearchGlass decides). */
    static boolean on() {
        return Config.glassSearch && Settings.style == Settings.STYLE_LIQUID
                && LiquidGlass.available() && IconBlur.iosUncoloured();
    }

    /** The pill's width for this height: the ink of the magnifier and label, and the ends. */
    private static int width(ViewGroup pill, int h) throws IllegalAccessException {
        if (pill.getChildCount() == 0) return -1;
        View content = pill.getChildAt(0);
        String label = (String) fLabel.get(content);
        Paint ink = (Paint) fInk.get(content);
        if (label == null || ink == null) return -1;
        return Math.round(pillWidth(ink, label, h, scale(content)));
    }

    /** Search Pill's label size setting, over its default. */
    private static float scale(View content) throws IllegalAccessException {
        float s = fTextSize.getFloat(content) / THEIR_TEXT;
        return Math.max(0.5f, Math.min(2f, s));
    }

    private static void textSize(Paint ink, float u) {
        Typeface face = ink.getTypeface();
        if (face != capFace || capPer100 <= 0f) {
            ink.setTextSize(100f);
            ink.getTextBounds("H", 0, 1, BOUNDS);
            capPer100 = Math.max(1f, BOUNDS.height()) / 100f;
            capFace = face;
        }
        ink.setTextSize(CAP * u / capPer100);
    }

    private static float inkWidth(Paint ink, String label) {
        ink.getTextBounds(label, 0, label.length(), BOUNDS);
        return BOUNDS.width();
    }

    private static float iconWidth(float u) {
        return RING_R * u + RING_W * u / 2f
                + (HANDLE_TO * u + HANDLE_W * u / 2f) * 0.70710677f;
    }

    /** The magnifier for unit u, its ink box's top left at (0, 0). */
    private static Path icon(float u) {
        if (icon != null && Math.abs(u - iconUnit) < 0.01f) return icon;
        float c = RING_R * u + RING_W * u / 2f;
        Path ring = new Path();
        ring.setFillType(Path.FillType.EVEN_ODD);
        ring.addCircle(c, c, RING_R * u + RING_W * u / 2f, Path.Direction.CW);
        ring.addCircle(c, c, RING_R * u - RING_W * u / 2f, Path.Direction.CW);
        Path line = new Path();
        float d = 0.70710677f;
        line.moveTo(c + HANDLE_FROM * u * d, c + HANDLE_FROM * u * d);
        line.lineTo(c + HANDLE_TO * u * d, c + HANDLE_TO * u * d);
        STROKE.setStyle(Paint.Style.STROKE);
        STROKE.setStrokeCap(Paint.Cap.ROUND);
        STROKE.setStrokeWidth(HANDLE_W * u);
        Path handle = new Path();
        STROKE.getFillPath(line, handle);
        Path all = new Path();
        all.op(ring, handle, Path.Op.UNION);
        icon = all;
        iconUnit = u;
        return all;
    }

    private static boolean draw(View content, Canvas canvas) throws Exception {
        if (!on()) return false;
        View pill = (View) content.getParent();
        if (pill == null || !(pill.getBackground() instanceof SearchGlass)) return false;
        float w = content.getWidth();
        float h = content.getHeight();
        if (w <= 0f || h <= 0f) return true;
        int pages = fPages.getInt(content);
        float dots = pages > 1 ? Math.max(0f, Math.min(1f, fDots.getFloat(content))) : 0f;
        if (dots > 0.004f) mDrawDots.invoke(content, canvas, w, h, dots);
        if (dots >= 0.996f) return true;
        String label = (String) fLabel.get(content);
        Paint ink = (Paint) fInk.get(content);
        if (label == null || ink == null) return false;
        int save = canvas.save();
        if (dots > 0f) {
            float s = 1f - dots * 0.12f;
            canvas.scale(s, s, w / 2f, h / 2f);
        }
        drawContent(canvas, ink, label, 0f, 0f, w, h, scale(content),
                Math.round(INK * (1f - dots)));
        canvas.restoreToCount(save);
        return true;
    }

    /** The width of a pill of height h holding the magnifier and label (scale k). */
    static float pillWidth(Paint ink, String label, float h, float k) {
        float u = h * k;
        textSize(ink, u);
        float text = label == null || label.isEmpty() ? 0f : inkWidth(ink, label);
        return iconWidth(u) + (text > 0f ? GAP * u + text : 0f) + 2f * PAD * h;
    }

    /** The magnifier and label of a pill (left, top, w, h) in iOS's places. */
    static void drawContent(Canvas canvas, Paint ink, String label, float left, float top,
            float w, float h, float k, int alpha) {
        float u = h * k;
        textSize(ink, u);
        ink.setColor(0xFFFFFFFF);
        ink.setAlpha(alpha);
        float text = label.isEmpty() ? 0f : inkWidth(ink, label);
        int inkLeft = BOUNDS.left;
        float iconW = iconWidth(u);
        float gap = text > 0f ? GAP * u : 0f;
        float x = left + (w - (iconW + gap + text)) / 2f;
        float mid = top + h / 2f - RAISE * h;
        boolean rtl = rtl(label);
        float iconX = rtl ? x + text + gap : x;
        float textX = rtl ? x : x + iconW + gap;
        int save = canvas.save();
        canvas.translate(iconX, mid - iconW / 2f);
        ICON.setColor(0xFFFFFFFF);
        ICON.setAlpha(alpha);
        canvas.drawPath(icon(u), ICON);
        canvas.restoreToCount(save);
        if (text > 0f) canvas.drawText(label, textX - inkLeft, mid + CAP * u / 2f, ink);
    }

    /** White at 71 %, as on iOS. */
    static int inkAlpha() {
        return INK;
    }

    private static boolean rtl(String s) {
        if (s.isEmpty()) return false;
        byte d = Character.getDirectionality(s.charAt(0));
        return d == Character.DIRECTIONALITY_RIGHT_TO_LEFT
                || d == Character.DIRECTIONALITY_RIGHT_TO_LEFT_ARABIC;
    }
}
