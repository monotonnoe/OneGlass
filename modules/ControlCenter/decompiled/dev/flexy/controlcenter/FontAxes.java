package dev.flexy.controlcenter;

import android.content.SharedPreferences;
import java.io.File;
import java.io.RandomAccessFile;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

/* loaded from: classes.dex */
final class FontAxes {

    static final class Axis {
        final float def;
        final float max;
        final float min;
        final String tag;

        Axis(String str, float f, float f2, float f3) {
            this.tag = str;
            this.min = f;
            this.def = f2;
            this.max = f3;
        }
    }

    private FontAxes() {
    }

    static List<Axis> read(File file) {
        RandomAccessFile randomAccessFile;
        long j;
        ArrayList arrayList = new ArrayList();
        try {
            randomAccessFile = new RandomAccessFile(file, "r");
            try {
                if (randomAccessFile.readInt() == 1953784678) {
                    randomAccessFile.readInt();
                    randomAccessFile.readInt();
                    randomAccessFile.seek((randomAccessFile.readInt() & 4294967295L) + 4);
                }
                int readUnsignedShort = randomAccessFile.readUnsignedShort();
                randomAccessFile.skipBytes(6);
                j = -1;
                int i = 0;
                while (i < readUnsignedShort) {
                    int readInt = randomAccessFile.readInt();
                    randomAccessFile.readInt();
                    long readInt2 = randomAccessFile.readInt() & 4294967295L;
                    randomAccessFile.readInt();
                    if (readInt != 1719034226) {
                        readInt2 = j;
                    }
                    i++;
                    j = readInt2;
                }
            } finally {
            }
        } catch (Exception e) {
        }
        if (j >= 0) {
            randomAccessFile.seek(4 + j);
            int readUnsignedShort2 = randomAccessFile.readUnsignedShort();
            randomAccessFile.readUnsignedShort();
            int readUnsignedShort3 = randomAccessFile.readUnsignedShort();
            int readUnsignedShort4 = randomAccessFile.readUnsignedShort();
            for (int i2 = 0; i2 < readUnsignedShort3; i2++) {
                randomAccessFile.seek(readUnsignedShort2 + j + (i2 * readUnsignedShort4));
                byte[] bArr = new byte[4];
                randomAccessFile.readFully(bArr);
                float readInt3 = randomAccessFile.readInt() / 65536.0f;
                float readInt4 = randomAccessFile.readInt() / 65536.0f;
                float readInt5 = randomAccessFile.readInt() / 65536.0f;
                if (readInt5 > readInt3) {
                    arrayList.add(new Axis(new String(bArr, "ISO-8859-1"), readInt3, readInt4, readInt5));
                }
            }
            randomAccessFile.close();
            return arrayList;
        }
        randomAccessFile.close();
        return arrayList;
    }

    static String settings(List<Axis> list, SharedPreferences sharedPreferences) {
        StringBuilder sb = new StringBuilder();
        for (Axis axis : list) {
            if (sb.length() > 0) {
                sb.append(", ");
            }
            sb.append('\'').append(axis.tag).append("' ").append(String.format(Locale.ROOT, "%.1f", Float.valueOf(sharedPreferences.getFloat(key(axis), axis.def))));
        }
        return sb.toString();
    }

    static String key(Axis axis) {
        return "axis_" + axis.tag;
    }
}
