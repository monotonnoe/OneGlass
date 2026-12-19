/*
 * OneGlass — proprietary. Copyright (c) 2026 OneGlass. All rights reserved.
 * Licensed, not sold; see the LICENSE at the repository root. No reverse
 * engineering, derivative works or redistribution, including ports or
 * adaptations to other vendor firmwares such as Transsion HiOS / XOS / itel OS.
 */
package dev.flexy.controlcenter;

import android.graphics.Canvas;
import android.text.TextPaint;

/**
 * 3.60: the state caption of the iPad recording 12:02:56. A tapped toggle's new state ("Тёмный режим:
 * выкл.") takes the place of the top row: the "+" and power buttons and the status row fade out (0.28 s),
 * the caption fades in on the status row's line (0.28 s, 50 ms later), stays 1.07 s, fades out slowly
 * (0.93 s), then the row comes back. A new caption while one shows waits for it to fade out (as recorded:
 * the second tap came during the slow fade, the new text came right after it).
 */
final class Caption {
    private static final float HEADER_OUT = 0.28f;
    private static final float GAP = 0.05f;
    private static final float TEXT_IN = 0.28f;
    private static final float HOLD = 1.07f;
    private static final float TEXT_OUT = 0.93f;
    private static final float TEXT_SWAP = 0.28f;
    private static final float HEADER_IN = 0.28f;
    private static final float SIZE = 14.66f;
    private static final int WEIGHT = 500;

    private static final int IDLE = 0;
    private static final int HDR_OUT = 1;
    private static final int TXT_IN = 2;
    private static final int TXT_HOLD = 3;
    private static final int TXT_OUT = 4;
    private static final int HDR_IN = 5;

    private static int phase = IDLE;
    private static long start;
    private static float dur;
    private static float from;
    private static String text;
    private static String pending;
    private static long lastDraw;
    private static boolean land;

    private Caption() {
    }

    private static long now() {
        return System.nanoTime();
    }

    private static float progress(long t) {
        if (dur <= 0.0f) {
            return 1.0f;
        }
        float x = (t - start) / 1.0e9f / dur;
        return x < 0.0f ? 0.0f : (x > 1.0f ? 1.0f : x);
    }

    private static float smooth(float x) {
        return x * x * (3.0f - 2.0f * x);
    }

    private static void go(int p, float d, float f, long t) {
        phase = p;
        start = t;
        dur = d;
        from = f;
    }

    /** A toggle the user tapped changed: show its new state. */
    static synchronized void show(String s) {
        if (s == null || s.isEmpty() || Motion.legacy) {
            return;
        }
        long t = now();
        advance(t);
        pending = s;
        switch (phase) {
            case IDLE:
                go(HDR_OUT, HEADER_OUT, 1.0f, t);
                break;
            case HDR_IN:
                go(HDR_OUT, HEADER_OUT, headerAt(t), t);
                break;
            case TXT_IN:
            case TXT_HOLD:
                go(TXT_OUT, TEXT_SWAP, textAt(t), t);
                break;
            default:
                // HDR_OUT: the new text comes after it; TXT_OUT: after the fade
                break;
        }
    }

    private static void advance(long t) {
        for (int i = 0; i < 6; i++) {
            float p = progress(t);
            if (phase == IDLE) {
                return;
            }
            if (phase == TXT_HOLD) {
                if ((t - start) / 1.0e9f < HOLD) {
                    return;
                }
                go(TXT_OUT, TEXT_OUT, 1.0f, start + (long) (HOLD * 1.0e9f));
                continue;
            }
            if (p < 1.0f) {
                return;
            }
            long end = start + (long) (dur * 1.0e9f);
            switch (phase) {
                case HDR_OUT:
                    if (pending != null) {
                        text = pending;
                        pending = null;
                        go(TXT_IN, TEXT_IN, 0.0f, end + (long) (GAP * 1.0e9f));
                    } else {
                        go(HDR_IN, HEADER_IN, 0.0f, end);
                    }
                    break;
                case TXT_IN:
                    go(TXT_HOLD, 0.0f, 1.0f, end);
                    break;
                case TXT_OUT:
                    if (pending != null) {
                        text = pending;
                        pending = null;
                        go(TXT_IN, TEXT_IN, 0.0f, end);
                    } else {
                        text = null;
                        go(HDR_IN, HEADER_IN, 0.0f, end);
                    }
                    break;
                case HDR_IN:
                    phase = IDLE;
                    return;
                default:
                    return;
            }
        }
    }

    private static float headerAt(long t) {
        switch (phase) {
            case IDLE:
                return 1.0f;
            case HDR_OUT:
                return from * (1.0f - smooth(progress(t)));
            case HDR_IN:
                return from + (1.0f - from) * smooth(progress(t));
            default:
                return 0.0f;
        }
    }

    private static float textAt(long t) {
        switch (phase) {
            case TXT_IN:
                return smooth(progress(t));
            case TXT_HOLD:
                return 1.0f;
            case TXT_OUT:
                return from * (1.0f - smooth(progress(t)));
            default:
                return 0.0f;
        }
    }

    /** CCView.drawContent: the factor for the top row's buttons and status row. */
    static synchronized float header() {
        if (phase == IDLE || land) {
            return 1.0f;
        }
        long t = now();
        // the panel was away (closed): drop the caption
        if (lastDraw != 0L && t - lastDraw > 400000000L) {
            reset();
            return 1.0f;
        }
        advance(t);
        return headerAt(t);
    }

    private static void reset() {
        phase = IDLE;
        text = null;
        pending = null;
    }

    /** CCView.drawContent, after the top row: the caption on the status row's line. */
    static synchronized void draw(CCView v, Canvas c, Canvas[] rows, float a) {
        try {
            long t = now();
            land = v.landscape();
            if (phase == IDLE) {
                lastDraw = 0L;
                return;
            }
            lastDraw = t;
            advance(t);
            if (phase == IDLE) {
                return;
            }
            v.postInvalidateOnAnimation();
            float ta = textAt(t) * a * (1.0f - Math.max(0.0f, Math.min(1.0f, v.editProgress())));
            String s = text;
            if (land || s == null || ta < 0.004f) {
                return;
            }
            Canvas cc = rows != null && rows.length > 9 && rows[9] != null ? rows[9] : c;
            float pt = v.pt();
            float left = v.gridLeft();
            float right = v.gridRight();
            float max = right - left;
            int color = Style.alpha(-1, ta);
            TextPaint p = v.text(SIZE, WEIGHT, color);
            float w = Math.min(max, p.measureText(s));
            float x = (left + right) / 2.0f - w / 2.0f;
            // centered on the status row's last line, just above the grid (where the header was)
            float y = v.statusRowY() + v.gridShift() * pt + 5.1f * pt;
            v.drawText(cc, s, x, y, SIZE, WEIGHT, color, max, true);
        } catch (Throwable th) {
            XLog.e("caption", th);
            reset();
        }
    }
}
