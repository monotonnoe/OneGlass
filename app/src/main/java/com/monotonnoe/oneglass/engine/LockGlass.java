package com.monotonnoe.oneglass.engine;

import android.app.Application;
import android.app.Instrumentation;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.BitmapShader;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorMatrix;
import android.graphics.ColorMatrixColorFilter;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Point;
import android.graphics.RecordingCanvas;
import android.graphics.RenderEffect;
import android.graphics.RenderNode;
import android.graphics.RuntimeShader;
import android.graphics.Shader;
import android.hardware.display.DisplayManager;
import android.os.Handler;
import android.os.Looper;
import android.view.Display;
import android.view.View;
import android.view.ViewTreeObserver;
import android.widget.TextView;

import java.util.Map;
import java.util.WeakHashMap;

import de.robv.android.xposed.XC_MethodHook.MethodHookParam;
import de.robv.android.xposed.XposedBridge;
import de.robv.android.xposed.callbacks.XC_LoadPackage;

/**
 * Liquid glass lock screen clock, in System UI. One UI's clock draws each digit as its own
 * TextView ({@link #DIGIT}); each is drawn as glass in the digit's shape instead: the wallpaper
 * under it, blurred and saturated like the icons' glass, refracted inwards along the glyph's
 * edges, with a light rim and a hint of the clock's own colour.
 *
 * <p>System UI cannot read a live lock wallpaper nor see the module, so One UI Home, which has
 * the picture the icons refract, sends it here with the settings ({@link LockLink}).
 */
final class LockGlass {
    static final String DIGIT = "com.samsung.android.uniform.widget.ClockNonePaddingTextView";
    static final String ACTION_PICTURE = "com.monotonnoe.oneglass.engine.LOCK_PICTURE";
    static final String ACTION_REQUEST = "com.monotonnoe.oneglass.engine.LOCK_REQUEST";
    static final String EXTRA_JPEG = "jpeg";
    static final String EXTRA_SETTINGS = "settings";
    /** The Home screen's glass values, and its opacity, style and tint (8.98). */
    static final String EXTRA_HOME_GLASS = "home_glass";
    static final String EXTRA_HOME_LOOK = "home_look";
    /** Settings sent by the launcher: on, refraction %, blur %, saturation %, tint %. */
    static final int ON = 0;
    static final int REFRACTION = 1;
    static final int BLUR = 2;
    static final int SATURATION = 3;
    static final int TINT = 4;
    /** White frost, bevel width (percent of the stroke) and highlight, percent. */
    static final int FROST = 5;
    static final int BEVEL = 6;
    static final int HIGHLIGHT = 7;
    /** iOS 27 over iOS 26: on, the frosted layer's opacity, rim light, dark hairline, %. */
    static final int IOS27 = 8;
    static final int IOS27_LAYER = 9;
    static final int RIM = 10;
    static final int HAIRLINE = 11;
    /**
     * iOS 26's lock screen clock (LockLink's [30]), measured on an iPhone screenshot. [31] was
     * the clock in a font of the module's: gone, the digits keep the font set in One UI.
     */
    static final int IOS26 = 30;
    static final int CLOCK_FONT = 31;
    /**
     * The candy clock glass's settings (9.05 to 9.08): [34] the brightness (%), [35] the lens's
     * bend (%), [36] how much the clock's colour lightened the glass (%), [37] the frost (dp),
     * [38] the saturation (%), [39] the edge's shadow (%), [40] the lens's width (% of the
     * stroke), [41] the rim's light (%). Launchers still send them; 9.09's glass reads its own
     * ({@link #G_BRIGHTNESS} to {@link #G_RIM}).
     */
    static final int BRIGHT = 34;
    static final int C_REFRACTION = 35;
    static final int C_LIFT = 36;
    static final int C_BLUR = 37;
    static final int C_SATURATION = 38;
    static final int C_DEPTH = 39;
    static final int C_LENS = 40;
    static final int C_RIM = 41;
    /**
     * The clock glass fitted on iOS 26 (9.09), on indices of their own: old launchers send the
     * candy values above, which meant other things. [42] brightness (%), [43] refraction (% of
     * the fit), [44] light (% of white, added), [45] frost (% of the stroke, sigma), [46]
     * saturation (%), [47] the dark edge (%), [48] the lens's width (% of the stroke), [49] the
     * rim's light and glow (%). The app sends them here itself ({@link #EXTRA_CLOCK_GLASS}), and
     * System UI reads them from the app's settings when it starts: the launcher need not run
     * the new module to bring them.
     */
    static final int G_BRIGHTNESS = 42;
    static final int G_REFRACTION = 43;
    static final int G_LIGHT = 44;
    static final int G_FROST = 45;
    static final int G_SATURATION = 46;
    static final int G_RING = 47;
    static final int G_LENS = 48;
    static final int G_RIM = 49;
    /** [50] a stencil font's cuts filled (1, 9.10; 0: the pieces kept, as the font cuts them). */
    static final int G_BRIDGE = 50;
    /** [51] the glass's colour (RGB, 0: none), [52] how far it goes (%). 9.18. */
    static final int G_TINT = 51;
    static final int G_TINT_AMOUNT = 52;
    /** The app's own clock glass values ([42] to [50]), sent straight to System UI. */
    static final String EXTRA_CLOCK_GLASS = "clock_glass";
    /**
     * Always iOS 26's glass (9.01): the older refracting bevel ([30] off) is gone. It still
     * came up for some (One UI 8.0 among them) where the switch arrived off.
     */
    private static boolean ios26(int[] s) {
        return true;
    }

    /**
     * iOS 26's lock screen clock (9.09), measured from scratch on an iPhone screenshot (16:47
     * over a burgundy wallpaper, 1080 px wide, 2.69 px a pt) with the clean wallpaper itself:
     * registered under the clock to 1.5 levels (an affine map and a quadratic warp), the colours
     * of the screenshot's Display P3 matched (3 levels), the digits cut out where the two differ,
     * and every part of the glass fitted by least squares on 53 000 of their pixels, as the
     * function below. Lengths of the glass's volume are shares of the clock's stroke (twice a
     * glyph's area over its outline: 52 px there), its hairlines in points (dp here).
     * <ul>
     * <li>the fill: the wallpaper blurred by a gaussian of 0.50 strokes (26 px; in the picture's
     * own gamma, a linear blur fits three times worse), saturated by 1.41 and lifted by 0.294 of
     * white, added (gain 0.983): 1.3 levels rms deeper than 16 px into the strokes, so no line
     * of the wallpaper shows through, only its colours;</li>
     * <li>the lens: near the outline the glass shows what lies further in, by Kyant's circle
     * map: {@code A (1 - sqrt(1 - (1 - depth / h)^2))} with A = 3.72 strokes (194 px) and
     * h = 0.276 strokes (14.4 px). Measured depth by depth on the stems before any model (the
     * shift that matches best: 112, 80, 68, 56, 44, 32, 24, 16, 12, 8, 4, 4, 0 px going in a
     * pixel at a time), the circle map follows it within 4 px;</li>
     * <li>the rim: light added along the outline, 0.48 pt in, a gaussian 0.35 pt wide, 0.41 on
     * the edges facing up and 0.40 down (times the normal's vertical part to the 1.61), 0.14 all
     * round; the colon's dots show it best (+111 levels on top and bottom, +45 to +74 on the
     * diagonals, +10 on the sides);</li>
     * <li>a glow under the top and bottom edges: 0.25 up, 0.27 down (the normal's vertical part
     * to the 5.75: only those edges), fading inwards by e every 0.086 strokes;</li>
     * <li>a dark edge: everything at the outline, glass and wallpaper, darkened by 0.357 at its
     * middle, 0.13 pt in, a gaussian 0.6 pt wide: a dark line round each glyph.</li>
     * </ul>
     * The model drawn over the same wallpaper and digits matches the screenshot to 6 levels rms,
     * nearly all of it on the outline's few pixels. Each part has its setting ({@link #G_LENS}
     * and the others).
     */
    private static final String IOS26_SHADER = ""
            + "uniform shader content;\n"
            + "uniform shader mask;\n"
            + "uniform shader sdf;\n"
            + "uniform float range;\n"
            + "uniform float4 box;\n"
            + "uniform float lensH;\n"
            + "uniform float lensA;\n"
            + "uniform float gain;\n"
            + "uniform float lift;\n"
            + "uniform float sat;\n"
            + "uniform float rimUp;\n"
            + "uniform float rimDown;\n"
            + "uniform float rimAll;\n"
            + "uniform float rimPow;\n"
            + "uniform float rimAt;\n"
            + "uniform float rimW;\n"
            + "uniform float glowUp;\n"
            + "uniform float glowDown;\n"
            + "uniform float glowPow;\n"
            + "uniform float glowL;\n"
            + "uniform float ring;\n"
            + "uniform float ringAt;\n"
            + "uniform float ringW;\n"
            + "uniform float3 tint;\n"
            + "uniform float tintAmt;\n"
            + "half4 main(float2 p) {\n"
            // Only the digit's own pixels: the margin round it is for the lens to read from.
            + "    if (p.x < box.x || p.y < box.y || p.x > box.z || p.y > box.w) return half4(0.0);\n"
            + "    half4 f = sdf.eval(p);\n"
            + "    float e = (0.5 - float(f.r)) * 2.0 * range;\n"
            + "    float2 g = float2(f.gb) * 2.0 - 1.0;\n"
            + "    float gl = length(g);\n"
            + "    float2 n = gl > 0.05 ? g / gl : float2(0.0, -1.0);\n"
            // 9.16: the coverage never reaches past the field's rounded outline: on a flat-ended
            // stroke's sharp corner the hard mask stuck out beyond the rim as a bare sliver.
            + "    half a = min(mask.eval(p).a, half(clamp(0.5 + e, 0.0, 1.0)));\n"
            // The lens: what lies further in, up to lensA away at the outline (g points out).
            + "    float t = 1.0 - clamp(e / lensH, 0.0, 1.0);\n"
            + "    float u = lensA * (1.0 - sqrt(max(1.0 - t * t, 0.0)));\n"
            + "    float2 q = clamp(p - g * u, float2(0.5), box.xy + box.zw - 0.5);\n"
            + "    half3 b = content.eval(q).rgb;\n"
            // The fill: saturated, then white light added.
            + "    half l = dot(b, half3(0.2126, 0.7152, 0.0722));\n"
            + "    half3 col = (half3(l) + (b - half3(l)) * half(sat)) * half(gain) + half(lift);\n"
            // 9.18: the colour chosen for the clock: the glass's own light kept, its hue moved.
            + "    if (tintAmt > 0.0) {\n"
            + "        float cl = dot(float3(col), float3(0.2126, 0.7152, 0.0722));\n"
            + "        float tl = max(dot(tint, float3(0.2126, 0.7152, 0.0722)), 0.05);\n"
            + "        float3 tc = clamp(tint * (cl / tl), 0.0, 1.0);\n"
            + "        col = half3(mix(float3(col), tc, tintAmt));\n"
            + "    }\n"
            // The rim and the glow under the top and bottom edges.
            + "    float up = max(-n.y, 0.0);\n"
            + "    float dn = max(n.y, 0.0);\n"
            + "    float r = (e - rimAt) / rimW;\n"
            + "    float rim = (rimUp * pow(up, rimPow) + rimDown * pow(dn, rimPow) + rimAll)\n"
            + "        * exp(-r * r);\n"
            + "    float glow = (glowUp * pow(up, glowPow) + glowDown * pow(dn, glowPow))\n"
            + "        * exp(-max(e, 0.0) / glowL);\n"
            + "    half3 glass = clamp(col + half3(rim + glow), half3(0.0), half3(1.0));\n"
            // The dark edge, over the glass and the wallpaper alike.
            + "    float k = (e - ringAt) / ringW;\n"
            + "    half dk = half(ring * exp(-k * k));\n"
            + "    return half4(glass * a * (1.0 - dk), 1.0 - (1.0 - a) * (1.0 - dk));\n"
            + "}\n";

    /** iOS 26's values, fitted (see {@link #IOS26_SHADER}); lengths in strokes or dp. */
    private static final float FIT_LENS_A = 3.72f;
    /**
     * 9.15: the glass's depth a little more than the fit, as asked: the lens bends 25 % more
     * over a 20 % wider band, and the dark edge and the glow under the edges are 25 % stronger.
     * The settings' sliders still scale each from there.
     */
    private static final float DEPTH_BEND = 1.25f;
    private static final float DEPTH_BAND = 1.2f;
    private static final float DEPTH_SHADE = 1.25f;
    private static final float FIT_LENS_H = 0.276f;
    private static final float FIT_GAIN = 0.983f;
    private static final float FIT_RIM_UP = 0.4145f;
    private static final float FIT_RIM_DOWN = 0.3995f;
    private static final float FIT_RIM_ALL = 0.139f;
    private static final float FIT_RIM_POW = 1.607f;
    private static final float FIT_RIM_AT_DP = 0.485f;
    private static final float FIT_RIM_W_DP = 0.347f;
    private static final float FIT_GLOW_UP = 0.247f;
    private static final float FIT_GLOW_DOWN = 0.272f;
    private static final float FIT_GLOW_POW = 5.75f;
    private static final float FIT_GLOW_L = 0.0863f;
    private static final float FIT_RING = 0.357f;
    private static final float FIT_RING_AT_DP = 0.131f;
    private static final float FIT_RING_W_DP = 0.597f;

    /** A setting in hundredths, or {@code fallback} when an older sender left it out. */
    private static float setting(int[] s, int i, float fallback) {
        return s.length > i ? s[i] / 100f : fallback;
    }

    /** The frost's sigma, a share of the clock's stroke: 0.50 fitted. */
    private static float frostShare(int[] s) {
        return Math.max(0f, Math.min(1.5f, setting(s, G_FROST, 0.5f)));
    }

    /** The frost's sigma before any digit is measured (dp): about 0.5 of a usual stroke. */
    private static final float FROST_FALLBACK_DP = 6f;
    /** The least depth the distance field keeps, and blur it reads the outline through (dp). */
    private static final float IOS26_RANGE_DP = 5f;
    private static final float IOS26_SDF_BLUR_DP = 1.5f;
    /**
     * The clock's stroke on screen (px): the median of its digits' (0 before any is measured).
     * The frost and the lens follow it, so they keep iOS's proportions at any clock size.
     */
    private static float clockStroke;
    /** The stroke the frosted copy was made for (px on screen, 0 for the fallback). */
    private static float frostStroke;

    private static final Map<View, Digit> DIGITS = new WeakHashMap<>();
    private static final Map<Class<?>, Boolean> IS_DIGIT = new WeakHashMap<>();
    private static final Paint BITMAP_PAINT = new Paint(Paint.FILTER_BITMAP_FLAG);
    private static final Matrix PICTURE_TO_SCREEN = new Matrix();
    private static volatile Bitmap picture;
    /**
     * The picture as iOS 26's clock sees it through its frosted glass: blurred once (16.3 dp
     * sigma on screen), at a small size, and where it goes on screen. Made off the main
     * thread when the picture changes; until then the clock blurs the picture on the GPU.
     */
    private static volatile Bitmap frosted;
    /**
     * The frosted copy as a paint that fills any area, its edge pixels repeated past the
     * screen's: the lens reads up to a few strokes beyond a digit, off the screen too.
     */
    private static volatile Paint frostedFill;

    private static Paint frostPaint(Bitmap f) {
        Paint p = new Paint(Paint.FILTER_BITMAP_FLAG);
        p.setShader(new BitmapShader(f, Shader.TileMode.CLAMP, Shader.TileMode.CLAMP));
        return p;
    }
    private static final Matrix FROSTED_TO_SCREEN = new Matrix();
    private static int frostRequest;
    private static RuntimeShader ios26Shader;

    private static long requestedAt;

    /**
     * Asks the Home screen for the picture again, at most every 5 s: after a reboot the
     * launcher may start after System UI and miss its first request.
     */
    static void requestPicture() {
        long now = android.os.SystemClock.uptimeMillis();
        if (app == null || now - requestedAt < 5000) return;
        requestedAt = now;
        try {
            app.sendBroadcast(new Intent(ACTION_REQUEST).setPackage(Settings.LAUNCHER));
        } catch (Throwable t) {
            XLog.e("lock glass request", t);
        }
    }

    /** The picture from the Home screen (for the notification cards' refraction), or null. */
    static Bitmap picture() {
        return picture;
    }

    /** The picture's place on the screen applied to {@code c} (every card draw: no copy). */
    static void concatPictureToScreen(android.graphics.Canvas c) {
        synchronized (PICTURE_TO_SCREEN) {
            c.concat(PICTURE_TO_SCREEN);
        }
    }

    static volatile int[] settings = {1, 163, 1, 95, 10, 20, 14, 5, 1, 49, 93, 58, 1, 24, 15, 6, 50, 0, 0, 60, 0, 1, 0, 1, 8, 30, 0, 3, 1, 1, 1, 0, 0, 0, 100, 100, 24, 6, 100, 100, 15, 100, 100, 100, 29, 50, 141, 100, 28, 100, 1, 0, 60};
    private static Context app;
    /** Bumped when the picture or the settings change, so digits rebuild their glass. */
    private static int generation;
    /** Bumped when every digit must draw its masks again (the stencil switch). */
    private static int maskGeneration;
    private static boolean drawnReported;
    static volatile String state = "waiting for the picture from the Home screen";

    private LockGlass() {
    }

    static void install(XC_LoadPackage.LoadPackageParam lpparam) {
        XposedBridge.hookAllMethods(Instrumentation.class, "callApplicationOnCreate",
                SafeHook.after("callApplicationOnCreate", p -> {
                    if (p.args.length > 0 && p.args[0] instanceof Application && app == null) {
                        app = (Application) p.args[0];
                        listen();
                    }
                }));
        // The digits' own onDraw: hooking View#draw would run for every view System UI draws,
        // all day. The digit class may come from another class loader (a keyguard plugin), and
        // later: it is hooked when the first digit is made, as the class it really is.
        try {
            hookDigitClass(Class.forName(DIGIT, false, lpparam.classLoader));
        } catch (Throwable t) {
            XLog.i("lock glass: " + DIGIT + " not loadable yet, waiting for the first digit");
        }
        XposedBridge.hookAllConstructors(TextView.class, SafeHook.after("digit", p -> {
            if (isDigit(p.thisObject)) hookDigitClass(p.thisObject.getClass());
        }));
    }

    /** Digit classes whose onDraw is hooked. */
    private static final java.util.Set<Class<?>> HOOKED = new java.util.HashSet<>();

    /** Hooks the onDraw the digit really runs: the nearest class declaring one. */
    private static synchronized void hookDigitClass(Class<?> digit) {
        if (!HOOKED.add(digit)) return;
        Class<?> target = TextView.class;
        for (Class<?> c = digit; c != null && c != TextView.class; c = c.getSuperclass()) {
            if (declaresOnDraw(c)) {
                target = c;
                break;
            }
        }
        if (target != digit && !HOOKED.add(target)) return;
        XposedBridge.hookAllMethods(target, "onDraw", SafeHook.before("onDraw", p -> {
            if (p.args.length == 1 && p.args[0] instanceof Canvas && isDigit(p.thisObject)) {
                drawDigit(p);
            }
        }));
        XLog.i("lock glass draws in " + target.getName() + "#onDraw (loader "
                + digit.getClassLoader() + ")");
    }

    private static boolean declaresOnDraw(Class<?> c) {
        for (java.lang.reflect.Method m : c.getDeclaredMethods()) {
            if (m.getName().equals("onDraw") && m.getParameterTypes().length == 1) return true;
        }
        return false;
    }

    private static boolean isDigit(Object v) {
        Class<?> c = v.getClass();
        Boolean b = IS_DIGIT.get(c);
        if (b == null) {
            b = DIGIT.equals(c.getName());
            IS_DIGIT.put(c, b);
        }
        return b;
    }

    /** Picture and settings from the Home screen; asks for them when System UI starts. */
    private static void listen() {
        BroadcastReceiver receiver = new BroadcastReceiver() {
            @Override
            public void onReceive(Context context, Intent intent) {
                try {
                    receive(intent);
                } catch (Throwable t) {
                    XLog.e("lock glass picture", t);
                }
            }
        };
        app.registerReceiver(receiver, new IntentFilter(ACTION_PICTURE),
                Context.RECEIVER_EXPORTED);
        app.sendBroadcast(new Intent(ACTION_REQUEST).setPackage(Settings.LAUNCHER));
        readAppClock();
        XLog.i("lock glass listening");
        try {
            android.app.WallpaperManager.getInstance(app).addOnColorsChangedListener(
                    (colors, which) -> loadLockPicture(), new Handler(Looper.getMainLooper()));
        } catch (Throwable t) {
            XLog.e("lock wallpaper listener", t);
        }
        try {
            // Folded or unfolded, turned: the picture placed again for the screen now shown
            // (it was placed once, for the screen System UI started on).
            app.getSystemService(DisplayManager.class).registerDisplayListener(
                    new DisplayManager.DisplayListener() {
                        @Override
                        public void onDisplayAdded(int id) {
                        }

                        @Override
                        public void onDisplayRemoved(int id) {
                        }

                        @Override
                        public void onDisplayChanged(int id) {
                            if (id != Display.DEFAULT_DISPLAY) return;
                            screenChanged();
                        }
                    }, new Handler(Looper.getMainLooper()));
        } catch (Throwable t) {
            XLog.e("lock glass display listener", t);
        }
        loadLockPicture();
    }

    /**
     * Samsung keeps a lock wallpaper per screen of a Fold: this bit asks for the cover's
     * ({@code dumpsys wallpaper} lists it as which 19, wallpaper_sub_display).
     */
    private static final int SUB_DISPLAY = 16;
    /** The cover screen's own lock wallpaper, or null (one wallpaper for both screens). */
    private static volatile Bitmap coverPicture;
    /** The screen size the picture was placed for. */
    private static final Point MAPPED_FOR = new Point();

    private static Point screenSize() {
        Point size = new Point();
        app.getSystemService(DisplayManager.class).getDisplay(Display.DEFAULT_DISPLAY)
                .getRealSize(size);
        return size;
    }

    private static float ratio(int a, int b) {
        return Math.max(a, b) / (float) Math.max(1, Math.min(a, b));
    }

    /** Of the two screens' wallpapers, the one shaped like the screen shown now. */
    private static Bitmap forScreen(Bitmap main, Bitmap cover) {
        if (main == null || cover == null) return main != null ? main : cover;
        Point s = screenSize();
        float r = ratio(s.x, s.y);
        return Math.abs(ratio(cover.getWidth(), cover.getHeight()) - r)
                < Math.abs(ratio(main.getWidth(), main.getHeight()) - r) ? cover : main;
    }

    /** Main thread: the screen changed size; the picture for it, placed for it. */
    private static void screenChanged() {
        Bitmap cur = picture;
        if (cur == null || app == null) return;
        Point s = screenSize();
        synchronized (PICTURE_TO_SCREEN) {
            if (s.equals(MAPPED_FOR)) return;
        }
        // The other screen's clock is another size: each digit's masks are built again, not
        // stretched from the old size (stretched until a settle that, on the cover, did not
        // always come: grey, thick digits beside the one that changed since).
        for (Map.Entry<View, Digit> e : DIGITS.entrySet()) {
            e.getValue().mask = null;
            e.getKey().invalidate();
        }
        Bitmap lock = lockPicture;
        // The other screen of a Fold (cover / unfolded): Samsung answers the wallpaper of the
        // screen shown, so it is read again; only turned, the same picture is placed again.
        if (Math.abs(ratio(s.x, s.y) - ratio(cur.getWidth(), cur.getHeight())) > 0.12f
                && (coverPicture == null || forScreen(lock, coverPicture) == cur)) {
            lockSource = "";
            loadLockPicture();
            return;
        }
        if (lock == null) {
            usePicture(cur, "from the Home screen");
            return;
        }
        Bitmap want = forScreen(lock, coverPicture);
        usePicture(want, want == coverPicture ? "of the cover's lock screen" : "of the lock screen");
    }

    /**
     * The lock screen's own wallpaper, read here (System UI may read it; the launcher may not):
     * the glass then refracts what is behind it. Only a live lock wallpaper has no picture to
     * read, and the Home screen's picture stands in. Read again when the wallpaper's id changes.
     */
    private static volatile Bitmap lockPicture;
    private static String lockSource = "";

    private static void loadLockPicture() {
        new Thread(() -> {
            Bitmap b = null;
            Bitmap cover = null;
            String source;
            try {
                android.app.WallpaperManager wm = android.app.WallpaperManager.getInstance(app);
                int lockId = wm.getWallpaperId(android.app.WallpaperManager.FLAG_LOCK);
                int which = lockId > 0 ? android.app.WallpaperManager.FLAG_LOCK
                        : android.app.WallpaperManager.FLAG_SYSTEM;
                source = which + ":" + wm.getWallpaperId(which);
                if (source.equals(lockSource) && lockPicture != null) return;
                lockSource = source;
                b = readWallpaper(wm, which);
                if (which == android.app.WallpaperManager.FLAG_LOCK && b != null) {
                    try {
                        Bitmap c = readWallpaper(wm, which | SUB_DISPLAY);
                        // Only a different picture: a phone with one screen answers the
                        // same file, or none.
                        if (c != null && (c.getWidth() != b.getWidth()
                                || c.getHeight() != b.getHeight())) {
                            cover = c;
                        }
                        XLog.i("lock glass: cover lock wallpaper " + (c == null ? "none"
                                : c.getWidth() + "x" + c.getHeight())
                                + (cover == null ? " (not used)" : ""));
                    } catch (Throwable t) {
                        XLog.e("cover lock wallpaper", t);
                    }
                }
                XLog.i("lock glass: lock wallpaper " + (b == null ? "not readable (live?)"
                        : b.getWidth() + "x" + b.getHeight()) + " from "
                        + (which == android.app.WallpaperManager.FLAG_LOCK ? "the lock screen"
                        : "the Home screen's wallpaper"));
            } catch (Throwable t) {
                XLog.e("lock wallpaper", t);
            }
            Bitmap read = b;
            Bitmap coverRead = cover;
            // The Home screen's picture stands in only when the lock screen's cannot be read:
            // it is decoded then, here, off the main thread.
            Bitmap home = read == null ? homePicture() : null;
            new Handler(Looper.getMainLooper()).post(() -> {
                lockPicture = read;
                if (read == null) {
                    if (home != null) {
                        homePicture = home;
                        usePicture(home, "from the Home screen");
                    }
                    return;
                }
                homePicture = null;
                coverPicture = coverRead;
                Bitmap use = forScreen(read, coverRead);
                usePicture(use, use == coverRead ? "of the cover's lock screen"
                        : "of the lock screen");
            });
        }, "BlurIconsLockWallpaper").start();
    }

    /** The wallpaper's file, decoded at about half the screen's size. */
    private static Bitmap readWallpaper(android.app.WallpaperManager wm, int which)
            throws Exception {
        try (android.os.ParcelFileDescriptor pfd = wm.getWallpaperFile(which)) {
            if (pfd == null) return null;
            BitmapFactory.Options o = new BitmapFactory.Options();
            o.inJustDecodeBounds = true;
            try (java.io.FileInputStream in = new java.io.FileInputStream(
                    pfd.getFileDescriptor())) {
                BitmapFactory.decodeFileDescriptor(pfd.getFileDescriptor(), null, o);
                if (o.outWidth <= 0 || o.outHeight <= 0) return null;
                Point size = new Point();
                app.getSystemService(DisplayManager.class).getDisplay(Display.DEFAULT_DISPLAY)
                        .getRealSize(size);
                float cover = Math.max(Math.min(size.x, size.y) / (float) o.outWidth,
                        Math.max(size.x, size.y) / (float) o.outHeight);
                // The screen's own size: at half of it (as before) the cover's 1248 x 1972 picture
                // came at 624 x 986 while the unfolded screen's came whole (its rounding), and the
                // cover's clock refracted a picture twice as soft: grey, matte digits there.
                float keep = Math.min(1f, cover);
                int sample = 1;
                while (sample * 2 <= 1f / keep) sample *= 2;
                in.getChannel().position(0);
                BitmapFactory.Options d = new BitmapFactory.Options();
                d.inSampleSize = sample;
                // Drawn only into display lists: a HARDWARE bitmap has the same pixels and
                // keeps no second copy in System UI's memory.
                d.inPreferredConfig = Bitmap.Config.HARDWARE;
                Bitmap b = BitmapFactory.decodeFileDescriptor(pfd.getFileDescriptor(), null, d);
                if (b != null) return b;
                in.getChannel().position(0);
                d.inPreferredConfig = Bitmap.Config.ARGB_8888;
                return BitmapFactory.decodeFileDescriptor(pfd.getFileDescriptor(), null, d);
            }
        }
    }

    /**
     * The Home screen's picture, kept for when the lock screen's cannot be read: as the JPEG
     * the launcher sent (about 100 KB), decoded only while it is the picture in use.
     */
    private static volatile byte[] homeJpeg;
    private static volatile Bitmap homePicture;

    /** The Home screen's picture, decoded from its JPEG if it is not decoded yet; or null. */
    private static Bitmap homePicture() {
        Bitmap b = homePicture;
        if (b != null) return b;
        byte[] jpeg = homeJpeg;
        return jpeg != null ? decodeJpeg(jpeg) : null;
    }

    /** A JPEG as a HARDWARE bitmap (drawn only into display lists), or as ARGB if it cannot be. */
    private static Bitmap decodeJpeg(byte[] jpeg) {
        BitmapFactory.Options o = new BitmapFactory.Options();
        o.inPreferredConfig = Bitmap.Config.HARDWARE;
        Bitmap b = BitmapFactory.decodeByteArray(jpeg, 0, jpeg.length, o);
        return b != null ? b : BitmapFactory.decodeByteArray(jpeg, 0, jpeg.length);
    }

    /** Gives the clock and the cards this picture to refract. Main thread. */
    private static void usePicture(Bitmap b, String from) {
        mapPicture(b);
        picture = b;
        frost(b);
        state = "picture " + b.getWidth() + "x" + b.getHeight() + " " + from;
        generation++;
        drawnReported = false;
        for (View v : DIGITS.keySet()) v.invalidate();
        try {
            LockNotifications.refreshAll();
        } catch (Throwable t) {
            XLog.e("lock notifications after the picture", t);
        }
        LockScreenDiag.report();
    }

    /** The picture's place on the screen, into {@code out}. */
    static void pictureToScreen(Matrix out) {
        synchronized (PICTURE_TO_SCREEN) {
            out.set(PICTURE_TO_SCREEN);
        }
    }

    private static void receive(Intent intent) {
        int[] home = intent.getIntArrayExtra(EXTRA_HOME_GLASS);
        int[] look = intent.getIntArrayExtra(EXTRA_HOME_LOOK);
        if (home != null && look != null && look.length >= 3) {
            Settings.preview(home, look[0], look[1], look[2]);
        }
        int[] s = intent.getIntArrayExtra(EXTRA_SETTINGS);
        int[] own = intent.getIntArrayExtra(EXTRA_CLOCK_GLASS);
        if (own != null && own.length > 0) appClock = own.clone();
        if ((s != null && s.length >= 12) || own != null) {
            int[] merged = settings.clone();
            // An older launcher side sends only the clock's: the rest keep their values.
            if (s != null && s.length >= 12) {
                System.arraycopy(s, 0, merged, 0, Math.min(s.length, merged.length));
            }
            applySettings(withAppClock(merged));
            LockButtons.refresh();
        }
        byte[] jpeg = intent.getByteArrayExtra(EXTRA_JPEG);
        if (jpeg != null) {
            homeJpeg = jpeg;
            homePicture = null;
            // The lock screen's own wallpaper wins when it could be read: the Home screen's
            // is then kept as its JPEG only.
            if (lockPicture == null) {
                Bitmap b = decodeJpeg(jpeg);
                if (b != null) {
                    homePicture = b;
                    mapPicture(b);
                    picture = b;
                    frost(b);
                    state = "picture " + b.getWidth() + "x" + b.getHeight()
                            + " from the Home screen";
                }
            }
        }
        generation++;
        drawnReported = false;
        for (View v : DIGITS.keySet()) v.invalidate();
        // The notification cards drawn before the picture came had no glass to draw from.
        try {
            LockNotifications.refreshAll();
        } catch (Throwable t) {
            XLog.e("lock notifications after the picture", t);
        }
        LockScreenDiag.report();
    }

    /**
     * The clock glass's values as the app last gave them ([42] to [49]): straight from its
     * settings screen, or read from its settings when System UI starts. They win over the
     * launcher's, which may run an older module that sends none of them.
     */
    private static volatile int[] appClock;

    /** {@code merged} with the app's own clock glass values over it, when there are any. */
    private static int[] withAppClock(int[] merged) {
        int[] own = appClock;
        if (own != null) {
            System.arraycopy(own, 0, merged, G_BRIGHTNESS,
                    Math.min(own.length, merged.length - G_BRIGHTNESS));
        }
        return merged;
    }

    /** New values: the frost made again if it changed, the digits' glass made again now. */
    private static void applySettings(int[] merged) {
        boolean refrost = frostShare(merged) != frostShare(settings);
        // The stencil switch changes the masks themselves: every digit draws them again.
        if (bridgeCuts(merged) != bridgeCuts(settings)) maskGeneration++;
        settings = merged;
        Bitmap pic = picture;
        if (refrost && pic != null) {
            // Another frost: the frosted copy is made again (the GPU blurs meanwhile).
            frosted = null;
            frostedFill = null;
            frost(pic);
        }
        // The digits' glass made again now (9.08: it waited for the digit to change, so the
        // sliders seemed to do nothing).
        generation++;
        for (View v : DIGITS.keySet()) if (v != null) v.invalidate();
    }

    /**
     * The app's clock glass values, read from its settings provider (System UI starting: the
     * launcher may be an older module's, which knows nothing of them). Off the main thread.
     */
    private static void readAppClock() {
        new Thread(() -> {
            int[] v = new int[Settings.CLOCK_GLASS_COUNT];
            int found = 0;
            try (android.database.Cursor c = app.getContentResolver().query(Settings.URI, null,
                    null, null, null)) {
                while (c != null && c.moveToNext()) {
                    String key = c.getString(0);
                    for (int i = 0; i < v.length; i++) {
                        if (Settings.GLASS_KEYS[Settings.CLOCK_GLASS + i].equals(key)) {
                            v[i] = c.getInt(1);
                            found++;
                        }
                    }
                }
            } catch (Throwable t) {
                XLog.e("lock glass: the clock's values from the app", t);
            }
            if (found < v.length) return;
            new Handler(Looper.getMainLooper()).post(() -> {
                // The app sent newer ones meanwhile.
                if (appClock != null) return;
                appClock = v;
                applySettings(withAppClock(settings.clone()));
            });
        }, "OneGlassClockValues").start();
    }

    /**
     * A digit measured its stroke: the clock's (the median of its digits') is worked out again.
     * When it moved by more than 8 % the digits make their glass again, and the frost follows
     * it when it moved by more than 15 % from the one it was made for.
     */
    private static void strokeMeasured() {
        java.util.ArrayList<Float> all = new java.util.ArrayList<>();
        for (Digit d : DIGITS.values()) if (d != null && d.strokeScreen > 0f) all.add(d.strokeScreen);
        if (all.isEmpty()) return;
        java.util.Collections.sort(all);
        float median = all.get(all.size() / 2);
        float was = clockStroke;
        if (was > 0f && Math.abs(median - was) <= 0.08f * was) return;
        clockStroke = median;
        Bitmap pic = picture;
        if (pic != null && (frostStroke <= 0f || Math.abs(median - frostStroke) > 0.15f * frostStroke)) {
            frost(pic);
        }
        if (was > 0f) {
            generation++;
            for (View v : DIGITS.keySet()) if (v != null) v.invalidate();
        }
    }

    private static float density() {
        return app != null ? app.getResources().getDisplayMetrics().density : 2.75f;
    }

    /** Whether a stencil font's cuts are filled (9.10; on unless switched off). */
    private static boolean bridgeCuts(int[] s) {
        return s.length <= G_BRIDGE || s[G_BRIDGE] != 0;
    }

    /**
     * {@code mask} with its stencil cuts healed ({@link StencilHeal}), or {@code mask} itself
     * when it has none. The outline is the digit's own text path when it is what was drawn
     * (exact), else traced from the mask. Into {@code found}: the knife's width (px, 0 for
     * none) and 1 when the exact outline was used.
     */
    private static Bitmap healed(View v, Bitmap mask, float stroke, float[] found, int pad) {
        int w = mask.getWidth();
        int h = mask.getHeight();
        int[] px = new int[w * h];
        mask.getPixels(px, 0, w, 0, 0, w, h);
        int[] a = new int[px.length];
        int peak = 0;
        for (int i = 0; i < px.length; i++) {
            a[i] = px[i] >>> 24;
            peak = Math.max(peak, a[i]);
        }
        found[0] = 0f;
        found[1] = 0f;
        if (peak < 32) return mask;
        java.util.List<float[]> outline = null;
        try {
            if (v instanceof TextView) outline = outline((TextView) v, a, w, h, peak, pad);
        } catch (Throwable t) {
            outline = null;
        }
        StencilHeal.Cuts cuts = outline != null
                ? StencilHeal.find(outline, stroke, false)
                : StencilHeal.find(StencilHeal.trace(a, w, h, peak * 0.5f, 0.25f), stroke, true);
        found[0] = cuts.width();
        found[1] = outline != null ? 1f : 0f;
        if (!StencilHeal.draw(a, w, h, cuts, peak)) return mask;
        for (int i = 0; i < px.length; i++) px[i] = a[i] << 24;
        Bitmap whole = Bitmap.createBitmap(w, h, Bitmap.Config.ALPHA_8);
        whole.setPixels(px, 0, w, 0, 0, w, h);
        return whole;
    }

    /**
     * The digit's glyph outline where it was drawn into the mask (closed polylines, mask px):
     * its text's path with its own paint, scaled to the glass, placed by the drawn glyph's
     * centre of mass. Null when that path is not what was drawn (drawn some other way).
     */
    private static java.util.List<float[]> outline(TextView tv, int[] a, int w, int h, int peak,
            int pad) {
        String text = String.valueOf(tv.getText());
        if (text.isEmpty() || tv.getWidth() <= 0 || tv.getHeight() <= 0) return null;
        Paint paint = tv.getPaint();
        android.graphics.Path path = new android.graphics.Path();
        paint.getTextPath(text, 0, text.length(), 0f, 0f, path);
        if (paint.getStyle() != Paint.Style.FILL) {
            android.graphics.Path filled = new android.graphics.Path();
            paint.getFillPath(path, filled);
            path = filled;
        }
        Matrix scale = new Matrix();
        scale.setScale(w / (float) tv.getWidth(), (h - 2 * pad) / (float) tv.getHeight());
        path.transform(scale);
        double ma = 0;
        double mx = 0;
        double my = 0;
        for (int y = 0; y < h; y++) {
            for (int x = 0; x < w; x++) {
                int v = a[y * w + x];
                ma += v;
                mx += v * (x + 0.5);
                my += v * (y + 0.5);
            }
        }
        if (ma <= 0) return null;
        mx /= ma;
        my /= ma;
        Bitmap drawn = Bitmap.createBitmap(w, h, Bitmap.Config.ALPHA_8);
        Canvas canvas = new Canvas(drawn);
        Paint fill = new Paint(Paint.ANTI_ALIAS_FLAG);
        int[] px = new int[w * h];
        android.graphics.RectF bounds = new android.graphics.RectF();
        path.computeBounds(bounds, true);
        float dx = (float) mx - bounds.centerX();
        float dy = (float) my - bounds.centerY();
        float mismatch = 1f;
        try {
            for (int pass = 0; pass < 3; pass++) {
                drawn.eraseColor(0);
                canvas.save();
                canvas.translate(dx, dy);
                canvas.drawPath(path, fill);
                canvas.restore();
                drawn.getPixels(px, 0, w, 0, 0, w, h);
                double ra = 0;
                double rx = 0;
                double ry = 0;
                double diff = 0;
                for (int y = 0; y < h; y++) {
                    for (int x = 0; x < w; x++) {
                        int i = y * w + x;
                        int v = px[i] >>> 24;
                        ra += v;
                        rx += v * (x + 0.5);
                        ry += v * (y + 0.5);
                        diff += Math.abs(a[i] / (double) peak - v / 255.0);
                    }
                }
                if (ra <= 0) return null;
                mismatch = (float) (diff / (ma / peak));
                if (pass < 2) {
                    dx += (float) (mx - rx / ra);
                    dy += (float) (my - ry / ra);
                }
            }
        } finally {
            drawn.recycle();
        }
        if (mismatch > 0.04f) return null;
        path.offset(dx, dy);
        float[] f = path.approximate(0.02f);
        java.util.List<float[]> out = new java.util.ArrayList<>();
        float[] buf = new float[f.length / 3 * 2 + 2];
        int n = 0;
        for (int i = 0; i < f.length; i += 3) {
            float x = f[i + 1];
            float y = f[i + 2];
            boolean jump = i > 0 && f[i] == f[i - 3] && (x != f[i - 2] || y != f[i - 1]);
            if (jump) {
                n = contour(buf, n, out);
            }
            if (n > 0 && buf[2 * n - 2] == x && buf[2 * n - 1] == y) continue;
            buf[2 * n] = x;
            buf[2 * n + 1] = y;
            n++;
        }
        contour(buf, n, out);
        return out.isEmpty() ? null : out;
    }

    /** The {@code n} points in {@code buf} as one closed contour into {@code out}; returns 0. */
    private static int contour(float[] buf, int n, java.util.List<float[]> out) {
        if (n > 1 && buf[0] == buf[2 * n - 2] && buf[1] == buf[2 * n - 1]) n--;
        if (n >= 3) out.add(StencilHeal.simplify(java.util.Arrays.copyOf(buf, 2 * n), 0.01f));
        return 0;
    }

    /** The frost's sigma on screen (px) for a clock of {@code stroke} px (0: not measured). */
    private static float frostSigma(int[] s, float stroke) {
        return stroke > 0f ? frostShare(s) * stroke
                : FROST_FALLBACK_DP * density() * frostShare(s) / 0.5f;
    }

    /** Makes the frosted copy of {@code b} in the background, then redraws the digits. */
    private static void frost(Bitmap b) {
        int request = ++frostRequest;
        float scale;
        synchronized (PICTURE_TO_SCREEN) {
            scale = PICTURE_TO_SCREEN.mapRadius(1f);
        }
        float stroke = clockStroke;
        frostStroke = stroke;
        float sigma = Math.max(0.5f, frostSigma(settings, stroke)) / Math.max(0.01f, scale);
        new Thread(() -> {
            Bitmap made = null;
            try {
                made = frostedCopy(b, sigma);
            } catch (Throwable t) {
                XLog.e("lock glass frost", t);
            }
            Bitmap f = made;
            new Handler(Looper.getMainLooper()).post(() -> {
                // A newer picture came meanwhile: its own copy is on the way.
                if (request != frostRequest || picture != b) return;
                if (f != null) {
                    synchronized (FROSTED_TO_SCREEN) {
                        synchronized (PICTURE_TO_SCREEN) {
                            FROSTED_TO_SCREEN.set(PICTURE_TO_SCREEN);
                        }
                        FROSTED_TO_SCREEN.preScale(b.getWidth() / (float) f.getWidth(),
                                b.getHeight() / (float) f.getHeight());
                    }
                }
                frosted = f;
                frostedFill = f != null ? frostPaint(f) : null;
                generation++;
                for (View v : DIGITS.keySet()) v.invalidate();
            });
        }, "BlurIconsClockFrost").start();
    }

    /**
     * {@code b} blurred by {@code sigma} of its pixels: halved (each halving an exact 2 by 2
     * mean) until the blur is about 6 px, then box-blurred three times each way, close to a
     * gaussian. A HARDWARE picture is read back first.
     */
    static Bitmap frostedCopy(Bitmap b, float sigma) {
        Bitmap src = b.getConfig() == Bitmap.Config.HARDWARE
                ? b.copy(Bitmap.Config.ARGB_8888, false) : b;
        if (src == null) return null;
        Bitmap cur = src;
        float sg = sigma;
        while (sg > 6f && cur.getWidth() >= 32 && cur.getHeight() >= 32) {
            Bitmap half = Bitmap.createScaledBitmap(cur, cur.getWidth() / 2, cur.getHeight() / 2,
                    true);
            if (cur != b) cur.recycle();
            cur = half;
            sg /= 2f;
        }
        if (cur == b || !cur.isMutable() || cur.getConfig() != Bitmap.Config.ARGB_8888) {
            Bitmap copy = cur.copy(Bitmap.Config.ARGB_8888, true);
            if (cur != b) cur.recycle();
            cur = copy;
        }
        int r = Math.max(1, Math.round(((float) Math.sqrt(4f * sg * sg + 1f) - 1f) / 2f));
        int w = cur.getWidth();
        int h = cur.getHeight();
        int[] px = new int[w * h];
        cur.getPixels(px, 0, w, 0, 0, w, h);
        int[][] ch = new int[3][w * h];
        for (int i = 0; i < px.length; i++) {
            ch[0][i] = (px[i] >> 16) & 0xFF;
            ch[1][i] = (px[i] >> 8) & 0xFF;
            ch[2][i] = px[i] & 0xFF;
        }
        int[] tmp = new int[Math.max(w, h)];
        for (int[] c : ch) {
            for (int pass = 0; pass < 3; pass++) {
                box(c, w, h, r, true, tmp);
                box(c, w, h, r, false, tmp);
            }
        }
        for (int i = 0; i < px.length; i++) {
            px[i] = 0xFF000000 | (ch[0][i] << 16) | (ch[1][i] << 8) | ch[2][i];
        }
        cur.setPixels(px, 0, w, 0, 0, w, h);
        return cur;
    }

    /** The iOS 26 clock's shader, compiled once (main thread). */
    private static RuntimeShader ios26Shader() {
        if (ios26Shader == null) ios26Shader = new RuntimeShader(IOS26_SHADER);
        return ios26Shader;
    }

    /** Centre crop to the screen, like the wallpaper. */
    private static void mapPicture(Bitmap b) {
        Point size = screenSize();
        // The screen as it is now, turned or not (portrait only before: a landscape screen got
        // the picture placed for portrait).
        int sw = size.x;
        int sh = size.y;
        float s = Math.max(sw / (float) b.getWidth(), sh / (float) b.getHeight());
        synchronized (PICTURE_TO_SCREEN) {
            MAPPED_FOR.set(size.x, size.y);
            PICTURE_TO_SCREEN.setScale(s, s);
            PICTURE_TO_SCREEN.postTranslate((sw - b.getWidth() * s) / 2f,
                    (sh - b.getHeight() * s) / 2f);
        }
    }

    private static void drawDigit(MethodHookParam p) {
        View v = (View) p.thisObject;
        Canvas canvas = (Canvas) p.args[0];
        int[] s = settings;
        if (s[ON] == 0) Colon.restore(v);
        if (s[ON] == 0 || picture == null || v.getWidth() <= 0 || v.getHeight() <= 0) return;
        Digit d = DIGITS.get(v);
        if (d == null) {
            d = new Digit();
            DIGITS.put(v, d);
        }
        if (!canvas.isHardwareAccelerated()) {
            softwareDraws++;
            hardwareLayer(v);
            if (d.onGpu) {
                // One UI also draws the digits into a bitmap in software (for gradient clock
                // colours) and lays that over them: with the glass on, that copy stays empty.
                p.setResult(null);
                softwareSkipped++;
            }
            stats();
            return;
        }
        hardwareDraws++;
        try {
            Colon.place(v, d, s);
        } catch (Throwable t) {
            Colon.failed(t);
        }
        try {
            if (d.draw(v, canvas, p)) {
                p.setResult(null);
                stats();
                if (!drawnReported) {
                    drawnReported = true;
                    state = state.replace("; drawing the clock as glass", "")
                            + "; drawing the clock as glass";
                    LockScreenDiag.report();
                }
            }
        } catch (Throwable t) {
            XLog.e("lock glass digit", t);
            state = "digit failed: " + t;
            LockScreenDiag.report();
        }
    }

    private static final Map<View, Boolean> SWITCHED = new WeakHashMap<>();
    private static int softwareDraws;
    private static int softwareSkipped;
    private static int hardwareDraws;
    private static String switched = "";
    private static int reportedAt;

    /**
     * A digit drawn into a software layer (One UI does so for some clock colours) cannot get the
     * GPU glass, and shows the original digit: the nearest view with a software layer, the digit
     * or a parent, gets a hardware layer instead. Once per view.
     */
    private static void hardwareLayer(View v) {
        for (View x = v; x != null; ) {
            if (x.getLayerType() == View.LAYER_TYPE_SOFTWARE) {
                View target = x;
                if (SWITCHED.put(target, Boolean.TRUE) == null) {
                    String name = target.getClass().getSimpleName();
                    if (!switched.contains(name)) switched += " " + name;
                    target.post(() -> target.setLayerType(View.LAYER_TYPE_HARDWARE, null));
                }
                return;
            }
            x = x.getParent() instanceof View ? (View) x.getParent() : null;
        }
    }

    /** Draw counts in the status, now and then: shows which way the clock is drawn. */
    private static void stats() {
        int total = softwareDraws + hardwareDraws;
        if (total < reportedAt) return;
        reportedAt = Math.max(1, total) * 2;
        String base = state.replaceAll(" \\[draws.*", "");
        state = base + " [draws: gpu " + hardwareDraws + ", software " + softwareDraws
                + " (skipped " + softwareSkipped + ")"
                + (switched.isEmpty() ? "" : ", software layer turned off on" + switched) + "]";
        LockScreenDiag.report();
    }

    /** One digit's glass: its masks, its effect, and its node following it on screen. */
    private static final class Digit implements ViewTreeObserver.OnPreDrawListener {
        private final RenderNode node = new RenderNode("BlurIconsClockDigit");
        private final Matrix toWindow = new Matrix();
        private final Matrix fromWindow = new Matrix();
        private final float[] recorded = new float[9];
        private final float[] current = new float[9];
        private final Matrix probe = new Matrix();
        private final float[] probed = new float[9];
        /**
         * The glass's size in pixels: the view's, times how much it is enlarged on screen
         * (8.99). One UI 8.5's big clock scales the digits up several times; a glass made at
         * the view's own size was then magnified, its pixels showing as blocks and steps.
         */
        private int width;
        private int height;
        /**
         * 9.20: room above and below the view in the glass (glass px): round digits (0, 2, 3,
         * 6, 8, 9) overshoot the view's height, and the glass cut their tops off flat.
         */
        private int pad;
        /** Weak: the view is the key of DIGITS, and a clock One UI inflates anew must go. */
        private java.lang.ref.WeakReference<View> viewRef;
        private boolean listening;
        /** The observer this digit listens on, to leave it once the view is detached. */
        private ViewTreeObserver observer;
        /** When the masks were last built (uptime). */
        private long builtAt;
        /**
         * The digit's masks: the glyph as drawn and the same blurred by the bevel, at
         * {@code heldW}x{@code heldH} for {@code heldText}. Rasterizing and blurring them is
         * CPU work of a few milliseconds per digit, so it is done when the glyph or its size
         * really changes, not while One UI animates the clock.
         */
        private Bitmap mask;
        private BitmapShader maskShader;
        /** iOS 26's look: the glyph's distance field and the depth it keeps (px). */
        private Bitmap sdf;
        private BitmapShader sdfShader;
        private float sdfRange;
        /** The glyph's average stroke width (glass px), and on screen (px; 0 when empty). */
        private float stroke;
        float strokeScreen;
        /** The {@link #maskGeneration} its masks were made for. */
        private int builtMask = -1;
        private final float[] cutFound = new float[2];
        /** Glass px per screen px (about 1: the glass is made at the size it shows). */
        private float glassPerScreen = 1f;
        /**
         * The margin round the digit (glass px) the node also covers with the frosted picture:
         * the lens reads up to its bend away, past the digit's own view.
         */
        private int margin;
        private final Matrix place = new Matrix();
        /** The frosted picture the node shows (null: the picture, blurred by the effect). */
        private Paint fill;
        /** The lens width the distance field was made deep enough for (glass px). */
        private float fieldH;
        private int heldW;
        private int heldH;
        private String heldText;
        /**
         * 9.31: the glyph's ink from its top to its bottom, in the view's px (NaN: not known),
         * and the text it was measured for: where the colon is set against the digits.
         */
        float inkTop = Float.NaN;
        float inkBottom = Float.NaN;
        String inkText = "";
        private int builtColor;
        private int builtGeneration = -1;
        /** The view's size at the last draw, and when it last changed (uptime). */
        private int seenW;
        private int seenH;
        private long sizeChangedAt;
        /** The size the effect was last made for. */
        private int effectW;
        private int effectH;
        /** The masks are stretched to another size (the clock is animating). */
        private boolean stretched;
        /** The size has stopped changing: the next draw builds the masks for it. */
        private boolean settle;
        private final Matrix stretch = new Matrix();
        /** Drawn as glass on the GPU at least once: its software copies can then stay empty. */
        boolean onGpu;
        /**
         * The digit drew nothing into its mask (its text is painted elsewhere, or not yet, as
         * right after a reboot): the glass would be empty, so the clock is left as it is.
         */
        private boolean empty;

        private View view() {
            java.lang.ref.WeakReference<View> r = viewRef;
            return r != null ? r.get() : null;
        }

        /** How many glass pixels a view pixel needs, each way: its scale on screen. */
        private void resolution(View v, int[] out) {
            probe.reset();
            v.transformMatrixToGlobal(probe);
            probe.getValues(probed);
            float sx = (float) Math.hypot(probed[Matrix.MSCALE_X], probed[Matrix.MSKEW_Y]);
            float sy = (float) Math.hypot(probed[Matrix.MSKEW_X], probed[Matrix.MSCALE_Y]);
            int vw = v.getWidth();
            int vh = v.getHeight();
            // In steps of an eighth (an animation does not rebuild on every frame), from an
            // eighth of the view's size (One UI may draw the clock huge and shrink it: a glass
            // made at that size aliased into stripes, its frost and rim too small) to 4 times
            // it, and at most 2 megapixels a digit (its field is made on the main thread).
            float rx = Math.max(0.125f, Math.min(4f, Math.round(sx * 8f) / 8f));
            float ry = Math.max(0.125f, Math.min(4f, Math.round(sy * 8f) / 8f));
            float area = vw * rx * vh * ry;
            if (area > 2e6f) {
                float k = (float) Math.sqrt(2e6f / area);
                rx *= k;
                ry *= k;
            }
            out[0] = Math.max(1, Math.round(vw * rx));
            out[1] = Math.max(1, Math.round(vh * ry));
            screenScale = Math.max(1e-3f, (float) Math.sqrt(sx * sy));
        }

        /** 9.20: the glass's room above and below a view {@code h} glass px tall. */
        private int padFor(int h) {
            return Math.max(2, Math.round(h * 0.08f));
        }

        /** The view's scale on screen at the last {@link #resolution}. */
        private float screenScale = 1f;

        private final int[] sized = new int[2];

        /**
         * The mask was made while One UI faded the clock in or out (its strongest pixel not
         * opaque): the glass would be grey and see-through. Made again a moment later, until the
         * digit is drawn whole, however long One UI's fade takes.
         */
        boolean faint;
        private int faintTries;
        private boolean faintPosted;

        private void rebuildFaint(View v) {
            if (faintPosted || faintTries >= 40) return;
            faintPosted = true;
            faintTries++;
            v.postDelayed(() -> {
                faintPosted = false;
                if (faint && v.isAttachedToWindow()) {
                    mask = null;
                    v.invalidate();
                }
            }, 150);
        }

        boolean draw(View v, Canvas canvas, MethodHookParam p) throws Exception {
            if (!faint) faintTries = 0;
            else rebuildFaint(v);
            if (view() != v) viewRef = new java.lang.ref.WeakReference<>(v);
            resolution(v, sized);
            width = sized[0];
            pad = padFor(sized[1]);
            height = sized[1] + 2 * pad;
            int[] s = settings;
            String text = v instanceof TextView ? String.valueOf(((TextView) v).getText()) : "";
            int color = v instanceof TextView ? ((TextView) v).getCurrentTextColor() : Color.WHITE;
            if (width != seenW || height != seenH) {
                seenW = width;
                seenH = height;
                sizeChangedAt = android.os.SystemClock.uptimeMillis();
            }
            boolean sized = width != heldW || height != heldH || mask == null
                    || !text.equals(heldText);
            if (sized && (mask == null || settle || !text.equals(heldText))) {
                build(v, p, s, color);
            } else if (sized) {
                // The lock screen going to Always On Display (and back) resizes and recolours
                // the clock on every frame of the transition. The masks are stretched to the new
                // size meanwhile, and built again once the size has settled (onPreDraw, or
                // settleLater when no frame comes). A digit that drew nothing waits the same
                // way, without the bitmap and the scan on every frame.
                if (empty) {
                    if (!stretched) {
                        stretched = true;
                        askSettle(v);
                    }
                } else if (width != effectW || height != effectH || color != builtColor
                        || generation != builtGeneration) {
                    stretchMasks(s, color);
                }
            } else if (builtMask != maskGeneration) {
                // The masks themselves change (the font's stencil cut learned, or the switch).
                build(v, p, s, color);
            } else if (generation != builtGeneration) {
                if (empty) {
                    build(v, p, s, color);
                } else {
                    // New settings, picture or frost: the same masks. The distance field is
                    // made again only when the lens needs it deeper or much shallower (it is
                    // the CPU work), the effect always.
                    float h = lensWidth(s);
                    if (sdfShader == null || Math.abs(h - fieldH) > 0.1f * fieldH) field(s);
                    effect(s, color);
                }
            } else if (!empty && (width != effectW || height != effectH)) {
                // Back at the masks' own size (the transition undone): unstretched.
                stretched = false;
                effect(s, color);
            } else if (color != builtColor) {
                if (!empty && Color.alpha(color) > Color.alpha(builtColor) + 8) {
                    // More opaque than when its masks were made (One UI fades the clock in as
                    // the screen wakes): the mask is the digit's alpha, made in the fade it is
                    // faint, and the glass stayed grey and see-through until the minute changed.
                    build(v, p, s, color);
                } else if (!empty) {
                    // Only the colour: the same masks, the tint set again (no CPU work).
                    effect(s, color);
                } else {
                    // A digit first drawn in a colour too faint to shape a mask (One UI starts
                    // the clock transparent): tried again in the new colour, twice a second at
                    // most while the colour keeps changing. One UI may draw nothing more after
                    // the colour has settled, so the retry is asked for when it is too soon.
                    long left = 500 - (android.os.SystemClock.uptimeMillis() - builtAt);
                    if (left <= 0) {
                        build(v, p, s, color);
                    } else if (!retryPosted) {
                        retryPosted = true;
                        v.postDelayed(this::retryLater, left);
                    }
                }
            }
            settle = false;
            if (empty) {
                // Its software copies are the clock now: they must be drawn again.
                if (onGpu) {
                    onGpu = false;
                    state = state.replace("; drawing the clock as glass", "")
                            + "; a digit drew nothing to shape the glass with, clock left as is";
                    LockScreenDiag.report();
                }
                return false;
            }
            if (!record()) return false;
            onGpu = true;
            // The glass's pixels back to the view's: on screen, one to one again.
            int save = canvas.save();
            canvas.scale(v.getWidth() / (float) width, v.getHeight() / (float) (height - 2 * pad));
            canvas.translate(0f, -pad);
            try {
                if (canvas instanceof RecordingCanvas) {
                    ((RecordingCanvas) canvas).drawRenderNode(node);
                } else {
                    // A hardware canvas of another class: same method.
                    canvas.getClass().getMethod("drawRenderNode", RenderNode.class)
                            .invoke(canvas, node);
                }
            } finally {
                canvas.restoreToCount(save);
            }
            if (!listening) {
                listening = true;
                observer = v.getViewTreeObserver();
                observer.addOnPreDrawListener(this);
            }
            return true;
        }

        /** The rows the glyph's ink spans in its mask, as the view's px (9.31). */
        private void ink(View v, Bitmap m) {
            inkTop = Float.NaN;
            inkBottom = Float.NaN;
            inkText = heldText;
            int w = m.getWidth();
            int h = m.getHeight();
            int inner = h - 2 * pad;
            if (w <= 0 || inner <= 0 || v.getHeight() <= 0) return;
            int[] row = new int[w];
            int top = -1;
            int bottom = -1;
            for (int y = 0; y < h; y++) {
                m.getPixels(row, 0, w, 0, y, w, 1);
                for (int x = 0; x < w; x++) {
                    if ((row[x] >>> 24) >= 128) {
                        if (top < 0) top = y;
                        bottom = y;
                        break;
                    }
                }
            }
            if (top < 0) return;
            float k = v.getHeight() / (float) inner;
            inkTop = (top - pad) * k;
            inkBottom = (bottom + 1 - pad) * k;
        }

        /** The digit's masks (it is drawn as usual into a bitmap) and its glass effect. */
        private void build(View v, MethodHookParam p, int[] s, int color) throws Exception {
            // Noted first: a digit that draws nothing is not built again until something
            // changes (its masks are empty, there is no effect to make).
            builtColor = color;
            builtGeneration = generation;
            builtAt = android.os.SystemClock.uptimeMillis();
            heldW = width;
            heldH = height;
            heldText = v instanceof TextView ? String.valueOf(((TextView) v).getText()) : "";
            stretched = false;
            try {
                Bitmap drawn = Bitmap.createBitmap(width, height, Bitmap.Config.ARGB_8888);
                Canvas into = new Canvas(drawn);
                // At the glass's resolution: the glyph drawn as large as it shows.
                into.translate(0f, pad);
                into.scale(width / (float) v.getWidth(), (height - 2 * pad) / (float) v.getHeight());
                XposedBridge.invokeOriginalMethod(p.method, v, new Object[]{into});
                // In the status: how much One UI scales the clock, and the glass's size.
                state = state.replaceAll("; digit [0-9]+x[0-9]+ px for [0-9]+x[0-9]+ \\w+", "")
                        + "; digit " + width + "x" + height + " px for " + v.getWidth() + "x"
                        + v.getHeight() + " ios26";
                LockScreenDiag.report();
                // The digit as drawn is the mask: its alpha is the glyph, and the glass reads
                // only that, so the mask keeps one byte a pixel instead of four.
                mask = drawn.extractAlpha();
                drawn.recycle();
                faint = Fit.faint(mask);
                ink(v, mask);
                // A digit drawn empty (no glyph yet) gets no glass.
                stroke = strokeWidth(mask);
                empty = stroke < 0f;
                builtMask = maskGeneration;
                if (!empty && bridgeCuts(s)) {
                    // 9.11: a stencil font's cuts healed along the glyph's own outline, so the
                    // digit is one body of glass with no step at its joints.
                    Bitmap whole = healed(v, mask, stroke, cutFound, pad);
                    if (whole != mask) {
                        mask.recycle();
                        mask = whole;
                        stroke = strokeWidth(mask);
                    }
                    if (cutFound[0] > 0f) {
                        state = state.replaceAll("; stencil font, cuts [0-9]+ % of the stroke[^;]*", "")
                                + "; stencil font, cuts " + Math.round(100f * cutFound[0] / stroke)
                                + " % of the stroke" + (cutFound[1] > 0f ? " (outline)" : " (traced)");
                    }
                }
                glassPerScreen = width / (v.getWidth() * screenScale);
                strokeScreen = empty ? 0f : stroke / glassPerScreen;
                if (empty) {
                    maskShader = null;
                    sdf = null;
                    sdfShader = null;
                    return;
                }
                // Nothing past the glyph's own bitmap: the node reaches further (the margin).
                maskShader = new BitmapShader(mask, Shader.TileMode.DECAL,
                        Shader.TileMode.DECAL);
                // Read at texel centres (the same as nearest) except while stretched.
                maskShader.setFilterMode(BitmapShader.FILTER_MODE_LINEAR);
                // iOS 26's edges come from the glyph's distance field.
                field(s);
                effect(s, color);
                strokeMeasured();
            } catch (Throwable t) {
                // Nothing half built: the next draw starts over.
                heldW = 0;
                heldH = 0;
                mask = null;
                maskShader = null;
                sdf = null;
                sdfShader = null;
                empty = true;
                throw t;
            }
        }

        /** The masks of {@code heldW}x{@code heldH} stretched to the view's size for now. */
        private void stretchMasks(int[] s, int color) {
            stretch.setScale(width / (float) heldW, height / (float) heldH);
            stretched = true;
            effect(s, color);
            askSettle(view());
        }

        private boolean settlePosted;
        private boolean retryPosted;

        /** Draws an empty digit again, so a colour it gained meanwhile shapes its glass. */
        private void retryLater() {
            retryPosted = false;
            View v = view();
            if (v != null && v.isAttachedToWindow() && empty) v.invalidate();
        }

        /**
         * The lock screen may draw no frame at all once the clock has settled (Always On
         * Display stays still until the minute changes): the settle is asked for.
         */
        private void askSettle(View v) {
            if (!settlePosted && v != null) {
                settlePosted = true;
                v.postDelayed(this::settleLater, 160);
            }
        }

        /** Builds the masks for the settled size, or waits more while the size still moves. */
        private void settleLater() {
            settlePosted = false;
            View v = view();
            if (!stretched || v == null || !v.isAttachedToWindow()) return;
            if (android.os.SystemClock.uptimeMillis() - sizeChangedAt >= 150) {
                stretched = false;
                settle = true;
                v.invalidate();
            } else {
                settlePosted = true;
                v.postDelayed(this::settleLater, 160);
            }
        }

        /**
         * The glass effect for the masks as they are, in {@code color}. The glyph shader is
         * compiled once for the process: a RenderEffect takes a copy of its inputs and
         * uniforms when it is made, so the one shader serves every digit in turn.
         */
        private void effect(int[] s, int color) {
            builtColor = color;
            builtGeneration = generation;
            effectW = width;
            effectH = height;
            derived(s);
            RuntimeShader glass = ios26Shader();
            // Depths (the field's distances: lens width, rim, glow, ring) are in the masks' px;
            // the lens's bend moves the picture in the node's, the masks stretched by sx.
            float unit = density() * glassPerScreen;
            float sx = stretched ? width / (float) heldW : 1f;
            float held = clockStrokeHere();
            float st = held * sx;
            float lensA = DEPTH_BEND * FIT_LENS_A * Math.max(0f, setting(s, G_REFRACTION, 1f)) * st;
            // The node reaches the lens's bend past the view (at most its size again each way).
            margin = (int) Math.min(Math.ceil(lensA) + 2, Math.max(width, height));
            // The masks are made at heldW x heldH: stretched to the view's size meanwhile, and
            // moved by the margin into the node's own coordinates. Set before the shaders are
            // handed over: the effect keeps them as they are now.
            place.reset();
            if (stretched) place.setScale(width / (float) heldW, height / (float) heldH);
            place.postTranslate(margin, margin);
            maskShader.setLocalMatrix(place);
            sdfShader.setLocalMatrix(place);
            glass.setInputShader("mask", maskShader);
            glass.setInputBuffer("sdf", sdfShader);
            glass.setFloatUniform("range", sdfRange);
            glass.setFloatUniform("box", margin, margin, margin + width, margin + height);
            // No deeper than the field reaches: past it the outline's direction is lost.
            glass.setFloatUniform("lensH", Math.min(lensWidth(s), sdfRange));
            glass.setFloatUniform("lensA", lensA);
            glass.setFloatUniform("gain", FIT_GAIN * setting(s, G_BRIGHTNESS, 1f));
            glass.setFloatUniform("lift", setting(s, G_LIGHT, 0.294f));
            glass.setFloatUniform("sat", setting(s, G_SATURATION, 1.41f));
            float rim = setting(s, G_RIM, 1f);
            glass.setFloatUniform("rimUp", FIT_RIM_UP * rim);
            glass.setFloatUniform("rimDown", FIT_RIM_DOWN * rim);
            glass.setFloatUniform("rimAll", FIT_RIM_ALL * rim);
            glass.setFloatUniform("rimPow", FIT_RIM_POW);
            glass.setFloatUniform("rimAt", FIT_RIM_AT_DP * unit);
            glass.setFloatUniform("rimW", Math.max(0.6f, FIT_RIM_W_DP * unit));
            glass.setFloatUniform("glowUp", DEPTH_SHADE * FIT_GLOW_UP * rim);
            glass.setFloatUniform("glowDown", DEPTH_SHADE * FIT_GLOW_DOWN * rim);
            glass.setFloatUniform("glowPow", FIT_GLOW_POW);
            glass.setFloatUniform("glowL", Math.max(0.5f, FIT_GLOW_L * held));
            glass.setFloatUniform("ring", Math.min(1f, DEPTH_SHADE * FIT_RING * setting(s, G_RING, 1f)));
            glass.setFloatUniform("ringAt", FIT_RING_AT_DP * unit);
            glass.setFloatUniform("ringW", Math.max(0.7f, FIT_RING_W_DP * unit));
            int rgb = s.length > G_TINT ? s[G_TINT] : 0;
            float amt = rgb != 0 ? Math.max(0f, Math.min(1f, setting(s, G_TINT_AMOUNT, 0.6f))) : 0f;
            glass.setFloatUniform("tint", ((rgb >> 16) & 255) / 255f, ((rgb >> 8) & 255) / 255f,
                    (rgb & 255) / 255f);
            glass.setFloatUniform("tintAmt", amt);
            RenderEffect shade = RenderEffect.createRuntimeShaderEffect(glass, "content");
            // The fill kept with the effect: record() draws what this effect was made for.
            fill = frosted != null ? frostedFill : null;
            if (fill != null) {
                node.setRenderEffect(shade);
            } else {
                // No frosted copy yet: the GPU blurs the picture by the same sigma (node px).
                float sigma = frostSigma(s, clockStroke) * glassPerScreen * sx;
                float radius = Math.max(0f, (sigma - 0.5f) / 0.57735f);
                node.setRenderEffect(RenderEffect.createChainEffect(shade,
                        RenderEffect.createBlurEffect(radius, radius, Shader.TileMode.CLAMP)));
            }
            node.setPosition(-margin, -margin, width + margin, height + margin);
        }

        /** The glyph's distance field, made now from the mask when it has none yet. */
        private void derived(int[] s) {
            if (sdfShader == null) field(s);
        }

        /** The clock's stroke in this digit's glass px (its own until the clock's is known). */
        private float clockStrokeHere() {
            float c = clockStroke;
            return c > 0f ? c * glassPerScreen : stroke;
        }

        /** The lens's width (glass px): a share of the clock's stroke. */
        private float lensWidth(int[] s) {
            float share = s.length > G_LENS ? Math.max(5, Math.min(60, s[G_LENS])) / 100f
                    : FIT_LENS_H;
            return Math.max(1f, DEPTH_BAND * share * clockStrokeHere());
        }

        /**
         * The glyph's distance field, deep enough for the lens (a quarter more than its width)
         * and read through a blur that keeps it true that far (the field holds to about 2.6
         * times the blur).
         */
        private void field(int[] s) {
            float unit = density() * glassPerScreen;
            float h = lensWidth(s);
            fieldH = h;
            sdfRange = Math.max(IOS26_RANGE_DP * unit, 1.25f * h);
            float sigma = Math.max(IOS26_SDF_BLUR_DP * unit, 0.42f * h);
            sdf = GlyphSdf.build(mask, sdfRange, sigma);
            sdfShader = new BitmapShader(sdf, Shader.TileMode.CLAMP, Shader.TileMode.CLAMP);
            sdfShader.setFilterMode(BitmapShader.FILTER_MODE_LINEAR);
        }

        /** Records the picture under the digit, for where it is now on screen. */
        private boolean record() {
            Bitmap pic = picture;
            Paint frost = fill;
            View view = view();
            if (pic == null || view == null || view.getWidth() <= 0 || view.getHeight() <= 0) {
                return false;
            }
            toWindow.reset();
            view.transformMatrixToGlobal(toWindow);
            toWindow.getValues(recorded);
            if (!toWindow.invert(fromWindow)) return false;
            RecordingCanvas rc = node.beginRecording(width + 2 * margin, height + 2 * margin);
            try {
                rc.translate(margin, margin + pad);
                rc.scale(width / (float) view.getWidth(),
                        (height - 2 * pad) / (float) view.getHeight());
                rc.concat(fromWindow);
                if (frost != null) {
                    synchronized (FROSTED_TO_SCREEN) {
                        rc.concat(FROSTED_TO_SCREEN);
                    }
                    // The whole node, past the screen's edge too (the copy's edge repeated).
                    rc.drawPaint(frost);
                    return true;
                }
                synchronized (PICTURE_TO_SCREEN) {
                    rc.concat(PICTURE_TO_SCREEN);
                }
                rc.drawBitmap(pic, 0f, 0f, BITMAP_PAINT);
            } finally {
                node.endRecording();
            }
            return true;
        }

        /** Follows the digit as the lock screen animates, re-recording only the glass node. */
        @Override
        public boolean onPreDraw() {
            try {
                View v = view();
                if (v == null || !v.isAttachedToWindow()) {
                    // Gone from the window: this digit's glass goes with it.
                    ViewTreeObserver o = observer;
                    observer = null;
                    listening = false;
                    if (o != null) {
                        try {
                            o.removeOnPreDrawListener(this);
                        } catch (IllegalStateException dead) {
                            // The observer is gone too.
                        }
                    }
                    return true;
                }
                if (mask == null) return true;
                // 9.31: before every frame, the colon at the digits' middle (the digits beside
                // it may have been built after it).
                try {
                    Colon.place(v, this, settings);
                } catch (Throwable t) {
                    Colon.failed(t);
                }
                // Enlarged or shrunk on screen without a draw of its own (a parent scaled):
                // drawn again, at the resolution it needs now.
                resolution(v, sized);
                if (sized[0] != width || sized[1] + 2 * padFor(sized[1]) != height) {
                    v.invalidate();
                    return true;
                }
                if (stretched && !settlePosted
                        && android.os.SystemClock.uptimeMillis() - sizeChangedAt > 150) {
                    // The clock has kept its size for a while: masks for it, in the next draw.
                    stretched = false;
                    settle = true;
                    v.invalidate();
                }
                toWindow.reset();
                v.transformMatrixToGlobal(toWindow);
                toWindow.getValues(current);
                for (int i = 0; i < 9; i++) {
                    float limit = i == Matrix.MTRANS_X || i == Matrix.MTRANS_Y ? 0.5f : 0.002f;
                    if (Math.abs(current[i] - recorded[i]) > limit) {
                        record();
                        break;
                    }
                }
            } catch (Throwable t) {
                XLog.e("lock glass follow", t);
            }
            return true;
        }
    }

    /** Average stroke width of the glyph in {@code mask}: twice its area over its outline. */
    private static float strokeWidth(Bitmap mask) {
        int w = mask.getWidth();
        int h = mask.getHeight();
        int[] px = new int[w * h];
        mask.getPixels(px, 0, w, 0, 0, w, h);
        int area = 0;
        int outline = 0;
        for (int y = 0; y < h; y++) {
            for (int x = 0; x < w; x++) {
                int i = y * w + x;
                if ((px[i] >>> 24) < 128) continue;
                area++;
                if (x == 0 || y == 0 || x == w - 1 || y == h - 1
                        || (px[i - 1] >>> 24) < 128 || (px[i + 1] >>> 24) < 128
                        || (px[i - w] >>> 24) < 128 || (px[i + w] >>> 24) < 128) {
                    outline++;
                }
            }
        }
        // A glyph needs a few pixels; fewer is a digit drawn empty (-1).
        if (area < 8) return -1f;
        return outline == 0 ? h * 0.1f : 2f * area / outline;
    }

    private static void box(int[] a, int w, int h, int r, boolean rows, int[] out) {
        int lines = rows ? h : w;
        int len = rows ? w : h;
        int step = rows ? 1 : w;
        int div = 2 * r + 1;
        for (int line = 0; line < lines; line++) {
            int base = rows ? line * w : line;
            int sum = 0;
            for (int i = -r; i <= r; i++) sum += a[base + Math.max(0, Math.min(len - 1, i)) * step];
            for (int i = 0; i < len; i++) {
                out[i] = (sum + div / 2) / div;
                sum += a[base + Math.min(len - 1, i + r + 1) * step]
                        - a[base + Math.max(0, i - r) * step];
            }
            for (int i = 0; i < len; i++) a[base + i * step] = out[i];
        }
    }

    /**
     * 9.31: the clock's colon set as iOS sets it. On iOS 26's lock screen the colon's two dots
     * stand in the middle of the digits' height (an iPhone screenshot: the dots at 27 % and 74 %
     * of it, their middle at 50.5 %); One UI draws the colon as a digit view of its own whose
     * dots sit higher (their middle at about 31 %, the top dot level with the digits' tops). The
     * colon's view is moved down by its translation until the middle of its ink is the middle of
     * the digits' ink beside it, both read from the masks the glass is made of, on screen (One UI
     * scales the clock). The glass follows (its place is read from the view's matrix).
     */
    static final class Colon {
        /** The translation set on each colon, to give back when the glass is turned off. */
        private static final Map<View, Float> MOVED = new WeakHashMap<>();
        private static final float[] PT = new float[2];
        private static final Matrix M = new Matrix();
        private static boolean failedOnce;
        private static String logged = "";

        private Colon() {
        }

        static void failed(Throwable t) {
            if (failedOnce) return;
            failedOnce = true;
            XLog.e("lock clock colon", t);
        }

        /** Before a digit view draws: if it is a colon, moved to the digits' middle. */
        static void place(View v, Digit d, int[] s) {
            if (!(v instanceof TextView)) return;
            String text = String.valueOf(((TextView) v).getText()).trim();
            if (!separator(text)) return;
            if (s == null || s[ON] == 0) {
                restore(v);
                return;
            }
            if (Float.isNaN(d.inkTop) || !text.equals(d.inkText.trim())) return;
            float colonMid = windowY(v, (d.inkTop + d.inkBottom) / 2f);
            if (Float.isNaN(colonMid)) return;
            float sum = 0f;
            int n = 0;
            for (Map.Entry<View, Digit> e : DIGITS.entrySet()) {
                View o = e.getKey();
                Digit od = e.getValue();
                if (o == null || o == v || od == null || !o.isAttachedToWindow() || !beside(o, v)) continue;
                if (Float.isNaN(od.inkTop) || od.inkText == null) continue;
                String ot = od.inkText.trim();
                if (ot.length() != 1 || !Character.isDigit(ot.charAt(0))) continue;
                if (!(o instanceof TextView) || !ot.equals(String.valueOf(((TextView) o).getText()).trim())) continue;
                float mid = windowY(o, (od.inkTop + od.inkBottom) / 2f);
                if (Float.isNaN(mid)) continue;
                sum += mid;
                n++;
            }
            if (n == 0) return;
            float dy = sum / n - colonMid;
            if (Math.abs(dy) < 0.5f) return;
            // From the screen's px to the parent's, where the translation is: One UI scales
            // the clock's container.
            float parentScale = 1f;
            if (v.getParent() instanceof View) {
                M.reset();
                ((View) v.getParent()).transformMatrixToGlobal(M);
                float[] vals = new float[9];
                M.getValues(vals);
                parentScale = vals[Matrix.MSCALE_Y];
            }
            if (Math.abs(parentScale) < 0.01f) return;
            Float was = MOVED.get(v);
            float now = v.getTranslationY();
            if (was != null && Math.abs(now - was) > 0.5f) {
                // Moved by One UI since (an animation): leave it this frame.
                MOVED.remove(v);
                return;
            }
            float to = now + dy / parentScale;
            v.setTranslationY(to);
            MOVED.put(v, to);
            String line = "lock clock colon moved " + Math.round(to) + " px down to the digits' middle ("
                    + n + " digits)";
            if (!line.equals(logged) && MOVED.size() <= 4) {
                logged = line;
                XLog.i(line);
            }
        }

        /** The colon, or whatever One UI separates the hours from the minutes with. */
        private static boolean separator(String text) {
            return text.length() == 1 && !Character.isLetterOrDigit(text.charAt(0))
                    && !Character.isWhitespace(text.charAt(0));
        }

        static void restore(View v) {
            Float was = MOVED.remove(v);
            if (was != null && Math.abs(v.getTranslationY() - was) < 0.5f) v.setTranslationY(0f);
        }

        /** A point of the view (its px, at its middle across) on screen: its y. */
        private static float windowY(View v, float y) {
            M.reset();
            v.transformMatrixToGlobal(M);
            PT[0] = v.getWidth() / 2f;
            PT[1] = y;
            M.mapPoints(PT);
            return PT[1];
        }

        /** The same clock: the same parent, or the same grandparent (a digit pair's row). */
        private static boolean beside(View o, View v) {
            Object po = o.getParent();
            Object pv = v.getParent();
            if (po == null || pv == null) return false;
            if (po == pv) return true;
            Object gpo = po instanceof View ? ((View) po).getParent() : null;
            Object gpv = pv instanceof View ? ((View) pv).getParent() : null;
            return gpo != null && gpo == gpv;
        }
    }
}
