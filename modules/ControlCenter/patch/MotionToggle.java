/*
 * OneGlass — proprietary. Copyright (c) 2026 OneGlass. All rights reserved.
 * Licensed, not sold; see the LICENSE at the repository root. No reverse
 * engineering, derivative works or redistribution, including ports or
 * adaptations to other vendor firmwares such as Transsion HiOS / XOS / itel OS.
 */
package dev.flexy.controlcenter;

import android.app.Activity;
import android.content.SharedPreferences;

/** Added by a local patch: the "Старые анимации" switch in the settings app, under the motion switch (Motion). */
final class MotionToggle implements GlassToggle.Listener {
    private final Activity activity;

    private MotionToggle(Activity activity) {
        this.activity = activity;
    }

    static void add(Activity activity, Object card) {
        try {
            Object rows = field(activity, "rows");
            boolean on = prefs(activity).getInt("legacy_motion", 0) != 0;
            java.lang.reflect.Method toggle = null;
            for (java.lang.reflect.Method m : rows.getClass().getDeclaredMethods()) {
                if (m.getName().equals("toggleRow") && m.getParameterTypes().length == 5) {
                    toggle = m;
                }
            }
            toggle.setAccessible(true);
            toggle.invoke(rows, card, Lang.t("Старые анимации", "Old animations"),
                Lang.t("Как было до анимаций iOS 27 (Glasmio): пружины, отклик на касание, задержки",
                    "As before the iOS 27 motion (Glasmio): springs, touch response, delays"),
                on, new MotionToggle(activity));
        } catch (Throwable th) {
            XLog.e("legacy motion row", th);
        }
    }

    @Override
    public void onChanged(boolean on) {
        try {
            prefs(activity).edit().putInt("legacy_motion", on ? 1 : 0).commit();
            activity.getContentResolver().notifyChange(
                android.net.Uri.parse("content://dev.flexy.controlcenter.settings"), null);
        } catch (Throwable th) {
            XLog.e("legacy motion set", th);
        }
    }

    private static SharedPreferences prefs(Activity a) {
        return a.getSharedPreferences("controlcenter", 0);
    }

    private static Object field(Object o, String name) throws Exception {
        java.lang.reflect.Field f = o.getClass().getDeclaredField(name);
        f.setAccessible(true);
        return f.get(o);
    }
}