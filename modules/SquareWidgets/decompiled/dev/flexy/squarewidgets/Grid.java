package dev.flexy.squarewidgets;

import android.appwidget.AppWidgetHostView;
import android.content.Context;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.os.SystemClock;
import android.text.TextUtils;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.widget.TextView;
import de.robv.android.xposed.XC_MethodHook;
import de.robv.android.xposed.XposedBridge;
import java.io.File;
import java.io.FileInputStream;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Map;
import java.util.Set;
import java.util.WeakHashMap;

/* loaded from: classes.dex */
final class Grid {
    private static final int COL_PITCH = 0;
    private static final float DEFAULT_MARGIN = 0.04f;
    private static final int DOCK_PITCH_3 = 4;
    private static final int DOCK_PITCH_4 = 5;
    private static final int DOCK_Y = 6;
    private static final int FIRST_COL = 2;
    private static final int FIRST_ROW = 3;
    private static final float LABEL_BASELINE = 0.0374f;
    private static final float LABEL_CAP = 0.01912f;
    private static final String LABEL_KEY = "pref_icon_label_key";
    private static final int MAX_DEPTH = 3;
    private static final long RESET_MS = 2000;
    private static final int RESET_SAMPLES = 6;
    private static final int ROW_PITCH = 1;
    private static final String SETTINGS = "datastore/com.sec.android.app.launcher.common.prefs.preferences_pb";
    private static final long SIZE_CHECK_MS = 1000;
    private static final String SIZE_KEY = "pref_item_size_level_key";
    private static final Tally SMALLER;
    private static final Tally TALLY;
    private static final float WIDGET_LABEL_BASELINE = 0.0383f;
    private static final float WIDGET_WIDE = 1.0204f;
    private static float[] best;
    private static long bestSeenAt;
    private static boolean labelFailed;
    private static boolean labelLogged;
    private static final float[] LARGE = {0.2371f, 0.23519f, 0.1476f, 0.07906f, 0.2239f, 0.2208f, 0.922f};
    private static final float[] SMALL = {0.2285f, 0.2466f, 0.1575f, 0.0991f, 0.2218f, 0.2187f, 0.9209f};
    private static long sizeCheckedAt = -1000;
    private static long sizeFileTime = -1;
    private static long sizeFileLength = -1;
    private static int sizeLevel = -1;
    private static boolean labels = true;
    private static float[] grid = LARGE;
    private static final Map<ViewGroup, Boolean> PAGES = new WeakHashMap();
    private static final Map<TextView, State> STATE = new WeakHashMap();
    private static final Map<TextView, Float> TRANSLATED = new WeakHashMap();
    private static final Map<View, Boolean> PENDING = new WeakHashMap();
    private static final Map<Object, Float> CAPS = new HashMap();
    private static final Set<Class<?>> HOOKED_CLASSES = new HashSet();
    private static final Set<Method> HOOKED_METHODS = new HashSet();
    private static final Map<Class<?>, Method> SIZE_METHOD = new HashMap();
    private static final XC_MethodHook KEEP_SIZE = new XC_MethodHook() { // from class: dev.flexy.squarewidgets.Grid.1
        protected void beforeHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) {
            State state;
            Object obj = methodHookParam.thisObject;
            if (!(obj instanceof TextView) || (state = (State) Grid.STATE.get(obj)) == null || state.size <= 0.0f || !Grid.iosLabels()) {
                return;
            }
            methodHookParam.setResult((Object) null);
            TextView textView = (TextView) obj;
            if (Math.abs(textView.getTextSize() - state.size) >= 0.5f) {
                textView.setTextSize(Grid.COL_PITCH, state.size);
            }
        }
    };
    private static final XC_MethodHook RESTYLE = new XC_MethodHook() { // from class: dev.flexy.squarewidgets.Grid.2
        protected void afterHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) {
            State state;
            Object obj = methodHookParam.thisObject;
            if ((obj instanceof TextView) && (state = (State) Grid.STATE.get(obj)) != null && Grid.iosLabels()) {
                try {
                    Grid.keepOneUi((TextView) obj, state);
                    Grid.applyOurs((TextView) obj, state);
                } catch (Throwable th) {
                    if (!Grid.labelFailed) {
                        boolean unused = Grid.labelFailed = true;
                        Entry.log("1.33: app name style", th);
                    }
                }
            }
        }
    };

    static {
        TALLY = new Tally();
        SMALLER = new Tally();
    }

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
        return grid()[3];
    }

    static float dockPitch3() {
        return grid()[DOCK_PITCH_3];
    }

    static float dockPitch4() {
        return grid()[DOCK_PITCH_4];
    }

    static float dockY() {
        return grid()[6];
    }

    private static float[] grid() {
        String str;
        long uptimeMillis = SystemClock.uptimeMillis();
        if (uptimeMillis - sizeCheckedAt < SIZE_CHECK_MS) {
            return grid;
        }
        sizeCheckedAt = uptimeMillis;
        int i = sizeLevel;
        boolean z = labels;
        sizeLevel = readSize();
        float[] fArr = (sizeLevel == 0 || sizeLevel == ROW_PITCH) ? SMALL : LARGE;
        if (z != labels) {
            Entry.log("1.33: One UI's app names " + (labels ? "shown" : "hidden"), null);
            if (fArr == grid) {
                layOutAgain();
            }
        }
        if (i != sizeLevel || fArr != grid) {
            boolean z2 = fArr != grid ? ROW_PITCH : false;
            grid = fArr;
            StringBuilder append = new StringBuilder().append("1.32: One UI's icons ");
            if (sizeLevel == 0) {
                str = "small";
            } else if (sizeLevel == ROW_PITCH) {
                str = "medium";
            } else {
                str = sizeLevel == FIRST_COL ? "large" : "of unknown size";
            }
            Entry.log(append.append(str).append(" -> iOS ").append(fArr == SMALL ? "small" : "large").append("-icon grid").toString(), null);
            if (z2) {
                layOutAgain();
            }
        }
        return grid;
    }

    private static int readSize() {
        try {
            Context context = (Context) Class.forName("android.app.ActivityThread").getMethod("currentApplication", new Class[COL_PITCH]).invoke(null, new Object[COL_PITCH]);
            if (context == null) {
                return sizeLevel;
            }
            File file = new File(context.getFilesDir(), SETTINGS);
            if (!file.isFile()) {
                labels = true;
                return -1;
            }
            long lastModified = file.lastModified();
            long length = file.length();
            if (lastModified == sizeFileTime && length == sizeFileLength) {
                return sizeLevel;
            }
            int min = (int) Math.min(length, 1048576L);
            byte[] bArr = new byte[min];
            FileInputStream fileInputStream = new FileInputStream(file);
            int i = COL_PITCH;
            while (i < min) {
                try {
                    int read = fileInputStream.read(bArr, i, min - i);
                    if (read <= 0) {
                        break;
                    }
                    i += read;
                } finally {
                }
            }
            fileInputStream.close();
            sizeFileTime = lastModified;
            sizeFileLength = length;
            labels = valueIn(bArr, i, LABEL_KEY, ROW_PITCH) != 0 ? ROW_PITCH : false;
            long valueIn = valueIn(bArr, i, SIZE_KEY, 3);
            return valueIn < 0 ? ROW_PITCH : (int) Math.min(2L, valueIn);
        } catch (Throwable th) {
            return -1;
        }
    }

    private static long valueIn(byte[] bArr, int i, String str, int i2) {
        int[] iArr;
        boolean z;
        int i3 = ROW_PITCH;
        int[] iArr2 = {COL_PITCH};
        while (iArr2[COL_PITCH] < i) {
            long varint = varint(bArr, iArr2, i);
            long j = 0;
            if (varint < 0) {
                return -1L;
            }
            long j2 = varint & 7;
            if (j2 != 2) {
                if (!skip(bArr, iArr2, i, (int) j2)) {
                    return -1L;
                }
            } else {
                long varint2 = varint(bArr, iArr2, i);
                if (varint2 < 0 || iArr2[COL_PITCH] + varint2 > i) {
                    return -1L;
                }
                int i4 = (int) (iArr2[COL_PITCH] + varint2);
                if ((varint >>> 3) == 1) {
                    int[] iArr3 = new int[i3];
                    iArr3[COL_PITCH] = iArr2[COL_PITCH];
                    boolean z2 = COL_PITCH;
                    long j3 = -1;
                    while (true) {
                        if (iArr3[COL_PITCH] >= i4) {
                            iArr = iArr2;
                            break;
                        }
                        long varint3 = varint(bArr, iArr3, i4);
                        if (varint3 < j) {
                            iArr = iArr2;
                            break;
                        }
                        iArr = iArr2;
                        long j4 = varint3 & 7;
                        if (j4 != 2) {
                            if (!skip(bArr, iArr3, i4, (int) j4)) {
                                break;
                            }
                            iArr2 = iArr;
                            j = 0;
                        } else {
                            long varint4 = varint(bArr, iArr3, i4);
                            if (varint4 >= j && iArr3[COL_PITCH] + varint4 <= i4) {
                                int i5 = (int) (iArr3[COL_PITCH] + varint4);
                                long j5 = varint3 >>> 3;
                                if (j5 == 1) {
                                    if (varint4 == str.length() && str.equals(new String(bArr, iArr3[COL_PITCH], (int) varint4, StandardCharsets.UTF_8))) {
                                        z = true;
                                        z2 = z;
                                    }
                                    z = COL_PITCH;
                                    z2 = z;
                                } else if (j5 == 2) {
                                    int[] iArr4 = {iArr3[COL_PITCH]};
                                    while (true) {
                                        if (iArr4[COL_PITCH] >= i5) {
                                            break;
                                        }
                                        long varint5 = varint(bArr, iArr4, i5);
                                        if (varint5 < 0) {
                                            break;
                                        }
                                        if ((varint5 >>> 3) != i2 || (varint5 & 7) != 0) {
                                            if (!skip(bArr, iArr4, i5, (int) (varint5 & 7))) {
                                                break;
                                            }
                                        } else {
                                            j3 = varint(bArr, iArr4, i5);
                                            break;
                                        }
                                    }
                                }
                                iArr3[COL_PITCH] = i5;
                                iArr2 = iArr;
                                j = 0;
                            }
                        }
                    }
                    if (z2 && j3 >= 0) {
                        return j3;
                    }
                } else {
                    iArr = iArr2;
                }
                iArr[COL_PITCH] = i4;
                iArr2 = iArr;
                i3 = ROW_PITCH;
            }
        }
        return -1L;
    }

    private static boolean skip(byte[] bArr, int[] iArr, int i, int i2) {
        if (i2 == 0) {
            return varint(bArr, iArr, i) >= 0;
        }
        if (i2 == ROW_PITCH) {
            iArr[COL_PITCH] = iArr[COL_PITCH] + 8;
        } else if (i2 == DOCK_PITCH_4) {
            iArr[COL_PITCH] = iArr[COL_PITCH] + DOCK_PITCH_3;
        } else {
            if (i2 != FIRST_COL) {
                return false;
            }
            long varint = varint(bArr, iArr, i);
            if (varint < 0) {
                return false;
            }
            iArr[COL_PITCH] = iArr[COL_PITCH] + ((int) varint);
        }
        return iArr[COL_PITCH] <= i;
    }

    private static long varint(byte[] bArr, int[] iArr, int i) {
        long j = 0;
        for (int i2 = COL_PITCH; i2 < 64 && iArr[COL_PITCH] < i; i2 += 7) {
            int i3 = iArr[COL_PITCH];
            iArr[COL_PITCH] = i3 + ROW_PITCH;
            j |= (r4 & 127) << i2;
            if ((bArr[i3] & 255 & 128) == 0) {
                return j;
            }
        }
        return -1L;
    }

    static float[] metrics(ViewGroup viewGroup, View view) {
        float[] iconMetrics;
        float[] fArr = best;
        if (fArr != null) {
            return fArr;
        }
        iconMetrics = Entry.iconMetrics(viewGroup, view);
        return iconMetrics;
    }

    static float[] child(View view, float[] fArr) {
        float[] picture;
        ViewParent parent = view.getParent();
        if (parent instanceof ViewGroup) {
            PAGES.put((ViewGroup) parent, Boolean.TRUE);
        }
        if (fArr != null && fArr.length >= FIRST_COL && fArr[ROW_PITCH] > 0.0f && (picture = picture(view, 0.0f, COL_PITCH)) != null) {
            sample(Math.round(picture[COL_PITCH]), picture[ROW_PITCH], fArr[COL_PITCH]);
        }
        float[] fArr2 = best;
        if (fArr2 != null) {
            fArr = fArr2;
        }
        try {
            label(view, fArr);
        } catch (Throwable th) {
            if (!labelFailed) {
                labelFailed = true;
                Entry.log("1.33: app name", th);
            }
        }
        return fArr;
    }

    static int wide(int i, int[] iArr) {
        if (grid() != SMALL || iArr == null || iArr.length < ROW_PITCH || iArr[COL_PITCH] < FIRST_COL) {
            return i;
        }
        return Math.round(i * WIDGET_WIDE);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static boolean iosLabels() {
        return grid() == SMALL && labels;
    }

    private static void label(View view, float[] fArr) {
        Drawable drawable;
        View rootView = view.getRootView();
        if (rootView == null || rootView.getHeight() <= rootView.getWidth()) {
            return;
        }
        int width = rootView.getWidth();
        boolean iosLabels = iosLabels();
        if (widgetIn(view, COL_PITCH) != null) {
            TextView widgetName = widgetName(view);
            if (widgetName != null) {
                style(widgetName, iosLabels, width);
                if ((iosLabels || TRANSLATED.containsKey(widgetName)) && PENDING.put(view, Boolean.TRUE) == null) {
                    view.post(new WidgetName(view));
                    return;
                }
                return;
            }
            return;
        }
        TextView iconView = iconView(view, COL_PITCH);
        if (iconView == null || !style(iconView, iosLabels, width) || fArr == null || fArr.length < FIRST_COL || (drawable = iconView.getCompoundDrawables()[ROW_PITCH]) == null || drawable.getBounds().isEmpty()) {
            return;
        }
        float f = (fArr[COL_PITCH] + fArr[ROW_PITCH]) - topIn(iconView, view);
        Paint.FontMetricsInt fontMetricsInt = iconView.getPaint().getFontMetricsInt();
        int round = Math.round((((f + (width * LABEL_BASELINE)) - iconView.getPaddingTop()) - drawable.getBounds().height()) - (-(iconView.getIncludeFontPadding() ? fontMetricsInt.top : fontMetricsInt.ascent)));
        State state = STATE.get(iconView);
        if (state != null) {
            state.pad = round;
            if (iconView.getCompoundDrawablePadding() != round) {
                iconView.setCompoundDrawablePadding(round);
            }
        }
    }

    private static boolean style(TextView textView, boolean z, int i) {
        State state = STATE.get(textView);
        if (!z) {
            if (state != null) {
                STATE.remove(textView);
                Method method = SIZE_METHOD.get(textView.getClass());
                if (method != null) {
                    try {
                        method.invoke(textView, Integer.valueOf(textView.getHeight()));
                    } catch (Throwable th) {
                        textView.setTextSize(COL_PITCH, state.oneUiSize);
                    }
                } else if (Math.abs(textView.getTextSize() - state.size) < 0.5f) {
                    textView.setTextSize(COL_PITCH, state.oneUiSize);
                }
                if (state.pad != Integer.MIN_VALUE && textView.getCompoundDrawablePadding() == state.pad) {
                    textView.setCompoundDrawablePadding(state.oneUiPad);
                }
                if (textView.getShadowRadius() == 0.0f && state.shadowRadius != 0.0f) {
                    textView.setShadowLayer(state.shadowRadius, state.shadowDx, state.shadowDy, state.shadowColor);
                }
                if (textView.getMaxLines() == ROW_PITCH && state.maxLines != ROW_PITCH) {
                    textView.setMaxLines(state.maxLines);
                }
                if (textView.getEllipsize() == TextUtils.TruncateAt.END) {
                    textView.setEllipsize(state.ellipsize);
                }
            }
            return false;
        }
        float textSize = textView.getTextSize();
        if (textView.getVisibility() != 0 || textSize < 1.0f || textView.getText() == null || textView.getText().length() == 0) {
            return false;
        }
        if (state == null) {
            hookClass(textView.getClass());
            state = new State();
            state.size = -1.0f;
            state.oneUiSize = textSize;
            state.oneUiPad = textView.getCompoundDrawablePadding();
            state.shadowRadius = textView.getShadowRadius();
            state.shadowDx = textView.getShadowDx();
            state.shadowDy = textView.getShadowDy();
            state.shadowColor = textView.getShadowColor();
            state.maxLines = textView.getMaxLines();
            state.ellipsize = textView.getEllipsize();
            STATE.put(textView, state);
        } else {
            keepOneUi(textView, state);
        }
        state.size = (i * LABEL_CAP) / capRatio(textView.getPaint());
        if (textView.getCompoundDrawables()[ROW_PITCH] != null && state.pad == Integer.MIN_VALUE) {
            state.pad = textView.getCompoundDrawablePadding();
        }
        applyOurs(textView, state);
        if (!labelLogged) {
            labelLogged = true;
            Entry.log("1.33: app names as iOS's: " + Math.round(state.size) + " px (One UI " + Math.round(state.oneUiSize) + " px), " + textView.getClass().getName(), null);
        }
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void keepOneUi(TextView textView, State state) {
        if (state.size > 0.0f && Math.abs(textView.getTextSize() - state.size) >= 0.5f) {
            state.oneUiSize = textView.getTextSize();
        }
        if (state.pad != Integer.MIN_VALUE && textView.getCompoundDrawablePadding() != state.pad) {
            state.oneUiPad = textView.getCompoundDrawablePadding();
        }
        if (textView.getShadowRadius() != 0.0f) {
            state.shadowRadius = textView.getShadowRadius();
            state.shadowDx = textView.getShadowDx();
            state.shadowDy = textView.getShadowDy();
            state.shadowColor = textView.getShadowColor();
        }
        if (textView.getMaxLines() != ROW_PITCH) {
            state.maxLines = textView.getMaxLines();
        }
        if (textView.getEllipsize() != TextUtils.TruncateAt.END) {
            state.ellipsize = textView.getEllipsize();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void applyOurs(TextView textView, State state) {
        if (state.size > 0.0f && Math.abs(textView.getTextSize() - state.size) >= 0.5f) {
            textView.setTextSize(COL_PITCH, state.size);
        }
        if (textView.getShadowRadius() != 0.0f) {
            textView.setShadowLayer(0.0f, 0.0f, 0.0f, COL_PITCH);
        }
        if (textView.getMaxLines() != ROW_PITCH) {
            textView.setMaxLines(ROW_PITCH);
        }
        if (textView.getEllipsize() != TextUtils.TruncateAt.END) {
            textView.setEllipsize(TextUtils.TruncateAt.END);
        }
        if (state.pad != Integer.MIN_VALUE && textView.getCompoundDrawablePadding() != state.pad) {
            textView.setCompoundDrawablePadding(state.pad);
        }
    }

    private static void hookClass(Class<?> cls) {
        if (HOOKED_CLASSES.add(cls)) {
            Method find = find(cls, "setSizeWithHideOption", Integer.TYPE);
            if (find != null) {
                SIZE_METHOD.put(cls, find);
                hookOnce(find, KEEP_SIZE);
            }
            String[] strArr = {"setIconIntoPosition", "setItemStyle", "setStyleData"};
            for (int i = COL_PITCH; i < 3; i += ROW_PITCH) {
                String str = strArr[i];
                for (Class<?> cls2 = cls; cls2 != null && cls2 != TextView.class; cls2 = cls2.getSuperclass()) {
                    Method[] declaredMethods = cls2.getDeclaredMethods();
                    int length = declaredMethods.length;
                    for (int i2 = COL_PITCH; i2 < length; i2 += ROW_PITCH) {
                        Method method = declaredMethods[i2];
                        if (method.getName().equals(str) && !Modifier.isAbstract(method.getModifiers())) {
                            hookOnce(method, RESTYLE);
                        }
                    }
                }
            }
        }
    }

    private static Method find(Class<?> cls, String str, Class<?>... clsArr) {
        while (cls != null && cls != TextView.class) {
            try {
                Method declaredMethod = cls.getDeclaredMethod(str, clsArr);
                declaredMethod.setAccessible(true);
                return declaredMethod;
            } catch (NoSuchMethodException e) {
                cls = cls.getSuperclass();
            }
        }
        return null;
    }

    private static void hookOnce(Method method, XC_MethodHook xC_MethodHook) {
        if (HOOKED_METHODS.add(method)) {
            try {
                XposedBridge.hookMethod(method, xC_MethodHook);
                Entry.log("1.33: app names kept in iOS's type in " + method.getDeclaringClass().getName() + "#" + method.getName(), null);
            } catch (Throwable th) {
                Entry.log("1.33: hook " + method, th);
            }
        }
    }

    private static float capRatio(Paint paint) {
        Typeface typeface = paint.getTypeface();
        if (typeface == null) {
            typeface = Typeface.DEFAULT;
        }
        Float f = CAPS.get(typeface);
        if (f != null) {
            return f.floatValue();
        }
        Paint paint2 = new Paint(paint);
        paint2.setTextSize(200.0f);
        Rect rect = new Rect();
        paint2.getTextBounds("H", COL_PITCH, ROW_PITCH, rect);
        float f2 = 0.705f;
        float height = rect.height() > 0 ? rect.height() / 200.0f : 0.705f;
        if (height >= 0.4f && height <= 0.95f) {
            f2 = height;
        }
        CAPS.put(typeface, Float.valueOf(f2));
        return f2;
    }

    private static TextView iconView(View view, int i) {
        if (view.getVisibility() != 0) {
            return null;
        }
        if (view instanceof TextView) {
            TextView textView = (TextView) view;
            if (textView.getCompoundDrawables()[ROW_PITCH] != null) {
                return textView;
            }
            return null;
        }
        if (i >= 3 || !(view instanceof ViewGroup)) {
            return null;
        }
        ViewGroup viewGroup = (ViewGroup) view;
        for (int i2 = COL_PITCH; i2 < viewGroup.getChildCount(); i2 += ROW_PITCH) {
            TextView iconView = iconView(viewGroup.getChildAt(i2), i + ROW_PITCH);
            if (iconView != null) {
                return iconView;
            }
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static View widgetIn(View view, int i) {
        if (view instanceof AppWidgetHostView) {
            return view;
        }
        if (i >= 3 || !(view instanceof ViewGroup)) {
            return null;
        }
        ViewGroup viewGroup = (ViewGroup) view;
        for (int i2 = COL_PITCH; i2 < viewGroup.getChildCount(); i2 += ROW_PITCH) {
            View widgetIn = widgetIn(viewGroup.getChildAt(i2), i + ROW_PITCH);
            if (widgetIn != null) {
                return widgetIn;
            }
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static TextView widgetName(View view) {
        if (!(view instanceof ViewGroup)) {
            return null;
        }
        ViewGroup viewGroup = (ViewGroup) view;
        for (int i = COL_PITCH; i < viewGroup.getChildCount(); i += ROW_PITCH) {
            View childAt = viewGroup.getChildAt(i);
            if ((childAt instanceof TextView) && childAt.getClass().getName().endsWith("LabelView")) {
                return (TextView) childAt;
            }
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static float topIn(View view, View view2) {
        float f = 0.0f;
        while (view != null && view != view2) {
            f += view.getTop();
            Object parent = view.getParent();
            view = parent instanceof View ? (View) parent : null;
        }
        return f;
    }

    private static final class WidgetName implements Runnable {
        private final View cellChild;

        WidgetName(View view) {
            this.cellChild = view;
        }

        @Override // java.lang.Runnable
        public void run() {
            float f;
            Grid.PENDING.remove(this.cellChild);
            try {
                TextView widgetName = Grid.widgetName(this.cellChild);
                View widgetIn = Grid.widgetIn(this.cellChild, Grid.COL_PITCH);
                if (widgetName == null) {
                    return;
                }
                View rootView = this.cellChild.getRootView();
                if (widgetIn != null && Grid.iosLabels() && Grid.STATE.containsKey(widgetName) && rootView != null && rootView.getHeight() > rootView.getWidth() && widgetName.getBaseline() > 0) {
                    float pivotY = widgetIn.isPivotSet() ? widgetIn.getPivotY() : widgetIn.getHeight() / 2.0f;
                    f = Math.round(((((Grid.topIn(widgetIn, this.cellChild) + widgetIn.getTranslationY()) + pivotY) + ((widgetIn.getHeight() - pivotY) * widgetIn.getScaleY())) + (rootView.getWidth() * Grid.WIDGET_LABEL_BASELINE)) - (Grid.topIn(widgetName, this.cellChild) + widgetName.getBaseline()));
                } else {
                    f = Grid.COL_PITCH;
                }
                Float f2 = (Float) Grid.TRANSLATED.get(widgetName);
                if (f == 0.0f && f2 == null) {
                    return;
                }
                if (f2 != null && Math.abs(widgetName.getTranslationY() - f2.floatValue()) > 0.5f) {
                    Grid.TRANSLATED.remove(widgetName);
                    return;
                }
                if (widgetName.getTranslationY() != f) {
                    widgetName.setTranslationY(f);
                }
                if (f == 0.0f) {
                    Grid.TRANSLATED.remove(widgetName);
                } else {
                    Grid.TRANSLATED.put(widgetName, Float.valueOf(f));
                }
            } catch (Throwable th) {
                if (!Grid.labelFailed) {
                    boolean unused = Grid.labelFailed = true;
                    Entry.log("1.33: widget name", th);
                }
            }
        }
    }

    private static final class State {
        TextUtils.TruncateAt ellipsize;
        int maxLines;
        int oneUiPad;
        float oneUiSize;
        int pad;
        int shadowColor;
        float shadowDx;
        float shadowDy;
        float shadowRadius;
        float size;

        private State() {
            this.pad = Integer.MIN_VALUE;
        }
    }

    private static void sample(int i, float f, float f2) {
        if (i <= 0) {
            return;
        }
        long uptimeMillis = SystemClock.uptimeMillis();
        int max = Math.max(COL_PITCH, Math.round(f2 - f));
        if (i > TALLY.tile) {
            TALLY.restart(i);
            SMALLER.restart(-1);
        }
        if (i == TALLY.tile) {
            TALLY.add(max, f);
            bestSeenAt = uptimeMillis;
            SMALLER.restart(-1);
        } else {
            if (i > SMALLER.tile) {
                SMALLER.restart(i);
            }
            if (i == SMALLER.tile) {
                SMALLER.add(max, f);
            }
            if (SMALLER.count >= 6 && uptimeMillis - bestSeenAt > RESET_MS) {
                TALLY.copy(SMALLER);
                SMALLER.restart(-1);
                bestSeenAt = uptimeMillis;
            }
        }
        float[] fArr = best;
        float[] icon = TALLY.icon();
        if (icon == null) {
            return;
        }
        if (fArr == null || Math.abs(fArr[COL_PITCH] - icon[COL_PITCH]) > 0.5f || Math.abs(fArr[ROW_PITCH] - icon[ROW_PITCH]) > 0.5f) {
            best = icon;
            Entry.log("1.31: icon for every page: top " + Math.round(icon[COL_PITCH]) + ", size " + Math.round(icon[ROW_PITCH]) + " (picture " + TALLY.tile + " px, margin " + TALLY.margin() + (fArr == null ? "" : "; was top " + Math.round(fArr[COL_PITCH]) + ", size " + Math.round(fArr[ROW_PITCH])) + ")", null);
            layOutAgain();
        }
    }

    private static final class Tally {
        int count;
        final Map<Integer, int[]> margins;
        int tile;
        float top;

        private Tally() {
            this.tile = -1;
            this.margins = new HashMap();
        }

        void restart(int i) {
            this.tile = i;
            this.count = Grid.COL_PITCH;
            this.margins.clear();
        }

        void add(int i, float f) {
            this.count += Grid.ROW_PITCH;
            this.top = f;
            int[] iArr = this.margins.get(Integer.valueOf(i));
            if (iArr != null) {
                iArr[Grid.COL_PITCH] = iArr[Grid.COL_PITCH] + Grid.ROW_PITCH;
            } else {
                this.margins.put(Integer.valueOf(i), new int[]{Grid.ROW_PITCH});
            }
        }

        void copy(Tally tally) {
            this.tile = tally.tile;
            this.count = tally.count;
            this.top = tally.top;
            this.margins.clear();
            for (Map.Entry<Integer, int[]> entry : tally.margins.entrySet()) {
                this.margins.put(entry.getKey(), new int[]{entry.getValue()[Grid.COL_PITCH]});
            }
        }

        int margin() {
            int i = -1;
            int i2 = Grid.COL_PITCH;
            for (Map.Entry<Integer, int[]> entry : this.margins.entrySet()) {
                int intValue = entry.getKey().intValue();
                int i3 = entry.getValue()[Grid.COL_PITCH];
                if (intValue > Grid.ROW_PITCH && (i3 > i2 || (i3 == i2 && intValue < i))) {
                    i2 = i3;
                    i = intValue;
                }
            }
            return i >= 0 ? i : Math.round(this.tile * Grid.DEFAULT_MARGIN);
        }

        float[] icon() {
            if (this.tile <= 0 || this.count == 0) {
                return null;
            }
            float min = Math.min(margin(), this.tile / 3);
            return new float[]{this.top + min, this.tile - (min * 2.0f)};
        }
    }

    private static float[] picture(View view, float f, int i) {
        if (view.getVisibility() != 0) {
            return null;
        }
        boolean z = view instanceof TextView;
        if (z) {
            Drawable drawable = ((TextView) view).getCompoundDrawables()[ROW_PITCH];
            if (drawable == null || drawable.getBounds().isEmpty()) {
                return null;
            }
            return new float[]{drawable.getBounds().height(), view.getPaddingTop() + f};
        }
        if (i >= 3 || !(view instanceof ViewGroup)) {
            return null;
        }
        ViewGroup viewGroup = (ViewGroup) view;
        for (int i2 = COL_PITCH; i2 < viewGroup.getChildCount(); i2 += ROW_PITCH) {
            float[] picture = picture(viewGroup.getChildAt(i2), r0.getTop() + f, i + ROW_PITCH);
            if (picture != null) {
                return picture;
            }
        }
        return null;
    }

    private static void layOutAgain() {
        Iterator it = new ArrayList(Entry.FRAME.keySet()).iterator();
        while (it.hasNext()) {
            View view = (View) it.next();
            if (view != null) {
                view.post(new Relayout(view));
            }
        }
        Iterator it2 = new ArrayList(PAGES.keySet()).iterator();
        while (it2.hasNext()) {
            ViewGroup viewGroup = (ViewGroup) it2.next();
            if (viewGroup != null) {
                viewGroup.post(new Relayout(viewGroup));
                View rootView = viewGroup.getRootView();
                if (rootView != null) {
                    docks(rootView, COL_PITCH);
                }
            }
        }
    }

    private static void docks(View view, int i) {
        if (view.getClass().getName().endsWith("HotseatCellLayout")) {
            view.post(new Relayout(view));
            return;
        }
        if (i >= 14 || !(view instanceof ViewGroup)) {
            return;
        }
        ViewGroup viewGroup = (ViewGroup) view;
        for (int i2 = COL_PITCH; i2 < viewGroup.getChildCount(); i2 += ROW_PITCH) {
            docks(viewGroup.getChildAt(i2), i + ROW_PITCH);
        }
    }

    private static final class Relayout implements Runnable {
        private final View view;

        Relayout(View view) {
            this.view = view;
        }

        @Override // java.lang.Runnable
        public void run() {
            this.view.requestLayout();
        }
    }
}
