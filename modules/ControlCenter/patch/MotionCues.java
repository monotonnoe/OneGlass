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
import android.content.SharedPreferences;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.hardware.Sensor;
import android.hardware.SensorEvent;
import android.hardware.SensorEventListener;
import android.hardware.SensorManager;
import android.os.Handler;
import android.os.Looper;
import android.os.PowerManager;
import android.os.SystemClock;
import android.view.Display;
import android.view.View;
import android.view.WindowManager;

/**
 * 2.76: "Motion cues": dots at the screen edges that move against the vehicle's acceleration,
 * as iOS's Vehicle Motion Cues. Off, On, or Automatic (shown while the phone feels a sustained
 * motion, as in a car, a train or a plane). Drawn in a click-through overlay window.
 */
final class MotionCues {
    static final int OFF = 0;
    static final int ON = 1;
    static final int AUTO = 2;
    private static final String PREFS = "oneglass_motion_cues";

    private static int mode = OFF;
    private static boolean loaded;
    private static boolean screenOn = true;
    private static boolean receiver;
    private static boolean listening;
    private static boolean listenFast;
    private static boolean shown;
    private static Dots dots;
    private static WindowManager wm;
    private static Handler h;
    private static Context ctx;
    /** In Automatic: the phone has felt a sustained motion lately. */
    private static boolean moving;
    private static float avg;
    private static long calmSince;
    private static long lastTick;

    private MotionCues() {
    }

    // ---- the module in the Control Center

    static void register() {
        try {
            Modules.register(new Modules.Info("motion", new Fn.Str() {
                @Override
                public String get() {
                    return Lang.t("Метки движения", "Motion cues");
                }
            }, "motion", Modules.S1x1, null, "motion"), new Fn.Factory() {
                @Override
                public Module create(Modules.Info info) {
                    return module(info);
                }
            });
        } catch (Throwable t) {
            XLog.e("motion cues: register", t);
        }
        try {
            start();
        } catch (Throwable t) {
            XLog.e("motion cues: start", t);
        }
    }

    static Module module(Modules.Info info) {
        return new ToggleModule(info, new Fn.Bool() {
            @Override
            public boolean get() {
                return mode() != OFF;
            }
        }, new Fn.ModuleAction() {
            @Override
            public void run(CCView v, Module m, String s) {
                set(mode() == OFF ? ON : OFF);
            }
        }, 0xFF0A84FF, "motion", "motion").stateText(new Fn.Str() {
            @Override
            public String get() {
                int m = mode();
                return m == AUTO ? Lang.t("Авто", "Auto")
                        : m == ON ? Lang.t("Вкл.", "On") : Lang.t("Выкл.", "Off");
            }
        }).onHold(new Fn.ModuleAction() {
            @Override
            public void run(CCView v, Module m, String s) {
                menu(v, m);
            }
        });
    }

    private static void menu(CCView v, Module m) {
        new Menu().from(v, m)
                .check("motion", Lang.t("Автоматически в транспорте", "Automatically in a vehicle"),
                        new Fn.Bool() {
                            @Override
                            public boolean get() {
                                return mode() == AUTO;
                            }
                        }, new Runnable() {
                            @Override
                            public void run() {
                                set(AUTO);
                            }
                        })
                .check("motion", Lang.t("Включено", "On"), new Fn.Bool() {
                    @Override
                    public boolean get() {
                        return mode() == ON;
                    }
                }, new Runnable() {
                    @Override
                    public void run() {
                        set(ON);
                    }
                })
                .check("motion", Lang.t("Выключено", "Off"), new Fn.Bool() {
                    @Override
                    public boolean get() {
                        return mode() == OFF;
                    }
                }, new Runnable() {
                    @Override
                    public void run() {
                        set(OFF);
                    }
                })
                .show(v);
    }

    // ---- state

    static int mode() {
        if (!loaded) {
            try {
                Context c = Controls.context();
                if (c != null) {
                    mode = c.getSharedPreferences(PREFS, 0).getInt("mode", OFF);
                    loaded = true;
                }
            } catch (Throwable t) {
                XLog.e("motion cues: load", t);
            }
        }
        return mode;
    }

    static void set(int m) {
        mode = m;
        loaded = true;
        try {
            Context c = Controls.context();
            if (c != null) {
                SharedPreferences.Editor e = c.getSharedPreferences(PREFS, 0).edit();
                e.putInt("mode", m).apply();
            }
        } catch (Throwable t) {
            XLog.e("motion cues: save", t);
        }
        moving = false;
        avg = 0f;
        // 3.26: started here if System UI had no context yet when the module registered (the
        // switch then did nothing until System UI restarted: apply() had no handler).
        if (!receiver) {
            try {
                start();
            } catch (Throwable t) {
                XLog.e("motion cues: start", t);
            }
        }
        apply();
    }

    private static void start() {
        Context c = Controls.context();
        if (c == null || receiver) {
            return;
        }
        ctx = c;
        h = new Handler(Looper.getMainLooper());
        receiver = true;
        IntentFilter f = new IntentFilter();
        f.addAction(Intent.ACTION_SCREEN_ON);
        f.addAction(Intent.ACTION_SCREEN_OFF);
        c.registerReceiver(new BroadcastReceiver() {
            @Override
            public void onReceive(Context context, Intent intent) {
                screenOn = Intent.ACTION_SCREEN_ON.equals(intent.getAction());
                apply();
            }
        }, f);
        try {
            PowerManager pm = (PowerManager) c.getSystemService(Context.POWER_SERVICE);
            screenOn = pm == null || pm.isInteractive();
        } catch (Throwable t) {
            screenOn = true;
        }
        apply();
    }

    /** Sensor and window follow the mode, the screen and (in Automatic) the felt motion. */
    private static void apply() {
        if (h == null) {
            return;
        }
        h.post(new Runnable() {
            @Override
            public void run() {
                try {
                    int m = mode();
                    boolean listen = screenOn && m != OFF;
                    boolean show = listen && (m == ON || moving);
                    if (listen) {
                        listen(show);
                    } else {
                        unlisten();
                    }
                    if (show) {
                        showDots();
                    } else {
                        hideDots();
                    }
                } catch (Throwable t) {
                    XLog.e("motion cues: apply", t);
                }
            }
        });
    }

    // ---- the sensor

    private static final SensorEventListener SENSOR = new SensorEventListener() {
        @Override
        public void onSensorChanged(SensorEvent e) {
            try {
                onAccel(e.values[0], e.values[1], e.values[2], e.timestamp);
            } catch (Throwable t) {
                XLog.e("motion cues: sensor", t);
            }
        }

        @Override
        public void onAccuracyChanged(Sensor sensor, int accuracy) {
        }
    };

    /**
     * 3.24: the sensor runs fast (game rate, no batching) only while the dots are on screen and
     * follow it. Waiting for a sustained motion in Automatic it samples at 10 Hz and lets the
     * sensor hub batch a second of events, so System UI wakes about once a second instead of
     * fifty times; the time steps come from the events' own timestamps.
     */
    private static void listen(boolean fast) {
        if (ctx == null) {
            return;
        }
        if (listening && listenFast == fast) {
            return;
        }
        SensorManager sm = (SensorManager) ctx.getSystemService(Context.SENSOR_SERVICE);
        Sensor s = sm == null ? null : sm.getDefaultSensor(Sensor.TYPE_LINEAR_ACCELERATION);
        if (s == null) {
            return;
        }
        if (listening) {
            sm.unregisterListener(SENSOR);
            listening = false;
        }
        listening = fast
                ? sm.registerListener(SENSOR, s, SensorManager.SENSOR_DELAY_GAME)
                : sm.registerListener(SENSOR, s, 100000, 1000000);
        listenFast = fast;
        lastTick = 0L;
    }

    private static void unlisten() {
        if (!listening || ctx == null) {
            return;
        }
        listening = false;
        SensorManager sm = (SensorManager) ctx.getSystemService(Context.SENSOR_SERVICE);
        if (sm != null) {
            sm.unregisterListener(SENSOR);
        }
    }

    private static void onAccel(float ax, float ay, float az, long stampNs) {
        long now = SystemClock.uptimeMillis();
        // the event's own time: batched events arrive together but keep their spacing
        float dt = lastTick == 0L ? 0.02f : Math.max(0f, Math.min(0.25f, (stampNs - lastTick) / 1e9f));
        lastTick = stampNs;
        // the screen's axes, whatever way the phone is held
        float sx = ax;
        float sy = ay;
        int rot = 0;
        try {
            Display d = wm != null ? wm.getDefaultDisplay() : null;
            if (d != null) {
                rot = d.getRotation();
            }
        } catch (Throwable t) {
            rot = 0;
        }
        switch (rot) {
            case 1:
                sx = -ay;
                sy = ax;
                break;
            case 2:
                sx = -ax;
                sy = -ay;
                break;
            case 3:
                sx = ay;
                sy = -ax;
                break;
            default:
                break;
        }
        float mag = (float) Math.sqrt(ax * ax + ay * ay + az * az);
        if (mode == AUTO) {
            // a sustained motion: the mean of the felt acceleration over some seconds
            avg += (mag - avg) * Math.min(1f, dt / 4f);
            if (!moving && avg > 0.30f) {
                moving = true;
                calmSince = 0L;
                apply();
            } else if (moving) {
                if (avg < 0.14f) {
                    if (calmSince == 0L) {
                        calmSince = now;
                    } else if (now - calmSince > 15000L) {
                        moving = false;
                        apply();
                    }
                } else {
                    calmSince = 0L;
                }
            }
        }
        if (dots != null && shown) {
            dots.feed(sx, sy, Math.min(0.1f, dt));
        }
    }

    // ---- the window

    private static void showDots() {
        if (shown || ctx == null) {
            return;
        }
        if (wm == null) {
            wm = (WindowManager) ctx.getSystemService(Context.WINDOW_SERVICE);
        }
        if (dots == null) {
            dots = new Dots(ctx);
        }
        int[] types = {2006, 2017, 2015};
        for (int type : types) {
            try {
                WindowManager.LayoutParams p = new WindowManager.LayoutParams(-1, -1, type,
                        WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE
                                | WindowManager.LayoutParams.FLAG_NOT_TOUCHABLE
                                | WindowManager.LayoutParams.FLAG_NOT_TOUCH_MODAL
                                | WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN
                                | WindowManager.LayoutParams.FLAG_LAYOUT_NO_LIMITS
                                | WindowManager.LayoutParams.FLAG_HARDWARE_ACCELERATED,
                        -3);
                p.layoutInDisplayCutoutMode = 3;
                p.setTitle("OneGlassMotionCues");
                wm.addView(dots, p);
                shown = true;
                dots.fadeIn();
                return;
            } catch (Throwable t) {
                XLog.e("motion cues: window " + type, t);
            }
        }
    }

    private static void hideDots() {
        if (!shown || dots == null) {
            return;
        }
        shown = false;
        try {
            wm.removeViewImmediate(dots);
        } catch (Throwable t) {
            XLog.e("motion cues: remove", t);
        }
    }

    /** The dots: two columns along the long edges, some by the corners; they lean against the push. */
    private static final class Dots extends View {
        private static final float[] LEFT = {0.12f, 0.27f, 0.42f, 0.57f, 0.72f, 0.87f, 0.965f};
        private static final float[] RIGHT = {0.045f, 0.19f, 0.34f, 0.49f, 0.64f, 0.79f, 0.93f};
        private final Paint fill = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint ring = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final float d;
        private float ox;
        private float oy;
        private float fx;
        private float fy;
        private float vx;
        private float vy;
        private long shownAt;

        Dots(Context c) {
            super(c);
            d = c.getResources().getDisplayMetrics().density;
            fill.setColor(0xF2FFFFFF);
            ring.setColor(0x40000000);
            setWillNotDraw(false);
        }

        void fadeIn() {
            shownAt = SystemClock.uptimeMillis();
            ox = oy = fx = fy = vx = vy = 0f;
            invalidate();
        }

        /** a: the felt acceleration on the screen's axes (x to the right, y up), m/s2. */
        void feed(float ax, float ay, float dt) {
            // the push, smoothed, then the dots follow it on a damped spring: against it
            float k = Math.min(1f, dt * 7f);
            fx += (ax - fx) * k;
            fy += (ay - fy) * k;
            float tx = clamp(-fx * 11f * d, 34f * d);
            float ty = clamp(fy * 11f * d, 34f * d);
            float stiff = 90f;
            float damp = 13f;
            vx += ((tx - ox) * stiff - vx * damp) * dt;
            vy += ((ty - oy) * stiff - vy * damp) * dt;
            ox += vx * dt;
            oy += vy * dt;
            postInvalidateOnAnimation();
        }

        private static float clamp(float v, float m) {
            return v < -m ? -m : (v > m ? m : v);
        }

        @Override
        protected void onDraw(Canvas c) {
            int w = getWidth();
            int hh = getHeight();
            float a = Math.min(1f, (SystemClock.uptimeMillis() - shownAt) / 350f);
            fill.setAlpha((int) (0xF2 * a));
            ring.setAlpha((int) (0x40 * a));
            float r = 3.1f * d;
            float lx = 13f * d + ox;
            float rx = w - 13f * d + ox;
            for (float f : LEFT) {
                dot(c, lx, hh * f + oy, r);
            }
            for (float f : RIGHT) {
                dot(c, rx, hh * f + oy, r);
            }
            if (a < 1f) {
                postInvalidateOnAnimation();
            }
        }

        private void dot(Canvas c, float x, float y, float r) {
            c.drawCircle(x, y, r + 0.9f * d, ring);
            c.drawCircle(x, y, r, fill);
        }
    }
}