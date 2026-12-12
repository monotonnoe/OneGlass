package dev.flexy.controlcenter;

/**
 * Control Center opening motion, fitted to an iOS 26 screen recording
 * (iPad, 30 fps). The rows drop in from about 46 pt above their place on
 * the row spring (response 0.56 s, damping 0.72) while they fade in
 * (time constant 0.1 s). In the recording the content then overshoots
 * below its place while the finger keeps pulling and springs back up;
 * that part is the existing stretch.
 *
 * q is the row's spring progress (0 closed, 1 open).
 */
final class OpenRise {
    static final float DROP = 46f;

    private OpenRise() {}

    static float scale(float q) {
        return 1f;
    }

    static float dx(CCView v, float q, float px) {
        return 0f;
    }

    static float dy(CCView v, float q, float py) {
        return -DROP * v.pt() * (1f - q);
    }
}
