package com.monotonnoe.oneglass.engine;

import android.appwidget.AppWidgetHostView;
import android.content.Context;
import android.content.res.Resources;
import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.Outline;
import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.os.SystemClock;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewOutlineProvider;
import android.view.ViewParent;
import android.widget.TextView;
import de.robv.android.xposed.XC_MethodHook;
import de.robv.android.xposed.XposedBridge;
import com.monotonnoe.oneglass.engine.LiquidGlass;
import java.lang.ref.WeakReference;
import java.lang.reflect.Method;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.WeakHashMap;

final class CellGlass {
    private static final float DOCK_TRAY_LIFT = 1.9f;
    private static final float DOCK_TRAY_NIGHT_LIFT = 1.5f;
    private static final float DOCK_TRAY_NIGHT_VEIL = 1.7f;
    private static final float DOCK_TRAY_RIM = 0.5f;
    /** By day the platter takes this share of its milkiness (iOS: 2.3 % against 5.1 %). */
    private static final float DOCK_DAY_MILK = 0.45f;
    /**
     * 9.27: the small-icon dock, measured on an iOS 26 small-icon iPhone home screen (One UI's
     * small and medium icons): the platter 0.0387 of the width from the sides, 0.2667 high,
     * 0.0392 above the bottom; the icons 0.1538, 0.0567 in from the platter's ends. Its corners
     * are superellipses |x|^n + |y|^n = r^n, n 2.95, r 0.449 of its height (fitted to both left
     * corners, median error 0.2 px of 943).
     */
    private static final float IOS_BOTTOM = 0.0392f;
    private static final float IOS_DOCK_CORNER = 0.449f;
    private static final float IOS_DOCK_CORNER_N = 2.95f;
    private static final float IOS_HEIGHT = 0.2667f;
    /**
     * 9.29: the large-icon dock measured on an iOS 26 large-icon iPhone home screen (942 x 2048
     * px, three icons): the platter 35.3 px (0.0375 of the width) from the sides, 242.5 px
     * (0.2574) high, 35.9 px (0.0381) above the bottom; the icons 176 px (0.1870), 210.1 px
     * (0.2230) apart and centred. iOS keeps that spacing whatever the number of icons, so four
     * icons are 0.0345 in from the platter's ends.
     */
    private static final float IOS_L_BOTTOM = 0.0381f;
    /**
     * The large-icon dock's corners, fitted to iOS's own (a large-icon iPhone home screen):
     * superellipses |x|^n + |y|^n = r^n with n = {@link #IOS_L_CORNER_N}, r this share of the
     * platter's height (rms 1.25 levels of 255 against the screenshot; round corners of the
     * best radius, 0.307, 1.71).
     */
    private static final float IOS_L_CORNER = 0.433f;
    private static final float IOS_L_CORNER_N = 3.1f;
    private static final float IOS_L_HEIGHT = 0.2574f;
    /** Large icons: the platter's padding and iOS's tile, shares of the screen's width. */
    private static final float IOS_L_PAD = 0.0345f;
    private static final float IOS_L_TILE = 0.1870f;
    private static final float IOS_L_SIDE = 0.0375f;
    private static final float IOS_MIN_GAP = 0.12f;
    /**
     * 9.32: One UI's medium icons, copied from the iPhone home screen the user laid over their
     * own (as it shows on 1080 x 2340): the dock's icons 179.1 px (0.1658 of the width) under
     * the home screen's columns (0.2303 apart, so 0.03295 in from the platter's ends), their
     * middle at 2170. That screen shows no platter (black on black): it is the small dock's
     * sides and gap to the bottom, as high as that leaves round the icons (0.2365).
     */
    private static final float IOS_M_HEIGHT = 0.2365f;
    private static final float IOS_M_PAD = 0.03295f;
    private static final float IOS_M_TILE = 0.1658f;
    private static final float IOS_PAD = 0.0567f;
    private static final float IOS_SIDE = 0.0387f;
    private static final float IOS_TILE = 0.1538f;
    private static final float LARGE_AT = 0.205f;
    private static final int MAX_DEPTH = 3;
    private static final int MAX_NUDGES = 3;
    static final boolean TRACE = false;
    private static final int TRACE_MAX = 300;
    private static Object activeChild;
    private static Object activeParent;
    private static int nested;
    private static int traced;
    private static float trayCorner;
    private static WeakReference<View> trayParent;
    private static Path trayPath;
    private static boolean trayPathRound;
    private static boolean trayRound;
    private static float trayN;
    private static float trayTile;
    private static final String[] CELL_LAYOUTS = {"com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceCellLayout", "com.honeyspace.ui.honeypots.hotseat.presentation.HotseatCellLayout", "com.honeyspace.ui.honeypots.applist.presentation.ApplistCellLayout"};
    private static final Map<View, Slot> SLOTS = new WeakHashMap();
    private static final Map<Class<?>, Boolean> IS_CELL_LAYOUT = new HashMap();
    private static final Map<Class<?>, Method> ICON_SIZE = new HashMap();
    private static final RectF RECT = new RectF();
    private static float widgetCorner = -1.0f;
    private static final LiquidGlass.Glass DOCK_TRAY = new LiquidGlass.Glass();
    private static final RectF TRAY_RECT = new RectF();
    private static final float[] TRAY_OFF = new float[2];
    private static final ArrayDeque<Object[]> STACK = new ArrayDeque<>();
    private static final float[] OFFSET = new float[2];
    private static final Matrix CHECK = new Matrix();
    private static final float[] CHECK_VALUES = new float[9];
    private static int lastLarge = -1;
    private static final int MAX_DOCK = 12;
    private static final TextView[] D_ICON = new TextView[MAX_DOCK];
    private static final float[] D_X = new float[MAX_DOCK];
    private static final float[] D_Y = new float[MAX_DOCK];
    private static final float[] D_SIZE = new float[MAX_DOCK];
    private static final float[] D_PX = new float[MAX_DOCK];
    private static final float[] D_PY = new float[MAX_DOCK];
    private static final float[] D_CORNER = new float[MAX_DOCK];
    private static final int[] D_ORDER = new int[MAX_DOCK];
    private static final float[] TRAY_AT_F = new float[2];
    private static final RectF TRAY_PATH_RECT = new RectF();
    private static float trayPathCorner = -1.0f;
    private static final float[] RECT_CORNER = new float[1];
    /** The widgets' superellipse corners (WidgetCorners.path), exactly. */
    private static final float WIDGET_CORNER_N = WidgetCorners.N;
    /** Its reach R over the circular radius RECT_CORNER holds (R × CIRCLE). */
    private static final float WIDGET_CORNER_K = 1f / WidgetCorners.CIRCLE;
    private static final Outline OUTLINE = new Outline();
    private static final Rect OUTLINE_RECT = new Rect();
    private static final RectF PAINTED = new RectF();
    private static final RectF CLIPPED = new RectF();
    private static final float[] CORNERS = new float[2];
    private static final ArrayList<Slot> SYNC_LIST = new ArrayList<>();
    private static final Map<View, long[]> FOLDER_NUDGES = new WeakHashMap();

    static /* synthetic */ int access$208() {
        int i = nested;
        nested = i + 1;
        return i;
    }

    static /* synthetic */ int access$210() {
        int i = nested;
        nested = i - 1;
        return i;
    }

    private CellGlass() {
    }

    private static final class Slot {
        WeakReference<View> child;
        boolean drew;
        final LiquidGlass.Glass glass;
        boolean missing;
        long nudgedAt;
        int nudges;
        float offsetX;
        float offsetY;
        WeakReference<View> parent;
        boolean seen;
        WeakReference<View> target;
        boolean wasFading;
        final float[] baked = new float[9];
        float bakedAlpha = -1.0f;
        String why = "";
        String traced = "";

        Slot(LiquidGlass.Glass glass) {
            this.glass = glass;
        }

        boolean transform(Matrix matrix) {
            View view = this.child != null ? this.child.get() : null;
            View view2 = this.target != null ? this.target.get() : null;
            if (view == null || view2 == null) {
                return CellGlass.TRACE;
            }
            matrix.setTranslate(view.getLeft(), view.getTop());
            matrix.preConcat(view.getMatrix());
            matrix.preTranslate(this.offsetX - view2.getTranslationX(), this.offsetY - view2.getTranslationY());
            matrix.preConcat(view2.getMatrix());
            return true;
        }
    }

    static void watch(View target, View drawnBy, LiquidGlass.Glass glass) {
        Slot slot = SLOTS.get(target);
        if (slot == null || slot.glass != glass) {
            slot = new Slot(glass);
            SLOTS.put(target, slot);
        }
        slot.parent = new WeakReference<>(drawnBy);
    }

    static void install(ClassLoader classLoader) {
        Class<?> cls;
        boolean z;
        int i;
        HashSet hashSet = new HashSet();
        String[] strArr = CELL_LAYOUTS;
        int length = strArr.length;
        int i2 = 0;
        boolean z2 = false;
        int i3 = 0;
        while (i2 < length) {
            String str = strArr[i2];
            try {
                cls = Class.forName(str, TRACE, classLoader);
                while (cls != null && cls != ViewGroup.class) {
                    if (declares(cls, "dispatchDraw")) {
                        break;
                    } else {
                        cls = cls.getSuperclass();
                    }
                }
            } catch (Throwable th) {
                XLog.i("no " + str);
            }
            cls = ViewGroup.class;
            if (cls == ViewGroup.class) {
                z = true;
                i = i3;
            } else if (hashSet.add(cls)) {
                i = count(XposedBridge.hookAllMethods(cls, "dispatchDraw", hook())) + i3;
                XLog.i("cell glass draws in " + cls.getName() + "#dispatchDraw");
                z = z2;
            } else {
                z = z2;
                i = i3;
            }
            i2++;
            z2 = z;
            i3 = i;
        }
        if (z2) {
            i3 += count(XposedBridge.hookAllMethods(ViewGroup.class, "dispatchDraw", hook()));
            XLog.i("cell glass draws in ViewGroup#dispatchDraw");
        }
        XLog.i("cell glass hooks: " + i3);
    }

    private static int count(java.util.Set<?> hooks) {
        return hooks == null ? 0 : hooks.size();
    }

    private static SafeHook hook() {
        return new SafeHook("dispatchDraw") { // from class: com.monotonnoe.oneglass.engine.CellGlass.1
            @Override // com.monotonnoe.oneglass.engine.SafeHook
            protected void before(XC_MethodHook.MethodHookParam methodHookParam) {
                if ((methodHookParam.thisObject instanceof ViewGroup) && methodHookParam.args.length >= 1 && (methodHookParam.args[0] instanceof Canvas) && CellGlass.isCellLayout(methodHookParam.thisObject.getClass())) {
                    if (methodHookParam.thisObject != CellGlass.activeParent) {
                        CellGlass.STACK.push(new Object[]{CellGlass.activeParent, Integer.valueOf(CellGlass.nested)});
                        Object unused = CellGlass.activeParent = methodHookParam.thisObject;
                        int unused2 = CellGlass.nested = 0;
                        ViewGroup viewGroup = (ViewGroup) methodHookParam.thisObject;
                        Canvas canvas = (Canvas) methodHookParam.args[0];
                        CellGlass.drawDockTray(canvas, viewGroup);
                        CellGlass.beginPass(viewGroup);
                        for (int i = 0; i < viewGroup.getChildCount(); i++) {
                            CellGlass.beforeDrawChild(canvas, viewGroup, viewGroup.getChildAt(i));
                        }
                        CellGlass.endPass(viewGroup);
                        return;
                    }
                    CellGlass.access$208();
                }
            }

            @Override // com.monotonnoe.oneglass.engine.SafeHook
            protected void after(XC_MethodHook.MethodHookParam methodHookParam) {
                if ((methodHookParam.thisObject instanceof ViewGroup) && methodHookParam.thisObject == CellGlass.activeParent) {
                    if (CellGlass.nested > 0) {
                        CellGlass.access$210();
                        return;
                    }
                    ViewGroup viewGroup = (ViewGroup) methodHookParam.thisObject;
                    Canvas canvas = (Canvas) methodHookParam.args[0];
                    for (int i = 0; i < viewGroup.getChildCount(); i++) {
                        GalleryGlare.draw(canvas, viewGroup, viewGroup.getChildAt(i));
                    }
                    Object[] objArr = (Object[]) CellGlass.STACK.pop();
                    Object unused = CellGlass.activeParent = objArr[0];
                    int unused2 = CellGlass.nested = ((Integer) objArr[1]).intValue();
                }
            }
        };
    }

    private static boolean declares(Class<?> cls, String str) {
        for (Method method : cls.getDeclaredMethods()) {
            if (method.getName().equals(str)) {
                return true;
            }
        }
        return TRACE;
    }

    public static boolean isCellLayout(Class<?> cls) {
        Boolean bool = IS_CELL_LAYOUT.get(cls);
        if (bool == null) {
            String name = cls.getName();
            bool = Boolean.valueOf((name.endsWith(".WorkspaceCellLayout") || name.endsWith(".HotseatCellLayout") || name.endsWith(".ApplistCellLayout")) ? true : TRACE);
            IS_CELL_LAYOUT.put(cls, bool);
        }
        return bool.booleanValue();
    }

    private static float dockGap(int i, float f, float f2, float f3) {
        if (i <= 1) {
            return 0.0f;
        }
        // 9.29: up to four icons keep the gap four have and stand in the middle, as on iOS
        // (three icons used to spread out to the platter's ends).
        int n = Math.max(i, 4);
        float f4 = ((f - (n * f2)) - (2.0f * f3)) / (n - 1);
        if (f4 >= IOS_MIN_GAP * f2) {
            return f4;
        }
        float f5 = IOS_MIN_GAP * f2;
        return (f - (((float) i) * f2)) - (((float) (i + (-1))) * f5) >= 0.0f ? f5 : Math.max(0.0f, (f - (i * f2)) / (i + 1));
    }

    private static float dockFirst(int i, float f, float f2, float f3, float f4, float f5) {
        return i <= 1 ? f5 / 2.0f : ((f2 - ((i * f3) + ((i - 1) * f4))) / 2.0f) + f + (f3 / 2.0f);
    }

    /**
     * iOS's large-icon dock or its small-icon one. Auto (9.27): One UI's large icons get the
     * large one, its small and medium icons the small one (iOS has only two); where One UI's
     * setting cannot be read, the icons' own size decides.
     */
    private static boolean largeDock(float f, float f2, Context context) {
        boolean z;
        int level = HomeIconSize.UNKNOWN;
        if (Config.dockSize == 1) {
            z = false;
        } else if (Config.dockSize == 2) {
            z = true;
        } else {
            level = HomeIconSize.level(context);
            z = level != HomeIconSize.UNKNOWN ? level == HomeIconSize.LARGE : f2 > 0.0f && f >= LARGE_AT * f2;
        }
        if ((z ? 1 : 0) != lastLarge) {
            lastLarge = z ? 1 : 0;
            XLog.i(String.format(Locale.ROOT, "dock: One UI's icons %.3f of the width, size setting %d, dock setting %d -> iOS %s icons",
                    f2 > 0.0f ? f / f2 : 0.0f, level, Config.dockSize, z ? "large" : "small"));
        }
        return z;
    }

    public static void drawDockTray(Canvas canvas, ViewGroup viewGroup) {
        float f;
        int max;
        int i;
        if (isHotseat(viewGroup.getClass())) {
            if (!Config.dockTray || Settings.style != 0 || !LiquidGlass.available()) {
                DockLayout.clear();
                return;
            }
            if (arrangeDock(viewGroup)) {
                if (!canvas.isHardwareAccelerated()) {
                    DOCK_TRAY.markBare();
                    return;
                }
                float f2 = trayCorner;
                float f3 = trayTile;
                float f4 = TRAY_RECT.left;
                float f5 = TRAY_RECT.top;
                float f6 = TRAY_RECT.right;
                float f7 = TRAY_RECT.bottom;
                int i2 = 0;
                ViewGroup viewGroup2 = viewGroup;
                while (i2 < 4 && (f4 < 0.0f || f5 < 0.0f || f6 > viewGroup2.getWidth() || f7 > viewGroup2.getHeight())) {
                    ViewParent parent = viewGroup2.getParent();
                    if (!(parent instanceof ViewGroup)) {
                        break;
                    }
                    ViewGroup viewGroup3 = (ViewGroup) parent;
                    if (viewGroup3.getClipChildren()) {
                        viewGroup3.setClipChildren(TRACE);
                    }
                    if (viewGroup3.getClipToPadding()) {
                        viewGroup3.setClipToPadding(TRACE);
                    }
                    float left = (viewGroup2.getLeft() + viewGroup2.getTranslationX()) - viewGroup3.getScrollX();
                    float translationY = (viewGroup2.getTranslationY() + viewGroup2.getTop()) - viewGroup3.getScrollY();
                    f4 += left;
                    f6 += left;
                    f5 += translationY;
                    f7 += translationY;
                    i2++;
                    viewGroup2 = viewGroup3;
                }
                if (trayParent == null || trayParent.get() != viewGroup) {
                    trayParent = new WeakReference<>(viewGroup);
                }
                if (trayPath == null || trayPathCorner != f2 || trayPathRound != trayRound || !TRAY_PATH_RECT.equals(TRAY_RECT)) {
                    if (trayRound) {
                        trayPath = new Path();
                        trayPath.addRoundRect(TRAY_RECT, f2, f2, Path.Direction.CW);
                    } else {
                        trayPath = ContinuousCorners.path(new Path(), TRAY_RECT, f2);
                    }
                    trayPathRound = trayRound;
                    TRAY_PATH_RECT.set(TRAY_RECT);
                    trayPathCorner = f2;
                }
                DOCK_TRAY.anchor = trayParent;
                // iOS's platter corners are superellipses, drawn by the shader.
                DOCK_TRAY.cornerN = trayRound ? trayN : 0.0f;
                DOCK_TRAY.cornerK = 1.0f;
                DOCK_TRAY.adaptive = TRACE;
                // 8.89: the platter's own settings (the Dock group).
                DOCK_TRAY.saturation = Config.dockSaturation;
                float max2 = Math.max(1.0f, Math.min(TRAY_RECT.width(), TRAY_RECT.height()));
                DOCK_TRAY.lensHeight = Math.min(DOCK_TRAY_RIM, Config.dockLensHeight);
                DOCK_TRAY.lensAmount = Config.dockLens;
                DOCK_TRAY.iosLook = true;
                DOCK_TRAY.zoom = 1.0f;
                DOCK_TRAY.faceGain = Config.dockTrayGain;
                DOCK_TRAY.shape = (Build.VERSION.SDK_INT < 33 || trayRound) ? null : trayPath;
                DOCK_TRAY.rimScale = DOCK_TRAY_RIM;
                DOCK_TRAY.rimAbs = Config.dockRim;
                DOCK_TRAY.hairAbs = Config.dockHairline;
                // The platter is never coloured with the glass (iOS's dock keeps its clear glass
                // whatever the icons are tinted). Its own milkiness (the dock milkiness setting):
                // white of that share over it at night, DOCK_DAY_MILK of it by day.
                boolean night = (viewGroup.getResources().getConfiguration().uiMode & 48) == 32;
                float milk = Math.max(0.0f, Math.min(1.0f, Config.dockMilk * (night ? 1.0f : DOCK_DAY_MILK)));
                DOCK_TRAY.faceGain = Config.dockTrayGain * (1.0f - milk);
                DOCK_TRAY.faceOffset = milk;
                // 9.13: only the dock's own milkiness (the Home glass's is not laid over it too).
                DOCK_TRAY.milk = 0.0f;
                DOCK_TRAY.tint = 0;
                try {
                    if (DOCK_TRAY.draw(canvas, viewGroup, TRAY_RECT, f2, 1.0f, (Config.dockBlur * f3) / max2)) {
                        LiquidGlass.onDrawn(viewGroup.getContext());
                    }
                } catch (Throwable th) {
                }
            }
        }
    }

    /**
     * 9.36: the dock platter's glass on another glass (the Home screen's search pill): the
     * Dock group's settings exactly as drawDockTray sets them (saturation, refraction, rim,
     * hairline, milkiness, brightness, no colour), the blur at the platter's own radius in px.
     * The shape stays the caller's. Returns the blur to pass to draw().
     */
    static float dockLook(LiquidGlass.Glass g, View view, RectF rect) {
        g.saturation = Config.dockSaturation;
        g.lensHeight = Math.min(DOCK_TRAY_RIM, Config.dockLensHeight);
        g.lensAmount = Config.dockLens;
        g.iosLook = true;
        g.iosPill = false;
        g.zoom = 1.0f;
        g.adaptive = TRACE;
        g.wideShare = 0f;
        g.lensK = LiquidGlass.IOS_LENS_K;
        g.lookPx = 1.0f;
        g.rimScale = DOCK_TRAY_RIM;
        g.rimAbs = Config.dockRim;
        g.hairAbs = Config.dockHairline;
        boolean night = (view.getResources().getConfiguration().uiMode & 48) == 32;
        float milk = Math.max(0.0f, Math.min(1.0f, Config.dockMilk * (night ? 1.0f : DOCK_DAY_MILK)));
        g.faceGain = Config.dockTrayGain * (1.0f - milk);
        g.faceOffset = milk;
        g.milk = 0.0f;
        g.tint = 0;
        float min = Math.max(1.0f, Math.min(rect.width(), rect.height()));
        // The platter blurs by dockBlur of its icon tile; before the dock is laid out, a tile
        // of iOS's proportions to the pill (the medium dock's 0.1658 W over the pill's 0.0681 W).
        float tile = trayTile > 0f ? trayTile : min * (0.1658f / PillLook.HEIGHT);
        return (Config.dockBlur * tile) / min;
    }

    private static boolean arrangeDock(ViewGroup viewGroup) {
        float f;
        float f2;
        float f3;
        float f4;
        float f5;
        float f6;
        float f7;
        float left;
        float top;
        float left2;
        float height;
        float f8 = Float.MAX_VALUE;
        float f9 = Float.MAX_VALUE;
        float f10 = -3.4028235E38f;
        float f11 = -3.4028235E38f;
        float f12 = 0.0f;
        float f13 = 0.0f;
        int i2 = 0;
        int i = 0;
        boolean z = true;
        for (int i4 = 0; i4 < viewGroup.getChildCount(); i4++) {
            View childAt = viewGroup.getChildAt(i4);
            if (childAt.getVisibility() != View.VISIBLE || childAt.getAlpha() <= 0.0f
                    || childAt.getWidth() <= 0 || childAt.getHeight() <= 0) {
                continue;
            }
            i++;
            float[] fArr = TRAY_OFF;
            fArr[0] = childAt.getLeft();
            fArr[1] = childAt.getTop();
            TextView iconIn = iconIn(childAt, 0, fArr);
            if (iconIn != null && shape(iconIn)) {
                left = fArr[0] + RECT.left;
                top = fArr[1] + RECT.top;
                left2 = fArr[0] + RECT.right;
                height = fArr[1] + RECT.bottom;
                if (RECT.width() > f12) {
                    f12 = RECT.width();
                    f13 = RECT_CORNER[0];
                }
                if (i2 < MAX_DOCK && DockLayout.canPlace(iconIn)) {
                    D_ICON[i2] = iconIn;
                    D_X[i2] = (RECT.width() / 2.0f) + left;
                    D_Y[i2] = (RECT.height() / 2.0f) + top;
                    D_SIZE[i2] = RECT.width();
                    D_PX[i2] = RECT.centerX();
                    D_PY[i2] = RECT.centerY();
                    D_CORNER[i2] = RECT_CORNER[0];
                    i2++;
                } else {
                    z = false;
                }
            } else {
                z = false;
                float min = Math.min(childAt.getWidth(), childAt.getHeight()) * 0.08f;
                left = childAt.getLeft() + min;
                top = childAt.getTop() + min;
                left2 = (childAt.getLeft() + childAt.getWidth()) - min;
                height = (childAt.getHeight() + childAt.getTop()) - min;
            }
            if (left < f8) f8 = left;
            if (top < f9) f9 = top;
            if (left2 > f10) f10 = left2;
            if (height > f11) f11 = height;
        }
        if (i == 0 || f10 <= f8 || f11 <= f9) {
            DockLayout.clear();
            return TRACE;
        }
        if (f12 <= 0.0f) {
            f2 = Math.min(f10 - f8, f11 - f9);
            f = f2 * 0.24f;
        } else {
            f = f13;
            f2 = f12;
        }
        View rootView = viewGroup.getRootView();
        float width = rootView.getWidth();
        float height2 = rootView.getHeight();
        layoutOffset(viewGroup, TRAY_AT_F);
        float f14 = TRAY_AT_F[0];
        float f15 = TRAY_AT_F[1];
        if ((!z || i2 != i || i2 <= 0 || width <= 0.0f || height2 <= width || f10 - f8 <= f11 - f9) ? TRACE : true) {
            boolean largeDock = largeDock(f2, width, viewGroup.getContext());
            boolean mediumDock = !largeDock && Config.dockSize == 0
                    && HomeIconSize.level(viewGroup.getContext()) == HomeIconSize.MEDIUM;
            if (largeDock) {
                f3 = IOS_L_SIDE * width;
                f4 = IOS_L_HEIGHT * width;
                f5 = IOS_L_PAD * width;
                f6 = IOS_L_BOTTOM * width;
                f7 = IOS_L_CORNER;
            } else if (mediumDock) {
                f3 = IOS_SIDE * width;
                f4 = IOS_M_HEIGHT * width;
                f5 = IOS_M_PAD * width;
                f6 = IOS_BOTTOM * width;
                f7 = IOS_DOCK_CORNER;
            } else {
                f3 = IOS_SIDE * width;
                f4 = IOS_HEIGHT * width;
                f5 = IOS_PAD * width;
                f6 = IOS_BOTTOM * width;
                f7 = IOS_DOCK_CORNER;
            }
            float f16 = width - (2.0f * f3);
            // The icons stand where iOS's do: laid out for iOS's tile, each icon scaled to it
            // (9.27: the small-icon dock too, so One UI's medium icons come out as iOS's small).
            float tile = (largeDock ? IOS_L_TILE : mediumDock ? IOS_M_TILE : IOS_TILE) * width;
            float iconScale = Math.max(0.6f, Math.min(1.25f, tile / f2));
            float max = Math.max(f4, 1.08f * tile);
            float dockGap = dockGap(i2, f16, tile, f5);
            float dockFirst = dockFirst(i2, f3, f16, tile, dockGap, width);
            float f17 = 0.0f;
            for (int i5 = 0; i5 < i2; i5++) {
                f17 += D_Y[i5];
            }
            float min2 = Math.min((f17 / i2) + f15, (height2 - f6) - (max / 2.0f));
            for (int i6 = 0; i6 < i2; i6++) {
                D_ORDER[i6] = i6;
            }
            for (int i7 = 1; i7 < i2; i7++) {
                int i8 = D_ORDER[i7];
                int i9 = i7 - 1;
                while (i9 >= 0 && D_X[D_ORDER[i9]] > D_X[i8]) {
                    D_ORDER[i9 + 1] = D_ORDER[i9];
                    i9--;
                }
                D_ORDER[i9 + 1] = i8;
            }
            int i10 = 0;
            float f18 = 0.0f;
            while (i10 < i2) {
                int i11 = D_ORDER[i10];
                DockLayout.set(D_ICON[i11], (dockFirst + (i10 * (tile + dockGap))) - (D_X[i11] + f14), min2 - (D_Y[i11] + f15), iconScale, D_PX[i11], D_PY[i11], D_SIZE[i11]);
                i10++;
                f18 = (D_CORNER[i11] * 1.0f) + f18;
            }
            DockLayout.keep(D_ICON, i2);
            TRAY_RECT.set(f3 - f14, (min2 - (max / 2.0f)) - f15, (width - f3) - f14, ((max / 2.0f) + min2) - f15);
            trayCorner = Math.min(f7 * max, max / 2.0f);
            trayRound = true;
            trayN = largeDock ? IOS_L_CORNER_N : IOS_DOCK_CORNER_N;
            trayTile = tile;
        } else {
            DockLayout.clear();
            float min3 = Math.min(width, height2) * Config.dockTrayEdge;
            float f19 = Config.dockTrayPad * f2;
            if (width > 0.0f && height2 > 0.0f) {
                f19 = Math.min(Math.min(Math.min(f19, (f14 + f8) - min3), (width - (f14 + f10)) - min3), (height2 - (f15 + f11)) - min3);
            }
            float max2 = Math.max(f19, 0.05f * f2);
            TRAY_RECT.set(f8 - max2, f9 - max2, f10 + max2, f11 + max2);
            trayRound = TRACE;
            trayCorner = Math.min(f + max2, Math.min(TRAY_RECT.width(), TRAY_RECT.height()) / 2.0f);
            trayTile = f2;
        }
        for (int i12 = 0; i12 < i2; i12++) {
            D_ICON[i12] = null;
        }
        if (TRAY_RECT.isEmpty()) {
            return TRACE;
        }
        return true;
    }

    private static void layoutOffset(View view, float[] fArr) {
        float f;
        float f2 = 0.0f;
        float f3 = 0.0f;
        while (true) {
            if (view == null) {
                f = f2;
                break;
            }
            f3 += view.getLeft();
            float top = f2 + view.getTop();
            Object parent = view.getParent();
            if (!(parent instanceof View)) {
                f = top;
                break;
            }
            f3 -= ((View) parent).getScrollX();
            f2 = top - ((View) parent).getScrollY();
            view = (View) parent;
        }
        fArr[0] = f3;
        fArr[1] = f;
    }

    private static TextView iconIn(View view, int i, float[] fArr) {
        if (view.getVisibility() != 0) {
            return null;
        }
        if (view instanceof TextView) {
            return (((TextView) view).getCompoundDrawables()[1] != null || iconSize((TextView) view) > 0.0f) ? (TextView) view : null;
        }
        if (i >= 3 || !(view instanceof ViewGroup)) {
            return null;
        }
        ViewGroup viewGroup = (ViewGroup) view;
        for (int i2 = 0; i2 < viewGroup.getChildCount(); i2++) {
            View childAt = viewGroup.getChildAt(i2);
            float left = childAt.getLeft() - viewGroup.getScrollX();
            float top = childAt.getTop() - viewGroup.getScrollY();
            fArr[0] = fArr[0] + left;
            fArr[1] = fArr[1] + top;
            TextView iconIn = iconIn(childAt, i + 1, fArr);
            if (iconIn != null) {
                return iconIn;
            }
            fArr[0] = fArr[0] - left;
            fArr[1] = fArr[1] - top;
        }
        return null;
    }

    private static boolean isHotseat(Class<?> cls) {
        return cls.getName().endsWith(".HotseatCellLayout");
    }

    public static void beforeDrawChild(Canvas canvas, ViewGroup viewGroup, View view) {
        Slot slot;
        int i;
        int i2;
        corners(view);
        if (Config.glassFolders || Config.glassWidgets) {
            if (Settings.style != 0 || !LiquidGlass.available()) {
                FolderDiag.log("cellGlass.skip", viewGroup.getClass().getSimpleName() + ": style " + Settings.style + ", liquid glass available " + LiquidGlass.available());
                return;
            }
            boolean endsWith = viewGroup.getClass().getName().endsWith(".ApplistCellLayout");
            if ((!endsWith || Config.drawer) && view.getVisibility() == 0) {
                float[] fArr = OFFSET;
                fArr[0] = 0.0f;
                fArr[1] = 0.0f;
                View find = find(view, 0, fArr);
                if (find != null) {
                    Slot slot2 = SLOTS.get(find);
                    if (slot2 != null) {
                        slot2.seen = true;
                    }
                    if (FolderDiag.wants("cellGlass.found") && !(find instanceof AppWidgetHostView)) {
                        FolderDiag.log("cellGlass.found", FolderDiag.cls(find) + " in cell " + FolderDiag.cls(view) + " offset " + fArr[0] + "," + fArr[1] + " alpha " + (view.getAlpha() * find.getAlpha()) + " placeholder " + placeholder(find));
                    }
                    float alpha = view.getAlpha() * find.getAlpha();
                    boolean placeholder = placeholder(find);
                    if (alpha <= 0.0f || placeholder) {
                        Slot slot3 = SLOTS.get(find);
                        if (slot3 != null) {
                            slot3.why = placeholder ? "stand-in icon (" + topName(find) + ")" : "hidden: alpha cell " + r1(view.getAlpha()) + " folder " + r1(find.getAlpha());
                            if (slot3.child == null || slot3.child.get() != view) {
                                slot3.child = new WeakReference<>(view);
                            }
                            slot3.offsetX = fArr[0];
                            slot3.offsetY = fArr[1];
                            if (slot3.transform(CHECK)) {
                                CHECK.getValues(slot3.baked);
                            }
                            slot3.bakedAlpha = alpha;
                            if (placeholder) {
                                slot3.glass.markBare();
                                return;
                            }
                            return;
                        }
                        return;
                    }
                    if (!shape(find)) {
                        if (slot2 != null) {
                            slot2.why = "no shape (" + topName(find) + ")";
                            return;
                        }
                        return;
                    }
                    if (!canvas.isHardwareAccelerated()) {
                        if (slot2 != null) {
                            slot2.why = "software canvas";
                        }
                        Slot slot4 = SLOTS.get(find);
                        if (slot4 != null) {
                            slot4.glass.markBare();
                            IconBlur.noteBare(viewGroup, canvas, "widget in software canvas " + canvas.getClass().getName());
                            return;
                        }
                        return;
                    }
                    Slot slot5 = SLOTS.get(find);
                    if (slot5 == null) {
                        Slot slot6 = new Slot(new LiquidGlass.Glass());
                        SLOTS.put(find, slot6);
                        slot = slot6;
                    } else {
                        slot = slot5;
                    }
                    if (slot.parent == null || slot.parent.get() != viewGroup) {
                        slot.parent = new WeakReference<>(viewGroup);
                        slot.glass.anchor = slot.parent;
                    }
                    boolean z = find instanceof AppWidgetHostView;
                    IconBlur.homeLens(slot.glass, z);
                    if (z) {
                        int[] span = WidgetCorners.span(view.getLayoutParams());
                        if (Config.iosWidgetCorners) {
                            RECT.set(0.0f, 0.0f, find.getWidth(), find.getHeight());
                            RECT_CORNER[0] = Math.min(Math.min(RECT.width(), RECT.height()) / 2.0f, WidgetCorners.radius(RECT.width(), RECT.height(), span) * WidgetCorners.CIRCLE);
                        }
                    }
                    // 9.33: the widget's glass in the widget's own corners, the superellipse
                    // |x|^3 + |y|^3 = R^3 that WidgetCorners.path draws.
                    if (z && Config.iosWidgetCorners) {
                        slot.glass.cornerN = WIDGET_CORNER_N;
                        slot.glass.cornerK = WIDGET_CORNER_K;
                    } else {
                        slot.glass.cornerN = 0.0f;
                        slot.glass.cornerK = 1.0f;
                    }
                    slot.glass.shape = null;
                    if (slot.child == null || slot.child.get() != view) {
                        slot.child = new WeakReference<>(view);
                    }
                    if (slot.target == null || slot.target.get() != find) {
                        slot.target = new WeakReference<>(find);
                    }
                    slot.offsetX = fArr[0];
                    slot.offsetY = fArr[1];
                    if (slot.transform(CHECK)) {
                        CHECK.getValues(slot.baked);
                    }
                    slot.bakedAlpha = view.getAlpha() * find.getAlpha();
                    canvas.save();
                    try {
                        canvas.translate(view.getLeft(), view.getTop());
                        canvas.concat(view.getMatrix());
                        canvas.translate(fArr[0] - find.getTranslationX(), fArr[1] - find.getTranslationY());
                        canvas.concat(find.getMatrix());
                        float[] of = DockLayout.of(find);
                        if (of != null) {
                            canvas.translate(of[0], of[1]);
                            canvas.scale(of[2], of[2], of[3], of[4]);
                        }
                        float alpha2 = view.getAlpha() * find.getAlpha();
                        float f = endsWith ? Config.drawerBlur : Config.glassBlur;
                        int i3 = (!endsWith || Config.drawerTint <= 0) ? Settings.backgroundAlpha : Config.drawerTint;
                        int autoTint = IconBlur.autoTint(viewGroup, i3);
                        slot.glass.lookPx = LiquidGlass.lookPxOf((of != null ? of[2] : 1.0f) * find.getScaleX());
                        slot.glass.faceOffset = 0.0f;
                        slot.glass.faceGain = 1.0f;
                        boolean z2 = slot.glass.iosLook && IconBlur.iosClear(viewGroup);
                        slot.glass.adaptive = !z2 ? true : TRACE;
                        if (z2) {
                            float iosVeil = LiquidGlass.iosVeil(z ? 0.14f : 0.122f, i3);
                            slot.glass.faceGain = 1.0f - iosVeil;
                            slot.glass.faceOffset = iosVeil;
                            f = LiquidGlass.iosBlur(z ? 0.016f : 0.022f, Math.min(RECT.width(), RECT.height()), slot.glass.lookPx);
                            i = 0;
                            i2 = 0;
                        } else if (slot.glass.iosLook && IconBlur.isWhiteVeil(autoTint)) {
                            slot.glass.faceOffset = (i3 * DOCK_TRAY_RIM) / 255.0f;
                            i = 0;
                            i2 = 0;
                        } else {
                            i = autoTint;
                            i2 = i3;
                        }
                        slot.glass.tint = i;
                        boolean draw = slot.glass.draw(canvas, viewGroup, RECT, RECT_CORNER[0], alpha2, f);
                        if (!z && FolderDiag.wants("cellGlass")) {
                            FolderDiag.log("cellGlass", FolderDiag.cls(find) + " in " + viewGroup.getClass().getSimpleName() + ": rect " + RECT.toShortString() + " corner " + RECT_CORNER[0] + " alpha " + alpha2 + " tint " + Integer.toHexString(i) + " outline " + (IconOutline.typical(viewGroup.getContext()) != null ? true : TRACE) + " -> " + (draw ? "drawn" : "not drawn: " + slot.glass.failure));
                        }
                        slot.drew = draw;
                        if (draw) {
                            LiquidGlass.onDrawn(viewGroup.getContext());
                            if (i == 0 || !slot.glass.tintDrawn) {
                                if (0 != 0) {
                                    IconBlur.drawTint(canvas, viewGroup, (Path) null, i2);
                                } else {
                                    IconBlur.drawTint(canvas, viewGroup, RECT, RECT_CORNER[0], i2);
                                }
                            }
                        }
                    } finally {
                        canvas.restore();
                    }
                }
            }
        }
    }

    private static void corners(View cell) {
        View host = widgetHost(cell, 0);
        if (host != null) {
            WidgetCorners.apply(host, WidgetCorners.span(cell.getLayoutParams()),
                    Config.iosWidgetCorners);
        }
    }

    private static View widgetHost(View view, int i) {
        if (!(view instanceof AppWidgetHostView)) {
            if (i >= 3 || !(view instanceof ViewGroup)) {
                return null;
            }
            ViewGroup viewGroup = (ViewGroup) view;
            for (int i2 = 0; i2 < viewGroup.getChildCount(); i2++) {
                View widgetHost = widgetHost(viewGroup.getChildAt(i2), i + 1);
                if (widgetHost != null) {
                    return widgetHost;
                }
            }
            return null;
        }
        return view;
    }

    private static View find(View view, int i, float[] fArr) {
        if (view.getVisibility() != 0) {
            return null;
        }
        if (!Config.glassWidgets || !(view instanceof AppWidgetHostView)) {
            if (i >= 3 || !(view instanceof ViewGroup)) {
                return null;
            }
            ViewGroup viewGroup = (ViewGroup) view;
            for (int i2 = 0; i2 < viewGroup.getChildCount(); i2++) {
                View childAt = viewGroup.getChildAt(i2);
                float left = (childAt.getLeft() + childAt.getTranslationX()) - viewGroup.getScrollX();
                float top = (childAt.getTop() + childAt.getTranslationY()) - viewGroup.getScrollY();
                fArr[0] = fArr[0] + left;
                fArr[1] = fArr[1] + top;
                View find = find(childAt, i + 1, fArr);
                if (find != null) {
                    return find;
                }
                fArr[0] = fArr[0] - left;
                fArr[1] = fArr[1] - top;
            }
            return null;
        }
        return view;
    }

    static boolean covers(View view) {
        return TRACE;
    }

    private static boolean isFolderIcon(View view) {
        if ((view instanceof TextView) && view.getClass().getName().contains("Folder")) {
            return true;
        }
        return TRACE;
    }

    private static boolean placeholder(View view) {
        if (!(view instanceof TextView)) {
            return TRACE;
        }
        Drawable drawable = ((TextView) view).getCompoundDrawables()[1];
        return (drawable instanceof ColorDrawable) && (((ColorDrawable) drawable).getColor() >>> 24) == 0;
    }

    private static boolean shape(View view) {
        float width;
        float paddingTop;
        float f;
        if (view instanceof AppWidgetHostView) {
            if (widgetShape(view)) {
                return true;
            }
            RECT.set(view.getPaddingLeft(), view.getPaddingTop(), view.getWidth() - view.getPaddingRight(), view.getHeight() - view.getPaddingBottom());
            RECT_CORNER[0] = widgetCorner();
            if (RECT.isEmpty()) {
                return TRACE;
            }
            return true;
        }
        TextView textView = (TextView) view;
        Drawable drawable = textView.getCompoundDrawables()[1];
        if (drawable != null && !drawable.getBounds().isEmpty()) {
            f = drawable.getBounds().width();
            width = textView.getCompoundPaddingLeft() + ((((textView.getWidth() - textView.getCompoundPaddingLeft()) - textView.getCompoundPaddingRight()) - f) / 2.0f);
            paddingTop = textView.getPaddingTop();
        } else {
            float iconSize = iconSize(textView);
            if (iconSize <= 0.0f) {
                iconSize = Math.min(textView.getWidth(), textView.getHeight()) * 0.7f;
            }
            width = (textView.getWidth() - iconSize) / 2.0f;
            paddingTop = textView.getPaddingTop();
            f = iconSize;
        }
        if (f <= 0.0f) {
            return TRACE;
        }
        IconOutline typical = IconOutline.typical(textView.getContext());
        float max = Math.max(1.0f, Config.outlineInset * f);
        if (typical != null) {
            RECT.set((typical.left * f) + width, (typical.top * f) + paddingTop, width + (typical.right * f), paddingTop + (typical.bottom * f));
            RECT.inset(max, max);
            RECT_CORNER[0] = Math.max(0.0f, (typical.corner * f) - max);
        } else {
            RECT.set(width, paddingTop, width + f, f + paddingTop);
            RECT.inset(max, max);
            RECT_CORNER[0] = RECT.width() * 0.24f;
        }
        RECT_CORNER[0] = Math.min(RECT_CORNER[0], Math.min(RECT.width(), RECT.height()) / 2.0f);
        return true;
    }

    private static boolean widgetShape(View view) {
        RectF rectF;
        float f;
        PAINTED.setEmpty();
        CLIPPED.setEmpty();
        CORNERS[0] = -1.0f;
        CORNERS[1] = -1.0f;
        outlines(view, 0, 0.0f, 0.0f);
        float width = view.getWidth() * view.getHeight() * DOCK_TRAY_RIM;
        if (CORNERS[0] > 0.0f && PAINTED.width() * PAINTED.height() >= width) {
            rectF = PAINTED;
            f = CORNERS[0];
        } else {
            if (CORNERS[1] <= 0.0f || CLIPPED.width() * CLIPPED.height() < width) {
                return TRACE;
            }
            rectF = CLIPPED;
            f = CORNERS[1];
        }
        RECT.set(rectF);
        float max = Math.max(1.0f, Math.min(RECT.width(), RECT.height()) * 0.01f);
        RECT.inset(max, max);
        RECT_CORNER[0] = Math.max(0.0f, Math.min(f - max, Math.min(RECT.width(), RECT.height()) / 2.0f));
        return !RECT.isEmpty();
    }

    private static void outlines(View view, int i, float f, float f2) {
        if (view.getVisibility() == 0) {
            ViewOutlineProvider outlineProvider = view.getOutlineProvider();
            if (outlineProvider != null && view.getWidth() > 0 && view.getHeight() > 0) {
                OUTLINE.setEmpty();
                try {
                    outlineProvider.getOutline(view, OUTLINE);
                    float radius = OUTLINE.getRadius();
                    if (radius > 0.0f && OUTLINE.getRect(OUTLINE_RECT) && OUTLINE_RECT.intersect(0, 0, view.getWidth(), view.getHeight()) && !OUTLINE_RECT.isEmpty()) {
                        boolean z = view.getBackground() != null;
                        RectF rectF = z ? PAINTED : CLIPPED;
                        if (OUTLINE_RECT.width() * OUTLINE_RECT.height() > rectF.width() * rectF.height()) {
                            rectF.set(OUTLINE_RECT);
                            rectF.offset(f, f2);
                            CORNERS[z ? (char) 0 : (char) 1] = radius;
                        }
                    }
                } catch (Throwable th) {
                }
            }
            if (i < 3 && (view instanceof ViewGroup)) {
                ViewGroup viewGroup = (ViewGroup) view;
                for (int i2 = 0; i2 < viewGroup.getChildCount(); i2++) {
                    View childAt = viewGroup.getChildAt(i2);
                    outlines(childAt, i + 1, ((childAt.getLeft() + f) + childAt.getTranslationX()) - viewGroup.getScrollX(), ((childAt.getTop() + f2) + childAt.getTranslationY()) - viewGroup.getScrollY());
                }
            }
        }
    }

    private static float iconSize(TextView textView) {
        Method method;
        Class<?> cls = textView.getClass();
        if (ICON_SIZE.containsKey(cls)) {
            method = ICON_SIZE.get(cls);
        } else {
            method = null;
            for (Class<?> cls2 = cls; cls2 != null && method == null; cls2 = cls2.getSuperclass()) {
                try {
                    method = cls2.getDeclaredMethod("getIconSize", new Class[0]);
                    method.setAccessible(true);
                } catch (Throwable th) {
                    method = null;
                }
            }
            ICON_SIZE.put(cls, method);
        }
        if (method == null) {
            return -1.0f;
        }
        try {
            Object invoke = method.invoke(textView, new Object[0]);
            return invoke instanceof Number ? ((Number) invoke).floatValue() : -1.0f;
        } catch (Throwable th2) {
            return -1.0f;
        }
    }

    private static float widgetCorner() {
        if (widgetCorner < 0f) {
            try {
                widgetCorner = Resources.getSystem().getDimension(
                        android.R.dimen.system_app_widget_background_radius);
            } catch (Throwable t) {
                widgetCorner = 24f * Resources.getSystem().getDisplayMetrics().density;
            }
        }
        return widgetCorner;
    }

    public static void beginPass(ViewGroup viewGroup) {
        if (!SLOTS.isEmpty()) {
            for (Slot slot : SLOTS.values()) {
                if (slot.parent != null && slot.parent.get() == viewGroup) {
                    slot.seen = TRACE;
                    slot.drew = TRACE;
                }
            }
        }
    }

    public static void endPass(ViewGroup viewGroup) {
        if (!SLOTS.isEmpty()) {
            for (Slot slot : SLOTS.values()) {
                if (slot.parent != null && slot.parent.get() == viewGroup) {
                    View view = slot.target != null ? slot.target.get() : null;
                    slot.missing = (!(view instanceof AppWidgetHostView ? Config.glassWidgets : Config.glassFolders) || view == null || slot.drew) ? false : true;
                    if (slot.drew) {
                        slot.nudges = 0;
                    }
                }
            }
        }
    }

    static void trace(View view, View view2, String str) {
    }

    private static float r1(float f) {
        return Math.round(f * 10.0f) / 10.0f;
    }

    private static String vis(View view) {
        int visibility = view.getVisibility();
        return visibility == 0 ? "visible" : visibility == 4 ? "INVISIBLE" : "GONE";
    }

    static String topName(View view) {
        if (!(view instanceof TextView)) {
            return "-";
        }
        Drawable drawable = ((TextView) view).getCompoundDrawables()[1];
        return drawable == null ? "none" : drawable.getClass().getSimpleName() + " " + drawable.getBounds().width() + "x" + drawable.getBounds().height() + " a" + drawable.getAlpha();
    }

    private static boolean glassNow(View view, View view2) {
        if (Settings.style != 0 || !LiquidGlass.available()) {
            return TRACE;
        }
        if (view2 instanceof AppWidgetHostView) {
            if (!Config.glassWidgets) {
                return TRACE;
            }
        } else if (!Config.glassFolders) {
            return TRACE;
        }
        if (!view.getClass().getName().endsWith(".ApplistCellLayout") || Config.drawer) {
            return true;
        }
        return TRACE;
    }

    static boolean nudgeFor(View view) {
        View view2 = null;
        int i = 0;
        ViewParent viewParent = view.getParent();
        while (true) {
            if (i >= 5 || !(viewParent instanceof View)) {
                break;
            }
            if (!isCellLayout(viewParent.getClass())) {
                i++;
                viewParent = viewParent.getParent();
            } else {
                view2 = (View) viewParent;
                break;
            }
        }
        if (view2 == null) {
            return TRACE;
        }
        long[] jArr = FOLDER_NUDGES.get(view);
        if (jArr == null) {
            jArr = new long[2];
            FOLDER_NUDGES.put(view, jArr);
        }
        if (jArr[0] >= 3) {
            return TRACE;
        }
        long uptimeMillis = SystemClock.uptimeMillis();
        if (uptimeMillis - jArr[1] > 250) {
            jArr[0] = jArr[0] + 1;
            jArr[1] = uptimeMillis;
            view2.postInvalidateOnAnimation();
            XLog.i("folder glass: a folder drew without its glass, " + view2.getClass().getSimpleName() + " asked to draw it");
        }
        return true;
    }

    private static boolean changed(Slot slot) {
        View view = slot.child != null ? slot.child.get() : null;
        View view2 = slot.target != null ? slot.target.get() : null;
        if (view == null || view2 == null) {
            return TRACE;
        }
        if (Math.abs((view2.getAlpha() * view.getAlpha()) - slot.bakedAlpha) > 0.004f) {
            return true;
        }
        if (!slot.transform(CHECK)) {
            return TRACE;
        }
        CHECK.getValues(CHECK_VALUES);
        int i = 0;
        while (i < 9) {
            if (Math.abs(CHECK_VALUES[i] - slot.baked[i]) > ((i == 2 || i == 5) ? DOCK_TRAY_RIM : 0.001f)) {
                return true;
            }
            i++;
        }
        return TRACE;
    }

    static void sync() {
        syncTray();
        if (!SLOTS.isEmpty()) {
            SYNC_LIST.addAll(SLOTS.values());
            Iterator<Slot> it = SYNC_LIST.iterator();
            while (it.hasNext()) {
                Slot next = it.next();
                View view = next.parent != null ? next.parent.get() : null;
                if (view != null && view.isAttachedToWindow()) {
                    next.glass.update(view);
                    if (next.missing) {
                        View view2 = next.target != null ? next.target.get() : null;
                        long uptimeMillis = SystemClock.uptimeMillis();
                        if (view2 != null && next.nudges < 3 && uptimeMillis - next.nudgedAt > 250 && view2.isShown() && view2.getAlpha() > 0.0f && !placeholder(view2) && glassNow(view, view2)) {
                            next.missing = TRACE;
                            next.nudges++;
                            next.nudgedAt = uptimeMillis;
                            view.invalidate();
                            XLog.i("folder glass: " + view.getClass().getSimpleName() + " drew without it, drawn again");
                        }
                    }
                    if (next.bakedAlpha >= 0.0f && changed(next)) {
                        next.bakedAlpha = -1.0f;
                        view.invalidate();
                    }
                }
            }
            SYNC_LIST.clear();
        }
    }

    private static void syncTray() {
        View view = trayParent != null ? trayParent.get() : null;
        if (view != null && view.isAttachedToWindow()) {
            try {
                DOCK_TRAY.update(view);
            } catch (Throwable th) {
            }
        }
    }

    static void invalidateAll() {
        Iterator it = new ArrayList(SLOTS.values()).iterator();
        while (it.hasNext()) {
            Slot slot = (Slot) it.next();
            View view = slot.parent != null ? slot.parent.get() : null;
            if (view != null) {
                view.invalidate();
            }
        }
        View view2 = trayParent != null ? trayParent.get() : null;
        if (view2 != null) {
            view2.invalidate();
        }
    }
}
