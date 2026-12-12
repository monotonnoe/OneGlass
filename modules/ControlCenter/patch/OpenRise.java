package dev.flexy.controlcenter;

/**
 * Control Center opening motion, fitted to an iOS 26 screen recording
 * (iPad, 30 fps). The content fades in (time constant 0.1 s) while the whole
 * grid rises from about 46 pt below and settles from 1.05x scale to 1x,
 * anchored at the grid's centre, on the row spring (response 0.56 s,
 * damping 0.72, about 1 pt overshoot).
 *
 * q is the row's spring progress (0 closed, 1 open). The row RenderNodes
 * already use the stretch pivot (top corner of the grid), so the centre
 * anchor is reached by compensating translation: scaling by s about P
 * equals scaling about C plus (P - C)(1 - s).
 */
final class OpenRise {
    static final float RISE = 46f;
    static final float SCALE = 0.05f;

    private OpenRise() {}

    static float scale(float q) {
        return 1f + SCALE * (1f - q);
    }

    static float dx(CCView v, float q, float px) {
        try {
            float cx = 0.5f * (v.gridLeft() + v.gridRight());
            return (cx - px) * (1f - scale(q));
        } catch (Throwable t) {
            return 0f;
        }
    }

    static float dy(CCView v, float q, float py) {
        float rise = RISE * v.pt() * (1f - q);
        try {
            float cy = py + 0.5f * (v.gridBottom() - v.gridTop());
            return rise + (cy - py) * (1f - scale(q));
        } catch (Throwable t) {
            return rise;
        }
    }
}
