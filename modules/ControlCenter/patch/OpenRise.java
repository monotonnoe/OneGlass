/*
 * OneGlass — proprietary. Copyright (c) 2026 OneGlass. All rights reserved.
 * Licensed, not sold; see the LICENSE at the repository root. No reverse
 * engineering, derivative works or redistribution, including ports or
 * adaptations to other vendor firmwares such as Transsion HiOS / XOS / itel OS.
 */
package dev.flexy.controlcenter;

/**
 * Control Center opening motion, fitted frame by frame to an iOS 26 screen
 * recording (iPad, 30 fps), from the moment the background starts to dim.
 *
 * The content is thrown down from above: each row starts about 120 pt above
 * its place moving down at about 2370 pt/s, on a spring with damping 0.68.
 * It overshoots below its place and springs back up. Lower rows are slower
 * (response 0.57 s for the first grid row to 0.67 s for the last, 0.49 s for
 * the status row), so they sink deeper and settle later. Fit error about
 * 1 pt over the whole settle. The start is hidden by the fade.
 *
 * The motion runs on the time since the panel started to open, but only
 * as far as the panel itself has come (see dy): a slow pull follows the
 * finger instead. Closing follows the row spring q: the rows lift by up to
 * 46 pt as q falls.
 */
final class OpenRise {
    static final float X0 = -120f;
    static final float V0 = 2368f;
    static final float ZETA = 0.68f;
    static final float DROP = 46f;

    private OpenRise() {}

    static float scale(float q) {
        return 1f;
    }

    static float dx(CCView v, float q, float px) {
        return 0f;
    }

    static float response(int code) {
        if (code < 0) return 0.49f;
        int row = code >> 4, rows = code & 15;
        float f = rows > 1 ? Math.min(row, rows - 1) / (float) (rows - 1) : 0f;
        return 0.57f + 0.10f * f;
    }

    /** Offset in pt at t seconds after the open started (negative = above). */
    static float bounce(float t, float response) {
        if (t <= 0f) return X0;
        if (t >= 0.9f) return 0f;
        double w = 2.0 * Math.PI / response;
        double zw = ZETA * w;
        double wd = w * Math.sqrt(1.0 - ZETA * ZETA);
        double x = Math.exp(-zw * t)
                * (X0 * Math.cos(wd * t) + (V0 + zw * X0) / wd * Math.sin(wd * t));
        if (t > 0.6f) x *= 1f - smooth((t - 0.6f) / 0.3f);
        return (float) x;
    }

    /**
     * Row offset in px. code is row * 16 + rows (-1 for the status row);
     * prog is the panel's own progress, which follows the finger.
     *
     * The throw is weighted by how far the panel already is: a quick swipe
     * or a fling gets the whole bounce, while a slow pull keeps the rows on
     * the finger (they drop by up to 46 pt as their spring q rises) and
     * never plays the timed bounce over the home screen.
     */
    static float dy(CCView v, float q, float t, int code, float prog) {
        float throwIn = smooth((prog - 0.6f) / 0.4f);
        float closing = smooth((t - 0.35f) / 0.3f);
        float follow = -DROP * (1f - q);
        return v.pt() * (throwIn * bounce(t, response(code))
                + follow * (1f - throwIn * (1f - closing)));
    }

    private static float smooth(float x) {
        x = Math.max(0f, Math.min(1f, x));
        return x * x * (3f - 2f * x);
    }
}