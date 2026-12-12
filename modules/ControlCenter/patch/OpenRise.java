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
 * The motion runs on the time since the panel started to open. Closing
 * still follows the row spring q: after the opening has played the rows
 * lift by up to 46 pt as q falls.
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

    static float response(int row, int rows) {
        if (row < 0) return 0.49f;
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

    static float dy(CCView v, float q, float t, int row, int rows) {
        float closing = smooth((t - 0.35f) / 0.3f);
        return v.pt() * (bounce(t, response(row, rows)) - DROP * (1f - q) * closing);
    }

    private static float smooth(float x) {
        x = Math.max(0f, Math.min(1f, x));
        return x * x * (3f - 2f * x);
    }
}
