package dev.flexy.controlcenter;

import android.animation.ValueAnimator;
import android.app.ActivityOptions;
import android.app.Notification;
import android.app.PendingIntent;
import android.content.Context;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.content.res.Resources;
import android.database.ContentObserver;
import android.database.Cursor;
import android.graphics.Bitmap;
import android.graphics.BitmapShader;
import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Point;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.RenderEffect;
import android.graphics.RenderNode;
import android.graphics.RuntimeShader;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.graphics.drawable.AdaptiveIconDrawable;
import android.graphics.drawable.Drawable;
import android.media.MediaMetadata;
import android.media.Rating;
import android.media.session.MediaController;
import android.media.session.PlaybackState;
import android.net.Uri;
import android.os.Bundle;
import android.content.Intent;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Build;
import android.os.Looper;
import android.os.SystemClock;
import android.service.notification.NotificationListenerService;
import android.service.notification.StatusBarNotification;
import android.text.Layout;
import android.text.StaticLayout;
import android.text.TextPaint;
import android.text.TextUtils;
import android.text.format.DateFormat;
import android.util.DisplayMetrics;
import android.view.Display;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.ViewTreeObserver;
import android.view.WindowManager;
import android.view.animation.PathInterpolator;
import android.widget.OverScroller;
import android.widget.TextView;
import de.robv.android.xposed.XC_MethodHook;
import de.robv.android.xposed.XposedBridge;
import java.lang.ref.WeakReference;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.Date;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;

/**
 * An iOS 26 Notification Center in place of One UI's notification panel (the shade's left
 * side), drawn from the "Hierarchy" concept: the time and date, a "Priority | Recent" switch and
 * a button that clears all, the playing media as a live activity, then the notifications as
 * glass cards. Priority puts them in iOS's order (live activities, calls, time sensitive,
 * communication) with the rest in a stack at the end; Recent lists them all, newest first.
 *
 * <p>2.49 copies the concept's numbers (measured on its 2560 px picture and on the video of it
 * opening, in points of a 393 pt wide phone): the place and size of every element, the glass
 * (a 22% grey over the blurred screen, a black hairline and a light line inside it lit from
 * above and below, corners of 23 pt), SF Pro's weights and sizes, the background (the screen
 * blurred by 9.5 pt and dimmed to 64%), and the opening: the clock flies from the status bar
 * into the header, the date slides out after it, then every row drops in from above on a spring
 * (damping 0.70, 15.4 rad/s), one after another. The background is our own capture of the
 * screen under the shade, blurred here, with One UI's own as the fallback.
 *
 * <p>The notifications are System UI's own: its {@code NotificationListener} (a system
 * notification listener) is caught when it connects and asked for them whenever the panel opens
 * or a notification comes or goes. A tap opens one (its content intent, through System UI's
 * activity starter), a swipe sideways dismisses it, the cross clears all that can be cleared.
 * One UI's own list and header stay where they are, clipped to nothing while this is shown.
 */
final class NotifCenter extends View {
    static final String COLUMN = "notif_center";
    /** 2.56: the background blurred and toned as Control Center's (1, the default) or as the concept's. */
    static final String BLUR_COLUMN = "nc_blur";
    private static volatile boolean ccBlur = true;
    private static final Uri SETTINGS = Uri.parse("content://dev.flexy.controlcenter.settings");
    private static final Uri VALUES =
            Uri.parse("content://dev.flexy.controlcenter.settings" + Haptics.PATH);
    private static final String LISTENER = "com.android.systemui.statusbar.NotificationListener";
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final Rect NOTHING = new Rect();
    private static final PathInterpolator EASE = new PathInterpolator(0.2f, 0f, 0f, 1f);

    /** SecPanelSplitHelper.currentState of the notification shade (PanelTransitionState). */
    private static final int SHADE_STATE = 1;
    private static final int SLIDING = 2;
    private static final int TYPE_STATUS_BAR = 2000;
    private static final int G_LIVE = 0;
    private static final int G_CALL = 1;
    private static final int G_TIME = 2;
    private static final int G_TALK = 3;
    private static final int G_REST = 4;

    private static final int R_HEADER = 0;
    private static final int R_SEG = 1;
    private static final int R_MEDIA = 2;
    private static final int R_CARD = 3;
    private static final int R_STACK = 4;
    private static final int R_EMPTY = 5;
    /** 2.58: over an opened app stack, the app's name and "Show less". */
    private static final int R_FOLD = 6;
    private static final float FOLD_H = 34f;
    private static final float FOLD_PILL_H = 26f;
    /** 2.58: a notification opened by a long press: its whole text, then its buttons. */
    private static final int OPEN_LINES = 14;
    private static final float ACT_H = 34f;
    private static final float ACT_PAD = 10f;
    private static final float ACT_GAP = 8f;

    // ---- the concept's design, in points (pt) of a 393 pt wide phone; y from the screen's top

    private static final float MARGIN_L = 13.33f;
    private static final float MARGIN_R = 13.67f;
    private static final float MAX_COLUMN = 520f;

    /** The time: SF Pro Display Semibold; its ink starts 16.05 pt into the column. */
    private static final float TIME_PT = 35.06f;
    private static final float TIME_INK_X = 16.05f;
    private static final float TIME_BASE = 94.0f;
    /** The date: SF Pro Display Semibold, 21.75 pt after the time, centred on it. */
    private static final float DATE_PT = 23.36f;
    private static final float DATE_GAP = 21.75f;
    private static final float DATE_ALPHA = 0.9f;

    /** The switch: a light track, a white pill, black SF Pro Text Medium labels. */
    private static final float SEG_X = 0.17f;
    private static final float SEG_TOP = 119.0f;
    private static final float SEG_H = 31.3f;
    private static final float SEG_END = 47.67f;
    private static final float PILL_X = 2.1f;
    private static final float PILL_Y = 2.3f;
    private static final float PILL_SHORT = 1.9f;
    private static final float LABEL_PT = 13f;
    private static final float LABEL_BASE = 20.75f;
    private static final float X_RADIUS = 17f;
    private static final float X_CX = 17.37f;
    private static final float X_INK = 11.45f;
    /** The × is drawn with round-capped lines this thick (SF Symbols' regular xmark). */
    private static final float X_STROKE = 1.38f;

    private static final float CONTENT_TOP = 166.62f;
    private static final float GROUP_GAP = 30.6f;
    private static final float ITEM_GAP = 7.3f;

    /** A notification: 65.27 pt for one line of text, corners of 23 pt. */
    private static final float CARD_H = 65.27f;
    private static final float CARD_R = 23f;
    private static final float LINE = 17.9f;
    private static final float ICON = 37.4f;
    private static final float ICON_X = 14.14f;
    private static final float TEXT_X = 61.9f;
    private static final float TEXT_PT = 14.3f;
    private static final float TITLE_BASE = 29.5f;
    private static final float BODY_BASE = 46.65f;
    private static final float WHEN_RIGHT = 15.4f;
    private static final float SECONDARY = 0.6f;

    /** A stack: the cards behind are smaller and show their lower part. */
    private static final float[] STACK_DY = {32.33f, 61.62f, 68.68f};
    private static final float[] STACK_SCALE = {0.95f, 0.90f, 0.85f};

    /** The media: 157 pt tall, corners of 24 pt. */
    private static final float MEDIA_H = 156.98f;
    private static final float MEDIA_R = 24f;
    private static final float ART = 58.8f;
    private static final float ART_X = 12.87f;
    private static final float ART_Y = 12.88f;
    private static final float ART_R = 9.6f;
    private static final float SONG_X = 80.53f;
    private static final float SONG_PT = 17f;
    private static final float SONG_BASE = 37.58f;
    private static final float ARTIST_BASE = 58.98f;
    private static final float WAVE_RIGHT = 24.69f;
    private static final float WAVE_Y = 26.74f;
    private static final float[] WAVE = {5.0f, 13.0f, 21.0f, 10.7f, 17.0f, 7.0f};
    private static final float BAR_L = 54.07f;
    private static final float BAR_R = 53.77f;
    private static final float BAR_Y = 86.7f;
    private static final float BAR_H = 7f;
    private static final float CLOCK_PT = 12.5f;
    private static final float CLOCK_L = 18.34f;
    private static final float CLOCK_R = 16.05f;
    private static final float CLOCK_Y = 86.2f;
    private static final float CONTROLS_Y = 126.7f;
    private static final float STAR_X = 29.17f;
    private static final float SKIP_DX = 73.6f;
    private static final float AIRPLAY_R = 25.17f;

    /** The glass: a 19.6% grey (2.57: a touch less milky than the concept's 22%), a black hairline outside, a light line inside it. */
    private static final int CARD_FILL = 0x329D9D9D;
    /** The player's glass is lighter: 18.8% of a light grey (2.57: from the concept's 21%). */
    private static final int MEDIA_FILL = 0x30D2D2D2;
    private static final float EDGE_DARK = 0.85f;
    private static final float EDGE_LIT = 0.75f;
    private static final float EDGE_IN = 0.6f;
    private static final float GLOW_BASE = 0.025f;
    private static final float GLOW_TOP = 0.11f;
    private static final float GLOW_BOT = 0.26f;
    private static final float GLOW_TOP_TAU = 2.2f;
    private static final float GLOW_BOT_TAU = 3.4f;
    private static final float TRACK_FILL = 0.27f;
    private static final float X_FILL = 0.5f;

    /**
     * The background: the screen blurred by 9.5 pt and dimmed, lightly at the top (93% left) and
     * more towards the middle (68% from three quarters down), fitted on the concept's video.
     */
    private static final float BLUR_PT = 9.5f;
    /** Control Center's blur (SystemBlur.BLUR_SIGMA_PT). */
    private static final float CC_BLUR_PT = 6.5f;
    private static final float[] DIM_AT = {0f, 0.1f, 0.2f, 0.3f, 0.4f, 0.5f, 0.6f, 0.73f, 1f};
    private static final float[] DIM_BY = {0.073f, 0.136f, 0.189f, 0.233f, 0.269f, 0.295f, 0.313f,
            0.321f, 0.321f};
    private static final float SCALE = 0.25f;

    /**
     * The opening, in ms, measured frame by frame on the concept's 60 fps video (2.61). The time
     * flies out of the status bar's clock on a nearly critical spring (0.98, 12.4 rad/s): it eases
     * out of the status bar and is in place in about 0.4 s. The date fades in from 135 ms (time
     * constant 28 ms); it rides on the time's middle and grows with it, but keeps its own place
     * sideways.
     */
    private static final float CLOCK_Z = 0.98f;
    private static final float CLOCK_W = 12.4f;
    private static final float DATE_AT = 135f;
    private static final float DATE_TAU = 28f;
    /** Every row drops 49.8 pt on a spring (0.70, 15.5 rad/s): 4% past its place, back by 0.5 s. */
    private static final float SPRING_W = 15.5f;
    private static final float SPRING_Z = 0.70f;
    private static final float DROP = 49.8f;
    /** ...and grows from 88.9% about its own middle on a softer one (0.85, 9.25 rad/s). */
    private static final float ZOOM_FROM = 0.889f;
    private static final float ZOOM_Z = 0.85f;
    private static final float ZOOM_W = 9.25f;
    /** A row shows 27 ms after it starts to drop, then fades in (time constant 27 ms, 32 for the tabs). */
    private static final float HIDDEN = 27f;
    private static final float FADE = 27f;
    private static final float FADE_SEG = 32f;
    /** When each row starts: two frames apart for the first four, then closer. */
    private static final float[] STARTS = {102.5f, 136.8f, 169.5f, 203.0f, 225.3f, 246.3f, 265.5f};
    private static final float STAGGER = 20f;
    /**
     * The background starts to blur 40 ms in, done 135 ms later (smoothly: the cross-fade of the
     * captures then loses detail as fast as the video's growing blur), and darkens from 44 ms over
     * 132 ms (easing out).
     */
    private static final float BLUR_AT = 40f;
    private static final float BLUR_MS = 135f;
    private static final float DARK_AT = 44f;
    private static final float DARK_MS = 132f;
    private static final float END = 1100f;
    /** How much of the opening a part-way drag allows: the opening follows the finger. */
    private static final float CAP = 800f;

    private static volatile NotificationListenerService listener;
    private static WeakReference<NotifCenter> self = new WeakReference<>(null);
    private static WeakReference<ViewGroup> host = new WeakReference<>(null);
    private static WeakReference<View> stack = new WeakReference<>(null);
    /** One UI's views that we clipped to nothing; only these are given back. */
    private static final java.util.ArrayList<Hid> hidden = new java.util.ArrayList<>();

    /**
     * A hidden One UI view and its own translationX. Clipping alone does not do: One UI's
     * cards keep their background blur regions (drawn by SurfaceFlinger where the card is on
     * screen), so the hidden views are also moved off the screen while the center shows.
     */
    private static final class Hid {
        final WeakReference<View> v;
        final float tx;

        Hid(View view) {
            v = new WeakReference<>(view);
            tx = view.getTranslationX();
        }
    }

    private static float away(View v) {
        return v.getResources().getDisplayMetrics().widthPixels * 4f + 4000f;
    }
    private static long scannedAt;
    /** The panel state at the last scan: a new state scans again at once. */
    private static int scannedState = -1;
    /**
     * One UI views someone else (Control Center) had hidden at our last scan. Theirs to give
     * back, ours to hide the moment they do: at the end of a slide from Control Center it gives
     * back One UI's shade header (clock with seconds, date, icons), which showed under ours
     * until the next scan.
     */
    private static final java.util.ArrayList<WeakReference<View>> others = new java.util.ArrayList<>();
    private static boolean dumped;
    private static boolean enabled = true;
    private static boolean observing;
    private static boolean hooked;
    private static boolean loggedShow;
    private static boolean registered;
    private static final Set<String> SAID = new HashSet<>();
    private static HandlerThread workerThread;
    private static Handler worker;
    private static int tab;
    private static final Runnable CHANGED = new Runnable() {
        @Override
        public void run() {
            NotifCenter v = self.get();
            if (v != null && v.shown) {
                v.reload();
                v.invalidate();
            } else if (v != null) {
                v.stale = true;
            }
        }
    };

    // ---- the data

    static final class Item {
        String key;
        String pkg;
        String title;
        String text;
        long when;
        int group;
        boolean clearable;
        /** Not clearable for a listener, but One UI's shade dismisses it: through the status bar. */
        boolean forced;
        boolean autoCancel;
        PendingIntent intent;
        Bitmap icon;
        /** The long text (big text style), shown when the notification is opened. */
        String big;
        /** Its buttons (those that need no typed reply), at most three. */
        final List<Notification.Action> acts = new ArrayList<>();
        // laid out
        String titleShown;
        StaticLayout body;
        /** Height of the text part; the buttons (if opened) go below it. */
        float textH;
        float h;
    }

    static final class Row {
        int type;
        String key;
        int order;
        float y;
        float h;
        Item item;
        List<Item> stackItems;
        /** The app stack this row belongs to (a stack, or the header of an opened one). */
        String stackId;
        /** A header's own title (else the app's name). */
        String foldTitle;
    }

    private final List<Item> items = new ArrayList<>();
    private final List<Row> rows = new ArrayList<>();
    /**
     * 3.24: the apps' icons, the 48 most recently used (it held every app that ever posted, for
     * the life of System UI). Dropped entries are left to the collector, never recycled: a frame
     * being drawn may still hold them.
     */
    private final Map<String, Bitmap> icons = new java.util.LinkedHashMap<String, Bitmap>(64, 0.75f, true) {
        @Override
        protected boolean removeEldestEntry(Map.Entry<String, Bitmap> eldest) {
            return size() > 48;
        }
    };
    private final Map<String, Float> swipe = new HashMap<>();
    /** 3.06: closes the shade (as One UI's swipe up would); false when it can't. */
    private boolean closeShade() {
        if (longPress != null) removeCallbacks(longPress);
        try {
            Launch.collapse();
            return true;
        } catch (Throwable th) {
            XLog.e("nc close", th);
        }
        try {
            Object sbm = getContext().getSystemService("statusbar");
            sbm.getClass().getMethod("collapsePanels").invoke(sbm);
            return true;
        } catch (Throwable th) {
            XLog.e("nc close", th);
            return false;
        }
    }

    // ---- 3.07: the bar at the bottom (iOS's home indicator): pulled up, it closes the shade

    /** iOS: 134 × 5 pt, 8 pt above the bottom edge; its touch area is the bottom 34 pt. */
    private static final float HOME_W = 134f;
    private static final float HOME_H = 5f;
    private static final float HOME_GAP = 8f;
    private static final float HOME_ZONE = 34f;
    /** How far up the bar is pulled before the shade goes. */
    private static final float HOME_COMMIT = 44f;
    private final Paint homePaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private boolean homeDown;
    /** 3.08: the finger came down on empty space (below the cards). */
    private boolean downEmpty;
    private float homeLift;
    private ValueAnimator homeAnim;

    /** The screen's bottom edge in this view. */
    private float homeBottom() {
        float b = screenH > 0 ? screenH - screenY : getHeight();
        return Math.min(getHeight(), b);
    }

    private boolean homeAt(float y) {
        return y >= homeBottom() - homeZone();
    }

    // ---- 3.09: from BottomGrip (a gesture monitor): touches in the bottom strip One UI's gesture window takes.
    private static boolean gripTracking, gripTaken;
    private static float gripX, gripY;
    private static long gripDown;
    private static int gripLog;
    private static final int[] GRIP_AT = new int[2];

    /** 3.09: where the finger is now (any touch on the screen, from the gesture monitor). */
    private static float fingerRawY;
    private static boolean fingerDown;

    @Override
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        BottomGrip.install(this); // 3.09: watching from the start, so the first pull is followed too
    }

    static void bottomEvent(MotionEvent ev) {
        NotifCenter v = self.get();
        int act = ev.getActionMasked();
        if (act == MotionEvent.ACTION_DOWN || act == MotionEvent.ACTION_MOVE) {
            fingerDown = true;
            fingerRawY = ev.getRawY();
            if (v != null && v.shown && act == MotionEvent.ACTION_MOVE && ControlCenter.tracking) v.invalidate();
        } else if (act == MotionEvent.ACTION_UP || act == MotionEvent.ACTION_CANCEL) {
            fingerDown = false;
        }
        if (act == MotionEvent.ACTION_DOWN) {
            gripTracking = false;
            gripTaken = false;
            if (gripLog < 30) {
                gripLog++;
                XLog.i("bottom grip down " + ev.getRawY() + " v " + (v != null) + " shown " + (v != null && v.shown)
                        + " mode " + (v != null ? v.mode : -1) + " strip " + (v != null ? v.homeBottom() - v.gripStrip() : 0f));
            }
            if (v == null || !v.shown || !v.isAttachedToWindow() || v.mode != M_NONE || v.closeOut) return;
            v.getLocationOnScreen(GRIP_AT);
            float y = ev.getRawY() - GRIP_AT[1];
            // only the strip the view itself never gets (above it, its own touches do the same)
            if (y < v.homeBottom() - v.gripStrip()) return;
            gripTracking = true;
            gripX = ev.getRawX();
            gripY = ev.getRawY();
            gripDown = ev.getDownTime();
            return;
        }
        if (!gripTracking || v == null) return;
        boolean end = act == MotionEvent.ACTION_UP || act == MotionEvent.ACTION_CANCEL;
        if (!gripTaken) {
            if (act == MotionEvent.ACTION_MOVE) {
                float dx = ev.getRawX() - gripX;
                float dy = ev.getRawY() - gripY;
                if (dy < -v.slop && -dy > Math.abs(dx)) {
                    gripTaken = true;
                    if (gripLog < 30) {
                        gripLog++;
                        XLog.i("bottom grip taken");
                    }
                    BottomGrip.pilfer();
                    v.getLocationOnScreen(GRIP_AT);
                    MotionEvent d = MotionEvent.obtain(gripDown, ev.getEventTime(), MotionEvent.ACTION_DOWN,
                            gripX - GRIP_AT[0], gripY - GRIP_AT[1], 0);
                    try {
                        v.onTouchEvent(d);
                    } finally {
                        d.recycle();
                    }
                    v.feedGrip(ev);
                } else if (Math.abs(dx) > v.slop || dy > v.slop) {
                    gripTracking = false;
                }
            } else if (end) {
                gripTracking = false;
            }
            return;
        }
        v.feedGrip(ev);
        if (end) gripTracking = false;
    }

    private void feedGrip(MotionEvent ev) {
        getLocationOnScreen(GRIP_AT);
        MotionEvent e = MotionEvent.obtain(ev);
        e.setLocation(ev.getRawX() - GRIP_AT[0], ev.getRawY() - GRIP_AT[1]);
        try {
            onTouchEvent(e);
        } finally {
            e.recycle();
        }
    }

    /** The bottom strip One UI's gesture window covers (its height is not ours to read: the bar's zone or the inset). */
    private float gripStrip() {
        float g = 0f;
        try {
            android.view.WindowInsets wi = getRootWindowInsets();
            if (wi != null) g = wi.getInsets(android.view.WindowInsets.Type.systemGestures()).bottom;
        } catch (Throwable ignored) {
            // the bar's zone
        }
        return Math.max(HOME_ZONE * u, g);
    }

    /**
     * 3.09: the bar's grip. It sits in the system gesture strip at the bottom, where One UI's gesture window
     * (SGestureOverlayWindow, the bottom 100 px on the cover screen) takes every touch, so the grip also reaches
     * 30 pt above that strip, where a finger can actually get it; the bar itself stays where it is.
     */
    private float homeZone() {
        float g = 0f;
        try {
            android.view.WindowInsets wi = getRootWindowInsets();
            if (wi != null) {
                g = Math.max(wi.getInsets(android.view.WindowInsets.Type.systemGestures()).bottom,
                        wi.getInsets(android.view.WindowInsets.Type.navigationBars()).bottom);
            }
        } catch (Throwable ignored) {
            // the bar's own zone
        }
        return Math.max(HOME_ZONE * u, g + 30f * u);
    }

    private void drawHomeBar(Canvas c) {
        float open = Math.max(0f, Math.min(1f, progress));
        float a = open * (t >= END ? 1f : Math.max(0f, t / END));
        if (a <= 0.01f) return;
        float w = HOME_W * u;
        float h = HOME_H * u;
        float cx = getWidth() / 2f + pageTx;
        float bottom = homeBottom() - HOME_GAP * u + homeLift - closeLift;
        homePaint.setColor(android.graphics.Color.argb(Math.round(165f * a), 255, 255, 255));
        c.drawRoundRect(cx - w / 2f, bottom - h, cx + w / 2f, bottom, h / 2f, h / 2f, homePaint);
    }

    private void setHomeLift(float v) {
        homeLift = v;
        invalidate();
    }

    /** The bar goes back down under the finger's speed (sheet spring). */
    private void homeBack(float vy) {
        if (homeAnim != null) homeAnim.cancel();
        final float from = homeLift;
        if (Math.abs(from) < 0.5f) {
            setHomeLift(0f);
            return;
        }
        homeAnim = ValueAnimator.ofFloat(0f, 1f);
        float vn = Math.max(-40f, Math.min(40f, -vy / from));
        Motion.spring(homeAnim, Motion.SHEET_RESPONSE, 1f, vn);
        homeAnim.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
            @Override
            public void onAnimationUpdate(ValueAnimator v) {
                setHomeLift(from * (1f - (Float) v.getAnimatedValue()));
            }
        });
        homeAnim.start();
    }

    /** The bar was pulled far or fast enough: the shade closes. */
    private void homeCommit() {
        float vy = 0f;
        if (velocity != null) {
            velocity.computeCurrentVelocity(1000);
            vy = Math.min(0f, velocity.getYVelocity());
        }
        homeCommit(vy);
    }

    /** 3.09: the sheet carries on up from the finger's speed, its rows tucking away, then the shade closes. */
    private void homeCommit(float vy) {
        mode = M_DONE;
        performHapticFeedback(android.view.HapticFeedbackConstants.CLOCK_TICK);
        closeTo(1.25f * sheetH(), vy, true); // past the end: the spring's slow tail is spent off the screen
    }

    // ---- 3.09: closing from the bar as iOS's sheet: the whole notification center follows the finger up 1:1
    // (drawn here, not by moving the view), the rows tuck away one by one under the top edge (smaller and
    // fading), the dim and blur go with it, and a glass lip with a soft shadow runs along its bottom edge.

    /** How far up (px) the sheet is lifted; the release spring's start (a finger can catch it). */
    private float closeLift;
    private float closeBase;
    private ValueAnimator closeAnim;
    private boolean closeOut;
    private boolean closeSent;
    private static final float TUCK = 110f;
    private final Paint edgePaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private LinearGradient edgeShadow, edgeLip, edgeRim;
    private float edgeFor;
    private final Matrix edgeAt = new Matrix();

    private float sheetH() {
        float h = screenH > 0 ? screenH - screenY : getHeight();
        return Math.max(1f, Math.min(getHeight(), h));
    }

    /** 0 sheet in place … 1 gone. */
    float closeK() {
        return clamp(closeLift / sheetH());
    }

    /**
     * 3.09: opening, the sheet comes down with the shade's expansion (the finger, then One UI's own release), as
     * it goes up when closing; sliding between the panels, the rows go up under the top as the notifications
     * leave and come down as they arrive (as Control Center's rows do).
     */
    private float openLift() {
        if (ControlCenter.splitState == SLIDING) return (1f - ncShare()) * sheetH();
        return openL;
    }

    /** The backdrop's share while the shade opens (1 once open): with the sheet, so with the finger. */
    private float openFade() {
        return 1f - clamp(openL / sheetH());
    }

    // One UI's expansion reaches 1 about halfway down the screen, so a sheet put by it ran ahead of the finger:
    // while the finger is down the sheet's edge is where the finger has pulled it (ShadeExpansionChangeEvent
    // .dragDownPxAmount); let go, it goes on from there with One UI's own settle (or a sheet spring once One UI
    // is already fully open), with no jump.
    /** The sheet's lift while opening (px above its place). */
    private float openL;
    private boolean openTracked;
    private float relL, relP;
    private boolean blurWasOff;
    private ValueAnimator openAnim;

    /** From Entry's onPanelExpansionChanged hook. One UI's ShadeExpansionChangeEvent has no drag pixels (AOSP's
     *  dragDownPxAmount): the finger comes from the gesture monitor (BottomGrip) instead. */
    static void onShadeEvent(Object e) {
    }

    /** Each frame before painting: where the opening sheet is. */
    private void stepOpen() {
        float h = sheetH();
        if (ControlCenter.splitState == SLIDING) return;
        // the sheet's edge under the finger (the gesture monitor's touch; One UI's event has no pixels)
        float fy = -1f;
        if (fingerDown) {
            getLocationOnScreen(GRIP_AT);
            fy = fingerRawY - GRIP_AT[1];
        }
        boolean finger = ControlCenter.tracking && fy > 0f && progress > 0f;
        if (finger && closeLift <= 0.5f) {
            if (openAnim != null) openAnim.cancel();
            openAnim = null;
            openL = Math.max(0f, h - fy);
            openTracked = true;
            relL = openL;
            relP = progress;
            return;
        }
        if (openAnim != null && openAnim.isRunning()) return;
        if (openTracked) {
            openTracked = false;
            if (relL > 0.5f && relP >= 0.999f) {
                // One UI is open already: the rest of the way on the sheet spring
                final float from = relL;
                openAnim = ValueAnimator.ofFloat(0f, 1f);
                Motion.spring(openAnim, Motion.SHEET_RESPONSE, 1f, 0f);
                openAnim.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
                    @Override
                    public void onAnimationUpdate(ValueAnimator a) {
                        openL = from * (1f - (Float) a.getAnimatedValue());
                        invalidate();
                        HiFps.on(NotifCenter.this);
                    }
                });
                openAnim.start();
                return;
            }
        }
        if (relL > 0.5f) {
            // let go part way: One UI settles its expansion; the sheet goes on from where it was
            if (progress >= relP) {
                openL = relP >= 0.999f ? 0f : relL * clamp((1f - progress) / (1f - relP));
            } else {
                openL = relL + (h - relL) * clamp((relP - progress) / Math.max(0.001f, relP));
            }
            if (progress >= 0.999f && openL <= 0.5f) relL = 0f;
            return;
        }
        // not pulled by a finger (opened from a button, a shortcut): with One UI's expansion
        openL = progress >= 0.999f ? 0f : (1f - progress) * h;
    }

    /** How much of the backdrop (blur, dim, tint) is left while the sheet goes up: 1 … 0 by 90 % of the way. */
    float closeFade() {
        return closeLift <= 0.5f ? 1f : 1f - clamp(closeK() / 0.9f);
    }

    /** Set by SystemBlur.onBuilder around One UI 9's tint pass: blurShare scales the tint by closeFade. */
    static boolean tintPass;
    private static float sentFade = 1f;

    /** 3.09: screen capture backdrop and the sheet on its way (opening or closing): One UI's window blur off. */
    private boolean sheetBlurOff() {
        try {
            return shown && !toneBroken && SystemBlur.mode() != 0 && ControlCenter.splitState != SLIDING
                    && closeLift + openLift() > 0.5f;
        } catch (Throwable t) {
            return false;
        }
    }

    /** 3.09: screen capture backdrop and Control Center closing by the finger: One UI's window blur off. */
    private static boolean ccCloseBlurOff() {
        try {
            return CcClose.active() && !toneBroken && SystemBlur.mode() != 0;
        } catch (Throwable t) {
            return false;
        }
    }

    private static float fadeNow() {
        try {
            NotifCenter v = self.get();
            if (ccCloseBlurOff()) return 0f;
            if (v != null && v.sheetBlurOff()) return 0f;
            float cc = CcClose.fade(); // 3.09: Control Center closing by the finger
            return v == null || !v.shown ? cc : Math.min(cc, v.closeFade());
        } catch (Throwable t) {
            return 1f;
        }
    }

    /** Called by SystemBlur.write: One UI's blur fraction is scaled by this, so the window blur fades with the finger. */
    static float blurFade() {
        float f = fadeNow();
        sentFade = f;
        return f;
    }

    /** Called by SystemBlur.same: false while the fade moved since One UI last got the blur. */
    static boolean fadeSame() {
        float f = fadeNow();
        return f == sentFade || (f > 0f && f < 1f && Math.abs(f - sentFade) < 0.004f);
    }

    private void setCloseLift(float v) {
        closeLift = v;
        if (closeOut && !closeSent && closeK() >= 0.999f) {
            // 3.09: the sheet is gone: the shade closes at once (One UI's collapse animation would play its dim
            // over the screen after the sheet had left)
            closeSent = true;
            if (longPress != null) removeCallbacks(longPress);
            CcClose.collapseNow();
        }
        invalidate();
        try {
            SystemBlur.update(false); // in this frame, so the blur moves with the finger
        } catch (Throwable ignored) {
            // the blur follows on the next frame anyway
        }
    }

    private void closeReset() {
        if (closeAnim != null) closeAnim.cancel();
        closeAnim = null;
        closeOut = false;
        closeSent = false;
        closeLift = 0f;
    }

    /** Sheet spring (UISheetInteraction, ζ 1, 0.344 s) from the finger's speed (vy px/s, up negative). */
    private void closeTo(final float to, float vy, final boolean out) {
        if (closeAnim != null) closeAnim.cancel();
        closeOut = out;
        final float from = closeLift;
        if (Math.abs(to - from) < 0.5f) {
            setCloseLift(to);
            if (out && !closeSent) {
                closeSent = true;
                closeShade();
            }
            return;
        }
        closeAnim = ValueAnimator.ofFloat(0f, 1f);
        float vn = Math.max(-40f, Math.min(40f, -vy / (to - from)));
        Motion.spring(closeAnim, Motion.SHEET_RESPONSE, 1f, vn);
        closeAnim.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
            @Override
            public void onAnimationUpdate(ValueAnimator v) {
                setCloseLift(from + (to - from) * (Float) v.getAnimatedValue());
                HiFps.on(NotifCenter.this);
            }
        });
        closeAnim.start();
    }

    /** The glass lip along the sheet's bottom edge (yb): a soft shadow on what it uncovers, a light inner lip,
     *  a specular rim and iOS 27's dark outer line; all appear over the first 24 pt of the lift. */
    private void drawSheetEdge(Canvas c, float yb, float lift) {
        float w = getWidth();
        float k = clamp(lift / (24f * u));
        if (k <= 0.004f || w <= 0f) return;
        if (edgeShadow == null || edgeFor != u) {
            edgeFor = u;
            edgeShadow = new LinearGradient(0f, 0f, 0f, 30f * u, 0x5A000000, 0x00000000, Shader.TileMode.CLAMP);
            edgeLip = new LinearGradient(0f, -34f * u, 0f, 0f, 0x00FFFFFF, 0x2EFFFFFF, Shader.TileMode.CLAMP);
            edgeRim = new LinearGradient(0f, 0f, 1f, 0f,
                    new int[]{0x00FFFFFF, 0xB3FFFFFF, 0xE6FFFFFF, 0xB3FFFFFF, 0x00FFFFFF},
                    new float[]{0f, 0.18f, 0.5f, 0.82f, 1f}, Shader.TileMode.CLAMP);
        }
        int alpha = Math.round(255f * k);
        edgePaint.setStyle(Paint.Style.FILL);
        // the shadow it casts on the screen below
        edgeAt.setTranslate(0f, yb);
        edgeShadow.setLocalMatrix(edgeAt);
        edgePaint.setShader(edgeShadow);
        edgePaint.setAlpha(alpha);
        c.drawRect(0f, yb, w, yb + 30f * u, edgePaint);
        // the glass's thickness catching light just inside the edge
        edgeLip.setLocalMatrix(edgeAt);
        edgePaint.setShader(edgeLip);
        c.drawRect(0f, yb - 34f * u, w, yb, edgePaint);
        // specular rim, brightest in the middle
        edgeAt.setScale(w, 1f);
        edgeAt.postTranslate(0f, yb);
        edgeRim.setLocalMatrix(edgeAt);
        edgePaint.setShader(edgeRim);
        c.drawRect(0f, yb - 1.3f * u, w, yb, edgePaint);
        // iOS 27's darkened outer line
        edgePaint.setShader(null);
        edgePaint.setColor(0xFF000000);
        edgePaint.setAlpha(Math.round(60f * k));
        c.drawRect(0f, yb, w, yb + 0.8f * u, edgePaint);
    }

    /** 3.04: a card springing back from a swipe, so a finger can catch it mid-way. */
    private final Map<String, ValueAnimator> settling = new HashMap<>();
    /** 3.04: where the card was when the finger caught it (the grab offset). */
    private float swipeBase;
    private final Set<String> gone = new HashSet<>();
    /** Each row's place on screen as it springs to where the layout puts it: y, speed, alpha. */
    private final Map<String, float[]> moving = new HashMap<>();
    /** Where the cards of a stack are drawn, so that they spring out of it when it opens. */
    private final Path prevCards = new Path();

    // 2.97: press on a card or a stack (Glasmio's UIKit touch recipe): it lifts under the finger,
    // the glass brightens and a soft light follows the finger; let go, it settles and the light
    // spreads out and fades.
    private static final float PRESS_LIFT_PT = 20f;
    private static final long PRESS_ARM_MS = 70L;
    private static final long PRESS_MIN_MS = 220L;
    private String pressKey;
    private boolean pressDown;
    private long pressDownAt;
    private long pressUpAt;
    private long pressLastNs;
    private float pressFx, pressFy, pressGx, pressGy, pressGvx, pressGvy;
    private float pressLift, pressLiftV, pressSpread = 1f, pressSpreadV;
    private Paint pressGlow;
    /** 2.97: cards coming out of an opened stack start one after another (uptime ms). */
    private final Map<String, Long> holdUntil = new HashMap<>();
    private final Map<String, Float> stackedAt = new HashMap<>();
    /** A stack's front and second card last time, and when its next card came forward. */
    private final Map<String, String[]> stackPrev = new HashMap<>();
    private final Map<String, Long> stackPromo = new HashMap<>();
    private boolean shown;
    private boolean stale = true;
    private boolean laidOut;
    /** App stacks opened by a tap (closed again with "Show less"). */
    private final Set<String> openStacks = new HashSet<>();
    /** Notifications opened by a long press. */
    private final Set<String> expanded = new HashSet<>();
    /** Swiping a stack away clears all of its notifications: the others, by the first's key. */
    private final Map<String, List<String>> alsoGone = new HashMap<>();
    private final Map<String, String> labels = new HashMap<>();
    private Runnable longPress;
    private boolean longFired;
    /** 3.09: the touch came down on a list still moving (fling / band): it only stops it, no tap (as iOS). */
    private boolean downCaught;
    private int lyOrder;
    private boolean lyAny;
    private float progress;
    private float tabPos;
    private ValueAnimator tabAnim;
    private float scrollY;
    /** 3.02: the finger's own scroll offset, before the rubber band at the ends. */
    private float dragScroll;
    private float maxScroll;
    private float u = 2.75f;
    private float left;
    private float right;
    private float cw;
    private float statusBar;
    private final int[] loc = new int[2];
    private int screenX;
    private int screenY;
    private int screenW;
    private int screenH;

    // the opening
    private float t;
    private long lastFrame;
    /** 3.24: whether this frame drew the player card (its waveform needs the 30 fps loop). */
    private boolean mediaDrawn;
    private long lastStep;

    // the status bar's clock, where the time flies from (view coordinates)
    private boolean clockFound;
    private float clockInkLeft;
    private float clockBase;
    private float clockSize;

    // the background
    private int gen;
    private Bitmap bdSharp;
    /** One UI's window blur is under this view (no capture of our own). */
    private boolean live;
    private Bitmap bdMid;
    private Bitmap bdFull;
    private long bdAt;
    private long shownAt;
    private static boolean loggedCapture;
    private LinearGradient dimShader;
    private int dimFor;
    private final Matrix dimAt = new Matrix();

    private final OverScroller scroller;
    private VelocityTracker velocity;
    private final float slop;
    private final float flingMin;
    private float downX;
    private float downY;

    // ---- 2.61: holding back or forward scans through the track

    /** How long a skip button is held before it scans (iOS: about half a second). */
    private static final long SEEK_HOLD_MS = 420L;
    /** The skip button under the finger: -1 back, 1 forward, 0 none. */
    private int skipDown;
    /** The hold came and the track is being scanned. */
    private boolean seeking;
    private long seekFrom;
    private long seekLast;
    private long seekSent;
    private int seekLevel;
    /** Where the scan is, in ms (-1: none). After letting go the bar keeps it, playing on from
     * {@link #seekLetGo}, until the player's own position comes there. */
    private long seekPos = -1L;
    private long seekLetGo;
    private Runnable seekHold;
    private Runnable seekTick;
    /** The pressed look of each skip button and the bar's scanning look, 0..1. */
    private float pressBack;
    private float pressFwd;
    private float scanLook;
    private long lookAt;
    /** The gesture turned out not to be ours: hand it to One UI. */
    private boolean passOn;
    private float lastY;
    private int mode;
    private Row downRow;
    private String dragKey;

    private final Paint fill = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint dark = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint lit = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint line = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint bmp = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
    private final TextPaint timeP = new TextPaint(Paint.ANTI_ALIAS_FLAG);
    private final TextPaint dateP = new TextPaint(Paint.ANTI_ALIAS_FLAG);
    private final TextPaint labelP = new TextPaint(Paint.ANTI_ALIAS_FLAG);
    private final TextPaint title = new TextPaint(Paint.ANTI_ALIAS_FLAG);
    private final TextPaint body = new TextPaint(Paint.ANTI_ALIAS_FLAG);
    private final TextPaint small = new TextPaint(Paint.ANTI_ALIAS_FLAG);
    private final TextPaint song = new TextPaint(Paint.ANTI_ALIAS_FLAG);
    private final TextPaint artist = new TextPaint(Paint.ANTI_ALIAS_FLAG);
    private final TextPaint clockP = new TextPaint(Paint.ANTI_ALIAS_FLAG);
    private final Path path = new Path();
    private final Path clip = new Path();
    private final RectF rect = new RectF();
    private final Rect bounds = new Rect();
    private final Map<Long, LinearGradient> litShaders = new HashMap<>();
    private final Matrix matrix = new Matrix();
    private String timeText = "";
    private String dateText = "";
    private long textAt;
    private float timeInkL;
    private float timeInkW;
    private float timeDigits;
    private float dateInkL;
    private float dateInkW;
    private float dateDigits;
    private float fontsFor = -1f;
    /** The text face the paints were set from (the font chosen in the module's settings). */
    private Typeface fontsTf;
    /**
     * 2.60: each card's height and scale as they spring (h, speed, scale, speed): a long press
     * opens a notification smoothly, and cards coming out of a stack grow from its size.
     */
    private final Map<String, float[]> grow = new HashMap<>();
    /** The scale each card of a stack is drawn at, for opening it. */
    private final Map<String, Float> stackedScale = new HashMap<>();
    private boolean inStack;
    /** Drawing the cards behind a stack's front one, only their glass and icon (seen through it). */
    private boolean iconsOnly;
    /** The count on the top card of a closed stack (0: none); and the badges fading after a tap. */
    private int badgeN;
    private final Map<String, long[]> badgeFade = new HashMap<>();
    private Paint badgeText;
    private float lineExtra;
    private Bitmap artFor;
    private BitmapShader artShader;
    private float artSize;

    private final Runnable tick = new Runnable() {
        @Override
        public void run() {
            if (!shown) return;
            invalidate();
            MAIN.postDelayed(this, Media.has() && Media.playing() ? 500 : 15000);
        }
    };

    private NotifCenter(Context context) {
        super(context);
        scroller = new OverScroller(context);
        ViewConfiguration vc = ViewConfiguration.get(context);
        slop = vc.getScaledTouchSlop();
        flingMin = vc.getScaledMinimumFlingVelocity();
        setVisibility(GONE);
        setWillNotDraw(false);
        setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);
        tabPos = tab;
        dark.setStyle(Paint.Style.STROKE);
        lit.setStyle(Paint.Style.STROKE);
        line.setStyle(Paint.Style.STROKE);
        line.setStrokeCap(Paint.Cap.ROUND);
        registerSymbols();
        // 3.24: give memory back when the system runs short and the center is not on screen
        try {
            context.registerComponentCallbacks(new android.content.ComponentCallbacks2() {
                @Override
                public void onTrimMemory(int level) {
                    if (level < TRIM_MEMORY_RUNNING_LOW) return;
                    MAIN.post(new Runnable() {
                        @Override
                        public void run() {
                            if (shown) return;
                            icons.clear();
                            litShaders.clear();
                        }
                    });
                }

                @Override
                public void onConfigurationChanged(android.content.res.Configuration c) {
                }

                @Override
                public void onLowMemory() {
                    onTrimMemory(TRIM_MEMORY_COMPLETE);
                }
            });
        } catch (Throwable t) {
            say("notification center: memory callbacks", t);
        }
    }

    /** SF Symbols the module's table does not have (their code points in SF Pro). */
    private static void registerSymbols() {
        if (registered) return;
        registered = true;
        try {
            Symbols.add("nc.star", "star.fill", 0x1002C3);
            Symbols.add("nc.xmark", "xmark", 0x100184);
        } catch (Throwable t) {
            say("notification center: symbols", t);
        }
    }

    private static void say(String what, Throwable t) {
        synchronized (SAID) {
            if (!SAID.add(what)) return;
        }
        XLog.e(what, t);
    }

    // ---- System UI's hooks

    static void installHooks(ClassLoader cl) {
        if (hooked) return;
        hooked = true;
        // 3.14: One UI's volume panel kept away while Control Center is open
        VolumeQuiet.install(cl);
        try {
            Class<?> c = Class.forName(LISTENER, false, cl);
            XC_MethodHook catchIt = new XC_MethodHook() {
                @Override
                protected void afterHookedMethod(MethodHookParam p) {
                    try {
                        if (p.thisObject instanceof NotificationListenerService) {
                            listener = (NotificationListenerService) p.thisObject;
                        }
                        changed();
                    } catch (Throwable t) {
                        XLog.e("notification center: listener", t);
                    }
                }
            };
            int n = XposedBridge.hookAllConstructors(c, catchIt).size();
            for (String m : new String[]{"onListenerConnected", "onNotificationPosted",
                    "onNotificationRemoved", "onNotificationRankingUpdate"}) {
                n += XposedBridge.hookAllMethods(c, m, catchIt).size();
            }
            XLog.i("notification center: " + n + " listener hooks");
            NcTapGuard.install(cl); // 3.09: no One UI clicks on its hidden notifications under ours
        } catch (Throwable t) {
            XLog.e("notification center: no " + LISTENER, t);
        }
        // The shade's window view hands gestures to its own panel and list handlers before
        // any child sees them, so ours never got a swipe or a tap. Take the gestures that
        // start on the notification center at the window, before One UI.
        try {
            Class<?> w = Class.forName(SHADE_WINDOW, false, cl);
            int n = XposedBridge.hookAllMethods(w, "dispatchTouchEvent", new XC_MethodHook() {
                @Override
                protected void beforeHookedMethod(MethodHookParam p) {
                    try {
                        if (p.args.length > 0 && p.args[0] instanceof MotionEvent
                                && route(p, (View) p.thisObject, (MotionEvent) p.args[0])) {
                            p.setResult(Boolean.TRUE);
                        }
                    } catch (Throwable t) {
                        owning = false;
                        say("notification center: touch", t);
                    }
                }
            }).size();
            XLog.i("notification center: " + n + " touch hooks");
        } catch (Throwable t) {
            XLog.e("notification center: no " + SHADE_WINDOW, t);
        }
        // One UI's list is only clipped away, not removed: keep it from taking taps that
        // would open notifications nobody can see.
        try {
            Class<?> s = Class.forName(STACK_VIEW, false, cl);
            XC_MethodHook mute = new XC_MethodHook() {
                @Override
                protected void beforeHookedMethod(MethodHookParam p) {
                    NotifCenter v = self.get();
                    if (v != null && v.shown && isHidden(p.thisObject)) {
                        p.setResult(Boolean.FALSE);
                    }
                }
            };
            XposedBridge.hookAllMethods(s, "dispatchTouchEvent", mute);
            XposedBridge.hookAllMethods(s, "onInterceptTouchEvent", mute);
            XposedBridge.hookAllMethods(s, "onTouchEvent", mute);
        } catch (Throwable t) {
            XLog.e("notification center: no " + STACK_VIEW, t);
        }
    }

    // ---- One UI's window blur as the backdrop, as Control Center does ("system blur")

    /**
     * Called by SystemBlur.share(): while the notification center is shown, One UI's window
     * blur is ours to tune (cc is Control Center's own share).
     */
    static float blurShare(float cc) {
        try {
            NotifCenter v = self.get();
            if (ccCloseBlurOff()) {
                // 3.09, screen capture: Control Center closing by the finger: One UI's window blur under its capture
                // is off, so the screen comes through as the capture melts (it showed flat grey for the last 200 ms)
                return tintPass ? 0.001f : 1f;
            }
            if (v != null && v.sheetBlurOff()) {
                // 3.09, screen capture: One UI's own window blur sits under our capture; while the sheet moves it is
                // off (blurFade 0), so below the sheet's edge the live screen shows sharp (above it our capture covers)
                return tintPass ? 0.001f : 1f;
            }
            if (v == null || !v.shown || toneBroken || SystemBlur.mode() != 0) {
                return tintPass ? cc * CcClose.fade() : cc; // 3.09: Control Center closing by the finger
            }
            // Sliding to Control Center: the two pages share the screen, so the blur stays
            // whole (their shares add up), the same under both.
            // 3.09: closing from the bar, the blur goes with the sheet
            float share = Math.min(1f, cc + ncShare());
            return tintPass ? share * v.closeFade() : share;
        } catch (Throwable t) {
            return cc;
        }
    }

    /**
     * Called by CCView.onDraw for its dimming (pageShare is its share of the screen): while
     * sliding next to the notification center with the same blur, Control Center dims as
     * fully as the center does, so there is no seam between them.
     */
    static float dimShare(float pageShare) {
        // 3.09: closing Control Center by the finger, its dim lifts with it
        return dimShare0(pageShare) * CcClose.fade();
    }

    private static float dimShare0(float pageShare) {
        if (FoldPrefs.swipe && NcLayout.holdCcDim()) return 1f; // 3.09 Fold
        try {
            NotifCenter v = self.get();
            if (v == null || !v.shown || !ccBlur || !v.live
                    || ControlCenter.splitState != SLIDING) {
                return pageShare;
            }
            return Math.min(1f, pageShare + ncShare());
        } catch (Throwable t) {
            return pageShare;
        }
    }

    private static Field[] toneTo;
    private static Field[] toneFrom;
    private static Field toneSnap;
    private static Field toneApplied;
    private static boolean toneBroken;
    private static boolean toneLogged;

    private static void toneFields() throws Throwable {
        if (toneTo != null) return;
        Class<?> k = Class.forName("dev.flexy.controlcenter.SystemBlur");
        String[] n = {"Radius", "Saturation", "Bias", "MinX", "MaxX", "MinY", "MaxY"};
        Field[] to = new Field[n.length];
        Field[] from = new Field[n.length];
        for (int i = 0; i < n.length; i++) {
            Field f = k.getDeclaredField("f" + n[i]);
            f.setAccessible(true);
            to[i] = (Field) f.get(null);
            from[i] = k.getDeclaredField("s" + n[i]);
            from[i].setAccessible(true);
            if (to[i] == null) throw new IllegalStateException("SystemBlur.f" + n[i] + " not set");
        }
        toneSnap = k.getDeclaredField("snapF");
        toneSnap.setAccessible(true);
        toneApplied = k.getDeclaredField("applied");
        toneApplied.setAccessible(true);
        toneFrom = from;
        toneTo = to;
    }

    /**
     * Called by SystemBlur.write() after it wrote Control Center's curve (f is the share): with
     * the notification center shown, One UI's blur gets the concept's radius (9.5 pt) and no
     * tone change of its own, since the dimming gradient is drawn here, over it.
     */
    static void tone(Object curve, float f) {
        try {
            NotifCenter v = self.get();
            if (curve == null || v == null || !v.shown || toneBroken || SystemBlur.mode() != 0) {
                return;
            }
            // As Control Center: its curve (radius, saturation, tone) as SystemBlur wrote it.
            if (ccBlur) return;
            toneFields();
            float[] s = new float[toneFrom.length];
            for (int i = 0; i < s.length; i++) s[i] = toneFrom[i].getFloat(null);
            float snap = toneSnap.getFloat(null);
            DisplayMetrics dm = Resources.getSystem().getDisplayMetrics();
            float pt = Math.min(dm.widthPixels, dm.heightPixels) / 393f;
            float radius = Math.max(1f, (BLUR_PT * pt - 0.5f) / 0.57735f) * snap;
            float[] want = {radius, s[1], s[2], 0f, 255f, 0f, 255f};
            // Sliding to or from Control Center: its curve and ours mixed by how much each has.
            float nc = ncShare();
            float w = nc / Math.max(0.001f, nc + (1f - nc));
            for (int i = 0; i < want.length; i++) {
                float ours = s[i] + (want[i] - s[i]) * f;
                float cc = toneTo[i].getFloat(curve);
                toneTo[i].setFloat(curve, cc + (ours - cc) * w);
            }
            if (!toneLogged) {
                toneLogged = true;
                XLog.i("notification center: One UI's window blur is the backdrop (radius "
                        + Math.round(radius) + " px at fraction " + snap + "; One UI's curve was"
                        + " radius " + s[0] + ", saturation " + s[1] + ", curve " + s[2]
                        + ", x " + s[3] + ".." + s[4] + ", y " + s[5] + ".." + s[6] + ")");
            }
        } catch (Throwable t) {
            toneBroken = true;
            XLog.e("notification center: window blur, the screen capture instead", t);
        }
    }

    /** Make SystemBlur write the curve again now (the notification center came or went). */
    private static void retone() {
        try {
            if (SystemBlur.mode() != 0 || toneBroken) return;
            toneFields();
            toneApplied.setFloat(null, -1f);
            SystemBlur.update(false);
        } catch (Throwable t) {
            toneBroken = true;
            XLog.e("notification center: window blur, the screen capture instead", t);
        }
    }

    /** One UI's window blur shows through: no screen capture needed. */
    private static boolean liveBlur() {
        try {
            return !toneBroken && SystemBlur.mode() == 0;
        } catch (Throwable t) {
            return false;
        }
    }

    private static final String SHADE_WINDOW =
            "com.android.systemui.shade.NotificationShadeWindowView";
    private static final String STACK_VIEW =
            "com.android.systemui.statusbar.notification.stack.NotificationStackScrollLayout";
    private static boolean owning;
    private static final int[] AT_WIN = new int[2];
    private static final int[] AT_ME = new int[2];

    /** True when the event is ours and One UI must not see it. */
    private static boolean route(XC_MethodHook.MethodHookParam p, View win, MotionEvent ev)
            throws Throwable {
        if (FoldPrefs.swipe && NcFollow.route(win, ev)) return true; // 3.09 Fold: a switch owns the touch
        NotifCenter v = self.get();
        int act = ev.getActionMasked();
        if (act == MotionEvent.ACTION_DOWN) {
            owning = false;
            if (CCHost.lockScreenUp()) {
                // 3.13: never on the lock screen: a center left shown under it took the swipe up
                // (since 3.07 kept as the list's) and the phone could not be unlocked
                if (v != null && v.shown) update();
                return false;
            }
            if (v == null || !v.shown || !v.isAttachedToWindow() || v.getRootView() != win) {
                return false;
            }
            v.getLocationOnScreen(AT_ME);
            float x = ev.getRawX() - AT_ME[0];
            float y = ev.getRawY() - AT_ME[1];
            if (!v.owns(x, y, ev.getRawY())) return false;
            owning = true;
            v.passOn = false;
        }
        if (!owning || v == null || !v.shown) {
            owning = false;
            return false;
        }
        win.getLocationOnScreen(AT_WIN);
        v.getLocationOnScreen(AT_ME);
        MotionEvent e = MotionEvent.obtain(ev);
        e.offsetLocation(AT_WIN[0] - AT_ME[0], AT_WIN[1] - AT_ME[1]);
        try {
            v.onTouchEvent(e);
        } finally {
            e.recycle();
        }
        if (v.passOn) {
            // Not a gesture for the cards (drag down/up with nothing to scroll, a sideways
            // swipe on empty space): One UI gets it from here, as if it had started now.
            v.passOn = false;
            owning = false;
            MotionEvent d = MotionEvent.obtain(ev);
            d.setAction(MotionEvent.ACTION_DOWN);
            try {
                XposedBridge.invokeOriginalMethod(p.method, win, new Object[]{d});
            } finally {
                d.recycle();
            }
            return false;
        }
        if (act == MotionEvent.ACTION_UP || act == MotionEvent.ACTION_CANCEL) owning = false;
        return true;
    }

    /** A gesture starting here is the notification center's (not the status bar's). */
    private boolean owns(float x, float y, float rawY) {
        if (x < 0 || x > getWidth() || y < 0 || y > getHeight()) return false;
        return rawY > statusBar;
    }

    private static void changed() {
        MAIN.removeCallbacks(CHANGED);
        MAIN.postDelayed(CHANGED, 60);
    }

    /** Called with the panel's container when Control Center is placed in it. */
    static void attach(ViewGroup container) {
        try {
            NotifCenter v = self.get();
            if (v == null || v.getContext() != container.getContext()) {
                v = new NotifCenter(container.getContext());
                self = new WeakReference<>(v);
            }
            if (v.getParent() != container) {
                if (v.getParent() instanceof ViewGroup) ((ViewGroup) v.getParent()).removeView(v);
                container.addView(v, new ViewGroup.MarginLayoutParams(-1, -1));
                constrain(v);
                container.getViewTreeObserver().addOnPreDrawListener(
                        new ViewTreeObserver.OnPreDrawListener() {
                            @Override
                            public boolean onPreDraw() {
                                guard();
                                return true;
                            }
                        });
            }
            host = new WeakReference<>(container);
            observe(container.getContext());
            update();
        } catch (Throwable t) {
            XLog.e("notification center: attach", t);
        }
    }

    private static void constrain(View view) {
        ViewGroup.LayoutParams lp = view.getLayoutParams();
        if (lp == null || !lp.getClass().getName().endsWith("ConstraintLayout$LayoutParams")) {
            return;
        }
        int n = 0;
        for (String f : new String[]{"leftToLeft", "topToTop", "rightToRight", "bottomToBottom",
                "startToStart", "endToEnd"}) {
            try {
                lp.getClass().getField(f).setInt(lp, 0);
                n++;
            } catch (Throwable ignored) {
                // Not in this version.
            }
        }
        if (n > 0) view.setLayoutParams(lp);
    }

    private static void observe(final Context c) {
        if (observing) return;
        observing = true;
        readSetting(c);
        try {
            c.getContentResolver().registerContentObserver(SETTINGS, true,
                    new ContentObserver(MAIN) {
                        @Override
                        public void onChange(boolean self) {
                            customStale = true;
                            readSetting(c);
                            update();
                        }
                    });
        } catch (Throwable t) {
            XLog.e("notification center: settings", t);
        }
    }

    private static void readSetting(Context c) {
        try (Cursor cur = c.getContentResolver().query(VALUES, null, null, null, null)) {
            if (cur != null && cur.moveToFirst()) {
                int i = cur.getColumnIndex(COLUMN);
                if (i >= 0) enabled = cur.getInt(i) != 0;
                int b = cur.getColumnIndex(BLUR_COLUMN);
                boolean was = ccBlur;
                ccBlur = b < 0 || cur.getInt(b) != 0;
                if (was != ccBlur) {
                    NotifCenter v = self.get();
                    if (v != null && v.shown && v.live) MAIN.post(new Runnable() {
                        @Override
                        public void run() {
                            retone();
                        }
                    });
                }
            }
        } catch (Throwable t) {
            // The settings app is not there: on.
        }
    }

    /** The panel's side, expansion or the lock screen changed. */
    static void update() {
        if (FoldPrefs.swipe && FingerSwitch.ncUpdate()) return; // 3.09 Fold: the finger drives the switch
        try {
            NotifCenter v = self.get();
            if (v == null) return;
            // SecPanelSplitHelper's states: 0 quick settings, 1 the notification shade,
            // 2 sliding between them, 3 both in one panel (no split: left to One UI).
            // 1: the notification shade; 2: sliding between it and Control Center (shown then
            // too, riding along, or One UI's own list would show during the slide).
            boolean want = enabled && (ControlCenter.splitState == SHADE_STATE
                    || ControlCenter.splitState == SLIDING)
                    && ControlCenter.expansion > 0f && !CCHost.lockScreenUp()
                    && v.isAttachedToWindow();
            v.show(want, ControlCenter.expansion);
            v.follow();
            if (v.shown && ControlCenter.splitState == SLIDING) v.invalidate(); // 3.09: rows ride the slide
        } catch (Throwable t) {
            XLog.e("notification center: update", t);
        }
    }

    private static void guard() {
        NotifCenter v = self.get();
        if (v != null && v.shown) {
            hideOneUi(true);
            v.follow();
        }
    }

    /** How much of the screen the notification center has (1 but while sliding to Control Center). */
    static float ncShare() {
        if (ControlCenter.splitState != SLIDING) return 1f;
        float cc;
        try {
            CCView v = ControlCenter.current();
            cc = v != null ? v.pageShare() : 1f - ControlCenter.slide;
        } catch (Throwable t) {
            cc = 1f - ControlCenter.slide;
        }
        return Math.max(0f, Math.min(1f, 1f - cc));
    }

    /** While sliding, ride next to Control Center: it moves by slide x width x sign. */
    private void follow() {
        if (pageDrag) return;
        float tx = 0f;
        if (shown && ControlCenter.splitState == SLIDING) {
            float sign = 1f;
            try {
                sign = PanelSwitch.sign();
            } catch (Throwable t) {
                sign = 1f;
            }
            tx = (ncShare() - 1f) * getWidth() * sign;
        }
        if (getTranslationX() != tx) setTranslationX(tx);
    }

    /** Ids of One UI's shade views that sit under the notification center. */
    private static final String[] HIDE_IDS = {
        "notification_stack_scroller", "shade_header", "shade_header_root", "split_shade_status_bar",
        "qs_header", "header_clock", "header_date", "clock", "date", "date_view", "date_clock",
        "scrim_notifications", "notification_shelf", "now_bar", "nowbar", "notification_panel_header",
        "quick_qs_status_icons", "shade_header_system_icons", "privacy_container", "carrier_group",
    };

    /** Words in the class names of One UI's shade views that sit under the notification center. */
    private static final String[] HIDE_CLASSES = {
        "NotificationStackScroll", "NotificationShelf", "ExpandableNotificationRow", "NotificationSection",
        "NotificationBackground", "NotificationsScrim", "ShadeHeader", "StatusBarHeader", "QSHeader",
        "Clock", "DateView", "NowBar", "Nowbar", "HeadsUp",
    };

    /**
     * Clips every One UI view under the notification center to nothing (and gives back only
     * the ones we clipped). The whole shade window is searched, not just the first match: One
     * UI keeps its header clock and its notification backgrounds in more than one place.
     */
    private static void hideOneUi(boolean hide) {
        ViewGroup c = host.get();
        if (!hide) {
            for (Hid r : hidden) {
                View v = r.v.get();
                if (v == null) continue;
                Rect b = v.getClipBounds();
                if (b != null && b.isEmpty()) v.setClipBounds(null);
                if (v.getTranslationX() == away(v)) v.setTranslationX(r.tx);
            }
            hidden.clear();
            others.clear();
            stack = new WeakReference<>(null);
            scannedAt = 0L;
            scannedState = -1;
            return;
        }
        if (c == null) return;
        long now = SystemClock.uptimeMillis();
        if (scannedAt == 0L || now - scannedAt > 400L || scannedState != ControlCenter.splitState) {
            scannedAt = now;
            scannedState = ControlCenter.splitState;
            others.clear();
            View root = c.getRootView();
            java.util.HashSet<Integer> ids = new java.util.HashSet<>();
            for (String n : HIDE_IDS) {
                int i = id(c, n);
                if (i != 0) ids.add(i);
            }
            java.util.ArrayList<View> keep = new java.util.ArrayList<>();
            NotifCenter me = self.get();
            if (me != null) keep.add(me);
            collectCc(root, keep);
            java.util.ArrayList<View> found = new java.util.ArrayList<>();
            scan(root, ids, keep, found);
            View h = motionChild(c);
            if (h != null && !found.contains(h)) {
                boolean ok = true;
                for (View k : keep) {
                    if (holds(h, k)) ok = false;
                }
                if (ok) found.add(h);
            }
            for (View v : found) {
                if (isHidden(v)) continue;
                Rect b = v.getClipBounds();
                if (b != null && b.isEmpty()) {
                    // Someone else hid it: theirs to give back, ours to take when they do.
                    others.add(new WeakReference<>(v));
                    continue;
                }
                hidden.add(new Hid(v));
                if (stack.get() == null && kind(v, "NotificationStackScroll")) stack = new WeakReference<>(v);
            }
            if (!dumped) {
                dumped = true;
                dump(root, keep);
            }
        }
        // Given back (Control Center went away at the end of a slide): hide it in this very
        // frame (we run before each draw), not at the next scan.
        for (int i = others.size() - 1; i >= 0; i--) {
            View v = others.get(i).get();
            if (v == null) {
                others.remove(i);
                continue;
            }
            Rect b = v.getClipBounds();
            if (b != null && b.isEmpty()) continue;
            others.remove(i);
            if (!isHidden(v)) hidden.add(new Hid(v));
        }
        for (Hid r : hidden) {
            View v = r.v.get();
            if (v == null) continue;
            Rect b = v.getClipBounds();
            if (b == null || !b.isEmpty()) v.setClipBounds(NOTHING);
            float a = away(v);
            if (v.getTranslationX() != a) v.setTranslationX(a);
        }
    }

    static boolean isHidden(Object o) {
        if (o == null) return false;
        for (Hid r : hidden) {
            if (r.v.get() == o) return true;
        }
        return false;
    }

    /** Control Center's views: never hidden, nor anything holding them. */
    private static void collectCc(View v, java.util.ArrayList<View> out) {
        if (v instanceof CCView) {
            out.add(v);
            return;
        }
        if (v instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) v;
            for (int i = 0; i < g.getChildCount(); i++) collectCc(g.getChildAt(i), out);
        }
    }

    private static boolean holds(View v, View inner) {
        for (Object p = inner; p instanceof View; p = ((View) p).getParent()) {
            if (p == v) return true;
        }
        return false;
    }

    private static boolean kind(View v, String word) {
        for (Class<?> k = v.getClass(); k != null && k != View.class && k != ViewGroup.class; k = k.getSuperclass()) {
            String n = k.getName();
            if (n.startsWith("android.") || n.startsWith("java.")) return false;
            if (n.substring(n.lastIndexOf('.') + 1).contains(word)) return true;
        }
        return false;
    }

    private static boolean wanted(View v, java.util.Set<Integer> ids) {
        if (v.getId() != View.NO_ID && ids.contains(v.getId())) return true;
        for (String w : HIDE_CLASSES) {
            if (kind(v, w)) return true;
        }
        return false;
    }

    private static void scan(View v, java.util.Set<Integer> ids, java.util.List<View> keep, java.util.List<View> out) {
        boolean holdsKept = false;
        for (View k : keep) {
            if (k == v) return; // ours, or Control Center's: leave the whole branch alone
            if (holds(v, k)) holdsKept = true;
        }
        if (!holdsKept && v.getVisibility() == View.VISIBLE && wanted(v, ids)) {
            out.add(v);
            return; // clipping it hides everything inside
        }
        if (v instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) v;
            for (int i = 0; i < g.getChildCount(); i++) scan(g.getChildAt(i), ids, keep, out);
        }
    }

    /** Once: the shade window's views, so whatever of One UI still shows can be named. */
    private static void dump(View root, java.util.List<View> keep) {
        try {
            StringBuilder sb = new StringBuilder();
            dump(root, keep, 0, sb);
            String all = sb.toString();
            int part = 1;
            for (int i = 0; i < all.length(); part++) {
                int end = Math.min(all.length(), i + 3500);
                if (end < all.length()) {
                    int nl = all.lastIndexOf('\n', end);
                    if (nl > i) end = nl + 1;
                }
                XLog.i("notification center: shade views " + part + "\n" + all.substring(i, end));
                i = end;
            }
        } catch (Throwable t) {
            XLog.e("notification center: dump", t);
        }
    }

    private static void dump(View v, java.util.List<View> keep, int depth, StringBuilder sb) {
        if (depth > 14 || sb.length() > 40000) return;
        for (int i = 0; i < depth; i++) sb.append(' ');
        String n = v.getClass().getName();
        sb.append(n.substring(n.lastIndexOf('.') + 1));
        if (v.getId() != View.NO_ID) {
            try {
                sb.append(" #").append(v.getResources().getResourceEntryName(v.getId()));
            } catch (Throwable t) {
                sb.append(" #?");
            }
        }
        int[] at = new int[2];
        v.getLocationOnScreen(at);
        sb.append(' ').append(at[0]).append(',').append(at[1]).append(' ')
                .append(v.getWidth()).append('x').append(v.getHeight());
        if (v.getVisibility() != View.VISIBLE) sb.append(v.getVisibility() == View.GONE ? " gone" : " invisible");
        if (v.getAlpha() < 1f) sb.append(" a").append(Math.round(v.getAlpha() * 100f));
        Rect b = v.getClipBounds();
        if (b != null && b.isEmpty()) sb.append(" clipped");
        if (isHidden(v)) sb.append(" HIDDEN");
        if (v instanceof android.widget.TextView) {
            CharSequence t = ((android.widget.TextView) v).getText();
            if (t != null) sb.append(" \"").append(t.length() > 24 ? t.subSequence(0, 24) : t).append('"');
        }
        sb.append('\n');
        if (keep.contains(v) || isHidden(v) || v.getVisibility() == View.GONE) return;
        if (v instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) v;
            for (int i = 0; i < g.getChildCount(); i++) dump(g.getChildAt(i), keep, depth + 1, sb);
        }
    }

    private static int id(View v, String name) {
        try {
            return v.getResources().getIdentifier(name, "id", v.getContext().getPackageName());
        } catch (Throwable t) {
            return 0;
        }
    }

    private static View find(View v, int id) {
        if (id == 0 || v == null) return null;
        if (v.getId() == id) return v;
        if (v instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) v;
            for (int i = 0; i < g.getChildCount(); i++) {
                View f = find(g.getChildAt(i), id);
                if (f != null) return f;
            }
        }
        return null;
    }

    private static View motionChild(ViewGroup g) {
        for (int i = 0; i < g.getChildCount(); i++) {
            View ch = g.getChildAt(i);
            for (Class<?> k = ch.getClass(); k != null; k = k.getSuperclass()) {
                if (k.getName().endsWith(".MotionLayout")) return ch;
            }
        }
        return null;
    }

    private void show(boolean want, float expansion) {
        float was = progress;
        progress = Math.max(0f, Math.min(1f, expansion));
        if (shown && progress != was) {
            invalidate(); // 3.09: the sheet follows the shade's expansion
            HiFps.on(this);
        }
        if (want && !shown) {
            shown = true;
            shownAt = SystemClock.uptimeMillis();
            closeReset();
            NavHint.hide(getContext()); // 3.09: no second bar under the home bar (gesture navigation)
            BottomGrip.install(this); // 3.09: a swipe up from the very bottom closes it too
            openStacks.clear();
            expanded.clear();
            scrollY = 0f;
            scroller.forceFinished(true);
            swipe.clear();
            gone.clear();
            moving.clear();
            stackedAt.clear();
            tabPos = tab;
            // 3.09: no timed entrance: the sheet comes down with the shade (openLift), as it goes up when closing
            t = END;
            if (openAnim != null) openAnim.cancel();
            openAnim = null;
            openTracked = false;
            relL = 0f;
            openL = sheetH();
            lastFrame = 0L;
            lastStep = 0L;
            textAt = 0L;
            reload();
            loadCustom();
            float z = 0f;
            ViewParent p = getParent();
            if (p instanceof ViewGroup) {
                ViewGroup g = (ViewGroup) p;
                for (int i = 0; i < g.getChildCount(); i++) {
                    View ch = g.getChildAt(i);
                    if (ch != this) z = Math.max(z, ch.getZ());
                }
            }
            setTranslationZ(z + 2f);
            setVisibility(VISIBLE);
            hideOneUi(true);
            locate();
            findStatusClock();
            live = liveBlur();
            if (live) {
                retone();
                if (FoldPrefs.swipe) NcLayout.onShow(this); // 3.09 Fold
            } else {
                capture();
            }
            MAIN.removeCallbacks(tick);
            MAIN.post(tick);
            if (!loggedShow) {
                loggedShow = true;
                XLog.i("notification center shown: " + items.size() + " notifications, "
                        + (stack.get() != null ? "One UI's list hidden" : "no One UI list found")
                        + (listener == null ? ", no listener yet" : "")
                        + (clockFound ? ", clock found" : ", no status bar clock"));
            }
        } else if (!want && shown) {
            shown = false;
            NavHint.restore();
            gen++;
            bdSharp = null;
            bdMid = null;
            bdFull = null;
            setVisibility(GONE);
            setTranslationX(0f);
            closeReset();
            hideOneUi(false);
            if (live) retone();
            live = false;
            MAIN.removeCallbacks(tick);
            if (velocity != null) {
                velocity.recycle();
                velocity = null;
            }
        }
        if (shown) invalidate();
    }

    // ---- where things are on the screen

    /** Where this view is on the screen (each frame: One UI may move the panel). */
    private void place() {
        try {
            getLocationOnScreen(loc);
            screenX = loc[0];
            screenY = loc[1];
        } catch (Throwable t) {
            screenX = 0;
            screenY = 0;
        }
    }

    private void locate() {
        place();
        Display d = getDisplay();
        if (d != null) {
            Point p = new Point();
            d.getRealSize(p);
            screenW = p.x;
            screenH = p.y;
        }
        if (screenW <= 0) screenW = getWidth();
        if (screenH <= 0) screenH = getHeight();
        if (statusBar <= 0f) {
            try {
                int id = getResources().getIdentifier("status_bar_height", "dimen", "android");
                statusBar = id != 0 ? getResources().getDimensionPixelSize(id) : 0f;
            } catch (Throwable t) {
                statusBar = 0f;
            }
        }
    }

    /** The status bar's clock (another window of System UI): where the time flies from. */
    private void findStatusClock() {
        clockFound = false;
        try {
            Class<?> g = Class.forName("android.view.WindowManagerGlobal");
            Object wmg = g.getMethod("getInstance").invoke(null);
            Field f = g.getDeclaredField("mRoots");
            f.setAccessible(true);
            List<Object> roots = new ArrayList<>((List<?>) f.get(wmg));
            int id = id(this, "clock");
            View mine = getRootView();
            for (Object r : roots) {
                Object o = r.getClass().getMethod("getView").invoke(r);
                if (!(o instanceof View) || o == mine) continue;
                View root = (View) o;
                ViewGroup.LayoutParams lp = root.getLayoutParams();
                if (!(lp instanceof WindowManager.LayoutParams)
                        || ((WindowManager.LayoutParams) lp).type != TYPE_STATUS_BAR) {
                    continue;
                }
                View v = find(root, id);
                if (!(v instanceof TextView) || !v.isShown()) continue;
                TextView tv = (TextView) v;
                CharSequence text = tv.getText();
                if (text == null || text.length() == 0) continue;
                int[] at = new int[2];
                tv.getLocationOnScreen(at);
                String s = text.toString();
                tv.getPaint().getTextBounds(s, 0, s.length(), bounds);
                Layout l = tv.getLayout();
                float lineLeft = l != null ? l.getLineLeft(0) : 0f;
                clockInkLeft = at[0] - screenX + tv.getTotalPaddingLeft() + lineLeft
                        + bounds.left;
                clockBase = at[1] - screenY + tv.getBaseline();
                clockSize = tv.getTextSize() * tv.getScaleY();
                clockFound = clockSize > 0f;
                return;
            }
        } catch (Throwable t) {
            say("notification center: status bar clock", t);
        }
    }

    // ---- the background: the screen under the shade, captured and blurred here

    private static Handler worker() {
        if (worker == null) {
            workerThread = new HandlerThread("notification center backdrop");
            workerThread.start();
            worker = new Handler(workerThread.getLooper());
        }
        return worker;
    }

    private void capture() {
        final int g = ++gen;
        bdSharp = null;
        bdMid = null;
        bdFull = null;
        Display d = getDisplay();
        if (d == null || screenW <= 0 || screenH <= 0) return;
        final int display = d.getDisplayId();
        final int qw = Math.max(2, Math.round(screenW * SCALE));
        final int qh = Math.max(2, Math.round(screenH * SCALE));
        final float sigma = (ccBlur ? CC_BLUR_PT : BLUR_PT) * Math.min(screenW, screenH) / 393f * SCALE;
        worker().post(new Runnable() {
            @Override
            public void run() {
                Bitmap shot = null;
                Bitmap mid = null;
                Bitmap full = null;
                try {
                    shot = software(Backdrop.semScreenshot(display, TYPE_STATUS_BAR, qw, qh),
                            qw, qh);
                    if (shot != null && black(shot)) shot = null;
                    if (shot != null) {
                        mid = Backdrop.cpuBlur(shot, sigma * 0.5f);
                        full = Backdrop.cpuBlur(shot, sigma);
                    }
                } catch (Throwable t) {
                    say("notification center: backdrop", t);
                }
                final Bitmap a = shot;
                final Bitmap b = mid;
                final Bitmap c = full;
                MAIN.post(new Runnable() {
                    @Override
                    public void run() {
                        if (g != gen || !shown || a == null || b == null || c == null) {
                            // 3.24: never shown, so nothing draws them: give their pixels back now
                            if (a != null) a.recycle();
                            if (b != null) b.recycle();
                            if (c != null) c.recycle();
                            return;
                        }
                        bdSharp = a;
                        bdMid = b;
                        bdFull = c;
                        bdAt = SystemClock.uptimeMillis();
                        if (!loggedCapture) {
                            loggedCapture = true;
                            XLog.i("notification center: backdrop captured in "
                                    + (bdAt - shownAt) + " ms");
                        }
                        invalidate();
                    }
                });
            }
        });
    }

    private static Bitmap software(Bitmap b, int w, int h) {
        if (b == null || b.getWidth() < 2 || b.getHeight() < 2) return null;
        Bitmap s = b;
        if (b.getConfig() == Bitmap.Config.HARDWARE) {
            s = b.copy(Bitmap.Config.ARGB_8888, false);
            b.recycle();
            if (s == null) return null;
        }
        if (s.getWidth() != w || s.getHeight() != h) {
            Bitmap scaled = Bitmap.createScaledBitmap(s, w, h, true);
            if (scaled != s) s.recycle();
            s = scaled;
        }
        return s;
    }

    /** A secure window (or a failed capture) comes back black: then One UI's background. */
    private static boolean black(Bitmap b) {
        int w = b.getWidth();
        int h = b.getHeight();
        for (int y = 1; y < 8; y++) {
            for (int x = 1; x < 8; x++) {
                int c = b.getPixel(x * (w - 1) / 8, y * (h - 1) / 8);
                if ((c & 0xF0F0F0) != 0) return false;
            }
        }
        return true;
    }

    private void drawBackdrop(Canvas c, float t, long now) {
        if (FoldPrefs.swipe) {
            // 3.09 Fold: while the panels slide FixedBackdrop is the backdrop; the column / big-screen look
            if (ControlCenter.splitState == SLIDING) return;
            float cf = closeFade();
            if (cf < 1f) {
                int layer = c.saveLayerAlpha(0, 0, getWidth(), getHeight(), Math.round(255f * cf));
                boolean drawn = NcLayout.drawBand(this, c, t);
                c.restoreToCount(layer);
                if (drawn) return;
            } else if (NcLayout.drawBand(this, c, t)) {
                return;
            }
        }
        Bitmap full = bdFull;
        Bitmap mid = bdMid;
        Bitmap sharp = bdSharp;
        boolean through = live && liveBlur();
        boolean ours = full != null && mid != null && sharp != null;
        float in = through ? 1f : ours ? clamp((now - bdAt) / 90f) : 0f;
        // Until our capture is in, Control Center's own (taken as the shade was pulled) stands
        // in for it, so One UI's grey panel never shows through.
        // 3.09: Control Center's capture is the backdrop whenever there is one (not only until ours is in), so the
        // notifications, the slide (FixedBackdrop) and the quick settings show one and the same background
        Backdrop.Snapshot sn = through ? null : standIn();
        if (sn != null) ours = false;
        if (!through && !ours && sn == null) return;
        // 3.09: closing from the bar, the blur thins out and the dim lifts with the finger
        float cf = closeFade();
        float of = openFade(); // 3.09: opening, the blur and dim grow with the shade
        float rest = 1f - clamp((t - DARK_AT) / DARK_MS);
        float dim = 1f - rest * rest;
        float lift = closeLift + openLift();
        if (!through && lift > 0.5f) {
            // 3.09, screen capture: as iOS's sheet, the blur and the dim are the sheet's own; below its edge, where
            // it has gone (or not come yet), the screen is as it is (the sharp capture), not a fading veil
            float edge = sheetH() - lift;
            // below the edge nothing is drawn: the live screen itself shows, at full resolution (the capture is
            // downscaled: drawn there it was pixelated, unreadable); One UI's window blur is off meanwhile (sheetBlurOff)
            if (edge <= 0f) return;
            int above = c.save();
            c.clipRect(0f, -getHeight(), getWidth(), edge);
            float s1 = smooth((t - BLUR_AT) / BLUR_MS);
            if (sn != null) drawShot(c, sn.blurred, sn.soft != null ? sn.soft : sn.blurred, sn.sharp, 1f, s1);
            else if (ours) drawShot(c, full, mid, sharp, in, s1);
            float a1 = dim * (sn != null ? 1f : in);
            if (ccBlur) {
                fill.setShader(null);
                fill.setColor(0xFF000000);
                fill.setAlpha(Math.round(255 * a1 * 140f / 255f));
                c.drawRect(0, 0, getWidth(), getHeight(), fill);
            } else {
                drawDim(c, a1);
            }
            c.restoreToCount(above);
            return;
        }
        float s = smooth((t - BLUR_AT) / BLUR_MS) * cf * of;
        if (!through) {
            if (sn != null) {
                drawShot(c, sn.blurred, sn.soft != null ? sn.soft : sn.blurred, sn.sharp, 1f, s);
            }
            if (ours) drawShot(c, full, mid, sharp, in, s);
        }
        float da = dim * of * (through || sn != null ? 1f : in);
        // One UI's window blur can run ahead of our clock (a quick swipe): dim at least as much
        // as it blurs, so the blur never shows undimmed (a grey veil) for a moment.
        if (through) da = Math.max(da, SystemBlur.tonePart());
        da *= cf;
        if (ccBlur) {
            // As Control Center: black at 50 % over the window blur (CCView, JOIN_MIN_ALPHA),
            // 55 % over a screen capture (BackdropPainter.DIM, alpha 140).
            float a = da * (through ? 0.5f : 140f / 255f);
            if (through) {
                // Sliding next to Control Center, its black covers the whole screen under us
                // (only its content moves, not the view): add just what is missing, or our half
                // is dimmed twice and turns black.
                float under = ccDimUnder();
                if (under > 0f) a = under >= a ? 0f : 1f - (1f - a) / (1f - under);
            }
            fill.setShader(null);
            fill.setColor(0xFF000000);
            fill.setAlpha(Math.round(255 * a));
            c.drawRect(0, 0, getWidth(), getHeight(), fill);
        } else {
            drawDim(c, da);
        }
    }

    /**
     * The black Control Center drew over the whole screen in its last frame (CCView.shownDim),
     * while it is on the screen next to us in the slide; 0 otherwise.
     */
    private static float ccDimUnder() {
        try {
            if (ControlCenter.splitState != SLIDING || !CCHost.shown()) return 0f;
            View v = CCHost.view();
            if (v == null || !v.isShown()) return 0f;
            return Math.max(0f, Math.min(0.99f, CCView.shownDim));
        } catch (Throwable t) {
            return 0f;
        }
    }

    /** Control Center's capture if it was taken for this opening (or just before it). */
    private Backdrop.Snapshot standIn() {
        try {
            Backdrop.Snapshot sn = Backdrop.current();
            if (sn == null || sn.sharp == null || sn.blurred == null || sn.sharp.isRecycled()
                    || sn.blurred.isRecycled() || sn.uptime < shownAt - 1500L) {
                return null;
            }
            return sn;
        } catch (Throwable t) {
            return null;
        }
    }

    private void drawShot(Canvas c, Bitmap full, Bitmap mid, Bitmap sharp, float in, float s) {
        int save = in < 1f ? c.saveLayerAlpha(0, 0, getWidth(), getHeight(), Math.round(in * 255))
                : c.save();
        c.translate(-screenX, -screenY);
        c.scale(screenW / (float) full.getWidth(), screenH / (float) full.getHeight());
        bmp.setAlpha(255);
        if (s < 0.5f) {
            c.drawBitmap(sharp, 0, 0, bmp);
            bmp.setAlpha(Math.round(255 * s * 2f));
            if (s > 0f) c.drawBitmap(mid, 0, 0, bmp);
        } else {
            c.drawBitmap(mid, 0, 0, bmp);
            bmp.setAlpha(Math.round(255 * (s - 0.5f) * 2f));
            c.drawBitmap(full, 0, 0, bmp);
        }
        bmp.setAlpha(255);
        c.restoreToCount(save);
    }

    private void drawDim(Canvas c, float a) {
        if (dimShader == null || dimFor != screenH) {
            int[] colors = new int[DIM_BY.length];
            for (int i = 0; i < colors.length; i++) colors[i] = argb(DIM_BY[i], 0, 0, 0);
            dimShader = new LinearGradient(0f, 0f, 0f, screenH, colors, DIM_AT,
                    Shader.TileMode.CLAMP);
            dimFor = screenH;
        }
        dimAt.setTranslate(-screenX, -screenY);
        dimShader.setLocalMatrix(dimAt);
        fill.setShader(dimShader);
        fill.setColor(0xFF000000);
        fill.setAlpha(Math.round(255 * a));
        c.drawRect(0, 0, getWidth(), getHeight(), fill);
        fill.setShader(null);
    }

    // ---- reading the notifications

    private void reload() {
        stale = false;
        items.clear();
        NotificationListenerService l = listener;
        if (l == null) {
            laidOut = false;
            return;
        }
        StatusBarNotification[] all;
        NotificationListenerService.RankingMap ranks = null;
        try {
            all = l.getActiveNotifications();
            ranks = l.getCurrentRanking();
        } catch (Throwable t) {
            XLog.e("notification center: read", t);
            all = null;
        }
        if (all == null) all = new StatusBarNotification[0];
        Set<String> withChildren = new HashSet<>();
        for (StatusBarNotification s : all) {
            if ((s.getNotification().flags & Notification.FLAG_GROUP_SUMMARY) == 0) {
                withChildren.add(s.getGroupKey());
            }
        }
        NotificationListenerService.Ranking r = new NotificationListenerService.Ranking();
        long now = System.currentTimeMillis();
        for (StatusBarNotification s : all) {
            try {
                Notification n = s.getNotification();
                Bundle x = n.extras;
                if (x != null && x.containsKey(Notification.EXTRA_MEDIA_SESSION)) continue;
                if (mediaOngoing(s, n)) continue;
                // 2.91: One UI's own "N more notifications" card for silent ones (System UI's
                // INSIGNIFICANT): they are listed here themselves, so it showed them twice.
                if ("com.android.systemui".equals(s.getPackageName())
                        && ("INSIGNIFICANT".equals(s.getTag())
                        || "INSIGNIFICANT".equals(n.getChannelId()))) {
                    continue;
                }
                if ((n.flags & Notification.FLAG_GROUP_SUMMARY) != 0
                        && withChildren.contains(s.getGroupKey())) {
                    continue;
                }
                boolean ranked = ranks != null && ranks.getRanking(s.getKey(), r);
                if (ranked && r.isSuspended()) continue;
                Item it = new Item();
                it.key = s.getKey();
                it.pkg = s.getPackageName();
                it.title = str(x, Notification.EXTRA_TITLE);
                it.text = str(x, Notification.EXTRA_TEXT);
                if (it.text == null) it.text = str(x, Notification.EXTRA_BIG_TEXT);
                if (it.text == null) it.text = str(x, Notification.EXTRA_SUB_TEXT);
                if (it.text == null && n.tickerText != null) it.text = n.tickerText.toString();
                if (it.title == null) it.title = label(it.pkg);
                if (it.title == null && it.text == null) continue;
                it.when = n.when > 0 && n.when <= now + 60000 ? n.when : s.getPostTime();
                it.clearable = s.isClearable();
                if (!it.clearable && swipeable(s, n)) {
                    // One UI's shade lets these go too (foreground services since Android 14).
                    it.clearable = true;
                    it.forced = true;
                    forcedUser.put(it.key, new Object[]{it.pkg, userOf(s)});
                } else {
                    forcedUser.remove(it.key);
                }
                it.autoCancel = (n.flags & Notification.FLAG_AUTO_CANCEL) != 0;
                it.intent = n.contentIntent;
                it.big = str(x, Notification.EXTRA_BIG_TEXT);
                if (n.actions != null) {
                    for (Notification.Action ac : n.actions) {
                        if (ac == null || ac.actionIntent == null || ac.title == null
                                || ac.title.length() == 0) {
                            continue;
                        }
                        if (ac.getRemoteInputs() != null && ac.getRemoteInputs().length > 0) {
                            // 2.59: a reply typed here (the first one that takes free text).
                            if (!freeText(ac)) continue;
                            boolean had = false;
                            for (Notification.Action o : it.acts) had |= freeText(o);
                            if (had) continue;
                            it.acts.add(0, ac);
                            if (it.acts.size() > 3) it.acts.remove(3);
                            continue;
                        }
                        it.acts.add(ac);
                        if (it.acts.size() == 3) break;
                    }
                }
                it.group = group(s, n, ranked ? r : null);
                it.icon = icon(it.pkg);
                items.add(it);
            } catch (Throwable t) {
                XLog.e("notification center: item", t);
            }
        }
        Collections.sort(items, new Comparator<Item>() {
            @Override
            public int compare(Item a, Item b) {
                return Long.compare(b.when, a.when);
            }
        });
        laidOut = false;
    }

    /**
     * One UI's own "MediaOngoingActivity" notification (the Now Bar's media activity) and any
     * media-style one: the player already shows them.
     */
    private static boolean mediaOngoing(StatusBarNotification s, Notification n) {
        StringBuilder k = new StringBuilder();
        k.append(s.getKey()).append(' ').append(s.getTag()).append(' ')
                .append(n.getChannelId()).append(' ').append(s.getGroupKey()).append(' ')
                .append(n.getGroup()).append(' ').append(n.category).append(' ');
        Bundle x = n.extras;
        if (x != null) {
            k.append(x.getString(Notification.EXTRA_TEMPLATE)).append(' ')
                    .append(x.getCharSequence(Notification.EXTRA_TITLE)).append(' ')
                    .append(x.getCharSequence(Notification.EXTRA_TEXT));
        }
        String all = k.toString().toLowerCase(Locale.ROOT);
        return all.contains("mediaongoing") || all.contains("media_ongoing")
                || all.contains("mediastyle") || all.contains("ongoingactivity") && all.contains("media");
    }

    private static String str(Bundle x, String key) {
        if (x == null) return null;
        CharSequence c = x.getCharSequence(key);
        if (c == null) return null;
        String s = c.toString().trim();
        return s.isEmpty() ? null : s;
    }

    /** Bank and payment apps, and card operations (with Time sensitive, as iOS's Wallet alerts). */
    private static final String[] BANK_PKG = {
        "bank", "sber", "tinkoff", "tbank", "alfa", "vtb", "raiffeisen", "gazprom", "sovcom",
        "pochta", "psb", "rosbank", "otkritie", "mkb", "revolut", "monzo", "n26",
        "paypal", "wallet", "gpay", "samsungpay", "samsung.android.spay", "mir.pay", "mirpay",
        "payment", "kaspi", "monobank", "privat24", "boursorama", "creditagricole",
        "societegenerale", "bnp", "bpce", "caisse", "hsbc", "barclays", "chase",
        "capitalone", "amex", "mastercard", "visa", "yoomoney", "qiwi", "binance",
        // Russia: Sber, T-Bank (Tinkoff), Alfa
        "sberbank", "sberbankmobile", "sbolonline", "ru.sber", "tcsbank", "ru.tinkoff", "tbank",
        "ru.tbank", "alfabank", "alfa.mobile", "ru.alfabank", "alfa-bank", "alfamobile",
        // France: banks and neobanks
        "labanquepostale", "banquepostale", "fr.laposte", "mabanque", "bnpparibas", "bnpp",
        "fr.lcl", ".lcl.", "cm_cic", "creditmutuel", "fr.cic", ".cic.", "credit-agricole",
        "ca.mobile", "fr.ca.", "caissedepargne", "banquepopulaire", "banque", "fr.bred", ".bred.",
        "hellobank", "fortuneo", "monabanq", "orangebank", "orange.bank", "nickel", "lydia",
        "bforbank", "boursobank", "ing.mobile", "fr.ing", "axabanque", "arkea", "creditdunord",
        "socgen", "sg.mobile", "cmb.", "cmso", "cmmc", "cmne", "cmcic", "ccf", "qonto",
        "shine", "ma-banque", "cetelem", "franfinance", "younited", "paylib", "wero"};
    private static final String[] BANK_TEXT = {
        "списан", "зачислен", "покупк", "оплат", "перевод", "пополнен", "баланс", "по карте",
        "карта *", "карты *", "картой", "transaction", "debit", "credit card", "purchase",
        "payment", "paiement", "achat", "virement", "carte ", "débit", "crédit", "withdrawal",
        "снятие"};

    private static boolean bank(StatusBarNotification s, Notification n, String cat, String pkg) {
        for (String k : BANK_PKG) {
            if (pkg.contains(k)) return true;
        }
        if (Notification.CATEGORY_MESSAGE.equals(cat) || Notification.CATEGORY_EMAIL.equals(cat)
                || n.extras.containsKey(Notification.EXTRA_MESSAGES)) {
            return false;
        }
        String t = (str(n.extras, Notification.EXTRA_TITLE) + " " + str(n.extras, Notification.EXTRA_TEXT))
                .toLowerCase(Locale.ROOT);
        for (String k : BANK_TEXT) {
            if (t.contains(k)) return true;
        }
        return false;
    }

    private static int group(StatusBarNotification s, Notification n,
                             NotificationListenerService.Ranking r) {
        String cat = n.category;
        String pkg = s.getPackageName().toLowerCase(Locale.ROOT);
        if (Notification.CATEGORY_CALL.equals(cat) || "missed_call".equals(cat)
                || pkg.contains("dialer") || pkg.contains("incallui") || pkg.endsWith(".phone")) {
            return G_CALL;
        }
        if ((n.flags & Notification.FLAG_ONGOING_EVENT) != 0
                && (Notification.CATEGORY_PROGRESS.equals(cat)
                || Notification.CATEGORY_NAVIGATION.equals(cat)
                || Notification.CATEGORY_STOPWATCH.equals(cat)
                || Notification.CATEGORY_WORKOUT.equals(cat)
                || n.extras.getInt(Notification.EXTRA_PROGRESS_MAX, 0) > 0)) {
            return G_LIVE;
        }
        if (Notification.CATEGORY_ALARM.equals(cat) || Notification.CATEGORY_REMINDER.equals(cat)
                || Notification.CATEGORY_EVENT.equals(cat) || pkg.contains("calendar")
                || pkg.contains("reminder") || pkg.contains("clockpackage")
                || pkg.contains("deskclock")) {
            return G_TIME;
        }
        if (bank(s, n, cat, pkg)) return G_TIME;
        if (Notification.CATEGORY_MESSAGE.equals(cat) || Notification.CATEGORY_EMAIL.equals(cat)
                || (r != null && r.isConversation())
                || n.extras.containsKey(Notification.EXTRA_MESSAGES)
                || pkg.contains("messag") || pkg.contains("whatsapp") || pkg.contains("telegram")
                || pkg.contains("viber") || pkg.contains("mail") || pkg.contains(".mms")) {
            return G_TALK;
        }
        return G_REST;
    }

    private String label(String pkg) {
        try {
            PackageManager pm = getContext().getPackageManager();
            ApplicationInfo ai = pm.getApplicationInfo(pkg, 0);
            CharSequence l = pm.getApplicationLabel(ai);
            return l != null ? l.toString() : null;
        } catch (Throwable t) {
            return null;
        }
    }

    /**
     * The app's icon: a picture chosen in the module's settings (in iOS's shape), else One UI's
     * own icon as the launcher shows it (its icon tray and mask), drawn as it is.
     */
    private Bitmap icon(String pkg) {
        if (icons.containsKey(pkg)) return icons.get(pkg);
        Bitmap b = null;
        int s = Math.max(16, Math.round(ICON * u * 1.5f));
        try {
            Bitmap own = custom.get(pkg);
            if (own != null) {
                b = Bitmap.createBitmap(s, s, Bitmap.Config.ARGB_8888);
                Canvas c = new Canvas(b);
                c.clipPath(ContinuousCorners.path(new Path(), new RectF(0, 0, s, s),
                        s * 0.2237f));
                c.drawBitmap(own, null, new RectF(0, 0, s, s), bmp);
            } else {
                Drawable d = oneUiIcon(pkg);
                NcIcons.report(getContext().getApplicationContext(), pkg, d);
                b = Bitmap.createBitmap(s, s, Bitmap.Config.ARGB_8888);
                Canvas c = new Canvas(b);
                d.setBounds(0, 0, s, s);
                d.draw(c);
            }
        } catch (Throwable t) {
            b = null;
        }
        icons.put(pkg, b);
        return b;
    }

    private static Method trayIcon;
    private static boolean noTray;

    /** One UI's icon for the app with its icon tray (Samsung's PackageManager), or the plain one. */
    private Drawable oneUiIcon(String pkg) throws Exception {
        PackageManager pm = getContext().getPackageManager();
        if (!noTray) {
            try {
                if (trayIcon == null) {
                    trayIcon = pm.getClass().getMethod("semGetApplicationIconForIconTray",
                            String.class, int.class);
                }
                Object d = trayIcon.invoke(pm, pkg, 1);
                if (d instanceof Drawable) return (Drawable) d;
            } catch (Throwable t) {
                noTray = true;
            }
        }
        return pm.getApplicationIcon(pkg);
    }

    /** Pictures chosen in the module's settings, by package. */
    private final HashMap<String, Bitmap> custom = new HashMap<>();
    private final HashMap<String, Long> customStamps = new HashMap<>();
    private static volatile boolean customStale = true;

    private void loadCustom() {
        if (!customStale) return;
        customStale = false;
        final Context ctx = getContext();
        final HashMap<String, Bitmap> into = new HashMap<>(custom);
        final HashMap<String, Long> stamps = new HashMap<>(customStamps);
        worker().post(new Runnable() {
            @Override
            public void run() {
                NcIcons.load(ctx, into, stamps);
                MAIN.post(new Runnable() {
                    @Override
                    public void run() {
                        if (into.equals(custom)) return;
                        custom.clear();
                        custom.putAll(into);
                        customStamps.clear();
                        customStamps.putAll(stamps);
                        icons.clear();
                        for (Item it : items) it.icon = icon(it.pkg);
                        invalidate();
                    }
                });
            }
        });
    }

    // ---- layout

    private void layoutRows() {
        laidOut = true;
        rows.clear();
        int w = getWidth();
        int h = getHeight();
        if (w <= 0 || h <= 0) return;
        u = Math.min(screenW > 0 ? screenW : w, screenH > 0 ? screenH : h) / 393f;
        // 2.92: at most 1.25 dp per point (on a Fold's inner screen the cards were 1.5 times the
        // cover screen's size); a phone is not touched: 1.25 dp is far above its 0.98.
        float dens = getResources().getDisplayMetrics().density;
        if (dens > 0f) u = Math.min(u, 1.25f * dens);
        if (FoldPrefs.swipe) u = NcLayout.unit(this, u); // 3.09 Fold: the column's unit
        float avail = w - (MARGIN_L + MARGIN_R) * u;
        cw = Math.min(avail, MAX_COLUMN * u);
        left = MARGIN_L * u + (avail - cw) / 2f;
        right = left + cw;
        if (FoldPrefs.swipe) NcLayout.place(this); // 3.09 Fold: the column on the left
        fonts();
        add(R_HEADER, "header", -1, sy(TIME_BASE - 36f), 44f * u, null);
        add(R_SEG, "seg", 0, sy(SEG_TOP), SEG_H * u, null);
        float y = sy(CONTENT_TOP);
        int order = 1;
        boolean any = false;
        if (Media.has()) {
            y = add(R_MEDIA, "media", order++, y, MEDIA_H * u, null);
            any = true;
        }
        List<Item> live = new ArrayList<>();
        for (Item it : items) if (!gone.contains(it.key)) live.add(it);
        for (Item it : live) measure(it);
        lyOrder = order;
        lyAny = any;
        if (tab == 1) {
            y = addGroup(live, "recent", y);
        } else {
            for (int g = G_LIVE; g <= G_REST; g++) {
                List<Item> in = new ArrayList<>();
                for (Item it : live) if (it.group == g) in.add(it);
                if (in.isEmpty()) continue;
                if (g == G_REST && in.size() > 1 && !allOneApp(in)) {
                    // The rest: one stack of them all; a tap opens it into app stacks.
                    y += lyAny ? GROUP_GAP * u : 0f;
                    lyAny = true;
                    if (!openStacks.contains(REST)) {
                        Row r = new Row();
                        r.type = R_STACK;
                        r.key = "stack:" + REST;
                        r.order = lyOrder++;
                        r.y = y;
                        r.item = in.get(0);
                        r.stackItems = in;
                        r.stackId = REST;
                        int behind = Math.min(3, in.size() - 1);
                        r.h = in.get(0).h + STACK_DY[behind - 1] * u;
                        rows.add(r);
                        y += r.h;
                        continue;
                    }
                    Row f = new Row();
                    f.type = R_FOLD;
                    f.key = "fold:" + REST;
                    f.order = lyOrder++;
                    f.y = y;
                    f.h = FOLD_H * u;
                    f.item = in.get(0);
                    f.stackItems = in;
                    f.stackId = REST;
                    f.foldTitle = Lang.t("Другие уведомления", "Other Notifications");
                    rows.add(f);
                    y += f.h;
                    lyAny = false;
                    y = addGroup(in, "priority" + g, y);
                    lyAny = true;
                    continue;
                }
                y = addGroup(in, "priority" + g, y);
            }
        }
        order = lyOrder;
        any = lyAny;
        if (!any) y = add(R_EMPTY, "empty", order, y + 34f * u, 40f * u, null);
        y += 48f * u;
        maxScroll = Math.max(0f, y - h);
        if (mode == M_SCROLL) {
            // 3.05: laid out again under the finger (a notification updated, as the screen
            // recording's timer every second): the finger's own offset holds, banded at the new
            // end (clamping here made the list jump for a frame while it was pulled past its end)
            scrollY = banded(dragScroll);
        } else if (!scroller.isFinished()) {
            // a fling: it runs on (computeScroll keeps it near the ends)
        } else if (scrollY > maxScroll && t >= END && !Motion.reduced()) {
            // 3.05: the list got shorter (a stack closed, a card went): it springs to its new
            // end with the rows instead of jumping there (every row jumped down, then moved up)
            bandBack(0f);
        } else if (bandAnim == null || !bandAnim.isRunning()) {
            scrollY = Math.max(0f, Math.min(maxScroll, scrollY));
        }
        settleRows();
    }

    /**
     * 2.58: the notifications of one app make one stack, as on iOS (in the order of their
     * newest); a tap opens it, with the app's name and "Show less" over its cards.
     */
    private static final String REST = "rest";

    private static boolean allOneApp(List<Item> in) {
        for (Item it : in) if (!it.pkg.equals(in.get(0).pkg)) return false;
        return true;
    }

    private float addGroup(List<Item> in, String scope, float y) {
        LinkedHashMap<String, List<Item>> by = new LinkedHashMap<>();
        for (Item it : in) {
            List<Item> l = by.get(it.pkg);
            if (l == null) {
                l = new ArrayList<>();
                by.put(it.pkg, l);
            }
            l.add(it);
        }
        boolean first = true;
        for (Map.Entry<String, List<Item>> e : by.entrySet()) {
            List<Item> l = e.getValue();
            String id = scope + ":" + e.getKey();
            y += lyAny ? (first ? GROUP_GAP : ITEM_GAP) * u : 0f;
            first = false;
            lyAny = true;
            if (l.size() > 1 && !openStacks.contains(id)) {
                Row r = new Row();
                r.type = R_STACK;
                r.key = "stack:" + id;
                r.order = lyOrder++;
                r.y = y;
                r.item = l.get(0);
                r.stackItems = l;
                r.stackId = id;
                int behind = Math.min(3, l.size() - 1);
                r.h = l.get(0).h + STACK_DY[behind - 1] * u;
                rows.add(r);
                y += r.h;
                continue;
            }
            if (l.size() > 1) {
                Row f = new Row();
                f.type = R_FOLD;
                f.key = "fold:" + id;
                f.order = lyOrder++;
                f.y = y;
                f.h = FOLD_H * u;
                f.item = l.get(0);
                f.stackItems = l;
                f.stackId = id;
                rows.add(f);
                y += f.h;
                for (int i = 0; i < l.size(); i++) {
                    if (i > 0) y += ITEM_GAP * u;
                    y = add(R_CARD, l.get(i).key, lyOrder++, y, l.get(i).h, l.get(i));
                }
                continue;
            }
            y = add(R_CARD, l.get(0).key, lyOrder++, y, l.get(0).h, l.get(0));
        }
        return y;
    }

    /** A screen y in points, in this view's coordinates. */
    private float sy(float pt) {
        return pt * u - screenY;
    }

    private float add(int type, String key, int order, float y, float h, Item it) {
        Row r = new Row();
        r.type = type;
        r.key = key;
        r.order = order;
        r.y = y;
        r.h = h;
        r.item = it;
        rows.add(r);
        return y + h;
    }

    /** New rows start where they are (or where their stack was); gone rows are forgotten. */
    /** 3.00: rows that came out of a stack and are still on their way to their place. */
    private final Set<String> emerging = new HashSet<>();
    /** 3.00: the shapes of the rows that did not come out of a stack, this frame. */
    private final Path staticShapes = new Path();

    /** 2.99: the tab changed since the rows were last settled. */
    private boolean tabFresh;

    private void settleRows() {
        boolean opening = t < END;
        Set<String> keys = new HashSet<>();
        long nowMs = SystemClock.uptimeMillis();
        boolean fresh = tabFresh && !opening;
        tabFresh = false;
        int k0 = 0;
        for (Row r : rows) {
            keys.add(r.key);
            float[] m = moving.get(r.key);
            if (fresh) {
                // 2.99: the other tab: rows that stay where they were stay; the others appear in
                // place, rising a little and fading in one after another (nothing flies over the
                // list from a stack of the tab before).
                if (m != null && Math.abs(m[0] - r.y) <= 1f * u && m[2] >= 1f) continue;
                boolean calm = Motion.reduced();
                moving.put(r.key, new float[]{calm ? r.y : r.y + 12f * u, 0f, 0f});
                if (r.item != null && r.type == R_CARD) {
                    // 3.04: glass materializes (grows a little as it fades in), not a fade alone
                    grow.put(r.key, new float[]{r.item.h, 0f, calm ? 1f : 0.96f, 0f});
                }
                int k = Math.min(k0++, 8);
                if (k > 0 && !calm) holdUntil.put(r.key, nowMs + 22L * k);
                else holdUntil.remove(r.key);
                continue;
            }
            if (m != null) continue;
            if (opening) {
                moving.put(r.key, new float[]{r.y, 0f, 1f});
            } else {
                Float from = stackedAt.get(r.key);
                moving.put(r.key, from != null ? new float[]{from, 0f, 1f}
                        : new float[]{r.y, 0f, 0f});
                Float sc = stackedScale.get(r.key);
                if (from != null) emerging.add(r.key);
                if (from != null && r.item != null && r.type == R_CARD) {
                    grow.put(r.key, new float[]{r.item.h, 0f, sc != null ? sc : 1f, 0f});
                }
            }
        }
        for (Iterator<String> i = moving.keySet().iterator(); i.hasNext(); ) {
            if (!keys.contains(i.next())) i.remove();
        }
        grow.keySet().retainAll(keys);
        holdUntil.keySet().retainAll(keys);
        emerging.retainAll(keys);
    }

    /** One step of every row's spring toward its place; true while any still moves. */
    private boolean stepRows(long now) {
        float dt = lastStep == 0L ? 0f : Math.min(0.032f, (now - lastStep) / 1000f);
        lastStep = now;
        boolean busy = false;
        // 2.92: softer (k 60, c 11.6 = 7.75 rad/s, 0.75): about 0.6 s with a slight overshoot,
        // so the rows moving as a stack or a card opens are seen (from the old Fold build).
        // 3.03: as in ControlCenter73_1.zip: AnimationKit's content spring (0.3 s, 0.8);
        // "Старые анимации": 2.92's soft one (k 60, c 11.6)
        if (pullStack != null) {
            pullRows(); // 3.09: the finger holds the rows
            return true;
        }
        float w = (float) Math.sqrt(Motion.rowK());
        float z = Motion.rowC() / (2f * w);
        long nowMs = SystemClock.uptimeMillis();
        for (Row r : rows) {
            float[] m = moving.get(r.key);
            if (m == null) continue;
            Long hold = holdUntil.get(r.key);
            if (hold != null) {
                if (nowMs < hold && t >= END) {
                    busy = true;
                    continue;
                }
                holdUntil.remove(r.key);
            }
            if (t < END) {
                m[0] = r.y;
                m[1] = 0f;
                m[2] = 1f;
                continue;
            }
            if (dt > 0f) {
                float acc = -w * w * (m[0] - r.y) - 2f * z * w * m[1];
                m[1] += acc * dt;
                m[0] += m[1] * dt;
                if (m[2] < 1f) m[2] = Math.min(1f, m[2] + dt / 0.22f);
            }
            if (Math.abs(m[0] - r.y) < 0.4f && Math.abs(m[1]) < 6f) {
                m[0] = r.y;
                m[1] = 0f;
            }
            if (m[0] != r.y || m[2] < 1f) busy = true;
        }
        for (Row r : rows) {
            if (r.type != R_CARD || r.item == null) continue;
            float[] g = grow.get(r.key);
            if (g == null || t < END) {
                grow.put(r.key, new float[]{r.item.h, 0f, 1f, 0f});
                continue;
            }
            if (holdUntil.containsKey(r.key)) continue;
            if (dt > 0f) {
                g[1] += (-w * w * (g[0] - r.item.h) - 2f * z * w * g[1]) * dt;
                g[0] += g[1] * dt;
                g[3] += (-w * w * (g[2] - 1f) - 2f * z * w * g[3]) * dt;
                g[2] += g[3] * dt;
            }
            if (Math.abs(g[0] - r.item.h) < 0.4f && Math.abs(g[1]) < 6f) {
                g[0] = r.item.h;
                g[1] = 0f;
            }
            if (Math.abs(g[2] - 1f) < 0.002f && Math.abs(g[3]) < 0.02f) {
                g[2] = 1f;
                g[3] = 0f;
            }
            if (g[0] != r.item.h || g[2] != 1f) busy = true;
        }
        return busy;
    }

    /** The card's height now (springing to its laid-out one). */
    private float hNow(Item it) {
        if (inStack) return it.h;
        float[] g = grow.get(it.key);
        return g != null ? g[0] : it.h;
    }

    private void fonts() {
        Typeface cur = Symbols.text();
        if (fontsFor == u && fontsTf == cur) return;
        fontsFor = u;
        fontsTf = cur;
        timeP.setTypeface(face(590, TIME_PT));
        timeP.setTextSize(TIME_PT * u);
        dateP.setTypeface(face(590, DATE_PT));
        dateP.setTextSize(DATE_PT * u);
        labelP.setTypeface(face(510, LABEL_PT));
        labelP.setTextSize(LABEL_PT * u);
        title.setTypeface(face(590, TEXT_PT));
        title.setTextSize(TEXT_PT * u);
        body.setTypeface(face(400, TEXT_PT));
        body.setTextSize(TEXT_PT * u);
        small.setTypeface(face(400, TEXT_PT));
        small.setTextSize(TEXT_PT * u);
        song.setTypeface(face(590, SONG_PT));
        song.setTextSize(SONG_PT * u);
        artist.setTypeface(face(400, SONG_PT));
        artist.setTextSize(SONG_PT * u);
        clockP.setTypeface(face(400, CLOCK_PT));
        clockP.setTextSize(CLOCK_PT * u);
        // iOS's line pitch (17.9 pt), whatever the font's own leading.
        Paint.FontMetrics fm = body.getFontMetrics();
        lineExtra = LINE * u - (fm.descent - fm.ascent);
        textAt = 0L;
    }

    private static Typeface face(int weight, float size) {
        Typeface t = null;
        try {
            t = Symbols.text(weight, size);
        } catch (Throwable ignored) {
            // The system font.
        }
        return t != null ? t : Typeface.create(Typeface.DEFAULT, weight, false);
    }

    private void measure(Item it) {
        float textW = cw - TEXT_X * u - WHEN_RIGHT * u;
        String time = when(it.when);
        float timeW = small.measureText(time) + 8f * u;
        it.titleShown = TextUtils.ellipsize(it.title != null ? it.title : "", title,
                Math.max(10f, textW - timeW), TextUtils.TruncateAt.END).toString();
        it.body = null;
        int lines = 1;
        boolean open = expanded.contains(it.key);
        String text = open && it.big != null && it.big.length() > 0 ? it.big : it.text;
        if (text != null) {
            it.body = StaticLayout.Builder.obtain(text, 0, text.length(), body,
                            Math.max(10, Math.round(textW)))
                    .setMaxLines(open ? OPEN_LINES : 2)
                    .setEllipsize(TextUtils.TruncateAt.END)
                    .setIncludePad(false)
                    .setLineSpacing(lineExtra, 1f)
                    .setAlignment(Layout.Alignment.ALIGN_NORMAL)
                    .build();
            lines = Math.max(1, it.body.getLineCount());
        }
        it.textH = (CARD_H + (lines - 1) * LINE) * u;
        it.h = it.textH + (open && !it.acts.isEmpty() ? (ACT_H + ACT_PAD) * u : 0f);
    }

    private String when(long t) {
        long d = System.currentTimeMillis() - t;
        if (d < 60000L) return Lang.t("сейчас", "now");
        if (d < 3600000L) {
            long m = d / 60000L;
            return Lang.t(m + " мин назад", m + "m ago");
        }
        return DateFormat.getTimeFormat(getContext()).format(new Date(t));
    }

    /** The header's words and their ink, once a second at most. */
    private void headerText(long now) {
        if (now - textAt < 1000L && !timeText.isEmpty()) return;
        textAt = now;
        Date d = new Date();
        timeText = new java.text.SimpleDateFormat(
                DateFormat.is24HourFormat(getContext()) ? "H:mm" : "h:mm", Locale.getDefault())
                .format(d);
        dateText = new java.text.SimpleDateFormat(
                DateFormat.getBestDateTimePattern(Locale.getDefault(), "MMMdEEE"),
                Locale.getDefault()).format(d);
        timeP.getTextBounds(timeText, 0, timeText.length(), bounds);
        timeInkL = bounds.left;
        timeInkW = bounds.width();
        timeP.getTextBounds("0123456789", 0, 10, bounds);
        timeDigits = -bounds.top;
        dateP.getTextBounds(dateText, 0, dateText.length(), bounds);
        dateInkL = bounds.left;
        dateInkW = bounds.width();
        dateP.getTextBounds("0123456789", 0, 10, bounds);
        dateDigits = -bounds.top;
    }

    // ---- drawing

    @Override
    protected void onSizeChanged(int w, int h, int ow, int oh) {
        super.onSizeChanged(w, h, ow, oh);
        laidOut = false;
        icons.clear();
        litShaders.clear();
        if (isAttachedToWindow()) locate();
    }

    @Override
    protected void onDraw(Canvas c) {
        if (!shown) return;
        long now = SystemClock.uptimeMillis();
        float dt = lastFrame == 0L ? 0f : Math.min(48f, now - lastFrame);
        lastFrame = now;
        float cap = progress >= 0.999f ? Float.MAX_VALUE : progress * CAP;
        t = Math.min(Math.min(t + dt, END), cap);
        int oldY = screenY;
        if (screenW <= 0) locate();
        else place();
        if (screenY != oldY) laidOut = false;
        if (stale) reload();
        // The font chosen in the module's settings came in (or changed) after the first layout.
        if (laidOut && Symbols.text() != fontsTf) laidOut = false;
        if (!laidOut) layoutRows();
        stepOpen(); // 3.09: the opening sheet follows the finger
        if (sheetBlurOff() != blurWasOff) {
            blurWasOff = !blurWasOff;
            try {
                SystemBlur.update(false); // One UI's window blur off / back as the sheet starts / stops moving
            } catch (Throwable ignored) {
                // next update
            }
        }
        BottomGrip.install(this); // 3.09: once on the screen (no display yet at show)
        boolean busy = stepRows(now);
        if (stepPress()) busy = true;
        paint(c, t, now);
        boolean opening = t < END && t < cap;
        boolean arriving = bdFull != null && now - bdAt < 120L;
        if (opening || busy || arriving || !badgeFade.isEmpty()) {
            HiFps.on(this); // 3.09: at the screen's top rate (120 Hz)
            postInvalidateOnAnimation();
        } else if (mediaDrawn && Media.has() && Media.playing()) {
            // 3.24: only while the player card is on screen (scrolled away, no frames for it)
            postInvalidateDelayed(33);
        }
    }

    private void paint(Canvas c, float t, long now) {
        lensUsed = 0;
        mediaDrawn = false;
        float lift = closeLift + openLift();
        float sheetBottom = sheetH() - lift;
        drawBackdrop(c, t, now);
        int sheet = c.save();
        if (lift > 0.5f) c.clipRect(0f, -getHeight(), getWidth(), sheetBottom);
        headerText(now);
        int save = c.save();
        // 2.78: swiping to Control Center, the cards go and the backdrop stays on the whole screen
        if (pageTx != 0f) c.translate(pageTx, 0f);
        if (scrollY > 0f) c.clipRect(0, statusBar - screenY, getWidth(), getHeight());
        c.translate(0f, -scrollY - lift);
        stackedAt.clear();
        stackedScale.clear();
        // 2.95: the bottom of the card drawn just before; a card still springing out of its stack
        // is clipped to what is below it, so its text no longer shows over the front card.
        prevCards.reset();
        float prevBottom = Float.NaN;
        // 3.00: cards on their way out of a stack go under every other row (never over another
        // stack or card): they are cut out where those rows are.
        staticShapes.reset();
        boolean anyEmerging = false;
        for (Row r : rows) {
            float[] m = moving.get(r.key);
            float y = m != null ? m[0] : r.y;
            if (emerging.contains(r.key)) {
                if (Math.abs(y - r.y) > 0.5f || holdUntil.containsKey(r.key)) {
                    anyEmerging = true;
                    continue;
                }
                emerging.remove(r.key);
            }
            if (r.type == R_CARD && r.item != null) {
                float x0 = left + offset(r.item);
                addSquircle(staticShapes, x0, y, x0 + cw, y + hNow(r.item), CARD_R * u);
            } else if (r.type == R_STACK || r.type == R_MEDIA) {
                addSquircle(staticShapes, left, y, left + cw, y + r.h, CARD_R * u);
            }
        }
        for (int i = 0; i < rows.size(); i++) {
            Row r = rows.get(i);
            float[] m = moving.get(r.key);
            float y = m != null ? m[0] : r.y;
            float fade = m != null ? m[2] : 1f;
            if (r.type != R_CARD) {
                prevBottom = Float.NaN;
                prevCards.reset();
            }
            if (r.type == R_HEADER) {
                drawHeader(c, t);
                continue;
            }
            float top = y - scrollY - lift;
            if (top > getHeight() || top + r.h + 80f * u < 0) continue;
            float tt = t - start(r.order);
            float tau = r.type == R_SEG ? FADE_SEG : FADE;
            float a = t >= END ? fade
                    : fade * (tt <= HIDDEN ? 0f : 1f - (float) Math.exp(-(tt - HIDDEN) / tau));
            // 3.09: closing from the bar, each row tucks away under the top as it gets there
            float tuck = lift > 0.5f ? clamp((statusBar - screenY + 8f * u - top) / (TUCK * u)) : 0f;
            a *= 1f - tuck;
            if (a <= 0.003f) continue;
            float drop = t >= END ? 0f : spring(tt, SPRING_Z, SPRING_W) * DROP * u;
            float zoom = (t >= END ? 1f : 1f + (1f - ZOOM_FROM) * spring(tt, ZOOM_Z, ZOOM_W)) * (1f - 0.1f * tuck);
            int s2 = c.save();
            c.translate(0f, drop);
            if (Math.abs(zoom - 1f) > 0.0005f) c.scale(zoom, zoom, (left + right) / 2f, y + r.h / 2f);
            if (anyEmerging && emerging.contains(r.key) && (r.type == R_CARD || r.type == R_STACK)) {
                c.clipOutPath(staticShapes);
            }
            boolean pressed = pressKey != null && pressLift > 0.0005f && pressKey.equals(r.key)
                    && (r.type == R_CARD || r.type == R_STACK) && r.item != null;
            float pressH = 0f;
            if (pressed) {
                pressH = r.type == R_CARD ? hNow(r.item) : r.item.h;
                float ps = 1f + pressLift * PRESS_LIFT_PT * u / Math.max(1f, cw);
                c.scale(ps, ps, left + cw / 2f, y + pressH / 2f);
            }
            switch (r.type) {
                case R_SEG:
                    drawSeg(c, y, a);
                    break;
                case R_MEDIA:
                    drawMedia(c, y, a, now);
                    break;
                case R_CARD: {
                    float[] g = grow.get(r.key);
                    float sc = g != null ? g[2] : 1f;
                    int s3 = c.save();
                    if (!Float.isNaN(prevBottom) && y < prevBottom - 0.5f
                            && Math.abs(y - r.y) > 0.5f) {
                        // by the shape of the cards in front, not by a rectangle
                        c.clipOutPath(prevCards);
                    }
                    // 2.98: the cards still coming out from under this one show through its glass
                    lensOver(c, i, y, sc, a);
                    if (Math.abs(sc - 1f) > 0.001f) {
                        c.scale(sc, sc, left + cw / 2f, y + hNow(r.item));
                    }
                    drawCard(c, r.item, left + offset(r.item), y, cw, a);
                    c.restoreToCount(s3);
                    prevBottom = y + hNow(r.item);
                    {
                        float hh = hNow(r.item);
                        float cx0 = left + cw / 2f;
                        float x0 = left + offset(r.item);
                        float pl = cx0 + (x0 - cx0) * sc;
                        float pr = cx0 + (x0 + cw - cx0) * sc;
                        addSquircle(prevCards, pl, prevBottom - hh * sc, pr, prevBottom, CARD_R * u * sc);
                    }
                    break;
                }
                case R_STACK:
                    drawStack(c, r, y, a);
                    break;
                case R_FOLD:
                    drawFold(c, r, y, a);
                    break;
                default:
                    drawEmpty(c, y, a);
                    break;
            }
            if (pressed) drawPress(c, left + offset(r.item), y, cw, pressH, a);
            c.restoreToCount(s2);
        }
        c.restoreToCount(save);
        c.restoreToCount(sheet);
        if (lift > 0.5f && ControlCenter.splitState != SLIDING) drawSheetEdge(c, sheetBottom, lift);
        drawHomeBar(c);
    }

    /**
     * When row {@code order} starts to drop in (seg 0, then the media and the cards). Rows
     * below the ninth start with it: they are off the screen, and all settle before the end.
     */
    private static float start(int order) {
        if (order < 0) return 0f;
        int o = Math.min(order, 8);
        if (o < STARTS.length) return STARTS[o];
        return STARTS[STARTS.length - 1] + (o - STARTS.length + 1) * STAGGER;
    }

    /** A damped spring from rest at -1 to 0 (damping ratio z below 1, natural frequency w rad/s). */
    private static float spring(float ms, float z, float w) {
        if (ms <= 0f) return -1f;
        double s = ms / 1000.0;
        double wd = w * Math.sqrt(1.0 - z * z);
        double e = Math.exp(-z * w * s);
        return (float) (-e * (Math.cos(wd * s) + z * w / wd * Math.sin(wd * s)));
    }

    private static float smooth(float x) {
        float k = clamp(x);
        return k * k * (3f - 2f * k);
    }

    private static float clamp(float x) {
        return x < 0f ? 0f : (x > 1f ? 1f : x);
    }

    private float offset(Item it) {
        Float f = swipe.get(it.key);
        return f != null ? f : 0f;
    }

    /**
     * The time flies from the status bar's clock into the header; the date fades in at its own
     * place, on the time's middle, grown as much as the time.
     */
    private void drawHeader(Canvas c, float t) {
        float p = t >= END ? 1f : 1f + spring(t, CLOCK_Z, CLOCK_W);
        float eSize = TIME_PT * u;
        float eInk = left + TIME_INK_X * u;
        float eBase = sy(TIME_BASE);
        float sSize;
        float sInk;
        float sBase;
        if (clockFound) {
            sSize = clockSize;
            sInk = clockInkLeft;
            sBase = clockBase;
        } else {
            sSize = 15.3f * u;
            sInk = 17f * u - screenX;
            sBase = (statusBar > 0f ? statusBar / 2f : 15f * u) + 5.4f * u - screenY;
        }
        float size = sSize + (eSize - sSize) * p;
        float k = size / eSize;
        float ink = sInk + (eInk - sInk) * p;
        float base = sBase + (eBase - sBase) * p;
        timeP.setTextSize(size);
        timeP.setColor(white(clamp(t / 50f)));
        c.drawText(timeText, ink - timeInkL * k, base, timeP);
        timeP.setTextSize(eSize);
        if (t <= DATE_AT) return;
        float da = (t >= END ? 1f : 1f - (float) Math.exp(-(t - DATE_AT) / DATE_TAU)) * DATE_ALPHA;
        float x = eInk + timeInkW + DATE_GAP * u;
        float mid = base - timeDigits * k / 2f;
        dateP.setColor(white(da));
        int s = c.save();
        if (k < 0.999f) c.scale(k, k, x + dateInkW / 2f, mid);
        c.drawText(dateText, x - dateInkL, mid + dateDigits / 2f + 0.3f * u, dateP);
        c.restoreToCount(s);
    }

    /** The status bar on the right: iOS's signal bars, Wi-Fi and battery. */
    private void drawStatus(Canvas c, float a) {
        if (a <= 0f) return;
        Controls.State s = Controls.now;
        if (s == null) return;
        float r = screenW - screenX;
        float cy = (statusBar > 0f ? statusBar / 2f : 16f * u) - screenY;
        fill.setShader(null);
        // battery
        float bR = r - 40.19f * u;
        float bL = bR - 25.94f * u;
        float bh = 13.35f * u;
        float bt = cy - bh / 2f;
        float br = 4.3f * u;
        int level = s.battery < 0 ? 100 : Math.min(100, s.battery);
        fill.setColor(white(0.35f * a));
        rect.set(bL, bt, bR, bt + bh);
        c.drawRoundRect(rect, br, br, fill);
        int save = c.save();
        path.reset();
        path.addRoundRect(rect, br, br, Path.Direction.CW);
        c.clipPath(path);
        int col = s.charging ? 0xFF34C759 : (s.powerSave ? 0xFFFFCC00
                : (level <= 20 ? 0xFFFF3B30 : 0xFFFFFFFF));
        fill.setColor(withAlpha(col, a));
        c.drawRect(bL, bt, bL + (bR - bL) * level / 100f, bt + bh, fill);
        c.restoreToCount(save);
        fill.setColor(white((level >= 98 ? 1f : 0.45f) * a));
        rect.set(bR + 0.76f * u, cy - 2.48f * u, bR + 3.05f * u, cy + 2.48f * u);
        c.drawRoundRect(rect, 1.2f * u, 1.2f * u, fill);
        // Wi-Fi
        if (s.wifiConnected && !s.airplane) {
            float wcx = r - 83.31f * u;
            float ww = 19.08f * u;
            float wh = 14.11f * u;
            int lv = s.wifiLevel >= 3 ? 3 : Math.max(1, s.wifiLevel);
            if (lv < 3) {
                Glyphs.drawInkFit(c, "wifi", wcx, cy, ww, wh, white(0.3f * a));
                int sv = c.save();
                path.reset();
                path.addCircle(wcx, cy + wh / 2f, (lv == 1 ? 6.5f : 11.5f) * u,
                        Path.Direction.CW);
                c.clipPath(path);
                Glyphs.drawInkFit(c, "wifi", wcx, cy, ww, wh, white(a));
                c.restoreToCount(sv);
            } else {
                Glyphs.drawInkFit(c, "wifi", wcx, cy, ww, wh, white(a));
            }
        }
        // the signal: four bars, or the plane
        if (s.airplane) {
            Glyphs.drawInkFit(c, "airplane", r - 110.4f * u, cy, 17f * u, 13.35f * u, white(a));
        } else if (s.hasSim) {
            int on = Math.max(0, Math.min(4, s.inService ? s.cellLevel : 0));
            float[] hs = {6.49f, 8.78f, 11.06f, 13.35f};
            float bottom = cy + 6.68f * u;
            for (int i = 0; i < 4; i++) {
                float x0 = r - (120.32f - 5.47f * i) * u;
                fill.setColor(white((i < on ? 1f : 0.3f) * a));
                rect.set(x0, bottom - hs[i] * u, x0 + 3.43f * u, bottom);
                c.drawRoundRect(rect, 1.0f * u, 1.0f * u, fill);
            }
        }
    }

    private void drawSeg(Canvas c, float top, float a) {
        float tl = left + SEG_X * u;
        float tr = right - SEG_END * u;
        float h = SEG_H * u;
        // 2.61: the track and the pill are superellipses (continuous ends), as the cards' corners
        fill.setShader(null);
        fill.setColor(white(TRACK_FILL * a));
        c.drawPath(squircle(tl, top, tr, top + h, h / 2f), fill);
        float pw = ((tr - tl) - 2f * PILL_X * u) / 2f - PILL_SHORT * u;
        float span = (tr - tl) - 2f * PILL_X * u - pw;
        float px = tl + PILL_X * u + tabPos * span;
        float ph = h - 2f * PILL_Y * u;
        fill.setColor(white(0.97f * a));
        c.drawPath(squircle(px, top + PILL_Y * u, px + pw, top + PILL_Y * u + ph, ph / 2f), fill);
        String[] labels = {Lang.t("Приоритет", "Priority"), Lang.t("Недавние", "Recent")};
        for (int i = 0; i < 2; i++) {
            float sel = 1f - Math.min(1f, Math.abs(tabPos - i));
            labelP.setColor(argb((0.82f + 0.18f * sel) * a, 0, 0, 0));
            float cx = tl + PILL_X * u + i * span + pw / 2f;
            String s = ell(labels[i], labelP, pw - 12f * u);
            c.drawText(s, cx - labelP.measureText(s) / 2f, top + LABEL_BASE * u, labelP);
        }
        float cx = right - X_CX * u;
        float cy = top + h / 2f;
        float r = X_RADIUS * u;
        rect.set(cx - r, cy - r, cx + r, cy + r);
        glass(c, rect, r, a, white(X_FILL));
        float sw = X_STROKE * u;
        float d = (X_INK * u - sw) / 2f;
        line.setStrokeWidth(sw);
        line.setColor(argb(a, 0, 0, 0));
        c.drawLine(cx - d, cy - d, cx + d, cy + d, line);
        c.drawLine(cx - d, cy + d, cx + d, cy - d, line);
    }

    private void drawEmpty(Canvas c, float top, float a) {
        artist.setColor(white(0.62f * a));
        String s = Lang.t("Нет уведомлений", "No Notifications");
        c.drawText(s, getWidth() / 2f - artist.measureText(s) / 2f, top + 24f * u, artist);
    }

    /** The glass of a card: a grey over the blurred screen, a dark hairline, a lit line. */
    private void glass(Canvas c, RectF r, float radius, float a, int color) {
        fill.setShader(null);
        fill.setColor(withAlpha(color, (color >>> 24) / 255f * a));
        Path shape = squircle(r.left, r.top, r.right, r.bottom, radius);
        c.drawPath(shape, fill);
        if (iconsOnly) return;
        if (r.width() > r.height() * 1.2f) glow(c, shape, r, a);
        edges(c, r, radius, a);
    }

    /**
     * The frost lit from its edges: inside the concept's cards the glass is lighter just under
     * the top line and more so above the bottom one, fading in about 2-3 pt (measured across
     * its cards against the same background).
     */
    private void glow(Canvas c, Path shape, RectF r, float a) {
        float h = r.height();
        if (h <= 0f) return;
        long key = Math.round(h * 4f) | ((long) Math.round(u * 64f) << 32);
        LinearGradient g = glows.get(key);
        if (g == null) {
            int n = 6;
            float tt = GLOW_TOP_TAU * u / h;
            float tb = GLOW_BOT_TAU * u / h;
            float[] at = new float[2 * n + 2];
            int[] col = new int[2 * n + 2];
            for (int i = 0; i <= n; i++) {
                float f = Math.min(0.49f, tt * i * 0.75f);
                at[i] = f;
                col[i] = white(GLOW_BASE + GLOW_TOP * (float) Math.exp(-f / tt));
            }
            for (int i = 0; i <= n; i++) {
                float f = Math.min(0.49f, tb * (n - i) * 0.75f);
                at[n + 1 + i] = Math.max(at[n] + 1e-4f * (i + 1), 1f - f);
                col[n + 1 + i] = white(GLOW_BASE + GLOW_BOT * (float) Math.exp(-f / tb));
            }
            g = new LinearGradient(0f, 0f, 0f, h, col, at, Shader.TileMode.CLAMP);
            glows.put(key, g);
        }
        matrix.setTranslate(0f, r.top);
        g.setLocalMatrix(matrix);
        fill.setShader(g);
        fill.setColor(0xFFFFFFFF);
        fill.setAlpha(Math.round(255 * clamp(a)));
        c.drawPath(shape, fill);
        fill.setShader(null);
    }

    private final HashMap<Long, LinearGradient> glows = new HashMap<>();

    private final Path sq = new Path();
    private final Path sqPart = new Path();
    private final RectF sqRect = new RectF();

    /** iOS's continuous corner (the curvature eases into the straight side): not an arc. */
    private Path squircle(float l, float t, float r, float b, float radius) {
        sqRect.set(l, t, r, b);
        return ContinuousCorners.path(sq, sqRect, radius);
    }

    private void addSquircle(Path to, float l, float t, float r, float b, float radius) {
        sqRect.set(l, t, r, b);
        to.addPath(ContinuousCorners.path(sqPart, sqRect, radius));
    }

    private void edges(Canvas c, RectF r, float radius, float a) {
        float px = 1f;
        float h = px / 2f;
        dark.setStrokeWidth(px);
        dark.setColor(argb(EDGE_DARK * a, 0, 0, 0));
        c.drawPath(squircle(r.left + h, r.top + h, r.right - h, r.bottom - h,
                Math.max(0f, radius - h)), dark);
        float in = EDGE_IN * u;
        float rr = Math.max(0f, radius - in);
        float y0 = r.top + in;
        float y1 = r.bottom - in;
        LinearGradient g = litShader(y1 - y0, rr);
        if (g == null) return;
        matrix.setTranslate(0f, y0);
        g.setLocalMatrix(matrix);
        lit.setShader(g);
        lit.setStrokeWidth(Math.max(1f, 0.42f * u));
        lit.setAlpha(Math.round(255 * clamp(a)));
        c.drawPath(squircle(r.left + in, y0, r.right - in, y1, rr), lit);
        lit.setShader(null);
    }

    /**
     * The light line's brightness down a card: full where the edge faces up, about 3/4 where it
     * faces down, none on the sides (measured around the concept's cards by the edge's angle).
     */
    private LinearGradient litShader(float h, float rr) {
        if (h <= 0f) return null;
        long key = ((long) Math.round(h * 4f) << 24) | Math.round(rr * 4f);
        LinearGradient g = litShaders.get(key);
        if (g != null) return g;
        float[] topAt = {0f, 0.076f, 0.293f, 0.617f, 0.70f};
        float[] topV = {1f, 0.88f, 0.46f, 0.02f, 0f};
        float[] botV = {0.77f, 0.36f, 0.15f, 0f, 0f};
        int n = topAt.length;
        int[] colors = new int[n * 2];
        float[] pos = new float[n * 2];
        float half = 0.5f;
        for (int i = 0; i < n; i++) {
            pos[i] = Math.min(half, topAt[i] * rr / h);
            colors[i] = white(EDGE_LIT * topV[i]);
            int j = n * 2 - 1 - i;
            pos[j] = Math.max(half, 1f - topAt[i] * rr / h);
            colors[j] = white(EDGE_LIT * botV[i]);
        }
        for (int i = 1; i < pos.length; i++) pos[i] = Math.max(pos[i], pos[i - 1]);
        g = new LinearGradient(0f, 0f, 0f, h, colors, pos, Shader.TileMode.CLAMP);
        litShaders.put(key, g);
        return g;
    }

    private void drawCard(Canvas c, Item it, float x, float y, float w, float a) {
        float h = hNow(it);
        rect.set(x, y, x + w, y + h);
        glass(c, rect, CARD_R * u, a, CARD_FILL);
        float is = ICON * u;
        float th = it.textH > 0f ? it.textH : h;
        float iy = y + (Math.min(th, h) - is) / 2f + 0.5f * u;
        int clipSave = c.save();
        c.clipRect(x, y, x + w, y + h);
        if (it.icon != null) {
            rect.set(x + ICON_X * u, iy, x + ICON_X * u + is, iy + is);
            bmp.setAlpha(Math.round(255 * a));
            c.drawBitmap(it.icon, null, rect, bmp);
            bmp.setAlpha(255);
        }
        int bn = 0;
        float ba = a;
        float bs = 1f;
        if (inStack && badgeN > 1) {
            bn = badgeN;
        } else if (!inStack) {
            long[] f = badgeFade.get(it.key);
            if (f != null) {
                float p = (SystemClock.uptimeMillis() - f[1]) / 200f;
                if (p >= 1f) {
                    badgeFade.remove(it.key);
                } else {
                    p = Math.max(0f, p);
                    bn = (int) f[0];
                    ba = a * (1f - p) * (1f - p);
                    bs = 1f - 0.4f * p;
                }
            }
        }
        if (bn > 1) {
            drawBadge(c, x + ICON_X * u + is - 1f * u, iy + 1f * u, bn, ba, bs);
        }
        if (iconsOnly) {
            c.restoreToCount(clipSave);
            return;
        }
        float tx = x + TEXT_X * u;
        float base = y + TITLE_BASE * u;
        title.setColor(white(a));
        c.drawText(it.titleShown != null ? it.titleShown : "", tx, base, title);
        String time = when(it.when);
        small.setColor(white(SECONDARY * a));
        small.getTextBounds(time, 0, time.length(), bounds);
        c.drawText(time, x + w - WHEN_RIGHT * u - bounds.right, base, small);
        if (it.body != null) {
            body.setColor(white(a));
            int save = c.save();
            c.translate(tx, y + BODY_BASE * u - it.body.getLineBaseline(0));
            it.body.draw(c);
            c.restoreToCount(save);
        }
        if (h > th + 1f && !it.acts.isEmpty()) {
            float open = clamp((h - th) / ((ACT_H + ACT_PAD) * u));
            drawActs(c, it, x, y + th, w, a * open * open);
        }
        c.restoreToCount(clipSave);
    }

    /** The stack's count: a white disc with a soft shadow and the number (99+ above 99). */
    private void drawBadge(Canvas c, float cx, float cy, int n, float a, float scale) {
        if (a <= 0.003f) return;
        if (badgeText == null) {
            badgeText = new Paint(Paint.ANTI_ALIAS_FLAG);
            badgeText.setTextAlign(Paint.Align.CENTER);
        }
        badgeText.setTypeface(Typeface.create(title.getTypeface(), Typeface.BOLD));
        badgeText.setTextSize(10.5f * u);
        String t = n > 99 ? "99+" : String.valueOf(n);
        float h = 15f * u;
        float w = Math.max(h, badgeText.measureText(t) + 7f * u);
        int save = c.save();
        c.scale(scale, scale, cx, cy);
        float l = cx - w / 2f;
        float tp = cy - h / 2f;
        fill.setShader(null);
        fill.setColor(argb(0.10f * a, 0, 0, 0));
        c.drawPath(squircle(l - 1.5f * u, tp + 0.5f * u, l + w + 1.5f * u, tp + h + 2.5f * u, (h + 3f * u) / 2f), fill);
        fill.setColor(argb(0.14f * a, 0, 0, 0));
        c.drawPath(squircle(l - 0.7f * u, tp + 0.8f * u, l + w + 0.7f * u, tp + h + 1.8f * u, (h + 1.4f * u) / 2f), fill);
        fill.setColor(white(a));
        c.drawPath(squircle(l, tp, l + w, tp + h, h / 2f), fill);
        badgeText.setColor(argb(a, 28, 28, 30));
        c.drawText(t, cx, cy - (badgeText.ascent() + badgeText.descent()) / 2f, badgeText);
        c.restoreToCount(save);
    }

    /** An opened notification's buttons: one row of glass capsules under its text. */
    private void drawActs(Canvas c, Item it, float x, float top, float w, float a) {
        int n = it.acts.size();
        float x0 = x + ACT_PAD * u;
        float bw = (w - 2f * ACT_PAD * u - (n - 1) * ACT_GAP * u) / n;
        float bh = ACT_H * u;
        for (int i = 0; i < n; i++) {
            float l = x0 + i * (bw + ACT_GAP * u);
            fill.setShader(null);
            fill.setColor(white(0.16f * a));
            c.drawPath(squircle(l, top, l + bw, top + bh, bh / 2f), fill);
            String t = ell(String.valueOf(it.acts.get(i).title), small, bw - 16f * u);
            small.setColor(white(a));
            small.getTextBounds(t, 0, t.length(), bounds);
            c.drawText(t, l + (bw - bounds.width()) / 2f - bounds.left,
                    top + bh / 2f - bounds.exactCenterY(), small);
        }
    }

    private boolean foldClearable(Row r) {
        if (r.stackItems == null) return false;
        for (Item o : r.stackItems) if (o.clearable && !gone.contains(o.key)) return true;
        return false;
    }

    /** Left edge of the "Show less" pill, as drawFold lays it out. */
    private float foldLessLeft(String less) {
        small.getTextBounds(less, 0, less.length(), bounds);
        return right - (bounds.width() + 28f * u);
    }

    /** The "Clear" of one opened stack: its cards that can be cleared, one by one. */
    private void clearStack(Row r) {
        if (r.stackItems == null) return;
        for (Item o : new ArrayList<>(r.stackItems)) {
            if (o.clearable && !gone.contains(o.key)) {
                gone.add(o.key);
                cancel(o.key);
            }
        }
        t = Math.max(t, END);
        laidOut = false;
        performHapticFeedback(android.view.HapticFeedbackConstants.CLOCK_TICK);
        invalidate();
    }

    /** Over an opened app stack: the app's name on the left, "Show less" and "Clear" on the right. */
    private void drawFold(Canvas c, Row r, float top, float a) {
        String pkg = r.item.pkg;
        String name = r.foldTitle != null ? r.foldTitle : labels.get(pkg);
        if (name == null) {
            name = label(pkg);
            if (name == null) name = pkg;
            labels.put(pkg, name);
        }
        float ph = FOLD_PILL_H * u;
        float cy = top + (r.h - ph) / 2f + ph / 2f - 2f * u;
        String less = Lang.t("Свернуть", "Show less");
        small.getTextBounds(less, 0, less.length(), bounds);
        float pw = bounds.width() + 28f * u;
        float pr = right;
        float pl = pr - pw;
        fill.setShader(null);
        fill.setColor(white(0.18f * a));
        c.drawPath(squircle(pl, cy - ph / 2f, pr, cy + ph / 2f, ph / 2f), fill);
        small.setColor(white(a));
        c.drawText(less, pl + 14f * u - bounds.left, cy - bounds.exactCenterY(), small);
        float cl = pl;
        if (foldClearable(r)) {
            String clr = Lang.t("Очистить", "Clear");
            small.getTextBounds(clr, 0, clr.length(), bounds);
            float cw2 = bounds.width() + 28f * u;
            float cr = pl - 8f * u;
            cl = cr - cw2;
            fill.setColor(white(0.18f * a));
            c.drawPath(squircle(cl, cy - ph / 2f, cr, cy + ph / 2f, ph / 2f), fill);
            small.setColor(white(a));
            c.drawText(clr, cl + 14f * u - bounds.left, cy - bounds.exactCenterY(), small);
            pl = cl;
        }
        String t = ell(name, title, pl - left - 16f * u);
        title.setColor(white(a));
        title.getTextBounds(t, 0, t.length(), bounds);
        c.drawText(t, left + 6f * u - bounds.left, cy - bounds.exactCenterY(), title);
    }

    /** A stack: the cards behind, smaller and lower, show only below the ones in front. */
    /** One lens of glass per stack: the cards behind, blurred and bent along the front card's edges. */
    private static final String LENS_SHADER = ""
            + "uniform shader content;\n"
            + "uniform float4 box;\n"
            + "uniform float rad;\n"
            + "uniform float lensH;\n"
            + "uniform float lensA;\n"
            + "half4 main(float2 p) {\n"
            + "    float2 c = (box.xy + box.zw) * 0.5;\n"
            + "    float2 hs = (box.zw - box.xy) * 0.5;\n"
            + "    float2 d = p - c;\n"
            + "    float2 q = abs(d) - (hs - float2(rad));\n"
            + "    float2 s = float2(d.x < 0.0 ? -1.0 : 1.0, d.y < 0.0 ? -1.0 : 1.0);\n"
            + "    float2 qo = max(q, float2(0.0));\n"
            + "    float e = rad - length(qo) - min(max(q.x, q.y), 0.0);\n"
            + "    float2 g;\n"
            + "    if (q.x > 0.0 || q.y > 0.0) g = normalize(qo) * s;\n"
            + "    else g = q.x > q.y ? float2(s.x, 0.0) : float2(0.0, s.y);\n"
            + "    float t = 1.0 - clamp(e / lensH, 0.0, 1.0);\n"
            + "    float k = lensA * (1.0 - sqrt(max(1.0 - t * t, 0.0)));\n"
            + "    return content.eval(p + g * k);\n"
            + "}\n";
    private final ArrayList<RenderNode> lensNodes = new ArrayList<>();
    private int lensUsed;
    private RuntimeShader lensShader;
    private long lensKey;
    private RenderEffect lensEffect;

    /**
     * The glass of a stack's front card shows the cards behind it (their glass and icons) as
     * iOS's does, blurred and bent at the edges: with the system's blur there is no wallpaper
     * behind to refract, so the glass works on the notifications' own elements.
     */
    private void seeThrough(Canvas c, Row r, float x0, float top, float bottom0, float a, int behind) {
        // Appears 100 ms into the opening (fading in over 140 ms).
        a *= clamp((t - 100f) / 140f);
        if (Build.VERSION.SDK_INT < 33 || !c.isHardwareAccelerated() || a <= 0.01f) return;
        try {
            float m = 24f * u;
            float fh = bottom0 - top;
            int nw = Math.round(cw + 2f * m);
            int nh = Math.round(fh + STACK_DY[behind - 1] * u + 2f * m);
            if (lensShader == null) lensShader = new RuntimeShader(LENS_SHADER);
            long key = ((long) nw << 40) ^ ((long) nh << 20) ^ Math.round(u * 100f) ^ ((long) Math.round(fh * 4f) << 8);
            if (lensEffect == null || key != lensKey) {
                lensKey = key;
                lensShader.setFloatUniform("box", m, m, m + cw, m + fh);
                lensShader.setFloatUniform("rad", CARD_R * u);
                lensShader.setFloatUniform("lensH", 10f * u);
                lensShader.setFloatUniform("lensA", 4f * u);
                lensEffect = RenderEffect.createChainEffect(
                        RenderEffect.createRuntimeShaderEffect(lensShader, "content"),
                        RenderEffect.createBlurEffect(4f * u, 4f * u, Shader.TileMode.DECAL));
            }
            while (lensNodes.size() <= lensUsed) lensNodes.add(new RenderNode("ncLens"));
            RenderNode node = lensNodes.get(lensUsed++);
            node.setPosition(0, 0, nw, nh);
            node.setRenderEffect(lensEffect);
            node.setAlpha(0.7f * clamp(a));
            android.graphics.RecordingCanvas rc = node.beginRecording(nw, nh);
            try {
                // The front card's rectangle sits at (m, m); the cards behind where they are.
                // The cards behind where they really are: swiped, the front card slides over
                // them and its glass shows them move (2.71 froze the picture to the card).
                rc.translate(m - x0, m - top);
                float cx = left + cw / 2f;
                iconsOnly = true;
                for (int k = behind; k >= 1; k--) {
                    Item it = r.stackItems.get(k);
                    float s = STACK_SCALE[k - 1];
                    float bk = bottom0 + STACK_DY[k - 1] * u;
                    int save = rc.save();
                    rc.scale(s, s, cx, bk);
                    drawCard(rc, it, left, bk - it.h, cw, 1f);
                    rc.restoreToCount(save);
                }
            } finally {
                iconsOnly = false;
                node.endRecording();
            }
            int save = c.save();
            clip.reset();
            addSquircle(clip, x0, top, x0 + cw, bottom0, CARD_R * u);
            c.clipPath(clip);
            c.translate(x0 - m, top - m);
            c.drawRenderNode(node);
            c.restoreToCount(save);
        } catch (Throwable th) {
            XLog.e("stack glass", th);
        }
    }

    private RuntimeShader moveLensShader;
    private RenderEffect moveLensEffect;
    private long moveLensKey;

    /**
     * 2.98: while a stack opens, the cards sliding out from under card row {@code i} are seen
     * through its glass as in the closed stack: blurred, bent along its edges, icons and glass
     * without text. Drawn before the card itself, clipped to its shape.
     */
    private void lensOver(Canvas c, int i, float y, float sc, float a) {
        if (Build.VERSION.SDK_INT < 33 || !c.isHardwareAccelerated() || a <= 0.01f) return;
        Row front = rows.get(i);
        if (front.item == null) return;
        float h = hNow(front.item);
        float bottom = y + h;
        int last = i;
        for (int j = i + 1; j < rows.size(); j++) {
            Row b = rows.get(j);
            if (b.type != R_CARD || b.item == null) break;
            float[] mb = moving.get(b.key);
            float yb = mb != null ? mb[0] : b.y;
            if (yb >= bottom - 0.5f || Math.abs(yb - b.y) <= 0.5f) break;
            last = j;
        }
        if (last == i) return;
        try {
            float cx = left + cw / 2f;
            float x0 = left + offset(front.item);
            // the card's own shape, with its spring scale about its bottom middle
            float l = cx + (x0 - cx) * sc;
            float rr = cx + (x0 + cw - cx) * sc;
            float tp = bottom - h * sc;
            float fw = rr - l;
            float fh = bottom - tp;
            float m = 24f * u;
            int nw = Math.round(fw + 2f * m);
            int nh = Math.round(fh + 2f * m);
            if (nw <= 0 || nh <= 0) return;
            if (moveLensShader == null) moveLensShader = new RuntimeShader(LENS_SHADER);
            long key = ((long) nw << 40) ^ ((long) nh << 20) ^ Math.round(u * 100f);
            if (moveLensEffect == null || key != moveLensKey) {
                moveLensKey = key;
                moveLensShader.setFloatUniform("box", m, m, m + fw, m + fh);
                moveLensShader.setFloatUniform("rad", CARD_R * u * sc);
                moveLensShader.setFloatUniform("lensH", 10f * u);
                moveLensShader.setFloatUniform("lensA", 4f * u);
                moveLensEffect = RenderEffect.createChainEffect(
                        RenderEffect.createRuntimeShaderEffect(moveLensShader, "content"),
                        RenderEffect.createBlurEffect(4f * u, 4f * u, Shader.TileMode.DECAL));
            }
            while (lensNodes.size() <= lensUsed) lensNodes.add(new RenderNode("ncLens"));
            RenderNode node = lensNodes.get(lensUsed++);
            node.setPosition(0, 0, nw, nh);
            node.setRenderEffect(moveLensEffect);
            node.setAlpha(0.7f * clamp(a));
            android.graphics.RecordingCanvas rc = node.beginRecording(nw, nh);
            try {
                rc.translate(m - l, m - tp);
                iconsOnly = true;
                // the farthest first, so the nearer ones lie over them
                for (int j = last; j > i; j--) {
                    Row b = rows.get(j);
                    float[] mb = moving.get(b.key);
                    float yb = mb != null ? mb[0] : b.y;
                    float[] g = grow.get(b.key);
                    float sb = g != null ? g[2] : 1f;
                    int save = rc.save();
                    if (Math.abs(sb - 1f) > 0.001f) rc.scale(sb, sb, cx, yb + hNow(b.item));
                    drawCard(rc, b.item, left + offset(b.item), yb, cw, 1f);
                    rc.restoreToCount(save);
                }
            } finally {
                iconsOnly = false;
                node.endRecording();
            }
            int save = c.save();
            c.clipPath(squircle(l, tp, rr, bottom, CARD_R * u * sc));
            c.translate(l - m, tp - m);
            c.drawRenderNode(node);
            c.restoreToCount(save);
        } catch (Throwable th) {
            XLog.e("stack glass moving", th);
        }
    }

    private void drawStack(Canvas c, Row r, float top, float a) {
        inStack = true;
        try {
            drawStack0(c, r, top, a);
        } finally {
            inStack = false;
        }
    }

    private void drawStack0(Canvas c, Row r, float top, float a) {
        Item first = r.item;
        int behind = Math.min(3, r.stackItems.size() - 1);
        float x0 = left + offset(first);
        float bottom0 = top + first.h;
        float cx = left + cw / 2f;
        stackedAt.put(first.key, top);
        // The front card was swiped away: the next one comes forward, the others close up.
        float pr = 1f;
        {
            String[] pv = stackPrev.get(r.key);
            String second = behind >= 1 ? r.stackItems.get(1).key : null;
            if (pv != null && t >= END && !pv[0].equals(first.key) && first.key.equals(pv[1])) {
                stackPromo.put(r.key, SystemClock.uptimeMillis());
            }
            stackPrev.put(r.key, new String[]{first.key, second});
            Long at = stackPromo.get(r.key);
            if (at != null) {
                float q = (SystemClock.uptimeMillis() - at) / 340f;
                if (q >= 1f) {
                    stackPromo.remove(r.key);
                } else {
                    pr = EASE.getInterpolation(Math.max(0f, q));
                    postInvalidateOnAnimation();
                }
            }
        }
        for (int k = behind; k >= 1; k--) {
            Item it = r.stackItems.get(k);
            float s = STACK_SCALE[k - 1];
            float bk = bottom0 + STACK_DY[k - 1] * u;
            if (pr < 1f) {
                int ok = Math.min(3, k + 1);
                s = STACK_SCALE[ok - 1] + (s - STACK_SCALE[ok - 1]) * pr;
                bk = bottom0 + (STACK_DY[ok - 1] + (STACK_DY[k - 1] - STACK_DY[ok - 1]) * pr) * u;
            }
            stackedAt.put(it.key, bk - it.h);
            stackedScale.put(it.key, s);
            int save = c.save();
            clip.reset();
            addSquircle(clip, x0, top, x0 + cw, bottom0, CARD_R * u);
            for (int j = 1; j < k; j++) {
                Item f = r.stackItems.get(j);
                float sj = STACK_SCALE[j - 1];
                float bj = bottom0 + STACK_DY[j - 1] * u;
                float wj = cw * sj;
                addSquircle(clip, cx - wj / 2f, bj - f.h * sj, cx + wj / 2f, bj, CARD_R * u * sj);
            }
            c.clipOutPath(clip);
            c.scale(s, s, cx, bk);
            drawCard(c, it, left, bk - it.h, cw, a);
            c.restoreToCount(save);
        }
        if (behind >= 1) seeThrough(c, r, x0, top, bottom0, a, behind);
        badgeN = r.stackItems.size();
        int fs = c.save();
        try {
            if (pr < 1f) {
                float dy = STACK_DY[0] * u * (1f - pr);
                float sc = 1f + (STACK_SCALE[0] - 1f) * (1f - pr);
                c.translate(0f, dy);
                c.scale(sc, sc, cx, bottom0);
            }
            drawCard(c, first, x0, top, cw, a);
        } finally {
            c.restoreToCount(fs);
            badgeN = 0;
        }
    }

    private void drawMedia(Canvas c, float y, float a, long now) {
        mediaDrawn = true;
        float x = left;
        float w = cw;
        rect.set(x, y, x + w, y + MEDIA_H * u);
        glass(c, rect, MEDIA_R * u, a, MEDIA_FILL);
        Bitmap art = Media.art();
        float as = ART * u;
        rect.set(x + ART_X * u, y + ART_Y * u, x + ART_X * u + as, y + ART_Y * u + as);
        if (art != null && !art.isRecycled()) {
            if (art != artFor || artShader == null) {
                artFor = art;
                artShader = new BitmapShader(art, Shader.TileMode.CLAMP, Shader.TileMode.CLAMP);
            }
            float sc = Math.max(as / art.getWidth(), as / art.getHeight());
            matrix.setScale(sc, sc);
            matrix.postTranslate(rect.left + (as - art.getWidth() * sc) / 2f,
                    rect.top + (as - art.getHeight() * sc) / 2f);
            artShader.setLocalMatrix(matrix);
            fill.setShader(artShader);
            fill.setColor(argb(a, 255, 255, 255));
            c.drawPath(squircle(rect.left, rect.top, rect.right, rect.bottom, ART_R * u), fill);
            fill.setShader(null);
        } else {
            fill.setShader(null);
            fill.setColor(white(0.18f * a));
            c.drawPath(squircle(rect.left, rect.top, rect.right, rect.bottom, ART_R * u), fill);
            Glyphs.drawInkFit(c, "music.note", rect.centerX(), rect.centerY(), 22f * u,
                    26f * u, white(0.7f * a));
        }
        float tx = x + SONG_X * u;
        float tw = w - SONG_X * u - 50f * u;
        song.setColor(white(a));
        String t = ell(Media.title(), song, tw);
        song.getTextBounds(t, 0, t.length(), bounds);
        c.drawText(t, tx - bounds.left, y + SONG_BASE * u, song);
        artist.setColor(white(0.62f * a));
        String ar = ell(Media.artist(), artist, tw);
        artist.getTextBounds(ar, 0, ar.length(), bounds);
        c.drawText(ar, tx - bounds.left, y + ARTIST_BASE * u, artist);
        if (Media.playing()) wave(c, x + w - WAVE_RIGHT * u, y + WAVE_Y * u, a, now);
        // 2.61: the pressed buttons and the scan ease in and out
        float dtl = lookAt == 0L ? 0f : Math.min(50f, now - lookAt);
        lookAt = now;
        pressBack = approach(pressBack, skipDown == -1 ? 1f : 0f, dtl, skipDown == -1 ? 45f : 140f);
        pressFwd = approach(pressFwd, skipDown == 1 ? 1f : 0f, dtl, skipDown == 1 ? 45f : 140f);
        scanLook = approach(scanLook, (seeking || scrubbing) ? 1f : 0f, dtl, (seeking || scrubbing) ? 90f : 220f);
        if (seeking || scrubbing || (pressBack > 0f && pressBack < 1f) || (pressFwd > 0f && pressFwd < 1f)
                || (scanLook > 0f && scanLook < 1f)) {
            postInvalidateOnAnimation();
        }
        long dur = Media.duration();
        long pos = shownPos(dur);
        float bx0 = x + BAR_L * u;
        float bx1 = x + w - BAR_R * u;
        float by = y + BAR_Y * u;
        // Scanning, the bar grows thicker and brighter.
        float bh = BAR_H * u * (1f + 0.45f * scanLook);
        fill.setColor(white((0.25f + 0.07f * scanLook) * a));
        c.drawRoundRect(bx0, by - bh / 2f, bx1, by + bh / 2f, bh / 2f, bh / 2f, fill);
        if (dur > 0) {
            float px = bx0 + (bx1 - bx0) * pos / (float) dur;
            int save = c.save();
            c.clipRect(bx0, by - bh, px, by + bh);
            fill.setColor(white((0.85f + 0.15f * scanLook) * a));
            c.drawRoundRect(bx0, by - bh / 2f, bx1, by + bh / 2f, bh / 2f, bh / 2f, fill);
            c.restoreToCount(save);
        }
        clockP.setColor(white((0.62f + 0.3f * scanLook) * a));
        String l = dur > 0 ? clock(pos) : "--:--";
        String rr = dur > 0 ? "-" + clock(dur - pos) : "--:--";
        clockP.getTextBounds("0123456789", 0, 10, bounds);
        float cb = y + CLOCK_Y * u - bounds.top / 2f;
        clockP.getTextBounds(l, 0, l.length(), bounds);
        c.drawText(l, x + CLOCK_L * u - bounds.left, cb, clockP);
        clockP.getTextBounds(rr, 0, rr.length(), bounds);
        c.drawText(rr, x + w - CLOCK_R * u - bounds.right, cb, clockP);
        float cy = y + CONTROLS_Y * u;
        float mid = x + w / 2f;
        int col = white(a);
        boolean liked = liked();
        heart(c, x + STAR_X * u, cy, 11.2f * u, col, liked);
        skipButton(c, "backward", mid - SKIP_DX * u, cy, pressBack, -1, a, now);
        if (Media.playing()) {
            Glyphs.drawInkFit(c, "pause", mid, cy, 22.3f * u, 30.1f * u, col);
        } else {
            Glyphs.drawInkFit(c, "play", mid, cy, 26f * u, 30.1f * u, col);
        }
        skipButton(c, "forward", mid + SKIP_DX * u, cy, pressFwd, 1, a, now);
        Glyphs.drawInkFit(c, "airplay.audio", x + w - AIRPLAY_R * u, cy, 21f * u, 20.6f * u,
                col);
    }

    /** The playing waveform: six bars that breathe, in the art's colour (2.61). */
    private void wave(Canvas c, float cx, float cy, float a, long now) {
        float pitch = 3.2f * u;
        float bw = 2.0f * u;
        float x0 = cx - (pitch * 5f + bw) / 2f;
        fill.setShader(null);
        fill.setColor(withAlpha(waveColor(now), a));
        // While scanning through the track the bars move twice as fast.
        double s = now / 1000.0 * (seeking ? 2.0 : 1.0);
        for (int i = 0; i < WAVE.length; i++) {
            double k = 0.78 + 0.27 * Math.sin(s * (7.1 + i * 1.3) + i * 1.9);
            float h = Math.max(bw, (float) (WAVE[i] * k) * u);
            float bx = x0 + i * pitch;
            rect.set(bx, cy - h / 2f, bx + bw, cy + h / 2f);
            c.drawRoundRect(rect, bw / 2f, bw / 2f, fill);
        }
    }

    // ---- 2.61: the waveform takes the art's colour

    /** The concept's pale mint, for no art (or an art without any colour to speak of). */
    private static final int WAVE_PLAIN = 0xFFDAFFF4;
    /** A new track's colour comes in over 450 ms. */
    private static final float TINT_MS = 450f;
    private Bitmap tintArt;
    private boolean tintSet;
    private int tintFrom = WAVE_PLAIN;
    private int tintTo = WAVE_PLAIN;
    private long tintAt;

    private int waveColor(long now) {
        Bitmap art = Media.art();
        if (art != null && art.isRecycled()) art = null;
        if (art != tintArt || !tintSet) {
            int to = art != null ? artTint(art) : WAVE_PLAIN;
            if (!tintSet) {
                // the first art this view sees: no fade from the default
                tintFrom = to;
            } else {
                tintFrom = mix(tintFrom, tintTo, smooth((now - tintAt) / TINT_MS));
            }
            tintTo = to;
            tintAt = now;
            tintArt = art;
            tintSet = true;
        }
        float k = smooth((now - tintAt) / TINT_MS);
        if (k < 1f) postInvalidateOnAnimation();
        return mix(tintFrom, tintTo, k);
    }

    private static int mix(int c0, int c1, float k) {
        if (k <= 0f) return c0;
        if (k >= 1f) return c1;
        int r = Math.round(((c0 >> 16) & 255) + (((c1 >> 16) & 255) - ((c0 >> 16) & 255)) * k);
        int g = Math.round(((c0 >> 8) & 255) + (((c1 >> 8) & 255) - ((c0 >> 8) & 255)) * k);
        int b = Math.round((c0 & 255) + ((c1 & 255) - (c0 & 255)) * k);
        return 0xFF000000 | (r << 16) | (g << 8) | b;
    }

    /**
     * The art's own colour, as iOS tints the playing waveform: the hue that is both vivid and
     * common (24x24 samples weighted by saturation squared times brightness, in 10 degree bins
     * with their neighbours), its average colour, then lifted to read on the dark glass
     * (brightness at least 0.92, saturation at most 0.8, and a relative luminance of 0.28 at
     * least). An art in black, white and greys gives a light grey of its own tone.
     */
    static int artTint(Bitmap art) {
        try {
            Bitmap src = art;
            if (src.getConfig() == Bitmap.Config.HARDWARE) {
                src = src.copy(Bitmap.Config.ARGB_8888, false);
                if (src == null) return WAVE_PLAIN;
            }
            final int n = 24;
            Bitmap s = Bitmap.createScaledBitmap(src, n, n, true);
            int[] px = new int[n * n];
            s.getPixels(px, 0, n, 0, 0, n, n);
            if (s != src) s.recycle();
            if (src != art) src.recycle();
            float[] hsv = new float[3];
            float[] w = new float[36];
            float[] rs = new float[36];
            float[] gs = new float[36];
            float[] bs = new float[36];
            float all = 0f;
            float lr = 0f;
            float lg = 0f;
            float lb = 0f;
            for (int c : px) {
                if ((c >>> 24) < 128) continue;
                int r = (c >> 16) & 255;
                int g = (c >> 8) & 255;
                int b = c & 255;
                android.graphics.Color.RGBToHSV(r, g, b, hsv);
                all += 1f;
                float lw = 0.2f + hsv[2];
                lr += r * lw;
                lg += g * lw;
                lb += b * lw;
                if (hsv[2] < 0.16f || hsv[1] < 0.14f) continue;
                float k = hsv[1] * hsv[1] * hsv[2];
                int bin = Math.min(35, (int) (hsv[0] / 10f));
                w[bin] += k;
                rs[bin] += r * k;
                gs[bin] += g * k;
                bs[bin] += b * k;
            }
            if (all < 1f) return WAVE_PLAIN;
            int best = -1;
            float bestW = 0f;
            for (int i = 0; i < 36; i++) {
                float sw = w[i] + 0.5f * (w[(i + 35) % 36] + w[(i + 1) % 36]);
                if (sw > bestW) {
                    bestW = sw;
                    best = i;
                }
            }
            float[] out = new float[3];
            if (best < 0 || bestW < 0.02f * all) {
                // no colour to speak of: a light grey with the art's own tint, barely
                float lw = 0f;
                for (int c : px) lw += 0.2f + (((c >> 16) & 255) + ((c >> 8) & 255) + (c & 255)) / 765f;
                android.graphics.Color.RGBToHSV(Math.round(lr / lw), Math.round(lg / lw),
                        Math.round(lb / lw), out);
                out[1] = Math.min(out[1], 0.12f);
                out[2] = 0.93f;
                return android.graphics.Color.HSVToColor(out);
            }
            float tw = 0f;
            float tr = 0f;
            float tg = 0f;
            float tb = 0f;
            for (int d = -1; d <= 1; d++) {
                int i = (best + d + 36) % 36;
                float f = d == 0 ? 1f : 0.5f;
                tw += w[i] * f;
                tr += rs[i] * f;
                tg += gs[i] * f;
                tb += bs[i] * f;
            }
            android.graphics.Color.RGBToHSV(Math.round(tr / tw), Math.round(tg / tw),
                    Math.round(tb / tw), out);
            out[1] = Math.min(out[1], 0.8f);
            out[2] = Math.max(out[2], 0.92f);
            // Blues and purples are dark even at full brightness: give up some saturation
            // until the colour is light enough to read on the dark glass.
            for (int i = 0; i < 14 && luma(android.graphics.Color.HSVToColor(out)) < 0.28f; i++) {
                out[1] *= 0.88f;
            }
            return android.graphics.Color.HSVToColor(out);
        } catch (Throwable t) {
            return WAVE_PLAIN;
        }
    }

    /** Relative luminance (sRGB) of an opaque colour, 0..1. */
    private static float luma(int c) {
        return (0.2126f * lin((c >> 16) & 255) + 0.7152f * lin((c >> 8) & 255)
                + 0.0722f * lin(c & 255));
    }

    private static float lin(int v) {
        float x = v / 255f;
        return x <= 0.04045f ? x / 12.92f : (float) Math.pow((x + 0.055f) / 1.055f, 2.4f);
    }

    /** A heart, filled when liked, an outline when not (when SF Symbols are missing). */
    private void heart(Canvas c, float cx, float cy, float r, int color, boolean filled) {
        // SF Symbols' heart: two lobes meeting in a soft point, 2r wide, about 1.8r tall.
        float sw = 1.75f * u;
        float k = filled ? r : r - sw / 2f;
        float top = cy - 0.78f * k;
        float bot = cy + 0.92f * k;
        clip.reset();
        clip.moveTo(cx, top + 0.22f * k);
        clip.cubicTo(cx - 0.18f * k, top - 0.08f * k, cx - 0.62f * k, top - 0.12f * k,
                cx - 0.86f * k, top + 0.12f * k);
        clip.cubicTo(cx - 1.10f * k, top + 0.36f * k, cx - 1.08f * k, cy + 0.10f * k,
                cx - 0.80f * k, cy + 0.40f * k);
        clip.cubicTo(cx - 0.55f * k, cy + 0.66f * k, cx - 0.18f * k, bot - 0.10f * k,
                cx, bot);
        clip.cubicTo(cx + 0.18f * k, bot - 0.10f * k, cx + 0.55f * k, cy + 0.66f * k,
                cx + 0.80f * k, cy + 0.40f * k);
        clip.cubicTo(cx + 1.08f * k, cy + 0.10f * k, cx + 1.10f * k, top + 0.36f * k,
                cx + 0.86f * k, top + 0.12f * k);
        clip.cubicTo(cx + 0.62f * k, top - 0.12f * k, cx + 0.18f * k, top - 0.08f * k,
                cx, top + 0.22f * k);
        clip.close();
        if (filled) {
            fill.setShader(null);
            fill.setColor(color);
            c.drawPath(clip, fill);
        } else {
            line.setColor(color);
            line.setStrokeWidth(sw);
            line.setStrokeJoin(Paint.Join.ROUND);
            c.drawPath(clip, line);
        }
    }

    // ---- the like button (the player's left button)

    /** Our own idea of the state just after a tap, until the app says (3 s at most). */
    private static Boolean likeShown;
    private static long likeAt;

    private static PlaybackState.CustomAction likeAction(MediaController mc) {
        PlaybackState ps = mc != null ? mc.getPlaybackState() : null;
        if (ps == null || ps.getCustomActions() == null) return null;
        PlaybackState.CustomAction best = null;
        for (PlaybackState.CustomAction a : ps.getCustomActions()) {
            String k = (a.getAction() + " " + a.getName()).toLowerCase(Locale.ROOT);
            if (k.contains("dislike") || k.contains("thumbs_down") || k.contains("thumb_down")
                    || k.contains("thumbs down")) {
                continue;
            }
            if (k.contains("like") || k.contains("heart") || k.contains("favo")
                    || k.contains("love") || k.contains("thumb") || k.contains("collection")
                    || k.contains("library") || k.contains("saved") || k.contains("лайк")
                    || k.contains("нрав") || k.contains("избран")) {
                best = a;
                break;
            }
        }
        return best;
    }

    private static boolean actionSaysLiked(PlaybackState.CustomAction a) {
        String k = (a.getAction() + " " + a.getName()).toLowerCase(Locale.ROOT);
        return k.contains("remove") || k.contains("unlike") || k.contains("unfav")
                || k.contains("liked") || k.contains("saved") || k.contains("удал")
                || k.contains("убрать") || k.contains("_on") || k.endsWith(" on")
                || k.contains("filled") || k.contains("active");
    }

    /** Liked now: the app's rating if it has one, else what its like action says. */
    private static boolean liked() {
        if (likeShown != null && SystemClock.uptimeMillis() - likeAt < 3000) {
            return likeShown;
        }
        likeShown = null;
        try {
            MediaController mc = Media.controller();
            if (mc == null) return false;
            MediaMetadata md = mc.getMetadata();
            Rating r = md != null ? md.getRating(MediaMetadata.METADATA_KEY_USER_RATING) : null;
            if (r != null && r.isRated()) {
                if (r.getRatingStyle() == Rating.RATING_HEART) return r.hasHeart();
                if (r.getRatingStyle() == Rating.RATING_THUMB_UP_DOWN) return r.isThumbUp();
            }
            PlaybackState.CustomAction a = likeAction(mc);
            return a != null && actionSaysLiked(a);
        } catch (Throwable t) {
            return false;
        }
    }

    private void like() {
        try {
            MediaController mc = Media.controller();
            if (mc == null) return;
            boolean now = liked();
            PlaybackState.CustomAction a = likeAction(mc);
            int style = mc.getRatingType();
            if (a != null) {
                mc.getTransportControls().sendCustomAction(a, null);
            } else if (style == Rating.RATING_HEART) {
                mc.getTransportControls().setRating(Rating.newHeartRating(!now));
            } else if (style == Rating.RATING_THUMB_UP_DOWN) {
                mc.getTransportControls().setRating(now ? Rating.newUnratedRating(style)
                        : Rating.newThumbRating(true));
            } else {
                // No like for this app: try a heart rating all the same.
                mc.getTransportControls().setRating(Rating.newHeartRating(!now));
            }
            likeShown = !now;
            likeAt = SystemClock.uptimeMillis();
            performHapticFeedback(android.view.HapticFeedbackConstants.CONTEXT_CLICK);
        } catch (Throwable t) {
            say("notification center: like", t);
        }
    }

    private void star(Canvas c, float cx, float cy, float r, int color) {
        clip.reset();
        for (int i = 0; i < 10; i++) {
            double a = -Math.PI / 2 + i * Math.PI / 5;
            float rr = i % 2 == 0 ? r : r * 0.45f;
            float px = cx + (float) Math.cos(a) * rr;
            float py = cy + (float) Math.sin(a) * rr;
            if (i == 0) clip.moveTo(px, py);
            else clip.lineTo(px, py);
        }
        clip.close();
        fill.setShader(null);
        fill.setColor(color);
        fill.setPathEffect(new android.graphics.CornerPathEffect(r * 0.18f));
        c.drawPath(clip, fill);
        fill.setPathEffect(null);
    }

    private static String clock(long ms) {
        long s = ms / 1000L;
        return (s / 60L) + ":" + (s % 60L < 10 ? "0" : "") + (s % 60L);
    }

    private static String ell(String s, TextPaint p, float w) {
        if (s == null) return "";
        return TextUtils.ellipsize(s, p, Math.max(10f, w), TextUtils.TruncateAt.END).toString();
    }

    private static int argb(float a, int r, int g, int b) {
        int al = Math.max(0, Math.min(255, Math.round(a * 255f)));
        return (al << 24) | (r << 16) | (g << 8) | b;
    }

    private static int white(float a) {
        return argb(a, 255, 255, 255);
    }

    private static int withAlpha(int c, float a) {
        return (c & 0xFFFFFF) | (Math.max(0, Math.min(255, Math.round(a * 255f))) << 24);
    }

    // ---- touch

    private static final int M_NONE = 0;
    private static final int M_SCROLL = 1;
    private static final int M_SWIPE = 2;
    private static final int M_IGNORE = 3;
    /** Dragging the Priority | Recent capsule. */
    private static final int M_TAB = 4;
    /** 2.74: a swipe toward Control Center, handed to One UI's panel switch (it slides there). */
    private static final int M_PAGE = 5;
    /** 2.89: dragging the player's progress bar (the seek of Control Center's player). */
    private static final int M_BAR = 6;
    /** 3.06: the gesture did its job (closed the shade): the rest of it is ignored, no tap. */
    private static final int M_DONE = 7;
    /** 3.07: pulling the bar at the bottom up (it closes the shade past HOME_COMMIT). */
    private static final int M_HOME = 8;
    /** 3.09: pulling a stack open with the finger. */
    private static final int M_PULL = 9;
    private boolean barDown;
    private boolean scrubbing;
    private float barFrac;
    private float tabFrom;
    /** 2.77: the swipe is ours: the panel follows the finger, then Control Center is switched on. */
    private boolean pageDrag;
    private float pageTx;
    private void setPageTx(float v) {
        pageTx = v;
        invalidate();
    }
    private boolean pageBusy;
    private float pageOff;
    private float downRawX;
    private ValueAnimator pageAnim;

    @Override
    public boolean onTouchEvent(MotionEvent ev) {
        if (!shown) return false;
        if (velocity == null) velocity = VelocityTracker.obtain();
        velocity.addMovement(ev);
        if (FoldPrefs.swipe) {
            // 3.09 Fold: the column's touches; a switch in progress owns the rest of the gesture
            NcLayout.touch(this, ev);
            if (NcFollow.touch(this, ev)) return true;
        }
        float x = ev.getX();
        float y = ev.getY();
        switch (ev.getActionMasked()) {
            case MotionEvent.ACTION_DOWN:
                if (pageBusy) return true;
                downCaught = !scroller.isFinished() || (bandAnim != null && bandAnim.isRunning());
                scroller.forceFinished(true);
                if (bandAnim != null) bandAnim.cancel();
                downX = x;
                downRawX = ev.getRawX();
                downY = y;
                lastY = y;
                mode = M_NONE;
                downRow = rowAt(y + scrollY);
                dragKey = null;
                longFired = false;
                if (longPress == null) {
                    longPress = new Runnable() {
                        @Override
                        public void run() {
                            if (mode != M_NONE || downRow == null || downRow.type != R_CARD) return;
                            String k = downRow.item.key;
                            if (!expanded.remove(k)) expanded.add(k);
                            longFired = true;
                            laidOut = false;
                            performHapticFeedback(android.view.HapticFeedbackConstants.LONG_PRESS);
                            invalidate();
                        }
                    };
                }
                removeCallbacks(longPress);
                if (downRow != null && downRow.type == R_CARD) {
                    postDelayed(longPress, android.view.ViewConfiguration.getLongPressTimeout());
                }
                swipeBase = 0f;
                if (downRow != null && downRow.item != null
                        && (downRow.type == R_CARD || downRow.type == R_STACK)) {
                    // 3.04: interruptible: a card still springing back stops under the finger
                    ValueAnimator back = settling.remove(downRow.item.key);
                    if (back != null) {
                        back.cancel();
                        Float at = swipe.get(downRow.item.key);
                        swipeBase = at != null ? at : 0f;
                    }
                }
                startPress(x, y);
                pressSkip(x, y);
                barDown = barAt(x, y);
                homeDown = homeAt(y);
                downEmpty = emptyAt(y);
                if (homeAnim != null) homeAnim.cancel();
                // 3.09: a sheet springing back can be caught and pulled on from where it is
                closeBase = 0f;
                if (closeAnim != null && closeAnim.isRunning() && !closeOut) {
                    closeAnim.cancel();
                    closeBase = closeLift;
                    homeDown = true;
                    // caught = held (a release anywhere decides again, it never stays half up)
                    mode = M_HOME;
                    if (longPress != null) removeCallbacks(longPress);
                    releaseSkip();
                    requestDisallow(true);
                }
                if (maxScroll > 0f) requestDisallow(true);
                return true;
            case MotionEvent.ACTION_MOVE: {
                HiFps.on(this); // 3.09: following the finger at the screen's top rate
                float dx = x - downX;
                float dy = y - downY;
                pressFx = x;
                pressFy = y;
                if (pageBusy) return true;
                if (mode == M_DONE) return true;
                if (mode == M_PAGE) {
                    movePage(ev);
                    return true;
                }
                // Scanning: the finger may wander, the button holds until it lets go.
                if (seeking) return true;
                if (mode == M_BAR) {
                    moveBar(x);
                    return true;
                }
                if (homeDown && mode == M_NONE && dy < -slop && -dy >= Math.abs(dx)) {
                    // 3.07: up from the bar at the bottom (wins over the cards under it)
                    mode = M_HOME;
                    if (longPress != null) removeCallbacks(longPress);
                    releaseSkip();
                    requestDisallow(true);
                }
                if (mode == M_PULL) {
                    float raw = (y - pullY0) / Math.max(1f, pullD);
                    pullF = raw <= 1f ? Math.max(0f, raw) : 1f + rubberBand(raw - 1f, 0.15f);
                    invalidate();
                    HiFps.on(this);
                    return true;
                }
                if (mode == M_HOME) {
                    // 3.09: the sheet follows the finger 1:1 (down past where it rests it gives like rubber)
                    float lift = closeBase - dy;
                    setCloseLift(lift >= 0f ? lift : -rubberBand(-lift, 40f * u));
                    HiFps.on(this);
                    return true;
                }
                if (barDown && mode == M_NONE && Math.abs(dx) > slop
                        && Math.abs(dx) > Math.abs(dy)) {
                    if (beginBar()) {
                        moveBar(x);
                        return true;
                    }
                    barDown = false;
                }
                if (skipDown != 0 && (Math.abs(dx) > slop || Math.abs(dy) > slop)) {
                    releaseSkip();
                }
                if (mode == M_NONE && downRow != null && downRow.type == R_SEG
                        && Math.abs(dx) > slop && Math.abs(dx) > Math.abs(dy)
                        && downX >= left + SEG_X * u && downX <= right - SEG_END * u) {
                    // Hold the capsule and slide it between Priority and Recent.
                    mode = M_TAB;
                    if (tabAnim != null) tabAnim.cancel();
                    tabFrom = tabPos;
                    requestDisallow(true);
                }
                if (longPress != null && (Math.abs(dx) > slop || Math.abs(dy) > slop)) {
                    removeCallbacks(longPress);
                }
                if (mode == M_TAB) {
                    float raw = tabFrom + dx / segSpan();
                    // 3.04: past either end the pill gives like rubber (it used to stop dead)
                    tabPos = raw < 0f ? rubberBand(raw, 0.15f)
                            : raw > 1f ? 1f + rubberBand(raw - 1f, 0.15f) : raw;
                    invalidate();
                    return true;
                }
                if (mode == M_NONE && FoldPrefs.swipe && Math.abs(dx) > slop && Math.abs(dx) > Math.abs(dy)
                        && !(downRow != null && (downRow.type == R_CARD || downRow.type == R_STACK))) {
                    // 3.09 Fold: a sideways swipe off the cards, either way, switches the panels with the finger
                    mode = M_DONE;
                    NcFollow.start(this, ev);
                    return true;
                }
                if (mode == M_NONE) {
                    boolean pageable = PanelSwitch.canJump() && downY < sy(SEG_TOP);
                    boolean toward = dx * PanelSwitch.sign() < 0f;
                    if (pageable && toward && Math.abs(dx) > slop
                            && Math.abs(dx) > Math.abs(dy) * 1.2f) {
                        // Toward Control Center, from the top by the clock: the panel follows
                        // the finger and Control Center is switched on at the end, no animation.
                        mode = M_PAGE;
                        requestDisallow(true);
                        beginPage(ev);
                    } else if (Math.abs(dx) > slop && Math.abs(dx) > Math.abs(dy)
                            && downRow != null && (downRow.type == R_CARD
                            || downRow.type == R_STACK)) {
                        mode = M_SWIPE;
                        dragKey = downRow.item.key;
                        requestDisallow(true);
                    } else if (Math.abs(dy) > slop && Math.abs(dy) >= Math.abs(dx)) {
                        // 3.07: up is always the list's: at its end (or with nothing to scroll)
                        // it gives like rubber and springs back; the shade is closed by the bar
                        // at the bottom or a tap on empty space. (Passed on to One UI, the touch
                        // began anew on One UI's hidden notification under the finger, and
                        // letting go opened it.) Down at the top is still One UI's.
                        if (dy < 0f && downEmpty) {
                            // 3.08: up on empty space (below the cards) closes the shade;
                            // 3.09: as the bar does, with the sheet following the finger
                            mode = M_HOME;
                            if (longPress != null) removeCallbacks(longPress);
                            releaseSkip();
                            requestDisallow(true);
                            setCloseLift(closeBase - dy);
                            return true;
                        }
                        if (dy > 0f && downRow != null && downRow.type == R_STACK
                                && downRow.stackId != null && !openStacks.contains(downRow.stackId)) {
                            // 3.09: pulled down, a stack opens with the finger
                            startPull(downRow, y);
                            return true;
                        }
                        boolean canScroll = dy < 0f || scrollY > 0f;
                        mode = canScroll ? M_SCROLL : M_IGNORE;
                        if (canScroll) requestDisallow(true);
                        lastY = y;
                        dragScroll = unbanded(scrollY);
                    } else if (Math.abs(dx) > slop) {
                        // Sideways off a card: One UI's swipe to quick settings.
                        mode = M_IGNORE;
                    }
                    if (mode == M_IGNORE) {
                        passOn = true;
                        endTouch();
                        return true;
                    }
                }
                if (mode == M_SCROLL) {
                    // 3.02: past an end the list gives like rubber instead of stopping dead
                    dragScroll -= y - lastY;
                    scrollY = banded(dragScroll);
                    lastY = y;
                    invalidate();
                } else if (mode == M_SWIPE && dragKey != null) {
                    Item it = downRow.item;
                    // 3.04: from where the finger caught it; a card that can't go gives like
                    // rubber instead of a flat 0.3 drag
                    float off = swipeBase + dx;
                    swipe.put(dragKey, it.clearable ? off
                            : Motion.legacy ? off * 0.3f : rubberBand(off, getWidth()));
                    invalidate();
                }
                return true;
            }
            case MotionEvent.ACTION_UP: {
                if (mode == M_PULL) {
                    velocity.computeCurrentVelocity(1000);
                    float pv = velocity.getYVelocity() / Math.max(1f, pullD);
                    // where it is heading decides (projection, v x 0.099 s); a flick down opens it
                    float proj = pullF + pv * Motion.SHEET_PROJECTION;
                    endPull(proj >= 0.35f || (pv * pullD > Math.max(flingMin, 500f * u) && pullF > 0.05f), pv);
                    endTouch();
                    return true;
                }
                if (mode == M_HOME) {
                    velocity.computeCurrentVelocity(1000);
                    float hv = velocity.getYVelocity();
                    // 3.09: where the sheet is heading decides (UIKit's sheet projection, v x 0.099 s);
                    // a flick up closes it too, as iOS's
                    float proj = closeLift - hv * Motion.SHEET_PROJECTION;
                    if (proj >= 2f * HOME_COMMIT * u
                            || (hv < -Math.max(flingMin, 500f * u) && closeLift > 8f * u)) {
                        homeCommit(Math.min(0f, hv));
                    } else {
                        closeTo(0f, hv, false);
                    }
                    endTouch();
                    return true;
                }
                if (mode == M_BAR) {
                    endBar(true);
                    endTouch();
                    return true;
                }
                if (seeking) {
                    stopSeek();
                    endTouch();
                    return true;
                }
                velocity.computeCurrentVelocity(1000);
                float vx = velocity.getXVelocity();
                float vy = velocity.getYVelocity();
                if (mode == M_PAGE) {
                    endPage(ev, vx, false);
                } else if (mode == M_SCROLL && bandBack(vy)) {
                    // pulled past an end: it springs back
                } else if (mode == M_SCROLL && Math.abs(vy) > flingMin) {
                    scroller.fling(0, Math.round(scrollY), 0, Math.round(-vy), 0, 0, 0,
                            Math.round(maxScroll), 0, bandOver());
                    postInvalidateOnAnimation();
                } else if (mode == M_SWIPE && dragKey != null) {
                    release(downRow.item, x - downX, vx);
                } else if (mode == M_TAB) {
                    int to = Math.abs(vx) > 300f * u ? (vx > 0 ? 1 : 0)
                            : Math.round(Math.max(0f, Math.min(1f, tabPos)));
                    slideTab(to, vx / Math.max(1f, segSpan()));
                } else if (mode == M_NONE && swipeBase != 0f && downRow != null
                        && downRow.item != null) {
                    // 3.04: a card caught mid-way and let go: it goes on back (no tap)
                    settle(downRow.item.key, 0f, false);
                } else if (mode == M_NONE && !longFired && !downCaught
                        && Math.hypot(x - downX, y - downY) <= 2f * slop) {
                    // 3.09: a tap only where the finger came down (a swipe whose moves went elsewhere ended
                    // here as a "tap" far from its start and opened a notification)
                    tap(x, y);
                }
                endTouch();
                return true;
            }
            case MotionEvent.ACTION_CANCEL:
                endBar(false);
                if (mode == M_PAGE) endPage(ev, 0f, true);
                if (mode == M_SWIPE && dragKey != null) settle(dragKey, 0f, false);
                else if (swipeBase != 0f && downRow != null && downRow.item != null) {
                    settle(downRow.item.key, 0f, false);
                }
                if (mode == M_TAB) slideTab(tab);
                if (mode == M_SCROLL) bandBack(0f);
                if (mode == M_HOME) closeTo(0f, 0f, false);
                if (mode == M_PULL) endPull(false, 0f);
                endTouch();
                return true;
            default:
                return true;
        }
    }

    /** The swipe toward Control Center starts: the finger and the panel are one from here. */
    private void beginPage(MotionEvent ev) {
        startTrace("page swipe");
        pageDrag = true;
        pageOff = ev.getRawX() - downRawX;
        if (pageAnim != null) pageAnim.cancel();
        movePage(ev);
    }

    private void movePage(MotionEvent ev) {
        float sign = PanelSwitch.sign();
        float tx = ev.getRawX() - downRawX - pageOff;
        tx = sign > 0f ? Math.min(0f, tx) : Math.max(0f, tx);
        float w = getWidth();
        tx = Math.max(-w, Math.min(w, tx));
        setPageTx(tx);
    }

    // ---- 2.84: a frame trace of the swipe to Control Center, for the LSPosed log (tag CCTRACE)

    private static final String[] TRACE_FIELDS = {"prog", "progV", "expansion", "slide", "tracking",
        "catchUp", "pullNew", "presentedF", "rowsCatch", "page"};
    private static final java.util.Map<String, java.lang.reflect.Field> TRACE_REFL = new HashMap<>();
    private static long traceUntil;
    private static long traceLast;
    private static int traceN;

    private static String traceField(CCView v, String name) {
        try {
            java.lang.reflect.Field f = TRACE_REFL.get(name);
            if (f == null) {
                f = CCView.class.getDeclaredField(name);
                f.setAccessible(true);
                TRACE_REFL.put(name, f);
            }
            Object o = f.get(v);
            if (o instanceof Float) return String.format(Locale.US, "%.3f", (Float) o);
            return String.valueOf(o);
        } catch (Throwable t) {
            return "?";
        }
    }

    static void trace(String what) {
        XLog.i("CCTRACE " + SystemClock.uptimeMillis() + " " + what);
    }

    private void startTrace(String why) {
        trace("start " + why + " sign=" + PanelSwitch.sign() + " canJump=" + PanelSwitch.canJump());
        traceUntil = SystemClock.uptimeMillis() + 3200L;
        traceLast = 0L;
        traceN = 0;
        android.view.Choreographer.getInstance().postFrameCallback(new android.view.Choreographer.FrameCallback() {
            @Override
            public void doFrame(long frameTimeNanos) {
                try {
                    traceFrame(frameTimeNanos);
                } catch (Throwable t) {
                    XLog.e("CCTRACE frame", t);
                }
                if (SystemClock.uptimeMillis() < traceUntil) {
                    android.view.Choreographer.getInstance().postFrameCallback(this);
                } else {
                    trace("end");
                }
            }
        });
    }

    private void traceFrame(long frameTimeNanos) {
        float dt = traceLast == 0L ? 0f : (frameTimeNanos - traceLast) / 1e6f;
        traceLast = frameTimeNanos;
        CCView v = null;
        try {
            v = ControlCenter.current();
        } catch (Throwable t) {
            v = null;
        }
        StringBuilder b = new StringBuilder();
        b.append("f").append(traceN++).append(" dt=").append(String.format(Locale.US, "%.1f", dt));
        if (dt > 20f) b.append(" JANK");
        b.append(" nc=").append(shown ? "Y" : "n").append(" tx=").append(Math.round(pageTx))
                .append(" drag=").append(pageDrag ? 1 : 0)
                .append(" split=").append(ControlCenter.splitState)
                .append(" gexp=").append(String.format(Locale.US, "%.2f", ControlCenter.expansion))
                .append(" gslide=").append(String.format(Locale.US, "%.2f", ControlCenter.slide))
                .append(" gtrk=").append(ControlCenter.tracking ? 1 : 0);
        if (v == null) {
            b.append(" cc=none");
        } else {
            b.append(" cc[");
            for (String n : TRACE_FIELDS) b.append(n).append('=').append(traceField(v, n)).append(' ');
            b.append("shown=").append(v.isShown() ? 1 : 0)
                    .append(" alpha=").append(String.format(Locale.US, "%.2f", v.getAlpha()))
                    .append(" ty=").append(Math.round(v.getTranslationY()))
                    .append(" tx=").append(Math.round(v.getTranslationX())).append(']');
        }
        XLog.i("CCTRACE " + b);
    }

    private void switchToControlCenter() {
        trace("jumpTo(0) now, pageTx=" + Math.round(pageTx));
        // Control Center opens by itself when it was closed. Left open (a second swipe right
        // after the first) it would show at once, whole, and only then start over (a flash, 2.86):
        // it is closed here, while it is still hidden, and opens by itself like the first time.
        try {
            CCView v = ControlCenter.current();
            if (v != null) {
                java.lang.reflect.Field f = CCView.class.getDeclaredField("prog");
                f.setAccessible(true);
                float prog = f.getFloat(v);
                trace("Control Center before the switch: prog=" + prog + " shown=" + v.isShown());
                if (prog > 0.9f) replayControlCenter();
            }
        } catch (Throwable t) {
            XLog.e("notification center: prepare Control Center", t);
        }
        try {
            PanelSwitch.jumpTo(0);
        } catch (Throwable t) {
            XLog.e("notification center: panel switch jump", t);
        }
    }

    /** Each frame, before it is drawn: as soon as Control Center is on, its opening starts over. */
    private void watchControlCenter(final long until) {
        postOnAnimation(new Runnable() {
            @Override
            public void run() {
                CCView v = null;
                try {
                    v = ControlCenter.current();
                } catch (Throwable t) {
                    v = null;
                }
                if (v != null && ControlCenter.expansion > 0f) {
                    float prog = 0f;
                    try {
                        java.lang.reflect.Field f = CCView.class.getDeclaredField("prog");
                        f.setAccessible(true);
                        prog = f.getFloat(v);
                    } catch (Throwable t) {
                        prog = 0f;
                    }
                    trace("Control Center on, prog=" + prog + (prog > 0.9f ? ": replay" : ": plays by itself"));
                    if (prog > 0.9f) replayControlCenter();
                } else if (SystemClock.uptimeMillis() < until) {
                    watchControlCenter(until);
                }
            }
        });
    }

    /** Closes Control Center's view state and opens it again: its opening animation plays. */
    private static void replayControlCenter() {
        try {
            CCView v = ControlCenter.current();
            if (v == null) return;
            float e = ControlCenter.expansion;
            float sl = ControlCenter.slide;
            if (e <= 0f) return;
            trace("replay: setExpansion(0) then (" + e + "), slide=" + sl + " tracking was "
                    + ControlCenter.tracking);
            // Not a finger pull: the opening plays on its own. The global flag says the same, or
            // One UI's next update would flip it and the opening would catch up in a jerk.
            ControlCenter.tracking = false;
            v.setExpansion(0f, sl, false);
            v.setExpansion(e, sl, false);
        } catch (Throwable t) {
            XLog.e("notification center: replay Control Center", t);
        }
    }

    /** The finger let go: on past a third (or a fling) the panel goes and Control Center is on. */
    private void endPage(MotionEvent ev, float vx, boolean cancelled) {
        float sign = PanelSwitch.sign();
        float tx = pageTx;
        float d = -tx * sign;
        float v = -vx * sign;
        boolean go = false;
        try {
            go = !cancelled && PanelSwitch.canJump()
                    && (d > getWidth() / 3f || (v > 650f * u && d > slop * 2f)) && v > -200f * u;
        } catch (Throwable t) {
            go = false;
        }
        final boolean jump = go;
        pageBusy = true;
        final float to = jump ? -sign * getWidth() : 0f;
        ValueAnimator an = ValueAnimator.ofFloat(tx, to);
        an.setDuration(jump ? 230 : 300);
        an.setInterpolator(EASE);
        final boolean[] jumped = {false};
        an.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
            @Override
            public void onAnimationUpdate(ValueAnimator v) {
                setPageTx((Float) v.getAnimatedValue());
                // the panel is almost out: One UI brings Control Center, which opens by itself (CCTRACE: 2.84)
                if (jump && !jumped[0] && Math.abs(pageTx) >= getWidth() * 0.9f) {
                    jumped[0] = true;
                    switchToControlCenter();
                }
            }
        });
        an.addListener(new android.animation.AnimatorListenerAdapter() {
            private boolean ended;

            @Override
            public void onAnimationEnd(android.animation.Animator a) {
                if (ended) return;
                ended = true;
                if (jump) {
                    if (!jumped[0]) {
                        jumped[0] = true;
                        switchToControlCenter();
                    }
                    postDelayed(new Runnable() {
                        @Override
                        public void run() {
                            pageDrag = false;
                            pageBusy = false;
                            setPageTx(0f);
                        }
                    }, 450L);
                } else {
                    pageDrag = false;
                    pageBusy = false;
                    setPageTx(0f);
                }
            }
        });
        pageAnim = an;
        an.start();
    }

    private void endTouch() {
        endPress();
        if (longPress != null) removeCallbacks(longPress);
        stopSeek();
        endBar(false);
        barDown = false;
        releaseSkip();
        mode = M_NONE;
        if (velocity != null) {
            velocity.recycle();
            velocity = null;
        }
    }

    private void requestDisallow(boolean b) {
        ViewParent p = getParent();
        if (p != null) p.requestDisallowInterceptTouchEvent(b);
    }

    @Override
    public void computeScroll() {
        if (scroller.computeScrollOffset()) {
            // 3.02: the fling may run a little past an end and spring back (OverScroller)
            float lim = bandOver();
            scrollY = Math.max(-lim, Math.min(maxScroll + lim, scroller.getCurrY()));
            postInvalidateOnAnimation();
        }
    }

    /** 3.02: how far the list may be pulled past an end (iOS sheet: 25 % of the height, at most 200 pt). */
    private float bandExtent() {
        return Math.max(1f, Math.min(0.25f * getHeight(), 200f * u));
    }

    /** How far a fling may run past an end before it springs back. */
    private int bandOver() {
        return Math.round(28f * u);
    }

    /** The list's offset seen for a raw (finger) offset: past an end it gives like rubber. */
    private float banded(float raw) {
        float e = bandExtent();
        if (raw < 0f) return Motion.rubber(raw, e);
        if (raw > maxScroll) return maxScroll + Motion.rubber(raw - maxScroll, e);
        return raw;
    }

    /** The raw offset that shows as {@code seen} (the inverse of banded). */
    private float unbanded(float seen) {
        float e = bandExtent();
        float x = seen < 0f ? -seen : seen > maxScroll ? seen - maxScroll : 0f;
        if (x <= 0f) return seen;
        x = Math.min(x, e * 0.999f);
        float raw = e * (1f / (1f - x / e) - 1f) / Motion.RUBBER;
        return seen < 0f ? -raw : maxScroll + raw;
    }

    private ValueAnimator bandAnim;

    /** Pulled past an end and let go: back to the end on the sheet's spring (0.344 s, critical). */
    private boolean bandBack(float vy) {
        float to = scrollY < 0f ? 0f : scrollY > maxScroll ? maxScroll : scrollY;
        if (to == scrollY) return false;
        if (bandAnim != null) bandAnim.cancel();
        final float from = scrollY;
        final float end = to;
        bandAnim = ValueAnimator.ofFloat(0f, 1f);
        float dist = end - from;
        float vn = Math.abs(dist) > 0.5f ? Math.max(-40f, Math.min(40f, -vy / dist)) : 0f;
        Motion.spring(bandAnim, Motion.SHEET_RESPONSE, 1f, vn);
        bandAnim.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
            @Override
            public void onAnimationUpdate(ValueAnimator v) {
                scrollY = from + (end - from) * (Float) v.getAnimatedValue();
                invalidate();
            }
        });
        bandAnim.start();
        return true;
    }

    /** 2.97: a finger down on a card or a stack starts its press look. */
    private void startPress(float x, float y) {
        pressKey = null;
        pressDown = false;
        Row r = downRow;
        if (r == null || r.item == null || (r.type != R_CARD && r.type != R_STACK)) return;
        if (Motion.reduced()) return;
        pressKey = r.key;
        pressDown = true;
        pressDownAt = SystemClock.uptimeMillis();
        pressUpAt = 0L;
        pressLastNs = 0L;
        pressFx = pressGx = x;
        pressFy = pressGy = y;
        pressGvx = pressGvy = 0f;
        pressLift = pressLiftV = 0f;
        pressSpread = 1f;
        pressSpreadV = 0f;
        postInvalidateDelayed(Motion.legacy ? PRESS_ARM_MS : 0L);
    }

    /** The finger is up (or the touch became a scroll, a swipe or a page drag). */
    private void endPress() {
        if (pressKey == null || !pressDown) return;
        pressDown = false;
        if (mode != M_NONE) {
            // taken by a gesture: no bloom, it just sinks back
            pressUpAt = 0L;
        } else {
            pressUpAt = SystemClock.uptimeMillis();
        }
        invalidate();
    }

    /** One frame of the press springs; true while it still moves. */
    private boolean stepPress() {
        if (pressKey == null) return false;
        long now = SystemClock.uptimeMillis();
        long ns = System.nanoTime();
        float dt = pressLastNs == 0L ? 0f : Math.min(0.05f, (ns - pressLastNs) / 1e9f);
        pressLastNs = ns;
        boolean armed = now - pressDownAt >= (Motion.legacy ? PRESS_ARM_MS : 0L);
        if (pressDown && mode != M_NONE) {
            pressDown = false;
            pressUpAt = 0L;
            if (!armed || pressLift < 0.02f) {
                pressKey = null;
                return false;
            }
        }
        if (pressDown && !armed) return true;
        boolean held = pressDown
                || (pressUpAt != 0L && pressLift > 0f && now - pressDownAt < PRESS_MIN_MS);
        if (held) {
            float[] q = critical(pressLift, pressLiftV, 1f, 0.10f, dt);
            pressLift = q[0];
            pressLiftV = q[1];
        } else {
            float[] q = critical(pressLift, pressLiftV, 0f, 0.50f, dt);
            pressLift = q[0];
            pressLiftV = q[1];
            if (pressUpAt != 0L) {
                float[] e = critical(pressSpread, pressSpreadV, 4f, 0.50f, dt);
                pressSpread = e[0];
                pressSpreadV = e[1];
            }
        }
        if (Motion.legacy) {
            float[] gx = critical(pressGx, pressGvx, pressFx, 0.15f, dt);
            pressGx = gx[0];
            pressGvx = gx[1];
            float[] gy = critical(pressGy, pressGvy, pressFy, 0.15f, dt);
            pressGy = gy[0];
            pressGvy = gy[1];
        } else if (dt > 0f) {
            // the light follows the finger on spring(damping ratio 0.5, stiffness 300)
            float cc = 2f * 0.5f * (float) Math.sqrt(300f);
            int n = Math.max(1, (int) Math.ceil(dt / 0.004f));
            float h = dt / n;
            for (int i = 0; i < n; i++) {
                pressGvx += (-300f * (pressGx - pressFx) - cc * pressGvx) * h;
                pressGx += pressGvx * h;
                pressGvy += (-300f * (pressGy - pressFy) - cc * pressGvy) * h;
                pressGy += pressGvy * h;
            }
        }
        if (!held && pressLift < 0.002f && Math.abs(pressLiftV) < 0.01f) {
            pressLift = 0f;
            pressKey = null;
            return false;
        }
        return true;
    }

    /** A critically damped spring toward target (response in seconds), closed form. */
    private static float[] critical(float x, float v, float target, float response, float dt) {
        if (dt <= 0f) return new float[]{x, v};
        float w = (float) (2.0 * Math.PI / response);
        float x0 = x - target;
        float b = v + w * x0;
        float e = (float) Math.exp(-w * dt);
        float nx = (x0 + b * dt) * e;
        float nv = (b - w * (x0 + b * dt)) * e;
        if (Math.abs(nx) < 1e-4f && Math.abs(nv) < 1e-3f) return new float[]{target, 0f};
        return new float[]{target + nx, nv};
    }

    /** The pressed card's light: a faint wash over the glass and a glow under the finger. */
    private void drawPress(Canvas c, float x, float y, float w, float h, float a) {
        int save = c.save();
        c.clipPath(squircle(x, y, x + w, y + h, CARD_R * u));
        fill.setShader(null);
        fill.setColor(white(0.10f * pressLift * a));
        c.drawRect(x, y, x + w, y + h, fill);
        float cx = pressGx;
        float cy = pressGy + scrollY;
        float rad = Math.max(1f, Math.min(h, 120f * u) * 0.75f * pressSpread);
        float fade = pressUpAt != 0L ? Math.max(0f, 1f - (pressSpread - 1f) / 3f) : 1f;
        float ga = 0.38f * pressLift * fade * a;
        if (ga > 0.003f) {
            if (pressGlow == null) pressGlow = new Paint(Paint.ANTI_ALIAS_FLAG);
            int ca = Math.round(255f * ga);
            pressGlow.setShader(new android.graphics.RadialGradient(cx, cy, rad,
                    new int[]{(ca << 24) | 0xFFFFFF, ((ca / 3) << 24) | 0xFFFFFF, 0x00FFFFFF},
                    new float[]{0f, 0.45f, 1f}, android.graphics.Shader.TileMode.CLAMP));
            c.drawCircle(cx, cy, rad, pressGlow);
            pressGlow.setShader(null);
        }
        c.restoreToCount(save);
    }

    /** 3.08: the bottom of the last row (the content's end, as it is drawn now). */
    private float contentEnd() {
        float end = 0f;
        for (Row r : rows) {
            float[] m = moving.get(r.key);
            float ry = m != null ? m[0] : r.y;
            end = Math.max(end, ry + r.h);
        }
        return end;
    }

    /**
     * 3.08: empty space a swipe up closes the shade from: below the last card (or the "no
     * notifications" line), never the clock and the tabs at the top.
     */
    private boolean emptyAt(float y) {
        Row r = downRow;
        if (r != null) return r.type == R_EMPTY;
        float cy = y + scrollY;
        return cy > contentEnd() && y > sy(SEG_TOP);
    }

    private Row rowAt(float y) {
        if (FoldPrefs.swipe && NcLayout.outside()) return null; // 3.09 Fold: outside the column
        for (Row r : rows) {
            float[] m = moving.get(r.key);
            float ry = m != null ? m[0] : r.y;
            if (y >= ry && y <= ry + r.h) return r;
        }
        return null;
    }

    private void release(Item it, float dx, float vx) {
        if (!Motion.legacy) {
            // 2.97: UIKit's interactive release: where the finger would carry the card in the
            // remaining 0.35 s decides, past min(187.5 pt, half the width).
            float w = getWidth() > 0 ? getWidth() : 1080f;
            float rest = Motion.NAV_DURATION * (1f - Math.min(1f, Math.abs(dx) / w));
            float proj = dx + rest * vx;
            boolean out = it.clearable && Math.abs(proj) > Math.min(Motion.NAV_COMMIT_PT * u, 0.5f * w);
            settle(it.key, out ? Math.signum(proj) * (getWidth() + 40f * u) : 0f, out, vx);
            return;
        }
        boolean out = it.clearable && (Math.abs(dx) > cw * 0.35f
                || (Math.abs(vx) > 900f * u && Math.signum(vx) == Math.signum(dx)));
        settle(it.key, out ? Math.signum(dx == 0 ? vx : dx) * (getWidth() + 40f * u) : 0f, out);
    }

    private void settle(final String key, final float to, final boolean dismiss) {
        settle(key, to, dismiss, 0f);
    }

    private void settle(final String key, final float to, final boolean dismiss, float vx) {
        Float f = swipe.get(key);
        final float from = f != null ? f : 0f;
        ValueAnimator an = ValueAnimator.ofFloat(0f, 1f);
        an.setDuration(dismiss ? 220 : 300);
        an.setInterpolator(EASE);
        if (!Motion.legacy) {
            // 2.97: away or back on the release spring (0.3 s, 0.85) with the finger's speed
            float dist = to - from;
            float vn = Math.abs(dist) > 0.5f ? Math.max(-40f, Math.min(40f, vx / dist)) : 0f;
            Motion.spring(an, Motion.NAV_RESPONSE, Motion.reduced() ? 1f : Motion.NAV_RELEASE_DAMPING, vn);
        }
        an.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
            @Override
            public void onAnimationUpdate(ValueAnimator v) {
                float t = (Float) v.getAnimatedValue();
                swipe.put(key, from + (to - from) * t);
                invalidate();
                if (v.getAnimatedFraction() >= 1f) {
                    settling.remove(key);
                    if (dismiss) {
                        gone.add(key);
                        swipe.remove(key);
                        laidOut = false;
                        cancel(key);
                        List<String> more = alsoGone.remove(key);
                        if (more != null) {
                            for (String k : more) {
                                gone.add(k);
                                cancel(k);
                            }
                        }
                    } else {
                        swipe.remove(key);
                    }
                    invalidate();
                }
            }
        });
        ValueAnimator old = dismiss ? settling.remove(key) : settling.put(key, an);
        if (old != null && old != an) old.cancel();
        an.start();
    }

    /** Package and user of the notifications we dismiss as the shade does (key to {pkg, user}). */
    private static final Map<String, Object[]> forcedUser = new java.util.concurrent.ConcurrentHashMap<>();

    private static int userOf(StatusBarNotification s) {
        try {
            return s.getUserId();
        } catch (Throwable t) {
            return 0;
        }
    }

    /**
     * An ongoing notification One UI's shade lets the user swipe away: a foreground service's
     * (Android 14+), unless it says no (FLAG_NO_CLEAR, FLAG_NO_DISMISS) or is a call or media.
     */
    private static boolean swipeable(StatusBarNotification s, Notification n) {
        int fgs = 0x40;
        int noClear = 0x20;
        int noDismiss = 0x2000;
        if ((n.flags & (noClear | noDismiss)) != 0 || (n.flags & fgs) == 0) return false;
        String cat = n.category;
        if (Notification.CATEGORY_CALL.equals(cat) || Notification.CATEGORY_TRANSPORT.equals(cat)
                || Notification.CATEGORY_NAVIGATION.equals(cat)) {
            return false;
        }
        return n.extras == null || !n.extras.containsKey(Notification.EXTRA_MEDIA_SESSION);
    }

    /** What the shade does on a swipe: the status bar service clears it (not a listener). */
    private static boolean cancelAsShade(String key) {
        Object[] who = forcedUser.get(key);
        if (who == null) return false;
        try {
            Class<?> sm = Class.forName("android.os.ServiceManager");
            Object b = sm.getMethod("getService", String.class).invoke(null, "statusbar");
            Class<?> stub = Class.forName("com.android.internal.statusbar.IStatusBarService$Stub");
            Object svc = stub.getMethod("asInterface", android.os.IBinder.class).invoke(null, b);
            Method m = null;
            for (Method c : svc.getClass().getMethods()) {
                if (c.getName().equals("onNotificationClear")) m = c;
            }
            if (m == null) throw new NoSuchMethodException("onNotificationClear");
            Class<?>[] pt = m.getParameterTypes();
            Object[] args = new Object[pt.length];
            int strings = 0;
            int ints = 0;
            for (int i = 0; i < pt.length; i++) {
                if (pt[i] == String.class) {
                    args[i] = strings++ == 0 ? who[0] : key;
                } else if (pt[i] == int.class) {
                    args[i] = ints++ == 0 ? who[1] : (Object) (ints == 2 ? 1 : 0);
                } else {
                    Object nv = null;
                    try {
                        nv = pt[i].getMethod("obtain", String.class, int.class, int.class,
                                boolean.class).invoke(null, key, 0, 0, false);
                    } catch (Throwable t) {
                        nv = null;
                    }
                    args[i] = nv;
                }
            }
            m.invoke(svc, args);
            return true;
        } catch (Throwable t) {
            XLog.e("notification center: dismiss as the shade", t);
            return false;
        }
    }

    private static void cancel(String key) {
        NotificationListenerService l = listener;
        if (cancelAsShade(key)) return;
        if (l == null) return;
        try {
            l.cancelNotification(key);
        } catch (Throwable t) {
            XLog.e("notification center: dismiss", t);
        }
    }

    private void tap(float x, float y) {
        float cy = y + scrollY;
        Row r = rowAt(cy);
        if (r == null) {
            Launch.collapse();
            return;
        }
        float[] m = moving.get(r.key);
        float ry = cy - (m != null ? m[0] : r.y);
        switch (r.type) {
            case R_SEG: {
                float tl = left + SEG_X * u;
                float tr = right - SEG_END * u;
                if (x >= right - X_CX * u - X_RADIUS * u - 6f * u) {
                    clearAll();
                } else if (x >= tl && x <= tr) {
                    setTab(x < (tl + tr) / 2f ? 0 : 1);
                }
                return;
            }
            case R_MEDIA:
                mediaTap(x - left, ry);
                return;
            case R_CARD:
                if (ry > r.item.textH + 1f && r.item.h > r.item.textH + 1f
                        && !r.item.acts.isEmpty()) {
                    int n = r.item.acts.size();
                    float inner = cw - 2f * ACT_PAD * u;
                    int i = (int) ((x - left - ACT_PAD * u) / Math.max(1f, inner) * n);
                    act(r.item, r.item.acts.get(Math.max(0, Math.min(n - 1, i))));
                } else {
                    open(r.item);
                }
                return;
            case R_STACK:
                // A tap during the opening animation: it is over for the rows, or the cards
                // coming out of the stack would be put in place without moving.
                t = Math.max(t, END);
                badgeFade.put(r.item.key, new long[]{r.stackItems.size(), SystemClock.uptimeMillis()});
                openStacks.add(r.stackId);
                laidOut = false;
                performHapticFeedback(android.view.HapticFeedbackConstants.CLOCK_TICK);
                invalidate();
                return;
            case R_FOLD:
                if (foldClearable(r)) {
                    String less = Lang.t("Свернуть", "Show less");
                    small.getTextBounds(Lang.t("Очистить", "Clear"), 0,
                            Lang.t("Очистить", "Clear").length(), bounds);
                    float pl = foldLessLeft(less);
                    float cl = pl - 8f * u - (bounds.width() + 28f * u);
                    if (x >= cl - 4f * u && x < pl - 2f * u) {
                        clearStack(r);
                        return;
                    }
                }
                foldStack(r);
                return;
            case R_HEADER:
            case R_EMPTY:
            default:
                Launch.collapse();
        }
    }

    /** The fold row's "show less": the stack closes (its rows spring back into it). */
    private void foldStack(Row r) {
                {
                    t = Math.max(t, END);
                    float[] fm = moving.get(r.key);
                    moving.put("stack:" + r.stackId, new float[]{
                            (fm != null ? fm[0] : r.y) + r.h, 0f, 1f});
                }
                openStacks.remove(r.stackId);
                if (REST.equals(r.stackId)) {
                    for (Iterator<String> i = openStacks.iterator(); i.hasNext(); ) {
                        if (i.next().startsWith("priority" + G_REST + ":")) i.remove();
                    }
                }
                for (Item it : r.stackItems) expanded.remove(it.key);
                laidOut = false;
                invalidate();
    }

    // ---- 3.09: a stack pulled open with the finger. It opens as a tap opens it (the layout changes and every row
    // gets a spring from where it was), but while the finger is down each row stands at the pull's share of its way
    // (position, height, scale, fade); let go, the same springs carry on with the finger's speed, or the stack folds
    // back if the pull is heading back (projection).

    private String pullStack;
    private float pullF, pullD, pullY0;
    private boolean pullCapture;
    /** key -> {y, alpha, h, scale} where the row was when the pull began. */
    private final Map<String, float[]> pullFrom = new HashMap<>();

    private void startPull(Row r, float y) {
        mode = M_PULL;
        if (longPress != null) removeCallbacks(longPress);
        releaseSkip();
        requestDisallow(true);
        t = Math.max(t, END);
        badgeFade.put(r.item.key, new long[]{r.stackItems.size(), SystemClock.uptimeMillis()});
        openStacks.add(r.stackId);
        laidOut = false;
        pullStack = r.stackId;
        pullF = 0f;
        pullD = 120f * u;
        pullY0 = y;
        pullCapture = true;
        pullFrom.clear();
        performHapticFeedback(android.view.HapticFeedbackConstants.CLOCK_TICK);
        invalidate();
    }

    /** From stepRows while pulling: the rows at the pull's share of their way. */
    private void pullRows() {
        if (pullCapture) {
            pullCapture = false;
            float far = 0f;
            for (Row r : rows) {
                float[] m = moving.get(r.key);
                if (m == null) continue;
                float[] g = r.type == R_CARD && r.item != null ? grow.get(r.key) : null;
                pullFrom.put(r.key, new float[]{m[0], m[2], g != null ? g[0] : (r.item != null ? r.item.h : 0f),
                        g != null ? g[2] : 1f});
                far = Math.max(far, Math.abs(r.y - m[0]));
            }
            // the finger moves the farthest row about 1:1 at first
            pullD = Math.max(80f * u, far * 0.8f);
        }
        float f = pullF;
        for (Row r : rows) {
            float[] from = pullFrom.get(r.key);
            float[] m = moving.get(r.key);
            if (from == null || m == null) continue;
            m[0] = from[0] + (r.y - from[0]) * f;
            m[1] = 0f;
            m[2] = Math.min(1f, from[1] + (1f - from[1]) * Math.min(1f, f));
            if (r.type == R_CARD && r.item != null) {
                float[] g = grow.get(r.key);
                if (g != null) {
                    g[0] = from[2] + (r.item.h - from[2]) * f;
                    g[1] = 0f;
                    g[2] = from[3] + (1f - from[3]) * f;
                    g[3] = 0f;
                }
            }
        }
    }

    private void endPull(boolean open, float fv) {
        String id = pullStack;
        pullStack = null;
        pullCapture = false;
        if (open) {
            // the springs carry on from here with the finger's speed (the share's speed x each row's way)
            fv = Math.max(-12f, Math.min(12f, fv));
            for (Row r : rows) {
                float[] from = pullFrom.get(r.key);
                float[] m = moving.get(r.key);
                if (from == null || m == null) continue;
                m[1] = (r.y - from[0]) * fv;
                if (r.type == R_CARD && r.item != null) {
                    float[] g = grow.get(r.key);
                    if (g != null) {
                        g[1] = (r.item.h - from[2]) * fv;
                        g[3] = (1f - from[3]) * fv;
                    }
                }
            }
        } else if (id != null) {
            Row fold = null;
            for (Row r : rows) {
                if (r.type == R_FOLD && id.equals(r.stackId)) fold = r;
            }
            if (fold != null) {
                foldStack(fold);
            } else {
                openStacks.remove(id);
                laidOut = false;
            }
        }
        pullFrom.clear();
        invalidate();
    }

    /** The capsule's travel from Priority to Recent, as drawSeg lays it out. */
    /**
     * 3.04: Apple's rubber band past an edge, f(x) = x·D·c / (D + c·|x|), c 0.55, D the dimension
     * (fluid interfaces: never a hard stop).
     */
    private static float rubberBand(float x, float d) {
        if (d <= 0f) return 0f;
        return x * d * 0.55f / (d + 0.55f * Math.abs(x));
    }

    private float segSpan() {
        float tl = left + SEG_X * u;
        float tr = right - SEG_END * u;
        float pw = ((tr - tl) - 2f * PILL_X * u) / 2f - PILL_SHORT * u;
        return Math.max(1f, (tr - tl) - 2f * PILL_X * u - pw);
    }

    /** The capsule let go: it springs to a side, which becomes the tab. */
    private void slideTab(int t) {
        slideTab(t, 0f);
    }

    /** {@code v}: the finger's speed in pill widths a second, carried into the spring (3.04). */
    private void slideTab(int t, float speed) {
        if (t != tab) {
            tab = t;
            tabFresh = true;
            laidOut = false;
            scrollY = 0f;
            performHapticFeedback(android.view.HapticFeedbackConstants.CLOCK_TICK);
        }
        if (tabAnim != null) tabAnim.cancel();
        final float from = tabPos;
        final float to = t;
        tabAnim = ValueAnimator.ofFloat(0f, 1f);
        tabAnim.setDuration(Math.max(120, Math.round(380 * Math.abs(to - from))));
        tabAnim.setInterpolator(new PathInterpolator(0.3f, 0f, 0f, 1f));
        if (!Motion.legacy) {
            // 3.04: the segmented lens's spring (critical, 0.25 s) starting with the finger's speed
            float dist = to - from;
            float vn = Math.abs(dist) > 0.01f ? Math.max(-40f, Math.min(40f, speed / dist)) : 0f;
            Motion.spring(tabAnim, Motion.SEGMENT_RESPONSE, 1f, vn);
        }
        tabAnim.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
            @Override
            public void onAnimationUpdate(ValueAnimator v) {
                tabPos = from + (to - from) * (Float) v.getAnimatedValue();
                invalidate();
            }
        });
        tabAnim.start();
        invalidate();
    }

    private void setTab(int t) {
        if (t == tab) return;
        tab = t;
        tabFresh = true;
        laidOut = false;
        scrollY = 0f;
        if (tabAnim != null) tabAnim.cancel();
        final float from = tabPos;
        final float to = t;
        tabAnim = ValueAnimator.ofFloat(0f, 1f);
        tabAnim.setDuration(380);
        tabAnim.setInterpolator(new PathInterpolator(0.3f, 0f, 0f, 1f));
        Motion.segment(tabAnim);
        tabAnim.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
            @Override
            public void onAnimationUpdate(ValueAnimator v) {
                tabPos = from + (to - from) * (Float) v.getAnimatedValue();
                invalidate();
            }
        });
        tabAnim.start();
        invalidate();
    }

    private void clearAll() {
        NotificationListenerService l = listener;
        List<String> keys = new ArrayList<>();
        for (Item it : items) {
            if (it.clearable && !it.forced && !gone.contains(it.key)) {
                keys.add(it.key);
                gone.add(it.key);
            }
        }
        laidOut = false;
        invalidate();
        // One UI's own "Clear": every notification that can be cleared, for this user.
        boolean done = false;
        try {
            Class<?> sm = Class.forName("android.os.ServiceManager");
            Object b = sm.getMethod("getService", String.class).invoke(null, "statusbar");
            Class<?> stub = Class.forName("com.android.internal.statusbar.IStatusBarService$Stub");
            Object svc = stub.getMethod("asInterface", android.os.IBinder.class).invoke(null, b);
            int user = (Integer) android.os.UserHandle.class.getMethod("myUserId").invoke(null);
            svc.getClass().getMethod("onClearAllNotifications", int.class).invoke(svc, user);
            done = true;
        } catch (Throwable t) {
            say("notification center: clear all (status bar)", t);
        }
        if (l == null || keys.isEmpty()) return;
        try {
            l.cancelNotifications(keys.toArray(new String[0]));
        } catch (Throwable t) {
            if (!done) XLog.e("notification center: clear all", t);
        }
    }

    private void mediaTap(float x, float y) {
        float w = cw;
        float mid = w / 2f;
        if (y >= 100f * u) {
            if (Math.abs(x - STAR_X * u) < 28f * u) {
                like();
            } else if (Math.abs(x - (mid - SKIP_DX * u)) < 30f * u) {
                Media.previous();
            } else if (Math.abs(x - mid) < 30f * u) {
                Media.playPause();
            } else if (Math.abs(x - (mid + SKIP_DX * u)) < 30f * u) {
                Media.next();
            } else if (x > w - 52f * u) {
                try {
                    Launch.mediaOutput(Media.packageName());
                } catch (Throwable t) {
                    XLog.e("notification center: output", t);
                }
            }
            invalidate();
            return;
        }
        MediaController mc = Media.controller();
        PendingIntent pi = mc != null ? mc.getSessionActivity() : null;
        if (pi != null) {
            send(pi);
        }
    }

    /** Is the finger on the progress bar of the player (a bit of room around it)? */
    private boolean barAt(float x, float y) {
        if (downRow == null || downRow.type != R_MEDIA || !Media.has()) return false;
        float[] m = moving.get(downRow.key);
        float ry = y + scrollY - (m != null ? m[0] : downRow.y);
        float rx = x - left;
        return rx >= BAR_L * u - 8f * u && rx <= cw - BAR_R * u + 8f * u
                && ry >= BAR_Y * u - 16f * u && ry <= BAR_Y * u + 14f * u;
    }

    /** The bar is held and moved: the track can be scrubbed to the place (as in Control Center). */
    private boolean beginBar() {
        long dur = Media.duration();
        PlaybackState ps = Media.playbackState();
        long acts = ps != null ? ps.getActions() : 0L;
        if (dur <= 0L || (acts != 0L && (acts & PlaybackState.ACTION_SEEK_TO) == 0L)) return false;
        barFrac = Math.max(0f, Math.min(1f, shownPos(dur) / (float) dur));
        mode = M_BAR;
        longFired = true;
        scrubbing = true;
        seekPos = Math.round(barFrac * dur);
        releaseSkip();
        if (longPress != null) removeCallbacks(longPress);
        requestDisallow(true);
        performHapticFeedback(android.view.HapticFeedbackConstants.CLOCK_TICK);
        invalidate();
        return true;
    }

    private void moveBar(float x) {
        long dur = Media.duration();
        if (!scrubbing || dur <= 0L) return;
        float span = Math.max(1f, cw - (BAR_L + BAR_R) * u);
        float f = Math.max(0f, Math.min(1f, barFrac + (x - downX) / span));
        seekPos = Math.round(f * dur);
        invalidate();
    }

    private void endBar(boolean commit) {
        if (!scrubbing) return;
        scrubbing = false;
        if (commit && seekPos >= 0L) {
            Media.seekTo(seekPos);
            seekLetGo = SystemClock.uptimeMillis();
        } else {
            seekPos = -1L;
        }
        invalidate();
    }

    /** The skip button at (x from the column's left, y in the player): -1, 1, or 0. */
    private int skipAt(float x, float y) {
        if (y < 100f * u) return 0;
        float mid = cw / 2f;
        if (Math.abs(x - (mid - SKIP_DX * u)) < 30f * u) return -1;
        if (Math.abs(x - (mid + SKIP_DX * u)) < 30f * u) return 1;
        return 0;
    }

    /** A finger down on back or forward: pressed, and scanning if it stays. */
    private void pressSkip(float x, float y) {
        skipDown = 0;
        if (downRow == null || downRow.type != R_MEDIA || !Media.has()) return;
        float[] m = moving.get(downRow.key);
        skipDown = skipAt(x - left, y + scrollY - (m != null ? m[0] : downRow.y));
        if (skipDown == 0) return;
        if (seekHold == null) {
            seekHold = new Runnable() {
                @Override
                public void run() {
                    startSeek();
                }
            };
        }
        removeCallbacks(seekHold);
        postDelayed(seekHold, SEEK_HOLD_MS);
        invalidate();
    }

    private void releaseSkip() {
        if (seekHold != null) removeCallbacks(seekHold);
        if (skipDown != 0) {
            skipDown = 0;
            invalidate();
        }
    }

    private void startSeek() {
        if (skipDown == 0 || !shown || mode != M_NONE || seeking) return;
        long dur = Media.duration();
        PlaybackState ps = Media.playbackState();
        long acts = ps != null ? ps.getActions() : 0L;
        // An app that cannot seek keeps the plain skip on letting go.
        if (dur <= 0L || (acts != 0L && (acts & PlaybackState.ACTION_SEEK_TO) == 0L)) return;
        long now = SystemClock.uptimeMillis();
        seeking = true;
        longFired = true;
        seekFrom = now;
        seekLast = now;
        seekSent = 0L;
        seekLevel = 0;
        seekPos = Math.max(0L, Math.min(dur, Media.position()));
        requestDisallow(true);
        performHapticFeedback(android.view.HapticFeedbackConstants.LONG_PRESS);
        if (seekTick == null) {
            seekTick = new Runnable() {
                @Override
                public void run() {
                    stepSeek();
                }
            };
        }
        removeCallbacks(seekTick);
        post(seekTick);
        invalidate();
    }

    /**
     * One step of the scan: 4 times real time, 8 after 1.5 s, 16 after 4 s (a tick at each
     * change); the player is sent there five times a second, so it plays on as it goes.
     */
    private void stepSeek() {
        if (!seeking) return;
        if (!shown || !Media.has()) {
            stopSeek();
            return;
        }
        long now = SystemClock.uptimeMillis();
        float dt = Math.min(0.05f, (now - seekLast) / 1000f);
        seekLast = now;
        float held = (now - seekFrom) / 1000f;
        int level = held < 1.5f ? 0 : held < 4f ? 1 : 2;
        if (level != seekLevel) {
            seekLevel = level;
            performHapticFeedback(android.view.HapticFeedbackConstants.CLOCK_TICK);
        }
        float speed = level == 0 ? 4f : level == 1 ? 8f : 16f;
        long dur = Media.duration();
        seekPos += Math.round(skipDown * speed * dt * 1000f);
        // Back stops at the start; forward a second before the end (not into the next track).
        if (seekPos < 0L) seekPos = 0L;
        if (dur > 0L && seekPos > dur - 1000L) seekPos = Math.max(0L, dur - 1000L);
        if (now - seekSent >= 200L) {
            seekSent = now;
            Media.seekTo(seekPos);
        }
        invalidate();
        postDelayed(seekTick, 16L);
    }

    private void stopSeek() {
        if (!seeking) return;
        seeking = false;
        if (seekTick != null) removeCallbacks(seekTick);
        Media.seekTo(seekPos);
        seekLetGo = SystemClock.uptimeMillis();
        invalidate();
    }

    /** The position the bar shows: the scan's while scanning and until the player gets there. */
    private long shownPos(long dur) {
        long p = Media.position();
        if (seeking || scrubbing) {
            p = seekPos;
        } else if (seekPos >= 0L) {
            long now = SystemClock.uptimeMillis();
            long ours = seekPos + (Media.playing() ? now - seekLetGo : 0L);
            if (now - seekLetGo > 2000L || Math.abs(p - ours) < 1200L) {
                seekPos = -1L;
            } else {
                p = ours;
            }
        }
        return Math.max(0L, dur > 0L ? Math.min(dur, p) : p);
    }

    private static float approach(float v, float to, float dtMs, float tauMs) {
        if (dtMs <= 0f) return v;
        float k = 1f - (float) Math.exp(-dtMs / tauMs);
        float n = v + (to - v) * k;
        return Math.abs(n - to) < 0.002f ? to : n;
    }

    /**
     * A skip button: pressed, a glass disc grows behind it and the arrows sink a little; while
     * it scans, the arrows breathe.
     */
    private void skipButton(Canvas c, String name, float cx, float cy, float press, int dir,
                            float a, long now) {
        if (press > 0.004f) {
            fill.setShader(null);
            fill.setColor(white(0.15f * press * a));
            c.drawCircle(cx, cy, (18f + 6f * press) * u, fill);
        }
        float ga = a;
        if (seeking && skipDown == dir) {
            float b = 0.5f + 0.5f * (float) Math.cos((now - seekFrom) / 1000.0 * Math.PI * 2.0 * 1.6);
            ga = a * (0.68f + 0.32f * b);
        }
        int s = c.save();
        float k = 1f - 0.12f * press;
        if (k < 0.999f) c.scale(k, k, cx, cy);
        Glyphs.drawInkFit(c, name, cx, cy, 34.5f * u, 20f * u, white(ga));
        c.restoreToCount(s);
    }

    private static boolean freeText(Notification.Action ac) {
        android.app.RemoteInput[] ins = ac.getRemoteInputs();
        if (ins == null) return false;
        for (android.app.RemoteInput ri : ins) if (ri.getAllowFreeFormInput()) return true;
        return false;
    }

    /**
     * 2.59: replying from the notification. A field at the bottom of the screen (over the
     * shade, as One UI's own dialogs from it), with the keyboard, the send button and the app's
     * ready answers if it gives any; the text goes to the app as One UI's inline reply does.
     */
    private void reply(final Item it, final Notification.Action ac) {
        final Context c = getContext();
        final float dp = c.getResources().getDisplayMetrics().density;
        final android.app.Dialog d = new android.app.Dialog(c,
                android.R.style.Theme_DeviceDefault_Dialog_NoActionBar);
        android.widget.LinearLayout box = new android.widget.LinearLayout(c);
        box.setOrientation(android.widget.LinearLayout.VERTICAL);
        int pad = Math.round(12 * dp);
        box.setPadding(pad, pad, pad, pad);
        android.app.RemoteInput in = null;
        for (android.app.RemoteInput ri : ac.getRemoteInputs()) {
            if (ri.getAllowFreeFormInput()) {
                in = ri;
                break;
            }
        }
        final android.app.RemoteInput input = in;
        CharSequence[] choices = input != null ? input.getChoices() : null;
        if (choices != null && choices.length > 0) {
            android.widget.LinearLayout chips = new android.widget.LinearLayout(c);
            chips.setOrientation(android.widget.LinearLayout.HORIZONTAL);
            android.widget.HorizontalScrollView hs = new android.widget.HorizontalScrollView(c);
            hs.setHorizontalScrollBarEnabled(false);
            hs.addView(chips);
            for (int i = 0; i < Math.min(5, choices.length); i++) {
                final CharSequence ch = choices[i];
                android.widget.TextView tv = new android.widget.TextView(c);
                tv.setText(ch);
                tv.setTextColor(0xFFFFFFFF);
                tv.setTextSize(15);
                tv.setTypeface(face(400, 15f));
                tv.setSingleLine(true);
                tv.setPadding(Math.round(14 * dp), Math.round(8 * dp), Math.round(14 * dp),
                        Math.round(8 * dp));
                android.graphics.drawable.GradientDrawable bg =
                        new android.graphics.drawable.GradientDrawable();
                bg.setColor(0xE63A3A3C);
                bg.setCornerRadius(18 * dp);
                tv.setBackground(bg);
                tv.setOnClickListener(new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        sendReply(it, ac, input, ch, true);
                        d.dismiss();
                    }
                });
                android.widget.LinearLayout.LayoutParams lp =
                        new android.widget.LinearLayout.LayoutParams(
                                ViewGroup.LayoutParams.WRAP_CONTENT,
                                ViewGroup.LayoutParams.WRAP_CONTENT);
                lp.rightMargin = Math.round(8 * dp);
                chips.addView(tv, lp);
            }
            android.widget.LinearLayout.LayoutParams lp =
                    new android.widget.LinearLayout.LayoutParams(
                            ViewGroup.LayoutParams.MATCH_PARENT,
                            ViewGroup.LayoutParams.WRAP_CONTENT);
            lp.bottomMargin = Math.round(8 * dp);
            box.addView(hs, lp);
        }
        android.widget.LinearLayout bar = new android.widget.LinearLayout(c);
        bar.setOrientation(android.widget.LinearLayout.HORIZONTAL);
        bar.setGravity(android.view.Gravity.CENTER_VERTICAL);
        android.graphics.drawable.GradientDrawable barBg =
                new android.graphics.drawable.GradientDrawable();
        barBg.setColor(0xF02C2C2E);
        barBg.setCornerRadius(24 * dp);
        bar.setBackground(barBg);
        bar.setPadding(Math.round(16 * dp), Math.round(4 * dp), Math.round(5 * dp),
                Math.round(4 * dp));
        final android.widget.EditText field = new android.widget.EditText(c);
        field.setBackground(null);
        // 2.74: the text centred in the bar (it sat high next to the send button), and the
        // keyboard asked for the module's language (it opened in English).
        field.setGravity(android.view.Gravity.CENTER_VERTICAL | android.view.Gravity.START);
        field.setIncludeFontPadding(false);
        field.setPadding(0, Math.round(8 * dp), 0, Math.round(8 * dp));
        field.setMinHeight(Math.round(36 * dp));
        try {
            String[] codes = {"", "ru", "en", "es", "pt", "id", "ar"};
            int lg = Lang.lang();
            java.util.Locale loc = lg > 0 && lg < codes.length
                    ? java.util.Locale.forLanguageTag(codes[lg]) : java.util.Locale.getDefault();
            field.setImeHintLocales(new android.os.LocaleList(loc));
            field.setTextLocale(loc);
        } catch (Throwable t) {
            // The keyboard picks its own language.
        }
        field.setTextColor(0xFFFFFFFF);
        field.setHintTextColor(0x8CFFFFFF);
        field.setTextSize(17);
        field.setTypeface(face(400, 17f));
        CharSequence label = input != null ? input.getLabel() : null;
        field.setHint(label != null && label.length() > 0 ? label
                : Lang.t("Ответить", "Reply") + (it.title != null ? " · " + it.title : ""));
        field.setInputType(android.text.InputType.TYPE_CLASS_TEXT
                | android.text.InputType.TYPE_TEXT_FLAG_CAP_SENTENCES
                | android.text.InputType.TYPE_TEXT_FLAG_MULTI_LINE
                | android.text.InputType.TYPE_TEXT_FLAG_AUTO_CORRECT);
        field.setMaxLines(5);
        field.setImeOptions(android.view.inputmethod.EditorInfo.IME_ACTION_SEND);
        bar.addView(field, new android.widget.LinearLayout.LayoutParams(0,
                ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        final android.widget.TextView send = new android.widget.TextView(c);
        send.setText("↑");
        send.setTextColor(0xFFFFFFFF);
        send.setTextSize(20);
        send.setTypeface(face(700, 20f));
        send.setGravity(android.view.Gravity.CENTER);
        android.graphics.drawable.GradientDrawable sendBg =
                new android.graphics.drawable.GradientDrawable();
        sendBg.setShape(android.graphics.drawable.GradientDrawable.OVAL);
        sendBg.setColor(0xFF0A84FF);
        send.setBackground(sendBg);
        send.setContentDescription(Lang.t("Отправить", "Send"));
        int bs = Math.round(36 * dp);
        bar.addView(send, new android.widget.LinearLayout.LayoutParams(bs, bs));
        box.addView(bar, new android.widget.LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        final Runnable go = new Runnable() {
            @Override
            public void run() {
                CharSequence t = field.getText();
                if (t == null || t.toString().trim().isEmpty()) return;
                sendReply(it, ac, input, t.toString().trim(), false);
                d.dismiss();
            }
        };
        send.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                go.run();
            }
        });
        field.setOnEditorActionListener(new android.widget.TextView.OnEditorActionListener() {
            @Override
            public boolean onEditorAction(android.widget.TextView v, int id,
                    android.view.KeyEvent e) {
                if (id == android.view.inputmethod.EditorInfo.IME_ACTION_SEND) {
                    go.run();
                    return true;
                }
                return false;
            }
        });
        d.setContentView(box);
        android.view.Window w = d.getWindow();
        if (w != null) {
            w.setType(WindowManager.LayoutParams.FIRST_SYSTEM_WINDOW + 14); // TYPE_STATUS_BAR_SUB_PANEL, as SystemUIDialog
            w.setBackgroundDrawable(new android.graphics.drawable.ColorDrawable(0));
            w.setGravity(android.view.Gravity.BOTTOM);
            w.setLayout(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            w.setDimAmount(0.35f);
            w.addFlags(WindowManager.LayoutParams.FLAG_DIM_BEHIND
                    | WindowManager.LayoutParams.FLAG_SHOW_WHEN_LOCKED);
            w.setSoftInputMode(WindowManager.LayoutParams.SOFT_INPUT_ADJUST_RESIZE
                    | WindowManager.LayoutParams.SOFT_INPUT_STATE_ALWAYS_VISIBLE);
        }
        d.setCanceledOnTouchOutside(true);
        try {
            d.show();
            field.requestFocus();
        } catch (Throwable t) {
            XLog.e("notification center: reply", t);
        }
    }

    private void sendReply(Item it, Notification.Action ac, android.app.RemoteInput input,
            CharSequence text, boolean choice) {
        try {
            android.app.RemoteInput[] ins = ac.getRemoteInputs();
            Bundle b = new Bundle();
            if (input != null) b.putCharSequence(input.getResultKey(), text);
            Intent fill = new Intent().addFlags(Intent.FLAG_RECEIVER_FOREGROUND);
            android.app.RemoteInput.addResultsToIntent(ins, fill, b);
            android.app.RemoteInput.setResultsSource(fill, choice
                    ? android.app.RemoteInput.SOURCE_CHOICE
                    : android.app.RemoteInput.SOURCE_FREE_FORM_INPUT);
            ActivityOptions o = ActivityOptions.makeBasic();
            o.setPendingIntentBackgroundActivityStartMode(
                    ActivityOptions.MODE_BACKGROUND_ACTIVITY_START_ALLOWED);
            ac.actionIntent.send(getContext(), 0, fill, null, null, null, o.toBundle());
            performHapticFeedback(android.view.HapticFeedbackConstants.CONFIRM);
        } catch (Throwable t) {
            XLog.e("notification center: send reply", t);
        }
        stale = true;
        invalidate();
    }

    /** A button of an opened notification: an app screen closes the shade, the rest do not. */
    private void act(Item it, Notification.Action ac) {
        if (freeText(ac)) {
            reply(it, ac);
            return;
        }
        PendingIntent pi = ac.actionIntent;
        boolean screen = false;
        try {
            screen = pi.isActivity();
        } catch (Throwable ignored) {
            screen = false;
        }
        if (screen) {
            send(pi);
        } else {
            try {
                ActivityOptions o = ActivityOptions.makeBasic();
                o.setPendingIntentBackgroundActivityStartMode(
                        ActivityOptions.MODE_BACKGROUND_ACTIVITY_START_ALLOWED);
                pi.send(getContext(), 0, null, null, null, null, o.toBundle());
            } catch (Throwable t) {
                XLog.e("notification center: action", t);
            }
        }
        if (it.autoCancel && it.clearable) cancel(it.key);
        stale = true;
        invalidate();
    }

    private void open(Item it) {
        if (it.intent != null) send(it.intent);
        else Launch.collapse();
        if (it.autoCancel && it.clearable) cancel(it.key);
    }

    private void send(PendingIntent pi) {
        boolean done = false;
        Object st = Launch.starter;
        if (st != null) {
            try {
                Method m = st.getClass().getMethod("startPendingIntentDismissingKeyguard",
                        PendingIntent.class);
                m.invoke(st, pi);
                done = true;
            } catch (Throwable t) {
                XLog.e("notification center: starter", t);
            }
        }
        if (!done) {
            try {
                ActivityOptions o = ActivityOptions.makeBasic();
                o.setPendingIntentBackgroundActivityStartMode(
                        ActivityOptions.MODE_BACKGROUND_ACTIVITY_START_ALLOWED);
                pi.send(getContext(), 0, null, null, null, null, o.toBundle());
            } catch (Throwable t) {
                XLog.e("notification center: open", t);
            }
        }
        Launch.collapse();
    }
}
