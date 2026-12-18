/*
 * OneGlass — proprietary. Copyright (c) 2026 OneGlass. All rights reserved.
 * Licensed, not sold; see the LICENSE at the repository root. No reverse
 * engineering, derivative works or redistribution, including ports or
 * adaptations to other vendor firmwares such as Transsion HiOS / XOS / itel OS.
 */
package dev.flexy.controlcenter;

import android.os.SystemClock;
import android.view.Choreographer;
import android.view.MotionEvent;
import android.view.View;

/**
 * 3.03 (from ControlCenter73_1.zip). While the finger drags between the quick settings and the notifications, One UI's
 * SecPanelSplitHelper follows it; at the release this keeps feeding it a moving "finger" that a spring carries from
 * the release point and speed to the end (or back), then lifts it there. So the panels settle like an iOS spring
 * instead of One UI's own release animation.
 */
final class PanelSpring implements Choreographer.FrameCallback {
    private static final float RESPONSE = 0.42f;
    private static final float DAMPING = 0.88f;

    private static long downTime;
    private static float downX = Float.NaN;
    private static final float[] XS = new float[4];
    private static final long[] TS = new long[4];
    private static int samples;
    private static PanelSpring running;

    private final float target;
    private final float y;
    private final float response;
    private final float damping;
    private final float overshootSign;
    private float x;
    private float v;
    private long last;

    private PanelSpring(float x, float y, float v, float target, float response, float damping) {
        this.response = response;
        this.damping = damping;
        this.x = x;
        this.y = y;
        this.v = v;
        this.target = target;
        this.last = SystemClock.uptimeMillis();
        // Past the far end One UI clamps the slide, so an overshoot there is invisible: finish as it gets there.
        this.overshootSign = target != downX ? Math.signum(target - downX) : 0.0f;
    }

    /** From PanelSwitch.begin: where One UI's drag starts. */
    static void onBegin(long down, float x) {
        finishNow();
        downTime = down;
        downX = x;
        samples = 0;
    }

    /** CCView forwards the finger here instead of PanelSwitch.touch. */
    static void touch(MotionEvent event, float dx, float dy) {
        int action = event.getActionMasked();
        if (action == MotionEvent.ACTION_MOVE) {
            record(event.getX() + dx, event.getEventTime());
            PanelSwitch.touch(event, dx, dy);
            return;
        }
        if (action == MotionEvent.ACTION_UP && !Float.isNaN(downX)) {
            float x = event.getX() + dx;
            record(x, event.getEventTime());
            release(x, event.getY() + dy, velocity(), width());
            return;
        }
        PanelSwitch.touch(event, dx, dy);
    }

    /** Starts the spring from a release at x with velocity v (px/s); width is One UI's slide distance. */
    static void release(float x, float y, float v, float width) {
        release(x, y, v, width, false);
    }

    /** NcSwitch: a switch the finger didn't drive (iOS: the noninteractive spring, damping 1, from rest). */
    static void releaseProgrammatic(float x, float y, float v, float width) {
        release(x, y, v, width, true);
    }

    private static void release(float x, float y, float v, float width, boolean programmatic) {
        if (Float.isNaN(downX) || Float.isNaN(x) || !(width > 0.0f)) {
            // 3.26: no drag begun (or no width): a spring towards NaN never settled and kept posting frames.
            lift(x, y);
            return;
        }
        if (Float.isNaN(v) || Float.isInfinite(v)) {
            v = 0.0f;
        }
        try {
            float travel = x - downX;
            float dir = Math.signum(travel != 0.0f ? travel : v);
            float share = Math.abs(travel) / Math.max(1.0f, width);
            float along = v * dir;
            boolean commit;
            float response = RESPONSE;
            float damping = DAMPING;
            if (Motion.legacy) {
                commit = (share > 0.5f && along > -0.4f * width) || (along > 0.6f * width && share > 0.01f);
            } else if (programmatic) {
                commit = true;
                v = 0.0f;
                response = Motion.NAV_RESPONSE;
                damping = Motion.NAV_PROGRAM_DAMPING;
            } else {
                // UIKit's interactive pop: projected = p + T*v + T^2*a/2 with 3-sample averages (normalized by the
                // width), T the remaining 0.35 s; complete past min(187.5 pt / width, 0.5). Release spring 0.3 s, 0.85.
                commit = navCommit(share, dir, width);
                response = Motion.NAV_RESPONSE;
                damping = Motion.NAV_RELEASE_DAMPING;
            }
            float target = commit ? downX + dir * width : downX;
            running = new PanelSpring(x, y, v, target, response, damping);
            Choreographer.getInstance().postFrameCallback(running);
        } catch (Throwable th) {
            XLog.e("panel spring", th);
            lift(x, y);
        }
    }

    static boolean running() {
        return running != null;
    }

    static float downX() {
        return downX;
    }

    private static void finishNow() {
        PanelSpring spring = running;
        if (spring != null) {
            running = null;
            move(spring.target, spring.y);
            lift(spring.target, spring.y);
        }
    }

    @Override
    public void doFrame(long frameTimeNanos) {
        if (running != this) {
            return;
        }
        try {
            long now = SystemClock.uptimeMillis();
            float dt = Math.min(0.05f, Math.max(0.001f, (now - last) / 1000.0f));
            last = now;
            float k = (float) Math.pow(2.0 * Math.PI / response, 2.0);
            float c = (float) (4.0 * Math.PI * damping / response);
            int steps = 4;
            float h = dt / steps;
            for (int i = 0; i < steps; i++) {
                float a = -k * (x - target) - c * v;
                v += a * h;
                x += v * h;
            }
            boolean done = (Math.abs(x - target) < 0.75f && Math.abs(v) < 40.0f)
                || (overshootSign != 0.0f && (x - target) * overshootSign >= 0.0f);
            if (done) {
                x = target;
            }
            move(x, y);
            if (done) {
                running = null;
                lift(x, y);
                return;
            }
            Choreographer.getInstance().postFrameCallback(this);
        } catch (Throwable th) {
            running = null;
            XLog.e("panel spring frame", th);
            lift(target, y);
        }
    }

    private static void move(float x, float y) {
        long now = SystemClock.uptimeMillis();
        MotionEvent e = MotionEvent.obtain(downTime, now, MotionEvent.ACTION_MOVE, x, y, 0);
        try {
            PanelSwitch.touch(e, 0.0f, 0.0f);
        } finally {
            e.recycle();
        }
    }

    private static void lift(float x, float y) {
        long now = SystemClock.uptimeMillis();
        MotionEvent e = MotionEvent.obtain(downTime, now, MotionEvent.ACTION_UP, x, y, 0);
        try {
            PanelSwitch.touch(e, 0.0f, 0.0f);
        } finally {
            e.recycle();
            downX = Float.NaN;
        }
    }

    private static void record(float x, long t) {
        if (samples == XS.length) {
            System.arraycopy(XS, 1, XS, 0, XS.length - 1);
            System.arraycopy(TS, 1, TS, 0, TS.length - 1);
            samples--;
        }
        XS[samples] = x;
        TS[samples] = t;
        samples++;
    }

    private static float velocity() {
        if (samples < 2) {
            return 0.0f;
        }
        int first = 0;
        long end = TS[samples - 1];
        while (first < samples - 2 && end - TS[first] > 100L) {
            first++;
        }
        long dt = end - TS[first];
        return dt <= 0 ? 0.0f : (XS[samples - 1] - XS[first]) * 1000.0f / dt;
    }

    private static boolean navCommit(float share, float dir, float width) {
        float w = Math.max(1.0f, width);
        if (samples < 3) {
            float v = velocity() * dir;
            return v != 0.0f ? v > 0.0f : share > 0.5f;
        }
        int n = samples;
        float v1 = 0.0f;
        float v2 = 0.0f;
        float vSum = 0.0f;
        int vCount = 0;
        float aSum = 0.0f;
        int aCount = 0;
        float prevV = Float.NaN;
        long prevT = 0L;
        for (int i = Math.max(1, n - 3); i < n; i++) {
            long dtMs = TS[i] - TS[i - 1];
            if (dtMs < 1L) {
                continue;
            }
            float v = (XS[i] - XS[i - 1]) * dir / w / (dtMs / 1000.0f);
            vSum += v;
            vCount++;
            if (!Float.isNaN(prevV)) {
                float a = (v - prevV) / (dtMs / 1000.0f);
                aSum += Math.max(-5.0f / 0.016f, Math.min(5.0f / 0.016f, a));
                aCount++;
            }
            prevV = v;
            prevT = TS[i];
        }
        float vAvg = vCount > 0 ? vSum / vCount : 0.0f;
        float aAvg = aCount > 0 ? aSum / aCount : 0.0f;
        float t = Motion.NAV_DURATION * (1.0f - Math.min(1.0f, share));
        // The finger slows down hard as it lifts: the acceleration term may only take back what the velocity
        // projects, never the distance already travelled (it used to undo 60 % of the width, so switching the
        // panels needed a very long swipe).
        float ahead = t * vAvg;
        float accel = 0.5f * t * t * aAvg;
        if (ahead > 0.0f) {
            accel = Math.max(-ahead, accel);
        } else {
            accel = Math.min(0.0f, accel);
        }
        float projected = share + ahead + accel;
        View cc = current();
        float density = cc != null ? cc.getResources().getDisplayMetrics().density : 3.0f;
        // A short swipe switches the panels: ~110 dp (at most 30 % of the width) completes unless flicked back;
        // shorter, a forward flick of 0.4 width/s does.
        float threshold = Math.min(SHORT_COMMIT_DP * density / w, 0.3f);
        // The last move before the lift often repeats the position: the whole drag's speed counts as well.
        float vAll = velocity() * dir / w;
        float vFlick = Math.max(vAvg, vAll);
        if (share > threshold) {
            return vFlick > -0.3f;
        }
        return projected > threshold || vFlick > 0.4f;
    }

    private static final float SHORT_COMMIT_DP = 110.0f;

    private static View current() {
        try {
            java.lang.reflect.Method m = ControlCenter.class.getDeclaredMethod("current");
            m.setAccessible(true);
            return (View) m.invoke(null);
        } catch (Throwable th) {
            return null;
        }
    }

    static float width() {
        View cc = current();
        View root = cc != null ? cc.getRootView() : null;
        return root != null && root.getWidth() > 0 ? root.getWidth() : 1080.0f;
    }
}