package com.monotonnoe.oneglass.engine;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;
import android.content.ComponentName;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.ComposeShader;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.RadialGradient;
import android.graphics.RecordingCanvas;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.SweepGradient;
import android.graphics.Typeface;
import android.graphics.drawable.AdaptiveIconDrawable;
import android.graphics.drawable.Drawable;
import android.hardware.camera2.CameraCharacteristics;
import android.hardware.camera2.CameraManager;
import android.os.Handler;
import android.os.Looper;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.animation.Interpolator;
import android.view.animation.PathInterpolator;
import android.widget.ImageView;
import de.robv.android.xposed.XC_MethodHook;
import de.robv.android.xposed.XposedBridge;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.Locale;
import java.util.Map;
import java.util.WeakHashMap;

/**
 * The lock screen's shortcuts as iOS's: glass circles where iOS has them, with its symbols.
 *
 * <p>9.14: copied again from scratch on an iPhone's lock screen (iOS 26) at full width, its
 * screenshot laid over the very wallpaper it showed: the buttons' place and size (0.1322 of the
 * screen's width across, centres at 0.188 / 0.811 of it, 0.909 of the height down); a veil of
 * grey 170 at 9.6 %; a light just inside the edge (peak 1.4 px in at the 71.5 px radius, about
 * 1.6 px wide) with a soft glow under it, both strongest at the top and the bottom and nearly
 * none at the sides; a dark hairline just outside the edge and a wide soft shadow round the
 * button (12 % at the edge, gone by 2.6 radii); the symbols white, the flashlight 0.553 of the
 * button high, the camera 0.49 of it wide. A simulation of this drawing on the same wallpaper
 * leaves 4-6 levels of 255 inside the buttons (8.89's left 13-14) and 1-2 outside.
 *
 * <p>8.89: the glass copied from an iPhone's lock screen (iOS 26), its screenshot laid over the
 * very wallpaper it showed (matched to 0.998) and each pixel of the buttons fitted: the
 * wallpaper blurred (sigma 0.625 % of the screen's width), bent at the edge
 * ({@link LockCard}'s liquid lens, 15 % of the width deep, up to 43 % of it in), a grey veil
 * (179 at 10 %) and a 1 pt light just inside the edge whose strength goes round the button as
 * iOS's does: brightest at the lower right and the upper left, nearly none at the upper right.
 * No glow, no shadow (the fit left none). The symbols at iOS's size.
 */
final class LockButtons {
    private static final float CENTER_Y = 0.9089f;
    private static final float DIAMETER = 0.1322f;
    private static final Path FLASHLIGHT;
    private static final Path FLASHLIGHT_ON;
    private static final float GLYPH_SIZE = 0.46f;
    private static final float ICON = 0.5f;
    private static final float LEFT_X = 0.1881f;
    static final String NO_SYMBOLS = "the font has no SF Symbols";
    private static final float RIGHT_X = 0.8108f;
    /** The blur under the glass: iOS's sigma as a share of the screen's width. */
    private static final float BLUR_SIGMA = 0.00625f;
    /** 9.14: the light just inside the edge, white's alpha at the top, radius in radii. */
    private static final float[] CORE_R = {0.9545f, 0.9615f, 0.9685f, 0.9755f, 0.9825f,
            0.9895f, 0.9965f, 1.0f};
    private static final float[] CORE_A = {0f, 0.047f, 0.130f, 0.212f, 0.272f, 0.170f,
            0.060f, 0.030f};
    /** The soft glow under it. */
    private static final float[] GLOW_R = {0.6993f, 0.7692f, 0.8112f, 0.8392f, 0.8671f,
            0.8951f, 0.9231f, 0.9441f, 0.9510f, 0.9580f, 1.0f};
    private static final float[] GLOW_A = {0f, 0.006f, 0.015f, 0.020f, 0.028f, 0.040f,
            0.056f, 0.071f, 0.080f, 0.085f, 0.088f};
    /** How strong each is every 10 degrees up from the side (0) to the top (90). */
    private static final float[] CORE_ANGLE = {0f, 0f, 0.095f, 0.24f, 0.365f, 0.485f, 0.56f,
            0.705f, 0.915f, 1f};
    private static final float[] GLOW_ANGLE = {0f, 0f, 0f, 0f, 0.06f, 0.22f, 0.42f, 0.68f,
            0.88f, 1f};
    /** The shadow round the button: black's alpha, radius in radii. */
    private static final float[] SHADOW_R = {1.0f, 1.0105f, 1.024f, 1.038f, 1.06f, 1.1f, 1.2f,
            1.35f, 1.5f, 1.7f, 1.9f, 2.2f, 2.6f};
    private static final float[] SHADOW_A = {0.551f, 0.437f, 0.170f, 0.124f, 0.122f, 0.118f,
            0.107f, 0.091f, 0.077f, 0.059f, 0.044f, 0.026f, 0f};
    private static final int SET_LEFT_SYMBOL = 32;
    private static final int TORCH_GLYPH = -14935010;
    private static final long TORCH_MS = 220;
    private static final int TORCH_WHITE = -218103809;
    /** iOS's veil over the glass: grey 170 at 9.6 %. */
    private static final int VEIL = 0x18AAAAAA;
    private static final String VIEW = "com.android.systemui.statusbar.KeyguardSecAffordanceView";
    private static Method camera;
    private static Method component;
    private static float flashlightFor;
    private static boolean glassDrawn;
    private static Field manager;
    private static Method monotone;
    private static Field nowBarField;
    private static String reported;
    private static Field right;
    private static boolean skipped;
    private static Typeface stateFont;
    private static boolean stateFontHasSymbols;
    private static ValueAnimator torchAnim;
    private static String torchId;
    private static boolean torchOn;
    private static float torchT;
    private static boolean torchWatched;
    private static final Map<View, LockCard> GLASS = new WeakHashMap();
    private static final Map<View, int[]> REST = new WeakHashMap();
    private static final Paint TONE = new Paint(1);
    private static final Paint RIM = new Paint(1);
    private static final Paint GLOW = new Paint(1);
    private static final Paint SHADOW = new Paint(1);
    private static final Paint WHITE = new Paint(1);
    private static final Path CAMERA = new Path();
    private static final PorterDuffColorFilter TO_WHITE = new PorterDuffColorFilter(-1, PorterDuff.Mode.SRC_IN);
    private static final int BUTTON_BLUR = 2;
    private static final String[] GLYPH_FOR = new String[BUTTON_BLUR];
    private static final Drawable[] GLYPH = new Drawable[BUTTON_BLUR];
    private static int saved = -1;
    private static float rimFor = -1.0f;
    private static float shadowFor = -1.0f;
    private static float cameraFor = -1.0f;
    private static final Map<View, Place> PLACES = new WeakHashMap();
    private static final Interpolator EASE = new PathInterpolator(0.2f, 0.0f, 0.0f, 1.0f);
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final Paint TORCH_FILL = new Paint(1);
    private static String noGlass = "";
    private static final String[] SIDES = {"left not drawn", "right not drawn"};
    private static volatile int leftSymbol = -1;
    private static volatile int rightSymbol = -1;
    private static final Paint WHITE_LAYER = new Paint();
    private static final RectF LAYER = new RectF();

    static {
        WHITE_LAYER.setColorFilter(TO_WHITE);
        FLASHLIGHT = new Path();
        FLASHLIGHT_ON = new Path();
        flashlightFor = -1.0f;
    }

    private LockButtons() {
    }

    static void install(ClassLoader classLoader) throws Exception {
        Class<?> cls = Class.forName(VIEW, false, classLoader);
        right = field(cls, "mRight");
        manager = field(cls, "mShortcutManager");
        if (manager != null) {
            Class<?> type = manager.getType();
            component = method(type, "getComponentNameForSALogging");
            monotone = method(type, "isMonotoneIcon");
            camera = method(type, "isShortcutForCamera");
        }
        int size = XposedBridge.hookAllMethods(cls, "onDraw", new SafeHook("lock button") { // from class: com.monotonnoe.oneglass.engine.LockButtons.1
            @Override // com.monotonnoe.oneglass.engine.SafeHook
            protected void before(XC_MethodHook.MethodHookParam methodHookParam) {
                if (methodHookParam.args.length == 1 && (methodHookParam.args[0] instanceof Canvas)) {
                    LockButtons.draw((View) methodHookParam.thisObject, (Canvas) methodHookParam.args[0]);
                }
            }

            @Override // com.monotonnoe.oneglass.engine.SafeHook
            protected void after(XC_MethodHook.MethodHookParam methodHookParam) {
                if (LockButtons.saved >= 0 && methodHookParam.args.length == 1 && (methodHookParam.args[0] instanceof Canvas)) {
                    ((Canvas) methodHookParam.args[0]).restoreToCount(LockButtons.saved);
                }
                int unused = LockButtons.saved = -1;
            }
        }).size() + XposedBridge.hookAllMethods(cls, "onLayout", new SafeHook("lock button place") { // from class: com.monotonnoe.oneglass.engine.LockButtons.2
            @Override // com.monotonnoe.oneglass.engine.SafeHook
            protected void after(XC_MethodHook.MethodHookParam methodHookParam) {
                LockButtons.place((View) methodHookParam.thisObject);
            }
        }).size() + XposedBridge.hookAllMethods(cls, "updateBgBlur", new SafeHook("lock button blur") { // from class: com.monotonnoe.oneglass.engine.LockButtons.3
            @Override // com.monotonnoe.oneglass.engine.SafeHook
            protected void before(XC_MethodHook.MethodHookParam methodHookParam) {
                if (methodHookParam.args.length != 1 || !(methodHookParam.args[0] instanceof Boolean)) {
                    return;
                }
                methodHookParam.args[0] = false;
            }
        }).size();
        nowBarField = field(cls, "mIsNowBarVisible");
        for (String str : new String[]{"setNowBarVisibility", "setNowBarExpandMode"}) {
            size += XposedBridge.hookAllMethods(cls, str, new SafeHook("lock button now bar") { // from class: com.monotonnoe.oneglass.engine.LockButtons.4
                @Override // com.monotonnoe.oneglass.engine.SafeHook
                protected void after(XC_MethodHook.MethodHookParam methodHookParam) {
                    LockButtons.retarget((View) methodHookParam.thisObject);
                }
            }).size();
        }
        XLog.i("lock buttons hooks: " + size + (component != null ? "" : ", no shortcut info"));
    }

    private static Field field(Class<?> c, String name) {
        try {
            Field f = c.getDeclaredField(name);
            f.setAccessible(true);
            return f;
        } catch (Throwable t) {
            XLog.i("lock buttons: no " + c.getSimpleName() + "." + name);
            return null;
        }
    }

    private static Method method(Class<?> c, String name) {
        try {
            Method m = c.getMethod(name, int.class);
            m.setAccessible(true);
            return m;
        } catch (Throwable t) {
            XLog.i("lock buttons: no " + c.getSimpleName() + "#" + name);
            return null;
        }
    }

    private static int side(View v) {
        try {
            return right != null && right.getBoolean(v) ? 1 : 0;
        } catch (Throwable t) {
            return 0;
        }
    }

    static final class Place {
        ValueAnimator anim;
        int appliedX;
        int appliedY;
        float curX;
        float curY;
        boolean known;
        float targetX;
        float targetY;

        private Place() {
        }
    }

    private static void place(View v) {
        Place pl = PLACES.get(v);
        if (pl == null) {
            pl = new Place();
            PLACES.put(v, pl);
        }
        pl.appliedX = 0;
        pl.appliedY = 0;
        float[] t = target(v, v.getLeft(), v.getTop());
        if (t == null) return;
        if (!pl.known) {
            pl.known = true;
            pl.curX = t[0];
            pl.curY = t[1];
        }
        apply(v, pl);
        head(v, pl, t);
    }

    private static void retarget(View v) {
        Place pl = PLACES.get(v);
        if (pl == null || !pl.known) return;
        float[] t = target(v, v.getLeft() - pl.appliedX, v.getTop() - pl.appliedY);
        if (t != null) head(v, pl, t);
    }

    private static float[] target(View view, int i, int i2) {
        float f;
        float f2;
        View rootView = view.getRootView();
        int width = rootView.getWidth();
        int height = rootView.getHeight();
        Object parent = view.getParent();
        int width2 = view.getWidth();
        int height2 = view.getHeight();
        if (width <= 0 || height <= width || width2 <= 0 || height2 <= 0 || !(parent instanceof View)) {
            return null;
        }
        if (nowBar(view)) {
            return new float[]{0.0f, 0.0f};
        }
        View view2 = (View) parent;
        float f3 = 0.0f;
        float f4 = 0.0f;
        while (true) {
            if (view2 == null) {
                f = f3;
                f2 = f4;
                break;
            }
            float left = f4 + view2.getLeft();
            float top = f3 + view2.getTop();
            Object parent2 = view2.getParent();
            if (!(parent2 instanceof View)) {
                f = top;
                f2 = left;
                break;
            }
            f4 = left - ((View) parent2).getScrollX();
            f3 = top - ((View) parent2).getScrollY();
            view2 = (View) parent2;
        }
        boolean z = right != null ? side(view) == 1 : (((float) i) + f2) + (((float) width2) / 2.0f) > ((float) width) / 2.0f;
        float[] fArr = new float[BUTTON_BLUR];
        fArr[0] = ((((z ? RIGHT_X : LEFT_X) * width) - f2) - (width2 / 2.0f)) - i;
        fArr[1] = (((CENTER_Y * height) - f) - (height2 / 2.0f)) - i2;
        return fArr;
    }

    private static boolean nowBar(View v) {
        if (nowBarField == null) return false;
        try {
            return nowBarField.getBoolean(v);
        } catch (Throwable t) {
            return false;
        }
    }

    private static void apply(View v, Place pl) {
        int x = Math.round(pl.curX);
        int y = Math.round(pl.curY);
        if (x != pl.appliedX) v.offsetLeftAndRight(x - pl.appliedX);
        if (y != pl.appliedY) v.offsetTopAndBottom(y - pl.appliedY);
        pl.appliedX = x;
        pl.appliedY = y;
    }

    private static void head(View v, Place pl, float[] t) {
        if (Math.abs(t[0] - pl.targetX) < 0.5f && Math.abs(t[1] - pl.targetY) < 0.5f
                && (pl.anim != null && pl.anim.isRunning()
                || (Math.abs(pl.curX - t[0]) < 0.5f && Math.abs(pl.curY - t[1]) < 0.5f))) {
            return;
        }
        pl.targetX = t[0];
        pl.targetY = t[1];
        if (pl.anim != null) pl.anim.cancel();
        if (Math.abs(pl.curX - t[0]) < 0.5f && Math.abs(pl.curY - t[1]) < 0.5f) {
            pl.curX = t[0];
            pl.curY = t[1];
            apply(v, pl);
            return;
        }
        final float fromX = pl.curX;
        final float fromY = pl.curY;
        final float toX = t[0];
        final float toY = t[1];
        android.animation.ValueAnimator a = android.animation.ValueAnimator.ofFloat(0f, 1f);
        a.setDuration(350);
        a.setInterpolator(EASE);
        a.addUpdateListener(an -> {
            float f = (Float) an.getAnimatedValue();
            pl.curX = fromX + (toX - fromX) * f;
            pl.curY = fromY + (toY - fromY) * f;
            apply(v, pl);
        });
        pl.anim = a;
        a.start();
    }

    private static void watchTorch(Context context) {
        if (!torchWatched) {
            torchWatched = true;
            try {
                final CameraManager cameraManager = (CameraManager) context.getSystemService(CameraManager.class);
                if (cameraManager != null) {
                    torchId = flashCamera(cameraManager);
                    cameraManager.registerTorchCallback(new CameraManager.TorchCallback() { // from class: com.monotonnoe.oneglass.engine.LockButtons.5
                        @Override // android.hardware.camera2.CameraManager.TorchCallback
                        public void onTorchModeChanged(String str, boolean z) {
                            if (LockButtons.torchId == null) {
                                String unused = LockButtons.torchId = LockButtons.flashCamera(cameraManager);
                            }
                            if (LockButtons.torchId == null || LockButtons.torchId.equals(str)) {
                                LockButtons.setTorch(z);
                            }
                        }

                        @Override // android.hardware.camera2.CameraManager.TorchCallback
                        public void onTorchModeUnavailable(String str) {
                            if (LockButtons.torchId != null && LockButtons.torchId.equals(str)) {
                                LockButtons.setTorch(false);
                            }
                        }
                    }, MAIN);
                    XLog.i("lock buttons: the torch followed (camera " + torchId + ")");
                }
            } catch (Throwable th) {
                XLog.e("lock buttons: torch", th);
            }
        }
    }

    static String flashCamera(CameraManager cm) {
        try {
            String fallback = null;
            for (String id : cm.getCameraIdList()) {
                CameraCharacteristics c = cm.getCameraCharacteristics(id);
                Boolean flash = c.get(CameraCharacteristics.FLASH_INFO_AVAILABLE);
                if (flash == null || !flash) continue;
                Integer facing = c.get(CameraCharacteristics.LENS_FACING);
                if (facing != null && facing == CameraCharacteristics.LENS_FACING_BACK) return id;
                if (fallback == null) fallback = id;
            }
            return fallback;
        } catch (Throwable t) {
            return null;
        }
    }

    public static void setTorch(boolean z) {
        ValueAnimator.AnimatorUpdateListener animatorUpdateListener;
        if (z != torchOn || torchAnim != null) {
            torchOn = z;
            if (torchAnim != null) {
                torchAnim.cancel();
            }
            float[] fArr = new float[BUTTON_BLUR];
            fArr[0] = torchT;
            fArr[1] = z ? 1.0f : 0.0f;
            ValueAnimator ofFloat = ValueAnimator.ofFloat(fArr);
            ofFloat.setDuration(TORCH_MS);
            ofFloat.setInterpolator(EASE);
            animatorUpdateListener = LockButtons$$Lambda$2.instance;
            ofFloat.addUpdateListener(animatorUpdateListener);
            ofFloat.addListener(new AnimatorListenerAdapter() { // from class: com.monotonnoe.oneglass.engine.LockButtons.6
                @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                public void onAnimationEnd(Animator animator) {
                    if (LockButtons.torchAnim == animator) {
                        ValueAnimator unused = LockButtons.torchAnim = null;
                    }
                }
            });
            torchAnim = ofFloat;
            ofFloat.start();
        }
    }

    static /* synthetic */ void lam$setTorch$1(ValueAnimator valueAnimator) {
        torchT = ((Float) valueAnimator.getAnimatedValue()).floatValue();
        for (View view : GLASS.keySet()) {
            if (view != null) {
                view.invalidate();
            }
        }
    }

    public static void draw(View view, Canvas canvas) {
        String str;
        saved = -1;
        skipped = false;
        watchTorch(view.getContext());
        LockFonts.start(view.getContext());
        int width = view.getWidth();
        int height = view.getHeight();
        if (width > 0 && height > 0 && view.getVisibility() == 0) {
            unclip(view);
            float f = width / 2.0f;
            float f2 = height / 2.0f;
            int[] iArr = REST.get(view);
            if (iArr == null) {
                iArr = new int[]{width};
                REST.put(view, iArr);
            } else if (width > iArr[0]) {
                iArr[0] = width;
            }
            float width2 = (width * (DIAMETER * view.getRootView().getWidth())) / iArr[0];
            float f3 = width2 / 2.0f;
            LockCard lockCard = GLASS.get(view);
            if (lockCard == null) {
                lockCard = new LockCard();
                lockCard.round = true;
                GLASS.put(view, lockCard);
            }
            shadow(canvas, f, f2, f3);
            int blurRadius = blurRadius(view.getRootView().getWidth());
            try {
                int round = Math.round(width2);
                glassDrawn = lockCard.draw(canvas, view, Math.round(f - f3), Math.round(f2 - f3), round, round, f3, blurRadius, 100);
                if (!glassDrawn) {
                    if (!(canvas instanceof RecordingCanvas)) {
                        str = "software drawing (no glass there)";
                    } else {
                        str = "no picture from the Home screen yet";
                    }
                    noGlass = str;
                    if (LockGlass.picture() == null) {
                        LockGlass.requestPicture();
                    }
                }
            } catch (Throwable th) {
                glassDrawn = false;
                XLog.e("lock button glass", th);
            }
            material(canvas, f, f2, f3);
            glyph(view, canvas, f, f2, width2);
            reportIfChanged();
            if (skipped) {
                saved = canvas.save();
                canvas.clipRect(0, 0, 0, 0);
            }
        }
    }

    /** iOS's blur under the glass, as a RenderEffect radius (sigma = 0.57735 r + 0.5). */
    private static int blurRadius(int screenWidth) {
        float sigma = BLUR_SIGMA * screenWidth;
        return sigma <= 0.5f ? 0 : Math.round((sigma - 0.5f) / 0.57735f);
    }

    /** Under the glass: iOS's shadow round the button, a dark hairline at the edge first. */
    private static void shadow(Canvas canvas, float cx, float cy, float r) {
        if (shadowFor != r) {
            shadowFor = r;
            float out = r * SHADOW_R[SHADOW_R.length - 1];
            int n = SHADOW_R.length;
            int[] colors = new int[n + 1];
            float[] stops = new float[n + 1];
            // Nothing inside, so a button without its glass is not darkened in the middle.
            colors[0] = 0;
            stops[0] = Math.max(0f, (r - 1.5f) / out);
            for (int i = 0; i < n; i++) {
                colors[i + 1] = Math.round(255f * SHADOW_A[i]) << 24;
                stops[i + 1] = i == 0 ? Math.max(stops[0], (r - 1.0f) / out) : SHADOW_R[i] / SHADOW_R[n - 1];
            }
            SHADOW.setShader(new RadialGradient(0f, 0f, out, colors, stops, Shader.TileMode.CLAMP));
        }
        canvas.save();
        canvas.translate(cx, cy);
        canvas.drawCircle(0f, 0f, r * SHADOW_R[SHADOW_R.length - 1], SHADOW);
        canvas.restore();
    }

    /** White whose alpha goes round the button: the table's angle up from the side, 10 degrees a step. */
    private static Shader round(float[] angle) {
        int n = 72;
        int[] colors = new int[n + 1];
        float[] stops = new float[n + 1];
        for (int i = 0; i <= n; i++) {
            double t = 2.0 * Math.PI * i / n;
            double up = Math.toDegrees(Math.asin(Math.min(1.0, Math.abs(Math.sin(t))))) / 10.0;
            int k = Math.min(angle.length - 2, (int) Math.floor(up));
            float f = (float) (up - k);
            float a = angle[k] + (angle[k + 1] - angle[k]) * f;
            colors[i] = (Math.round(255f * Math.max(0f, Math.min(1f, a))) << 24) | 0xFFFFFF;
            stops[i] = i / (float) n;
        }
        return new SweepGradient(0f, 0f, colors, stops);
    }

    /** White whose alpha goes out from the centre as the table, radius in radii. */
    private static Shader out(float r, float[] at, float[] alpha) {
        int n = at.length;
        int[] colors = new int[n + 2];
        float[] stops = new float[n + 2];
        colors[0] = 0x00FFFFFF;
        stops[0] = 0f;
        for (int i = 0; i < n; i++) {
            colors[i + 1] = (Math.round(255f * alpha[i]) << 24) | 0xFFFFFF;
            stops[i + 1] = Math.max(at[i], stops[i]);
        }
        colors[n + 1] = colors[n];
        stops[n + 1] = 1f;
        stops[n] = Math.min(stops[n], 1f);
        return new RadialGradient(0f, 0f, r, colors, stops, Shader.TileMode.CLAMP);
    }

    /** Over the glass: iOS's veil, then its glow and its light just inside the edge. */
    private static void material(Canvas canvas, float cx, float cy, float r) {
        if (rimFor != r) {
            rimFor = r;
            TONE.setColor(VEIL);
            RIM.setShader(new ComposeShader(round(CORE_ANGLE), out(r, CORE_R, CORE_A),
                    PorterDuff.Mode.DST_IN));
            GLOW.setShader(new ComposeShader(round(GLOW_ANGLE), out(r, GLOW_R, GLOW_A),
                    PorterDuff.Mode.DST_IN));
        }
        canvas.save();
        canvas.translate(cx, cy);
        canvas.drawCircle(0.0f, 0.0f, r, TONE);
        canvas.drawCircle(0.0f, 0.0f, r, GLOW);
        canvas.drawCircle(0.0f, 0.0f, r, RIM);
        canvas.restore();
    }

    static synchronized String state() {
        String str;
        String str2;
        String str3;
        synchronized (LockButtons.class) {
            if (GLASS.isEmpty()) {
                str = "not drawn yet";
            } else {
                str = glassDrawn ? "liquid glass" : noGlass;
            }
            Typeface symbols = LockFonts.symbols();
            if (symbols != null && symbols != stateFont) {
                stateFont = symbols;
                stateFontHasSymbols = LockFonts.hasSymbols(symbols);
            }
            if (symbols == null) {
                str2 = "no SF Pro";
            } else {
                str2 = stateFontHasSymbols ? "SF Symbols" : NO_SYMBOLS;
            }
            str3 = "buttons: " + str + ", " + str2 + "; " + SIDES[0] + "; " + SIDES[1];
        }
        return str3;
    }

    private static void reportIfChanged() {
        Runnable runnable;
        String state = state();
        if (!state.equals(reported)) {
            reported = state;
            XLog.i("lock " + state);
            Handler handler = MAIN;
            runnable = LockButtons$$Lambda$3.instance;
            handler.post(runnable);
        }
    }

    static void refresh() {
        for (View view : GLASS.keySet()) {
            if (view != null) {
                view.invalidate();
            }
        }
    }

    static void setSymbols(int i, int i2) {
        Runnable runnable;
        if (i != leftSymbol || i2 != rightSymbol) {
            leftSymbol = i;
            rightSymbol = i2;
            XLog.i("lock buttons: symbols left " + i + ", right " + i2);
            Handler handler = MAIN;
            runnable = LockButtons$$Lambda$4.instance;
            handler.post(runnable);
        }
    }

    private static int symbolSetting(int i) {
        int i2 = i == 1 ? rightSymbol : leftSymbol;
        if (i2 >= 0) {
            return i2;
        }
        int[] iArr = LockGlass.settings;
        int i3 = (i != 1 ? 0 : 1) + SET_LEFT_SYMBOL;
        if (i3 < iArr.length) {
            return iArr[i3];
        }
        return 0;
    }

    private static void glyph(View view, Canvas canvas, float f, float f2, float f3) {
        Object obj;
        Drawable drawable;
        Drawable drawable2;
        int side = side(view);
        try {
            obj = manager != null ? manager.get(view) : null;
        } catch (Throwable th) {
            obj = null;
        }
        float f4 = f3 * GLYPH_SIZE;
        String name = name(obj, side);
        Typeface symbols = LockFonts.symbols();
        int symbolSetting = symbolSetting(side);
        String str = (side == 1 ? "right " : "left ") + (name != null ? name : "?") + ", setting " + symbolSetting + ": ";
        if (symbols == null) {
            SIDES[side == 1 ? (char) 1 : (char) 0] = str + "no font";
        }
        if (symbols != null) {
            String symbolFor = LockSymbols.symbolFor(symbolSetting, name, call(camera, obj, side), torchOn);
            SIDES[side == 1 ? (char) 1 : (char) 0] = str + (symbolFor == null ? "no symbol for it" : symbolFor + " not in the font");
            if (symbolFor != null) {
                float f5 = symbolFor.startsWith("flashlight.") ? torchT : 0.0f;
                if (f5 > 0.002f) {
                    TORCH_FILL.setColor(TORCH_WHITE);
                    TORCH_FILL.setAlpha(Math.round(242.0f * f5));
                    canvas.drawCircle(f, f2, f3 / 2.0f, TORCH_FILL);
                }
                if (LockSymbols.draw(canvas, symbols, symbolFor, f, f2, f3, blend(-1, TORCH_GLYPH, f5))) {
                    SIDES[side == 1 ? (char) 1 : (char) 0] = str + symbolFor;
                    skipped = true;
                    return;
                }
            }
        }
        if ("Flashlight".equalsIgnoreCase(name)) {
            float f6 = torchT;
            if (f6 > 0.002f) {
                TORCH_FILL.setColor(TORCH_WHITE);
                TORCH_FILL.setAlpha(Math.round(242.0f * f6));
                canvas.drawCircle(f, f2, f3 / 2.0f, TORCH_FILL);
            }
            drawFlashlight(canvas, f, f2, f3, torchOn, blend(-1, TORCH_GLYPH, f6));
            skipped = true;
            return;
        }
        if (call(camera, obj, side) || (name != null && name.toLowerCase(Locale.ROOT).contains("camera"))) {
            drawCamera(canvas, f, f2, f3);
            skipped = true;
            return;
        }
        if (call(monotone, obj, side) && (view instanceof ImageView) && (drawable2 = ((ImageView) view).getDrawable()) != null && drawWhite(canvas, drawable2, f, f2, f4)) {
            skipped = true;
            return;
        }
        Drawable appGlyph = appGlyph(view, obj, side);
        if (appGlyph != null && drawWhite(canvas, appGlyph, f, f2, (108.0f * f4) / 66.0f)) {
            skipped = true;
        } else {
            if (!(view instanceof ImageView) || (drawable = ((ImageView) view).getDrawable()) == null || !fit(canvas, drawable, f, f2, f3 * ICON, null)) {
                return;
            }
            skipped = true;
        }
    }

    private static boolean call(Method method, Object target, int side) {
        if (method == null || target == null) return false;
        try {
            Object r = method.invoke(target, side);
            return r instanceof Boolean && (Boolean) r;
        } catch (Throwable t) {
            return false;
        }
    }

    private static boolean drawWhite(Canvas canvas, Drawable dr, float cx, float cy,
                                     float box) {
        return fit(canvas, dr, cx, cy, box, WHITE_LAYER);
    }

    private static boolean fit(Canvas canvas, Drawable dr, float cx, float cy, float box,
                               Paint layer) {
        android.graphics.Rect b = dr.getBounds();
        if (b.isEmpty()) {
            int iw = dr.getIntrinsicWidth();
            int ih = dr.getIntrinsicHeight();
            if (iw <= 0 || ih <= 0 || dr.getCallback() != null) return false;
            // A drawable of the module's own (a themed glyph): its bounds are free to set.
            dr.setBounds(0, 0, iw, ih);
            b = dr.getBounds();
        }
        float s = box / Math.max(b.width(), b.height());
        int save;
        if (layer != null) {
            LAYER.set(cx - box / 2f - 1f, cy - box / 2f - 1f, cx + box / 2f + 1f,
                    cy + box / 2f + 1f);
            save = canvas.saveLayer(LAYER, layer);
        } else {
            save = canvas.save();
        }
        canvas.translate(cx, cy);
        canvas.scale(s, s);
        canvas.translate(-b.exactCenterX(), -b.exactCenterY());
        dr.draw(canvas);
        canvas.restoreToCount(save);
        return true;
    }

    private static String name(Object m, int side) {
        if (component == null || m == null) return null;
        try {
            Object c = component.invoke(m, side);
            return c != null ? c.toString() : null;
        } catch (Throwable t) {
            return null;
        }
    }

    private static Drawable appGlyph(View v, Object m, int side) {
        if (component == null || m == null) return null;
        String name;
        try {
            Object c = component.invoke(m, side);
            name = c != null ? c.toString() : null;
        } catch (Throwable t) {
            return null;
        }
        // One UI's own actions are named without a package ("Flashlight", "Empty").
        if (name == null || name.indexOf('/') < 0) return null;
        if (name.equals(GLYPH_FOR[side])) return GLYPH[side];
        GLYPH_FOR[side] = name;
        GLYPH[side] = null;
        try {
            android.content.ComponentName cn =
                    android.content.ComponentName.unflattenFromString(name);
            if (cn == null) return null;
            Drawable icon = v.getContext().getPackageManager().getActivityIcon(cn);
            if (icon instanceof AdaptiveIconDrawable) {
                Drawable mono = ((AdaptiveIconDrawable) icon).getMonochrome();
                if (mono != null) {
                    mono = mono.mutate();
                    mono.setCallback(null);
                    mono.setBounds(0, 0, Math.max(1, mono.getIntrinsicWidth()),
                            Math.max(1, mono.getIntrinsicHeight()));
                    GLYPH[side] = mono;
                }
            }
            XLog.i("lock button " + side + ": " + name + (GLYPH[side] != null
                    ? ", its themed glyph" : ", no themed glyph"));
        } catch (Throwable t) {
            XLog.i("lock button glyph for " + name + ": " + t);
        }
        return GLYPH[side];
    }

    private static int blend(int a, int b, float t) {
        t = Math.max(0f, Math.min(1f, t));
        int out = 0;
        for (int s = 0; s <= 24; s += 8) {
            int x = (a >>> s) & 255;
            int y = (b >>> s) & 255;
            out |= Math.round(x + (y - x) * t) << s;
        }
        return out;
    }

    private static void drawFlashlight(Canvas canvas, float f, float f2, float f3, boolean z, int i) {
        float f4 = f3 * LockSymbols.GLYPH_HIGH;
        if (flashlightFor != f4) {
            flashlightFor = f4;
            float f5 = f4 / 88.0f;
            flashlight(FLASHLIGHT, f5, 8.0f);
            flashlight(FLASHLIGHT_ON, f5, -4.0f);
            WHITE.setStyle(Paint.Style.FILL);
        }
        WHITE.setColor(i);
        canvas.save();
        canvas.translate(f, f2);
        canvas.drawPath(z ? FLASHLIGHT_ON : FLASHLIGHT, WHITE);
        canvas.restore();
    }

    private static void flashlight(Path path, float f, float f2) {
        path.reset();
        path.addRoundRect((-18.0f) * f, (-44.0f) * f, 18.0f * f, (-34.5f) * f, new float[]{4.0f * f, 4.0f * f, 4.0f * f, 4.0f * f, 0.0f, 0.0f, 0.0f, 0.0f}, Path.Direction.CW);
        Path path2 = new Path();
        path2.moveTo((-18.0f) * f, (-31.5f) * f);
        path2.lineTo(18.0f * f, (-31.5f) * f);
        path2.lineTo(18.0f * f, (-21.0f) * f);
        path2.lineTo(11.0f * f, (-10.0f) * f);
        path2.lineTo((-11.0f) * f, (-10.0f) * f);
        path2.lineTo((-18.0f) * f, (-21.0f) * f);
        path2.close();
        path.op(path2, Path.Op.UNION);
        Path path3 = new Path();
        path3.addRoundRect((-11.0f) * f, (-11.0f) * f, 11.0f * f, 44.0f * f, 4.0f * f, 4.0f * f, Path.Direction.CW);
        path.op(path3, Path.Op.UNION);
        Path path4 = new Path();
        path4.addRoundRect((-6.0f) * f, (-10.0f) * f, 6.0f * f, 14.0f * f, 6.0f * f, 6.0f * f, Path.Direction.CW);
        path.op(path4, Path.Op.DIFFERENCE);
        Path path5 = new Path();
        path5.addCircle(0.0f, f2 * f, 4.5f * f, Path.Direction.CW);
        path.op(path5, Path.Op.UNION);
    }

    private static void drawCamera(Canvas canvas, float f, float f2, float f3) {
        float f4 = f3 * LockSymbols.GLYPH_WIDE;
        if (cameraFor != f4) {
            cameraFor = f4;
            float f5 = f4 / 80.0f;
            Path path = CAMERA;
            path.reset();
            float f6 = (-30.5f) * f5;
            path.addRoundRect((-40.0f) * f5, (7.0f * f5) + f6, 40.0f * f5, (61.0f * f5) + f6, 11.0f * f5, 11.0f * f5, Path.Direction.CW);
            Path path2 = new Path();
            path2.moveTo((-12.5f) * f5, f6);
            path2.lineTo(12.5f * f5, f6);
            path2.lineTo(16.5f * f5, (9.0f * f5) + f6);
            path2.lineTo((-16.5f) * f5, (9.0f * f5) + f6);
            path2.close();
            path.op(path2, Path.Op.UNION);
            float f7 = (34.0f * f5) + f6;
            Path path3 = new Path();
            path3.addCircle(0.0f, f7, 16.5f * f5, Path.Direction.CW);
            Path path4 = new Path();
            path4.addCircle(0.0f, f7, 11.0f * f5, Path.Direction.CW);
            path3.op(path4, Path.Op.DIFFERENCE);
            path.op(path3, Path.Op.DIFFERENCE);
            Path path5 = new Path();
            path5.addCircle(26.0f * f5, (20.5f * f5) + f6, 4.0f * f5, Path.Direction.CW);
            path.op(path5, Path.Op.DIFFERENCE);
        }
        WHITE.setColor(-1);
        WHITE.setStyle(Paint.Style.FILL);
        canvas.save();
        canvas.translate(f, f2);
        canvas.drawPath(CAMERA, WHITE);
        canvas.restore();
    }

    private static void unclip(View v) {
        ViewParent p = v.getParent();
        for (int i = 0; i < 4 && p instanceof ViewGroup; i++, p = p.getParent()) {
            ViewGroup g = (ViewGroup) p;
            if (g.getClipChildren()) g.setClipChildren(false);
        }
    }
}
