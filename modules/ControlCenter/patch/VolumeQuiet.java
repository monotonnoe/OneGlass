/*
 * OneGlass — proprietary. Copyright (c) 2026 OneGlass. All rights reserved.
 * Licensed, not sold; see the LICENSE at the repository root. No reverse
 * engineering, derivative works or redistribution, including ports or
 * adaptations to other vendor firmwares such as Transsion HiOS / XOS / itel OS.
 */
package dev.flexy.controlcenter;

import de.robv.android.xposed.XC_MethodHook;
import de.robv.android.xposed.XposedBridge;

/**
 * Added by a local patch (3.14). While Control Center is open, One UI's own volume panel does
 * not come up at the screen's edge for the volume keys: Control Center's slider shows the
 * change itself. VolumeDialogControllerImpl$C hands the requests to every volume dialog (One
 * UI's SamsungVolumeDialogImpl, a Sound Assistant plugin): a show and a key's panel are
 * dropped there while Control Center is shown; the volume itself changes as before.
 */
final class VolumeQuiet {
    private static final String CALLBACKS = "com.android.systemui.volume.VolumeDialogControllerImpl$C";
    private static boolean logged;

    private VolumeQuiet() {
    }

    static void install(ClassLoader cl) {
        try {
            Class<?> c = Class.forName(CALLBACKS, false, cl);
            XC_MethodHook quiet = new XC_MethodHook() {
                @Override
                protected void beforeHookedMethod(MethodHookParam p) {
                    try {
                        if (CCHost.shown()) {
                            if (!logged) {
                                logged = true;
                                XLog.i("volume quiet: One UI's volume panel kept away while Control Center is open");
                            }
                            p.setResult(null);
                        }
                    } catch (Throwable t) {
                        // as One UI does
                    }
                }
            };
            int n = XposedBridge.hookAllMethods(c, "onShowRequested", quiet).size();
            n += XposedBridge.hookAllMethods(c, "onKeyEvent", quiet).size();
            XLog.i("volume quiet: " + n + " hooks");
        } catch (Throwable t) {
            XLog.e("volume quiet: no " + CALLBACKS, t);
        }
    }
}