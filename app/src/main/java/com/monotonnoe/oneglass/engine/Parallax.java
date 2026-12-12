package com.monotonnoe.oneglass.engine;

import android.animation.ValueAnimator;
import android.app.Activity;
import android.content.Context;
import android.hardware.Sensor;
import android.hardware.SensorEvent;
import android.hardware.SensorEventListener;
import android.hardware.SensorManager;
import android.os.Handler;
import android.os.Looper;
import android.view.Choreographer;
import android.view.Surface;
import android.view.View;
import android.view.ViewGroup;

import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Map;
import java.util.WeakHashMap;

/**
 * The Home screen's parallax (9.02; 9.03 gentler), as iOS's: the icons float over the
 * wallpaper. Tilting the phone moves each icon and widget of the Home screen's pages by up to
 * 2.5 dp and turns it by up to 0.8 degrees (seen from 800 dp), an icon's glyph a further 0.6 dp
 * over its glass (9.04). The wallpaper and the dock stay where they are; the glass's material is
 * not touched (its light already follows the tilt, {@link GlassLight}).
 *
 * <p>The tilt is the gravity sensor's, measured from the way the phone has been held for the
 * last few seconds (so holding it at any angle is the middle), smoothed per frame by a linear
 * interpolation of 0.12. Nothing runs while One UI Home is not in front, with the screen off,
 * with "Remove animations" on, or while the phone is held still. Main thread only.
 */
final class Parallax {

    /** Reach of each layer at full tilt (dp), and the icons' turn (degrees). */
    // 9.03: half of 9.02's; 9.04 gentler still, asked for "even weaker".
    static final float ICON_DP = 2.5f;
    static final float GLYPH_DP = 0.6f;
    static final float TILT_DEG = 0.8f;
    /** CSS's perspective(800px): the camera 800 dp from the icon. */
    static final float CAMERA_DP = 800f;

    private static final String WORKSPACE = ".WorkspaceCellLayout";
    private static final Handler MAIN = new Handler(Looper.getMainLooper());

    /** The tilt, smoothed. */
    static final class Motion {
        /** Gravity (in g) that is a full tilt, the tremor ignored, how fast rest follows. */
        private static final float FULL = 0.14f;
        private static final float DEAD = 0.008f;
        private static final float REST_DRIFT = 0.004f;
        /** The interpolation each frame takes towards the sensor (lerp 0.12). */
        static final float LERP = 0.12f;
        /**
         * 9.23: "still moving" in screen terms, 0.05 px of the icons' travel (it was 0.002 of
         * the full tilt, 0.014 px: the hand's tremor and the drifting rest kept frames coming
         * the whole time the phone was held). Set from the density in install().
         */
        static float eps = 0.002f;

        private boolean rested;
        private float restX;
        private float restY;
        /** Where the sensor says the layers go, and where they are, -1..1 each way. */
        float targetX;
        float targetY;
        float x;
        float y;

        void reset() {
            rested = false;
            targetX = 0f;
            targetY = 0f;
        }

        /**
         * A gravity reading (device axes, m/s^2) for a display at {@code rotation}. Screen
         * terms: x right, y down. Tilting the right edge away moves the near layer right,
         * tilting the top away moves it up.
         */
        void onGravity(float[] v, int rotation) {
            float gx = v[0] / SensorManager.GRAVITY_EARTH;
            float gy = v[1] / SensorManager.GRAVITY_EARTH;
            float sx;
            float sy;
            switch (rotation) {
                case Surface.ROTATION_90:
                    sx = -gy;
                    sy = gx;
                    break;
                case Surface.ROTATION_180:
                    sx = -gx;
                    sy = -gy;
                    break;
                case Surface.ROTATION_270:
                    sx = gy;
                    sy = -gx;
                    break;
                default:
                    sx = gx;
                    sy = gy;
            }
            if (!rested) {
                rested = true;
                restX = sx;
                restY = sy;
            }
            restX += (sx - restX) * REST_DRIFT;
            restY += (sy - restY) * REST_DRIFT;
            targetX = clamp(-dead(sx - restX) / FULL);
            targetY = clamp(dead(sy - restY) / FULL);
        }

        /** One frame's step; true while it still moves. */
        boolean step() {
            x += (targetX - x) * LERP;
            y += (targetY - y) * LERP;
            boolean moving = Math.abs(targetX - x) > eps || Math.abs(targetY - y) > eps;
            if (!moving) {
                x = targetX;
                y = targetY;
            }
            return moving;
        }

        private static float dead(float v) {
            return Math.signum(v) * Math.max(0f, Math.abs(v) - DEAD);
        }

        private static float clamp(float v) {
            return Math.max(-1f, Math.min(1f, v));
        }
    }

    /** What the parallax changed on an icon, so the launcher's own values are kept. */
    private static final class Moved {
        float baseX;
        float baseY;
        float baseRx;
        float baseRy;
        float setX = Float.NaN;
        float setY = Float.NaN;
        float setRx = Float.NaN;
        float setRy = Float.NaN;
    }

    private static final Motion MOTION = new Motion();
    private static final Map<View, Moved> MOVED = new WeakHashMap<>();
    private static final ArrayList<WeakReference<View>> ICONS = new ArrayList<>();

    private static Context app;
    private static SensorManager sensors;
    private static Sensor sensor;
    private static boolean active;
    private static boolean listening;
    private static boolean framePosted;
    private static long iconsFoundAt;
    private static float density = 2.75f;
    /** The glyph's own offset over its glass (px), read by the icons as they draw. */
    static float glyphDx;
    static float glyphDy;

    private Parallax() {
    }

    static void install(Context context) {
        if (app != null) return;
        app = context;
        density = context.getResources().getDisplayMetrics().density;
        Motion.eps = Math.max(0.002f, 0.05f / (ICON_DP * density));
        sensors = (SensorManager) context.getSystemService(Context.SENSOR_SERVICE);
        if (sensors != null) {
            sensor = sensors.getDefaultSensor(Sensor.TYPE_GRAVITY);
            if (sensor == null) sensor = sensors.getDefaultSensor(Sensor.TYPE_ACCELEROMETER);
        }
    }

    /** Starts or stops as the Home screen and the settings now say (GlassLight's state). */
    static void reconsider() {
        if (app == null) return;
        boolean want = Config.homeParallax && GlassLight.homeInFront()
                && ValueAnimator.areAnimatorsEnabled() && sensor != null;
        if (want == active) return;
        active = want;
        if (want) {
            MOTION.reset();
            iconsFoundAt = 0;
            try {
                listening = sensors.registerListener(LISTENER, sensor,
                        SensorManager.SENSOR_DELAY_GAME, MAIN);
            } catch (Throwable t) {
                listening = false;
                XLog.e("parallax sensor", t);
            }
        } else {
            if (listening) {
                try {
                    sensors.unregisterListener(LISTENER);
                } catch (Throwable ignored) {
                }
            }
            listening = false;
            // Gone at once: an app opening from an icon starts where the icon really is.
            MOTION.reset();
            MOTION.x = 0f;
            MOTION.y = 0f;
            restoreAll();
            pageDx = Float.NaN;
            pageDy = Float.NaN;
        }
    }

    private static final SensorEventListener LISTENER = new SensorEventListener() {
        @Override
        public void onSensorChanged(SensorEvent e) {
            if (!active) return;
            MOTION.onGravity(e.values, GlassLight.rotation());
            // 9.23: a frame only for a change worth a tenth of a pixel
            if (!framePosted && (Math.abs(MOTION.targetX - MOTION.x) > 2f * Motion.eps
                    || Math.abs(MOTION.targetY - MOTION.y) > 2f * Motion.eps)) {
                framePosted = true;
                Choreographer.getInstance().postFrameCallback(FRAME);
            }
        }

        @Override
        public void onAccuracyChanged(Sensor s, int accuracy) {
        }
    };

    private static final Choreographer.FrameCallback FRAME = new Choreographer.FrameCallback() {
        @Override
        public void doFrame(long frameTimeNanos) {
            framePosted = false;
            if (!active) return;
            boolean moving = MOTION.step();
            try {
                applyAll(!moving);
            } catch (Throwable t) {
                XLog.e("parallax frame", t);
            }
            if (moving) {
                framePosted = true;
                Choreographer.getInstance().postFrameCallback(this);
            }
        }
    };

    /** The Home screen's icons, found again every second (pages and icons come and go). */
    private static void findIcons() {
        long now = android.os.SystemClock.uptimeMillis();
        if (now - iconsFoundAt < 1000) return;
        iconsFoundAt = now;
        ICONS.clear();
        Activity a = GlassLight.homeActivity();
        View root = a != null && a.getWindow() != null ? a.getWindow().getDecorView() : null;
        if (root != null) collect(root, false);
    }

    private static void collect(View v, boolean onPage) {
        if (onPage && (isIcon(v) || v instanceof android.appwidget.AppWidgetHostView)) {
            ICONS.add(new WeakReference<>(v));
            return;
        }
        if (!(v instanceof ViewGroup)) return;
        boolean page = onPage || v.getClass().getName().endsWith(WORKSPACE);
        ViewGroup g = (ViewGroup) v;
        for (int i = 0; i < g.getChildCount(); i++) collect(g.getChildAt(i), page);
    }

    /** An app or folder icon (One UI's IconViewImpl or FolderIconViewImpl), not a widget. */
    private static boolean isIcon(View v) {
        for (Class<?> c = v.getClass(); c != null && c != View.class; c = c.getSuperclass()) {
            String n = c.getName();
            if (n.endsWith(".IconViewImpl") || n.endsWith(".FolderIconViewImpl")) return true;
        }
        return false;
    }

    /** 9.23: where the widgets' pages last drew their glass (px); a page redraws per 0.25 px. */
    private static float pageDx = Float.NaN;
    private static float pageDy = Float.NaN;

    private static void applyAll(boolean last) {
        findIcons();
        float dx = MOTION.x * ICON_DP * density;
        float dy = MOTION.y * ICON_DP * density;
        // Turned to keep facing the eye: the edge that went away comes back towards it.
        float ry = -MOTION.x * TILT_DEG;
        float rx = MOTION.y * TILT_DEG;
        float gx = MOTION.x * GLYPH_DP * density;
        float gy = MOTION.y * GLYPH_DP * density;
        boolean glyphMoved = Math.abs(gx - glyphDx) >= 0.2f || Math.abs(gy - glyphDy) >= 0.2f;
        if (glyphMoved) {
            glyphDx = gx;
            glyphDy = gy;
        }
        PAGES.clear();
        for (int i = ICONS.size() - 1; i >= 0; i--) {
            View v = ICONS.get(i).get();
            if (v == null || !v.isAttachedToWindow()) {
                ICONS.remove(i);
                continue;
            }
            move(v, dx, dy, rx, ry);
            if (v instanceof android.appwidget.AppWidgetHostView) {
                // A widget's glass is drawn by its page, from where the widget is: the page
                // draws again (its children keep their own drawings).
                View page = page(v);
                if (page != null && !PAGES.contains(page)) PAGES.add(page);
            } else if (glyphMoved && v.isShown()) {
                v.invalidate();
            }
        }
        // 9.23: a page draws its widgets' glass again (a whole page's drawing) only once the
        // widgets have moved a quarter of a pixel since, and on the last frame of a motion
        boolean pagesDue = last || Float.isNaN(pageDx)
                || Math.abs(dx - pageDx) >= 0.25f || Math.abs(dy - pageDy) >= 0.25f;
        if (pagesDue && !PAGES.isEmpty()) {
            pageDx = dx;
            pageDy = dy;
            for (View page : PAGES) page.invalidate();
        }
        PAGES.clear();
    }

    private static void move(View v, float dx, float dy, float rx, float ry) {
        Moved m = MOVED.get(v);
        if (m == null) {
            m = new Moved();
            MOVED.put(v, m);
            v.setCameraDistance(CAMERA_DP * density);
        }
        // A value the launcher set meanwhile (its own animation) is the new base.
        float tx = v.getTranslationX();
        if (tx != m.setX) m.baseX = tx;
        float ty = v.getTranslationY();
        if (ty != m.setY) m.baseY = ty;
        float ax = v.getRotationX();
        if (ax != m.setRx) m.baseRx = ax;
        float ay = v.getRotationY();
        if (ay != m.setRy) m.baseRy = ay;
        m.setX = m.baseX + dx;
        m.setY = m.baseY + dy;
        m.setRx = m.baseRx + rx;
        m.setRy = m.baseRy + ry;
        if (m.setX != tx) v.setTranslationX(m.setX);
        if (m.setY != ty) v.setTranslationY(m.setY);
        if (m.setRx != ax) v.setRotationX(m.setRx);
        if (m.setRy != ay) v.setRotationY(m.setRy);
    }

    private static final ArrayList<View> PAGES = new ArrayList<>();

    /** The page (One UI's WorkspaceCellLayout) a widget is on. */
    private static View page(View v) {
        for (android.view.ViewParent p = v.getParent(); p instanceof View; p = p.getParent()) {
            if (p.getClass().getName().endsWith(WORKSPACE)) return (View) p;
        }
        return null;
    }

    /** Every icon and widget back to the launcher's own values. */
    private static void restoreAll() {
        boolean glyph = glyphDx != 0f || glyphDy != 0f;
        glyphDx = 0f;
        glyphDy = 0f;
        for (Map.Entry<View, Moved> e : new ArrayList<>(MOVED.entrySet())) {
            View v = e.getKey();
            Moved m = e.getValue();
            if (v == null) continue;
            if (v.getTranslationX() == m.setX) v.setTranslationX(m.baseX);
            if (v.getTranslationY() == m.setY) v.setTranslationY(m.baseY);
            if (v.getRotationX() == m.setRx) v.setRotationX(m.baseRx);
            if (v.getRotationY() == m.setRy) v.setRotationY(m.baseRy);
            if (v instanceof android.appwidget.AppWidgetHostView) {
                View page = page(v);
                if (page != null) page.invalidate();
            } else if (glyph) {
                v.invalidate();
            }
        }
        MOVED.clear();
        ICONS.clear();
    }

    /** The glyph's offset for an icon of the Home screen's pages that is drawn as glass. */
    static boolean glyphMoves() {
        return active && (glyphDx != 0f || glyphDy != 0f);
    }
}
