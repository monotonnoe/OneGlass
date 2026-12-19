/*
 * OneGlass — proprietary. Copyright (c) 2026 OneGlass. All rights reserved.
 * Licensed, not sold; see the LICENSE at the repository root. No reverse
 * engineering, derivative works or redistribution, including ports or
 * adaptations to other vendor firmwares such as Transsion HiOS / XOS / itel OS.
 */
package dev.flexy.controlcenter;

import android.app.AppOpsManager;
import android.content.Context;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.graphics.Canvas;
import android.graphics.Path;
import android.graphics.RecordingCanvas;
import android.graphics.RectF;
import android.graphics.RenderEffect;
import android.graphics.RenderNode;
import android.graphics.Shader;
import android.graphics.drawable.AdaptiveIconDrawable;
import android.graphics.drawable.Drawable;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.SystemClock;
import android.text.TextPaint;
import android.text.TextUtils;
import android.view.MotionEvent;
import java.lang.ref.WeakReference;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * Added by a local patch (3.33). The iOS privacy item of the Control Center, measured on the user's iPad recording
 * and screenshots (2 px per pt):
 * <ul>
 * <li>the row between the + and power buttons: a 19.5 pt circle (blue location, orange microphone, green camera) with
 * the white glyph, 10 pt, the app's name (15.5 pt), 10 pt, a dim chevron; centred, 30.5 pt below the buttons;</li>
 * <li>a tap on it blurs the Control Center and shows the "Privacy" panel: a hand and the title (17 pt bold), a 1 pt
 * line, then one row per app: its icon (20 pt), its name (15 pt) and, from the panel's middle, the circle and what it
 * used ("Location, recently"); a tap anywhere closes it.</li>
 * </ul>
 * The data are the system's app ops (SystemUI may read them): camera, microphone and location in use now (3.34: no
 * "recently" any more, as the system's own indicator), by apps that have a launcher icon (system services left out).
 * CCView.onDraw goes through onDraw(), the power button's drawing is followed by drawRow(), CCView.onTouchEvent asks
 * touch() first and StatusRow.draw asks statusArrow() for the location arrow left of its right-hand icons.
 * <p>3.34: location counts only while it is in use now: an app holds a location request (the monitor_location ops
 * run) or got a fix in the last few seconds; no "recently" for it. The row fades in and out (ease in-out) instead of
 * popping, so it goes away smoothly when the app stops tracking.
 */
final class Privacy {
    static final int CAMERA = 0;
    static final int MIC = 1;
    static final int LOCATION = 2;

    private static final String[] OPS = {
        "android:camera", "android:record_audio", "android:fine_location", "android:coarse_location",
    };
    private static final String[] OPS_MONITOR = {
        "android:camera", "android:record_audio", "android:fine_location", "android:coarse_location",
        "android:monitor_location", "android:monitor_location_high_power",
    };
    /** A location fix this recent still counts as in use (apps that ask every few seconds stay shown). */
    private static final long LOCATION_NOTED_MS = 8000L;
    private static final long FADE_IN_MS = 260L;
    private static final long FADE_OUT_MS = 520L;
    private static final long QUERY_MS = 1000L;
    private static final int OP_FLAGS_ALL = 0x1f;

    private static final int[] COLOR = {0xff30d158, 0xffff9f0a, 0xff0a84ff};
    private static final String[] GLYPH = {"video.fill", "mic.fill", "location.fill"};
    /** Glyph ink in pt inside a 19.5 pt circle (the iPad's location arrow: 9 x 8.5 pt). */
    private static final float[][] INK = {{10.5f, 7.0f}, {7.0f, 10.5f}, {9.0f, 8.5f}};

    // geometry, pt (the iPad's, y from the top of the Control Center's frame)
    private static final float ROW_Y = 67.0f;
    private static final float ROW_CX = 196.5f;
    private static final float ROW_MAX_TEXT = 170.0f;
    private static final float CIRCLE = 19.5f;
    private static final float GAP = 10.0f;
    private static final float NAME = 15.5f;
    private static final float CHEVRON_W = 6.5f;
    private static final float CHEVRON_H = 11.5f;
    private static final int CHEVRON = 0x3bffffff;
    private static final float PANEL_L = 17.75f;
    private static final float PANEL_R = 375.25f;
    private static final float TITLE_Y = 89.0f;
    private static final float TITLE = 17.0f;
    private static final float LINE_Y = 107.5f;
    private static final int LINE = 0x28ffffff;
    private static final float LIST_Y = 132.25f;
    private static final float LIST_PITCH = 44.0f;
    private static final float ICON = 20.0f;
    private static final float ROW_NAME = 15.0f;
    private static final float KIND = 13.0f;
    private static final int KIND_COLOR = 0xccffffff;
    private static final float CAP = 0.705f;
    private static final float BLUR_PT = 22.0f;
    private static final int DIM = 0x40000000;
    /**
     * 3.40: under the blurred Control Center, over what is behind its window (the app, blurred by
     * the system's own blur behind the shade, which this blur cannot reach): it showed through,
     * readable, where the iPad shows only the blurred controls on dark.
     * 3.58: 65 % still let bright home-screen digits through (a quarter of their light passed both
     * layers); now fully black under the blurred Control Center, as on the iPad.
     */
    private static final int BEHIND = 0xff000000;
    private static final long ANIM_MS = 260L;

    static final class Use {
        String pkg;
        int uid;
        int type;
        boolean active;
        long last;
        CharSequence label;
        Drawable icon;
    }

    private static volatile List<Use> uses = Collections.emptyList();
    private static final Map<String, Boolean> LAUNCHABLE = new HashMap<>();
    private static final Map<String, CharSequence> LABELS = new HashMap<>();
    private static final Map<String, Drawable> ICONS = new HashMap<>();
    private static HandlerThread thread;
    private static Handler bg;
    private static long askedAt;
    private static volatile boolean asking;
    private static WeakReference<CCView> viewRef = new WeakReference<>(null);
    private static boolean glyphsAdded;

    private static Use rowUse;
    private static float rowA;
    private static long rowAt;
    private static final Runnable REFRESH = new Runnable() {
        @Override
        public void run() {
            CCView view = viewRef.get();
            if (view != null) {
                view.refresh();
            }
        }
    };
    private static boolean monitorOps = true;

    private static final RectF rowHit = new RectF();
    private static boolean rowShown;
    private static boolean pressRow;
    private static boolean open;
    private static float t;
    private static long stepAt;
    private static RenderNode node;
    private static final RectF R = new RectF();
    private static final Path CLIP = new Path();

    private Privacy() {
    }

    // ---- data ----

    private static void ask(CCView v) {
        long now = SystemClock.uptimeMillis();
        if (asking || now - askedAt < QUERY_MS) {
            return;
        }
        askedAt = now;
        asking = true;
        viewRef = new WeakReference<>(v);
        final Context ctx = v.getContext().getApplicationContext() != null
                ? v.getContext().getApplicationContext() : v.getContext();
        try {
            if (bg == null) {
                thread = new HandlerThread("cc-privacy");
                thread.start();
                bg = new Handler(thread.getLooper());
            }
            bg.post(new Runnable() {
                @Override
                public void run() {
                    try {
                        List<Use> next = query(ctx);
                        if (!same(uses, next)) {
                            uses = next;
                            final CCView view = viewRef.get();
                            if (view != null) {
                                // the content is recorded once and replayed: refresh() records it again
                                view.post(new Runnable() {
                                    @Override
                                    public void run() {
                                        view.refresh();
                                    }
                                });
                            }
                        }
                    } catch (Throwable th) {
                        XLog.e("privacy query", th);
                    } finally {
                        asking = false;
                        final CCView view = viewRef.get();
                        if (view != null) {
                            // the Control Center may sit still and draw nothing: keep asking while it shows
                            view.post(POLL_LATER);
                        }
                    }
                }
            });
        } catch (Throwable th) {
            asking = false;
            XLog.e("privacy thread", th);
        }
    }

    private static final Runnable POLL = new Runnable() {
        @Override
        public void run() {
            CCView view = viewRef.get();
            if (view != null && view.isAttachedToWindow() && view.privacyShown() > 0.0f) {
                ask(view);
            }
        }
    };

    private static final Runnable POLL_LATER = new Runnable() {
        @Override
        public void run() {
            CCView view = viewRef.get();
            if (view != null) {
                view.removeCallbacks(POLL);
                view.postDelayed(POLL, QUERY_MS + 50L);
            }
        }
    };

    private static boolean same(List<Use> a, List<Use> b) {
        if (a.size() != b.size()) {
            return false;
        }
        for (int i = 0; i < a.size(); i++) {
            Use x = a.get(i);
            Use y = b.get(i);
            if (!x.pkg.equals(y.pkg) || x.type != y.type || x.active != y.active) {
                return false;
            }
        }
        return true;
    }

    private static List<Use> query(Context ctx) throws Exception {
        AppOpsManager ao = ctx.getSystemService(AppOpsManager.class);
        Method m = AppOpsManager.class.getMethod("getPackagesForOps", String[].class);
        List<?> list;
        if (monitorOps) {
            try {
                list = (List<?>) m.invoke(ao, (Object) OPS_MONITOR);
            } catch (Throwable th) {
                monitorOps = false;
                XLog.e("privacy monitor ops", th);
                list = (List<?>) m.invoke(ao, (Object) OPS);
            }
        } else {
            list = (List<?>) m.invoke(ao, (Object) OPS);
        }
        long now = System.currentTimeMillis();
        Map<String, Use> byKey = new HashMap<>();
        if (list != null) {
            for (Object po : list) {
                String pkg = (String) call(po, "getPackageName");
                int uid = (Integer) call(po, "getUid");
                if (pkg == null || uid % 100000 < 10000 || "com.android.systemui".equals(pkg)
                        || pkg.equals(ctx.getPackageName())) {
                    continue;
                }
                List<?> ops = (List<?>) call(po, "getOps");
                if (ops == null) {
                    continue;
                }
                for (Object oe : ops) {
                    String op = (String) call(oe, "getOpStr");
                    if (op == null) {
                        continue;
                    }
                    int type = op.endsWith("camera") ? CAMERA : op.endsWith("record_audio") ? MIC : LOCATION;
                    boolean active = Boolean.TRUE.equals(call(oe, "isRunning"));
                    long last = lastAccess(oe);
                    if (type == LOCATION) {
                        // only now: a running request, or a fix delivered a moment ago (the monitor ops only run)
                        if (!active && !op.contains("monitor") && last > 0 && now - last <= LOCATION_NOTED_MS) {
                            active = true;
                        }
                        if (!active) {
                            continue;
                        }
                    } else if (!active) {
                        // 3.34: camera and microphone only while in use, as the system's own indicator
                        continue;
                    }
                    String key = pkg + "|" + type;
                    Use u = byKey.get(key);
                    if (u == null) {
                        u = new Use();
                        u.pkg = pkg;
                        u.uid = uid;
                        u.type = type;
                        byKey.put(key, u);
                    }
                    u.active |= active;
                    u.last = Math.max(u.last, active ? now : last);
                }
            }
        }
        PackageManager pm = ctx.getPackageManager();
        List<Use> out = new ArrayList<>();
        for (Use u : byKey.values()) {
            Boolean ok;
            synchronized (LAUNCHABLE) {
                ok = LAUNCHABLE.get(u.pkg);
            }
            if (ok == null) {
                ok = pm.getLaunchIntentForPackage(u.pkg) != null;
                synchronized (LAUNCHABLE) {
                    LAUNCHABLE.put(u.pkg, ok);
                }
            }
            if (!ok) {
                continue;
            }
            CharSequence label;
            Drawable icon;
            synchronized (LABELS) {
                label = LABELS.get(u.pkg);
                icon = ICONS.get(u.pkg);
            }
            if (label == null) {
                try {
                    ApplicationInfo ai = pm.getApplicationInfo(u.pkg, 0);
                    label = pm.getApplicationLabel(ai);
                    icon = pm.getApplicationIcon(ai);
                } catch (Throwable th) {
                    label = u.pkg;
                    icon = null;
                }
                synchronized (LABELS) {
                    LABELS.put(u.pkg, label);
                    if (icon != null) {
                        ICONS.put(u.pkg, icon);
                    }
                }
            }
            u.label = label;
            u.icon = icon;
            out.add(u);
        }
        // in use first, then camera, microphone, location; the latest first
        Collections.sort(out, (a, b) -> {
            if (a.active != b.active) {
                return a.active ? -1 : 1;
            }
            if (a.type != b.type) {
                return a.type - b.type;
            }
            return Long.compare(b.last, a.last);
        });
        return out;
    }

    private static long lastAccess(Object oe) {
        try {
            Object v = oe.getClass().getMethod("getLastAccessTime", int.class).invoke(oe, OP_FLAGS_ALL);
            return v instanceof Long ? (Long) v : -1L;
        } catch (Throwable th) {
            try {
                Object v = call(oe, "getTime");
                return v instanceof Long ? (Long) v : -1L;
            } catch (Throwable th2) {
                return -1L;
            }
        }
    }

    private static Object call(Object o, String name) throws Exception {
        return o.getClass().getMethod(name).invoke(o);
    }

    private static void addGlyphs() {
        if (glyphsAdded) {
            return;
        }
        glyphsAdded = true;
        try {
            if (!GlyphData.has("mic.fill")) {
                GlyphData.add("mic.fill", true, "M395-435q-35-35-35-85v-240q0-50 35-85t85-35q50 0 85 35t35 85v240q0 50-35 85t-85 35q-50 0-85-35Zm45 275v-83q-92-13-157.5-78T203-479q-2-17 9-29t28-12q17 0 28.5 11.5T284-480q14 70 69.5 115T480-320q72 0 127-45.5T676-480q4-17 15.5-28.5T720-520q17 0 28 12t9 29q-14 91-79 157t-158 79v83q0 17-11.5 28.5T480-120q-17 0-28.5-11.5T440-160Z", null, 0.0f);
            }
            if (!GlyphData.has("location.fill")) {
                GlyphData.add("location.fill", true, "M402-402 143-507q-13-5-19-15.5t-6-21.5q0-11 6.5-21.5T144-581l614-228q12-5 23-2t19 11q8 8 11 19t-2 23L581-144q-5 13-15.5 19.5T544-118q-11 0-21.5-6T507-143L402-402Z", null, 0.0f);
            }
            if (!GlyphData.has("video.fill")) {
                GlyphData.add("video.fill", true, "M160-160q-33 0-56.5-23.5T80-240v-480q0-33 23.5-56.5T160-800h480q33 0 56.5 23.5T720-720v180l126-126q10-10 22-5t12 19v344q0 14-12 19t-22-5L720-420v180q0 33-23.5 56.5T640-160H160Z", null, 0.0f);
            }
        } catch (Throwable th) {
            XLog.e("privacy glyphs", th);
        }
    }

    // ---- drawing ----

    /** CCView.onDraw: the Control Center, blurred under the panel while it shows. */
    static void onDraw(CCView v, Canvas c) {
        if (open && v.privacyShown() < 0.5f) {
            // the Control Center closed, went to editing or turned: the panel goes with it
            open = false;
            t = 0.0f;
        }
        if (v.privacyShown() > 0.0f) {
            // the content is replayed between recordings, so the apps are asked for here, not in drawRow
            ask(v);
        }
        step(v);
        if (t <= 0.001f || !c.isHardwareAccelerated()) {
            // 3.48: through TileMenu, which keeps the frame under a menu that is clear glass
            TileMenu.drawFrame(v, c);
        } else {
            try {
                if (node == null) {
                    node = new RenderNode("cc-privacy");
                }
                node.setPosition(0, 0, v.getWidth(), v.getHeight());
                RecordingCanvas rc = node.beginRecording();
                try {
                    v.drawSafely(rc);
                } finally {
                    node.endRecording();
                }
                float e = ease(t);
                float r = BLUR_PT * v.pt() * e;
                node.setRenderEffect(r > 0.5f ? RenderEffect.createBlurEffect(r, r, Shader.TileMode.DECAL) : null);
                c.drawColor(Style.alpha(BEHIND, e));
                c.drawRenderNode(node);
            } catch (Throwable th) {
                XLog.e("privacy blur", th);
            }
        }
        // 3.45: the power button brightening while it is held
        LaunchPowerOff.holdGlow(v, c);
        if (t > 0.001f) {
            try {
                drawPanel(v, c, ease(t));
            } catch (Throwable th) {
                XLog.e("privacy panel", th);
            }
        }
        if ((open && t < 1.0f) || (!open && t > 0.0f)) {
            v.postInvalidateOnAnimation();
        }
    }

    private static void step(CCView v) {
        long now = SystemClock.uptimeMillis();
        float dt = stepAt == 0L ? 0.0f : Math.min(0.05f, (now - stepAt) / (float) ANIM_MS);
        stepAt = now;
        t = open ? Math.min(1.0f, t + dt) : Math.max(0.0f, t - dt);
    }

    private static float ease(float x) {
        return 1.0f - (1.0f - x) * (1.0f - x) * (1.0f - x);
    }

    /** After the + and power buttons: the app that uses (or used) the camera, microphone or location. */
    static void drawRow(CCView v, Canvas c, float alpha) {
        try {
            addGlyphs();
            ask(v);
            List<Use> list = uses;
            Use top = list.isEmpty() ? null : list.get(0);
            if (top != null) {
                rowUse = top;
            }
            float target = top != null ? 1.0f : 0.0f;
            long now = SystemClock.uptimeMillis();
            if (v.privacyShown() <= 0.01f || v.landscape()) {
                // not on screen: no fade, the row is simply there or not when it opens
                rowA = target;
            } else if (rowA != target) {
                long dt = rowAt == 0L ? 0L : Math.min(50L, now - rowAt);
                rowA = target > rowA ? Math.min(target, rowA + dt / (float) FADE_IN_MS)
                        : Math.max(target, rowA - dt / (float) FADE_OUT_MS);
            }
            if (rowA != target) {
                // the content is recorded once and replayed: record it again next frame
                rowAt = now;
                if (viewRef.get() != v) {
                    viewRef = new WeakReference<>(v);
                }
                v.removeCallbacks(REFRESH);
                v.postOnAnimation(REFRESH);
            } else {
                rowAt = 0L;
            }
            if (rowA <= 0.0f) {
                rowUse = null;
            }
            Use u = rowUse;
            if (u == null || v.landscape()) {
                rowShown = false;
                return;
            }
            float k = rowA * rowA * (3.0f - 2.0f * rowA);
            alpha *= k;
            float pt = v.pt();
            float cy = v.sy(ROW_Y);
            float cx = v.sx(ROW_CX);
            TextPaint tp = v.text(NAME, 510, Style.alpha(0xffffffff, alpha));
            String label = TextUtils.ellipsize(u.label, tp, ROW_MAX_TEXT * pt, TextUtils.TruncateAt.END).toString();
            float tw = tp.measureText(label);
            float d = CIRCLE * pt;
            float total = d + GAP * pt + tw + GAP * pt + CHEVRON_W * pt;
            float x = cx - total / 2.0f;
            v.fillCircle(c, x + d / 2.0f, cy, d / 2.0f, Style.alpha(COLOR[u.type], alpha));
            Glyphs.drawInkFit(c, GLYPH[u.type], x + d / 2.0f, cy, INK[u.type][0] * pt, INK[u.type][1] * pt,
                    Style.alpha(0xffffffff, alpha));
            float tx = x + d + GAP * pt;
            c.drawText(label, tx, cy + CAP * NAME * pt / 2.0f, tp);
            Glyphs.drawInkFit(c, "chevron.right", tx + tw + GAP * pt + CHEVRON_W * pt / 2.0f, cy,
                    CHEVRON_W * pt, CHEVRON_H * pt, Style.alpha(CHEVRON, alpha));
            rowHit.set(x - 8.0f * pt, cy - 16.0f * pt, x + total + 8.0f * pt, cy + 16.0f * pt);
            rowShown = top != null && alpha > 0.5f;
        } catch (Throwable th) {
            rowShown = false;
            XLog.e("privacy row", th);
        }
    }

    /**
     * 3.43: the hand of the "Privacy" title, traced from the iPad (2 px a point): it was a Material
     * hand with round fingertips and a slanted wrist. Four upright fingers 1.9 pt wide with round
     * tips (tops 9.08 / 8.38 / 7.89 / 5.80 pt above the centre: middle, ring, index, little), cut
     * apart by 0.6 pt gaps that end at the palm; the palm a half-ellipse below (5.86 x 5.44 pt);
     * the thumb a tapered capsule (0.93 pt tip, 1.54 pt base) leaning out 25 degrees. 13.72 x 18.16 pt,
     * its centre 10.85 pt from the panel's left and 0.57 pt below the title's cap centre. The
     * fitted outline differs from the iPad pixels by 0.7 % on average.
     */
    private static final float HAND_X = 10.85f;
    private static final float HAND_DY = 0.57f;
    /** left, width, top of each finger: little, ring, middle, index. */
    private static final float[][] FINGERS = {
            {-6.858f, 1.904f, -5.798f},
            {-4.258f, 1.909f, -8.384f},
            {-1.605f, 1.888f, -9.082f},
            {0.958f, 1.954f, -7.894f}};
    /** where each gap ends at the palm: little-ring, ring-middle, middle-index. */
    private static final float[] GAP_END = {-0.038f, -0.809f, -0.789f};
    private static final float PALM_CX = -0.959f;
    private static final float PALM_CY = 3.639f;
    private static final float PALM_RX = 5.860f;
    private static final float PALM_RY = 5.443f;
    private static Path handPath;

    private static Path hand() {
        Path h = handPath;
        if (h != null) {
            return h;
        }
        RectF o = new RectF();
        h = new Path();
        for (float[] f : FINGERS) {
            float l = f[0];
            float w = f[1];
            float t = f[2];
            Path p = new Path();
            p.moveTo(l, PALM_CY);
            p.lineTo(l, t + w / 2.0f);
            o.set(l, t, l + w, t + w);
            p.arcTo(o, 180.0f, 180.0f, false);
            p.lineTo(l + w, PALM_CY);
            p.close();
            h.op(p, Path.Op.UNION);
        }
        float little = FINGERS[0][0];
        float ring = FINGERS[1][0];
        float middle = FINGERS[2][0];
        float right = FINGERS[3][0] + FINGERS[3][1];
        Path palm = new Path();
        palm.moveTo(little, PALM_CY);
        palm.lineTo(little, GAP_END[0]);
        palm.lineTo(ring, GAP_END[0]);
        palm.lineTo(ring, GAP_END[1]);
        palm.lineTo(middle, GAP_END[1]);
        palm.lineTo(middle, GAP_END[2]);
        palm.lineTo(right, GAP_END[2]);
        palm.lineTo(right, PALM_CY);
        palm.close();
        h.op(palm, Path.Op.UNION);
        Path bottom = new Path();
        o.set(PALM_CX - PALM_RX, PALM_CY - PALM_RY, PALM_CX + PALM_RX, PALM_CY + PALM_RY);
        bottom.moveTo(PALM_CX + PALM_RX, PALM_CY);
        bottom.arcTo(o, 0.0f, 180.0f, false);
        bottom.close();
        h.op(bottom, Path.Op.UNION);
        Path thumb = new Path();
        thumb.addCircle(5.926f, -0.770f, 0.932f, Path.Direction.CW);
        h.op(thumb, Path.Op.UNION);
        thumb.rewind();
        thumb.addCircle(2.964f, 5.509f, 1.537f, Path.Direction.CW);
        h.op(thumb, Path.Op.UNION);
        thumb.rewind();
        thumb.moveTo(5.120f, -1.239f);
        thumb.lineTo(6.800f, -0.447f);
        thumb.lineTo(4.405f, 6.041f);
        thumb.lineTo(1.636f, 4.735f);
        thumb.close();
        h.op(thumb, Path.Op.UNION);
        handPath = h;
        return h;
    }

    private static void drawPanel(CCView v, Canvas c, float a) {
        float pt = v.pt();
        c.drawColor(Style.alpha(DIM, a));
        float left = v.sx(PANEL_L);
        float right = v.sx(PANEL_R);
        float mid = (left + right) / 2.0f;
        int white = Style.alpha(0xffffffff, a);
        float ty = v.sy(TITLE_Y);
        c.save();
        c.translate(left + HAND_X * pt, ty + HAND_DY * pt);
        c.scale(pt, pt);
        c.drawPath(hand(), v.flat(white));
        c.restore();
        TextPaint title = v.text(TITLE, 650, white);
        c.drawText(Lang.t("Конфиденциальность", "Privacy"), left + 29.5f * pt, ty + CAP * TITLE * pt / 2.0f, title);
        R.set(left, v.sy(LINE_Y), right, v.sy(LINE_Y) + Math.max(1.0f, pt));
        c.drawRect(R, v.flat(Style.alpha(LINE, a)));
        List<Use> list = uses;
        for (int i = 0; i < list.size() && i < 6; i++) {
            Use u = list.get(i);
            float cy = v.sy(LIST_Y + i * LIST_PITCH);
            float s = ICON * pt;
            R.set(left + 2.0f * pt, cy - s / 2.0f, left + 2.0f * pt + s, cy + s / 2.0f);
            drawIcon(c, u.icon, R, 4.5f * pt, a);
            TextPaint name = v.text(ROW_NAME, 400, white);
            float nx = left + 31.5f * pt;
            float circleL = mid - 8.25f * pt;
            String label = TextUtils.ellipsize(u.label, name, circleL - 10.0f * pt - nx, TextUtils.TruncateAt.END).toString();
            c.drawText(label, nx, cy + CAP * ROW_NAME * pt / 2.0f, name);
            float d = 19.0f * pt;
            v.fillCircle(c, circleL + d / 2.0f, cy, d / 2.0f, Style.alpha(COLOR[u.type], a));
            Glyphs.drawInkFit(c, GLYPH[u.type], circleL + d / 2.0f, cy, INK[u.type][0] * pt * 0.97f,
                    INK[u.type][1] * pt * 0.97f, white);
            TextPaint kind = v.text(KIND, 400, Style.alpha(KIND_COLOR, a));
            String what = kind(u.type) + (u.active ? "" : Lang.t(", недавно", ", recently"));
            float kx = circleL + d + 8.0f * pt;
            what = TextUtils.ellipsize(what, kind, right - kx, TextUtils.TruncateAt.END).toString();
            c.drawText(what, kx, cy + CAP * KIND * pt / 2.0f, kind);
        }
    }

    private static String kind(int type) {
        switch (type) {
            case CAMERA:
                return Lang.t("Камера", "Camera");
            case MIC:
                return Lang.t("Микрофон", "Microphone");
            default:
                return Lang.t("Геопозиция", "Location");
        }
    }

    private static void drawIcon(Canvas c, Drawable icon, RectF r, float radius, float a) {
        if (icon == null) {
            return;
        }
        int save = c.save();
        ContinuousCorners.path(CLIP, r, radius);
        c.clipPath(CLIP);
        int al = Math.round(255 * a);
        if (icon instanceof AdaptiveIconDrawable) {
            // the layers are 108 units with the visible 72 in the middle: fill the square with that 72
            AdaptiveIconDrawable ad = (AdaptiveIconDrawable) icon;
            float k = r.width() * 108.0f / 72.0f;
            int l = Math.round(r.centerX() - k / 2.0f);
            int tp = Math.round(r.centerY() - k / 2.0f);
            int size = Math.round(k);
            Drawable b = ad.getBackground();
            Drawable f = ad.getForeground();
            if (b != null) {
                b.setBounds(l, tp, l + size, tp + size);
                b.setAlpha(al);
                b.draw(c);
            }
            if (f != null) {
                f.setBounds(l, tp, l + size, tp + size);
                f.setAlpha(al);
                f.draw(c);
            }
        } else {
            icon.setBounds(Math.round(r.left), Math.round(r.top), Math.round(r.right), Math.round(r.bottom));
            icon.setAlpha(al);
            icon.draw(c);
        }
        c.restoreToCount(save);
    }

    // ---- touch ----

    /** CCView.onTouchEvent asks first: true when the row or the panel took the event. */
    static boolean touch(CCView v, MotionEvent e) {
        try {
            int a = e.getActionMasked();
            if (open || t > 0.001f) {
                if (a == MotionEvent.ACTION_UP && open) {
                    open = false;
                    stepAt = 0L;
                    v.invalidate();
                }
                return true;
            }
            if (a == MotionEvent.ACTION_DOWN) {
                pressRow = rowShown && !uses.isEmpty() && v.privacyShown() > 0.99f
                        && rowHit.contains(e.getX(), e.getY());
                return pressRow;
            }
            if (!pressRow) {
                return false;
            }
            if (a == MotionEvent.ACTION_UP) {
                pressRow = false;
                if (rowHit.contains(e.getX(), e.getY()) && !uses.isEmpty() && v.privacyShown() > 0.99f) {
                    open = true;
                    stepAt = 0L;
                    v.invalidate();
                }
            } else if (a == MotionEvent.ACTION_CANCEL) {
                pressRow = false;
            }
            return true;
        } catch (Throwable th) {
            XLog.e("privacy touch", th);
            return false;
        }
    }

    // ---- status row ----

    /**
     * StatusRow.draw, left of the right-hand icons: the location arrow while an app uses location now, 11 x 10.5 pt,
     * 7.7 pt before the icons, as on the iPad. Returns the new left edge.
     */
    static float statusArrow(Canvas c, CCView v, float left, float cy, int color) {
        try {
            boolean on = false;
            for (Use u : uses) {
                if (u.type == LOCATION && u.active) {
                    on = true;
                    break;
                }
            }
            ask(v);
            if (!on) {
                return left;
            }
            addGlyphs();
            float pt = v.pt();
            float w = 11.0f * pt;
            float x = left - 7.7f * pt - w / 2.0f;
            Glyphs.drawInkFit(c, "location.fill", x, cy, w, 10.5f * pt, color);
            return x - w / 2.0f;
        } catch (Throwable th) {
            XLog.e("privacy arrow", th);
            return left;
        }
    }
}