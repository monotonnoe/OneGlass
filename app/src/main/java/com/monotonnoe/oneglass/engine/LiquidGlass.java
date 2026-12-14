package com.monotonnoe.oneglass.engine;

import android.view.Display;
import android.app.Activity;
import android.app.Application;
import android.app.WallpaperColors;
import android.app.WallpaperManager;
import android.content.ComponentCallbacks;
import android.content.ContentValues;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.res.Configuration;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.BitmapShader;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorMatrix;
import android.graphics.ColorMatrixColorFilter;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.Outline;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Point;
import android.graphics.RecordingCanvas;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.RenderEffect;
import android.graphics.RenderNode;
import android.graphics.RuntimeShader;
import android.graphics.Shader;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.hardware.display.DisplayManager;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.os.ParcelFileDescriptor;
import android.os.SystemClock;
import android.os.Trace;
import android.util.DisplayMetrics;
import android.view.FrameMetrics;
import android.view.View;
import android.view.ViewParent;
import android.view.Window;
import android.view.animation.AnimationUtils;
import java.io.FileNotFoundException;
import java.io.InputStream;
import java.lang.ref.WeakReference;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.Locale;
import java.util.Map;
import java.util.WeakHashMap;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

final class LiquidGlass {
    static final float BLUR_STEP = 4.0f;
    static final float DEFAULT_LENS_AMOUNT = 0.46f;
    static final float DEFAULT_LENS_HEIGHT = 0.09f;
    static final float IOS_CORNER_K = 1.238f;
    static final float IOS_CORNER_N = 2.61f;
    static final float IOS_DEFAULT_BLUR = 0.01f;
    static final float IOS_ICON_CORNER = 0.256f;
    static final float IOS_ICON_LENS_AMOUNT = 0.714f;
    static final float IOS_ICON_LENS_HEIGHT = 0.166f;
    static final float IOS_ICON_LENS_K = 0.0f;
    static final float IOS_ICON_SATURATION = 1.37f;
    static final float IOS_ICON_SIGMA = 0.022f;
    static final float IOS_ICON_VEIL = 0.122f;
    static final float IOS_LENS_AMOUNT = 0.483f;
    static final float IOS_LENS_HEIGHT = 0.16f;
    static final float IOS_LENS_K = 1.73f;
    static final float IOS_LIT_POW = 4.6f;
    /**
     * The exponent of the search pill's ends, |x|^n + |y|^n = r^n. 9.28: half circles (2; the
     * fit to iOS 26's pill on the user's 1080 px reference gave 2.01), the shader's own ends.
     */
    /**
     * 9.35: the pill's ends, iOS's continuous capsule (see the shader): half circles but for a
     * shoulder that eases into the sides. Negative: the shader's capsule mode, not a superellipse.
     */
    static final float IOS_PILL_CORNER_N = -1.0f;
    static final float IOS_PILL_FACE = 0.71f;
    static final float IOS_PILL_GAIN = 0.93f;
    static final float IOS_PILL_HAIRLINE = 0.778f;
    static final float IOS_PILL_LENS_AMOUNT = 0.405f;
    static final float IOS_PILL_LENS_HEIGHT = 0.215f;
    static final float IOS_PILL_LENS_K = 1.8f;
    static final float IOS_PILL_LIFT = 0.02f;
    static final float IOS_PILL_NIGHT_OFFSET = 0.051f;
    static final float IOS_PILL_OFFSET = 0.027f;
    static final float IOS_PILL_SATURATION = 1.04f;
    static final float IOS_PILL_SIGMA = 0.043f;
    static final float IOS_PILL_WIDE = 0.25f;
    static final int IOS_VEIL_OPACITY = 38;
    static final float IOS_WIDGET_LENS_AMOUNT = 0.309f;
    static final float IOS_WIDGET_LENS_HEIGHT = 0.098f;
    static final float IOS_WIDGET_SATURATION = 1.3f;
    static final float IOS_WIDGET_SIGMA = 0.016f;
    static final float IOS_WIDGET_VEIL = 0.14f;
    private static final Map<LensKey, Lens> LENSES;
    private static final String LENS_SHADER = "uniform shader content;\nuniform float2 size;\nuniform float2 offset;\nuniform float4 cornerRadii;\nuniform float refractionHeight;\nuniform float refractionAmount;\nuniform float depthEffect;\nuniform float4 toContent;\nuniform float2 toContentT;\nuniform float4 edge;\nuniform float4 light;\nuniform float4 glow;\nuniform float4 dir;\nuniform float3 face;\nuniform float2 adapt;\nuniform float lensK;\nuniform float lensSide;\nuniform float litPow;\nuniform float2 cornerShape;\nuniform float hairPow;\nuniform float milk;\nlayout(color) uniform half4 tint;\nfloat radiusAt(float2 coord, float4 radii) {\n    if (coord.x >= 0.0) {\n        if (coord.y <= 0.0) return radii.y;\n        else return radii.z;\n    } else {\n        if (coord.y <= 0.0) return radii.x;\n        else return radii.w;\n    }\n}\nfloat sdRoundedRect(float2 coord, float2 halfSize, float radius) {\n    float2 cornerCoord = abs(coord) - (halfSize - float2(radius));\n    float outside = length(max(cornerCoord, 0.0)) - radius;\n    float inside = min(max(cornerCoord.x, cornerCoord.y), 0.0);\n    return outside + inside;\n}\nfloat2 gradSdRoundedRect(float2 coord, float2 halfSize, float radius) {\n    float2 cornerCoord = abs(coord) - (halfSize - float2(radius));\n    if (cornerCoord.x >= 0.0 || cornerCoord.y >= 0.0) {\n        return sign(coord) * normalize(max(cornerCoord, 0.0));\n    } else {\n        float gradX = step(cornerCoord.y, cornerCoord.x);\n        return sign(coord) * float2(gradX, 1.0 - gradX);\n    }\n}\nfloat circleMap(float x) {\n    if (lensK < 0.5) return 1.0 - sqrt(1.0 - x * x);\n    return 1.0 - pow(max(1.0 - pow(x, lensK), 0.0), 1.0 / lensK);\n}\nhalf4 main(float2 coord) {\n    float2 halfSize = size * 0.5;\n    float2 centeredCoord = (coord + offset) - halfSize;\n    float radius = radiusAt(coord, cornerRadii);\n    float sd = sdRoundedRect(centeredCoord, halfSize, radius);\n    if (cornerShape.x > 2.01) {\n        float cr = min(radius * cornerShape.y, min(halfSize.x, halfSize.y));\n        float2 cq = abs(centeredCoord) - (halfSize - float2(cr));\n        if (cq.x > 0.0 && cq.y > 0.0) {\n            float cn = cornerShape.x;\n            float cl = pow(pow(cq.x, cn) + pow(cq.y, cn), 1.0 / cn);\n            float cg = sqrt(pow(cq.x, 2.0 * cn - 2.0) + pow(cq.y, 2.0 * cn - 2.0))\n                    / pow(cl, cn - 1.0);\n            sd = (cl - cr) / max(cg, 0.001);\n        } else {\n            sd = max(cq.x, cq.y) - cr;\n        }\n    }\n    if (cornerShape.x < -0.5) {\n        float pr = halfSize.y;\n        float2 pa = abs(centeredCoord);\n        float ex = halfSize.x - pr;\n        float pu = pa.x > ex ? atan(pa.y, pa.x - ex) : 1.5707963 + (ex - pa.x) / pr;\n        float pb = (pu - 0.7883) / 0.2065;\n        float pd = (pu - 1.4042) / (pu < 1.4042 ? 0.1268 : 0.2774);\n        sd -= pr * (0.003078 * exp(-0.5 * pb * pb) - 0.014727 * exp(-0.5 * pd * pd));\n    }\n    float gradRadius = min(radius * 1.5, min(halfSize.x, halfSize.y));\n    float2 sdGrad = gradSdRoundedRect(centeredCoord, halfSize, gradRadius);\n    float2 toMiddle = normalize(centeredCoord + float2(0.0001, 0.0001));\n    float2 n = normalize(sdGrad + 0.5 * depthEffect * toMiddle);\n    float lit = pow(abs(dot(n, dir.xy)), litPow > 0.5 ? litPow : 4.0);\n    float side = pow(abs(n.x * dir.y - n.y * dir.x), hairPow > 0.5 ? hairPow : 4.0);\n    float dl = glow.z * side * clamp(1.0 - abs(sd - edge.z) / max(edge.w, 0.001), 0.0, 1.0);\n    if (sd > 0.5) return half4(0.0, 0.0, 0.0, half(dl));\n    float t = max(-sd, 0.0);\n    float2 p = halfSize - offset + centeredCoord / face.x;\n    float sideK = lensSide > 0.5 ? mix(1.0, lensSide, abs(sdGrad.x)) : 1.0;\n    float rh = refractionHeight * sideK;\n    if (t < rh) {\n        float d = circleMap(1.0 - t / rh) * refractionAmount * sideK;\n        p += d * normalize(sdGrad + depthEffect * toMiddle);\n    }\n    half4 c = content.eval(float2(toContent.x * p.x + toContent.y * p.y + toContentT.x, toContent.z * p.x + toContent.w * p.y + toContentT.y));\n    float ag = face.y * (1.0 + adapt.x);\n    float ao = face.z * (1.0 + adapt.x) + adapt.y;\n    c.rgb = half3(clamp(float3(c.rgb) * ag + ao * float(c.a), 0.0, float(c.a)));\n    c.rgb = mix(c.rgb, tint.rgb * c.a, tint.a);\n    float inside = clamp(0.5 - sd, 0.0, 1.0);\n    if (t > glow.w) {\n        c.rgb = mix(c.rgb, half3(c.a), half(milk));\n        return c;\n    }\n    float g = glow.x * lit * exp(-t / max(glow.y, 0.001)) * light.w;\n    c.rgb = c.a - (c.a - c.rgb) * half(1.0 - g);\n    float w = mix(light.x, 1.0, lit) * clamp(1.0 - abs(t - edge.x) / max(edge.y, 0.001), 0.0, 1.0) * light.w;\n    half3 bright = half3(clamp(float3(c.rgb) * light.y + light.z * float(c.a), 0.0, float(c.a)));\n    c.rgb = mix(c.rgb, bright, half(w));\n    c.rgb *= half(1.0 - dl);\n    c.rgb = mix(c.rgb, half3(c.a), half(milk));\n    return mix(half4(0.0, 0.0, 0.0, half(dl)), c, half(inside));\n}\n";
    static final long LOCAL_ANIMATING = Long.MIN_VALUE;
    private static final int LUM_SIDE = 48;
    private static final Map<String, Prepared> PREPARED;
    static final long RETURN_FADE_MS = 320;
    private static final long SOURCE_LIVE = Long.MIN_VALUE;
    private static Context appContext;
    static int composes;
    static int deferredPass;
    private static Class<?> drawCanvasClass;
    private static Method drawMethod;
    private static boolean drawReported;
    private static int frameCount;
    private static Handler frameHandler;
    private static int frameStamp;
    private static int framesLate;
    private static int generation;
    private static boolean hardwareReported;
    static float iconCorner;
    static float iconMin;
    private static boolean installed;
    static int lensCompiles;
    static int lightTakenPass;
    private static volatile long loadedFingerprint;
    private static Handler mainHandler;
    static volatile int mapGeneration;
    private static int nextParity;
    private static BitmapShader noContent;
    private static int pictureGeneration;
    static int records;
    private static int recordsAtSyncStart;
    static int relights;
    static volatile long resumedAt;
    private static int screenHeight;
    private static int screenWidth;
    static int scrollSyncs;
    private static long statsSince;
    private static boolean stillFramePending;
    private static long syncNanos;
    private static int syncs;
    private static int tone;
    private static Bitmap toneOf;
    static int visited;
    private static volatile Bitmap wallpaper;
    private static float wallpaperScale;
    private static WeakReference<Window> watched;
    private static int zoomComposes;
    private static float zoomCx;
    private static float zoomCy;
    private static int zoomFrame;
    private static long zoomFrameTime;
    static volatile int zoomGeneration;
    private static int zoomHold;
    private static boolean zoomLastPass;
    private static long zoomNanos;
    private static int zoomRecords;
    private static long zoomReportedAt;
    private static int zoomSyncs;
    static boolean zoomThisFrame;
    private static int zoomVisited;
    private static final Map<Bitmap, BitmapShader> CONTENT_SHADERS = new HashMap();
    private static final LensKey LOOKUP = new LensKey();
    private static final Map<String, RenderEffect> EFFECTS = new HashMap();
    private static final Map<View, String> WAITING = new WeakHashMap();
    private static final ExecutorService PREPARE = Executors.newSingleThreadExecutor();
    private static final ExecutorService REPORTS = Executors.newSingleThreadExecutor();
    private static final Paint BITMAP_PAINT = new Paint(2);
    private static final Matrix WALLPAPER_TO_SCREEN = new Matrix();
    static final float IOS_LIFT_OF_VEIL = 0.5f;
    private static float xOffset = IOS_LIFT_OF_VEIL;
    private static float yOffset = IOS_LIFT_OF_VEIL;
    private static String loadStatus = "";
    private static volatile String loadedStatus = "";
    private static final float[] DIRV = new float[2];
    private static final float[] MAP_NOW = new float[9];
    private static final float[] MAP_LAST = new float[9];
    private static final ExecutorService LOADS = Executors.newSingleThreadExecutor();
    private static final long SOURCE_UNKNOWN = Long.MAX_VALUE;
    private static long loadedSource = SOURCE_UNKNOWN;
    static final float DEPTH = 1.0f;
    private static float zoom = DEPTH;
    private static final Map<Bitmap, Lum> LUMS = Collections.synchronizedMap(new WeakHashMap());
    static final float[] ADAPT = new float[2];
    private static int verifyLeft = 80;
    private static boolean anchoredOk = true;
    private static final Matrix VERIFY = new Matrix();
    private static final float[] VA = new float[9];
    private static final float[] VB = new float[9];
    private static final long[] FRAME_TIMES = new long[600];
    private static final float[] A9 = new float[9];
    private static final Map<View, Anchor> ANCHORS = new WeakHashMap();
    private static final ArrayList<View> CHAIN = new ArrayList<>();
    static final float IOS_LENS_SIDE_POWER = (float) (Math.log(1.055d) / Math.log(3.5591397849462365d));

    static /* synthetic */ int access$608() {
        int i = nextParity;
        nextParity = i + 1;
        return i;
    }

    static {
        float f = 0.75f;
        boolean z = true;
        LENSES = new LinkedHashMap<LensKey, Lens>(16, f, z) { // from class: com.monotonnoe.oneglass.engine.LiquidGlass.1
            @Override // java.util.LinkedHashMap
            protected boolean removeEldestEntry(Map.Entry<LensKey, Lens> entry) {
                return size() > 32;
            }
        };
        PREPARED = new LinkedHashMap<String, Prepared>(8, f, z) { // from class: com.monotonnoe.oneglass.engine.LiquidGlass.2
            @Override // java.util.LinkedHashMap
            protected boolean removeEldestEntry(Map.Entry<String, Prepared> entry) {
                if (size() <= 10) {
                    return false;
                }
                Prepared value = entry.getValue();
                if (value != null) {
                    LiquidGlass.CONTENT_SHADERS.remove(value.bitmap);
                    for (Lens lens : LiquidGlass.LENSES.values()) {
                        if (lens.content == value.bitmap) {
                            LiquidGlass.dropContent(lens);
                        }
                    }
                }
                return true;
            }
        };
    }

    private static final class LensKey {
        final float[] v;

        private LensKey() {
            this.v = new float[22];
        }

        public boolean equals(Object o) {
            return o instanceof LensKey && java.util.Arrays.equals(((LensKey) o).v, v);
        }

        public int hashCode() {
            return java.util.Arrays.hashCode(v);
        }

        LensKey copy() {
            LensKey k = new LensKey();
            System.arraycopy(v, 0, k.v, 0, v.length);
            return k;
        }
    }

    private static final class Lens {
        Bitmap content;
        final float[] geo;
        final RuntimeShader s;
        int tint;
        boolean tintSet;

        private Lens() {
            this.s = new RuntimeShader(LiquidGlass.LENS_SHADER);
            this.geo = new float[]{Float.NaN, Float.NaN, Float.NaN, Float.NaN, Float.NaN, Float.NaN, 0.0f, LiquidGlass.DEPTH, LiquidGlass.DEPTH, LiquidGlass.DEPTH, 0.0f, 0.0f, 0.0f};
        }
    }

    public static Lens lensFor(LensKey lensKey) {
        Lens lens = LENSES.get(lensKey);
        if (lens == null) {
            Lens lens2 = new Lens();
            lensCompiles++;
            RuntimeShader runtimeShader = lens2.s;
            float[] fArr = lensKey.v;
            runtimeShader.setFloatUniform("offset", 0.0f, 0.0f);
            runtimeShader.setFloatUniform("depthEffect", fArr[0]);
            runtimeShader.setFloatUniform("edge", fArr[1], fArr[2], fArr[3], fArr[4]);
            runtimeShader.setFloatUniform("light", fArr[5], fArr[6], fArr[7], fArr[8]);
            runtimeShader.setFloatUniform("glow", fArr[9], fArr[10], fArr[11], fArr[12]);
            runtimeShader.setFloatUniform("face", fArr[13] > 0.0f ? fArr[13] : 1.0f, fArr[14], fArr[15]);
            runtimeShader.setFloatUniform("lensK", fArr[16]);
            runtimeShader.setFloatUniform("lensSide", fArr[17]);
            runtimeShader.setFloatUniform("litPow", fArr[18]);
            runtimeShader.setFloatUniform("cornerShape", fArr[19], fArr[20]);
            runtimeShader.setFloatUniform("hairPow", fArr[21]);
            runtimeShader.setFloatUniform("milk", 0.0f);
            runtimeShader.setFloatUniform("dir", 0.0f, DEPTH, DEPTH, DEPTH);
            LENSES.put(lensKey.copy(), lens2);
            return lens2;
        }
        return lens;
    }

    private static void dropContent(Lens l) {
        if (noContent == null) {
            noContent = new BitmapShader(Bitmap.createBitmap(1, 1, Bitmap.Config.ARGB_8888),
                    Shader.TileMode.CLAMP, Shader.TileMode.CLAMP);
        }
        l.s.setInputShader("content", noContent);
        l.content = null;
    }

    private static BitmapShader contentShader(Bitmap b) {
        BitmapShader sh = CONTENT_SHADERS.get(b);
        if (sh == null) {
            sh = new BitmapShader(b, Shader.TileMode.CLAMP, Shader.TileMode.CLAMP);
            sh.setFilterMode(BitmapShader.FILTER_MODE_LINEAR);
            CONTENT_SHADERS.put(b, sh);
        }
        return sh;
    }

    public static String keyOf(float f, float f2) {
        if (f < 0.0f) {
            return "g" + Math.round((-f) * BLUR_STEP) + "s" + Math.round(f2 * 100.0f);
        }
        return Math.max(0, Math.round(f / BLUR_STEP)) + "s" + Math.round(f2 * 100.0f);
    }

    private static void invalidateWaiting(String key) {
        java.util.Iterator<Map.Entry<View, String>> it = WAITING.entrySet().iterator();
        while (it.hasNext()) {
            Map.Entry<View, String> e = it.next();
            if (!key.equals(e.getValue())) continue;
            View v = e.getKey();
            it.remove();
            if (v != null) v.invalidate();
        }
    }

    static synchronized int wallpaperTone() {
        Bitmap w = wallpaper;
        if (w == null) return 0xFF8E9BB0;
        if (w == toneOf) return tone;
        try {
            Bitmap b = w.getConfig() == Bitmap.Config.HARDWARE
                    ? w.copy(Bitmap.Config.ARGB_8888, false) : w;
            Bitmap small = Bitmap.createScaledBitmap(b, 8, 8, true);
            long r = 0;
            long g = 0;
            long bl = 0;
            for (int y = 0; y < 8; y++) {
                for (int x = 0; x < 8; x++) {
                    int c = small.getPixel(x, y);
                    r += (c >> 16) & 0xFF;
                    g += (c >> 8) & 0xFF;
                    bl += c & 0xFF;
                }
            }
            float[] hsv = new float[3];
            android.graphics.Color.RGBToHSV((int) (r / 64), (int) (g / 64), (int) (bl / 64), hsv);
            hsv[1] = Math.max(hsv[1], 0.45f);
            hsv[2] = 0.72f;
            tone = android.graphics.Color.HSVToColor(hsv);
        } catch (Throwable t) {
            tone = 0xFF8E9BB0;
        }
        toneOf = w;
        return tone;
    }

    private LiquidGlass() {
    }

    static boolean available() {
        return wallpaper != null;
    }

    static Bitmap picture() {
        return wallpaper;
    }

    private static void watchHome(android.app.Application app) {
        app.registerActivityLifecycleCallbacks(new android.app.Application.ActivityLifecycleCallbacks() {
            @Override
            public void onActivityResumed(android.app.Activity a) {
                resumedAt = android.os.SystemClock.uptimeMillis();
                if (GlassLight.isHome(a)) NavHandle.send(a.getApplicationContext(), true);
                try {
                    if (GlassLight.isHome(a)) GalleryLook.onHomeResumed();
                } catch (Throwable t) {
                    XLog.e("gallery look resume", t);
                }
                try {
                    GlassLight.onResumed(a);
                } catch (Throwable t) {
                    XLog.e("rim light resume", t);
                }
            }

            @Override
            public void onActivityPaused(android.app.Activity a) {
                if (GlassLight.isHome(a)) NavHandle.send(a.getApplicationContext(), false);
                try {
                    if (GlassLight.isHome(a)) GalleryLook.onHomePaused();
                } catch (Throwable t) {
                    XLog.e("gallery look pause", t);
                }
                try {
                    GlassLight.onPaused(a);
                } catch (Throwable t) {
                    XLog.e("rim light pause", t);
                }
            }

            @Override
            public void onActivityCreated(android.app.Activity a, android.os.Bundle b) {
            }

            @Override
            public void onActivityStarted(android.app.Activity a) {
            }

            @Override
            public void onActivityStopped(android.app.Activity a) {
            }

            @Override
            public void onActivitySaveInstanceState(android.app.Activity a, android.os.Bundle b) {
            }

            @Override
            public void onActivityDestroyed(android.app.Activity a) {
                try {
                    GlassLight.onDestroyed(a);
                } catch (Throwable t) {
                    XLog.e("rim light destroyed", t);
                }
            }
        });
    }

    static void install(Context app) {
        if (installed) return;
        installed = true;
        Handler main = new Handler(Looper.getMainLooper());
        appContext = app;
        mainHandler = main;
        if (app instanceof android.app.Application) {
            try {
                watchHome((android.app.Application) app);
            } catch (Throwable t) {
                XLog.e("home watcher", t);
            }
        }
        try {
            watchTheme(app);
        } catch (Throwable t) {
            XLog.e("theme watcher", t);
        }
        try {
            GlassLight.install(app);
        } catch (Throwable t) {
            XLog.e("rim light", t);
        }
        try {
            WallpaperManager wm = WallpaperManager.getInstance(app);
            wm.addOnColorsChangedListener((colors, which) -> {
                if ((which & WallpaperManager.FLAG_SYSTEM) != 0) load(app, main, false);
            }, main);
        } catch (Throwable t) {
            XLog.e("wallpaper listener", t);
        }
        load(app, main, true);
    }

    private static void watchTheme(Context context) {
        final int[] iArr = {context.getResources().getConfiguration().uiMode & LUM_SIDE};
        context.registerComponentCallbacks(new ComponentCallbacks() { // from class: com.monotonnoe.oneglass.engine.LiquidGlass.4
            @Override // android.content.ComponentCallbacks
            public void onConfigurationChanged(Configuration configuration) {
                int i = configuration.uiMode & LiquidGlass.LUM_SIDE;
                if (i != iArr[0]) {
                    iArr[0] = i;
                    XLog.i("theme switched: glass drawn again");
                    IconBlur.redrawAll();
                    CellGlass.invalidateAll();
                    SearchGlass.invalidateAll();
                    FolderGlass.invalidateAll();
                }
            }

            @Override // android.content.ComponentCallbacks
            public void onLowMemory() {
            }
        });
    }

    static void reload() {
        if (appContext != null) load(appContext, mainHandler, true);
    }

    private static long fingerprint(Bitmap b) {
        if (b == null) return 0L;
        int w = b.getWidth();
        int h = b.getHeight();
        long f = 31L * w + h;
        for (int y = 0; y < 16; y++) {
            for (int x = 0; x < 16; x++) {
                f = f * 1000003L + b.getPixel(x * (w - 1) / 15, y * (h - 1) / 15);
            }
        }
        return f == 0L ? 1L : f;
    }

    static void onWallpaperOffsets(float f, float f2) {
        float f3 = IOS_LIFT_OF_VEIL;
        if (f != xOffset || f2 != yOffset) {
            if (Float.isNaN(f)) {
                f = 0.5f;
            }
            xOffset = f;
            if (!Float.isNaN(f2)) {
                f3 = f2;
            }
            yOffset = f3;
            Bitmap bitmap = wallpaper;
            if (bitmap != null) {
                synchronized (WALLPAPER_TO_SCREEN) {
                    mapWallpaper(bitmap);
                    WALLPAPER_TO_SCREEN.getValues(MAP_NOW);
                }
                boolean z = true;
                for (int i = 0; i < 9 && z; i++) {
                    z = Math.abs(MAP_NOW[i] - MAP_LAST[i]) < IOS_DEFAULT_BLUR;
                }
                if (!z) {
                    System.arraycopy(MAP_NOW, 0, MAP_LAST, 0, 9);
                    mapGeneration++;
                    IconBlur.onWallpaperMoved();
                }
            }
        }
    }

    private static void load(Context app, Handler main, boolean force) {
        LOADS.execute(() -> {
            Bitmap scaled = null;
            String status;
            boolean missing = false;
            try {
                WallpaperManager wm = WallpaperManager.getInstance(app);
                StringBuilder why = new StringBuilder();
                boolean live = wm.getWallpaperInfo() != null;
                long source = SOURCE_UNKNOWN;
                try {
                    source = live ? SOURCE_LIVE : wm.getWallpaperId(WallpaperManager.FLAG_SYSTEM);
                } catch (Throwable ignored) {
                }
                if (!force && source != SOURCE_UNKNOWN && source == loadedSource
                        && wallpaper != null) {
                    return;
                }
                loadedSource = source;
                Bitmap full = live ? null : wallpaperBitmap(wm, why);
                if (full != null) {
                    status = "on: refracting the wallpaper";
                    scaled = downscale(app, full);
                    full = null;
                    // getDrawable()/getBitmap() keep their full-size decode in
                    // WallpaperManager's process-wide cache for as long as this wallpaper
                    // is set; the glass keeps only the scaled copy.
                    try {
                        wm.forgetLoadedWallpaper();
                    } catch (Throwable ignored) {
                    }
                } else {
                    String cause = live ? "the wallpaper is live"
                            : "the wallpaper cannot be read (" + why + ")";
                    PictureRead read = picture(app);
                    missing = read.providerMissing;
                    full = read.bitmap;
                    status = full != null ? "on: refracting your picture, as " + cause
                            : missing ? "off, plain blur: " + cause
                                    + ", waiting for the module (the user is not unlocked yet)"
                            : "off, plain blur: " + cause + " and no picture is chosen";
                    if (full != null) {
                        scaled = downscale(app, full);
                        // Decoded here only: its pixels are in the scaled copy now.
                        if (scaled != full) full.recycle();
                    }
                }
            } catch (Throwable t) {
                XLog.e("wallpaper unavailable, liquid glass falls back to the blur", t);
                status = "off, plain blur: " + t;
            }
            long fp = fingerprint(scaled);
            if (!force && fp == loadedFingerprint && status.equals(loadedStatus)) {
                XLog.i("liquid glass: the same picture as before, nothing to do");
                return;
            }
            loadedFingerprint = fp;
            loadedStatus = status;
            XLog.i("liquid glass " + status);
            String loaded = status;
            main.post(() -> {
                loadStatus = loaded;
                drawReported = false;
            });
            // Nothing to tell while the module's provider cannot be reached: the report
            // would only fail. The load after the unlock reports.
            if (!missing) report(app, status);
            // The icons' copy made here, before the picture is handed to the glass, so the
            // first frame is drawn over it, not over the raw picture for a few hundred ms.
            Prepared first = null;
            String firstKey = null;
            if (scaled != null) {
                try {
                    float sc = Math.max(screenWidth / (float) scaled.getWidth(),
                            screenHeight / (float) scaled.getHeight());
                    float min = iconMin > 0f ? iconMin
                            : 60f * app.getResources().getDisplayMetrics().density;
                    float radius = Config.glassBlur * min;
                    float saturation = Config.glassSaturation;
                    firstKey = keyOf(radius, saturation);
                    int bucket = Math.max(0, Math.round(radius / BLUR_STEP));
                    first = prepare(scaled, bucket * BLUR_STEP / sc,
                            Math.round(saturation * 100f) / 100f);
                } catch (Throwable t) {
                    XLog.e("glass copy", t);
                    first = null;
                }
            }
            Bitmap result = scaled;
            Prepared firstCopy = first;
            String firstCopyKey = firstKey;
            main.post(() -> {
                wallpaper = result;
                clearEffects();
                LockLink.send(true);
                if (result != null) {
                    if (firstCopy != null) PREPARED.put(firstCopyKey, firstCopy);
                    synchronized (WALLPAPER_TO_SCREEN) {
                        mapWallpaper(result);
                        WALLPAPER_TO_SCREEN.getValues(MAP_LAST);
                    }
                    mapGeneration++;
                    // The icons' copy: ready now (made above), or made now if the settings
                    // changed meanwhile (an icon is about 60 dp until one has been measured).
                    float min = iconMin > 0f ? iconMin
                            : 60f * app.getResources().getDisplayMetrics().density;
                    prepared(Config.glassBlur * min, Config.glassSaturation);
                    XLog.i("wallpaper " + result.getWidth() + "x" + result.getHeight()
                            + " for liquid glass");
                }
                IconBlur.onSettingsChanged();
                SearchGlass.invalidateAll();
                // Widgets and folder icons draw their glass in the cell layouts: drawn again
                // too, or they keep the old wallpaper's copy.
                CellGlass.invalidateAll();
                FolderGlass.invalidateAll();
                GlassLight.reconsider("picture");
            });
        });
    }

    static void retry() {
        if (appContext != null) load(appContext, mainHandler, false);
    }

    static final class PictureRead {
        final Bitmap bitmap;
        final boolean providerMissing;

        PictureRead(Bitmap bitmap, boolean z) {
            this.bitmap = bitmap;
            this.providerMissing = z;
        }
    }

    private static PictureRead picture(Context app) {
        try {
            BitmapFactory.Options o = new BitmapFactory.Options();
            o.inJustDecodeBounds = true;
            try (InputStream in = app.getContentResolver().openInputStream(Settings.PICTURE_URI)) {
                if (in == null) return new PictureRead(null, false);
                BitmapFactory.decodeStream(in, null, o);
            }
            int sample = 1;
            if (o.outWidth > 0 && o.outHeight > 0) {
                screenSize(app);
                float cover = Math.max(screenWidth / (float) o.outWidth,
                        screenHeight / (float) o.outHeight);
                float keep = Math.min(1f, cover * 0.5f);
                while (sample * 2 <= 1f / keep) sample *= 2;
            }
            BitmapFactory.Options d = new BitmapFactory.Options();
            d.inSampleSize = sample;
            try (InputStream in = app.getContentResolver().openInputStream(Settings.PICTURE_URI)) {
                return new PictureRead(in == null ? null : BitmapFactory.decodeStream(in, null, d),
                        false);
            }
        } catch (FileNotFoundException e) {
            // "No content provider": the module's provider is not there before the user
            // unlock; any other message: no picture is chosen.
            String m = String.valueOf(e.getMessage());
            return new PictureRead(null, m.startsWith("No content provider"));
        } catch (Throwable t) {
            XLog.e("picture for live wallpapers", t);
            return new PictureRead(null, false);
        }
    }

    static void onDrawn(Context ctx) {
        if (drawReported) return;
        drawReported = true;
        report(ctx, loadStatus + "; icons drawn with the glass");
    }

    static void onDrawFailed(Context ctx, String reason) {
        if (drawReported) return;
        drawReported = true;
        XLog.i("liquid glass not drawn: " + reason);
        report(ctx, loadStatus + "; BUT icons are not drawn with it: " + reason);
    }

    static void report(Context app, String status) {
        // One thread, in order: a later report must never be overtaken by an earlier one.
        REPORTS.execute(() -> {
            try {
                ContentValues v = new ContentValues();
                v.put(Settings.KEY_STATUS, "[" + Config.VERSION + "] " + status);
                app.getContentResolver().update(Settings.URI, v, null, null);
            } catch (Throwable t) {
                XLog.e("status report", t);
            }
        });
    }

    private static Bitmap wallpaperBitmap(WallpaperManager wm, StringBuilder why) {
        try {
            Drawable d = wm.getDrawable();
            if (d instanceof BitmapDrawable && ((BitmapDrawable) d).getBitmap() != null) {
                return ((BitmapDrawable) d).getBitmap();
            }
            why.append("getDrawable: ").append(d == null ? "null" : d.getClass().getSimpleName());
        } catch (Throwable t) {
            why.append("getDrawable: ").append(t.getClass().getSimpleName());
        }
        try (ParcelFileDescriptor pfd = wm.getWallpaperFile(WallpaperManager.FLAG_SYSTEM)) {
            if (pfd != null) {
                Bitmap b = BitmapFactory.decodeFileDescriptor(pfd.getFileDescriptor());
                if (b != null) return b;
            }
            why.append("; getWallpaperFile: ").append(pfd == null ? "null" : "undecodable");
        } catch (Throwable t) {
            why.append("; getWallpaperFile: ").append(t.getClass().getSimpleName());
        }
        try {
            Method m = WallpaperManager.class.getDeclaredMethod("getBitmap");
            m.setAccessible(true);
            Bitmap b = (Bitmap) m.invoke(wm);
            if (b != null) return b;
            why.append("; getBitmap: null");
        } catch (Throwable t) {
            Throwable c = t.getCause() != null ? t.getCause() : t;
            why.append("; getBitmap: ").append(c.getClass().getSimpleName());
        }
        return null;
    }

    private static void screenSize(Context app) {
        Point screen = new Point();
        app.getSystemService(DisplayManager.class).getDisplay(Display.DEFAULT_DISPLAY)
                .getRealSize(screen);
        screenWidth = Math.min(screen.x, screen.y);
        screenHeight = Math.max(screen.x, screen.y);
    }

    private static Bitmap downscale(Context context, Bitmap bitmap) {
        screenSize(context);
        float min = Math.min(DEPTH, Math.max(screenWidth / (float) bitmap.getWidth(), screenHeight / (float) bitmap.getHeight()) * IOS_LIFT_OF_VEIL);
        return Bitmap.createScaledBitmap(bitmap.getConfig() == Bitmap.Config.HARDWARE ? bitmap.copy(Bitmap.Config.ARGB_8888, false) : bitmap, Math.max(1, Math.round(bitmap.getWidth() * min)), Math.max(1, Math.round(min * bitmap.getHeight())), true);
    }

    private static void mapWallpaper(Bitmap w) {
        float s = Math.max(screenWidth / (float) w.getWidth(),
                screenHeight / (float) w.getHeight());
        float dx = (screenWidth - w.getWidth() * s) * xOffset;
        float dy = (screenHeight - w.getHeight() * s) * yOffset;
        WALLPAPER_TO_SCREEN.setScale(s, s);
        wallpaperScale = s;
        WALLPAPER_TO_SCREEN.postTranslate(dx, dy);
        // One UI's zoom of the wallpaper's surface as an app opens or closes (see
        // onWallpaperZoom). The blur radius (wallpaperScale) stays: the copies keep theirs.
        if (zoom != 1f) WALLPAPER_TO_SCREEN.postScale(zoom, zoom, zoomCx, zoomCy);
    }

    public static void onWallpaperZoom(float f, float f2, float f3) {
        if (f <= DEPTH) {
            f = 1.0f;
        }
        Bitmap bitmap = wallpaper;
        synchronized (WALLPAPER_TO_SCREEN) {
            if (f == zoom) {
                return;
            }
            if (f == DEPTH || zoom == DEPTH || Math.abs(f - zoom) * Math.max(Math.abs(f2), Math.abs(f3)) >= IOS_LIFT_OF_VEIL) {
                zoom = f;
                if (f != DEPTH) {
                    zoomCx = f2;
                    zoomCy = f3;
                }
                if (bitmap != null) {
                    mapWallpaper(bitmap);
                    WALLPAPER_TO_SCREEN.getValues(MAP_LAST);
                    boolean z = f == DEPTH;
                    if (z) {
                        mapGeneration++;
                    } else {
                        zoomGeneration++;
                    }
                    IconBlur.onWallpaperMoved();
                }
            }
        }
    }

    static void clearEffects() {
        EFFECTS.clear();
        for (Lens l : LENSES.values()) dropContent(l);
        LENSES.clear();
        PREPARED.clear();
        WAITING.clear();
        CONTENT_SHADERS.clear();
        generation++;
        pictureGeneration++;
    }

    static void clearTuning() {
        EFFECTS.clear();
        generation++;
    }

    public static Prepared prepared(float f, float f2) {
        Bitmap bitmap = wallpaper;
        if (bitmap == null || wallpaperScale <= 0.0f) {
            return null;
        }
        int max = Math.max(0, Math.round(f / BLUR_STEP));
        int round = Math.round(100.0f * f2);
        String keyOf = keyOf(f, f2);
        if (PREPARED.containsKey(keyOf)) {
            return PREPARED.get(keyOf);
        }
        PREPARED.put(keyOf, null);
        PREPARE.execute(LiquidGlass$$Lambda$4.lambdaFactory$(bitmap, (max * BLUR_STEP) / wallpaperScale, round, f < 0.0f ? (Math.round((-f) * BLUR_STEP) / BLUR_STEP) / wallpaperScale : -1.0f, pictureGeneration, keyOf));
        return null;
    }

    static /* synthetic */ void lam$prepared$6(Bitmap bitmap, float f, int i, float f2, int i2, String str) {
        try {
            mainHandler.post(LiquidGlass$$Lambda$7.lambdaFactory$(i2, bitmap, str, prepare(bitmap, f, i / 100.0f, f2)));
        } catch (Throwable th) {
            XLog.e("glass copy", th);
        }
    }

    static /* synthetic */ void lam$prepared$5(int i, Bitmap bitmap, String str, Prepared prepared) {
        if (i == pictureGeneration && wallpaper == bitmap) {
            PREPARED.put(str, prepared);
            invalidateWaiting(str);
        }
    }

    private static Prepared nearestPrepared(float saturation) {
        String sat = "s" + Math.round(saturation * 100f);
        Prepared any = null;
        for (Map.Entry<String, Prepared> e : PREPARED.entrySet()) {
            Prepared p = e.getValue();
            if (p == null) continue;
            if (e.getKey().endsWith(sat)) return p;
            if (any == null) any = p;
        }
        return any;
    }

    static final class Lum {
        int[] c;
        final int h;
        final float[] l;
        final float sx;
        final float sy;
        final int w;

        Lum(float[] fArr, int i, int i2, float f, float f2) {
            this.l = fArr;
            this.w = i;
            this.h = i2;
            this.sx = f;
            this.sy = f2;
        }

        float at(float f, float f2) {
            return this.l[Math.max(0, Math.min(this.w - 1, (int) (this.sx * f))) + (Math.max(0, Math.min(this.h - 1, (int) (this.sy * f2))) * this.w)];
        }
    }

    private static Lum lumOf(Bitmap bitmap) {
        int width = bitmap.getWidth();
        int height = bitmap.getHeight();
        if (width <= 0 || height <= 0) {
            return null;
        }
        float min = Math.min(DEPTH, 48.0f / Math.max(width, height));
        int max = Math.max(1, Math.round(width * min));
        int max2 = Math.max(1, Math.round(min * height));
        Bitmap createScaledBitmap = (max == width && max2 == height) ? bitmap : Bitmap.createScaledBitmap(bitmap, max, max2, true);
        int[] iArr = new int[max * max2];
        createScaledBitmap.getPixels(iArr, 0, max, 0, 0, max, max2);
        if (createScaledBitmap != bitmap) {
            createScaledBitmap.recycle();
        }
        float[] fArr = new float[iArr.length];
        for (int i = 0; i < iArr.length; i++) {
            int i2 = iArr[i];
            fArr[i] = (((i2 & 255) * 0.0722f) + ((0.2126f * ((i2 >> 16) & 255)) + (0.7152f * ((i2 >> 8) & 255)))) / 255.0f;
        }
        Lum lum = new Lum(fArr, max, max2, max / width, max2 / height);
        lum.c = iArr;
        return lum;
    }

    static int colorUnder(Bitmap bitmap, float[] fArr, float f, float f2) {
        Lum lum = bitmap != null ? LUMS.get(bitmap) : null;
        if (lum == null || lum.c == null || f <= 0.0f || f2 <= 0.0f) {
            return 0;
        }
        int i = 0;
        int i2 = 0;
        int i3 = 0;
        int i4 = 0;
        while (true) {
            int i5 = i4;
            if (i5 < 4) {
                float f3 = ((i5 + IOS_LIFT_OF_VEIL) * f2) / BLUR_STEP;
                for (int i6 = 0; i6 < 6; i6++) {
                    float f4 = ((i6 + IOS_LIFT_OF_VEIL) * f) / 6.0f;
                    int i7 = lum.c[(Math.max(0, Math.min(lum.h - 1, (int) (((f4 * fArr[3]) + (fArr[4] * f3) + fArr[5]) * lum.sy))) * lum.w) + Math.max(0, Math.min(lum.w - 1, (int) (((fArr[0] * f4) + (fArr[1] * f3) + fArr[2]) * lum.sx)))];
                    i += (i7 >> 16) & 255;
                    i2 += (i7 >> 8) & 255;
                    i3 += i7 & 255;
                }
                i4 = i5 + 1;
            } else {
                return (-16777216) | ((i / 24) << 16) | ((i2 / 24) << 8) | (i3 / 24);
            }
        }
    }

    static float[] adaptFor(float f, float f2) {
        if (f2 <= 0.0f || Float.isNaN(f)) {
            ADAPT[0] = 0.0f;
            ADAPT[1] = 0.0f;
            return ADAPT;
        }
        float max = Math.max(-1.0f, Math.min(DEPTH, (2.0f * f) - DEPTH));
        float signum = Math.signum(max) * max * max;
        float f3 = signum > 0.0f ? (-0.3f) * signum : (-0.1f) * (-signum);
        float f4 = signum > 0.0f ? DEPTH - (IOS_LIFT_OF_VEIL * signum) : 1.0f;
        ADAPT[0] = (f4 - DEPTH) * f2;
        ADAPT[1] = ((IOS_LIFT_OF_VEIL - (f4 * IOS_LIFT_OF_VEIL)) + f3) * f2;
        return ADAPT;
    }

    static float lumUnder(Bitmap bitmap, float[] fArr, float f, float f2) {
        float f3 = 0.0f;
        Lum lum = bitmap != null ? LUMS.get(bitmap) : null;
        if (lum == null || f <= 0.0f || f2 <= 0.0f) {
            return Float.NaN;
        }
        for (int i = 0; i < 4; i++) {
            float f4 = ((i + IOS_LIFT_OF_VEIL) * f2) / BLUR_STEP;
            for (int i2 = 0; i2 < 4; i2++) {
                float f5 = ((i2 + IOS_LIFT_OF_VEIL) * f) / BLUR_STEP;
                f3 += lum.at((fArr[0] * f5) + (fArr[1] * f4) + fArr[2], (f5 * fArr[3]) + (fArr[4] * f4) + fArr[5]);
            }
        }
        return f3 / 16.0f;
    }

    static final class Prepared {
        final Bitmap bitmap;
        final float scaleX;
        final float scaleY;

        Prepared(Bitmap bitmap, Bitmap bitmap2) {
            this.bitmap = bitmap;
            this.scaleX = bitmap2.getWidth() / (float) bitmap.getWidth();
            this.scaleY = bitmap2.getHeight() / (float) bitmap.getHeight();
        }
    }

    private static Prepared prepare(Bitmap bitmap, float f, float f2) {
        return prepare(bitmap, f, f2, -1.0f);
    }

    private static Prepared prepare(Bitmap bitmap, float f, float f2, float f3) {
        int i;
        int i2;
        Lum lum;
        float f4 = f3 >= 0.0f ? f3 : f > 0.0f ? (0.57735f * f) + IOS_LIFT_OF_VEIL : 0.0f;
        int max = Math.max(1, Math.round(f4 / 2.5f));
        int max2 = Math.max(1, bitmap.getWidth() / max);
        int max3 = Math.max(1, bitmap.getHeight() / max);
        Bitmap createBitmap = Bitmap.createBitmap(max2, max3, Bitmap.Config.ARGB_8888);
        Paint paint = new Paint(2);
        paint.setColorFilter(saturation(f2));
        new Canvas(createBitmap).drawBitmap(bitmap, (Rect) null, new Rect(0, 0, max2, max3), paint);
        int round = Math.round(f4 / max);
        if (f3 < 0.0f) {
            i = 3;
            i2 = round;
        } else {
            float f5 = f4 / max;
            int i3 = 0;
            int i4 = 1;
            float f6 = f5;
            int i5 = 3;
            while (i4 <= 4) {
                int i6 = 2;
                float f7 = f6;
                int i7 = i5;
                while (i6 <= 6) {
                    float abs = Math.abs(((float) Math.sqrt(((i6 * i4) * (i4 + 1)) / 3.0f)) - f5);
                    if (abs < f7) {
                        i7 = i6;
                        i3 = i4;
                    } else {
                        abs = f7;
                    }
                    i6++;
                    f7 = abs;
                }
                i4++;
                f6 = f7;
                i5 = i7;
            }
            i = i5;
            i2 = i3;
        }
        if (i2 > 0) {
            int[] iArr = new int[max2 * max3];
            createBitmap.getPixels(iArr, 0, max2, 0, 0, max2, max3);
            for (int i8 = 0; i8 < i; i8++) {
                boxBlur(iArr, max2, max3, i2, true);
                boxBlur(iArr, max2, max3, i2, false);
            }
            createBitmap.setPixels(iArr, 0, max2, 0, 0, max2, max3);
        }
        Bitmap bitmap2 = null;
        try {
            bitmap2 = createBitmap.copy(Bitmap.Config.HARDWARE, false);
        } catch (Throwable th) {
            if (!hardwareReported) {
                XLog.e("glass copy stays in software", th);
            }
        }
        if (!hardwareReported) {
            hardwareReported = true;
            XLog.i("glass copies as " + (bitmap2 != null ? "hardware" : "software") + " bitmaps");
        }
        try {
            lum = lumOf(createBitmap);
        } catch (Throwable th2) {
            XLog.e("glass copy light", th2);
            lum = null;
        }
        if (bitmap2 != null) {
            Prepared prepared = new Prepared(bitmap2, bitmap);
            if (lum != null) {
                LUMS.put(bitmap2, lum);
            }
            createBitmap.recycle();
            return prepared;
        }
        if (lum != null) {
            LUMS.put(createBitmap, lum);
        }
        return new Prepared(createBitmap, bitmap);
    }

    private static void boxBlur(int[] px, int w, int h, int r, boolean rows) {
        int lines = rows ? h : w;
        int len = rows ? w : h;
        int step = rows ? 1 : w;
        int[] out = new int[len];
        int div = 2 * r + 1;
        for (int line = 0; line < lines; line++) {
            int base = rows ? line * w : line;
            int sa = 0, sr = 0, sg = 0, sb = 0;
            for (int i = -r; i <= r; i++) {
                int c = px[base + Math.max(0, Math.min(len - 1, i)) * step];
                sa += c >>> 24;
                sr += (c >> 16) & 0xFF;
                sg += (c >> 8) & 0xFF;
                sb += c & 0xFF;
            }
            for (int i = 0; i < len; i++) {
                out[i] = ((sa / div) << 24) | ((sr / div) << 16) | ((sg / div) << 8) | (sb / div);
                int add = px[base + Math.min(len - 1, i + r + 1) * step];
                int sub = px[base + Math.max(0, i - r) * step];
                sa += (add >>> 24) - (sub >>> 24);
                sr += ((add >> 16) & 0xFF) - ((sub >> 16) & 0xFF);
                sg += ((add >> 8) & 0xFF) - ((sub >> 8) & 0xFF);
                sb += (add & 0xFF) - (sub & 0xFF);
            }
            for (int i = 0; i < len; i++) px[base + i * step] = out[i];
        }
    }

    private static RenderEffect lens(int w, int h, float corner, float height, float amount) {
        String key = "lens" + w + "x" + h + "r" + Math.round(corner) + "h"
                + Math.round(height * 1000f) + "a" + Math.round(amount * 1000f);
        RenderEffect e = EFFECTS.get(key);
        if (e == null) {
            e = RenderEffect.createRuntimeShaderEffect(lensShader(w, h, corner, height, amount),
                    "content");
            EFFECTS.put(key, e);
        }
        return e;
    }

    private static RuntimeShader lensShader(int w, int h, float corner, float height,
                                            float amount) {
        float min = Math.min(w, h);
        RuntimeShader lens = new RuntimeShader(LENS_SHADER);
        lens.setFloatUniform("size", w, h);
        lens.setFloatUniform("offset", 0f, 0f);
        lens.setFloatUniform("cornerRadii", new float[]{corner, corner, corner, corner});
        lens.setFloatUniform("refractionHeight", min * height);
        lens.setFloatUniform("refractionAmount", -min * amount);
        lens.setFloatUniform("depthEffect", Config.lensDepth ? DEPTH : 0f);
        // As an effect its content is the glass's own recording: sampled where it is.
        lens.setFloatUniform("toContent", 1f, 0f, 0f, 1f);
        lens.setFloatUniform("toContentT", 0f, 0f);
        lens.setFloatUniform("edge", 0f, 1f, 0f, 1f);
        lens.setFloatUniform("light", 0f, 1f, 0f, 0f);
        lens.setFloatUniform("glow", 0f, 1f, 0f, 0f);
        lens.setFloatUniform("face", 1f, 1f, 0f);
        lens.setFloatUniform("dir", 0f, 1f, 1f, 1f);
        lens.setFloatUniform("milk", Config.glassMilk);
        lens.setColorUniform("tint", 0);
        return lens;
    }

    private static RenderEffect effect(int w, int h, float corner, float blur, float sat,
                                       float height, float amount) {
        String key = w + "x" + h + "r" + Math.round(corner) + "b" + Math.round(blur * 1000f)
                + "s" + Math.round(sat * 100f) + "h" + Math.round(height * 1000f) + "a"
                + Math.round(amount * 1000f);
        RenderEffect e = EFFECTS.get(key);
        if (e != null) return e;
        float min = Math.min(w, h);
        RuntimeShader lens = lensShader(w, h, corner, height, amount);
        RenderEffect vibrancy = RenderEffect.createColorFilterEffect(saturation(sat));
        RenderEffect blurred = blur > 0f
                ? RenderEffect.createBlurEffect(min * blur, min * blur,
                vibrancy, Shader.TileMode.CLAMP)
                : vibrancy;
        e = RenderEffect.createChainEffect(
                RenderEffect.createRuntimeShaderEffect(lens, "content"), blurred);
        EFFECTS.put(key, e);
        return e;
    }

    private static ColorMatrixColorFilter saturation(float s) {
        float inv = 1f - s;
        float r = 0.213f * inv;
        float g = 0.715f * inv;
        float b = 0.072f * inv;
        return new ColorMatrixColorFilter(new ColorMatrix(new float[]{
                r + s, g, b, 0f, 0f,
                r, g + s, b, 0f, 0f,
                r, g, b + s, 0f, 0f,
                0f, 0f, 0f, 1f, 0f,
        }));
    }

    static void scheduleFrame(View v) {
        View root = v.getRootView();
        (root != null ? root : v).invalidate();
    }

    static void requestStillFrame(View v) {
        if (stillFramePending) return;
        View root = v.getRootView();
        if (root == null) return;
        stillFramePending = true;
        root.postOnAnimationDelayed(() -> {
            stillFramePending = false;
            scheduleFrame(root);
        }, 48);
    }

    static void nextFrame() {
        frameStamp++;
        long t = android.view.animation.AnimationUtils.currentAnimationTimeMillis();
        if (t != zoomFrameTime) {
            zoomFrameTime = t;
            zoomFrame++;
            // Last frame's zoom, if any, holds the throttle on for a few frames more: a zoom's
            // ease-out tail changes the scale by less than the test sees, and that is where
            // the launcher's own animation has the most to do.
            if (zoomThisFrame) {
                zoomHold = 6;
            } else if (zoomHold > 0) {
                zoomHold--;
            }
            zoomLastPass = zoomThisFrame;
            zoomThisFrame = false;
        }
    }

    static boolean zooming() {
        return zoomThisFrame || zoomHold > 0;
    }

    static void syncStarting() {
        recordsAtSyncStart = records;
        visited = 0;
        composes = 0;
        lightTakenPass = 0;
        deferredPass = 0;
    }

    static void syncDone(long nanos) {
        if (zoomThisFrame || zoomHold > 0) {
            zoomSyncs++;
            zoomRecords += records - recordsAtSyncStart;
            zoomVisited += visited;
            zoomComposes += composes;
            zoomNanos += nanos;
            return;
        }
        if (zoomSyncs == 0) return;
        if (Config.DEBUG && zoomSyncs >= 4 && zoomNanos / zoomSyncs > 1_500_000L) {
            long now = android.os.SystemClock.uptimeMillis();
            if (now - zoomReportedAt > 300_000L) {
                zoomReportedAt = now;
                XLog.debug(String.format(java.util.Locale.ROOT,
                        "glass during a zoom: %d frames, a frame: %.0f glasses looked at,"
                                + " %.0f matrices, %.1f records, %.2f ms in the sync",
                        zoomSyncs, zoomVisited / (float) zoomSyncs,
                        zoomComposes / (float) zoomSyncs, zoomRecords / (float) zoomSyncs,
                        zoomNanos / 1e6f / zoomSyncs));
            }
        }
        zoomSyncs = 0;
        zoomRecords = 0;
        zoomVisited = 0;
        zoomComposes = 0;
        zoomNanos = 0;
    }

    static void watchFrames(View v) {
        if (!Config.loadReadout) return;
        Context c = v.getContext();
        while (c instanceof android.content.ContextWrapper && !(c instanceof android.app.Activity)) {
            c = ((android.content.ContextWrapper) c).getBaseContext();
        }
        if (!(c instanceof android.app.Activity)) return;
        android.view.Window win = ((android.app.Activity) c).getWindow();
        if (watched != null && watched.get() == win) return;
        watched = new java.lang.ref.WeakReference<>(win);
        if (frameHandler == null) {
            android.os.HandlerThread t = new android.os.HandlerThread("BlurIconsFrames");
            t.start();
            frameHandler = new Handler(t.getLooper());
        }
        win.addOnFrameMetricsAvailableListener(
                (window, metrics, dropped) -> {
                    if (!Config.loadReadout
                            || metrics.getMetric(android.view.FrameMetrics.FIRST_DRAW_FRAME) == 1) {
                        return;
                    }
                    long total = metrics.getMetric(android.view.FrameMetrics.TOTAL_DURATION);
                    long deadline = metrics.getMetric(android.view.FrameMetrics.DEADLINE);
                    synchronized (FRAME_TIMES) {
                        if (frameCount < FRAME_TIMES.length) {
                            FRAME_TIMES[frameCount++] = total;
                            if (deadline > 0 && total > deadline) framesLate++;
                        }
                    }
                }, frameHandler);
    }

    private static String frameLine() {
        long[] copy;
        int late;
        synchronized (FRAME_TIMES) {
            if (frameCount == 0) return "";
            copy = java.util.Arrays.copyOf(FRAME_TIMES, frameCount);
            late = framesLate;
            frameCount = 0;
            framesLate = 0;
        }
        java.util.Arrays.sort(copy);
        return String.format(java.util.Locale.ROOT, ", frames p50 %.1f ms p95 %.1f ms, %.0f%% late",
                copy[copy.length / 2] / 1e6f, copy[(int) (copy.length * 0.95f)] / 1e6f,
                100f * late / copy.length);
    }

    static void onSync(long nanos) {
        if (!Config.loadReadout) return;
        syncs++;
        syncNanos += nanos;
        long now = android.os.SystemClock.uptimeMillis();
        if (statsSince == 0 || now - statsSince > 15000) {
            // The first frame after a rest: count from here, not from before the rest.
            statsSince = now;
            synchronized (FRAME_TIMES) {
                frameCount = 0;
                framesLate = 0;
            }
            syncs = 1;
            records = 0;
            scrollSyncs = 0;
            syncNanos = nanos;
            return;
        }
        if (now - statsSince < 5000) return;
        float secs = (now - statsSince) / 1000f;
        String s = String.format(java.util.Locale.ROOT,
                "%s; load: %.0f frames/s, %.0f glass records/s, %.2f ms per frame for the sync,"
                        + " %d of the syncs in flings, %d lens shaders compiled,"
                        + " %.0f light steps/s, %.0f relights/s",
                loadStatus, syncs / secs, records / secs,
                syncs > 0 ? syncNanos / 1e6f / syncs : 0f, scrollSyncs, lensCompiles,
                GlassLight.steps / secs, relights / secs)
                + frameLine();
        statsSince = now;
        syncs = 0;
        records = 0;
        relights = 0;
        GlassLight.steps = 0;
        scrollSyncs = 0;
        syncNanos = 0;
        if (appContext != null) report(appContext, s);
    }

    private static final class Anchor {
        float alpha;
        int alphaStamp;
        final Matrix global;
        boolean known;
        final float[] last;
        boolean moved;
        boolean scaled;
        boolean shown;
        int shownStamp;
        int stamp;

        private Anchor() {
            this.global = new Matrix();
            this.stamp = -1;
            this.shownStamp = -1;
            this.alpha = LiquidGlass.DEPTH;
            this.alphaStamp = -1;
            this.last = new float[9];
        }
    }

    public static Anchor anchorFor(View view) {
        boolean z = true;
        Anchor anchor = ANCHORS.get(view);
        if (anchor == null) {
            anchor = new Anchor();
            ANCHORS.put(view, anchor);
        }
        if (anchor.stamp != frameStamp) {
            anchor.global.reset();
            view.transformMatrixToGlobal(anchor.global);
            anchor.stamp = frameStamp;
            float[] fArr = A9;
            anchor.global.getValues(fArr);
            float[] fArr2 = anchor.last;
            if (!anchor.known) {
                anchor.known = true;
                anchor.moved = true;
                anchor.scaled = false;
                System.arraycopy(fArr, 0, fArr2, 0, 9);
            } else {
                float min = Math.min(0.002f, IOS_LIFT_OF_VEIL / Math.max(DEPTH, Math.max(view.getWidth(), view.getHeight())));
                int i = 0;
                boolean z2 = false;
                while (i < 9 && !z2) {
                    boolean z3 = Math.abs(fArr[i] - fArr2[i]) > ((i == 2 || i == 5) ? 0.5f : min) ? true : z2;
                    i++;
                    z2 = z3;
                }
                anchor.moved = z2;
                if (Math.abs(fArr[0] - fArr2[0]) <= 0.002f && Math.abs(fArr[4] - fArr2[4]) <= 0.002f) {
                    z = false;
                }
                anchor.scaled = z;
                if (z2) {
                    System.arraycopy(fArr, 0, fArr2, 0, 9);
                }
            }
        }
        return anchor;
    }

    static long localSignature(View v, View anchor) {
        long sig = 17;
        int levels = 0;
        for (View x = v; x != anchor; ) {
            ViewParent p = x.getParent();
            if (!(p instanceof View) || ++levels > 12 || !x.getMatrix().isIdentity()) {
                return LOCAL_ANIMATING;
            }
            View parent = (View) p;
            sig = sig * 1000003L + x.getLeft();
            sig = sig * 1000003L + x.getTop();
            sig = sig * 1000003L + parent.getScrollX();
            sig = sig * 1000003L + parent.getScrollY();
            x = parent;
        }
        return sig == LOCAL_ANIMATING ? sig + 1 : sig;
    }

    static boolean shown(View anchor) {
        Anchor a = ANCHORS.get(anchor);
        if (a == null) {
            a = new Anchor();
            ANCHORS.put(anchor, a);
        }
        if (a.shownStamp != frameStamp) {
            a.shown = anchor.isShown();
            a.shownStamp = frameStamp;
        }
        return a.shown;
    }

    static float pageAlpha(View view) {
        Anchor anchor;
        float f;
        Anchor anchor2 = ANCHORS.get(view);
        if (anchor2 == null) {
            Anchor anchor3 = new Anchor();
            ANCHORS.put(view, anchor3);
            anchor = anchor3;
        } else {
            anchor = anchor2;
        }
        if (anchor.alphaStamp != frameStamp) {
            float f2 = DEPTH;
            Object obj = view;
            while (true) {
                f = f2;
                if (!(obj instanceof View) || f <= IOS_DEFAULT_BLUR) {
                    break;
                }
                f2 = ((View) obj).getAlpha() * f;
                obj = ((View) obj).getParent();
            }
            anchor.alpha = f;
            anchor.alphaStamp = frameStamp;
        }
        return anchor.alpha;
    }

    static void toGlobal(View view, View view2, Matrix matrix) {
        matrix.reset();
        if (view2 == null || !view2.isAttachedToWindow()) {
            view.transformMatrixToGlobal(matrix);
            return;
        }
        CHAIN.clear();
        View view3 = view;
        while (view3 != view2) {
            CHAIN.add(view3);
            Object parent = view3.getParent();
            if (!(parent instanceof View) || CHAIN.size() > 12) {
                CHAIN.clear();
                view.transformMatrixToGlobal(matrix);
                return;
            }
            view3 = (View) parent;
        }
        if (!anchoredOk) {
            CHAIN.clear();
            view.transformMatrixToGlobal(matrix);
            return;
        }
        matrix.set(anchorFor(view2).global);
        for (int size = CHAIN.size() - 1; size >= 0; size--) {
            View view4 = CHAIN.get(size);
            View view5 = (View) view4.getParent();
            matrix.preTranslate(-view5.getScrollX(), -view5.getScrollY());
            matrix.preTranslate(view4.getLeft(), view4.getTop());
            Matrix matrix2 = view4.getMatrix();
            if (!matrix2.isIdentity()) {
                matrix.preConcat(matrix2);
            }
        }
        CHAIN.clear();
        if (verifyLeft > 0) {
            verifyLeft--;
            VERIFY.reset();
            view.transformMatrixToGlobal(VERIFY);
            matrix.getValues(VA);
            VERIFY.getValues(VB);
            int i = 0;
            while (i < 9) {
                if (Math.abs(VA[i] - VB[i]) <= ((i == 2 || i == 5) ? IOS_LIFT_OF_VEIL : 0.001f)) {
                    i++;
                } else {
                    anchoredOk = false;
                    XLog.i("page matrix differs from the view's own, full walks from now on");
                    matrix.set(VERIFY);
                    return;
                }
            }
        }
    }

    static float lookOf(float[] fArr, boolean z, float f, float f2, float f3, boolean z2, float f4, float f5, float f6) {
        fArr[0] = Config.lensDepth ? DEPTH : 0.0f;
        float f7 = 0.0f;
        if (z && (f > 0.0f || f2 > 0.0f)) {
            float f8 = f3 / 2.75f;
            float max = Math.max(IOS_LIFT_OF_VEIL, DEPTH * f8);
            float max2 = Math.max(DEPTH, 1.5f * f8);
            float f9 = 0.75f * f8;
            float max3 = Math.max(DEPTH, 1.25f * f8);
            float f10 = 6.0f * f8;
            f7 = f2 > 0.0f ? f9 + max3 + IOS_LIFT_OF_VEIL : 0.0f;
            fArr[1] = max;
            fArr[2] = max2;
            fArr[3] = f9;
            fArr[4] = max3;
            fArr[5] = 0.1f;
            fArr[6] = 1.2f;
            fArr[7] = z2 ? 0.12f : 0.22f;
            fArr[8] = (z2 ? 0.6f : DEPTH) * f;
            fArr[9] = z2 ? 0.18f : 0.3f;
            fArr[10] = f10;
            fArr[11] = f2;
            fArr[12] = Math.max(3.0f * f10, max + max2) + DEPTH;
        } else {
            for (int i = 1; i <= 12; i++) {
                fArr[i] = 0.0f;
            }
            fArr[2] = 1.0f;
            fArr[4] = 1.0f;
            fArr[6] = 1.0f;
            fArr[10] = 1.0f;
        }
        if (f4 <= 0.0f) {
            f4 = DEPTH;
        }
        fArr[13] = f4;
        fArr[14] = f5;
        fArr[15] = f6;
        fArr[16] = 0.0f;
        fArr[17] = 0.0f;
        fArr[18] = 0.0f;
        fArr[19] = 0.0f;
        fArr[20] = 1.0f;
        fArr[21] = 0.0f;
        return f7;
    }

    static float iosLook(float[] fArr, float f, float f2, float f3) {
        return iosLook(fArr, f, f2, f3, IOS_LENS_K);
    }

    static float iosLook(float[] fArr, float f, float f2, float f3, float f4) {
        fArr[0] = 0.0f;
        fArr[1] = 0.88f * f;
        fArr[2] = Math.max(DEPTH, 2.12f * f);
        fArr[3] = 1.09f * f;
        fArr[4] = Math.max(DEPTH, 1.5f * f);
        fArr[5] = 0.52f;
        fArr[6] = 1.03f;
        fArr[7] = 0.19f;
        fArr[8] = Math.min(DEPTH, Config.glassRim);
        fArr[9] = 0.39f;
        fArr[10] = 3.57f * f;
        fArr[11] = 0.6f * Math.min(DEPTH, Config.glassHairline);
        fArr[12] = (16.0f * f) + DEPTH;
        fArr[16] = f4;
        fArr[17] = sideLens(f2, f3);
        fArr[18] = 4.6f;
        if (fArr[11] > 0.0f) {
            return fArr[3] + fArr[4] + IOS_LIFT_OF_VEIL;
        }
        return 0.0f;
    }

    static float iosPillLook(float[] fArr, float f) {
        return iosPillLook(fArr, f, 0.0f);
    }

    /**
     * How far the shader's superellipse corners (exponent n, radius r * k) reach past circular
     * ones of radius r, along the diagonal: what a round-rect draw area must add.
     */
    static float superReach(float r, float n, float k) {
        if (n <= 2.01f || r <= 0f) return 0f;
        double reach = r * (Math.sqrt(2.0) - 1.0)
                - Math.sqrt(2.0) * k * r * (1.0 - Math.pow(2.0, -1.0 / n));
        return (float) Math.max(0.0, reach);
    }

    /**
     * The search pill's rim, glow and hairline, fitted to iOS 26's own "Cerca" pill on the
     * user's reference: a 1080 x 2346 px iPhone home screen, the pill 174.6 x 73.5 px over a
     * dark purple wallpaper with a light diagonal line through it. The shader, simulated over
     * the wallpaper rebuilt from around the pill, was fitted to every pixel of the pill but its
     * text. 9.35: fitted again with the pill's true outline (5.52 levels of 255 rms in RGB; with
     * half circle ends 6.34). Measured there:
     * <ul>
     * <li>the outline: iOS's continuous capsule. The ends are half circles from the tip to
     * 60°, 0.11 px outside them at 45°; then the shoulder eases into the side: 0.54 px inside
     * at 80°, 0.25 px at the top's start, back on the side 0.4 H along it. The edge's points
     * (0.076 px rms) and the fit of the pixels gave the same shoulder. Drawn by the shader's
     * capsule mode;</li>
     * <li>the rim: brightest 0.58 px inside the edge, fading over 2.24 px, brightened to
     * x 1.066 + 0.252; the full rim where the light falls (the top and the bottom, |n.light|
     * to the 5.26), 13 % of it at the ends;</li>
     * <li>the glow inside it: 0.128 at the edge, falling off over 12.6 px;</li>
     * <li>the dark hairline just outside: 0.778 at its darkest, 0.97 px out, 1.14 px wide, as
     * the edge's angle's sine to the 2.35 (the ends; none on the top and the bottom).</li>
     * </ul>
     * The rest (blur, colour, lens) is {@link SearchGlass}'s.
     */
    static float iosPillLook(float[] v, float px, float lensK) {
        v[0] = 0f;
        // The rim: brightest 0.58 px inside the edge, fading over 2.24 px either side.
        v[1] = 0.58f * px;
        v[2] = Math.max(1f, 2.24f * px);
        // The dark hairline just outside the edge.
        v[3] = 0.966f * px;
        v[4] = Math.max(1f, 1.143f * px);
        // 12.9 % of the rim where the light does not fall (the ends); c * 1.066 + 0.252.
        v[5] = 0.1287f;
        v[6] = 1.066f;
        v[7] = 0.252f;
        v[8] = Math.min(1f, Config.glassRim);
        // The glow inside the rim: 0.128 at the edge, falling off over 12.6 px.
        v[9] = 0.1288f;
        v[10] = 12.59f * px;
        // The dark hairline: 0.778 at the default hairline setting (1.0), at most 1. (9.28
        // took 0.5 for the default and drew it at 1.)
        v[11] = Math.min(1f, IOS_PILL_HAIRLINE * Config.glassHairline);
        v[12] = 52f * px + 1f;
        v[16] = lensK;
        v[17] = 0f;
        // The light on the top and the bottom: |n.light| to the 5.26.
        v[18] = 5.26f;
        // iOS's continuous capsule.
        v[19] = IOS_PILL_CORNER_N;
        v[20] = 1f;
        // The hairline at the ends: the sine of the edge's angle to the 2.35.
        v[21] = 2.353f;
        return v[11] > 0f ? v[3] + v[4] + 0.5f : 0f;
    }

    static float sideLens(float f, float f2) {
        if (f2 <= 0.0f || f <= 1.05f * f2) {
            return 0.0f;
        }
        return Math.round(((float) Math.pow(f / f2, IOS_LENS_SIDE_POWER)) * 200.0f) / 200.0f;
    }

    static float iosPx(int i, int i2, float f) {
        int min = Math.min(i, i2);
        return min > 0 ? min / 1080.0f : f / 2.625f;
    }

    static float iosBlur(float f, float f2, float f3) {
        if (f2 <= 0.0f || Config.glassBlur <= 0.0f) {
            return 0.0f;
        }
        float round = Math.round(((((f2 / Math.max(0.1f, f3)) * f) * Config.glassBlur) / IOS_DEFAULT_BLUR) * BLUR_STEP) / BLUR_STEP;
        if (round >= IOS_LIFT_OF_VEIL) {
            return (-round) / f2;
        }
        return 0.0f;
    }

    static float iosVeil(float f, int i) {
        return Math.max(0.0f, Math.min(IOS_LIFT_OF_VEIL, (i * f) / 38.0f));
    }

    static float lookPxOf(float f) {
        return (f <= 0.2f || Math.abs(f - DEPTH) < IOS_DEFAULT_BLUR) ? DEPTH : Math.round(50.0f / f) / 50.0f;
    }

    static Bitmap previewCopy(Bitmap src, float radius, float saturation) {
        return prepare(src, radius, saturation).bitmap;
    }

    /** The copy a glass with iOS's clear look reads: blurred by a gaussian of {@code sigma}. */
    static Bitmap gaussCopy(Bitmap src, float sigma, float saturation) {
        return prepare(src, 0f, saturation, sigma).bitmap;
    }

    static final class Sample {
        private Bitmap content;
        float cornerN;
        boolean iosLook;
        boolean iosPill;
        float lift;
        private RuntimeShader shader;
        private final float[] look = new float[22];
        private final float[] shaderLook = new float[22];
        float gain = LiquidGlass.DEPTH;
        float lensK = LiquidGlass.IOS_LENS_K;
        float cornerK = LiquidGlass.DEPTH;
        /**
         * The pixel of iOS's proportions: 0 takes it from the density, as the settings' preview
         * does; the lock screen's cards give the screen's, as the Home screen's glass has it.
         */
        float px;
        /** Brightness adapted to what is under it, unless the glass keeps iOS's clear look. */
        boolean adaptive = true;
        private final Paint paint = new Paint(1);
        private final Matrix toGlass = new Matrix();
        private final Matrix toCopy = new Matrix();
        private final float[] m = new float[9];

        Sample() {
        }

        void draw(Canvas canvas, Bitmap bitmap, Matrix matrix, RectF rectF, float f, float f2, float f3, int i, float f4, boolean z) {
            float f5;
            float width = rectF.width();
            float height = rectF.height();
            if (width > 0.0f && height > 0.0f) {
                float lookOf = LiquidGlass.lookOf(this.look, true, Config.glassRim, Config.glassHairline, f4, z, LiquidGlass.DEPTH, this.gain, this.lift);
                if (this.iosLook) {
                    float unit = this.px > 0f ? this.px : LiquidGlass.iosPx(0, 0, f4);
                    f5 = this.iosPill ? LiquidGlass.iosPillLook(this.look, unit, this.lensK) : LiquidGlass.iosLook(this.look, unit, width, height, this.lensK);
                } else {
                    f5 = lookOf;
                }
                if (!this.iosLook) {
                    this.look[19] = 0.0f;
                    this.look[20] = 1.0f;
                } else if (!this.iosPill) {
                    this.look[19] = this.cornerN;
                    this.look[20] = this.cornerK;
                }
                // (a pill keeps the superellipse ends iosPillLook gave it)
                if (this.shader == null) {
                    this.shader = new RuntimeShader(LiquidGlass.LENS_SHADER);
                    Arrays.fill(this.shaderLook, Float.NaN);
                }
                if (!Arrays.equals(this.look, this.shaderLook)) {
                    System.arraycopy(this.look, 0, this.shaderLook, 0, this.look.length);
                    this.shader.setFloatUniform("offset", 0.0f, 0.0f);
                    this.shader.setFloatUniform("depthEffect", this.look[0]);
                    this.shader.setFloatUniform("edge", this.look[1], this.look[2], this.look[3], this.look[4]);
                    this.shader.setFloatUniform("light", this.look[5], this.look[6], this.look[7], this.look[8]);
                    this.shader.setFloatUniform("glow", this.look[9], this.look[10], this.look[11], this.look[12]);
                    this.shader.setFloatUniform("face", this.look[13], this.look[14], this.look[15]);
                    this.shader.setFloatUniform("lensK", this.look[16]);
                    this.shader.setFloatUniform("lensSide", this.look[17]);
                    this.shader.setFloatUniform("litPow", this.look[18]);
                    this.shader.setFloatUniform("cornerShape", this.look[19], this.look[20]);
                    this.shader.setFloatUniform("hairPow", this.look[21]);
                    this.shader.setFloatUniform("dir", 0.0f, LiquidGlass.DEPTH, LiquidGlass.DEPTH, LiquidGlass.DEPTH);
                }
                if (this.content != bitmap) {
                    BitmapShader bitmapShader = new BitmapShader(bitmap, Shader.TileMode.CLAMP, Shader.TileMode.CLAMP);
                    bitmapShader.setFilterMode(2);
                    this.shader.setInputShader("content", bitmapShader);
                    this.content = bitmap;
                }
                this.toGlass.set(matrix);
                this.toGlass.postTranslate(-rectF.left, -rectF.top);
                if (this.toGlass.invert(this.toCopy)) {
                    this.toCopy.getValues(this.m);
                    float min = Math.min(width, height);
                    float min2 = Math.min(f, min / 2.0f);
                    this.shader.setFloatUniform("size", width, height);
                    this.shader.setFloatUniform("cornerRadii", min2, min2, min2, min2);
                    this.shader.setFloatUniform("refractionHeight", min * f2);
                    this.shader.setFloatUniform("refractionAmount", (-min) * f3);
                    this.shader.setFloatUniform("toContent", this.m[0], this.m[1], this.m[3], this.m[4]);
                    this.shader.setFloatUniform("toContentT", this.m[2], this.m[5]);
                    float[] adaptFor = LiquidGlass.adaptFor(this.adaptive && Config.glassLuminance > 0.0f ? LiquidGlass.lumUnder(bitmap, this.m, width, height) : Float.NaN, Config.glassLuminance);
                    this.shader.setFloatUniform("adapt", adaptFor[0], adaptFor[1]);
                    this.shader.setFloatUniform("milk", Config.glassMilk);
                    this.shader.setColorUniform("tint", i);
                    this.paint.setShader(this.shader);
                    canvas.save();
                    canvas.translate(rectF.left, rectF.top);
                    float out = f5 + LiquidGlass.superReach(min2, this.look[19], this.look[20]);
                    canvas.drawRoundRect(-out, -out, width + out, height + out, min2 + out, min2 + out, this.paint);
                    canvas.restore();
                }
            }
        }
    }

    static final class Glass {
        private static final float ADAPT_TAU_MS = 300.0f;
        private static final float CONDENSE_FROM = 0.25f;
        private static final float CONDENSE_SQ = 0.83516f;
        private static final float CONDENSE_ZETA = 0.55f;
        private static final long FADE_MS = 220;
        private static int fadeOffLogs;
        private long adaptAt;
        private boolean adaptMoving;
        WeakReference<View> anchor;
        private boolean bareSeen;
        private long bareSince;
        float cornerN;
        private boolean drawn;
        private RenderEffect effect;
        private boolean fadePending;
        private long fadeStart;
        String failure;
        private int height;
        boolean hidden;
        private float innerWidth;
        boolean iosLook;
        boolean iosPill;
        private float keyBlur;
        private float keyCorner;
        private int keyGeneration;
        private int keyH;
        private float keyLa;
        private float keyLh;
        private boolean keyPrepared;
        private float keySat;
        private float lastCorner;
        private float lastCornerN;
        private float lastDensity;
        private float lastFaceOffset;
        private int lastH;
        private boolean lastIosPill;
        private float lastLeft;
        private boolean lastNight;
        private boolean lastPrepared;
        private Path lastShape;
        private Bitmap lastSource;
        private int lastTint;
        private float lastTop;
        private boolean lensPaint;
        boolean morphFromIcon;
        private boolean night;
        private int nodeMode;
        private boolean offScreen;
        private boolean recordWhenStill;
        private int rimAngle;
        private boolean rimInShader;
        private boolean rimNight;
        private float rimWidth;
        Path shape;
        private Bitmap sourceBitmap;
        int tint;
        boolean tintDrawn;
        float wideShare;
        private int width;
        private int winH;
        private int winW;
        private final RenderNode node = new RenderNode("BlurIconsGlass");
        private final Matrix canvasMatrix = new Matrix();
        private final Matrix toWindow = new Matrix();
        private final Matrix fromWindow = new Matrix();
        private final Matrix source = new Matrix();
        private final float[] recorded = new float[9];
        private final float[] current = new float[9];
        private float scaleSeen = Float.NaN;
        private final int parity = LiquidGlass.access$608() & 1;
        private long lastSig = Long.MIN_VALUE;
        boolean adaptive = true;
        private float adaptLum = Float.NaN;
        private float adaptGoal = Float.NaN;
        private long fadeMs = FADE_MS;
        private float fade = LiquidGlass.DEPTH;
        private float baseAlpha = LiquidGlass.DEPTH;
        private final Outline outline = new Outline();
        private final RectF region = new RectF();
        private final RectF onScreen = new RectF();
        private int keyW = -1;
        private String preparedKey = "";
        private final Paint rim = new Paint(1);
        private final Paint inner = new Paint(1);
        private final Paint hairline = new Paint(1);
        private final Path rimPath = new Path();
        private int rimHeight = -1;
        float saturation = -1.0f;
        float lensHeight = -1.0f;
        float lensAmount = -1.0f;
        float zoom = LiquidGlass.DEPTH;
        float faceGain = LiquidGlass.DEPTH;
        float faceOffset = 0.0f;
        /** 9.13: the milky layer over this glass (NaN: the Home screen glass's setting). */
        float milk = Float.NaN;
        float lookPx = LiquidGlass.DEPTH;
        private float lastLookPx = LiquidGlass.DEPTH;
        float lensK = LiquidGlass.IOS_LENS_K;
        private float lastLensK = LiquidGlass.IOS_LENS_K;
        float cornerK = LiquidGlass.DEPTH;
        private final Path shapeHere = new Path();
        private float density = LiquidGlass.DEPTH;
        private final Matrix toContent = new Matrix();
        private final float[] m9 = new float[9];
        private int lightGen = -1;
        private float litX = 0.0f;
        private float litY = LiquidGlass.DEPTH;
        private int rimW = -1;
        private float rimNear = LiquidGlass.DEPTH;
        private float rimFar = LiquidGlass.DEPTH;
        float rimScale = LiquidGlass.DEPTH;
        /** This glass's own edge light and shadow (0..1) where >= 0, else the glass's scaled. */
        float rimAbs = -1f;
        float hairAbs = -1f;
        private float morphSx = LiquidGlass.DEPTH;
        private float morphSy = LiquidGlass.DEPTH;
        private float condense = LiquidGlass.DEPTH;
        private float lastCondense = LiquidGlass.DEPTH;
        private int posW = -1;
        private int posH = -1;
        private final Paint lensPaintObj = new Paint(1);
        private final Matrix contentMatrix = new Matrix();
        private final float[] lastCanvas = new float[9];
        private float lastAlpha = -1.0f;
        private int lastW = -1;
        private float lastZoom = LiquidGlass.DEPTH;
        private float lastFaceGain = LiquidGlass.DEPTH;
        private int lastGen = -1;
        private int recordedMapGen = -1;
        private int recordedZoomGen = -1;

        Glass() {
        }

        void markBare() {
            if (!bareSeen) {
                bareSeen = true;
                bareSince = android.os.SystemClock.uptimeMillis();
            }
        }

        void fadeIn() {
            fadeIn(FADE_MS);
        }

        void fadeIn(long j) {
            this.fadePending = true;
            this.fadeStart = 0L;
            this.fadeMs = Math.max(16L, j);
            this.fade = 0.0f;
        }

        float fadeAlpha() {
            return fadePending ? 0f : fade;
        }

        boolean fading() {
            return fadePending || fadeStart != 0;
        }

        private boolean stepFade() {
            if (fadePending) {
                fadeStart = android.view.animation.AnimationUtils.currentAnimationTimeMillis();
                fadePending = false;
                fade = 0f;
                condense = Config.glassCondense ? CONDENSE_FROM : 1f;
                return true;
            }
            if (fadeStart == 0) return false;
            long t = android.view.animation.AnimationUtils.currentAnimationTimeMillis()
                    - fadeStart;
            if (t >= fadeMs) {
                fadeStart = 0;
                fade = 1f;
                condense = 1f;
                return true;
            }
            float x = t / (float) fadeMs;
            // Ease out: quick at first, settling at the end.
            fade = 1f - (1f - x) * (1f - x);
            condense = Config.glassCondense ? condenseAt(t / 1000f, fadeMs / 1000f) : 1f;
            return true;
        }

        private boolean stepAdapt() {
            if (!this.adaptMoving) {
                return false;
            }
            long currentAnimationTimeMillis = AnimationUtils.currentAnimationTimeMillis();
            long max = this.adaptAt == 0 ? 16L : Math.max(0L, Math.min(100L, currentAnimationTimeMillis - this.adaptAt));
            this.adaptAt = currentAnimationTimeMillis;
            if (max > 0) {
                this.adaptLum = ((LiquidGlass.DEPTH - ((float) Math.exp((-max) / ADAPT_TAU_MS))) * (this.adaptGoal - this.adaptLum)) + this.adaptLum;
            }
            if (Float.isNaN(this.adaptLum) || Float.isNaN(this.adaptGoal) || Math.abs(this.adaptGoal - this.adaptLum) < 0.003f) {
                this.adaptLum = this.adaptGoal;
                this.adaptMoving = false;
                this.adaptAt = 0L;
            }
            return true;
        }

        private float adaptShown(float f) {
            if (Float.isNaN(f)) {
                this.adaptLum = Float.NaN;
                this.adaptGoal = Float.NaN;
                this.adaptMoving = false;
                return Float.NaN;
            }
            if (Float.isNaN(this.adaptLum)) {
                this.adaptLum = f;
                this.adaptGoal = f;
                this.adaptMoving = false;
                return f;
            }
            this.adaptGoal = f;
            if (!this.adaptMoving && Math.abs(f - this.adaptLum) >= 0.003f) {
                this.adaptMoving = true;
                this.adaptAt = 0L;
            }
            return this.adaptLum;
        }

        private static float condenseAt(float ts, float total) {
            float w = 4.6f / (CONDENSE_ZETA * total);
            float wd = w * CONDENSE_SQ;
            float env = (float) Math.exp(-CONDENSE_ZETA * w * ts);
            return 1f - (1f - CONDENSE_FROM) * env * ((float) Math.cos(wd * ts)
                    + (CONDENSE_ZETA / CONDENSE_SQ) * (float) Math.sin(wd * ts));
        }

        private void applyFade() {
            float a = Math.max(0f, Math.min(1f, baseAlpha * fade));
            if (lensPaint) {
                int pa = Math.round(255f * a);
                if (pa != lensPaintObj.getAlpha()) lensPaintObj.setAlpha(pa);
            } else {
                node.setAlpha(a);
            }
        }

        private float rimAlpha() {
            return this.rimAbs >= 0f ? this.rimAbs : Config.glassRim * this.rimScale;
        }

        private float hairAlpha() {
            return this.hairAbs >= 0f ? this.hairAbs : Config.glassHairline * this.rimScale;
        }

        private boolean morphActive() {
            return this.morphFromIcon && this.lensPaint && this.shape == null && this.morphSx > LiquidGlass.IOS_DEFAULT_BLUR && this.morphSy > LiquidGlass.IOS_DEFAULT_BLUR && (Math.abs(this.morphSx - LiquidGlass.DEPTH) > 0.003f || Math.abs(this.morphSy - LiquidGlass.DEPTH) > 0.003f);
        }

        private void readMorph(View view) {
            if (morphFromIcon) {
                morphSx = view.getScaleX();
                morphSy = view.getScaleY();
            } else {
                morphSx = 1f;
                morphSy = 1f;
            }
        }

        boolean draw(Canvas canvas, View view, RectF rectF, float f) {
            return draw(canvas, view, rectF, f, LiquidGlass.DEPTH);
        }

        boolean draw(Canvas canvas, View view, RectF rectF, float f, float f2) {
            return draw(canvas, view, rectF, f, f2, Config.glassBlur);
        }

        boolean draw(Canvas canvas, View view, RectF rectF, float f, float f2, float f3) {
            RenderEffect effect;
            Bitmap bitmap = LiquidGlass.wallpaper;
            if (bitmap == null) {
                this.failure = "no picture";
                return false;
            }
            this.width = (int) Math.ceil(rectF.width());
            this.height = (int) Math.ceil(rectF.height());
            if (this.width <= 0 || this.height <= 0) {
                this.failure = "empty icon " + rectF;
                return false;
            }
            if (this.bareSeen) {
                this.bareSeen = false;
                IconBlur.noteGlassBack(view, SystemClock.uptimeMillis() - this.bareSince);
                fadeIn(LiquidGlass.RETURN_FADE_MS);
            }
            this.region.set(rectF);
            readMorph(view);
            canvas.getMatrix(this.canvasMatrix);
            float f4 = this.saturation >= 0.0f ? this.saturation : Config.glassSaturation;
            float f5 = this.lensHeight >= 0.0f ? this.lensHeight : Config.lensHeight;
            float f6 = this.lensAmount >= 0.0f ? this.lensAmount : Config.lensAmount;
            float min = Math.min(this.width, this.height);
            boolean z = this.keyPrepared && this.keyW == this.width && this.keyH == this.height && this.keyCorner == f && this.keyBlur == f3 && this.keySat == f4 && this.keyLh == f5 && this.keyLa == f6 && this.keyGeneration == LiquidGlass.generation;
            Prepared prepared = z ? null : LiquidGlass.prepared(f3 * min, f4);
            if (z) {
                LiquidGlass.PREPARED.get(this.preparedKey);
            } else {
                this.preparedKey = LiquidGlass.keyOf(f3 * min, f4);
            }
            if (z) {
                effect = this.effect;
            } else if (prepared != null) {
                this.sourceBitmap = prepared.bitmap;
                this.source.setScale(prepared.scaleX, prepared.scaleY);
                effect = Build.VERSION.SDK_INT >= 33 ? null : LiquidGlass.lens(this.width, this.height, f, f5, f6);
            } else if (Build.VERSION.SDK_INT >= 33) {
                LiquidGlass.WAITING.put(view, LiquidGlass.keyOf(min * f3, f4));
                Prepared nearestPrepared = LiquidGlass.nearestPrepared(f4);
                if (nearestPrepared != null) {
                    this.sourceBitmap = nearestPrepared.bitmap;
                    this.source.setScale(nearestPrepared.scaleX, nearestPrepared.scaleY);
                } else {
                    this.sourceBitmap = bitmap;
                    this.source.reset();
                }
                effect = null;
            } else {
                LiquidGlass.WAITING.put(view, LiquidGlass.keyOf(min * f3, f4));
                this.sourceBitmap = bitmap;
                this.source.reset();
                effect = LiquidGlass.effect(this.width, this.height, f, Math.max(0.0f, f3), f4, f5, f6);
            }
            if (effect != this.effect) {
                this.effect = effect;
                this.node.setRenderEffect(effect);
            }
            if (!z) {
                this.keyPrepared = prepared != null;
                this.keyW = this.width;
                this.keyH = this.height;
                this.keyCorner = f;
                this.keyBlur = f3;
                this.keySat = f4;
                this.keyLh = f5;
                this.keyLa = f6;
                this.keyGeneration = LiquidGlass.generation;
            }
            if (this.width != this.posW || this.height != this.posH) {
                this.node.setPosition(0, 0, this.width, this.height);
                this.posW = this.width;
                this.posH = this.height;
            }
            if (this.shape != null && Build.VERSION.SDK_INT >= 33) {
                this.shapeHere.set(this.shape);
                this.shapeHere.offset(-rectF.left, -rectF.top);
            }
            this.night = (view.getResources().getConfiguration().uiMode & LiquidGlass.LUM_SIDE) == 32;
            DisplayMetrics displayMetrics = view.getResources().getDisplayMetrics();
            this.density = displayMetrics.density;
            this.winW = displayMetrics.widthPixels;
            this.winH = displayMetrics.heightPixels;
            this.baseAlpha = f2;
            boolean stepFade = stepFade();
            float f7 = f2 * this.fade;
            if (stepFade) {
                LiquidGlass.scheduleFrame(view);
            }
            this.lensPaint = Build.VERSION.SDK_INT >= 33;
            this.rimInShader = this.lensPaint && (this.shape == null || this.iosLook);
            this.tintDrawn = this.lensPaint;
            if (this.lensPaint) {
                if (this.nodeMode != 1) {
                    this.node.setClipToOutline(false);
                    this.node.setClipToBounds(false);
                    this.node.setAlpha(LiquidGlass.DEPTH);
                    this.nodeMode = 1;
                }
                int round = Math.round(255.0f * Math.max(0.0f, Math.min(LiquidGlass.DEPTH, f7)));
                if (round != this.lensPaintObj.getAlpha()) {
                    this.lensPaintObj.setAlpha(round);
                }
            } else {
                this.nodeMode = 2;
                this.node.setClipToBounds(true);
                if (this.shape != null && Build.VERSION.SDK_INT >= 33) {
                    this.outline.setPath(this.shapeHere);
                } else {
                    this.outline.setRoundRect(0, 0, this.width, this.height, f);
                }
                this.node.setOutline(this.outline);
                this.node.setClipToOutline(true);
                this.node.setAlpha(Math.max(0.0f, Math.min(LiquidGlass.DEPTH, f7)));
            }
            if (!recordIfChanged(view, f7)) {
                this.failure = "icon not invertible on screen";
                return false;
            }
            if (this.adaptMoving) {
                LiquidGlass.scheduleFrame(view);
            }
            canvas.save();
            canvas.translate(rectF.left, rectF.top);
            try {
                try {
                    if (canvas instanceof RecordingCanvas) {
                        ((RecordingCanvas) canvas).drawRenderNode(this.node);
                    } else {
                        Class<?> cls = canvas.getClass();
                        if (cls != LiquidGlass.drawCanvasClass) {
                            Method unused = LiquidGlass.drawMethod = cls.getMethod("drawRenderNode", RenderNode.class);
                            Class unused2 = LiquidGlass.drawCanvasClass = cls;
                        }
                        LiquidGlass.drawMethod.invoke(canvas, this.node);
                    }
                    canvas.restore();
                    if (!this.lensPaint && !this.rimInShader && (rimAlpha() > 0.0f || hairAlpha() > 0.0f)) {
                        drawRim(canvas, view, f, f7);
                    }
                    this.drawn = true;
                    GlassLight.wake();
                    return true;
                } catch (ReflectiveOperationException e) {
                    this.failure = "canvas " + canvas.getClass().getName() + " cannot draw a RenderNode";
                    canvas.restore();
                    return false;
                }
            } catch (Throwable th) {
                canvas.restore();
                throw th;
            }
        }

        private boolean recordLens(RecordingCanvas rc) {
            // The copy mapped to where the glass is on screen now, inverted: glass to copy.
            contentMatrix.set(source);
            synchronized (WALLPAPER_TO_SCREEN) {
                contentMatrix.postConcat(WALLPAPER_TO_SCREEN);
            }
            contentMatrix.postConcat(fromWindow);
            contentMatrix.postTranslate(-region.left, -region.top);
            // Growing out of an icon (morphFromIcon): drawn in the view's coordinates times
            // its scale, which is the screen's, so the rim, corners and lens are in screen
            // pixels whatever the scale.
            boolean morph = morphActive();
            float sx = morph ? morphSx : 1f;
            float sy = morph ? morphSy : 1f;
            if (morph) contentMatrix.postScale(sx, sy);
            if (!contentMatrix.invert(toContent)) return false;
            toContent.getValues(m9);
            float min = Math.min(width, height);
            float gw = width * sx;
            float gh = height * sy;
            float[] v = LOOKUP.v;
            float hz = lookOf(v, rimInShader, rimAlpha(), hairAlpha(), density, night, zoom,
                    faceGain, faceOffset);
            if (iosLook && rimInShader) {
                // 8.71: the rim and the lens in iOS proportions (a pill has its own).
                float px = lookPx * iosPx(winW, winH, density);
                if (!iosPill) {
                    hz = iosLook(v, px, width, height, lensK);
                    v[19] = cornerN;
                    v[20] = cornerK;
                } else {
                    hz = iosPillLook(v, px, lensK);
                }
                if (shape != null) {
                    v[3] = -0.5f * px;
                    v[4] = Math.max(1f, px * 1.6f);
                    hz = 0f;
                }
            }
            Lens lens = lensFor(LOOKUP);
            RuntimeShader s = lens.s;
            if (lens.content != sourceBitmap) {
                s.setInputShader("content", contentShader(sourceBitmap));
                lens.content = sourceBitmap;
            }
            // 8.71: a wide glass takes on the colour under it.
            int tintNow = tint;
            if (wideShare > 0f) {
                int under = colorUnder(sourceBitmap, m9, gw, gh);
                if (under != 0) {
                    tintNow = (Math.round(255f * Math.min(1f, wideShare)) << 24) | (under & 0xFFFFFF);
                }
            }
            if (!lens.tintSet || lens.tint != tintNow) {
                s.setColorUniform("tint", tintNow);
                lens.tint = tintNow;
                lens.tintSet = true;
            }
            // The glass's own geometry, set when it differs from the last glass of the class
            // (icons of a page are all the same, so it is set once).
            float[] g = lens.geo;
            float corner = keyCorner;
            float rh = min * keyLh;
            float ra = -min * keyLa;
            if (morph) {
                // From the icon's glass (its corner and lens) to the panel's, as the panel
                // grows; the pull swells a quarter past both half way, the platter of iOS.
                float icon = iconMin > 0f ? iconMin : 60f * density;
                float small = Math.min(gw, gh);
                float t = Math.max(0f, Math.min(1f, (small - icon) / Math.max(1f, min - icon)));
                float ic = iconCorner > 0f ? iconCorner : icon * 0.24f;
                corner = Math.min(small / 2f, ic + (keyCorner - ic) * t);
                rh = Math.min(small / 2f, icon * Config.lensHeight
                        + (min * keyLh - icon * Config.lensHeight) * t);
                ra = -(icon * Config.lensAmount + (min * keyLa - icon * Config.lensAmount) * t)
                        * (1f + t * (1f - t));
            }
            if (condense != 1f) {
                rh = Math.min(Math.min(gw, gh) * 0.5f, rh * condense);
                ra *= condense;
            }
            if (g[0] != gw || g[1] != gh) {
                s.setFloatUniform("size", gw, gh);
                g[0] = gw;
                g[1] = gh;
            }
            if (g[2] != corner) {
                s.setFloatUniform("cornerRadii", corner, corner, corner, corner);
                g[2] = corner;
            }
            if (g[3] != rh || g[4] != ra) {
                s.setFloatUniform("refractionHeight", rh);
                s.setFloatUniform("refractionAmount", ra);
                g[3] = rh;
                g[4] = ra;
            }
            // The rim light's way, from the screen's into this glass's coordinates (one light
            // for all; a glass turned or scaled with its page takes it as it sits).
            DIRV[0] = GlassLight.dirX;
            DIRV[1] = GlassLight.dirY;
            fromWindow.mapVectors(DIRV);
            DIRV[0] *= sx;
            DIRV[1] *= sy;
            float len = (float) Math.hypot(DIRV[0], DIRV[1]);
            float ux = 0f;
            float uy = 1f;
            if (len > 1e-6f) {
                ux = DIRV[0] / len;
                uy = DIRV[1] / len;
            }
            // Square to the glass: exactly the look at rest.
            if (Math.abs(ux) < 1e-4f) {
                ux = 0f;
                uy = uy < 0f ? -1f : 1f;
            }
            litX = ux;
            litY = uy;
            float fz = GlassLight.far;
            float fw = GlassLight.near;
            if (g[6] != ux || g[7] != uy || g[8] != fz || g[9] != fw) {
                s.setFloatUniform("dir", ux, uy, fz, fw);
                g[6] = ux;
                g[7] = uy;
                g[8] = fz;
                g[9] = fw;
            }
            // Only where the glass is changes from one record to the next.
            // 8.71: brightness adapted to the luminance under the glass.
            float lum = !adaptive || Config.glassLuminance <= 0f ? Float.NaN
                    : lumUnder(sourceBitmap, m9, gw, gh);
            float[] ad = adaptFor(adaptShown(lum), Config.glassLuminance);
            if (g[10] != ad[0] || g[11] != ad[1]) {
                s.setFloatUniform("adapt", ad[0], ad[1]);
                g[10] = ad[0];
                g[11] = ad[1];
            }
            // The milky layer laid over the finished glass (its own setting): white of this
            // alpha over everything the shader drew inside the shape, the glass under it as is.
            float milkHere = Float.isNaN(milk) ? Config.glassMilk : milk;
            if (g[12] != milkHere) {
                s.setFloatUniform("milk", milkHere);
                g[12] = milkHere;
            }
            s.setFloatUniform("toContent", m9[Matrix.MSCALE_X], m9[Matrix.MSKEW_X],
                    m9[Matrix.MSKEW_Y], m9[Matrix.MSCALE_Y]);
            s.setFloatUniform("toContentT", m9[Matrix.MTRANS_X], m9[Matrix.MTRANS_Y]);
            lensPaintObj.setShader(s);
            if (shape != null) {
                rc.drawPath(shapeHere, lensPaintObj);
            } else {
                if (morph) {
                    rc.save();
                    rc.scale(1f / sx, 1f / sy);
                }
                // Superellipse corners (a pill's ends, the large dock's platter) reach past the
                // circle's at the diagonals: drawn that much wider (the shader shapes the glass).
                float out = hz + superReach(corner, v[19], v[20]);
                rc.drawRoundRect(-out, -out, gw + out, gh + out, corner + out, corner + out,
                        lensPaintObj);
                if (morph) rc.restore();
            }
            return true;
        }

        private void drawRim(Canvas canvas, View view, float corner, float alpha) {
            canvas.save();
            canvas.translate(region.left, region.top);
            try {
                drawRimShapes(canvas, corner, alpha, 0f, 1f, 1f, 1f);
            } finally {
                canvas.restore();
            }
        }

        private void drawRimShapes(Canvas canvas, float corner, float alpha, float ux, float uy,
                                   float nearF, float farF) {
            int ai = Math.floorMod(Math.round((float) Math.atan2(ux, uy) * 96f
                    / (float) (2 * Math.PI)), 96);
            if (rimHeight != height || rimW != width || rimNight != night || rimAngle != ai
                    || rimNear != nearF || rimFar != farF) {
                rimHeight = height;
                rimW = width;
                rimNight = night;
                rimAngle = ai;
                rimNear = nearF;
                rimFar = farF;
                buildRim(density, night, ux, uy, nearF, farF);
            }
            float a = 255f * Math.max(0f, Math.min(1f, alpha));
            rim.setAlpha(Math.round(a * rimAlpha()));
            inner.setAlpha(Math.round(a * rimAlpha()));
            hairline.setAlpha(Math.round(a * hairAlpha()));
            rimPath.reset();
            if (shape != null && android.os.Build.VERSION.SDK_INT >= 33) {
                // An outline of its own (widgets, few): the strokes clipped to it.
                rimPath.set(shapeHere);
                if (hairAlpha() > 0f) canvas.drawPath(rimPath, hairline);
                if (rimAlpha() > 0f) {
                    int save = canvas.save();
                    canvas.clipPath(rimPath);
                    inner.setStrokeWidth(innerWidth * 2f);
                    rim.setStrokeWidth(rimWidth * 2f);
                    canvas.drawPath(rimPath, inner);
                    canvas.drawPath(rimPath, rim);
                    inner.setStrokeWidth(innerWidth);
                    rim.setStrokeWidth(rimWidth);
                    canvas.restoreToCount(save);
                }
            } else {
                // Rounded rects (icons, many): each stroke inset to lie inside the outline,
                // the same band a stroke on the outline clipped to it would leave, without
                // the clip.
                if (hairAlpha() > 0f) {
                    canvas.drawRoundRect(0f, 0f, width, height, corner, corner, hairline);
                }
                if (rimAlpha() > 0f) {
                    float i = innerWidth / 2f;
                    canvas.drawRoundRect(i, i, width - i, height - i, Math.max(0f, corner - i),
                            Math.max(0f, corner - i), inner);
                    i = rimWidth / 2f;
                    canvas.drawRoundRect(i, i, width - i, height - i, Math.max(0f, corner - i),
                            Math.max(0f, corner - i), rim);
                }
            }
        }

        private void buildRim(float f, boolean z, float f2, float f3, float f4, float f5) {
            this.rim.setStyle(Paint.Style.STROKE);
            this.rimWidth = Math.max(LiquidGlass.DEPTH, CONDENSE_ZETA * f);
            this.rim.setStrokeWidth(this.rimWidth);
            this.inner.setStyle(Paint.Style.STROKE);
            this.innerWidth = 2.0f * f;
            this.inner.setStrokeWidth(this.innerWidth);
            this.hairline.setStyle(Paint.Style.STROKE);
            this.hairline.setStrokeWidth(Math.max(LiquidGlass.DEPTH, f));
            this.hairline.setColor(-16777216);
            float f6 = z ? 0.2f : 0.3f;
            float max = Math.max(LiquidGlass.DEPTH, (Math.abs(f2) * this.width) + (Math.abs(f3) * this.height));
            float f7 = this.width / 2.0f;
            float f8 = this.height / 2.0f;
            float f9 = f7 - ((f2 * max) / 2.0f);
            float f10 = f8 - ((f3 * max) / 2.0f);
            float f11 = ((f2 * max) / 2.0f) + f7;
            float f12 = f8 + ((f3 * max) / 2.0f);
            float frac = frac((z ? 2.0f : 3.0f) * f, max);
            this.rim.setShader(new LinearGradient(f9, f10, f11, f12, z ? new int[]{a(-1, 0.4f * f4), 0, 0, a(-1, 0.4f * f5)} : new int[]{a(-1, f4), 0, 0, a(-1, f5)}, z ? new float[]{0.0f, 0.35f, 0.65f, LiquidGlass.DEPTH} : new float[]{0.0f, LiquidGlass.IOS_LIFT_OF_VEIL, LiquidGlass.IOS_LIFT_OF_VEIL, LiquidGlass.DEPTH}, Shader.TileMode.CLAMP));
            this.inner.setShader(new LinearGradient(f9, f10, f11, f12, new int[]{a(-1, f6 * f4), 0, 0, a(-1, f6 * f5)}, new float[]{0.0f, frac, LiquidGlass.DEPTH - frac, LiquidGlass.DEPTH}, Shader.TileMode.CLAMP));
        }

        private static float frac(float f, float f2) {
            return Math.max(0.0f, Math.min(LiquidGlass.IOS_LIFT_OF_VEIL, f / f2));
        }

        private static int a(int rgb, float alpha) {
            return (Math.round(alpha * 255f) << 24) | (rgb & 0xFFFFFF);
        }

        private boolean record(View view) {
            // transformMatrixToGlobal only pre-multiplies: it must start from identity.
            toWindow.reset();
            view.transformMatrixToGlobal(toWindow);
            toWindow.getValues(recorded);
            toWindow.preConcat(canvasMatrix);
            return recordPlaced();
        }

        private boolean recordIfChanged(View view, float f) {
            this.toWindow.reset();
            view.transformMatrixToGlobal(this.toWindow);
            this.toWindow.getValues(this.current);
            this.canvasMatrix.getValues(this.m9);
            boolean z = this.lensPaint && this.keyPrepared && this.lastPrepared && this.node.hasDisplayList() && this.recordedMapGen == LiquidGlass.mapGeneration && this.recordedZoomGen == LiquidGlass.zoomGeneration && f == this.lastAlpha && this.tint == this.lastTint && this.night == this.lastNight && this.shape == this.lastShape && this.width == this.lastW && this.height == this.lastH && this.keyCorner == this.lastCorner && this.region.left == this.lastLeft && this.region.top == this.lastTop && this.sourceBitmap == this.lastSource && LiquidGlass.generation == this.lastGen && this.density == this.lastDensity && this.lightGen == GlassLight.generation && this.condense == this.lastCondense && this.zoom == this.lastZoom && this.faceGain == this.lastFaceGain && this.faceOffset == this.lastFaceOffset && this.lookPx == this.lastLookPx && this.lensK == this.lastLensK && this.cornerN == this.lastCornerN && this.iosPill == this.lastIosPill && !this.adaptMoving;
            for (int i = 0; i < 9 && z; i++) {
                z = Math.abs(this.current[i] - this.recorded[i]) < LiquidGlass.IOS_DEFAULT_BLUR && Math.abs(this.m9[i] - this.lastCanvas[i]) < LiquidGlass.IOS_DEFAULT_BLUR;
            }
            if (z) {
                return true;
            }
            System.arraycopy(this.m9, 0, this.lastCanvas, 0, 9);
            this.lastAlpha = f;
            this.lastTint = this.tint;
            this.lastZoom = this.zoom;
            this.lastFaceGain = this.faceGain;
            this.lastFaceOffset = this.faceOffset;
            this.lastLookPx = this.lookPx;
            this.lastLensK = this.lensK;
            this.lastCornerN = this.cornerN;
            this.lastIosPill = this.iosPill;
            this.lastNight = this.night;
            this.lastShape = this.shape;
            this.lastPrepared = this.keyPrepared;
            System.arraycopy(this.current, 0, this.recorded, 0, 9);
            this.toWindow.preConcat(this.canvasMatrix);
            return recordPlaced();
        }

        private boolean recordPlaced() {
            android.os.Trace.beginSection("BlurIcons glass record");
            try {
                return recordPlacedTraced();
            } finally {
                android.os.Trace.endSection();
            }
        }

        private boolean recordPlacedTraced() {
            recordedMapGen = mapGeneration;
            recordedZoomGen = zoomGeneration;
            records++;
            lastW = width;
            lastH = height;
            lastCorner = keyCorner;
            lastLeft = region.left;
            lastTop = region.top;
            lastSource = sourceBitmap;
            lastGen = generation;
            lastDensity = density;
            lastCondense = condense;
            if (lightGen != GlassLight.generation) lightTakenPass++;
            lightGen = GlassLight.generation;
            GlassLight.wake();
            if (!toWindow.invert(fromWindow)) return false;
            onScreen.set(region);
            toWindow.mapRect(onScreen);
            offScreen = winW > 0 && (onScreen.right < 0f || onScreen.bottom < 0f
                    || onScreen.left > winW || onScreen.top > winH);
            RecordingCanvas rc = node.beginRecording(width, height);
            boolean ok = true;
            try {
                if (lensPaint) {
                    ok = recordLens(rc);
                    if (ok) rimInNode(rc);
                } else {
                    rc.translate(-region.left, -region.top);
                    rc.concat(fromWindow);
                    synchronized (WALLPAPER_TO_SCREEN) {
                        rc.concat(WALLPAPER_TO_SCREEN);
                    }
                    rc.concat(source);
                    rc.drawBitmap(sourceBitmap, 0f, 0f, BITMAP_PAINT);
                }
            } finally {
                node.endRecording();
            }
            return ok;
        }

        private void rimInNode(RecordingCanvas rc) {
            if (rimInShader || (rimAlpha() <= 0f && hairAlpha() <= 0f)) return;
            drawRimShapes(rc, keyCorner, lensPaintObj.getAlpha() / 255f, litX, litY,
                    GlassLight.near, GlassLight.far);
        }

        private void relightIfDue(View view, View view2) {
            if (this.lensPaint && this.lightGen != GlassLight.generation) {
                if (LiquidGlass.zooming()) {
                    LiquidGlass.deferredPass++;
                    LiquidGlass.requestStillFrame(view);
                    return;
                }
                if (!this.hidden && !this.offScreen && this.lastAlpha > 0.004f && this.sourceBitmap != null && this.node.hasDisplayList()) {
                    if (view2 == null || LiquidGlass.pageAlpha(view2) >= LiquidGlass.IOS_DEFAULT_BLUR) {
                        this.lightGen = GlassLight.generation;
                        LiquidGlass.records++;
                        LiquidGlass.relights++;
                        LiquidGlass.lightTakenPass++;
                        RecordingCanvas beginRecording = this.node.beginRecording(this.width, this.height);
                        try {
                            if (recordLens(beginRecording)) {
                                rimInNode(beginRecording);
                            }
                        } finally {
                            this.node.endRecording();
                        }
                    }
                }
            }
        }

        void update(View view) {
            if (this.drawn && this.sourceBitmap != null && this.keyGeneration == LiquidGlass.generation) {
                readMorph(view);
                boolean morphActive = morphActive();
                View view2 = this.anchor != null ? this.anchor.get() : null;
                if (view2 == null || LiquidGlass.shown(view2)) {
                    LiquidGlass.visited++;
                    boolean z = this.recordedMapGen != LiquidGlass.mapGeneration;
                    boolean z2 = this.recordedZoomGen != LiquidGlass.zoomGeneration;
                    boolean z3 = this.fadePending || this.fadeStart != 0 || this.adaptMoving;
                    if (view2 != null && LiquidGlass.anchoredOk && view2.isAttachedToWindow()) {
                        Anchor anchorFor = LiquidGlass.anchorFor(view2);
                        long localSignature = LiquidGlass.localSignature(view, view2);
                        if (localSignature != Long.MIN_VALUE) {
                            if (!anchorFor.moved && localSignature == this.lastSig && !z && !z2 && !z3 && !this.recordWhenStill) {
                                relightIfDue(view, view2);
                                return;
                            }
                            this.lastSig = localSignature;
                            if (anchorFor.scaled) {
                                LiquidGlass.zoomThisFrame = true;
                            }
                            if (this.lensPaint && !z && !z3 && ((anchorFor.scaled || LiquidGlass.zooming()) && ((LiquidGlass.zoomFrame + this.parity) & 1) != 0)) {
                                this.recordWhenStill = true;
                                LiquidGlass.requestStillFrame(view);
                                return;
                            }
                        } else {
                            this.lastSig = Long.MIN_VALUE;
                        }
                    }
                    LiquidGlass.composes++;
                    LiquidGlass.toGlobal(view, view2, this.toWindow);
                    this.toWindow.getValues(this.current);
                    boolean z4 = false;
                    boolean z5 = false;
                    for (int i = 0; i < 9; i++) {
                        if (i == 2 || i == 5) {
                            if (Math.abs(this.current[i] - this.recorded[i]) > LiquidGlass.IOS_LIFT_OF_VEIL) {
                                z4 = true;
                            }
                        } else if (Math.abs(this.current[i] - this.recorded[i]) > 0.002f) {
                            z5 = true;
                        }
                    }
                    float f = this.current[0];
                    boolean z6 = !Float.isNaN(this.scaleSeen) && Math.abs(f - this.scaleSeen) > 0.002f;
                    this.scaleSeen = f;
                    if (z6 && !morphActive) {
                        LiquidGlass.zoomThisFrame = true;
                    }
                    if (z6 && !this.lensPaint && !z3) {
                        if (z4 || z5 || z) {
                            this.recordWhenStill = true;
                            LiquidGlass.requestStillFrame(view);
                            return;
                        }
                        return;
                    }
                    if ((z6 || LiquidGlass.zooming()) && !z && !morphActive && !z3) {
                        if (((Math.abs(this.current[2] - this.recorded[2]) < LiquidGlass.DEPTH && Math.abs(this.current[5] - this.recorded[5]) < LiquidGlass.DEPTH && Math.abs(this.current[0] - this.recorded[0]) < 0.004f && Math.abs(this.current[4] - this.recorded[4]) < 0.004f) && !z2) || ((LiquidGlass.zoomFrame + this.parity) & 1) != 0) {
                            if (z4 || z5 || z2) {
                                this.recordWhenStill = true;
                                LiquidGlass.requestStillFrame(view);
                                return;
                            }
                            return;
                        }
                    }
                    boolean stepFade = stepFade();
                    boolean stepAdapt = stepAdapt();
                    if (stepAdapt) {
                        LiquidGlass.scheduleFrame(view);
                    }
                    if (!z4 && !z5 && !z && !z2 && !this.recordWhenStill && !stepFade && !stepAdapt) {
                        relightIfDue(view, view2);
                        return;
                    }
                    this.recordWhenStill = false;
                    if (stepFade) {
                        applyFade();
                        this.lastAlpha = this.baseAlpha * this.fade;
                        LiquidGlass.scheduleFrame(view);
                    }
                    this.toWindow.preConcat(this.canvasMatrix);
                    this.onScreen.set(this.region);
                    this.toWindow.mapRect(this.onScreen);
                    DisplayMetrics displayMetrics = view.getResources().getDisplayMetrics();
                    this.winW = displayMetrics.widthPixels;
                    this.winH = displayMetrics.heightPixels;
                    if (this.onScreen.right < 0.0f || this.onScreen.bottom < 0.0f || this.onScreen.left > displayMetrics.widthPixels || this.onScreen.top > displayMetrics.heightPixels) {
                        this.offScreen = true;
                        if (stepFade) {
                            if (fadeOffLogs < 5) {
                                fadeOffLogs++;
                                XLog.i("glass: a fade step taken for off screen at " + this.onScreen.toShortString() + " (window " + displayMetrics.widthPixels + "x" + displayMetrics.heightPixels + "), recorded all the same");
                            }
                        } else {
                            return;
                        }
                    }
                    System.arraycopy(this.current, 0, this.recorded, 0, 9);
                    recordPlaced();
                }
            }
        }

        void release() {
            this.drawn = false;
            this.adaptLum = Float.NaN;
            this.adaptGoal = Float.NaN;
            this.adaptMoving = false;
            this.lightGen = -1;
            this.offScreen = false;
            this.hidden = false;
            this.litX = 0.0f;
            this.litY = LiquidGlass.DEPTH;
            this.condense = LiquidGlass.DEPTH;
            this.lastCondense = LiquidGlass.DEPTH;
            this.lensPaint = false;
            this.lastSig = Long.MIN_VALUE;
            this.fadePending = false;
            this.fadeStart = 0L;
            this.fade = LiquidGlass.DEPTH;
            this.rimInShader = false;
            this.tintDrawn = false;
            this.sourceBitmap = null;
            this.lastSource = null;
            this.lensPaintObj.setShader(null);
            this.keyW = -1;
            this.lastW = -1;
            this.lastAlpha = -1.0f;
            this.lastPrepared = false;
            this.posW = -1;
            this.posH = -1;
            this.nodeMode = 0;
            this.node.discardDisplayList();
        }
    }
}
