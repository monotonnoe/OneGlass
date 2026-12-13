package dev.flexy.squarewidgets;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.os.SystemClock;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.widget.TextView;
import java.io.File;
import java.io.FileInputStream;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import java.util.WeakHashMap;

/* loaded from: classes.dex */
final class Grid {
    private static final int COL_PITCH = 0;
    private static final float DEFAULT_MARGIN = 0.04f;
    private static final int DOCK_PITCH_3 = 4;
    private static final int DOCK_PITCH_4 = 5;
    private static final int DOCK_Y = 6;
    private static final int FIRST_COL = 2;
    private static final int FIRST_ROW = 3;
    private static final int MAX_DEPTH = 3;
    private static final long RESET_MS = 2000;
    private static final int RESET_SAMPLES = 6;
    private static final int ROW_PITCH = 1;
    private static final String SETTINGS = "datastore/com.sec.android.app.launcher.common.prefs.preferences_pb";
    private static final long SIZE_CHECK_MS = 1000;
    private static final String SIZE_KEY = "pref_item_size_level_key";
    private static final Tally SMALLER;
    private static final Tally TALLY;
    private static float[] best;
    private static long bestSeenAt;
    private static final float[] LARGE = {0.2371f, 0.23519f, 0.1476f, 0.07906f, 0.2239f, 0.2208f, 0.922f};
    private static final float[] SMALL = {0.2285f, 0.2466f, 0.1575f, 0.0991f, 0.2218f, 0.2187f, 0.9209f};
    private static long sizeCheckedAt = -1000;
    private static long sizeFileTime = -1;
    private static long sizeFileLength = -1;
    private static int sizeLevel = -1;
    private static float[] grid = LARGE;
    private static final Map<ViewGroup, Boolean> PAGES = new WeakHashMap();

    static {
        TALLY = new Tally();
        SMALLER = new Tally();
    }

    private Grid() {
    }

    static float colPitch() {
        return grid()[COL_PITCH];
    }

    static float rowPitch() {
        return grid()[ROW_PITCH];
    }

    static float firstCol() {
        return grid()[FIRST_COL];
    }

    static float firstRow() {
        return grid()[3];
    }

    static float dockPitch3() {
        return grid()[DOCK_PITCH_3];
    }

    static float dockPitch4() {
        return grid()[DOCK_PITCH_4];
    }

    static float dockY() {
        return grid()[6];
    }

    private static float[] grid() {
        String str;
        long uptimeMillis = SystemClock.uptimeMillis();
        if (uptimeMillis - sizeCheckedAt < SIZE_CHECK_MS) {
            return grid;
        }
        sizeCheckedAt = uptimeMillis;
        int i = sizeLevel;
        sizeLevel = readSize();
        float[] fArr = (sizeLevel == 0 || sizeLevel == ROW_PITCH) ? SMALL : LARGE;
        if (i != sizeLevel || fArr != grid) {
            boolean z = fArr != grid ? ROW_PITCH : false;
            grid = fArr;
            StringBuilder append = new StringBuilder().append("1.32: One UI's icons ");
            if (sizeLevel == 0) {
                str = "small";
            } else if (sizeLevel == ROW_PITCH) {
                str = "medium";
            } else {
                str = sizeLevel == FIRST_COL ? "large" : "of unknown size";
            }
            Entry.log(append.append(str).append(" -> iOS ").append(fArr == SMALL ? "small" : "large").append("-icon grid").toString(), null);
            if (z) {
                layOutAgain();
            }
        }
        return grid;
    }

    private static int readSize() {
        try {
            Class<?> cls = Class.forName("android.app.ActivityThread");
            int i = COL_PITCH;
            Context context = (Context) cls.getMethod("currentApplication", new Class[COL_PITCH]).invoke(null, new Object[COL_PITCH]);
            if (context == null) {
                return sizeLevel;
            }
            File file = new File(context.getFilesDir(), SETTINGS);
            if (!file.isFile()) {
                return -1;
            }
            long lastModified = file.lastModified();
            long length = file.length();
            if (lastModified == sizeFileTime && length == sizeFileLength) {
                return sizeLevel;
            }
            int min = (int) Math.min(length, 1048576L);
            byte[] bArr = new byte[min];
            FileInputStream fileInputStream = new FileInputStream(file);
            while (i < min) {
                try {
                    int read = fileInputStream.read(bArr, i, min - i);
                    if (read <= 0) {
                        break;
                    }
                    i += read;
                } finally {
                }
            }
            fileInputStream.close();
            sizeFileTime = lastModified;
            sizeFileLength = length;
            int sizeIn = sizeIn(bArr, i);
            return sizeIn < 0 ? ROW_PITCH : Math.min(FIRST_COL, sizeIn);
        } catch (Throwable th) {
            return -1;
        }
    }

    private static int sizeIn(byte[] bArr, int i) {
        int[] iArr;
        long j;
        int i2 = ROW_PITCH;
        int[] iArr2 = {COL_PITCH};
        while (true) {
            int i3 = -1;
            if (iArr2[COL_PITCH] >= i) {
                return -1;
            }
            long varint = varint(bArr, iArr2, i);
            if (varint < 0) {
                return -1;
            }
            long j2 = varint & 7;
            long j3 = 2;
            if (j2 != 2) {
                if (!skip(bArr, iArr2, i, (int) j2)) {
                    return -1;
                }
            } else {
                long varint2 = varint(bArr, iArr2, i);
                if (varint2 < 0 || iArr2[COL_PITCH] + varint2 > i) {
                    break;
                }
                int i4 = (int) (iArr2[COL_PITCH] + varint2);
                long j4 = 1;
                if ((varint >>> 3) != 1) {
                    iArr = iArr2;
                } else {
                    int[] iArr3 = new int[i2];
                    iArr3[COL_PITCH] = iArr2[COL_PITCH];
                    boolean z = COL_PITCH;
                    while (true) {
                        if (iArr3[COL_PITCH] >= i4) {
                            iArr = iArr2;
                            break;
                        }
                        long varint3 = varint(bArr, iArr3, i4);
                        if (varint3 < 0) {
                            iArr = iArr2;
                            break;
                        }
                        iArr = iArr2;
                        long j5 = varint3 & 7;
                        if (j5 == j3) {
                            long varint4 = varint(bArr, iArr3, i4);
                            if (varint4 < 0 || iArr3[COL_PITCH] + varint4 > i4) {
                                break;
                            }
                            int i5 = (int) (iArr3[COL_PITCH] + varint4);
                            long j6 = varint3 >>> 3;
                            j = 1;
                            if (j6 == 1) {
                                z = (varint4 == ((long) SIZE_KEY.length()) && SIZE_KEY.equals(new String(bArr, iArr3[COL_PITCH], (int) varint4, StandardCharsets.UTF_8))) ? true : COL_PITCH;
                                j3 = 2;
                            } else {
                                j3 = 2;
                                if (j6 == 2) {
                                    int[] iArr4 = {iArr3[COL_PITCH]};
                                    while (true) {
                                        if (iArr4[COL_PITCH] >= i5) {
                                            break;
                                        }
                                        long varint5 = varint(bArr, iArr4, i5);
                                        if (varint5 < 0) {
                                            break;
                                        }
                                        if ((varint5 >>> 3) != 3 || (varint5 & 7) != 0) {
                                            if (!skip(bArr, iArr4, i5, (int) (varint5 & 7))) {
                                                break;
                                            }
                                        } else {
                                            i3 = (int) varint(bArr, iArr4, i5);
                                            break;
                                        }
                                    }
                                }
                            }
                            iArr3[COL_PITCH] = i5;
                            j4 = j;
                            iArr2 = iArr;
                        } else {
                            j = j4;
                            if (!skip(bArr, iArr3, i4, (int) j5)) {
                                break;
                            }
                            j4 = j;
                            iArr2 = iArr;
                        }
                    }
                    if (z && i3 >= 0) {
                        return i3;
                    }
                }
                iArr[COL_PITCH] = i4;
                iArr2 = iArr;
                i2 = ROW_PITCH;
            }
        }
        return -1;
    }

    private static boolean skip(byte[] bArr, int[] iArr, int i, int i2) {
        if (i2 == 0) {
            return varint(bArr, iArr, i) >= 0;
        }
        if (i2 == ROW_PITCH) {
            iArr[COL_PITCH] = iArr[COL_PITCH] + 8;
        } else if (i2 == DOCK_PITCH_4) {
            iArr[COL_PITCH] = iArr[COL_PITCH] + DOCK_PITCH_3;
        } else {
            if (i2 != FIRST_COL) {
                return false;
            }
            long varint = varint(bArr, iArr, i);
            if (varint < 0) {
                return false;
            }
            iArr[COL_PITCH] = iArr[COL_PITCH] + ((int) varint);
        }
        return iArr[COL_PITCH] <= i;
    }

    private static long varint(byte[] bArr, int[] iArr, int i) {
        long j = 0;
        for (int i2 = COL_PITCH; i2 < 64 && iArr[COL_PITCH] < i; i2 += 7) {
            int i3 = iArr[COL_PITCH];
            iArr[COL_PITCH] = i3 + ROW_PITCH;
            j |= (r4 & 127) << i2;
            if ((bArr[i3] & 255 & 128) == 0) {
                return j;
            }
        }
        return -1L;
    }

    static float[] metrics(ViewGroup viewGroup, View view) {
        float[] iconMetrics;
        float[] fArr = best;
        if (fArr != null) {
            return fArr;
        }
        iconMetrics = Entry.iconMetrics(viewGroup, view);
        return iconMetrics;
    }

    static float[] child(View view, float[] fArr) {
        float[] picture;
        ViewParent parent = view.getParent();
        if (parent instanceof ViewGroup) {
            PAGES.put((ViewGroup) parent, Boolean.TRUE);
        }
        if (fArr != null && fArr.length >= FIRST_COL && fArr[ROW_PITCH] > 0.0f && (picture = picture(view, 0.0f, COL_PITCH)) != null) {
            sample(Math.round(picture[COL_PITCH]), picture[ROW_PITCH], fArr[COL_PITCH]);
        }
        float[] fArr2 = best;
        return fArr2 != null ? fArr2 : fArr;
    }

    private static void sample(int i, float f, float f2) {
        if (i <= 0) {
            return;
        }
        long uptimeMillis = SystemClock.uptimeMillis();
        int max = Math.max(COL_PITCH, Math.round(f2 - f));
        if (i > TALLY.tile) {
            TALLY.restart(i);
            SMALLER.restart(-1);
        }
        if (i == TALLY.tile) {
            TALLY.add(max, f);
            bestSeenAt = uptimeMillis;
            SMALLER.restart(-1);
        } else {
            if (i > SMALLER.tile) {
                SMALLER.restart(i);
            }
            if (i == SMALLER.tile) {
                SMALLER.add(max, f);
            }
            if (SMALLER.count >= 6 && uptimeMillis - bestSeenAt > RESET_MS) {
                TALLY.copy(SMALLER);
                SMALLER.restart(-1);
                bestSeenAt = uptimeMillis;
            }
        }
        float[] fArr = best;
        float[] icon = TALLY.icon();
        if (icon == null) {
            return;
        }
        if (fArr == null || Math.abs(fArr[COL_PITCH] - icon[COL_PITCH]) > 0.5f || Math.abs(fArr[ROW_PITCH] - icon[ROW_PITCH]) > 0.5f) {
            best = icon;
            Entry.log("1.31: icon for every page: top " + Math.round(icon[COL_PITCH]) + ", size " + Math.round(icon[ROW_PITCH]) + " (picture " + TALLY.tile + " px, margin " + TALLY.margin() + (fArr == null ? "" : "; was top " + Math.round(fArr[COL_PITCH]) + ", size " + Math.round(fArr[ROW_PITCH])) + ")", null);
            layOutAgain();
        }
    }

    private static final class Tally {
        int count;
        final Map<Integer, int[]> margins;
        int tile;
        float top;

        private Tally() {
            this.tile = -1;
            this.margins = new HashMap();
        }

        void restart(int i) {
            this.tile = i;
            this.count = Grid.COL_PITCH;
            this.margins.clear();
        }

        void add(int i, float f) {
            this.count += Grid.ROW_PITCH;
            this.top = f;
            int[] iArr = this.margins.get(Integer.valueOf(i));
            if (iArr != null) {
                iArr[Grid.COL_PITCH] = iArr[Grid.COL_PITCH] + Grid.ROW_PITCH;
            } else {
                this.margins.put(Integer.valueOf(i), new int[]{Grid.ROW_PITCH});
            }
        }

        void copy(Tally tally) {
            this.tile = tally.tile;
            this.count = tally.count;
            this.top = tally.top;
            this.margins.clear();
            for (Map.Entry<Integer, int[]> entry : tally.margins.entrySet()) {
                this.margins.put(entry.getKey(), new int[]{entry.getValue()[Grid.COL_PITCH]});
            }
        }

        int margin() {
            int i = -1;
            int i2 = Grid.COL_PITCH;
            for (Map.Entry<Integer, int[]> entry : this.margins.entrySet()) {
                int intValue = entry.getKey().intValue();
                int i3 = entry.getValue()[Grid.COL_PITCH];
                if (intValue > Grid.ROW_PITCH && (i3 > i2 || (i3 == i2 && intValue < i))) {
                    i2 = i3;
                    i = intValue;
                }
            }
            return i >= 0 ? i : Math.round(this.tile * Grid.DEFAULT_MARGIN);
        }

        float[] icon() {
            if (this.tile <= 0 || this.count == 0) {
                return null;
            }
            float min = Math.min(margin(), this.tile / 3);
            return new float[]{this.top + min, this.tile - (min * 2.0f)};
        }
    }

    private static float[] picture(View view, float f, int i) {
        if (view.getVisibility() != 0) {
            return null;
        }
        boolean z = view instanceof TextView;
        if (z) {
            Drawable drawable = ((TextView) view).getCompoundDrawables()[ROW_PITCH];
            if (drawable == null || drawable.getBounds().isEmpty()) {
                return null;
            }
            return new float[]{drawable.getBounds().height(), view.getPaddingTop() + f};
        }
        if (i >= 3 || !(view instanceof ViewGroup)) {
            return null;
        }
        ViewGroup viewGroup = (ViewGroup) view;
        for (int i2 = COL_PITCH; i2 < viewGroup.getChildCount(); i2 += ROW_PITCH) {
            float[] picture = picture(viewGroup.getChildAt(i2), r0.getTop() + f, i + ROW_PITCH);
            if (picture != null) {
                return picture;
            }
        }
        return null;
    }

    private static void layOutAgain() {
        Iterator it = new ArrayList(Entry.FRAME.keySet()).iterator();
        while (it.hasNext()) {
            View view = (View) it.next();
            if (view != null) {
                view.post(new Relayout(view));
            }
        }
        Iterator it2 = new ArrayList(PAGES.keySet()).iterator();
        while (it2.hasNext()) {
            ViewGroup viewGroup = (ViewGroup) it2.next();
            if (viewGroup != null) {
                viewGroup.post(new Relayout(viewGroup));
                View rootView = viewGroup.getRootView();
                if (rootView != null) {
                    docks(rootView, COL_PITCH);
                }
            }
        }
    }

    private static void docks(View view, int i) {
        if (view.getClass().getName().endsWith("HotseatCellLayout")) {
            view.post(new Relayout(view));
            return;
        }
        if (i >= 14 || !(view instanceof ViewGroup)) {
            return;
        }
        ViewGroup viewGroup = (ViewGroup) view;
        for (int i2 = COL_PITCH; i2 < viewGroup.getChildCount(); i2 += ROW_PITCH) {
            docks(viewGroup.getChildAt(i2), i + ROW_PITCH);
        }
    }

    private static final class Relayout implements Runnable {
        private final View view;

        Relayout(View view) {
            this.view = view;
        }

        @Override // java.lang.Runnable
        public void run() {
            this.view.requestLayout();
        }
    }
}
