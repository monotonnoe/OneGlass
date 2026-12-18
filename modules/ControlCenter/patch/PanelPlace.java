/*
 * OneGlass — proprietary. Copyright (c) 2026 OneGlass. All rights reserved.
 * Licensed, not sold; see the LICENSE at the repository root. No reverse
 * engineering, derivative works or redistribution, including ports or
 * adaptations to other vendor firmwares such as Transsion HiOS / XOS / itel OS.
 */
package dev.flexy.controlcenter;

import android.graphics.RectF;

/**
 * Where an expanded module stands vertically, as in iOS: it follows the
 * tile it grew from. A tile in the top rows opens a little higher, one in
 * the middle opens in the middle, one in the bottom rows a little lower.
 *
 * f is where the source tile's centre lies on the grid (0 top, 1 bottom).
 * Connectivity (top) moves its top between its old place at the grid's top
 * and the lowest place that fits. The other panels used to be centred on
 * the screen; they now move from there by up to 12 % of the screen height
 * up or down (shiftPt), kept between the status bar and the navigation bar
 * unless they were already outside.
 */
final class PanelPlace {
    static final float REACH = 0.12f;

    private PanelPlace() {}

    /** Source tile's place on the grid, 0..1, or -1 when unknown. */
    static float f(CCView cc, RectF from) {
        if (from == null || from.isEmpty()) return -1f;
        float gTop = cc.gridRestTop();
        float gH = cc.gridBottom() - cc.gridTop();
        if (!(gH > 1f)) return -1f;
        float f = (from.centerY() - gTop) / gH;
        return Math.max(0f, Math.min(1f, f));
    }

    static float top(CCView cc, RectF from, float minTop, float maxTop) {
        try {
            if (!(maxTop > minTop)) return minTop;
            float f = f(cc, from);
            if (f < 0f) return minTop;
            return minTop + (maxTop - minTop) * f;
        } catch (Throwable t) {
            return minTop;
        }
    }

    /** New top in pt for a panel of height hPt centred at topPt. */
    static float shiftPt(CCView cc, RectF from, float topPt, float hPt) {
        try {
            float f = f(cc, from);
            if (f < 0f) return topPt;
            float pt = cc.pt();
            float screenH = cc.screenHeight() / pt;
            float lo = cc.statusInset() / pt + 16f;
            float hi = (cc.screenHeight() - cc.navBottom()) / pt - 16f - hPt;
            float want = topPt + (f - 0.5f) * 2f * REACH * screenH;
            want = Math.min(want, Math.max(hi, topPt));
            want = Math.max(want, Math.min(lo, topPt));
            return want;
        } catch (Throwable t) {
            return topPt;
        }
    }

    /** The same in view px. */
    static float shiftPx(CCView cc, RectF from, float topPx, float hPx) {
        try {
            float pt = cc.pt();
            float y0 = cc.sy(0f);
            return y0 + pt * shiftPt(cc, from, (topPx - y0) / pt, hPx / pt);
        } catch (Throwable t) {
            return topPx;
        }
    }

    static void shiftRect(CCView cc, RectF from, RectF to) {
        if (to == null || to.isEmpty()) return;
        to.offset(0f, shiftPx(cc, from, to.top, to.height()) - to.top);
    }
}