/*
 * OneGlass — proprietary. Copyright (c) 2026 OneGlass. All rights reserved.
 * Licensed, not sold; see the LICENSE at the repository root. No reverse
 * engineering, derivative works or redistribution, including ports or
 * adaptations to other vendor firmwares such as Transsion HiOS / XOS / itel OS.
 */
package dev.flexy.controlcenter;

import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.SweepGradient;
import android.os.SystemClock;
import android.text.TextPaint;
import android.view.MotionEvent;
import android.view.ViewConfiguration;

/**
 * Rewritten by a local patch (3.45): the power-off screen of the Control Center, measured on the user's iPad
 * screenshots and recording (iPadOS 26, 2 px per pt). Sizes are iPad points, scaled down only when the screen is
 * narrower than the slider plus 30 pt on each side.
 * <ul>
 * <li>the screen: the Control Center under 93 % black;</li>
 * <li>the slider: a 379.5 x 92 pt capsule of white 6.7 %, no rim; the knob a 79.5 pt dark glass disc 6.25 pt in from
 * the ends, darker on its left (black 45 % to 0 %), a fine rim lit at the top and the bottom; the power glyph white:
 * a ring of 14.4 pt (3.2 pt line, open 42 degrees each side of the top), the stem down to its centre;
 * "Выключите" at 24 pt, white 36 % with a white band sweeping through it, centred between the knob and 18 pt short
 * of the right end;</li>
 * <li>dragging: the knob grows by a quarter into a clear lens (black 50 % at the top and the bottom, 15 % across the
 * middle) that bends the text at its rim; the screen under the slider darkens with the knob's way, to black at the
 * end; the knob ends 24 pt from the right end, over it;</li>
 * <li>cancel: an 80 pt disc of white 13.6 % with a rim lit at the top and the bottom and a 22.5 pt white cross
 * (3 pt lines), 152.5 pt above the bottom; no label;</li>
 * <li>the Control Center's power button: held, it brightens by white 10 % over 1.1 s (faster at the end), then grows
 * by 55 %, still glass, its glyph with it, and the screen follows.</li>
 * <li>3.46: the knob is drawn with the Control Center's glass (dimmed like the screen), a clearer lens when held.</li>
 * </ul>
 * Restart: hold the slider (0.5 s) for the One UI power menu, as before.
 */
final class LaunchPowerOff extends Panel {
    static final float TRACK_W = 379.5f;
    static final float TRACK_H = 92.0f;
    static final float TRACK_TOP = 70.0f;
    static final float SIDE = 30.0f;
    static final float KNOB_D = 79.5f;
    static final float KNOB_INSET = 6.25f;
    static final float KNOB_GROW = 0.25f;
    static final float END_IN = 24.0f;
    static final float TEXT = 24.0f;
    static final float TEXT_RIGHT = 18.0f;
    static final float TEXT_DOWN = 7.5f;
    static final float BAND = 160.0f;
    static final long SHIMMER_MS = 2500L;
    static final float CANCEL_D = 80.0f;
    static final float CANCEL_FROM_BOTTOM = 152.5f;
    static final float X_ARM = 9.75f;
    static final float X_LINE = 3.0f;
    static final float RING_R = 14.4f;
    static final float RING_LINE = 3.2f;
    static final float RING_GAP = 42.0f;
    static final float RING_DOWN = 0.75f;
    static final float STEM_TOP = -14.9f;
    static final float STEM_BOTTOM = -1.6f;
    static final int TRACK = 0x11FFFFFF;
    static final int CANCEL_FILL = 0x23FFFFFF;
    static final int TEXT_BASE = 0x5CFFFFFF;
    static final float DIM = 0.93f;
    static final float COMMIT = 0.9f;
    static final long HOLD_MS = 500L;
    static final long POWER_HOLD_MS = 1100L;
    static final float BUTTON_GROW = 0.55f;
    static final float GLOW = 0.1f;

    // rim light by angle, clockwise from the right (screen), measured on the knob at rest and dragged
    private static final float[] RIM_AT = {0.0f, 0.0833f, 0.1667f, 0.25f, 0.3333f, 0.4167f, 0.5f, 0.5833f, 0.6667f, 0.75f, 0.8333f, 0.9167f, 1.0f};
    private static final float[] RIM_REST = {0.10f, 0.105f, 0.165f, 0.30f, 0.13f, 0.07f, 0.01f, 0.06f, 0.12f, 0.26f, 0.14f, 0.09f, 0.10f};
    private static final float[] RIM_DRAG = {0.06f, 0.055f, 0.11f, 0.25f, 0.105f, 0.06f, 0.06f, 0.055f, 0.09f, 0.23f, 0.105f, 0.055f, 0.06f};

    static LaunchPowerOff live;
    private static long holdAt;

    private CCView owner;
    private final float slop;
    private final RectF track = new RectF();
    private final RectF cancel = new RectF();
    private final RectF button = new RectF();
    private final RectF tmp = new RectF();
    private final Path path = new Path();
    private final Paint fill = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint line = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final TextPaint label = new TextPaint(Paint.ANTI_ALIAS_FLAG);
    // the knob is the Control Center's glass, as dark as the screen under it; a clearer lens while it is held
    private final Glass.Look knobLook = knobLook(false);
    private final Glass.Look lensLook = knobLook(true);
    private final Glass.Look knobMixed = new Glass.Look();
    private final Matrix bandMatrix = new Matrix();
    private final LinearGradient band = new LinearGradient(0.0f, 0.0f, 1.0f, 0.0f,
            new int[]{0x00FFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0x00FFFFFF}, new float[]{0.0f, 0.35f, 0.65f, 1.0f}, Shader.TileMode.CLAMP);
    private float u = 1.0f;
    private float sc = 1.0f;
    private float textSize = TEXT;
    private float textW;
    private float textX;

    private float openT;
    private float closeT = -1.0f;
    private float shown;
    private boolean recorded;
    private final Sp knob = new Sp(0.0f);
    private final Sp press = new Sp(0.0f);
    private final Sp cancelPress = new Sp(0.0f);
    private final Sp shine = new Sp(1.0f);
    private boolean committed;
    private boolean dragKnob;
    private boolean downCancel;
    private boolean downEmpty;
    private boolean downTrack;
    private boolean moved;
    private float downX;
    private float downY;
    private float lastX;
    private float lastY;
    private float knobStart;
    private final Runnable timeout = new Runnable() {
        @Override
        public void run() {
            giveUp();
        }
    };
    private final Runnable hold = new Runnable() {
        @Override
        public void run() {
            onHold();
        }
    };

    static final class Sp {
        float v;
        float vel;
        float target;
        float response = 0.3f;
        float damping = 1.0f;

        Sp(float f) {
            v = f;
            target = f;
        }

        void snap(float f) {
            v = f;
            target = f;
            vel = 0.0f;
        }

        void to(float f, float r, float d) {
            target = f;
            response = r;
            damping = d;
        }

        boolean step(float dt) {
            if (v == target && vel == 0.0f) {
                return false;
            }
            float w = (float) (2.0 * Math.PI / response);
            float k = w * w;
            float c = 2.0f * damping * w;
            int n = Math.max(1, (int) Math.ceil(dt * 480.0f));
            float h = dt / n;
            for (int i = 0; i < n; i++) {
                vel += (-k * (v - target) - c * vel) * h;
                v += vel * h;
            }
            if (Math.abs(v - target) < 0.0005f && Math.abs(vel) < 0.005f) {
                v = target;
                vel = 0.0f;
                return false;
            }
            return true;
        }
    }

    private static final class PowerOff implements Runnable {
        @Override
        public void run() {
            LaunchActions.power(false, null);
        }
    }

    private static Glass.Look knobLook(boolean lens) {
        Glass.Look l = CCView.LOOK_CHROME != null ? CCView.LOOK_CHROME.copy() : new Glass.Look();
        l.gain = lens ? 0.16f : 0.09f;
        l.adapt = 0.0f;
        l.surface = lens ? 0x0AFFFFFF : 0x10FFFFFF;
        return l;
    }

    LaunchPowerOff(CCView v) {
        super(1);
        int s = 8;
        try {
            s = ViewConfiguration.get(v.getContext()).getScaledTouchSlop();
        } catch (Throwable th) {
        }
        slop = s;
        owner = v;
        continuous = false;
        line.setStyle(Paint.Style.STROKE);
        line.setStrokeCap(Paint.Cap.ROUND);
        line.setStrokeJoin(Paint.Join.ROUND);
    }

    // ---------------------------------------------------------------- the Control Center's button

    /** CCView.drawChromeButton: the power button is this screen's while it is up. */
    static boolean skipChrome(String id) {
        LaunchPowerOff p = live;
        return "power".equals(id) && p != null && !p.closing;
    }

    /** Privacy.onDraw, over the Control Center: the power button brightening while it is held. */
    static void holdGlow(CCView v, Canvas c) {
        try {
            Glass.Press p = v.powerPress();
            RectF r = v.powerRect();
            boolean held = p != null && p.progress.target > 0.5f && live == null && r != null && !r.isEmpty();
            if (!held) {
                holdAt = 0L;
                return;
            }
            long now = SystemClock.uptimeMillis();
            if (holdAt == 0L) {
                holdAt = now;
            }
            float t = Style.clamp01((now - holdAt) / (float) POWER_HOLD_MS);
            p.apply(r, TMP, v.pt(), null);
            v.fillCircle(c, TMP.centerX(), TMP.centerY(), TMP.height() / 2.0f, Style.alpha(-1, GLOW * t * t));
            v.postInvalidateOnAnimation();
        } catch (Throwable th) {
            XLog.e("power hold glow", th);
        }
    }

    private static final RectF TMP = new RectF();

    // ---------------------------------------------------------------- layout

    @Override
    void layout(CCView v) {
        owner = v;
        live = this;
        float pt = v.pt();
        float w = v.screenWidth() / pt;
        float h = v.screenHeight() / pt;
        sc = Math.min(1.0f, Math.max(0.5f, (w - 2.0f * SIDE) / TRACK_W));
        u = pt * sc;
        to.set(v.sx(0.0f), v.sy(0.0f), v.sx(w), v.sy(h));
        if (v.tablet()) {
            to.set(0.0f, 0.0f, v.getWidth(), v.getHeight());
        }
        toRadius = 0.0f;
        float cx = v.sx(w / 2.0f);
        float top = v.sy(TRACK_TOP);
        track.set(cx - TRACK_W * u / 2.0f, top, cx + TRACK_W * u / 2.0f, top + TRACK_H * u);
        float cy = v.sy(h - CANCEL_FROM_BOTTOM * sc);
        float r = CANCEL_D * u / 2.0f;
        cancel.set(cx - r, cy - r, cx + r, cy + r);
        String s = text();
        float avail = (TRACK_W - TEXT_RIGHT - KNOB_INSET - KNOB_D - 12.0f) * u;
        textSize = TEXT * sc;
        Style.text(label, textSize * pt, textSize, 400, -1);
        textW = label.measureText(s);
        while (textW > avail && textSize > 13.0f) {
            textSize -= 0.5f;
            Style.text(label, textSize * pt, textSize, 400, -1);
            textW = label.measureText(s);
        }
        textX = track.left + (KNOB_INSET + KNOB_D + TRACK_W - TEXT_RIGHT) / 2.0f * u - textW / 2.0f;
        RectF p = v.powerRect();
        if (p != null && !p.isEmpty()) {
            button.set(p);
        } else {
            button.setEmpty();
        }
        from.set(button.isEmpty() ? track : button);
        fromRadius = from.height() / 2.0f;
    }

    private static String text() {
        return Lang.t("Выключите", "slide to power off");
    }

    private float knobX(float p) {
        float x0 = track.left + (KNOB_INSET + KNOB_D / 2.0f) * u;
        float x1 = track.right - END_IN * u;
        return x0 + (x1 - x0) * p;
    }

    // ---------------------------------------------------------------- motion

    private static float smooth(float t) {
        t = Style.clamp01(t);
        return t * t * (3.0f - 2.0f * t);
    }

    @Override
    boolean step(CCView v, float dt) {
        owner = v;
        float d = Math.max(0.0f, Math.min(dt, 0.05f));
        knob.step(d);
        press.step(d);
        cancelPress.step(d);
        shine.step(d);
        if (!recorded) {
            // the Control Center's content is cached: draw it again without its power button
            recorded = true;
            v.refresh();
        }
        if (!closing) {
            openT += d;
            shown = smooth((openT - 0.12f) / 0.3f);
        } else {
            if (closeT < 0.0f) {
                closeT = 0.0f;
                v.refresh();
                knob.to(0.0f, 0.3f, 1.0f);
                press.to(0.0f, 0.3f, 1.0f);
            } else {
                closeT += d;
            }
            shown = Math.min(shown, 1.0f - smooth(closeT / 0.3f));
        }
        morph.value = closing ? shown : Math.max(0.02f, shown);
        morph.velocity = 0.0f;
        rect.set(to);
        radius = 0.0f;
        return true;
    }

    // ---------------------------------------------------------------- drawing

    @Override
    void draw(Canvas c, CCView v, float alpha) {
        owner = v;
        try {
            paint(c, v, alpha);
        } catch (Throwable th) {
            XLog.e("power off draw", th);
        }
    }

    private void paint(Canvas c, CCView v, float alpha) {
        float a = alpha;
        float k = Style.clamp01(knob.v);
        // the Control Center's button, growing dark (under the screen as it comes)
        if (!button.isEmpty() && !closing) {
            drawButton(c, v, a);
        }
        if (shown <= 0.001f) {
            return;
        }
        c.drawRect(0.0f, 0.0f, v.getWidth(), v.getHeight(), v.flat(Style.alpha(0xFF000000, DIM * shown * a)));
        float ca = shown * a;
        float grow = 0.92f + 0.08f * shown;
        // cancel, under the darkening that follows the knob
        drawCancel(c, v, ca, grow);
        float dark = committed ? 1.0f : k;
        if (dark > 0.001f) {
            c.drawRect(0.0f, 0.0f, v.getWidth(), v.getHeight(), v.flat(Style.alpha(0xFF000000, dark * ca)));
        }
        int save = c.save();
        c.scale(grow, grow, track.centerX(), track.centerY());
        fill.setShader(null);
        fill.setColor(Style.alpha(TRACK, ca));
        c.drawRoundRect(track, track.height() / 2.0f, track.height() / 2.0f, fill);
        drawLabel(c, v, ca, 1.0f, 0.0f, 0.0f);
        drawKnob(c, v, ca, k);
        c.restoreToCount(save);
    }

    private void drawButton(Canvas c, CCView v, float a) {
        float t = openT;
        // 1 -> 1.55 with a small overshoot (94 px then 90 px on the iPad), in 0.2 s
        float g = grow(t);
        float r = button.height() / 2.0f * (1.0f + BUTTON_GROW * g);
        float x = button.centerX();
        float y = button.centerY();
        tmp.set(x - r, y - r, x + r, y + r);
        v.glass(c, CCView.LOOK_CHROME, tmp, r, false, a, null);
        v.glyphFitPt(c, "power", x, y, 19.0f * (1.0f + 0.7f * g), Style.alpha(-1, a));
    }

    private static float grow(float t) {
        if (t <= 0.0f) {
            return 0.0f;
        }
        // a spring of 0.25 s, damping 0.7, from rest
        double w = 2.0 * Math.PI / 0.25;
        double z = 0.7;
        double wd = w * Math.sqrt(1.0 - z * z);
        double e = Math.exp(-z * w * t);
        return (float) (1.0 - e * (Math.cos(wd * t) + z * w / wd * Math.sin(wd * t)));
    }

    private void drawCancel(Canvas c, CCView v, float a, float grow) {
        float s = grow * (1.0f + 0.06f * cancelPress.v);
        float x = cancel.centerX();
        float y = cancel.centerY();
        float r = cancel.height() / 2.0f * s;
        fill.setShader(null);
        fill.setColor(Style.alpha(CANCEL_FILL, a));
        c.drawCircle(x, y, r, fill);
        if (cancelPress.v > 0.001f) {
            fill.setColor(Style.alpha(0x14FFFFFF, a * cancelPress.v));
            c.drawCircle(x, y, r, fill);
        }
        float[] at = {0.0f, 0.125f, 0.25f, 0.375f, 0.5f, 0.625f, 0.75f, 0.875f, 1.0f};
        float[] lit = {0.0f, 0.2f, 0.45f, 0.2f, 0.0f, 0.2f, 0.45f, 0.2f, 0.0f};
        rim(c, x, y, r - 0.6f * u * s, 1.2f * u * s, at, lit, a);
        float arm = X_ARM * u * s;
        line.setShader(null);
        line.setColor(Style.alpha(-1, a));
        line.setStrokeWidth(X_LINE * u * s);
        c.drawLine(x - arm, y - arm, x + arm, y + arm, line);
        c.drawLine(x - arm, y + arm, x + arm, y - arm, line);
    }

    private void rim(Canvas c, float x, float y, float r, float width, float[] at, float[] lit, float a) {
        int[] colors = new int[lit.length];
        for (int i = 0; i < lit.length; i++) {
            colors[i] = Style.alpha(-1, Style.clamp01(lit[i]) * a);
        }
        line.setShader(new SweepGradient(x, y, colors, at));
        line.setStrokeWidth(width);
        c.drawCircle(x, y, r, line);
        line.setShader(null);
    }

    /** The label with its sweeping band; scale != 1 draws it pressed towards (cx, cy), for the lens's rim. */
    private void drawLabel(Canvas c, CCView v, float a, float scale, float cx, float cy) {
        float pt = v.pt();
        String s = text();
        float base = track.centerY() + TEXT_DOWN * u;
        int save = c.save();
        if (scale != 1.0f) {
            c.scale(scale, scale, cx, cy);
        }
        Style.text(label, textSize * pt, textSize, 400, Style.alpha(TEXT_BASE, a));
        label.setShader(null);
        c.drawText(s, textX, base, label);
        float sh = shine.v * a;
        if (sh > 0.003f) {
            float bw = BAND * u;
            float f = (SystemClock.uptimeMillis() % SHIMMER_MS) / (float) SHIMMER_MS;
            float left = textX - bw + (textW + bw) * f;
            bandMatrix.setScale(bw, 1.0f);
            bandMatrix.postTranslate(left, 0.0f);
            band.setLocalMatrix(bandMatrix);
            Style.text(label, textSize * pt, textSize, 400, -1);
            label.setShader(band);
            label.setAlpha(Math.round(255.0f * Style.clamp01(sh)));
            c.drawText(s, textX, base, label);
            label.setShader(null);
        }
        c.restoreToCount(save);
    }

    private void drawKnob(Canvas c, CCView v, float a, float k) {
        float pr = Style.clamp01(press.v);
        float x = knobX(k);
        float y = track.centerY();
        float r = KNOB_D / 2.0f * u * (1.0f + KNOB_GROW * press.v);
        tmp.set(x - r, y - r, x + r, y + r);
        v.glass(c, pr > 0.001f ? knobMixed.lerp(knobLook, lensLook, pr) : knobLook, tmp, r, false, a, null);
        // the lens: the label pressed into its rim
        if (pr > 0.01f) {
            int save = c.save();
            path.reset();
            path.addCircle(x, y, r, Path.Direction.CW);
            path.addCircle(x, y, r * 0.88f, Path.Direction.CCW);
            c.clipPath(path);
            drawLabel(c, v, a * pr * 0.85f, 0.72f, x, y);
            c.restoreToCount(save);
        }
        // the dark glass: across at rest, top and bottom when held
        if (pr < 0.999f) {
            fill.setShader(new LinearGradient(x - r, y, x + r, y,
                    new int[]{Style.alpha(0xFF000000, 0.3f * a), Style.alpha(0xFF000000, 0.08f * a), 0x00000000},
                    new float[]{0.0f, 0.5f, 1.0f}, Shader.TileMode.CLAMP));
            fill.setAlpha(Math.round(255.0f * (1.0f - pr)));
            c.drawCircle(x, y, r, fill);
        }
        if (pr > 0.001f) {
            fill.setShader(new LinearGradient(x, y - r, x, y + r,
                    new int[]{Style.alpha(0xFF000000, 0.35f * a), Style.alpha(0xFF000000, 0.05f * a), Style.alpha(0xFF000000, 0.3f * a)},
                    new float[]{0.0f, 0.5f, 1.0f}, Shader.TileMode.CLAMP));
            fill.setAlpha(Math.round(255.0f * pr));
            c.drawCircle(x, y, r, fill);
        }
        fill.setShader(null);
        fill.setAlpha(255);
        float[] lit = new float[RIM_REST.length];
        for (int i = 0; i < lit.length; i++) {
            lit[i] = RIM_REST[i] + (RIM_DRAG[i] - RIM_REST[i]) * pr;
        }
        rim(c, x, y, r - 0.5f * u, 1.0f * u, RIM_AT, lit, a);
        // the glyph
        float gy = y + RING_DOWN * u;
        float rr = RING_R * u;
        line.setShader(null);
        line.setColor(Style.alpha(-1, a));
        line.setStrokeWidth(RING_LINE * u);
        tmp.set(x - rr, gy - rr, x + rr, gy + rr);
        c.drawArc(tmp, -90.0f + RING_GAP, 360.0f - 2.0f * RING_GAP, false, line);
        c.drawLine(x, gy + STEM_TOP * u, x, gy + STEM_BOTTOM * u, line);
    }

    @Override
    void drawContent(Canvas c, CCView v, float f) {
    }

    // ---------------------------------------------------------------- finger

    @Override
    boolean contains(float x, float y) {
        return true;
    }

    @Override
    boolean closesOnOutsideTap() {
        return false;
    }

    @Override
    boolean onBack(CCView v) {
        return committed;
    }

    private boolean onKnob(float x, float y) {
        float dx = x - knobX(Style.clamp01(knob.v));
        float dy = y - track.centerY();
        float r = (KNOB_D / 2.0f + 12.0f) * u;
        return dx * dx + dy * dy <= r * r;
    }

    private static boolean inflated(RectF r, float d, float x, float y) {
        return x >= r.left - d && x <= r.right + d && y >= r.top - d && y <= r.bottom + d;
    }

    @Override
    void onTouch(CCView v, MotionEvent e, float x, float y) {
        owner = v;
        int act = e.getActionMasked();
        if (act == MotionEvent.ACTION_POINTER_UP) {
            downX += x - lastX;
            downY += y - lastY;
        }
        lastX = x;
        lastY = y;
        switch (act) {
            case MotionEvent.ACTION_DOWN:
                dragKnob = false;
                downCancel = false;
                downEmpty = false;
                downTrack = false;
                moved = false;
                downX = x;
                downY = y;
                if (committed || closing) {
                    break;
                }
                if (onKnob(x, y)) {
                    dragKnob = true;
                    knobStart = Style.clamp01(knob.v);
                    knob.snap(knobStart);
                    press.to(1.0f, 0.25f, 0.8f);
                } else if (inflated(cancel, 8.0f * u, x, y)) {
                    downCancel = true;
                    cancelPress.to(1.0f, 0.2f, 0.8f);
                } else if (!inflated(track, 4.0f * u, x, y)) {
                    downEmpty = true;
                } else {
                    downTrack = true;
                    postHold(true);
                }
                v.invalidate();
                break;
            case MotionEvent.ACTION_MOVE:
                if (!moved && Math.hypot(x - downX, y - downY) > slop) {
                    moved = true;
                }
                if (downTrack && moved) {
                    downTrack = false;
                    postHold(false);
                }
                if (dragKnob && !committed) {
                    float travel = Math.max(1.0f, knobX(1.0f) - knobX(0.0f));
                    knob.snap(Style.clamp01(knobStart + (x - downX) / travel));
                    v.invalidate();
                } else if (downCancel && !inflated(cancel, 8.0f * u, x, y)) {
                    downCancel = false;
                    cancelPress.to(0.0f, 0.35f, 0.6f);
                    v.invalidate();
                }
                break;
            case MotionEvent.ACTION_UP:
                if (dragKnob && !committed) {
                    if (knob.v >= COMMIT) {
                        commit(v);
                    } else {
                        knob.to(0.0f, 0.45f, 0.75f);
                        press.to(0.0f, 0.3f, 0.8f);
                    }
                } else if (downCancel) {
                    close(v);
                } else if (downEmpty && !moved && !committed) {
                    close(v);
                }
                endTouch(v);
                break;
            case MotionEvent.ACTION_CANCEL:
                if (dragKnob && !committed) {
                    knob.to(0.0f, 0.45f, 0.75f);
                    press.to(0.0f, 0.3f, 0.8f);
                }
                endTouch(v);
                break;
            default:
                break;
        }
    }

    private void endTouch(CCView v) {
        dragKnob = false;
        downCancel = false;
        downEmpty = false;
        downTrack = false;
        postHold(false);
        cancelPress.to(0.0f, 0.35f, 0.6f);
        v.invalidate();
    }

    private void postHold(boolean on) {
        try {
            Controls.handler().removeCallbacks(hold);
            if (on) {
                Controls.handler().postDelayed(hold, HOLD_MS);
            }
        } catch (Throwable th) {
            XLog.e("launchers: power hold timer", th);
        }
    }

    private void onHold() {
        CCView v = owner;
        if (downTrack && v != null && !committed && !closing) {
            downTrack = false;
            v.haptic(0);
            close(v);
            LaunchActions.onePowerMenu();
        }
    }

    private void commit(CCView v) {
        committed = true;
        knob.to(1.0f, 0.25f, 1.0f);
        shine.to(0.0f, 0.3f, 1.0f);
        v.haptic(16);
        try {
            if (LaunchActions.powerNeedsUnlock()) {
                committed = false;
                close(v);
                Launch.secured(new PowerOff());
            } else {
                LaunchActions.power(false, timeout);
                Controls.handler().postDelayed(timeout, 8000L);
            }
        } catch (Throwable th) {
            XLog.e("launchers: power", th);
            giveUp();
        }
    }

    private void giveUp() {
        try {
            Controls.handler().removeCallbacks(timeout);
        } catch (Throwable th) {
        }
        CCView v = owner;
        if (v != null && !closing) {
            committed = false;
            knob.to(0.0f, 0.45f, 0.75f);
            press.to(0.0f, 0.3f, 0.8f);
            shine.to(1.0f, 0.3f, 1.0f);
            close(v);
        }
    }

    @Override
    boolean keepsOnRotation() {
        return true;
    }

    @Override
    void onOrientationChanged(CCView v) {
        boolean was = dragKnob;
        dragKnob = false;
        downCancel = false;
        downEmpty = false;
        downTrack = false;
        moved = false;
        postHold(false);
        cancelPress.to(0.0f, 0.35f, 0.6f);
        if (was && !committed) {
            knob.to(0.0f, 0.45f, 0.75f);
            press.to(0.0f, 0.3f, 0.8f);
        }
        v.invalidate();
    }

    @Override
    void onClosed(CCView v) {
        try {
            Controls.handler().removeCallbacks(timeout);
            Controls.handler().removeCallbacks(hold);
        } catch (Throwable th) {
        }
        if (live == this) {
            live = null;
        }
        owner = null;
    }
}