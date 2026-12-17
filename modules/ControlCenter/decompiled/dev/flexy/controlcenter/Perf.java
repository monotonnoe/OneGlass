package dev.flexy.controlcenter;

import android.graphics.HardwareRenderer;
import android.graphics.HardwareRendererObserver;
import android.os.Build;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.os.SystemClock;
import android.view.Choreographer;
import android.view.FrameMetrics;
import android.view.View;
import android.view.ViewTreeObserver;
import java.lang.ref.WeakReference;
import java.lang.reflect.Field;

/* loaded from: classes.dex */
final class Perf {
    static final int ARM_FAILED = 4;
    static final int ARM_NEW = 2;
    static final int ARM_NONE = 0;
    static final int ARM_SAME = 1;
    static final int ARM_UNKNOWN = 3;
    static final int BACKDROP = 17;
    static final int BAR_TOUCH = 5;
    static final int CLOSE = 2;
    static final int CONTROLS = 13;
    static final int DRAW = 11;
    static final int EXPANSION = 0;
    static final int GLASS = 18;
    static final int GUARD = 8;
    static final int HEADER = 4;
    static final int HOOK = 7;
    static final int LAYOUT = 10;
    static final int MEASURE = 9;
    static final int OPEN = 1;
    private static final int PH = 10;
    static final int RECORD = 15;
    static final int REFRESH = 14;
    static final int ROOT_VIS = 2;
    static final int SHADE_STATE = 6;
    static final int SLIDE = 3;
    static final int SPLIT = 1;
    static final int TILES = 16;
    private static final int TOP = 3;
    static final int TOUCH = 12;
    private static boolean active;
    private static volatile int armState;
    private static volatile long armedAt;
    private static Field attachInfoField;
    private static int dropped;
    private static volatile int endLayouts;
    private static volatile String endNote;
    private static volatile boolean endShown;
    private static volatile int endSplit;
    private static volatile int endTurns;
    private static volatile int endedEp;
    private static volatile long epEnd;
    private static volatile int epId;
    private static volatile int epKind;
    private static int epLayouts;
    private static boolean epShown;
    private static volatile long epStart;
    private static int epTurns;
    private static boolean failed;
    private static long firstVsync;
    private static Handler frames;
    private static int kind;
    private static long lastVsync;
    private static volatile boolean metricsFailed;
    private static int nFrames;
    private static volatile int outsideAtBegin;
    private static int over16;
    private static int over50;
    private static int over8;
    private static volatile int rawAtBegin;
    private static volatile int rawCalls;
    private static volatile int rawOutside;
    private static boolean rearm;
    private static Field rendererField;
    private static boolean rendererLookupFailed;
    private static boolean reported;
    private static volatile int ringSeq;
    private static int statsEp;
    private static int topCount;
    private static volatile int tvEndFrames;
    private static volatile int tvEndOver12;
    private static volatile int tvEndOver25;
    private static volatile long tvEndSpan;
    private static volatile int tvEndTopCount;
    private static long tvFirst;
    private static int tvFrames;
    private static int tvOver12;
    private static int tvOver25;
    private static long tvPrev;
    private static int tvTopCount;
    private static final String[] NAMES = {"hook.expansion", "hook.split", "hook.rootVisibility", "hook.slide", "hook.header", "hook.statusBarTouch", "hook.shadeState", "hook.other", "host.guard", "measure", "layout", "draw", "touch", "controls", "refresh", "record.hidden", "tiles", "backdrop", "glass.prewarm"};
    private static final Thread MAIN = Looper.getMainLooper().getThread();
    private static final Handler UI = new Handler(Looper.getMainLooper());
    static final int N = 19;
    private static final long[] acc = new long[N];
    private static final long[] epSum = new long[N];
    private static final long[] epMax = new long[N];
    private static final int[] epCalls = new int[N];
    private static long lastMarkVsync = Long.MIN_VALUE;
    private static final int RING = 128;
    private static final long[] ringVsync = new long[RING];
    private static final long[] ring = new long[2432];
    private static int curSlot = -1;
    private static final long[] endSum = new long[N];
    private static final long[] endMax = new long[N];
    private static final int[] endCalls = new int[N];
    private static final long[] phaseSum = new long[10];
    private static final String[] PH_NAMES = {"input", "anim", "layout", "draw", "sync", "cmd", "swap", "gpu", "delay", "total"};
    private static final long[] topPh = new long[30];
    private static final long[] topVsync = new long[3];
    private static final long[] topOurs = new long[57];
    private static final boolean[] topMatched = new boolean[3];
    private static final long[] scratchPh = new long[10];
    private static long saidOpen = -4611686018427387904L;
    private static long saidClose = -4611686018427387904L;
    private static WeakReference<View> markView = new WeakReference<>(null);
    private static WeakReference<Object> lastRenderer = new WeakReference<>(null);
    private static final long[] tvTop = new long[3];
    private static final long[] tvTopAt = new long[3];
    private static final long[] tvTopOurs = new long[57];
    private static final long[] tvEndTop = new long[3];
    private static final long[] tvEndTopAt = new long[3];
    private static final long[] tvEndTopOurs = new long[57];
    private static final ViewTreeObserver.OnPreDrawListener MARK = new ViewTreeObserver.OnPreDrawListener() { // from class: dev.flexy.controlcenter.Perf.1
        @Override // android.view.ViewTreeObserver.OnPreDrawListener
        public boolean onPreDraw() {
            Perf.frame();
            return true;
        }
    };
    private static final Runnable END = new Runnable() { // from class: dev.flexy.controlcenter.Perf.2
        @Override // java.lang.Runnable
        public void run() {
            Perf.endEpisode();
        }
    };
    private static final Runnable FLUSH = new Runnable() { // from class: dev.flexy.controlcenter.Perf.3
        @Override // java.lang.Runnable
        public void run() {
            try {
                int i = Perf.endedEp;
                if (Perf.statsEp == i) {
                    if (!Perf.reported) {
                        Perf.report();
                    }
                } else if (Perf.statsEp < i) {
                    Perf.reset(i);
                    Perf.report();
                }
            } catch (Throwable th) {
            }
        }
    };
    private static long seenVsync = Long.MIN_VALUE;

    private Perf() {
    }

    static long t() {
        return System.nanoTime();
    }

    static void end(int i, long j) {
        if (Thread.currentThread() == MAIN) {
            long nanoTime = System.nanoTime() - j;
            long[] jArr = acc;
            jArr[i] = jArr[i] + nanoTime;
            count(i, nanoTime);
        }
    }

    static void endDraw(long j) {
        if (Thread.currentThread() == MAIN) {
            long nanoTime = System.nanoTime() - j;
            int i = curSlot;
            if (i >= 0) {
                long[] jArr = ring;
                int i2 = (i * N) + DRAW;
                jArr[i2] = jArr[i2] + nanoTime;
            } else {
                long[] jArr2 = acc;
                jArr2[DRAW] = jArr2[DRAW] + nanoTime;
            }
            count(DRAW, nanoTime);
        }
    }

    private static void count(int i, long j) {
        if (active) {
            long[] jArr = epSum;
            jArr[i] = jArr[i] + j;
            int[] iArr = epCalls;
            iArr[i] = iArr[i] + 1;
            if (j > epMax[i]) {
                epMax[i] = j;
            }
        }
    }

    static void laidOut(boolean z) {
        if (active) {
            epLayouts++;
            if (z) {
                epTurns++;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void frame() {
        long j;
        try {
            if (rearm && active) {
                rearmNow();
            }
            try {
                j = Choreographer.getInstance().getFrameTimeNanos();
            } catch (Throwable th) {
                j = -1;
            }
            if (j == -1 || j != lastMarkVsync) {
                lastMarkVsync = j;
                int i = ringSeq;
                int i2 = i & 127;
                int i3 = i2 * N;
                for (int i4 = 0; i4 < N; i4++) {
                    ring[i3 + i4] = acc[i4];
                    acc[i4] = 0;
                }
                ringVsync[i2] = j;
                curSlot = i2;
                ringSeq = i + 1;
                if (!active || j == -1) {
                    return;
                }
                traversal(j, i3);
            }
        } catch (Throwable th2) {
        }
    }

    private static void traversal(long j, int i) {
        int i2 = tvFrames;
        tvFrames = i2 + 1;
        if (i2 == 0) {
            tvFirst = j;
            tvPrev = j;
            return;
        }
        long j2 = j - tvPrev;
        tvPrev = j;
        if (j2 > 0 && j2 < 250000000) {
            if (j2 > 12500000) {
                tvOver12++;
            }
            if (j2 > 25000000) {
                tvOver25++;
            }
            int i3 = tvTopCount;
            while (i3 > 0 && tvTop[i3 - 1] < j2) {
                i3--;
            }
            if (i3 < 3) {
                for (int min = Math.min(tvTopCount, 2); min > i3; min--) {
                    tvTop[min] = tvTop[min - 1];
                    tvTopAt[min] = tvTopAt[min - 1];
                    System.arraycopy(tvTopOurs, (min - 1) * N, tvTopOurs, min * N, N);
                }
                tvTop[i3] = j2;
                tvTopAt[i3] = j;
                System.arraycopy(ring, i, tvTopOurs, i3 * N, N);
                if (tvTopCount < 3) {
                    tvTopCount++;
                }
            }
        }
    }

    static void statusBarDown() {
        try {
            if (!active) {
                begin(1);
            }
        } catch (Throwable th) {
            fail(th);
        }
    }

    static void pull(float f, float f2) {
        try {
            if (f > 0.0f || f2 <= 0.0f) {
                if (f >= 1.0f && f2 < 1.0f) {
                    begin(2);
                }
            } else if (!active || kind != 1) {
                begin(1);
            }
            if (active) {
                if (CCHost.shown()) {
                    epShown = true;
                }
                if (kind == 1 && f2 >= 1.0f && f < 1.0f) {
                    UI.removeCallbacks(END);
                    UI.postDelayed(END, 700L);
                } else if (f2 <= 0.0f && f > 0.0f) {
                    UI.removeCallbacks(END);
                    UI.postDelayed(END, 150L);
                } else if (kind == 1 && f2 < 1.0f && f >= 1.0f) {
                    UI.removeCallbacks(END);
                }
            }
        } catch (Throwable th) {
            fail(th);
        }
    }

    private static void begin(int i) {
        if (active) {
            endEpisode();
        }
        if (!failed && frames() != null) {
            active = true;
            kind = i;
            for (int i2 = 0; i2 < N; i2++) {
                epSum[i2] = 0;
                epMax[i2] = 0;
                epCalls[i2] = 0;
            }
            epLayouts = 0;
            epTurns = 0;
            epShown = false;
            tvFrames = 0;
            tvOver12 = 0;
            tvOver25 = 0;
            tvTopCount = 0;
            epKind = i;
            epEnd = 0L;
            epStart = System.nanoTime() - 20000000;
            epId++;
            rearm = true;
            armState = 0;
            armedAt = 0L;
            rawAtBegin = rawCalls;
            outsideAtBegin = rawOutside;
            SystemBlur.perfBegin();
            CCView current = ControlCenter.current();
            if (current != null) {
                current.perfBegin();
            }
            UI.removeCallbacks(END);
            UI.postDelayed(END, 5000L);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void endEpisode() {
        if (active) {
            active = false;
            UI.removeCallbacks(END);
            for (int i = 0; i < N; i++) {
                endSum[i] = epSum[i];
                endMax[i] = epMax[i];
                endCalls[i] = epCalls[i];
            }
            endLayouts = epLayouts;
            endTurns = epTurns;
            int i2 = tvTopCount;
            System.arraycopy(tvTop, 0, tvEndTop, 0, 3);
            for (int i3 = 0; i3 < 3; i3++) {
                tvEndTopAt[i3] = tvTopAt[i3] - tvFirst;
            }
            System.arraycopy(tvTopOurs, 0, tvEndTopOurs, 0, 57);
            tvEndTopCount = i2;
            tvEndFrames = tvFrames;
            tvEndSpan = tvFrames > 1 ? tvPrev - tvFirst : 0L;
            tvEndOver12 = tvOver12;
            tvEndOver25 = tvOver25;
            CCView current = ControlCenter.current();
            endShown = epShown || CCHost.shown();
            endSplit = ControlCenter.splitState;
            String perfNote = current != null ? current.perfNote() : null;
            String perfNote2 = SystemBlur.perfNote();
            endNote = perfNote == null ? perfNote2 : perfNote + "; " + perfNote2;
            epEnd = System.nanoTime();
            endedEp = epId;
            Handler handler = frames;
            if (handler != null) {
                handler.removeCallbacks(FLUSH);
                handler.postDelayed(FLUSH, 300L);
            }
        }
    }

    private static Handler frames() {
        if (frames == null && !failed) {
            try {
                HandlerThread handlerThread = new HandlerThread("CCFrames", 10);
                handlerThread.start();
                frames = new Handler(handlerThread.getLooper());
            } catch (Throwable th) {
                fail(th);
            }
        }
        return frames;
    }

    static void attach(View view) {
        try {
            view.getViewTreeObserver().removeOnPreDrawListener(MARK);
            view.getViewTreeObserver().addOnPreDrawListener(MARK);
        } catch (Throwable th) {
            fail(th);
        }
        markView = new WeakReference<>(view);
        if (!failed && arm(view)) {
            XLog.debug("frames: watching the shade window's renderer (an observer, armed again at each opening and closing)");
        }
    }

    private static void rearmNow() {
        View rootView;
        View view = markView.get();
        if (view != null && view.isAttachedToWindow() && view.getWindowVisibility() == 0 && (rootView = view.getRootView()) != null && rootView.getVisibility() == 0) {
            rearm = false;
            if (arm(view)) {
                armedAt = System.nanoTime();
            }
        }
    }

    private static boolean arm(View view) {
        Handler frames2 = frames();
        if (frames2 == null || failed) {
            return false;
        }
        try {
            Object renderer = renderer(view);
            Object obj = lastRenderer.get();
            if (renderer == null) {
                armState = 3;
                throw new IllegalStateException("the shade window has no renderer");
            }
            armState = (obj == null || obj == renderer) ? 1 : 2;
            Hw.arm(obj, renderer, frames2);
            lastRenderer = new WeakReference<>(renderer);
            metricsFailed = false;
            return true;
        } catch (Throwable th) {
            armState = 4;
            if (!metricsFailed) {
                metricsFailed = true;
                XLog.e("frames: no frame metrics (the shade window's traversals only)", th);
            }
            return false;
        }
    }

    private static final class Hw {
        private static final HardwareRendererObserver.OnFrameMetricsAvailableListener LISTENER = new HardwareRendererObserver.OnFrameMetricsAvailableListener() { // from class: dev.flexy.controlcenter.Perf.Hw.1
            public void onFrameMetricsAvailable(int i) {
                try {
                    FrameMetrics frameMetrics = Hw.metrics;
                    if (frameMetrics != null) {
                        Perf.onFrame(frameMetrics, i);
                    }
                } catch (Throwable th) {
                }
            }
        };
        private static FrameMetrics metrics;
        private static HardwareRendererObserver observer;

        private Hw() {
        }

        static void arm(Object obj, Object obj2, Handler handler) {
            HardwareRendererObserver hardwareRendererObserver = observer;
            if (hardwareRendererObserver != null && (obj instanceof HardwareRenderer)) {
                try {
                    ((HardwareRenderer) obj).removeObserver(hardwareRendererObserver);
                } catch (Throwable th) {
                }
            }
            observer = null;
            if (metrics == null) {
                metrics = new FrameMetrics();
            }
            HardwareRendererObserver hardwareRendererObserver2 = new HardwareRendererObserver(LISTENER, metrics.mTimingData, handler, false);
            ((HardwareRenderer) obj2).addObserver(hardwareRendererObserver2);
            observer = hardwareRendererObserver2;
        }
    }

    private static Object renderer(View view) {
        if (rendererLookupFailed) {
            return null;
        }
        try {
            if (attachInfoField == null) {
                Field declaredField = View.class.getDeclaredField("mAttachInfo");
                declaredField.setAccessible(true);
                attachInfoField = declaredField;
            }
            Object obj = attachInfoField.get(view);
            if (obj == null) {
                return null;
            }
            if (rendererField == null) {
                Field declaredField2 = obj.getClass().getDeclaredField("mThreadedRenderer");
                declaredField2.setAccessible(true);
                rendererField = declaredField2;
            }
            return rendererField.get(obj);
        } catch (Throwable th) {
            rendererLookupFailed = true;
            return null;
        }
    }

    static void detach(View view) {
        try {
            view.getViewTreeObserver().removeOnPreDrawListener(MARK);
        } catch (Throwable th) {
        }
    }

    private static void fail(Throwable th) {
        if (!failed) {
            failed = true;
            XLog.e("frames: diagnostics off", th);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void onFrame(FrameMetrics frameMetrics, int i) {
        rawCalls++;
        long metric = frameMetrics.getMetric(DRAW);
        if (metric != seenVsync) {
            seenVsync = metric;
            int i2 = epId;
            if (i2 != statsEp) {
                if (!reported && nFrames > 0 && statsEp == endedEp) {
                    report();
                }
                reset(i2);
            }
            long j = epStart;
            long j2 = epEnd;
            if (i2 == 0 || reported || metric < j || (j2 != 0 && metric > j2)) {
                rawOutside++;
                return;
            }
            dropped += i;
            long[] jArr = scratchPh;
            jArr[0] = frameMetrics.getMetric(1);
            jArr[1] = frameMetrics.getMetric(2);
            jArr[2] = frameMetrics.getMetric(3);
            jArr[3] = frameMetrics.getMetric(4);
            jArr[4] = frameMetrics.getMetric(BAR_TOUCH);
            jArr[BAR_TOUCH] = frameMetrics.getMetric(SHADE_STATE);
            jArr[SHADE_STATE] = frameMetrics.getMetric(HOOK);
            jArr[HOOK] = Build.VERSION.SDK_INT >= 31 ? frameMetrics.getMetric(TOUCH) : 0L;
            jArr[GUARD] = frameMetrics.getMetric(0);
            jArr[MEASURE] = frameMetrics.getMetric(GUARD);
            for (int i3 = 0; i3 < 10; i3++) {
                long[] jArr2 = phaseSum;
                jArr2[i3] = jArr2[i3] + Math.max(0L, jArr[i3]);
            }
            long j3 = jArr[MEASURE];
            if (nFrames == 0) {
                firstVsync = metric;
            }
            lastVsync = metric;
            nFrames++;
            if (j3 > 8333333) {
                over8++;
            }
            if (j3 > 16666666) {
                over16++;
            }
            if (j3 > 50000000) {
                over50++;
            }
            int i4 = topCount;
            while (i4 > 0 && topPh[((i4 - 1) * 10) + MEASURE] < j3) {
                i4--;
            }
            if (i4 < 3) {
                for (int min = Math.min(topCount, 2); min > i4; min--) {
                    System.arraycopy(topPh, (min - 1) * 10, topPh, min * 10, 10);
                    System.arraycopy(topOurs, (min - 1) * N, topOurs, min * N, N);
                    topVsync[min] = topVsync[min - 1];
                    topMatched[min] = topMatched[min - 1];
                }
                System.arraycopy(jArr, 0, topPh, i4 * 10, 10);
                topVsync[i4] = metric;
                topMatched[i4] = false;
                int i5 = ringSeq;
                int i6 = 1;
                while (true) {
                    if (i6 > RING) {
                        break;
                    }
                    int i7 = (i5 - i6) & 127;
                    if (ringVsync[i7] != metric) {
                        i6++;
                    } else {
                        System.arraycopy(ring, i7 * N, topOurs, i4 * N, N);
                        topMatched[i4] = true;
                        break;
                    }
                }
                if (topCount < 3) {
                    topCount++;
                }
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void reset(int i) {
        statsEp = i;
        reported = false;
        nFrames = 0;
        over8 = 0;
        over16 = 0;
        over50 = 0;
        dropped = 0;
        topCount = 0;
        for (int i2 = 0; i2 < 10; i2++) {
            phaseSum[i2] = 0;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void report() {
        String str;
        reported = true;
        int i = epKind;
        long uptimeMillis = SystemClock.uptimeMillis();
        if (i == 1) {
            if (uptimeMillis - saidOpen >= 3000) {
                saidOpen = uptimeMillis;
            } else {
                return;
            }
        } else if (uptimeMillis - saidClose >= 3000) {
            saidClose = uptimeMillis;
        } else {
            return;
        }
        StringBuilder sb = new StringBuilder(1200);
        sb.append("frames, ").append(i == 1 ? "open" : "close").append(" (").append(endShown ? "Control Center shown" : "not shown").append(", split ").append(endSplit).append("): ");
        sb.append(nFrames).append(" frames over ");
        ms(sb, lastVsync - firstVsync);
        sb.append(" ms");
        if (dropped > 0) {
            sb.append(" (").append(dropped).append(" not reported)");
        }
        if (nFrames == 0) {
            sb.append(metricsFailed ? " (no frame metrics)" : "");
        }
        int i2 = armState;
        sb.append(" [metrics ");
        if (i2 == 0) {
            sb.append("not armed (shade window not seen visible)");
        } else if (i2 == 4) {
            sb.append("arming failed");
        } else {
            sb.append("armed");
            long j = armedAt;
            if (j != 0 && j >= epStart) {
                sb.append(" at +").append((j - epStart) / 1000000).append(" ms");
            }
            if (i2 == 2) {
                str = ", new renderer";
            } else {
                str = i2 == 1 ? ", same renderer" : ", renderer ?";
            }
            sb.append(str);
        }
        sb.append(", callbacks ").append(rawCalls - rawAtBegin).append(" (outside ").append(rawOutside - outsideAtBegin).append(")]");
        sb.append(": ").append(over8).append(" over 8.3 ms, ").append(over16).append(" over 16.7, ").append(over50).append(" over 50, longest ");
        ms(sb, topCount > 0 ? topPh[MEASURE] : 0L);
        sb.append(" ms; phases in all:");
        int i3 = 0;
        while (i3 < MEASURE) {
            sb.append(i3 == 0 ? " " : ", ").append(PH_NAMES[i3]).append(' ');
            ms(sb, phaseSum[i3]);
            i3++;
        }
        sb.append("; worst:");
        for (int i4 = 0; i4 < topCount; i4++) {
            sb.append(" [+");
            sb.append((topVsync[i4] - firstVsync) / 1000000).append(" ms ");
            ms(sb, topPh[(i4 * 10) + MEASURE]);
            sb.append(" =");
            int i5 = 0;
            while (i5 < MEASURE) {
                sb.append(i5 == 0 ? " " : ", ").append(PH_NAMES[i5]).append(' ');
                ms(sb, topPh[(i4 * 10) + i5]);
                i5++;
            }
            if (!topMatched[i4]) {
                sb.append("; ours ?]");
            } else {
                long j2 = 0;
                for (int i6 = 0; i6 < N; i6++) {
                    j2 += topOurs[(i4 * N) + i6];
                }
                sb.append("; ours ");
                ms(sb, j2);
                boolean z = true;
                for (int i7 = 0; i7 < N; i7++) {
                    long j3 = topOurs[(i4 * N) + i7];
                    if (j3 >= 50000) {
                        sb.append(z ? ": " : ", ").append(NAMES[i7]).append(' ');
                        ms(sb, j3);
                        z = false;
                    }
                }
                sb.append(']');
            }
        }
        int i8 = tvEndFrames;
        sb.append("; shade window drawn ").append(i8).append(" times");
        if (i8 > 1) {
            sb.append(" over ");
            ms(sb, tvEndSpan);
            sb.append(" ms, gaps: ").append(tvEndOver12).append(" over 12.5 ms, ").append(tvEndOver25).append(" over 25");
            int i9 = tvEndTopCount;
            int i10 = 0;
            while (i10 < i9) {
                sb.append(i10 == 0 ? ", longest [+" : " [+").append(tvEndTopAt[i10] / 1000000).append(" ms ");
                ms(sb, tvEndTop[i10]);
                long j4 = 0;
                for (int i11 = 0; i11 < N; i11++) {
                    j4 += tvEndTopOurs[(i10 * N) + i11];
                }
                sb.append(" ms; ours ");
                ms(sb, j4);
                boolean z2 = true;
                for (int i12 = 0; i12 < N; i12++) {
                    long j5 = tvEndTopOurs[(i10 * N) + i12];
                    if (j5 >= 50000) {
                        sb.append(z2 ? ": " : ", ").append(NAMES[i12]).append(' ');
                        ms(sb, j5);
                        z2 = false;
                    }
                }
                sb.append(']');
                i10++;
            }
        }
        sb.append("; ours in all:");
        boolean z3 = false;
        for (int i13 = 0; i13 < N; i13++) {
            if (endCalls[i13] != 0) {
                sb.append(z3 ? ", " : " ").append(NAMES[i13]).append(' ');
                ms(sb, endSum[i13]);
                sb.append(" ms/").append(endCalls[i13]).append(" (max ");
                ms(sb, endMax[i13]);
                sb.append(')');
                z3 = true;
            }
        }
        if (!z3) {
            sb.append(" nothing");
        }
        sb.append("; Control Center laid out ").append(endLayouts);
        if (endTurns > 0) {
            sb.append(" (turned ").append(endTurns).append(')');
        }
        String str2 = endNote;
        if (str2 != null) {
            sb.append("; ").append(str2);
        }
        XLog.debug(sb.toString());
    }

    private static void ms(StringBuilder sb, long j) {
        if (j < 0) {
            j = 0;
        }
        long j2 = (50000 + j) / 100000;
        sb.append(j2 / 10).append('.').append(j2 % 10);
    }
}
