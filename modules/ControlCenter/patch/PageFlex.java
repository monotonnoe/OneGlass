/*
 * OneGlass — proprietary. Copyright (c) 2026 OneGlass. All rights reserved.
 * Licensed, not sold; see the LICENSE at the repository root. No reverse
 * engineering, derivative works or redistribution, including ports or
 * adaptations to other vendor firmwares such as Transsion HiOS / XOS / itel OS.
 */
package dev.flexy.controlcenter;

import android.graphics.Canvas;
import android.graphics.RenderNode;
import android.view.Choreographer;

/**
 * Сжатие страниц при перелистывании, как на iPad: пока страница едет, она
 * сужается по ширине и вытягивается по высоте вокруг своего центра, после
 * остановки распрямляется. Шапка (+, питание, статус) не трогается — она
 * рисуется вне цикла страниц.
 *
 * Замерено по записям iPad 17:28 и 10:22 (5 перелистываний, 60 fps), модель
 * совпадает с кадрами с rms 0.0023:
 *   v — скорость прокрутки в высотах страницы за секунду по времени vsync
 *       (Choreographer), сглаженная фильтром τ 25 мс;
 *   цель s = min(0.0812, 0.1952 · max(0, v − 0.0478));
 *   нарастание τ 46 мс, спад τ 64 мс;
 *   ширина ×(1 − s), высота ×(1 + s) — на пике ×0.918 / ×1.083.
 * Время vsync и сглаживание убирают дрожание при протяжке пальцем (3.57);
 * пока палец ведёт страницы, скорость сглаживается сильнее — τ 100 мс (3.59).
 */
final class PageFlex {
    private PageFlex() {}

    static final float KV = 0.1952f;
    static final float V0 = 0.0478f;
    static final float MAX = 0.0812f;
    static final float TAU_UP = 0.0462f;
    static final float TAU_DOWN = 0.0644f;
    static final float TAU_V = 0.025f;
    /** 3.59: while the finger drags the pages its speed comes in bursts; heavier smoothing keeps the width steady. */
    static final float TAU_V_DRAG = 0.10f;

    private static float s;
    private static float vf;
    private static float lastY;
    private static long lastNs;
    private static boolean have;

    /** Раз в кадр из drawContentLayer: обновляет s по скорости прокрутки. */
    static void apply(CCView v, RenderNode node, float y, float pageH) {
        try {
            if (v.getWidth() > v.getHeight() || pageH < 1f) {
                s = 0f;
                vf = 0f;
                have = false;
                return;
            }
            long now;
            try {
                now = Choreographer.getInstance().getFrameTimeNanos();
            } catch (Throwable t) {
                now = System.nanoTime();
            }
            if (have) {
                float dt = (now - lastNs) / 1e9f;
                if (dt < 0.002f) return;
                float vel = 0f;
                if (dt < 0.1f) {
                    vel = Math.abs(y - lastY) / pageH / dt;
                    if (vel > 20f) vel = 0f;
                    float tv = v.paging ? TAU_V_DRAG : TAU_V;
                    vf += (vel - vf) * (float) (1.0 - Math.exp(-dt / tv));
                } else {
                    vf = 0f;
                }
                float tgt = Math.min(MAX, KV * Math.max(0f, vf - V0));
                float tau = tgt > s ? TAU_UP : TAU_DOWN;
                s += (tgt - s) * (dt < 0.1f ? (float) (1.0 - Math.exp(-dt / tau)) : 1f);
                if (tgt == 0f && s < 3e-4f) {
                    s = 0f;
                    if (vf < 1e-3f) vf = 0f;
                }
            } else {
                s = 0f;
                vf = 0f;
            }
            have = true;
            lastY = y;
            lastNs = now;
            if (s != 0f || vf != 0f) v.postInvalidateOnAnimation();
        } catch (Throwable t) {
            s = 0f;
        }
    }

    private static float px(CCView v) { return (v.gridLeft() + v.gridRight()) * 0.5f; }
    private static float py(CCView v) { return (v.gridTop() + v.gridBottom()) * 0.5f; }

    /** В цикле страниц, после сдвига на pageOffset: сжатие вокруг центра страницы. */
    static void page(CCView v, Canvas c, Canvas[] rows) {
        if (s == 0f) return;
        try {
            float x = px(v), y = py(v), kx = 1f - s, ky = 1f + s;
            c.scale(kx, ky, x, y);
            if (rows != null) {
                int n = Math.min(8, rows.length);
                for (int i = 0; i < n; i++) if (rows[i] != null) rows[i].scale(kx, ky, x, y);
            }
        } catch (Throwable ignored) {
        }
    }

    /** Сдвиг стекла по X с учётом сжатия: gt + gs·px·(1 − kx). */
    static float gx(CCView v, float gs, float gt) {
        if (s == 0f) return gt;
        try { return gt + gs * px(v) * s; } catch (Throwable t) { return gt; }
    }

    /** Сдвиг стекла по Y с учётом растяжения: gt + gs·py·(1 − ky). */
    static float gy(CCView v, float gs, float gt) {
        if (s == 0f) return gt;
        try { return gt - gs * py(v) * s; } catch (Throwable t) { return gt; }
    }

    static float sx(float g) { return g * (1f - s); }
    static float sy(float g) { return g * (1f + s); }
}
