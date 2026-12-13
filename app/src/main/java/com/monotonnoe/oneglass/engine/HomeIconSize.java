package com.monotonnoe.oneglass.engine;

import android.content.Context;
import android.os.SystemClock;

import java.io.File;
import java.io.FileInputStream;
import java.io.InputStream;

/**
 * One UI Home's icon size (Home screen settings: small, medium, large), read in the launcher's
 * own process from its settings store: {@code files/datastore/com.sec.android.app.launcher.
 * common.prefs.preferences_pb}, key {@code pref_item_size_level_key} (One UI's
 * {@code CommonSettingsDataSource.ItemSizeLevel}: 0 small, 1 medium, 2 large; medium when unset).
 */
final class HomeIconSize {
    static final int UNKNOWN = -1;
    static final int SMALL = 0;
    static final int MEDIUM = 1;
    static final int LARGE = 2;

    private static final String FILE = "datastore/com.sec.android.app.launcher.common.prefs.preferences_pb";
    private static final String KEY = "pref_item_size_level_key";
    /** The file is looked at no more often than this. */
    private static final long CHECK_MS = 1000;

    private static long checkedAt = -CHECK_MS;
    private static long fileTime = -1;
    private static long fileLength = -1;
    private static int level = UNKNOWN;

    private HomeIconSize() {
    }

    /** The launcher's icon size, or {@link #UNKNOWN} when its settings cannot be read. */
    static int level(Context context) {
        long now = SystemClock.uptimeMillis();
        if (context == null || now - checkedAt < CHECK_MS) return level;
        checkedAt = now;
        try {
            File f = new File(context.getFilesDir(), FILE);
            if (!f.isFile()) {
                if (level != UNKNOWN) XLog.i("dock: One UI's icon size setting is gone");
                fileTime = -1;
                level = UNKNOWN;
                return level;
            }
            long t = f.lastModified();
            long n = f.length();
            if (t == fileTime && n == fileLength) return level;
            fileTime = t;
            fileLength = n;
            byte[] b = new byte[(int) Math.min(n, 1 << 20)];
            int got = 0;
            try (InputStream in = new FileInputStream(f)) {
                int r;
                while (got < b.length && (r = in.read(b, got, b.length - got)) > 0) got += r;
            }
            int v = find(b, got);
            int was = level;
            level = v < 0 ? MEDIUM : Math.max(SMALL, Math.min(LARGE, v));
            if (was != level) {
                XLog.i("dock: One UI's icon size " + (level == SMALL ? "small" : level == LARGE ? "large" : "medium")
                        + (v < 0 ? " (not set)" : ""));
            }
        } catch (Throwable t) {
            // Direct boot or no access: the icons' own size decides.
            level = UNKNOWN;
        }
        return level;
    }

    /** The integer under KEY in a PreferenceMap message, or -1. */
    private static int find(byte[] b, int end) {
        int[] p = {0};
        while (p[0] < end) {
            long tag = varint(b, p, end);
            if (tag < 0) return -1;
            if ((tag & 7) != 2) {
                if (!skip(b, p, end, (int) (tag & 7))) return -1;
                continue;
            }
            int len = (int) varint(b, p, end);
            int entryEnd = p[0] + len;
            if (len < 0 || entryEnd > end) return -1;
            if ((tag >>> 3) == 1) {
                int v = entry(b, p[0], entryEnd);
                if (v >= 0) return v;
            }
            p[0] = entryEnd;
        }
        return -1;
    }

    /** A map entry: {1: key, 2: Value}; the Value's integer (field 3) when the key is KEY. */
    private static int entry(byte[] b, int start, int end) {
        int[] p = {start};
        boolean ours = false;
        int value = -1;
        while (p[0] < end) {
            long tag = varint(b, p, end);
            if (tag < 0) return -1;
            int field = (int) (tag >>> 3);
            int type = (int) (tag & 7);
            if (type == 2) {
                int len = (int) varint(b, p, end);
                int e = p[0] + len;
                if (len < 0 || e > end) return -1;
                if (field == 1) {
                    ours = len == KEY.length() && KEY.equals(new String(b, p[0], len, java.nio.charset.StandardCharsets.UTF_8));
                } else if (field == 2) {
                    int[] q = {p[0]};
                    while (q[0] < e) {
                        long t = varint(b, q, e);
                        if (t < 0) break;
                        if ((t >>> 3) == 3 && (t & 7) == 0) {
                            value = (int) varint(b, q, e);
                            break;
                        }
                        if (!skip(b, q, e, (int) (t & 7))) break;
                    }
                }
                p[0] = e;
            } else if (!skip(b, p, end, type)) {
                return -1;
            }
        }
        return ours ? value : -1;
    }

    private static boolean skip(byte[] b, int[] p, int end, int type) {
        switch (type) {
            case 0:
                return varint(b, p, end) >= 0;
            case 1:
                p[0] += 8;
                return p[0] <= end;
            case 5:
                p[0] += 4;
                return p[0] <= end;
            case 2: {
                long len = varint(b, p, end);
                if (len < 0) return false;
                p[0] += (int) len;
                return p[0] <= end;
            }
            default:
                return false;
        }
    }

    private static long varint(byte[] b, int[] p, int end) {
        long v = 0;
        for (int shift = 0; shift < 64; shift += 7) {
            if (p[0] >= end) return -1;
            int c = b[p[0]++] & 0xff;
            v |= (long) (c & 0x7f) << shift;
            if ((c & 0x80) == 0) return v;
        }
        return -1;
    }
}
