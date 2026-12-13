package com.monotonnoe.storeicons;

import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageInfo;
import android.content.pm.PackageInstaller;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.graphics.Bitmap;

import java.io.File;
import java.io.FileInputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.security.KeyFactory;
import java.security.PrivateKey;
import java.security.cert.CertificateFactory;
import java.security.cert.X509Certificate;
import java.security.spec.PKCS8EncodedKeySpec;
import java.text.Collator;
import java.util.ArrayList;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;

/** Finding the apps on the App Store, building the icon pack and installing it. */
final class Engine {
    static final String PACK = "com.monotonnoe.storeicons.pack";

    /** An app on the phone: its package, name and launcher activities. */
    static final class Entry {
        final String pkg;
        final String label;
        final List<String> components = new ArrayList<>();
        final ResolveInfo info;

        Entry(String pkg, String label, ResolveInfo info) {
            this.pkg = pkg;
            this.label = label;
            this.info = info;
        }
    }

    interface Progress {
        void status(String text);

        void changed();
    }

    private Engine() {
    }

    /** Every app with an icon in the launcher. */
    static List<Entry> scan(Context c) {
        PackageManager pm = c.getPackageManager();
        Intent i = new Intent(Intent.ACTION_MAIN).addCategory(Intent.CATEGORY_LAUNCHER);
        Map<String, Entry> byPkg = new LinkedHashMap<>();
        for (ResolveInfo r : pm.queryIntentActivities(i, PackageManager.MATCH_ALL)) {
            String pkg = r.activityInfo.packageName;
            if (pkg.startsWith(c.getPackageName())) continue;
            Entry e = byPkg.get(pkg);
            if (e == null) {
                CharSequence l = r.activityInfo.applicationInfo.loadLabel(pm);
                e = new Entry(pkg, l != null ? l.toString() : pkg, r);
                byPkg.put(pkg, e);
            }
            String component = "ComponentInfo{" + pkg + "/" + r.activityInfo.name + "}";
            if (!e.components.contains(component)) e.components.add(component);
        }
        List<Entry> out = new ArrayList<>(byPkg.values());
        Collator col = Collator.getInstance(Locale.getDefault());
        Collections.sort(out, (a, b) -> col.compare(a.label, b.label));
        return out;
    }

    /**
     * Finds the apps not looked up yet ({@code again}: also those found automatically or not at
     * all before) and downloads the icons not in the cache.
     */
    static void resolve(List<Entry> apps, Store store, boolean again, Progress p) throws Exception {
        List<Entry> todo = new ArrayList<>();
        for (Entry e : apps) {
            Store.Match m = store.matches.get(e.pkg);
            if (m == null || (again && (Store.AUTO.equals(m.state) || Store.NONE.equals(m.state)))) todo.add(e);
        }
        String cc = store.country;
        // 1. The phone's own apps: Apple's apps, all in one request.
        List<String> ids = new ArrayList<>();
        for (Entry e : todo) {
            String id = Matcher.SYSTEM.get(e.pkg);
            if (id != null && !ids.contains(id)) ids.add(id);
        }
        if (!ids.isEmpty()) {
            p.status("Стандартные приложения Apple…");
            Map<String, AppStore.App> found = byId(AppStore.lookup(ids, cc));
            for (Entry e : new ArrayList<>(todo)) {
                AppStore.App a = found.get(lower(Matcher.SYSTEM.get(e.pkg)));
                if (a != null) {
                    store.matches.put(e.pkg, Store.Match.of(Store.AUTO, a));
                    todo.remove(e);
                }
            }
            store.save();
            p.changed();
        }
        // 2. Apps with the same ID on both stores, 50 to a request.
        if (!todo.isEmpty()) {
            p.status("Поиск по идентификаторам приложений…");
            List<String> pkgs = new ArrayList<>();
            for (Entry e : todo) pkgs.add(e.pkg);
            Map<String, AppStore.App> found = byId(AppStore.lookup(pkgs, cc));
            for (Entry e : new ArrayList<>(todo)) {
                AppStore.App a = found.get(lower(e.pkg));
                if (a != null) {
                    store.matches.put(e.pkg, Store.Match.of(Store.AUTO, a));
                    todo.remove(e);
                }
            }
            store.save();
            p.changed();
        }
        // 3. The rest by name (Apple allows ~20 searches a minute).
        int n = 0;
        for (Entry e : todo) {
            n++;
            p.status("Поиск в App Store: " + e.label + " (" + n + " из " + todo.size() + ")");
            AppStore.App a = Matcher.best(e.label, e.pkg, AppStore.search(e.label, cc, 10));
            store.matches.put(e.pkg, Store.Match.of(a != null ? Store.AUTO : Store.NONE, a));
            store.save();
            p.changed();
        }
        downloadArt(apps, store, p);
        p.status(summary(apps, store));
    }

    /** Downloads the icons that are not in the cache yet. */
    static void downloadArt(List<Entry> apps, Store store, Progress p) {
        List<Store.Match> need = new ArrayList<>();
        for (Entry e : apps) {
            Store.Match m = store.matches.get(e.pkg);
            if (m != null && m.hasApp() && !store.hasArt(m)) need.add(m);
        }
        int n = 0;
        for (Store.Match m : need) {
            n++;
            p.status("Загрузка иконок: " + n + " из " + need.size());
            try {
                store.ensureArt(m.app());
            } catch (Exception ignored) {
                // Tried again on the next scan.
            }
            p.changed();
        }
    }

    static String summary(List<Entry> apps, Store store) {
        int found = 0;
        int none = 0;
        int off = 0;
        for (Entry e : apps) {
            Store.Match m = store.matches.get(e.pkg);
            if (m == null) continue;
            if (store.hasArt(m)) found++;
            else if (Store.OFF.equals(m.state)) off++;
            else none++;
        }
        return "Приложений: " + apps.size() + " · с иконкой App Store: " + found
                + (none > 0 ? " · не найдено: " + none : "") + (off > 0 ? " · свои: " + off : "");
    }

    private static Map<String, AppStore.App> byId(List<AppStore.App> list) {
        Map<String, AppStore.App> m = new LinkedHashMap<>();
        for (AppStore.App a : list) m.put(lower(a.bundleId), a);
        return m;
    }

    private static String lower(String s) {
        return s == null ? null : s.toLowerCase(Locale.ROOT);
    }

    /** Builds the signed icon pack (cache/pack.apk); returns it and how many icons it has. */
    static File buildPack(Context c, List<Entry> apps, Store store, int[] count) throws Exception {
        File work = new File(c.getCacheDir(), "pack");
        //noinspection ResultOfMethodCallIgnored
        work.mkdirs();
        File template = new File(work, "pack-template.zip");
        try (InputStream in = c.getAssets().open("pack-template.zip")) {
            PackBuilder.write(template, PackBuilder.read(in));
        }
        // One drawable per App Store app; every activity of every app that has it points to it.
        Map<String, List<String>> components = new LinkedHashMap<>();
        Map<String, Store.Match> art = new LinkedHashMap<>();
        for (Entry e : apps) {
            Store.Match m = store.matches.get(e.pkg);
            if (!store.hasArt(m)) continue;
            List<String> list = components.get(m.bundleId);
            if (list == null) {
                list = new ArrayList<>();
                components.put(m.bundleId, list);
                art.put(m.bundleId, m);
            }
            list.addAll(e.components);
        }
        int slots = PackBuilder.slots(template);
        List<PackBuilder.Icon> icons = new ArrayList<>();
        List<Bitmap> firstFour = new ArrayList<>();
        for (Map.Entry<String, List<String>> e : components.entrySet()) {
            if (icons.size() >= slots) break;
            Bitmap b = IconArt.shaped(store.artFile(e.getKey()), IconArt.PACK_SIZE);
            if (b == null) continue;
            icons.add(new PackBuilder.Icon(e.getValue(), IconArt.png(b)));
            if (firstFour.size() < 4) firstFour.add(b);
            else b.recycle();
        }
        if (icons.isEmpty()) throw new IllegalStateException("Нет ни одной скачанной иконки: сначала сканирование.");
        Bitmap mosaic = IconArt.mosaic(firstFour, 192);
        byte[] packIcon = IconArt.png(mosaic);
        int version = Math.max(store.lastVersion, installedVersion(c)) + 1;
        File out = new File(work, "StoreIconsPack.apk");
        PackBuilder.build(template, icons, packIcon, version, key(c), cert(c), work, out);
        //noinspection ResultOfMethodCallIgnored
        template.delete();
        store.lastVersion = version;
        store.save();
        count[0] = icons.size();
        return out;
    }

    static int installedVersion(Context c) {
        try {
            PackageInfo pi = c.getPackageManager().getPackageInfo(PACK, 0);
            return (int) pi.getLongVersionCode();
        } catch (Exception e) {
            return 0;
        }
    }

    private static PrivateKey key(Context c) throws Exception {
        try (InputStream in = c.getAssets().open("pack-key.pk8")) {
            return KeyFactory.getInstance("RSA").generatePrivate(new PKCS8EncodedKeySpec(PackBuilder.read(in)));
        }
    }

    private static X509Certificate cert(Context c) throws Exception {
        try (InputStream in = c.getAssets().open("pack-cert.der")) {
            return (X509Certificate) CertificateFactory.getInstance("X.509").generateCertificate(in);
        }
    }

    /** Hands the pack to the system installer (it asks the user to confirm). */
    static void install(Context c, File apk) throws Exception {
        PackageInstaller pi = c.getPackageManager().getPackageInstaller();
        PackageInstaller.SessionParams params =
                new PackageInstaller.SessionParams(PackageInstaller.SessionParams.MODE_FULL_INSTALL);
        params.setAppPackageName(PACK);
        params.setSize(apk.length());
        int id = pi.createSession(params);
        try (PackageInstaller.Session s = pi.openSession(id)) {
            try (InputStream in = new FileInputStream(apk);
                 OutputStream out = s.openWrite("pack.apk", 0, apk.length())) {
                byte[] buf = new byte[65536];
                int n;
                while ((n = in.read(buf)) > 0) out.write(buf, 0, n);
                s.fsync(out);
            }
            Intent done = new Intent(c, InstallReceiver.class);
            PendingIntent pending = PendingIntent.getBroadcast(c, id, done,
                    PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_MUTABLE);
            s.commit(pending.getIntentSender());
        }
    }
}
