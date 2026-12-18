/*
 * OneGlass — proprietary. Copyright (c) 2026 OneGlass. All rights reserved.
 * Licensed, not sold; see the LICENSE at the repository root. No reverse
 * engineering, derivative works or redistribution, including ports or
 * adaptations to other vendor firmwares such as Transsion HiOS / XOS / itel OS.
 */
package dev.flexy.controlcenter;

import android.graphics.RenderNode;

/**
 * Сжатие страниц при перелистывании, как на iPad: пока страницы едут,
 * содержимое сужается по ширине и вытягивается по высоте (площадь сохраняется),
 * а после остановки распрямляется. Замерено по записи 17:28 (4 перелистывания):
 * цель = 0.16 · |скорость в высотах страницы за секунду|, потолок 0.082
 * (ширина ×0.918, высота ×1.082), нарастание τ 66 мс, спад τ 85 мс.
 * Применяется свойствами RenderNode содержимого — без перезаписи отображения.
 */
final class PageFlex {
    private PageFlex() {}

    static final float KV = 0.16f;
    static final float MAX = 0.082f;
    static final float TAU_UP = 0.066f;
    static final float TAU_DOWN = 0.085f;

    private static float s;
    private static float lastY;
    private static long lastNs;
    private static boolean have;

    static void apply(CCView v, RenderNode node, float y, float pageH) {
        try {
            if (v.getWidth() > v.getHeight() || pageH < 1f) {
                s = 0f;
                have = false;
                return;
            }
            long now = System.nanoTime();
            if (have) {
                float dt = (now - lastNs) / 1e9f;
                if (dt < 0.002f) {
                    if (s != 0f) set(v, node);
                    return;
                }
                float vel = 0f;
                if (dt < 0.1f) {
                    vel = Math.abs(y - lastY) / pageH / dt;
                    if (vel > 20f) vel = 0f;
                }
                float tgt = Math.min(MAX, KV * vel);
                float tau = tgt > s ? TAU_UP : TAU_DOWN;
                s += (tgt - s) * (dt < 0.1f ? (float) (1.0 - Math.exp(-dt / tau)) : 1f);
                if (tgt == 0f && s < 3e-4f) s = 0f;
            } else {
                s = 0f;
            }
            have = true;
            lastY = y;
            lastNs = now;
            if (s != 0f) {
                set(v, node);
                v.postInvalidateOnAnimation();
            }
        } catch (Throwable t) {
            s = 0f;
        }
    }

    private static void set(CCView v, RenderNode node) {
        float bx = node.getScaleX();
        float by = node.getScaleY();
        node.setPivotX((v.gridLeft() + v.gridRight()) * 0.5f);
        node.setPivotY((v.gridTop() + v.gridBottom()) * 0.5f);
        node.setScaleX(bx * (1f - s));
        node.setScaleY(by * (1f + s));
    }
}
