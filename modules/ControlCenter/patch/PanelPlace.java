package dev.flexy.controlcenter;

import android.graphics.RectF;

/**
 * Where an expanded module stands vertically, as in iOS: it follows the
 * tile it grew from. A tile in the top rows opens near the top of the room
 * the panel has, one in the middle opens in the middle, one in the bottom
 * rows opens lower. The panel's top moves between minTop (the old fixed
 * place, at the grid's top) and maxTop (its bottom on the content area's
 * bottom) by where the tile's centre lies on the grid.
 */
final class PanelPlace {
    private PanelPlace() {}

    static float top(CCView cc, RectF from, float minTop, float maxTop) {
        try {
            if (!(maxTop > minTop) || from == null || from.isEmpty()) return minTop;
            float gTop = cc.gridRestTop();
            float gH = cc.gridBottom() - cc.gridTop();
            if (!(gH > 1f)) return minTop;
            float f = (from.centerY() - gTop) / gH;
            f = Math.max(0f, Math.min(1f, f));
            return minTop + (maxTop - minTop) * f;
        } catch (Throwable t) {
            return minTop;
        }
    }
}
