/*
 * OneGlass — proprietary. Copyright (c) 2026 OneGlass. All rights reserved.
 * Licensed, not sold; see the LICENSE at the repository root. No reverse
 * engineering, derivative works or redistribution, including ports or
 * adaptations to other vendor firmwares such as Transsion HiOS / XOS / itel OS.
 */
package dev.flexy.controlcenter;

import android.graphics.Path;
import android.graphics.RectF;

/**
 * Added by a local patch (3.11): iOS's capsule ends, measured on the user's iOS Control Center
 * screenshot. The sliders' ends are not half circles: both ends fit, 20 % better than a circle,
 * a superellipse of exponent {@link #N} whose corner box reaches {@link #LONG} of the half width
 * along the long side (the shoulders a little fuller, the join into the straight side softer).
 *
 * Glass.corner's calls come here (the shaders' sdRound takes the longer box as cr.y beyond the
 * short half side), and the fills' paths through {@link #path}, so the glass and its fill keep
 * one outline. Circles (w = h) and rounded rectangles keep the module's own corners.
 */
final class Capsule {
    static final float LONG = 1.10f;
    static final float N = 2.15f;
    private static final int STEPS = 24;

    /**
     * Added (3.27): while set, continuous shapes are Apple's own curve, not a superellipse fit.
     * The fills take {@link ContinuousCorners} as it is (a capsule: the long sides extended, the
     * ends not; a rounded rectangle: both sides extended), and the shaders get corner n = -1
     * (capsule) or -2 (rounded rectangle, sides at least 4 r): sdRound then adds to the plain
     * round shape the curve's own departure from it, -1.6089 % of r at 82.45 degrees from the
     * side's normal, as a two-sided Gaussian (widths 0.22127 and 0.17801 rad; error under
     * 0.0006 r). Measured on the user's iOS connectivity panel: tiles and rows fit this curve
     * with r 29.67 pt and h/2 (rms 0.37 and 0.39 px at 3x; circles 0.55, the superellipse fits
     * 0.46 and 0.50). ConnExpanded and the connectivity page (ConnectivityModule.drawList, 3.28) set it around their glass calls only.
     */
    static boolean exact;

    private Capsule() {
    }

    private static boolean capsule(float w, float h, float r) {
        float half = 0.5f * Math.min(w, h);
        return r >= half * 0.98f && Math.abs(w - h) > 1f && half > 0f;
    }

    /** As Glass.corner: {r, a, n} for the shaders (a past the short half side: the capsule's ends). */
    static void corner(float w, float h, float r, boolean continuous, float[] out) {
        float half = 0.5f * Math.min(w, h);
        float rr = Math.max(0f, Math.min(r, half));
        float a = rr;
        float n = 2f;
        if (exact && continuous && rr > 0f && (capsule(w, h, rr) || half >= 2f * rr)) {
            n = capsule(w, h, rr) ? -1f : -2f;
        } else if (continuous && rr > 0f) {
            if (capsule(w, h, rr)) {
                a = Math.min(rr * LONG, 0.5f * Math.max(w, h));
                n = N;
            } else {
                float ext = Math.max(0f, Math.min(1f, (half - rr) / rr));
                a = rr * (1f + ext * 0.6666667f);
                n = (float) (Math.log(2.0) / -Math.log(1.0 - 0.29289 * rr / a));
            }
        }
        out[0] = rr;
        out[1] = a;
        out[2] = n;
    }

    /** As ContinuousCorners.path, with iOS's ends for a capsule. */
    static Path path(Path p, RectF b, float r) {
        if (exact) {
            return ContinuousCorners.path(p, b, r);
        }
        float w = b.width();
        float h = b.height();
        if (!capsule(w, h, Math.min(r, 0.5f * Math.min(w, h)))) {
            return ContinuousCorners.path(p, b, r);
        }
        p.rewind();
        boolean tall = h > w;
        float hs = 0.5f * Math.min(w, h);
        float ax = hs;
        float ay = Math.min(hs * LONG, 0.5f * Math.max(w, h));
        float e = 2f / N;
        // corners in the shape's own frame: u across (−ax..ax), v along from an end's tip
        float cu = tall ? b.centerX() : b.centerY();
        float v0 = tall ? b.top : b.left;
        float v1 = tall ? b.bottom : b.right;
        boolean first = true;
        // the first end, from one side across the tip to the other
        for (int i = 0; i <= 2 * STEPS; i++) {
            double t = Math.PI * i / (2 * STEPS);
            double c = Math.cos(t);
            double s = Math.sin(t);
            float u = (float) (-Math.signum(c) * Math.pow(Math.abs(c), e)) * ax;
            float v = v0 + ay - (float) Math.pow(Math.abs(s), e) * ay;
            first = put(p, tall, cu + u, v, first);
        }
        // the other end, back across
        for (int i = 0; i <= 2 * STEPS; i++) {
            double t = Math.PI * i / (2 * STEPS);
            double c = Math.cos(t);
            double s = Math.sin(t);
            float u = (float) (Math.signum(c) * Math.pow(Math.abs(c), e)) * ax;
            float v = v1 - ay + (float) Math.pow(Math.abs(s), e) * ay;
            first = put(p, tall, cu + u, v, first);
        }
        p.close();
        return p;
    }

    private static boolean put(Path p, boolean tall, float u, float v, boolean first) {
        float x = tall ? u : v;
        float y = tall ? v : u;
        if (first) {
            p.moveTo(x, y);
        } else {
            p.lineTo(x, y);
        }
        return false;
    }
}