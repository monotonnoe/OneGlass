package dev.flexy.controlcenter;

import android.bluetooth.BluetoothAdapter;
import android.bluetooth.BluetoothDevice;
import android.bluetooth.BluetoothManager;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.os.SystemClock;
import java.lang.reflect.Method;
import java.util.List;

/**
 * Added by a local patch (3.41). Galaxy Buds noise control in the expanded volume (iOS: the "Noise Control" button
 * under the volume slider while AirPods play), and the earbuds' battery (left, right, case) in its menu.
 *
 * One UI's own Sound Craft panel (com.android.systemui.audio.soundcraft) reads and sets these through Samsung's
 * Bluetooth metadata (SMEP): BluetoothDevice.semGetMetadata / semSetMetadata with SmepTag keys, a packet
 * [tag lo, tag hi, length, value...]. ANC, ambient sound and adaptive (STATE_RESPONSIVE_HEARING) are each on (1) or
 * off (0); "Off" is all three off. Which modes the earbuds have is in SUPPORTED_FEATURES (FEATURE_* = 1). System UI
 * may call the sem methods (they are what its own panel uses); everything goes through reflection so a phone without
 * them simply shows no button.
 */
final class BudsNoise {
    static final int UNKNOWN = -1;
    static final int OFF = 0;
    static final int ANC = 1;
    static final int AMBIENT = 2;
    static final int ADAPTIVE = 3;

    private static final String SMEP = "com.samsung.android.bluetooth.SmepTag";
    /** The modes in the menu's order, as iOS lists them (Noise Cancellation, Adaptive, Transparency, Off). */
    private static final int[] ORDER = {ANC, ADAPTIVE, AMBIENT, OFF};
    private static final long FRESH_MS = 400L;
    /** After a tap the earbuds need a moment to switch; until then the chosen mode is shown. */
    private static final long PENDING_MS = 1500L;

    private static Class<?> smep;
    private static Method getTag;
    private static Method smepKey;
    private static Method semGet;
    private static Method semSet;
    private static boolean reflectFailed;
    private static boolean glyphs;

    private static BluetoothDevice device;
    private static String deviceName;
    private static boolean[] supported = new boolean[4];
    private static int mode = UNKNOWN;
    private static int pending = UNKNOWN;
    private static long pendingUntil;
    private static long readAt;
    private static final int[] battery = {-1, -1, -1};

    private BudsNoise() {
    }

    // ---- the button -------------------------------------------------------------------------------------------

    /** Called at the end of DSVolumePanel's constructor: adds "Noise Control" first when Buds with modes play. */
    static void addButton(DSSliderPanel panel) {
        try {
            if (!glyphs) {
                glyphs = true;
                registerGlyphs();
            }
            if (!refresh(true) || !anySupported()) {
                return;
            }
            DSSliderPanel.Button b = panel.button(title(), new Fn.Str() {
                @Override
                public String get() {
                    return glyph(shown());
                }
            }, new Fn.Str() {
                @Override
                public String get() {
                    return name(shown());
                }
            }, new Fn.Bool() {
                @Override
                public boolean get() {
                    int m = shown();
                    return m != OFF && m != UNKNOWN;
                }
            }, 0, -16742145, new DSSliderPanel.Action() {
                @Override
                public void run(CCView v, DSSliderPanel.Button button) {
                    menu(v, button);
                }
            }, false);
            // First, as on iOS (Noise Control leads the row under the slider).
            panel.buttons.remove(b);
            panel.buttons.add(0, b);
        } catch (Throwable th) {
            XLog.e("buds: button", th);
        }
    }

    private static void menu(CCView v, DSSliderPanel.Button button) {
        try {
            refresh(true);
            Menu m = new Menu().from(button.circle, button.circle.width() / 2.0f);
            m.header("headphones", header());
            for (final int each : ORDER) {
                if (each != OFF && !supported[each]) {
                    continue;
                }
                m.check(glyph(each), name(each), new Fn.Bool() {
                    @Override
                    public boolean get() {
                        return shown() == each;
                    }
                }, new Runnable() {
                    @Override
                    public void run() {
                        set(each);
                    }
                });
            }
            m.separator();
            m.item("gear", Lang.t("Настройки наушников", "Earbuds Settings"), new Runnable() {
                @Override
                public void run() {
                    settings();
                }
            });
            m.show(v);
        } catch (Throwable th) {
            XLog.e("buds: menu", th);
        }
    }

    // ---- texts and glyphs ---------------------------------------------------------------------------------------

    static String title() {
        return Lang.t("Управление шумом", "Noise Control");
    }

    static String name(int m) {
        switch (m) {
            case ANC:
                return Lang.t("Шумоподавление", "Noise Cancellation");
            case AMBIENT:
                return Lang.t("Окружающие звуки", "Ambient Sound");
            case ADAPTIVE:
                return Lang.t("Адаптивный", "Adaptive");
            case OFF:
                return Lang.t("Выкл.", "Off");
            default:
                return "";
        }
    }

    static String glyph(int m) {
        switch (m) {
            case ANC:
                return "nc.anc";
            case AMBIENT:
                return "nc.amb";
            case ADAPTIVE:
                return "nc.adapt";
            default:
                return "nc.off";
        }
    }

    /** "Buds4 Pro · Л 61 % · П 60 % · Футляр 80 %": the device and whatever battery it reports. */
    private static String header() {
        StringBuilder s = new StringBuilder(deviceName != null ? deviceName : "Buds");
        String[] label = {Lang.t("Л", "L"), Lang.t("П", "R"), Lang.t("Футляр", "Case")};
        for (int i = 0; i < 3; i++) {
            if (battery[i] >= 0) {
                s.append(" · ").append(label[i]).append(' ').append(battery[i]).append(" %");
            }
        }
        return s.toString();
    }

    /** Glyphs drawn for these modes: a head in profile alone (off), in a ring (ANC), with waves (ambient), with a sparkle (adaptive). */
    static void registerGlyphs() {
        GlyphData.add("nc.off", false, "M8.25 19.95L8.25 16.95C6.5 15.7 5.5 13.7 5.5 11.45C5.5 7.57 8.62 4.45 12.5 4.45C15.75 4.45 18.38 6.7 18.88 9.7L20 12.33C20.19 12.76 19.88 13.2 19.44 13.2L18.62 13.2L18.62 14.95C18.62 15.95 17.88 16.7 16.88 16.7L15.25 16.7L15.25 19.95Z", null, 0.0f);
        GlyphData.add("nc.anc", false, "M9.6 17.76L9.6 15.84C8.48 15.04 7.84 13.76 7.84 12.32C7.84 9.84 9.84 7.84 12.32 7.84C14.4 7.84 16.08 9.28 16.4 11.2L17.12 12.88C17.24 13.16 17.04 13.44 16.76 13.44L16.24 13.44L16.24 14.56C16.24 15.2 15.76 15.68 15.12 15.68L14.08 15.68L14.08 17.76ZM17.51 2.4A11.1 11.1 0 0 1 17.51 22A0.85 0.85 0 0 1 16.71 20.5A9.4 9.4 0 0 0 16.71 3.9A0.85 0.85 0 0 1 17.51 2.4ZM7.09 22A11.1 11.1 0 0 1 7.09 2.4A0.85 0.85 0 0 1 7.89 3.9A9.4 9.4 0 0 0 7.89 20.5A0.85 0.85 0 0 1 7.09 22Z", null, 0.0f);
        GlyphData.add("nc.amb", false, "M5.95 18.69L5.95 16.41C4.62 15.46 3.86 13.94 3.86 12.23C3.86 9.29 6.24 6.91 9.18 6.91C11.65 6.91 13.65 8.62 14.03 10.9L14.88 12.89C15.02 13.23 14.79 13.56 14.45 13.56L13.84 13.56L13.84 14.89C13.84 15.65 13.27 16.22 12.5 16.22L11.27 16.22L11.27 18.69ZM18 8.34A6 6 0 0 1 18 16.06A0.7 0.7 0 0 1 16.92 15.16A4.6 4.6 0 0 0 16.92 9.24A0.7 0.7 0 0 1 18 8.34ZM20.09 6.18A9 9 0 0 1 20.09 18.22A0.7 0.7 0 0 1 19.05 17.29A7.6 7.6 0 0 0 19.05 7.11A0.7 0.7 0 0 1 20.09 6.18Z", null, 0.0f);
        GlyphData.add("nc.adapt", false, "M7.55 19.29L7.55 17.01C6.22 16.06 5.46 14.54 5.46 12.83C5.46 9.88 7.84 7.51 10.78 7.51C13.25 7.51 15.25 9.22 15.63 11.5L16.48 13.49C16.62 13.83 16.38 14.16 16.05 14.16L15.44 14.16L15.44 15.49C15.44 16.25 14.87 16.82 14.11 16.82L12.87 16.82L12.87 19.29ZM19.4 1.8Q20.35 4.25 22.8 5.2Q20.35 6.15 19.4 8.6Q18.45 6.15 16 5.2Q18.45 4.25 19.4 1.8Z", null, 0.0f);
    }

    // ---- state ------------------------------------------------------------------------------------------------

    /** The mode to show: the one just chosen until the earbuds report it (or PENDING_MS pass), else the read one. */
    static int shown() {
        long now = SystemClock.uptimeMillis();
        if (now - readAt > FRESH_MS) {
            refresh(false);
        }
        if (pendingUntil != 0L) {
            if (mode == pending || now > pendingUntil) {
                pendingUntil = 0L;
            } else {
                return pending;
            }
        }
        return mode;
    }

    private static boolean anySupported() {
        return supported[ANC] || supported[AMBIENT] || supported[ADAPTIVE];
    }

    /** Reads the active earbuds' modes and battery; false when there are none. */
    private static boolean refresh(boolean full) {
        readAt = SystemClock.uptimeMillis();
        try {
            if (!reflect()) {
                return false;
            }
            BluetoothDevice d = active();
            device = d;
            if (d == null) {
                mode = UNKNOWN;
                return false;
            }
            if (full) {
                try {
                    String alias = d.getAlias();
                    deviceName = alias != null && alias.length() > 0 ? alias : d.getName();
                } catch (Throwable th) {
                    deviceName = null;
                }
                boolean[] s = new boolean[4];
                byte[] f = get(d, tag("SUPPORTED_FEATURES"));
                s[ANC] = feature(f, "FEATURE_ANC_LEVEL");
                s[AMBIENT] = feature(f, "FEATURE_AMBIENT_LEVEL");
                s[ADAPTIVE] = feature(f, "FEATURE_RESPONSIVE_HEARING");
                supported = s;
                boolean bat = feature(f, "FEATURE_BATTERY");
                battery[0] = bat ? value(d, "STATE_BATTERY_L") : -1;
                battery[1] = bat ? value(d, "STATE_BATTERY_R") : -1;
                battery[2] = bat ? value(d, "STATE_BATTERY_CRADLE") : -1;
            }
            int m = OFF;
            if (supported[ANC] && value(d, "STATE_ANC") == 1) {
                m = ANC;
            } else if (supported[AMBIENT] && value(d, "STATE_AMBIENT") == 1) {
                m = AMBIENT;
            } else if (supported[ADAPTIVE] && value(d, "STATE_RESPONSIVE_HEARING") == 1) {
                m = ADAPTIVE;
            }
            mode = m;
            return true;
        } catch (Throwable th) {
            XLog.e("buds: read", th);
            return false;
        }
    }

    static void set(int m) {
        BluetoothDevice d = device;
        if (d == null || m == UNKNOWN) {
            return;
        }
        pending = m;
        pendingUntil = SystemClock.uptimeMillis() + PENDING_MS;
        try {
            switch (m) {
                case ANC:
                    put(d, "STATE_ANC", true);
                    break;
                case AMBIENT:
                    put(d, "STATE_AMBIENT", true);
                    break;
                case ADAPTIVE:
                    put(d, "STATE_RESPONSIVE_HEARING", true);
                    break;
                default:
                    // One UI's "Off": all three off.
                    if (supported[ANC]) {
                        put(d, "STATE_ANC", false);
                    }
                    if (supported[AMBIENT]) {
                        put(d, "STATE_AMBIENT", false);
                    }
                    if (supported[ADAPTIVE]) {
                        put(d, "STATE_RESPONSIVE_HEARING", false);
                    }
                    break;
            }
            XLog.i("buds: mode " + m);
        } catch (Throwable th) {
            XLog.e("buds: set " + m, th);
        }
    }

    private static void settings() {
        try {
            // The same page One UI's panel opens: the plugin's sound effect page, embedded in Settings.
            Intent page = new Intent();
            page.setComponent(new ComponentName("com.samsung.accessory.budsunitemgr",
                    "com.samsung.accessory.hearablemgr.module.soundeffect.SoundEffectActivity"));
            page.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            if (!Launch.start(page)) {
                Intent app = Launch.app("com.samsung.accessory.budsunitemgr");
                if (app != null) {
                    Launch.start(app);
                }
            }
        } catch (Throwable th) {
            XLog.e("buds: settings", th);
        }
    }

    // ---- Bluetooth --------------------------------------------------------------------------------------------

    private static Context context() throws Exception {
        return (Context) Class.forName("android.app.ActivityThread").getMethod("currentApplication").invoke(null);
    }

    /** Like One UI: the active A2DP device, else headset (HFP), else LE audio. */
    private static BluetoothDevice active() throws Exception {
        Context c = context();
        BluetoothManager bm = c != null ? c.getSystemService(BluetoothManager.class) : null;
        BluetoothAdapter ad = bm != null ? bm.getAdapter() : null;
        if (ad == null || !ad.isEnabled()) {
            return null;
        }
        Method m = BluetoothAdapter.class.getMethod("getActiveDevices", int.class);
        for (int profile : new int[]{2, 1, 22}) {
            Object o = m.invoke(ad, profile);
            if (o instanceof List && !((List<?>) o).isEmpty() && ((List<?>) o).get(0) instanceof BluetoothDevice) {
                return (BluetoothDevice) ((List<?>) o).get(0);
            }
        }
        return null;
    }

    private static boolean reflect() {
        if (semGet != null) {
            return true;
        }
        if (reflectFailed) {
            return false;
        }
        try {
            smep = Class.forName(SMEP);
            getTag = smep.getMethod("getTag");
            smepKey = smep.getMethod("getSmepKey", int.class);
            semGet = BluetoothDevice.class.getMethod("semGetMetadata", byte[].class);
            semSet = BluetoothDevice.class.getMethod("semSetMetadata", byte[].class);
            return true;
        } catch (Throwable th) {
            reflectFailed = true;
            XLog.e("buds: no SMEP on this phone", th);
            return false;
        }
    }

    @SuppressWarnings({"unchecked", "rawtypes"})
    private static Object smepTag(String name) {
        return Enum.valueOf((Class) smep, name);
    }

    private static int tag(String name) throws Exception {
        return (Integer) getTag.invoke(smepTag(name));
    }

    private static byte[] get(BluetoothDevice d, int tag) throws Exception {
        return (byte[]) semGet.invoke(d, new Object[]{new byte[]{(byte) tag, (byte) (tag >> 8)}});
    }

    /** The first value byte of a state packet, or -1. */
    private static int value(BluetoothDevice d, String name) throws Exception {
        byte[] b = get(d, tag(name));
        return b != null && b.length > 3 ? b[3] : -1;
    }

    private static void put(BluetoothDevice d, String name, boolean on) throws Exception {
        int t = tag(name);
        semSet.invoke(d, new Object[]{new byte[]{(byte) t, (byte) (t >> 8), 1, (byte) (on ? 1 : 0)}});
    }

    /** Whether SUPPORTED_FEATURES ([tag lo, tag hi] then [key lo, key hi, len, value...]...) has this feature on. */
    private static boolean feature(byte[] b, String name) throws Exception {
        if (b == null || b.length < 5) {
            return false;
        }
        Object want = smepTag(name);
        int i = 2;
        while (i + 3 <= b.length) {
            int key = (b[i] & 255) | ((b[i + 1] & 255) << 8);
            int len = b[i + 2] & 255;
            if (i + 3 + len > b.length) {
                break;
            }
            if (len > 0 && smepKey.invoke(null, key) == want) {
                return b[i + 3] == 1;
            }
            i += 3 + len;
        }
        return false;
    }
}
