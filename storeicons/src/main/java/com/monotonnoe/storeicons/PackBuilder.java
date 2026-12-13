package com.monotonnoe.storeicons;

import com.android.apksig.ApkSigner;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.charset.StandardCharsets;
import java.security.PrivateKey;
import java.security.cert.X509Certificate;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Enumeration;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.zip.CRC32;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;
import java.util.zip.ZipOutputStream;

/**
 * Fills the empty icon pack (assets/pack-template.zip, made by template/make_template.sh) and
 * signs it: the icons go into its drawable slots i0..iN, the app-to-icon map into
 * res/xml/appfilter.xml (binary XML) and assets/appfilter.xml (text), as ADW/Nova-format packs
 * have them, and the manifest gets a new versionCode so the pack installs over the last one.
 * Plain Java (no Android classes), so it runs and is tested on a desktop JVM too.
 */
public final class PackBuilder {
    /** One icon of the pack: the activities it is for and its PNG. */
    public static final class Icon {
        public final List<String> components;
        public final byte[] png;

        public Icon(List<String> components, byte[] png) {
            this.components = components;
            this.png = png;
        }
    }

    private static final Pattern SLOT = Pattern.compile("res/drawable-nodpi(?:-v4)?/i(\\d+)\\.png");
    private static final Pattern PACK_ICON = Pattern.compile("res/drawable-nodpi(?:-v4)?/ic_pack\\.png");
    private static final String APPFILTER_XML = "res/xml/appfilter.xml";

    private PackBuilder() {
    }

    /** How many icons the template holds. */
    public static int slots(File template) throws IOException {
        int n = 0;
        try (ZipFile z = new ZipFile(template)) {
            for (Enumeration<? extends ZipEntry> e = z.entries(); e.hasMoreElements(); ) {
                if (SLOT.matcher(e.nextElement().getName()).matches()) n++;
            }
        }
        return n;
    }

    /**
     * Writes the signed pack to {@code out}. {@code icons} beyond the template's slots are
     * left out; {@code packIcon} (PNG) is the pack's own app icon, or null.
     */
    public static void build(File template, List<Icon> icons, byte[] packIcon, int versionCode,
                             PrivateKey key, X509Certificate cert, File work, File out) throws Exception {
        File unsigned = new File(work, "pack-unsigned.zip");
        Map<Integer, Icon> bySlot = new LinkedHashMap<>();
        for (int i = 0; i < icons.size(); i++) bySlot.put(i, icons.get(i));
        try (ZipFile z = new ZipFile(template);
             ZipOutputStream zo = new ZipOutputStream(new FileOutputStream(unsigned))) {
            List<? extends ZipEntry> entries = Collections.list(z.entries());
            int slots = 0;
            for (ZipEntry e : entries) if (SLOT.matcher(e.getName()).matches()) slots++;
            while (bySlot.size() > slots) bySlot.remove(bySlot.size() - 1);
            for (ZipEntry e : entries) {
                String name = e.getName();
                if (name.startsWith("META-INF/")) continue;
                byte[] data;
                Matcher m = SLOT.matcher(name);
                if (m.matches() && bySlot.containsKey(Integer.parseInt(m.group(1)))) {
                    data = bySlot.get(Integer.parseInt(m.group(1))).png;
                } else if (packIcon != null && PACK_ICON.matcher(name).matches()) {
                    data = packIcon;
                } else if (name.equals(APPFILTER_XML)) {
                    data = appfilterBinary(bySlot);
                } else if (name.equals("AndroidManifest.xml")) {
                    data = withVersionCode(read(z.getInputStream(e)), versionCode);
                } else {
                    data = read(z.getInputStream(e));
                }
                // resources.arsc and pictures stay uncompressed (the signer aligns them).
                put(zo, name, data, name.equals("resources.arsc") || name.endsWith(".png"));
            }
            put(zo, "assets/appfilter.xml", appfilterText(bySlot).getBytes(StandardCharsets.UTF_8), false);
        }
        ApkSigner.SignerConfig signer = new ApkSigner.SignerConfig.Builder(
                "storeicons", key, Collections.singletonList(cert)).build();
        new ApkSigner.Builder(Collections.singletonList(signer))
                .setInputApk(unsigned)
                .setOutputApk(out)
                .setMinSdkVersion(26)
                .setV1SigningEnabled(false)
                .setV2SigningEnabled(true)
                .setV3SigningEnabled(true)
                .build()
                .sign();
        //noinspection ResultOfMethodCallIgnored
        unsigned.delete();
    }

    private static void put(ZipOutputStream zo, String name, byte[] data, boolean stored) throws IOException {
        ZipEntry e = new ZipEntry(name);
        e.setTime(315532800000L);
        if (stored) {
            CRC32 crc = new CRC32();
            crc.update(data);
            e.setMethod(ZipEntry.STORED);
            e.setSize(data.length);
            e.setCompressedSize(data.length);
            e.setCrc(crc.getValue());
        } else {
            e.setMethod(ZipEntry.DEFLATED);
        }
        zo.putNextEntry(e);
        zo.write(data);
        zo.closeEntry();
    }

    static byte[] read(InputStream in) throws IOException {
        try (InputStream s = in) {
            ByteArrayOutputStream b = new ByteArrayOutputStream();
            byte[] buf = new byte[16384];
            int n;
            while ((n = s.read(buf)) > 0) b.write(buf, 0, n);
            return b.toByteArray();
        }
    }

    // ----- appfilter -----

    static String appfilterText(Map<Integer, Icon> bySlot) {
        StringBuilder sb = new StringBuilder("<?xml version=\"1.0\" encoding=\"utf-8\"?>\n<resources>\n");
        for (Map.Entry<Integer, Icon> e : bySlot.entrySet()) {
            for (String c : e.getValue().components) {
                sb.append("    <item component=\"").append(escape(c)).append("\" drawable=\"i")
                        .append(e.getKey()).append("\" />\n");
            }
        }
        return sb.append("</resources>\n").toString();
    }

    private static String escape(String s) {
        return s.replace("&", "&amp;").replace("\"", "&quot;").replace("<", "&lt;").replace(">", "&gt;");
    }

    /** The same map as Android's compiled XML (what Resources.getXml() reads). */
    static byte[] appfilterBinary(Map<Integer, Icon> bySlot) throws IOException {
        List<String> pool = new ArrayList<>();
        Map<String, Integer> index = new LinkedHashMap<>();
        int resources = intern(pool, index, "resources");
        int item = intern(pool, index, "item");
        int component = intern(pool, index, "component");
        int drawable = intern(pool, index, "drawable");
        List<int[]> items = new ArrayList<>();
        for (Map.Entry<Integer, Icon> e : bySlot.entrySet()) {
            int d = intern(pool, index, "i" + e.getKey());
            for (String c : e.getValue().components) items.add(new int[]{intern(pool, index, c), d});
        }
        ByteArrayOutputStream body = new ByteArrayOutputStream();
        body.write(stringPool(pool));
        int line = 2;
        body.write(startElement(resources, new int[0][], line++));
        for (int[] it : items) {
            body.write(startElement(item, new int[][]{{component, it[0]}, {drawable, it[1]}}, line));
            body.write(endElement(item, line++));
        }
        body.write(endElement(resources, line));
        byte[] b = body.toByteArray();
        ByteBuffer out = le(8 + b.length);
        out.putShort((short) 0x0003).putShort((short) 8).putInt(8 + b.length).put(b);
        return out.array();
    }

    private static int intern(List<String> pool, Map<String, Integer> index, String s) {
        Integer i = index.get(s);
        if (i != null) return i;
        pool.add(s);
        index.put(s, pool.size() - 1);
        return pool.size() - 1;
    }

    private static ByteBuffer le(int n) {
        return ByteBuffer.allocate(n).order(ByteOrder.LITTLE_ENDIAN);
    }

    /** UTF-16 string pool. */
    private static byte[] stringPool(List<String> pool) {
        ByteArrayOutputStream data = new ByteArrayOutputStream();
        int[] offsets = new int[pool.size()];
        for (int i = 0; i < pool.size(); i++) {
            offsets[i] = data.size();
            String s = pool.get(i);
            int n = s.length();
            ByteBuffer b = le(n > 0x7fff ? 4 : 2);
            if (n > 0x7fff) b.putShort((short) (0x8000 | (n >> 16))).putShort((short) n);
            else b.putShort((short) n);
            data.write(b.array(), 0, b.capacity());
            byte[] chars = s.getBytes(StandardCharsets.UTF_16LE);
            data.write(chars, 0, chars.length);
            data.write(0);
            data.write(0);
        }
        while (data.size() % 4 != 0) data.write(0);
        int header = 28;
        int stringsStart = header + 4 * pool.size();
        int size = stringsStart + data.size();
        ByteBuffer out = le(size);
        out.putShort((short) 0x0001).putShort((short) header).putInt(size)
                .putInt(pool.size()).putInt(0).putInt(0).putInt(stringsStart).putInt(0);
        for (int o : offsets) out.putInt(o);
        out.put(data.toByteArray());
        return out.array();
    }

    /** attrs: {name, value} string indexes. */
    private static byte[] startElement(int name, int[][] attrs, int line) {
        int size = 16 + 20 + 20 * attrs.length;
        ByteBuffer b = le(size);
        b.putShort((short) 0x0102).putShort((short) 16).putInt(size).putInt(line).putInt(-1);
        b.putInt(-1).putInt(name).putShort((short) 20).putShort((short) 20)
                .putShort((short) attrs.length).putShort((short) 0).putShort((short) 0).putShort((short) 0);
        for (int[] a : attrs) {
            b.putInt(-1).putInt(a[0]).putInt(a[1]);
            // Res_value: size 8, res0 0, TYPE_STRING (0x03), the string's index.
            b.putShort((short) 8).put((byte) 0).put((byte) 0x03).putInt(a[1]);
        }
        return b.array();
    }

    private static byte[] endElement(int name, int line) {
        ByteBuffer b = le(24);
        b.putShort((short) 0x0103).putShort((short) 16).putInt(24).putInt(line).putInt(-1);
        b.putInt(-1).putInt(name);
        return b.array();
    }

    // ----- manifest -----

    /** The compiled manifest with versionCode (android:versionCode, 0x0101021b) set. */
    static byte[] withVersionCode(byte[] axml, int versionCode) {
        byte[] out = axml.clone();
        ByteBuffer b = ByteBuffer.wrap(out).order(ByteOrder.LITTLE_ENDIAN);
        int[] resIds = new int[0];
        List<String> strings = new ArrayList<>();
        int pos = 8;
        boolean done = false;
        while (pos + 8 <= out.length && !done) {
            int type = b.getShort(pos) & 0xffff;
            int header = b.getShort(pos + 2) & 0xffff;
            int size = b.getInt(pos + 4);
            if (size <= 0) break;
            if (type == 0x0001) {
                strings = readPool(b, pos);
            } else if (type == 0x0180) {
                resIds = new int[(size - header) / 4];
                for (int i = 0; i < resIds.length; i++) resIds[i] = b.getInt(pos + header + 4 * i);
            } else if (type == 0x0102) {
                int ext = pos + header;
                int nameIdx = b.getInt(ext + 4);
                if (nameIdx >= 0 && nameIdx < strings.size() && strings.get(nameIdx).equals("manifest")) {
                    int start = b.getShort(ext + 8) & 0xffff;
                    int asize = b.getShort(ext + 10) & 0xffff;
                    int count = b.getShort(ext + 12) & 0xffff;
                    for (int i = 0; i < count; i++) {
                        int a = ext + start + i * asize;
                        int an = b.getInt(a + 4);
                        boolean isCode = (an >= 0 && an < resIds.length && resIds[an] == 0x0101021b)
                                || (an >= 0 && an < strings.size() && strings.get(an).equals("versionCode"));
                        if (isCode) {
                            b.putInt(a + 8, -1);
                            out[a + 15] = 0x10; // TYPE_INT_DEC
                            b.putInt(a + 16, versionCode);
                            done = true;
                        }
                    }
                    if (!done) throw new IllegalStateException("no versionCode in the template's manifest");
                }
            }
            pos += size;
        }
        if (!done) throw new IllegalStateException("no manifest element in the template");
        return out;
    }

    private static List<String> readPool(ByteBuffer b, int pos) {
        int header = b.getShort(pos + 2) & 0xffff;
        int count = b.getInt(pos + 8);
        int flags = b.getInt(pos + 16);
        int stringsStart = b.getInt(pos + 20);
        boolean utf8 = (flags & 0x100) != 0;
        List<String> out = new ArrayList<>();
        for (int i = 0; i < count; i++) {
            int p = pos + stringsStart + b.getInt(pos + header + 4 * i);
            if (utf8) {
                int n = b.get(p) & 0xff;
                p += (n & 0x80) != 0 ? 2 : 1;
                int len = b.get(p) & 0xff;
                if ((len & 0x80) != 0) {
                    len = ((len & 0x7f) << 8) | (b.get(p + 1) & 0xff);
                    p += 2;
                } else {
                    p += 1;
                }
                out.add(new String(b.array(), p, len, StandardCharsets.UTF_8));
            } else {
                int len = b.getShort(p) & 0xffff;
                p += 2;
                if ((len & 0x8000) != 0) {
                    len = ((len & 0x7fff) << 16) | (b.getShort(p) & 0xffff);
                    p += 2;
                }
                out.add(new String(b.array(), p, len * 2, StandardCharsets.UTF_16LE));
            }
        }
        return out;
    }

    static void write(File f, byte[] data) throws IOException {
        try (OutputStream o = new FileOutputStream(f)) {
            o.write(data);
        }
    }
}
