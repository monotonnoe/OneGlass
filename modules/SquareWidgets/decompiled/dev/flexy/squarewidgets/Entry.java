package dev.flexy.squarewidgets;

import android.appwidget.AppWidgetHostView;
import android.appwidget.AppWidgetManager;
import android.graphics.Bitmap;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.os.SystemClock;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.widget.FrameLayout;
import android.widget.TextView;
import de.robv.android.xposed.IXposedHookLoadPackage;
import de.robv.android.xposed.XC_MethodHook;
import de.robv.android.xposed.XposedBridge;
import de.robv.android.xposed.callbacks.XC_LoadPackage;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Locale;
import java.util.Map;
import java.util.Objects;
import java.util.Set;
import java.util.WeakHashMap;

/* loaded from: classes.dex */
public final class Entry implements IXposedHookLoadPackage {
    private static final float COL_PITCH_W = 0.2371f;
    private static final float DOCK_PITCH_3 = 0.2239f;
    private static final float DOCK_PITCH_4 = 0.2208f;
    private static final float DOCK_Y = 0.922f;
    private static final float FIRST_COL = 0.1476f;
    private static final float FIRST_ROW = 0.07906f;
    private static final String HOME_GRID_CLASS = "com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceCellLayout";
    private static final long ICON_CACHE_MS = 50;
    private static final String LAUNCHER = "com.sec.android.app.launcher";
    private static final int MAX_DESCRIBED = 12;
    private static final int MAX_UP = 6;
    static final String OPTION_HEIGHT = "dev.flexy.squarewidgets.height";
    static final String OPTION_WIDTH = "dev.flexy.squarewidgets.width";
    private static final float ROW_PITCH_W = 0.23519f;
    private static final String TAG = "SquareWidgets";
    private static boolean cleanupHooked;
    private static int described;
    private static boolean layoutHooked;
    private static ClassLoader loader;
    private static final Map<View, int[]> FRAME = new WeakHashMap();
    private static final Map<View, Integer> RETRIES = new WeakHashMap();
    private static final Map<Class<?>, Field[]> SPAN_FIELDS = new HashMap();
    private static final Map<Class<?>, Method[]> CELL_SIZE = new HashMap();
    private static final Map<View, Boolean> DESCRIBED = new WeakHashMap();
    private static final Map<View, int[]> REPORTED = new WeakHashMap();
    private static final Set<Object> HOOKED = new HashSet();
    private static final Map<Long, Float> UNITS = new HashMap();
    private static float lastIconTop = -1.0f;
    private static final Map<Class<?>, Boolean> HOME_GRID = new HashMap();
    private static final Map<String, Field> LP_FIELDS = new HashMap();
    private static final Map<ViewGroup, Object[]> ICON_CACHE = new WeakHashMap();
    private static final Map<Bitmap, float[]> OPAQUE = new WeakHashMap();
    private static final Map<Class<?>, Field> INNER = new HashMap();
    private static String spanSource = "";
    private static final Map<Class<?>, String> SOURCE_NAMES = new HashMap();
    private static final Map<View, Long> NOTES = new WeakHashMap();

    static /* synthetic */ int access$408() {
        int i = described;
        described = i + 1;
        return i;
    }

    public void handleLoadPackage(XC_LoadPackage.LoadPackageParam loadPackageParam) {
        if (LAUNCHER.equals(loadPackageParam.packageName)) {
            loader = loadPackageParam.classLoader;
            XposedBridge.hookAllConstructors(AppWidgetHostView.class, new XC_MethodHook() { // from class: dev.flexy.squarewidgets.Entry.1
                protected void afterHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) {
                    try {
                        Entry.hookHostClass(methodHookParam.thisObject.getClass());
                    } catch (Throwable th) {
                        Entry.log("host class", th);
                    }
                }
            });
            try {
                hookGridClass(Class.forName(HOME_GRID_CLASS, false, loader));
            } catch (Throwable th) {
                log("no com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceCellLayout yet, hooked with the first widget", null);
            }
            log("installed in " + loadPackageParam.processName, null);
        }
    }

    private static int[] squareDp(View view) {
        int[] iArr = FRAME.get(view);
        if (iArr == null || iArr[2] <= 0 || iArr[3] <= 0) {
            return null;
        }
        float f = view.getResources().getDisplayMetrics().density;
        return new int[]{Math.max(1, Math.round(iArr[2] / f)), Math.max(1, Math.round(iArr[3] / f))};
    }

    private static void report(final View view) {
        final int[] squareDp = squareDp(view);
        if (squareDp != null && (view instanceof AppWidgetHostView)) {
            int[] iArr = REPORTED.get(view);
            if (iArr == null || iArr[0] != squareDp[0] || iArr[1] != squareDp[1]) {
                REPORTED.put(view, squareDp);
                view.post(new Runnable() { // from class: dev.flexy.squarewidgets.Entry.2
                    @Override // java.lang.Runnable
                    public void run() {
                        try {
                            int appWidgetId = ((AppWidgetHostView) view).getAppWidgetId();
                            if (appWidgetId > 0) {
                                Bundle bundle = new Bundle();
                                bundle.putInt(Entry.OPTION_WIDTH, squareDp[0]);
                                bundle.putInt(Entry.OPTION_HEIGHT, squareDp[1]);
                                AppWidgetManager.getInstance(view.getContext()).updateAppWidgetOptions(appWidgetId, bundle);
                            }
                        } catch (Throwable th) {
                            Entry.log("report size", th);
                        }
                    }
                });
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static synchronized void hookHostClass(Class<?> cls) {
        synchronized (Entry.class) {
            if (HOOKED.add(cls)) {
                Class<?> cls2 = cls;
                while (cls2 != null && cls2 != FrameLayout.class) {
                    if (declares(cls2, "onMeasure")) {
                        break;
                    } else {
                        cls2 = cls2.getSuperclass();
                    }
                }
                cls2 = FrameLayout.class;
                if (cls2 == cls || HOOKED.add(cls2)) {
                    XposedBridge.hookAllMethods(cls2, "onMeasure", new XC_MethodHook() { // from class: dev.flexy.squarewidgets.Entry.3
                        protected void beforeHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) {
                            if ((methodHookParam.thisObject instanceof AppWidgetHostView) && methodHookParam.args.length >= 2) {
                                try {
                                    Entry.square(methodHookParam);
                                } catch (Throwable th) {
                                    Entry.log("square widget", th);
                                }
                            }
                        }

                        protected void afterHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) {
                            if (methodHookParam.thisObject instanceof AppWidgetHostView) {
                                View view = (View) methodHookParam.thisObject;
                                if (!Entry.DESCRIBED.containsKey(view) && Entry.described < Entry.MAX_DESCRIBED && Entry.cellLayout(view) != null) {
                                    Entry.DESCRIBED.put(view, Boolean.TRUE);
                                    Entry.access$408();
                                    try {
                                        Entry.log(Entry.describe(view), null);
                                    } catch (Throwable th) {
                                        Entry.log("describe widget", th);
                                    }
                                }
                            }
                        }
                    });
                    log("widgets measured in " + cls2.getName() + "#onMeasure", null);
                }
            }
        }
    }

    private static synchronized void hookGridClass(Class<?> cls) {
        synchronized (Entry.class) {
            if (!layoutHooked) {
                layoutHooked = true;
                XposedBridge.hookAllMethods(View.class, "layout", new XC_MethodHook() { // from class: dev.flexy.squarewidgets.Entry.4
                    protected void beforeHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) {
                        int i;
                        int i2;
                        if (methodHookParam.args.length == 4) {
                            View view = (View) methodHookParam.thisObject;
                            try {
                                if (view instanceof AppWidgetHostView) {
                                    int[] iArr = (int[]) Entry.FRAME.get(view);
                                    if (iArr != null && Entry.cellLayout(view) != null) {
                                        int intValue = ((Integer) methodHookParam.args[0]).intValue();
                                        int intValue2 = ((Integer) methodHookParam.args[1]).intValue();
                                        if (iArr[4] == 1 && iArr.length > Entry.MAX_UP) {
                                            float scaleX = view.getScaleX() > 0.0f ? view.getScaleX() : 1.0f;
                                            float scaleY = view.getScaleY() > 0.0f ? view.getScaleY() : 1.0f;
                                            float pivotX = view.isPivotSet() ? view.getPivotX() : iArr[2] / 2.0f;
                                            float pivotY = view.isPivotSet() ? view.getPivotY() : iArr[3] / 2.0f;
                                            i = Math.round(iArr[5] - (pivotX * (1.0f - scaleX)));
                                            i2 = Math.round(iArr[Entry.MAX_UP] - (pivotY * (1.0f - scaleY)));
                                        } else if (iArr[4] == 1) {
                                            i = iArr[0];
                                            i2 = iArr[1];
                                        } else {
                                            i = intValue + iArr[0];
                                            i2 = iArr[1] + intValue2;
                                        }
                                        methodHookParam.args[0] = Integer.valueOf(i);
                                        methodHookParam.args[1] = Integer.valueOf(i2);
                                        methodHookParam.args[2] = Integer.valueOf(i + iArr[2]);
                                        methodHookParam.args[3] = Integer.valueOf(i2 + iArr[3]);
                                        return;
                                    }
                                    return;
                                }
                                ViewParent parent = view.getParent();
                                if (parent != null && parent.getClass().getName().endsWith("HotseatCellLayout")) {
                                    int[] dockPlace = Entry.dockPlace(view, methodHookParam);
                                    if (dockPlace != null) {
                                        methodHookParam.args[0] = Integer.valueOf(((Integer) methodHookParam.args[0]).intValue() - dockPlace[0]);
                                        methodHookParam.args[2] = Integer.valueOf(((Integer) methodHookParam.args[2]).intValue() - dockPlace[0]);
                                        methodHookParam.args[1] = Integer.valueOf(((Integer) methodHookParam.args[1]).intValue() - dockPlace[1]);
                                        methodHookParam.args[3] = Integer.valueOf(((Integer) methodHookParam.args[3]).intValue() - dockPlace[1]);
                                        return;
                                    }
                                    return;
                                }
                                if (parent != null && Entry.isHomeGrid(parent.getClass())) {
                                    int evenRows = Entry.evenRows(view, ((Integer) methodHookParam.args[1]).intValue());
                                    int evenCols = Entry.evenCols(view, ((Integer) methodHookParam.args[0]).intValue(), ((Integer) methodHookParam.args[2]).intValue());
                                    if (evenRows != 0 || evenCols != 0) {
                                        methodHookParam.args[0] = Integer.valueOf(((Integer) methodHookParam.args[0]).intValue() - evenCols);
                                        methodHookParam.args[2] = Integer.valueOf(((Integer) methodHookParam.args[2]).intValue() - evenCols);
                                        methodHookParam.args[1] = Integer.valueOf(((Integer) methodHookParam.args[1]).intValue() - evenRows);
                                        methodHookParam.args[3] = Integer.valueOf(((Integer) methodHookParam.args[3]).intValue() - evenRows);
                                    }
                                }
                            } catch (Throwable th) {
                                Entry.log("place widget", th);
                            }
                        }
                    }
                });
                log("widget layouts rewritten in View#layout (grid " + cls.getName() + ")", null);
                hookAnimationCleanup();
            }
        }
    }

    private static synchronized void hookAnimationCleanup() {
        synchronized (Entry.class) {
            if (!cleanupHooked) {
                cleanupHooked = true;
                for (String str : new String[]{"removeView", "removeViewInLayout"}) {
                    XposedBridge.hookAllMethods(ViewGroup.class, str, new XC_MethodHook() { // from class: dev.flexy.squarewidgets.Entry.5
                        protected void afterHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) {
                            boolean z = true;
                            if (methodHookParam.args.length == 1 && (methodHookParam.args[0] instanceof View)) {
                                View view = (View) methodHookParam.args[0];
                                String simpleName = view.getClass().getSimpleName();
                                if (!simpleName.contains("ContainerWidgetView") && !simpleName.contains("GhostView") && !simpleName.contains("FloatingWidget")) {
                                    z = false;
                                }
                                if (!z && (view instanceof ViewGroup)) {
                                    ViewGroup viewGroup = (ViewGroup) view;
                                    for (int i = 0; i < viewGroup.getChildCount() && !z; i++) {
                                        z = viewGroup.getChildAt(i).getClass().getSimpleName().contains("GhostView");
                                    }
                                }
                                if (z) {
                                    ((ViewGroup) methodHookParam.thisObject).invalidate();
                                }
                            }
                        }
                    });
                }
                log("window redrawn after the launch animation's copies go", null);
            }
        }
    }

    private static float sharedUnit(int[] iArr, float f) {
        long j = iArr[1] | (iArr[0] << 32);
        Float f2 = UNITS.get(Long.valueOf(j));
        if (f2 == null || f < f2.floatValue() - 0.01f) {
            UNITS.put(Long.valueOf(j), Float.valueOf(f));
            if (f2 == null) {
                return f;
            }
            Iterator it = new ArrayList(FRAME.keySet()).iterator();
            while (it.hasNext()) {
                View view = (View) it.next();
                if (view != null) {
                    Objects.requireNonNull(view);
                    view.post(Entry$$Lambda$1.lambdaFactory$(view));
                }
            }
            return f;
        }
        return f2.floatValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void square(XC_MethodHook.MethodHookParam methodHookParam) {
        int[] iArr;
        float f;
        float f2;
        float f3;
        String str;
        int i;
        View view = (View) methodHookParam.thisObject;
        int intValue = ((Integer) methodHookParam.args[0]).intValue();
        int intValue2 = ((Integer) methodHookParam.args[1]).intValue();
        if (View.MeasureSpec.getMode(intValue) != 1073741824 || View.MeasureSpec.getMode(intValue2) != 1073741824) {
            FRAME.remove(view);
            return;
        }
        ViewGroup cellLayout = cellLayout(view);
        if (cellLayout == null) {
            FRAME.remove(view);
            return;
        }
        if (isHomeGrid(cellLayout.getClass())) {
            hookGridClass(cellLayout.getClass());
        }
        int size = View.MeasureSpec.getSize(intValue);
        int size2 = View.MeasureSpec.getSize(intValue2);
        if (size > 0 && size2 > 0) {
            int[] spans = spans(view, cellLayout, size, size2);
            View cellChild = cellChild(view, cellLayout);
            float[] metrics = cellChild != null ? Grid.metrics(cellLayout, cellChild) : null;
            if (metrics != null && cellChild.getHeight() > 0 && cellChild.getWidth() > 0) {
                float colPitch = colPitch(cellChild.getWidth() / spans[0], view);
                float min = Math.min(cellChild.getHeight() / spans[1], rowPitch(colPitch, view));
                float f4 = metrics[1];
                Math.max(0.0f, min - f4);
                int round = Math.round((min * (spans[1] - 1)) + f4);
                int wide = Grid.wide(Math.round((colPitch * (spans[0] - 1)) + f4), spans);
                if (spans[0] == spans[1]) {
                    wide = round;
                }
                int min2 = Math.min(wide, cellChild.getWidth());
                int min3 = Math.min(round, cellChild.getHeight());
                int min4 = spans[0] == spans[1] ? Math.min(min3, min2) : min3;
                int i2 = 0;
                int i3 = 0;
                ViewParent parent = view.getParent();
                while (true) {
                    i = i3;
                    if (!(parent instanceof View) || parent == cellChild) {
                        break;
                    }
                    i2 += ((View) parent).getLeft();
                    i3 = ((View) parent).getTop() + i;
                    parent = parent.getParent();
                }
                float round2 = Math.round((cellChild.getWidth() - min2) / 2.0f) - i2;
                float round3 = Math.round(metrics[0] + ((min4 - min4) / 2.0f)) - i;
                float scaleX = view.getScaleX() > 0.0f ? view.getScaleX() : 1.0f;
                float scaleY = view.getScaleY() > 0.0f ? view.getScaleY() : 1.0f;
                int round4 = Math.round(min2 / scaleX);
                int round5 = Math.round(min4 / scaleY);
                int[] iArr2 = {Math.round(round2 - ((view.isPivotSet() ? view.getPivotX() : round4 / 2.0f) * (1.0f - scaleX))), Math.round(round3 - ((1.0f - scaleY) * (view.isPivotSet() ? view.getPivotY() : round5 / 2.0f))), round4, round5, 1, Math.round(round2), Math.round(round3)};
                float f5 = metrics[0];
                RETRIES.remove(view);
                f = scaleX;
                f2 = f4;
                f3 = f5;
                iArr = iArr2;
            } else {
                float scaleX2 = view.getScaleX() > 0.0f ? view.getScaleX() : 1.0f;
                float sharedUnit = sharedUnit(spans, Math.min(size / spans[0], size2 / spans[1]) * scaleX2) / scaleX2;
                int min5 = Math.min(size, Math.round(spans[0] * sharedUnit));
                int min6 = Math.min(size2, Math.round(sharedUnit * spans[1]));
                iArr = new int[]{(size - min5) / 2, (size2 - min6) / 2, min5, min6, 0};
                Integer num = RETRIES.get(view);
                int intValue3 = num == null ? 0 : num.intValue();
                if (intValue3 < MAX_UP) {
                    RETRIES.put(view, Integer.valueOf(intValue3 + 1));
                    Objects.requireNonNull(view);
                    view.postDelayed(Entry$$Lambda$4.lambdaFactory$(view), intValue3 == 0 ? 0L : 80 * intValue3);
                }
                f = 1.0f;
                f2 = 0.0f;
                f3 = 0.0f;
            }
            FRAME.put(view, iArr);
            report(view);
            methodHookParam.args[0] = Integer.valueOf(View.MeasureSpec.makeMeasureSpec(iArr[2], 1073741824));
            methodHookParam.args[1] = Integer.valueOf(View.MeasureSpec.makeMeasureSpec(iArr[3], 1073741824));
            long j = (spans[0] << 56) | (spans[1] << 48) | ((65535 & size) << 32) | ((65535 & size2) << 16) | ((((((iArr[2] & 255) << 8) | (iArr[3] & 255)) ^ (iArr[2] << 40)) ^ (iArr[3] << 24)) ^ iArr[4]);
            Long l = NOTES.get(view);
            if (l == null || l.longValue() != j) {
                NOTES.put(view, Long.valueOf(j));
                if (iArr[4] == 1) {
                    str = "lined up with the icons (icon top " + Math.round(f3) + ", scale " + f + ", size " + Math.round(f2) + ")";
                } else {
                    str = "no icon on this page to line up with, centred";
                }
                log(view.getClass().getSimpleName() + "@" + Integer.toHexString(System.identityHashCode(view)) + ": " + spans[0] + "x" + spans[1] + " cells (" + spanSource + "), " + size + "x" + size2 + " px -> " + iArr[2] + "x" + iArr[3] + " px at " + iArr[0] + "," + iArr[1] + ", " + str, null);
            }
        }
    }

    private static float rowPitch(float f, View view) {
        return portrait(view) ? Grid.rowPitch() * view.getRootView().getWidth() : f;
    }

    private static float colPitch(float f, View view) {
        return portrait(view) ? Grid.colPitch() * view.getRootView().getWidth() : f;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static int evenCols(View view, int i, int i2) {
        ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
        View rootView = view.getRootView();
        Object parent = view.getParent();
        if (layoutParams == null || rootView == null || rootView.getHeight() <= rootView.getWidth() || !(parent instanceof View)) {
            return 0;
        }
        int lpInt = lpInt(layoutParams, "cellX");
        int[] layoutSpans = layoutSpans(layoutParams);
        if (lpInt < 0 || layoutSpans == null) {
            return 0;
        }
        return Math.round(((i + i2) / 2.0f) - ((((((layoutSpans[0] - 1) / 2.0f) + lpInt) * (Grid.colPitch() * rootView.getWidth())) + (Grid.firstCol() * rootView.getWidth())) - ((rootView.getWidth() - ((View) parent).getWidth()) / 2.0f)));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static int[] dockPlace(View view, XC_MethodHook.MethodHookParam methodHookParam) {
        float[] findIcon;
        View rootView = view.getRootView();
        ViewGroup viewGroup = (ViewGroup) view.getParent();
        if (rootView == null || rootView.getHeight() <= rootView.getWidth()) {
            return null;
        }
        int lpInt = lpInt(view.getLayoutParams(), "cellX");
        int i = 0;
        int i2 = 0;
        for (int i3 = 0; i3 < viewGroup.getChildCount(); i3++) {
            View childAt = viewGroup.getChildAt(i3);
            if (childAt.getVisibility() != 8) {
                i2++;
                int lpInt2 = lpInt(childAt.getLayoutParams(), "cellX");
                if (childAt != view && (lpInt2 < lpInt || (lpInt2 == lpInt && i3 < viewGroup.indexOfChild(view)))) {
                    i++;
                }
            }
        }
        if (i2 != 0 && (findIcon = findIcon(view, 0.0f, 0)) != null) {
            int width = rootView.getWidth();
            return new int[]{Math.round((((((Integer) methodHookParam.args[0]).intValue() + ((Integer) methodHookParam.args[2]).intValue()) / 2.0f) + leftInWindow(viewGroup)) - ((width / 2.0f) + (((i2 >= 4 ? Grid.dockPitch4() : Grid.dockPitch3()) * width) * (i - ((i2 - 1) / 2.0f))))), Math.round(((findIcon[1] / 2.0f) + ((topInWindow(viewGroup) + ((Integer) methodHookParam.args[1]).intValue()) + findIcon[0])) - (rootView.getHeight() * Grid.dockY()))};
        }
        return null;
    }

    private static int leftInWindow(View view) {
        int i = 0;
        while (view != null) {
            int left = i + view.getLeft();
            Object parent = view.getParent();
            if (!(parent instanceof View)) {
                return left;
            }
            i = left - ((View) parent).getScrollX();
            view = (View) parent;
        }
        return i;
    }

    private static boolean portrait(View view) {
        View rootView = view.getRootView();
        return rootView != null && rootView.getHeight() > rootView.getWidth();
    }

    private static int topInWindow(View view) {
        int i = 0;
        while (view != null) {
            int top = i + view.getTop();
            Object parent = view.getParent();
            if (!(parent instanceof View)) {
                return top;
            }
            i = top - ((View) parent).getScrollY();
            view = (View) parent;
        }
        return i;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static int evenRows(View view, int i) {
        float f;
        ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
        if (layoutParams == null) {
            return 0;
        }
        int lpInt = lpInt(layoutParams, "cellY");
        int[] layoutSpans = layoutSpans(layoutParams);
        if (lpInt < 0 || layoutSpans == null || layoutParams.width <= 0 || layoutParams.height <= 0) {
            return 0;
        }
        float f2 = layoutParams.width / layoutSpans[0];
        float f3 = layoutParams.height / layoutSpans[1];
        View rootView = view.getRootView();
        ViewParent parent = view.getParent();
        if (rootView != null && rootView.getHeight() > rootView.getWidth() && (parent instanceof ViewGroup)) {
            ViewGroup viewGroup = (ViewGroup) parent;
            float[] child = Grid.child(view, findIcon(view, 0.0f, 0));
            if (child != null) {
                f = child[0];
            } else {
                float[] iconMetrics = iconMetrics(viewGroup, view);
                f = iconMetrics != null ? iconMetrics[0] : lastIconTop;
            }
            if (f >= 0.0f) {
                if (child != null) {
                    lastIconTop = child[0];
                }
                return Math.round(i - ((((Grid.firstRow() * rootView.getHeight()) + ((lpInt * Grid.rowPitch()) * rootView.getWidth())) - topInWindow(viewGroup)) - f));
            }
        }
        if (lpInt <= 0 || f3 <= f2) {
            return 0;
        }
        return Math.round(lpInt * (f3 - f2));
    }

    private static boolean declares(Class<?> cls, String str) {
        for (Method method : cls.getDeclaredMethods()) {
            if (method.getName().equals(str)) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static boolean isHomeGrid(Class<?> cls) {
        Boolean bool = HOME_GRID.get(cls);
        if (bool == null) {
            bool = Boolean.valueOf(cls.getName().endsWith(".WorkspaceCellLayout"));
            HOME_GRID.put(cls, bool);
        }
        return bool.booleanValue();
    }

    private static int lpInt(Object obj, String str) {
        Field field;
        int i;
        String str2 = obj.getClass().getName() + "#" + str;
        if (LP_FIELDS.containsKey(str2)) {
            field = LP_FIELDS.get(str2);
        } else {
            field = null;
            for (Class<?> cls = obj.getClass(); cls != null && field == null; cls = cls.getSuperclass()) {
                try {
                    field = cls.getDeclaredField(str);
                    field.setAccessible(true);
                } catch (NoSuchFieldException e) {
                }
            }
            LP_FIELDS.put(str2, field);
        }
        if (field != null) {
            try {
                i = field.getInt(obj);
            } catch (Throwable th) {
                return -1;
            }
        } else {
            i = -1;
        }
        return i;
    }

    private static View cellChild(View view, ViewGroup viewGroup) {
        int i = 0;
        View view2 = view;
        while (i < MAX_UP && view2 != null) {
            Object parent = view2.getParent();
            if (parent == viewGroup) {
                return view2;
            }
            i++;
            view2 = parent instanceof View ? (View) parent : null;
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static float[] iconMetrics(ViewGroup viewGroup, View view) {
        float[] findIcon;
        long uptimeMillis = SystemClock.uptimeMillis();
        Object[] objArr = ICON_CACHE.get(viewGroup);
        if (objArr != null && uptimeMillis - ((Long) objArr[0]).longValue() < ICON_CACHE_MS) {
            return (float[]) objArr[1];
        }
        for (int i = 0; i < viewGroup.getChildCount(); i++) {
            View childAt = viewGroup.getChildAt(i);
            if (childAt != view && childAt.getVisibility() == 0 && childAt.getHeight() > 0 && (findIcon = findIcon(childAt, 0.0f, 0)) != null) {
                ICON_CACHE.put(viewGroup, new Object[]{Long.valueOf(uptimeMillis), findIcon});
                return findIcon;
            }
        }
        return null;
    }

    private static float[] findIcon(View view, float f, int i) {
        if (view.getVisibility() != 0) {
            return null;
        }
        if (view instanceof TextView) {
            Drawable drawable = ((TextView) view).getCompoundDrawables()[1];
            if (drawable == null || drawable.getBounds().isEmpty()) {
                return null;
            }
            int height = drawable.getBounds().height();
            float[] opaqueRows = opaqueRows(drawable);
            float f2 = opaqueRows != null ? opaqueRows[0] * height : 0.0f;
            return new float[]{view.getPaddingTop() + f + f2, (height - f2) - (opaqueRows != null ? opaqueRows[1] * height : 0.0f)};
        }
        if (i >= 3 || !(view instanceof ViewGroup)) {
            return null;
        }
        ViewGroup viewGroup = (ViewGroup) view;
        for (int i2 = 0; i2 < viewGroup.getChildCount(); i2++) {
            float[] findIcon = findIcon(viewGroup.getChildAt(i2), r1.getTop() + f, i + 1);
            if (findIcon != null) {
                return findIcon;
            }
        }
        return null;
    }

    private static float[] opaqueRows(Drawable drawable) {
        float[] fArr;
        Drawable drawable2 = drawable;
        for (int i = 0; i < 3 && drawable2 != null && !(drawable2 instanceof BitmapDrawable); i++) {
            drawable2 = innerOf(drawable2);
        }
        if (!(drawable2 instanceof BitmapDrawable)) {
            return null;
        }
        Bitmap bitmap = ((BitmapDrawable) drawable2).getBitmap();
        if (bitmap == null || bitmap.getHeight() < 8) {
            return null;
        }
        if (OPAQUE.containsKey(bitmap)) {
            return OPAQUE.get(bitmap);
        }
        try {
            Bitmap copy = bitmap.getConfig() == Bitmap.Config.HARDWARE ? bitmap.copy(Bitmap.Config.ARGB_8888, false) : bitmap;
            int width = copy.getWidth();
            int height = copy.getHeight();
            int[] iArr = new int[width];
            int i2 = -1;
            for (int i3 = 0; i3 < height && i2 < 0; i3++) {
                if (opaque(copy, iArr, i3)) {
                    i2 = i3;
                }
            }
            int i4 = -1;
            for (int i5 = height - 1; i5 >= 0 && i4 < 0; i5--) {
                if (opaque(copy, iArr, i5)) {
                    i4 = i5;
                }
            }
            fArr = (i2 < 0 || i4 <= i2) ? null : new float[]{i2 / height, ((height - 1) - i4) / height};
            if (copy != bitmap) {
                try {
                    copy.recycle();
                } catch (Throwable th) {
                    th = th;
                    log("icon picture", th);
                    OPAQUE.put(bitmap, fArr);
                    return fArr;
                }
            }
        } catch (Throwable th2) {
            th = th2;
            fArr = null;
        }
        OPAQUE.put(bitmap, fArr);
        return fArr;
    }

    private static Drawable innerOf(Drawable drawable) {
        Field field;
        Drawable drawable2;
        Class<?> cls = drawable.getClass();
        if (INNER.containsKey(cls)) {
            field = INNER.get(cls);
        } else {
            try {
                field = cls.getDeclaredField("inner");
                if (Drawable.class.isAssignableFrom(field.getType())) {
                    field.setAccessible(true);
                } else {
                    field = null;
                }
            } catch (Throwable th) {
                field = null;
            }
            INNER.put(cls, field);
        }
        if (field != null) {
            try {
                drawable2 = (Drawable) field.get(drawable);
            } catch (Throwable th2) {
                return null;
            }
        } else {
            drawable2 = null;
        }
        return drawable2;
    }

    private static boolean opaque(Bitmap bitmap, int[] iArr, int i) {
        bitmap.getPixels(iArr, 0, iArr.length, 0, i, iArr.length, 1);
        for (int i2 : iArr) {
            if ((i2 >>> 24) > 64) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static ViewGroup cellLayout(View view) {
        int i = 0;
        for (ViewParent parent = view.getParent(); i < MAX_UP && (parent instanceof ViewGroup); parent = parent.getParent()) {
            String name = parent.getClass().getName();
            if (name.endsWith("CellLayout") && !name.contains("Folder")) {
                return (ViewGroup) parent;
            }
            i++;
        }
        return null;
    }

    private static String sourceName(Class<?> cls) {
        String str = SOURCE_NAMES.get(cls);
        if (str == null) {
            String str2 = "layout params of " + cls.getSimpleName();
            SOURCE_NAMES.put(cls, str2);
            return str2;
        }
        return str;
    }

    private static int[] spans(View view, ViewGroup viewGroup, int i, int i2) {
        while (view != null && view != viewGroup) {
            int[] layoutSpans = layoutSpans(view.getLayoutParams());
            if (layoutSpans != null) {
                spanSource = sourceName(view.getClass());
                return layoutSpans;
            }
            Object parent = view.getParent();
            view = parent instanceof View ? (View) parent : null;
        }
        float[] cellSize = cellSize(viewGroup);
        if (cellSize != null) {
            spanSource = "cell size " + Math.round(cellSize[0]) + "x" + Math.round(cellSize[1]);
            return new int[]{Math.max(1, Math.round(i / cellSize[0])), Math.max(1, Math.round(i2 / cellSize[1]))};
        }
        float f = i / i2;
        spanSource = "guessed from the shape";
        return f >= 1.0f ? new int[]{Math.max(1, Math.round(f)), 1} : new int[]{1, Math.max(1, Math.round(1.0f / f))};
    }

    private static int[] layoutSpans(Object obj) {
        char c;
        if (obj == null) {
            return null;
        }
        Class<?> cls = obj.getClass();
        Field[] fieldArr = SPAN_FIELDS.get(cls);
        if (fieldArr == null) {
            fieldArr = new Field[2];
            for (Class<?> cls2 = cls; cls2 != null && cls2 != Object.class; cls2 = cls2.getSuperclass()) {
                for (Field field : cls2.getDeclaredFields()) {
                    if (field.getType() == Integer.TYPE && !Modifier.isStatic(field.getModifiers())) {
                        String lowerCase = field.getName().toLowerCase(Locale.ROOT);
                        if (lowerCase.contains("hspan") || lowerCase.contains("spanx")) {
                            c = 0;
                        } else {
                            c = (lowerCase.contains("vspan") || lowerCase.contains("spany")) ? (char) 1 : (char) 65535;
                        }
                        if (c >= 0 && fieldArr[c] == null) {
                            field.setAccessible(true);
                            fieldArr[c] = field;
                        }
                    }
                }
            }
            SPAN_FIELDS.put(cls, fieldArr);
        }
        if (fieldArr[0] == null || fieldArr[1] == null) {
            return null;
        }
        try {
            int i = fieldArr[0].getInt(obj);
            int i2 = fieldArr[1].getInt(obj);
            return (i < 1 || i2 < 1) ? null : new int[]{i, i2};
        } catch (Throwable th) {
            return null;
        }
    }

    private static float[] cellSize(ViewGroup viewGroup) {
        Class<?> cls = viewGroup.getClass();
        Method[] methodArr = CELL_SIZE.get(cls);
        if (methodArr == null) {
            methodArr = new Method[2];
            try {
                methodArr[0] = cls.getMethod("getCellWidth", new Class[0]);
                methodArr[1] = cls.getMethod("getCellHeight", new Class[0]);
            } catch (Throwable th) {
                methodArr[0] = null;
            }
            CELL_SIZE.put(cls, methodArr);
        }
        Method[] methodArr2 = methodArr;
        if (methodArr2[0] == null || methodArr2[1] == null) {
            return null;
        }
        try {
            float floatValue = ((Number) methodArr2[0].invoke(viewGroup, new Object[0])).floatValue();
            float floatValue2 = ((Number) methodArr2[1].invoke(viewGroup, new Object[0])).floatValue();
            return (floatValue <= 0.0f || floatValue2 <= 0.0f) ? null : new float[]{floatValue, floatValue2};
        } catch (Throwable th2) {
            return null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String describe(View view) {
        int i = 0;
        StringBuilder append = new StringBuilder("widget ").append(view.getClass().getName());
        for (Class<? super Object> superclass = view.getClass().getSuperclass(); superclass != null && superclass != View.class; superclass = superclass.getSuperclass()) {
            append.append(" < ").append(superclass.getSimpleName());
        }
        append.append("\n  measured ").append(view.getMeasuredWidth()).append('x').append(view.getMeasuredHeight()).append(", padding ").append(view.getPaddingLeft()).append(',').append(view.getPaddingTop()).append(',').append(view.getPaddingRight()).append(',').append(view.getPaddingBottom());
        if ((view instanceof ViewGroup) && ((ViewGroup) view).getChildCount() > 0) {
            View childAt = ((ViewGroup) view).getChildAt(0);
            append.append(", child ").append(childAt.getClass().getSimpleName()).append(' ').append(childAt.getMeasuredWidth()).append('x').append(childAt.getMeasuredHeight());
        }
        while (i <= MAX_UP && view != null) {
            ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
            append.append("\n  ").append(i == 0 ? "self" : "parent " + i).append(": ").append(view.getClass().getName()).append(' ').append(view.getWidth()).append('x').append(view.getHeight());
            if (layoutParams != null) {
                append.append(", lp ").append(layoutParams.getClass().getName()).append(" {").append(intFields(layoutParams)).append('}');
            }
            Object parent = view.getParent();
            i++;
            view = parent instanceof View ? (View) parent : null;
        }
        return append.toString();
    }

    private static String intFields(Object obj) {
        StringBuilder sb = new StringBuilder();
        for (Class<?> cls = obj.getClass(); cls != null && cls != Object.class; cls = cls.getSuperclass()) {
            for (Field field : cls.getDeclaredFields()) {
                if ((field.getType() == Integer.TYPE || field.getType() == Boolean.TYPE) && !Modifier.isStatic(field.getModifiers())) {
                    try {
                        field.setAccessible(true);
                        sb.append(field.getName()).append('=').append(field.get(obj)).append(' ');
                    } catch (Throwable th) {
                    }
                }
            }
        }
        return sb.toString().trim();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void log(String str, Throwable th) {
        if (th != null) {
            str = str + ": " + Log.getStackTraceString(th);
        }
        Log.i(TAG, str);
        try {
            XposedBridge.log("SquareWidgets: " + str);
        } catch (Throwable th2) {
        }
    }
}
