/*
 * OneGlass — Control Center for One UI.
 * Copyright (c) 2026 OneGlass. All rights reserved.
 *
 * Proprietary and confidential. This file and the module it belongs to are
 * licensed, not sold; see the LICENSE at the repository root. Reverse
 * engineering, decompilation, the production of derivative works and
 * redistribution are prohibited, including ports or adaptations to other
 * vendor firmwares such as Transsion HiOS / XOS / itel OS. Infringing copies
 * can be removed under the applicable copyright law.
 *
 * Added by a local patch (3.51). A small start-time guard, called once from
 * {@code Entry.handleLoadPackage} before any hook is installed. It never
 * throws into the host: on any failure it returns {@code true} (let the module
 * run), so a transient error can never keep System UI from booting. It returns
 * {@code false} — the module quietly installs no hooks and System UI runs as
 * stock — only on a definite result: a build of a Transsion firmware (HiOS /
 * XOS / itel OS), or this APK repackaged and re-signed with another key. Both
 * are a speed bump, not a wall: a reverse engineer can patch the check out.
 * Its purpose is to make a straight copy not work out of the box and to put
 * the intent in the code. The strings it matches on are obfuscated (see
 * {@link #d}) so a casual decompile does not read the mechanism at a glance.
 */
package dev.flexy.controlcenter;

import android.content.Context;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.content.pm.Signature;
import android.content.pm.SigningInfo;
import android.os.Build;

import java.security.MessageDigest;

final class Env {

    private Env() {
    }

    /** Entry.handleLoadPackage: true to install the module's hooks, false to stay stock. Never throws. */
    static boolean ok(ClassLoader cl) {
        try {
            if (transsionBuild()) {
                return false;
            }
            Context ctx = app();
            if (ctx == null) {
                return true;
            }
            if (transsionPkg(ctx)) {
                return false;
            }
            return signed(ctx);
        } catch (Throwable t) {
            return true;
        }
    }

    // ---- firmware: Transsion HiOS / XOS / itel OS -------------------------------------------------

    /** From the static build fields and a couple of vendor properties: no Context needed, works early. */
    private static boolean transsionBuild() {
        try {
            StringBuilder b = new StringBuilder();
            b.append(low(Build.MANUFACTURER)).append('\n');
            b.append(low(Build.BRAND)).append('\n');
            b.append(low(Build.PRODUCT)).append('\n');
            b.append(low(Build.FINGERPRINT)).append('\n');
            b.append(low(prop(d(PR1)))).append('\n');
            b.append(low(prop(d(PR2))));
            String s = b.toString();
            if (!prop(d(PR1)).isEmpty()) {
                return true;
            }
            return has(s, d(B1)) || has(s, d(B2)) || has(s, d(B3)) || has(s, d(B4)) || has(s, d(B5));
        } catch (Throwable t) {
            return false;
        }
    }

    /** A Transsion system app present: HiOS / XOS launchers and bundled tools. */
    private static boolean transsionPkg(Context ctx) {
        PackageManager pm = ctx.getPackageManager();
        return installed(pm, d(P1)) || installed(pm, d(P2)) || installed(pm, d(P3)) || installed(pm, d(P4));
    }

    private static boolean installed(PackageManager pm, String pkg) {
        try {
            pm.getPackageInfo(pkg, 0);
            return true;
        } catch (Throwable t) {
            return false;
        }
    }

    // ---- integrity: our own signing certificate ---------------------------------------------------

    /** True unless this APK is present and signed with a certificate other than ours. */
    private static boolean signed(Context ctx) {
        try {
            PackageManager pm = ctx.getPackageManager();
            String self = d(PKG);
            String want = d(HASH);
            for (Signature sig : certs(pm, self)) {
                if (want.equalsIgnoreCase(sha256(sig.toByteArray()))) {
                    return true;
                }
            }
            // the module is installed but no signature matched ours: a repackage
            return false;
        } catch (PackageManager.NameNotFoundException nf) {
            // not visible as a package from here: cannot tell, so let it run
            return true;
        } catch (Throwable t) {
            return true;
        }
    }

    private static Signature[] certs(PackageManager pm, String pkg) throws Exception {
        try {
            PackageInfo pi = pm.getPackageInfo(pkg, 0x08000000 /* GET_SIGNING_CERTIFICATES */);
            SigningInfo si = pi.signingInfo;
            if (si != null) {
                Signature[] s = si.hasMultipleSigners() ? si.getApkContentsSigners() : si.getSigningCertificateHistory();
                if (s != null && s.length > 0) {
                    return s;
                }
            }
        } catch (Throwable t) {
            // fall back to the legacy field below
        }
        PackageInfo pi = pm.getPackageInfo(pkg, 0x40 /* GET_SIGNATURES */);
        return pi.signatures != null ? pi.signatures : new Signature[0];
    }

    private static String sha256(byte[] b) throws Exception {
        byte[] h = MessageDigest.getInstance("SHA-256").digest(b);
        StringBuilder s = new StringBuilder(h.length * 2);
        for (byte x : h) {
            s.append(Character.forDigit((x >> 4) & 0xF, 16));
            s.append(Character.forDigit(x & 0xF, 16));
        }
        return s.toString();
    }

    // ---- context ----------------------------------------------------------------------------------

    private static Context app() {
        Context c = viaApplication();
        return c != null ? c : viaSystem();
    }

    private static Context viaApplication() {
        try {
            Class<?> at = Class.forName(d(ACT));
            Object a = at.getMethod(d(CUR)).invoke(null);
            return a instanceof Context ? (Context) a : null;
        } catch (Throwable t) {
            return null;
        }
    }

    private static Context viaSystem() {
        try {
            Class<?> at = Class.forName(d(ACT));
            Object thread = at.getMethod("currentActivityThread").invoke(null);
            Object ctx = at.getMethod("getSystemContext").invoke(thread);
            return ctx instanceof Context ? (Context) ctx : null;
        } catch (Throwable t) {
            return null;
        }
    }

    // ---- helpers ----------------------------------------------------------------------------------

    private static String prop(String key) {
        try {
            Class<?> sp = Class.forName(d(SP));
            Object v = sp.getMethod(d(GET), String.class).invoke(null, key);
            return v == null ? "" : v.toString();
        } catch (Throwable t) {
            return "";
        }
    }

    private static boolean has(String haystack, String needle) {
        return haystack.contains(needle);
    }

    private static String low(String s) {
        return s == null ? "" : s.toLowerCase(java.util.Locale.ROOT);
    }

    /** Un-obfuscate: the literals below are the marker strings XOR'd so a decompile does not read them plainly. */
    private static String d(int[] a) {
        char[] c = new char[a.length];
        for (int i = 0; i < a.length; i++) {
            c[i] = (char) (a[i] ^ 0x5B ^ (i & 0xFF));
        }
        return new String(c);
    }

    private static final int[] ACT = {58,52,61,42,48,55,57,114,50,34,33,126,22,53,33,61,61,35,61,49,27,38,63,41,34,38};
    private static final int[] CUR = {56,47,43,42,58,48,41,29,35,34,61,57,52,55,33,61,36,36};
    private static final int[] SP = {58,52,61,42,48,55,57,114,60,33,127,3,46,37,33,49,38,26,59,39,63,43,63,56,42,39,50};
    private static final int[] GET = {60,63,45};
    private static final int[] PKG = {63,63,47,118,57,50,56,36,42,124,50,63,57,34,39,59,39,41,44,38,59,43,63};
    private static final int[] P1 = {56,53,52,118,43,44,60,50,32,33,56,63,57,120,61,61,39,43,60,38,44,38,40,62};
    private static final int[] P2 = {56,53,52,118,43,44,60,50,32,33,56,63,57,120,13,27,24,6,40,61,33,45,37,41,49};
    private static final int[] P3 = {56,53,52,118,43,44,60,50,32,33,56,63,57,120,37,60,36,36,44,37,46,61,57,41,49};
    private static final int[] P4 = {56,53,52,118,43,44,60,50,32,33,56,63,57,120,49,53,56,57,32,59,59,47,35,56};
    private static final int[] PR1 = {41,53,119,44,45,63,51,51,32,124,39,53,37,37,60,59,37};
    private static final int[] PR2 = {41,53,119,55,44,1,45,46,60,54,36,51,35,120,56,53,37,63,47,41,44,58,56,62,38,48};
    private static final int[] B1 = {50,52,63,49,49,55,37};
    private static final int[] B2 = {47,63,58,54,48};
    private static final int[] B3 = {50,46,60,52};
    private static final int[] B4 = {47,40,56,54,44,45,52,51,61};
    private static final int[] B5 = {47,40,56,54,48,45};
    private static final int[] HASH = {61,106,104,58,62,59,100,56,98,101,100,54,52,51,97,50,122,41,123,41,42,118,124,125,115,36,114,117,118,118,33,38,24,67,78,29,79,28,74,72,16,22,21,70,71,65,64,71,93,9,15,10,93,86,85,9,87,0,84,83,87,7,4,2};
}
