/*
 * OneGlass — proprietary. Copyright (c) 2026 OneGlass. All rights reserved.
 * Licensed, not sold; see the LICENSE at the repository root. No reverse
 * engineering, derivative works or redistribution, including ports or
 * adaptations to other vendor firmwares such as Transsion HiOS / XOS / itel OS.
 */
package dev.flexy.controlcenter;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.database.ContentObserver;
import android.database.Cursor;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.os.VibrationAttributes;
import android.os.VibrationEffect;
import android.os.Vibrator;
import android.os.VibratorManager;
import android.view.HapticFeedbackConstants;
import android.view.View;

/**
 * The feel of the page column on the right, in System UI.
 *
 * <p>2.41 asked View.performHapticFeedback(CLOCK_TICK), played as EFFECT_TEXTURE_TICK, and
 * 2.42 the vibrator's own EFFECT_TICK: on a Galaxy neither is felt. 2.43 played a 20 ms pulse at
 * 220 of 255, felt but far too strong. 2.44 turned a page: a soft swell of 38 ms rising to 100
 * of 255. 2.45 turned one as the finger lands on the column too.
 *
 * <p>2.46: as set on the module's "Vibration" page ({@link Haptics}), read through its provider
 * and again whenever it changes: on or off; the feel (the page turn, a click, a tick); its
 * strength (10 to 200 %, the amplitudes scaled); and whether the touch on the column turns a page
 * too. "Try" on that page, or a new setting, plays it once here (the app may not vibrate). It is
 * the emulation of something physical (USAGE_PHYSICAL_EMULATION): One UI's vibration intensity
 * still scales it. A second turn within 30 ms belongs to the same touch.
 */
final class PageTick {
    /** The page turn: how long each step lasts (ms) and how strong it is (of 255) at 100 %. */
    static final long[] TURN_MS = {6L, 6L, 8L, 8L, 10L};
    static final int[] TURN_AMPLITUDE = {40, 75, 100, 60, 25};
    static final long CLICK_MS = 12L;
    static final int CLICK_AMPLITUDE = 120;
    static final long TICK_MS = 6L;
    static final int TICK_AMPLITUDE = 90;
    /** Without amplitude control: one tap of this length for the page turn. */
    static final long TAP_MS = 8L;
    /** A second turn this soon after the last one belongs to the same touch. */
    static final long SAME_TOUCH_MS = 30L;
    private static final Uri SETTINGS = Uri.parse("content://dev.flexy.controlcenter.settings");
    private static final Uri VALUES =
            Uri.parse("content://dev.flexy.controlcenter.settings" + Haptics.PATH);

    private static final VibrationAttributes PHYSICAL =
            VibrationAttributes.createForUsage(VibrationAttributes.USAGE_PHYSICAL_EMULATION);
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static Context app;
    private static Vibrator vibrator;
    private static boolean amplitude;
    private static boolean vibratorChecked;
    private static boolean failed;
    private static long lastTurn = -SAME_TOUCH_MS;

    private static boolean on = true;
    private static int style = Haptics.STYLE_PAGE;
    private static int strength = Haptics.STRENGTH_DEFAULT;
    private static boolean touchToo = true;
    private static VibrationEffect effect;

    private PageTick() {
    }

    /** CCView is made: its settings read, then followed; "Try" listened for. */
    static void attach(View view) {
        if (app != null) return;
        try {
            Context c = view.getContext().getApplicationContext();
            app = c != null ? c : view.getContext();
            app.getContentResolver().registerContentObserver(SETTINGS, true,
                    new ContentObserver(MAIN) {
                        @Override
                        public void onChange(boolean selfChange) {
                            load();
                        }
                    });
            app.registerReceiver(new BroadcastReceiver() {
                @Override
                public void onReceive(Context c, Intent intent) {
                    play(make(intent.getIntExtra(Haptics.EXTRA_STYLE, style),
                            intent.getIntExtra(Haptics.EXTRA_STRENGTH, strength)), null);
                }
            }, new IntentFilter(Haptics.ACTION_TRY), Context.RECEIVER_EXPORTED);
            load();
        } catch (Throwable t) {
            XLog.e("page tick: settings not followed", t);
        }
    }

    /** The page column brought another page up. */
    static void tick(View view) {
        attach(view);
        if (on) turn(view);
    }

    /** The finger landed on the page column. */
    static void touch(View view) {
        attach(view);
        if (on && touchToo) turn(view);
    }

    private static void turn(View view) {
        long now = SystemClock.uptimeMillis();
        if (now - lastTurn < SAME_TOUCH_MS) return;
        lastTurn = now;
        if (effect == null) effect = make(style, strength);
        play(effect, view);
    }

    private static void play(VibrationEffect e, View view) {
        Vibrator v = vibrator();
        if (v != null && e != null) {
            try {
                v.vibrate(e, PHYSICAL);
                return;
            } catch (Throwable t) {
                if (!failed) {
                    failed = true;
                    XLog.e("page tick: vibrate failed, the view's haptic instead", t);
                }
            }
        }
        if (view == null) return;
        try {
            view.performHapticFeedback(HapticFeedbackConstants.CLOCK_TICK);
        } catch (Throwable ignored) {
            // No haptic then.
        }
    }

    private static Vibrator vibrator() {
        if (vibratorChecked) return vibrator;
        Context c = app;
        if (c == null) return null;
        vibratorChecked = true;
        try {
            Vibrator v = null;
            VibratorManager manager = c.getSystemService(VibratorManager.class);
            if (manager != null) v = manager.getDefaultVibrator();
            if (v == null) v = c.getSystemService(Vibrator.class);
            if (v == null || !v.hasVibrator()) {
                XLog.i("page tick: no vibrator, the view's haptic instead");
                return null;
            }
            amplitude = v.hasAmplitudeControl();
            vibrator = v;
            XLog.i("page tick: vibrator" + (amplitude ? " with" : " without")
                    + " amplitude control, physical emulation");
        } catch (Throwable t) {
            XLog.e("page tick: no vibrator", t);
        }
        return vibrator;
    }

    /** The feel at a strength (percent of the amplitudes). */
    static VibrationEffect make(int feel, int percent) {
        vibrator();
        float k = Math.max(Haptics.STRENGTH_MIN, Math.min(Haptics.STRENGTH_MAX, percent)) / 100f;
        if (!amplitude) {
            long ms = feel == Haptics.STYLE_CLICK ? CLICK_MS
                    : feel == Haptics.STYLE_TICK ? TICK_MS : TAP_MS;
            return VibrationEffect.createOneShot(ms, VibrationEffect.DEFAULT_AMPLITUDE);
        }
        if (feel == Haptics.STYLE_CLICK) {
            return VibrationEffect.createOneShot(CLICK_MS, scaled(CLICK_AMPLITUDE, k));
        }
        if (feel == Haptics.STYLE_TICK) {
            return VibrationEffect.createOneShot(TICK_MS, scaled(TICK_AMPLITUDE, k));
        }
        int[] amps = new int[TURN_AMPLITUDE.length];
        for (int i = 0; i < amps.length; i++) amps[i] = scaled(TURN_AMPLITUDE[i], k);
        return VibrationEffect.createWaveform(TURN_MS, amps, -1);
    }

    private static int scaled(int amp, float k) {
        return Math.max(1, Math.min(255, Math.round(amp * k)));
    }

    /** The settings from the module's provider, off the main thread. */
    private static void load() {
        final Context c = app;
        if (c == null) return;
        new Thread(new Runnable() {
            @Override
            public void run() {
                int[] v = null;
                try (Cursor cur = c.getContentResolver().query(VALUES, null, null, null, null)) {
                    if (cur != null && cur.moveToFirst() && cur.getColumnCount() >= 4) {
                        v = new int[]{cur.getInt(0), cur.getInt(1), cur.getInt(2), cur.getInt(3)};
                    }
                } catch (Throwable t) {
                    XLog.e("page tick: settings not readable", t);
                }
                final int[] got = v;
                if (got == null) return;
                MAIN.post(new Runnable() {
                    @Override
                    public void run() {
                        on = got[0] != 0;
                        style = got[1];
                        strength = got[2];
                        touchToo = got[3] != 0;
                        effect = make(style, strength);
                        XLog.i("page tick: " + (on ? "on" : "off") + ", feel " + style + ", "
                                + strength + " %, touch " + (touchToo ? "on" : "off"));
                    }
                });
            }
        }, "ControlCenterHaptics").start();
    }
}