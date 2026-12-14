package com.monotonnoe.oneglass.engine;

import android.app.Application;
import android.app.Instrumentation;
import android.app.WallpaperManager;
import android.content.pm.LauncherActivityInfo;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.graphics.drawable.AdaptiveIconDrawable;
import android.graphics.drawable.Drawable;
import android.view.View;
import android.widget.TextView;
import de.robv.android.xposed.IXposedHookLoadPackage;
import de.robv.android.xposed.XC_MethodHook;
import de.robv.android.xposed.XposedBridge;
import de.robv.android.xposed.callbacks.XC_LoadPackage;
import com.monotonnoe.oneglass.engine.SafeHook;
import java.io.File;
import java.io.FileOutputStream;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.util.HashSet;
import java.util.Set;

public final class Entry implements IXposedHookLoadPackage {
    private static final String ACTIVITY_INFO_WRAPPER = "com.honeyspace.common.wrapper.LauncherActivityInfoWrapper";
    private static final String ICON_VIEW = "com.honeyspace.ui.common.iconview.IconViewImpl";
    private static final String LAUNCHER = "com.sec.android.app.launcher";
    private static boolean installed;

    public void handleLoadPackage(XC_LoadPackage.LoadPackageParam loadPackageParam) {
        if ("com.samsung.android.biometrics.app.setting".equals(loadPackageParam.packageName)) {
            try {
                FingerprintIcon.install(loadPackageParam.classLoader);
                return;
            } catch (Throwable th) {
                XLog.e("fingerprint icon install failed", th);
                return;
            }
        }
        if ("com.android.systemui".equals(loadPackageParam.packageName) && "com.android.systemui".equals(loadPackageParam.processName)) {
            try {
                LockScreenDiag.install(loadPackageParam);
                LockGlass.install(loadPackageParam);
                LockNotifications.install(loadPackageParam.classLoader);
            } catch (Throwable th2) {
                XLog.e("lock screen install failed", th2);
            }
            try {
                LockBottom.install(loadPackageParam.classLoader);
            } catch (Throwable th3) {
                XLog.e("lock bottom install failed", th3);
            }
            try {
                LockButtons.install(loadPackageParam.classLoader);
            } catch (Throwable th4) {
                XLog.e("lock buttons install failed", th4);
            }
            try {
                HomeStatusBar.install(loadPackageParam.classLoader);
            } catch (Throwable th6) {
                XLog.e("home status bar install failed", th6);
            }
            try {
                NavHandle.install(loadPackageParam.classLoader);
                return;
            } catch (Throwable th5) {
                XLog.e("navigation handle install failed", th5);
                return;
            }
        }
        if (LAUNCHER.equals(loadPackageParam.packageName) && LAUNCHER.equals(loadPackageParam.processName) && !installed) {
            installed = true;
            try {
                File file = new File(loadPackageParam.appInfo.dataDir);
                Config.load(new File(file, "files/oneglass.conf"));
                Settings.loadLocal(file);
                resetIconCacheIfStale(file);
                hookBadges();
                hookShortcutBadge(loadPackageParam.classLoader);
                BadgeColors.install(loadPackageParam.classLoader);
                if (Config.glassIcons) {
                    hookIconFactory(loadPackageParam.classLoader);
                }
                if (Config.blur) {
                    hookIconView(loadPackageParam.classLoader);
                    hookWallpaperOffsets();
                    hookWallpaperZoom(loadPackageParam.classLoader);
                    CellGlass.install(loadPackageParam.classLoader);
                    hookSearchBars();
                }
                XposedBridge.hookAllMethods(Instrumentation.class, "callApplicationOnCreate", SafeHook.after("callApplicationOnCreate", Entry$$Lambda$1.instance));
                XLog.i("installed in " + loadPackageParam.processName + " [" + Config.VERSION + "]");
            } catch (Throwable th6) {
                XLog.e("install failed", th6);
            }
        }
    }

    static /* synthetic */ void lam$handleLoadPackage$0(XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
        if (methodHookParam.args.length > 0 && (methodHookParam.args[0] instanceof Application)) {
            Settings.install((Application) methodHookParam.args[0]);
            HomeLink.install((Application) methodHookParam.args[0]);
            if (Config.blur) {
                LockLink.install((Application) methodHookParam.args[0]);
                LiquidGlass.install((Application) methodHookParam.args[0]);
            }
        }
    }

    private static void resetIconCacheIfStale(File dataDir) {
        File sig = new File(dataDir, "files/oneglass.sig");
        String want = Config.signature();
        try {
            if (sig.isFile()) {
                String have = new String(Files.readAllBytes(sig.toPath()), StandardCharsets.UTF_8);
                if (want.equals(have)) return;
            }
            File db = new File(dataDir, "databases");
            int removed = 0;
            for (String name : new String[]{"Icon.db", "Icon.db-wal", "Icon.db-shm",
                    "Icon.db-journal"}) {
                File f = new File(db, name);
                if (f.exists() && f.delete()) removed++;
            }
            File parent = sig.getParentFile();
            if (parent != null && !parent.isDirectory()) parent.mkdirs();
            try (FileOutputStream out = new FileOutputStream(sig)) {
                out.write(want.getBytes(StandardCharsets.UTF_8));
            }
            XLog.i("icon cache reset (" + removed + " files), signature " + want);
        } catch (Throwable t) {
            XLog.e("icon cache reset failed", t);
        }
    }

    private static void hookIconFactory(ClassLoader cl) throws ClassNotFoundException {
        Class<?> wrapper = Class.forName(ACTIVITY_INFO_WRAPPER, false, cl);
        // hookAllMethods: hookMethod's return type differs between LSPosed builds.
        Set<?> hooks = XposedBridge.hookAllMethods(wrapper, "semGetBadgedIconForIconTray",
                SafeHook.after("semGetBadgedIconForIconTray", p -> {
                Object result = p.getResult();
                if (!(result instanceof Drawable) || !(p.args[0] instanceof LauncherActivityInfo)) {
                    return;
                }
                LauncherActivityInfo info = (LauncherActivityInfo) p.args[0];
                int density = p.args.length > 1 && p.args[1] instanceof Integer
                        ? (Integer) p.args[1] : 0;
                Drawable glass = glassIcon(info, density, (Drawable) result);
                if (glass != null) p.setResult(glass);
            }));
        XLog.i("icon factory hooks: " + (hooks == null ? 0 : hooks.size()));
    }

    private static Drawable glassIcon(LauncherActivityInfo info, int density, Drawable themed) {
        Drawable raw;
        try {
            raw = info.getIcon(density);
        } catch (Throwable t) {
            return null;
        }
        GlassIconDrawable glass;
        if (raw instanceof AdaptiveIconDrawable) {
            glass = new GlassIconDrawable(themed, (AdaptiveIconDrawable) raw);
        } else if (raw != null && Config.legacyGlass) {
            // Legacy bitmap icons have no separable foreground: shown see-through instead.
            glass = new GlassIconDrawable(themed, raw);
        } else {
            return null;
        }
        try {
            glass.tag = String.valueOf(info.getLabel());
        } catch (Throwable ignored) {
            // The name is only for the log.
        }
        return glass;
    }

    private static void hookBadges() {
        try {
            Class<?> pm = Class.forName("android.app.ApplicationPackageManager");
            StringBuilder names = new StringBuilder();
            java.util.Set<String> seen = new java.util.HashSet<>();
            int n = 0;
            for (java.lang.reflect.Method m : pm.getDeclaredMethods()) {
                if (!m.getName().contains("Badged") || !seen.add(m.getName())) continue;
                Class<?>[] types = m.getParameterTypes();
                if (types.length == 0 || !Drawable.class.isAssignableFrom(types[0])
                        || !Drawable.class.isAssignableFrom(m.getReturnType())) {
                    continue;
                }
                Set<?> h = XposedBridge.hookAllMethods(pm, m.getName(),
                        SafeHook.before(m.getName(), p -> {
                            if (Config.hideBadges && p.args.length > 0
                                    && p.args[0] instanceof Drawable) {
                                p.setResult(p.args[0]);
                            }
                        }));
                names.append(' ').append(m.getName());
                n += h == null ? 0 : h.size();
            }
            XLog.i("badge hooks: " + n + names);
        } catch (Throwable t) {
            XLog.e("badge hooks", t);
        }
    }

    /**
     * 9.29: One UI Home 8.5 badges the icons of Secure Folder's apps (and work apps) itself, not
     * through the package manager: AppShortcutBadge draws the picture it builds, then its
     * drawSmallIcon(Canvas) paints the small folder in the corner (BadgeType.getBadgeIcon, 0.444
     * of the icon). With "hide badges" that corner is not painted.
     */
    private static void hookShortcutBadge(ClassLoader cl) {
        try {
            Class<?> c = Class.forName("com.honeyspace.ui.common.iconview.AppShortcutBadge", false, cl);
            Set<?> h = XposedBridge.hookAllMethods(c, "drawSmallIcon",
                    SafeHook.before("shortcut badge", p -> {
                        if (Config.hideBadges) p.setResult(null);
                    }));
            int n = h == null ? 0 : h.size();
            // 9.30: drawSmallIcon is private and small enough for ART to compile into its caller,
            // where a hook on it is never reached. The picture it draws comes from the badge
            // type's getBadgeIcon (a virtual call on the enum's subclass): an empty one there.
            for (String type : new String[]{"SECURE_FOLDER", "WORK_APP"}) {
                try {
                    Class<?> k = Class.forName(c.getName() + "$BadgeType$" + type, false, cl);
                    Set<?> g = XposedBridge.hookAllMethods(k, "getBadgeIcon",
                            SafeHook.before("shortcut badge " + type, p -> {
                                if (Config.hideBadges) p.setResult(new android.graphics.drawable.ColorDrawable(0));
                            }));
                    n += g == null ? 0 : g.size();
                } catch (Throwable t) {
                    XLog.e("shortcut badge " + type, t);
                }
            }
            XLog.i("shortcut badge hooks: " + n);
        } catch (Throwable t) {
            XLog.e("shortcut badge", t);
        }
    }

    private static void hookDimEffect(Class<?> iconView) {
        int n = 0;
        for (Class<?> k = iconView; k != null && k != TextView.class; k = k.getSuperclass()) {
            for (java.lang.reflect.Method m : k.getDeclaredMethods()) {
                if (java.lang.reflect.Modifier.isAbstract(m.getModifiers())
                        || m.getParameterTypes().length != 0
                        || m.getReturnType() != boolean.class) {
                    continue;
                }
                String name = m.getName();
                final boolean result;
                if (name.equals("isSupportDimEffect")) {
                    result = false;
                } else if (name.equals("getDisableDimEffect")) {
                    result = true;
                } else {
                    continue;
                }
                Set<?> h = XposedBridge.hookAllMethods(k, name, SafeHook.before(name, p -> {
                    if (p.args.length == 0) p.setResult(result);
                }));
                n += h == null ? 0 : h.size();
            }
        }
        XLog.i("icon dim effect hooks: " + n);
    }

    private static void hookSearchBars() {
        XposedBridge.hookAllMethods(View.class, "setBackgroundDrawable",
                SafeHook.before("setBackgroundDrawable", p -> {
                    if (p.args.length == 1 && (p.args[0] == null
                            || p.args[0] instanceof Drawable)) {
                        View v = (View) p.thisObject;
                        p.args[0] = FolderGlass.wrap(v, SearchGlass.wrap(v, (Drawable) p.args[0]));
                    }
                }));
    }

    private static void hookWallpaperOffsets() {
        XposedBridge.hookAllMethods(WallpaperManager.class, "setWallpaperOffsets",
                SafeHook.after("setWallpaperOffsets", p -> {
                    if (p.args.length == 3 && p.args[1] instanceof Float
                            && p.args[2] instanceof Float) {
                        LiquidGlass.onWallpaperOffsets((Float) p.args[1], (Float) p.args[2]);
                    }
                }));
    }

    private static void hookWallpaperZoom(ClassLoader cl) {
        Class<?> animator;
        try {
            animator = Class.forName("com.honeyspace.transition.anim.WallpaperAnimator", false,
                    cl);
        } catch (Throwable t) {
            XLog.i("no wallpaper zoom to follow: " + t);
            return;
        }
        java.lang.reflect.Field surfaceField = null;
        try {
            surfaceField = animator.getDeclaredField("wallpaperSurface");
            surfaceField.setAccessible(true);
        } catch (Throwable t) {
            XLog.i("no WallpaperAnimator.wallpaperSurface: " + t);
        }
        final java.lang.reflect.Field surface = surfaceField;
        Set<?> scale = XposedBridge.hookAllMethods(animator, "setWallpaperScale",
                SafeHook.before("setWallpaperScale", p -> {
                    if (p.args.length != 3 || !(p.args[1] instanceof Float)
                            || !(p.args[2] instanceof android.graphics.Rect)) {
                        return;
                    }
                    // No surface: One UI scales nothing either.
                    if (surface != null && surface.get(p.thisObject) == null) return;
                    android.graphics.Rect b = (android.graphics.Rect) p.args[2];
                    // Rect#centerX/Y, as One UI's Matrix#setScale pivot.
                    LiquidGlass.onWallpaperZoom((Float) p.args[1], b.centerX(), b.centerY());
                }));
        Set<?> end = XposedBridge.hookAllMethods(animator, "destroyWallpaperSurface",
                SafeHook.after("destroyWallpaperSurface",
                        p -> LiquidGlass.onWallpaperZoom(1f, 0f, 0f)));
        XLog.i("wallpaper zoom hooks: " + (scale == null ? 0 : scale.size()) + "+"
                + (end == null ? 0 : end.size()));
    }

    private static void hookFolderIcon(ClassLoader classLoader, Class<?> cls) {
        Class<?> cls2;
        SafeHook.Body body;
        SafeHook.Body body2;
        Set set = null;
        try {
            cls2 = Class.forName("com.honeyspace.ui.common.iconview.FolderIconViewImpl", false, classLoader);
        } catch (ClassNotFoundException e) {
            cls2 = null;
        }
        if (cls2 != null) {
            body2 = Entry$$Lambda$9.instance;
            set = XposedBridge.hookAllMethods(cls2, "onDraw", SafeHook.before("folder onDraw", body2));
        }
        if (cls2 != null && set != null && !set.isEmpty()) {
            XposedBridge.hookAllMethods(cls2, "onDraw", SafeHook.after("folder onDraw end", Entry$$Lambda$10.instance));
        }
        if (set == null || set.isEmpty()) {
            set = XposedBridge.hookAllMethods(cls, "onDraw", SafeHook.before("icon onDraw", Entry$$Lambda$11.instance));
            body = Entry$$Lambda$12.instance;
            XposedBridge.hookAllMethods(cls, "onDraw", SafeHook.after("icon onDraw end", body));
        } else {
            cls = cls2;
        }
        XLog.i("folder icon glass hooks: " + (set == null ? 0 : set.size()) + " on " + (cls == null ? "nothing" : cls.getName()));
    }

    static /* synthetic */ void lam$hookFolderIcon$10(XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
        if (methodHookParam.thisObject.getClass().getSimpleName().startsWith("FolderIcon")) {
            drawFolderGlass(methodHookParam);
        }
    }

    static /* synthetic */ void lam$hookFolderIcon$11(XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
        IconBlur.folderDrawn(methodHookParam.thisObject);
    }

    static void drawFolderGlass(de.robv.android.xposed.XC_MethodHook.MethodHookParam p) {
        if (p.args.length == 1 && p.args[0] instanceof android.graphics.Canvas
                && p.thisObject instanceof TextView) {
            IconBlur.drawFolderIconGlass((TextView) p.thisObject,
                    (android.graphics.Canvas) p.args[0]);
        }
    }

    private static void hookIconView(ClassLoader classLoader) throws ClassNotFoundException {
        Class<?> cls = Class.forName(ICON_VIEW, false, classLoader);
        Set hookAllMethods = XposedBridge.hookAllMethods(cls, "setCompoundDrawable", SafeHook.before("setCompoundDrawable", Entry$$Lambda$13.lambdaFactory$(cls)));
        int size = hookAllMethods == null ? 0 : hookAllMethods.size();
        XLog.i("icon view hooks: " + size);
        try {
            hookFolderIcon(classLoader, cls);
        } catch (Throwable th) {
            XLog.e("folder icon glass", th);
        }
        try {
            FolderPreview.installHooks(classLoader);
        } catch (Throwable th2) {
            XLog.e("folder preview", th2);
        }
        try {
            FolderDiag.install(classLoader);
        } catch (Throwable th3) {
            XLog.e("folder diag", th3);
        }
        try {
            hookDimEffect(cls);
        } catch (Throwable th4) {
            XLog.e("icon dim effect", th4);
        }
        if (size <= 0) {
            StringBuilder sb = new StringBuilder();
            for (Class<?> cls2 = cls; cls2 != null && cls2 != TextView.class; cls2 = cls2.getSuperclass()) {
                for (Method method : cls2.getDeclaredMethods()) {
                    Class<?>[] parameterTypes = method.getParameterTypes();
                    int length = parameterTypes.length;
                    int i = 0;
                    while (true) {
                        if (i >= length) {
                            break;
                        }
                        if (!Drawable.class.isAssignableFrom(parameterTypes[i])) {
                            i++;
                        } else {
                            sb.append(' ').append(cls2.getSimpleName()).append('#').append(method.getName()).append('/').append(method.getParameterTypes().length);
                            break;
                        }
                    }
                }
            }
            XLog.i("no setCompoundDrawable in com.honeyspace.ui.common.iconview.IconViewImpl; methods with a Drawable:" + ((Object) sb));
            int i2 = 0;
            for (String str : new String[]{"setCompoundDrawables", "setCompoundDrawablesRelative"}) {
                Set hookAllMethods2 = XposedBridge.hookAllMethods(TextView.class, str, SafeHook.before(str, Entry$$Lambda$14.lambdaFactory$(cls)));
                i2 += hookAllMethods2 == null ? 0 : hookAllMethods2.size();
            }
            XLog.i("icon view fallback hooks on TextView: " + i2);
        }
    }

    static /* synthetic */ void lam$hookIconView$12(Class cls, XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
        if (methodHookParam.thisObject.getClass() == cls && methodHookParam.args.length == 1 && (methodHookParam.args[0] instanceof Drawable)) {
            methodHookParam.args[0] = IconBlur.wrap((TextView) methodHookParam.thisObject, (Drawable) methodHookParam.args[0]);
        }
    }

    static /* synthetic */ void lam$hookIconView$13(Class cls, XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
        if (methodHookParam.thisObject.getClass() == cls && methodHookParam.args.length == 4) {
            int i = 0;
            int i2 = methodHookParam.args[1] instanceof Drawable ? 1 : -1;
            while (i2 < 0 && i < 4) {
                int i3 = methodHookParam.args[i] instanceof Drawable ? i : i2;
                i++;
                i2 = i3;
            }
            if (i2 >= 0) {
                methodHookParam.args[i2] = IconBlur.wrap((TextView) methodHookParam.thisObject, (Drawable) methodHookParam.args[i2]);
            }
        }
    }
}
