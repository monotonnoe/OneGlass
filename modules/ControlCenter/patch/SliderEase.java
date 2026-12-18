/*
 * OneGlass — proprietary. Copyright (c) 2026 OneGlass. All rights reserved.
 * Licensed, not sold; see the LICENSE at the repository root. No reverse
 * engineering, derivative works or redistribution, including ports or
 * adaptations to other vendor firmwares such as Transsion HiOS / XOS / itel OS.
 */
package dev.flexy.controlcenter;

import java.util.WeakHashMap;

/**
 * Added by a local patch (3.14). The volume and brightness sliders glide to a value set from
 * outside (the volume keys, auto brightness, another app) instead of jumping to it, as iOS's
 * do: a critically damped spring (about 0.3 s) from what is shown to the new value. Under the
 * finger the slider is the finger's; before Control Center is fully open it shows the value
 * at once (nothing glides in as it opens).
 */
final class SliderEase {
    private static final class Ease {
        float x;
        float v;
    }

    private static final WeakHashMap<Object, Ease> SHOWN = new WeakHashMap<>();
    /** The spring's angular frequency (rad/s): critically damped, settled in about 0.3 s. */
    private static final float W = (float) (2.0 * Math.PI / 0.32);

    private SliderEase() {
    }

    private static boolean open() {
        try {
            return CCHost.shown() && ControlCenter.expansion >= 0.9f;
        } catch (Throwable t) {
            return false;
        }
    }

    /** What the slider shows for the value {@code target} (not under the finger). */
    static float shown(Object slider, float target) {
        Ease e = SHOWN.get(slider);
        if (e == null || !open()) {
            if (e != null) {
                e.x = target;
                e.v = 0f;
            }
            return target;
        }
        return e.x;
    }

    /** One frame ({@code dt} s); true while it still glides. {@code drag} < 0: not dragged. */
    static boolean step(Object slider, float drag, float target, float dt) {
        Ease e = SHOWN.get(slider);
        if (e == null) {
            e = new Ease();
            e.x = drag >= 0f ? drag : target;
            SHOWN.put(slider, e);
            return false;
        }
        if (drag >= 0f || !open() || Float.isNaN(target)) {
            e.x = drag >= 0f ? drag : target;
            e.v = 0f;
            return false;
        }
        float d = target - e.x;
        if (Math.abs(d) < 5e-4f && Math.abs(e.v) < 0.01f) {
            e.x = target;
            e.v = 0f;
            return false;
        }
        float t = Math.max(0f, Math.min(dt, 1f / 30f));
        int n = 4;
        float h = t / n;
        for (int i = 0; i < n; i++) {
            float a = W * W * (target - e.x) - 2f * W * e.v;
            e.v += a * h;
            e.x += e.v * h;
        }
        return true;
    }
}