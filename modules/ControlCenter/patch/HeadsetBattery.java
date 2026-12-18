/*
 * OneGlass — proprietary. Copyright (c) 2026 OneGlass. All rights reserved.
 * Licensed, not sold; see the LICENSE at the repository root. No reverse
 * engineering, derivative works or redistribution, including ports or
 * adaptations to other vendor firmwares such as Transsion HiOS / XOS / itel OS.
 */
package dev.flexy.controlcenter;

import android.bluetooth.BluetoothAdapter;
import android.bluetooth.BluetoothClass;
import android.bluetooth.BluetoothDevice;
import android.bluetooth.BluetoothManager;
import android.content.Context;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.SystemClock;
import java.lang.ref.WeakReference;
import java.lang.reflect.Method;
import java.util.Set;

/**
 * Added by a local patch (3.34). The battery level of the connected Bluetooth headset for the status row (iPad: the
 * small upright battery right of the headphones). Read on a background thread from the bonded devices that are
 * connected (BluetoothDevice.isConnected / getBatteryLevel, hidden, SystemUI may call them), at most every 4 s while
 * the status row draws the headphones; a new level records the Control Center again. -1 when unknown (a wired headset,
 * or one that does not report its battery): then nothing is drawn.
 */
final class HeadsetBattery {
    private static final long QUERY_MS = 4000L;

    private static volatile int level = -1;
    private static long askedAt;
    private static volatile boolean asking;
    private static HandlerThread thread;
    private static Handler bg;
    private static WeakReference<CCView> viewRef = new WeakReference<>(null);

    private HeadsetBattery() {
    }

    static int level(CCView v) {
        ask(v);
        return level;
    }

    private static void ask(CCView v) {
        long now = SystemClock.uptimeMillis();
        if (asking || (askedAt != 0L && now - askedAt < QUERY_MS)) {
            return;
        }
        askedAt = now;
        asking = true;
        viewRef = new WeakReference<>(v);
        final Context ctx = v.getContext().getApplicationContext() != null
                ? v.getContext().getApplicationContext() : v.getContext();
        try {
            if (bg == null) {
                thread = new HandlerThread("cc-headset");
                thread.start();
                bg = new Handler(thread.getLooper());
            }
            bg.post(new Runnable() {
                @Override
                public void run() {
                    try {
                        int next = read(ctx);
                        if (next != level) {
                            level = next;
                            final CCView view = viewRef.get();
                            if (view != null) {
                                view.post(new Runnable() {
                                    @Override
                                    public void run() {
                                        view.refresh();
                                    }
                                });
                            }
                        }
                    } catch (Throwable th) {
                        XLog.e("headset query", th);
                    } finally {
                        asking = false;
                    }
                }
            });
        } catch (Throwable th) {
            asking = false;
            XLog.e("headset thread", th);
        }
    }

    private static int read(Context ctx) throws Exception {
        BluetoothManager bm = ctx.getSystemService(BluetoothManager.class);
        BluetoothAdapter ad = bm != null ? bm.getAdapter() : null;
        if (ad == null || !ad.isEnabled()) {
            return -1;
        }
        Set<BluetoothDevice> set = ad.getBondedDevices();
        if (set == null || set.isEmpty()) {
            return -1;
        }
        Method connected = BluetoothDevice.class.getMethod("isConnected");
        Method battery = BluetoothDevice.class.getMethod("getBatteryLevel");
        int other = -1;
        for (BluetoothDevice d : set) {
            if (!Boolean.TRUE.equals(connected.invoke(d))) {
                continue;
            }
            Object o = battery.invoke(d);
            int l = o instanceof Integer ? (Integer) o : -1;
            if (l < 0 || l > 100) {
                continue;
            }
            BluetoothClass bc = d.getBluetoothClass();
            int major = bc != null ? bc.getMajorDeviceClass() : BluetoothClass.Device.Major.UNCATEGORIZED;
            if (major == BluetoothClass.Device.Major.AUDIO_VIDEO) {
                return l;
            }
            if (major == BluetoothClass.Device.Major.UNCATEGORIZED || major == BluetoothClass.Device.Major.WEARABLE) {
                other = l;
            }
        }
        return other;
    }
}