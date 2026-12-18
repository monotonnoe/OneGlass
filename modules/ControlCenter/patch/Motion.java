/*
 * OneGlass — proprietary. Copyright (c) 2026 OneGlass. All rights reserved.
 * Licensed, not sold; see the LICENSE at the repository root. No reverse
 * engineering, derivative works or redistribution, including ports or
 * adaptations to other vendor firmwares such as Transsion HiOS / XOS / itel OS.
 */
package dev.flexy.controlcenter;

import android.animation.TimeInterpolator;
import android.animation.ValueAnimator;

/**
 * 2.97 (from ControlCenter73.zip). iOS 27 motion values recovered by Glasmio (github.com/NEORUAA/Glasmio, see
 * PLAN-glasmio-motion.md), and the switch back to the module's previous motion ("Старые анимации", pref
 * legacy_motion; it travels to System UI as bit 2 of the settings provider's ios_motion column).
 *
 * UIKit spring convention: unit mass, stiffness (2π/response)², damping 2ζ√stiffness.
 */
final class Motion {
    /** True: the module's previous animations (as before the Glasmio values). */
    static volatile boolean legacy;

    // Sheet (UISheetInteraction).
    static final float SHEET_RESPONSE = 0.3441442326f;
    static final float SHEET_DAMPING = 1.0f;
    static final float SHEET_FAST_DAMPING = 0.8f;
    static final float SHEET_FAST_SPEED_PT = 1000.0f;
    static final float SHEET_MIN_SPEED_PT = 250.0f;
    static final float SHEET_PROJECTION = 0.099f;
    static final float RUBBER = 0.55f;
    // Navigation (_UIFluidParallaxTransitionSettings).
    static final float NAV_RESPONSE = 0.3f;
    static final float NAV_RELEASE_DAMPING = 0.85f;
    static final float NAV_PROGRAM_DAMPING = 1.0f;
    static final float NAV_COMMIT_PT = 187.5f;
    static final float NAV_DURATION = 0.35f;
    // AnimationKit regular content spring (menus, layout changes).
    static final float CONTENT_RESPONSE = 0.3f;
    static final float CONTENT_DAMPING = 0.8f;
    // Segmented control lens, LargeVariant.
    static final float SEGMENT_RESPONSE = 0.25f;

    private Motion() {
    }

    static float stiffness(float response) {
        double w = 2.0 * Math.PI / response;
        return (float) (w * w);
    }

    static float damping(float response, float zeta) {
        return (float) (2.0 * zeta * Math.sqrt(stiffness(response)));
    }

    // ---- Glass.Spring.animateTo: the control center's springs by their (response, damping) pair ----

    private static final float[][] MAP = {
        // old response, old damping, new response, new damping
        {0.20f, 0.80f, 0.19869176f, 1.0f},   // press in (tiles, buttons): DampedDragAnimation spring(1, 1000)
        {0.35f, 0.60f, 0.19869176f, 1.0f},   // press out: same spec on release
        {0.42f, 0.82f, NAV_RESPONSE, NAV_RELEASE_DAMPING}, // page swipe release
        {0.32f, 1.00f, NAV_RESPONSE, NAV_PROGRAM_DAMPING}, // page swipe, programmatic
        {0.45f, 0.72f, SHEET_RESPONSE, SHEET_DAMPING},     // scroll to a page (detent)
        {0.30f, 0.65f, 0.5f, 0.7f},           // slider band release: control lens unlift
        {0.32f, 0.86f, CONTENT_RESPONSE, CONTENT_DAMPING}, // menu resize
        {0.38f, 0.82f, CONTENT_RESPONSE, CONTENT_DAMPING}, // panel (expanded module) open
        {0.23f, 0.82f, CONTENT_RESPONSE, CONTENT_DAMPING}, // connectivity expanded open
    };

    private static int find(float r, float d) {
        for (int i = 0; i < MAP.length; i++) {
            if (Math.abs(MAP[i][0] - r) < 1e-4f && Math.abs(MAP[i][1] - d) < 1e-4f) {
                return i;
            }
        }
        return -1;
    }

    static float springResponse(float r, float d) {
        if (legacy) {
            return r;
        }
        int i = find(r, d);
        return i < 0 ? r : MAP[i][2];
    }

    /**
     * Android's "Remove animations" (animator duration scale 0) as iOS's Reduce Motion: springs without overshoot,
     * the tiles fade in without the drop (PanelSpring.dropIn).
     */
    static boolean reduced() {
        try {
            return !ValueAnimator.areAnimatorsEnabled();
        } catch (Throwable th) {
            return false;
        }
    }

    static float springDamping(float r, float d) {
        if (reduced()) {
            return 1.0f;
        }
        if (legacy) {
            return d;
        }
        int i = find(r, d);
        return i < 0 ? d : MAP[i][3];
    }

    /** Panel.close: AnimationKit content spring too (was 0.3 s, ζ 1). */
    static float closeResponse(float r) {
        return legacy ? r : CONTENT_RESPONSE;
    }

    static float closeDamping(float d) {
        return legacy ? d : CONTENT_DAMPING;
    }

    // ---- notification center ----

    /** Row springs (NotifCenter.stepRows): position/height/scale. */
    static float rowK() {
        return legacy ? 60.0f : stiffness(CONTENT_RESPONSE);
    }

    static float rowC() {
        if (reduced()) {
            return (float) (2.0 * Math.sqrt(rowK()));
        }
        return legacy ? 11.6f : damping(CONTENT_RESPONSE, CONTENT_DAMPING);
    }

    /** Tiles' start delay when arriving from the notifications (ms). */
    static float tileDelay() {
        return legacy ? 50.0f : 0.0f;
    }

    /** The Priority/Recent pill: the segmented control lens' critical spring, response 0.25 s. */
    static void segment(ValueAnimator anim) {
        if (!legacy) {
            spring(anim, SEGMENT_RESPONSE, 1.0f, 0.0f);
        }
    }

    /** Rubber band past an end: visible excess for raw excess x and extent e. */
    static float rubber(float x, float e) {
        if (e <= 0.0f) {
            return 0.0f;
        }
        float s = Math.signum(x);
        float a = Math.abs(x);
        return s * e * (1.0f - 1.0f / (a / e * RUBBER + 1.0f));
    }

    /**
     * Interpolator + duration for a 0→1 spring (unit mass, damping ratio zeta ≤ 1 or critical), with the start
     * velocity normalized to the distance (1/s). Ends at UIKit's 0.001 tolerance.
     */
    static void spring(ValueAnimator anim, final float response, final float zeta, final float v0) {
        final double w = 2.0 * Math.PI / response;
        final double z = Math.min(1.0, Math.max(0.0, zeta));
        double dur = settle(w, z, v0);
        final float total = (float) dur;
        anim.setDuration(Math.max(16L, Math.round(dur * 1000.0)));
        anim.setInterpolator(new TimeInterpolator() {
            @Override
            public float getInterpolation(float f) {
                double t = f * total;
                double x0 = -1.0; // displacement from the target, start at 0 → target 1
                double v = v0;
                double x;
                if (z >= 0.9999) {
                    x = (x0 + (v + w * x0) * t) * Math.exp(-w * t);
                } else {
                    double wd = w * Math.sqrt(1.0 - z * z);
                    double a = z * w;
                    x = Math.exp(-a * t) * (x0 * Math.cos(wd * t) + (v + a * x0) / wd * Math.sin(wd * t));
                }
                return f >= 1.0f ? 1.0f : (float) (1.0 + x);
            }
        });
    }

    private static double settle(double w, double z, double v) {
        for (double t = 0.016; t < 3.0; t += 0.004) {
            double x;
            double dx;
            if (z >= 0.9999) {
                double e = Math.exp(-w * t);
                x = (-1.0 + (v - w) * t) * e;
                dx = ((v - w) - w * (-1.0 + (v - w) * t)) * e;
            } else {
                double wd = w * Math.sqrt(1.0 - z * z);
                double a = z * w;
                double env = Math.exp(-a * t);
                x = env * (-Math.cos(wd * t) + (v - a) / wd * Math.sin(wd * t));
                dx = 0.0;
                if (Math.abs(x) < 0.001 && env < 0.002) {
                    return t;
                }
                continue;
            }
            if (Math.abs(x) < 0.001 && Math.abs(dx) < 0.05) {
                return t;
            }
        }
        return 3.0;
    }
}