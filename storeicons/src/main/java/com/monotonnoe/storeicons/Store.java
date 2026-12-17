package com.monotonnoe.storeicons;

import android.content.Context;

import org.json.JSONObject;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.nio.charset.StandardCharsets;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;

/**
 * What was found for each app (files/matches.json) and the downloaded icons (files/art, one
 * PNG per App Store app, kept: an icon already there is never downloaded again, so Apple's
 * standard icons come down once).
 */
final class Store {
    /** Found automatically. */
    static final String AUTO = "auto";
    /** Chosen by hand. */
    static final String MANUAL = "manual";
    /** Its own icon, by choice. */
    static final String OFF = "off";
    /** Nothing fitting on the App Store. */
    static final String NONE = "none";

    static final class Match {
        String state;
        String bundleId;
        String name;
        String artist;
        String artwork;

        boolean hasApp() {
            return (AUTO.equals(state) || MANUAL.equals(state)) && bundleId != null && artwork != null;
        }

        static Match of(String state, AppStore.App a) {
            Match m = new Match();
            m.state = state;
            if (a != null) {
                m.bundleId = a.bundleId;
                m.name = a.name;
                m.artist = a.artist;
                m.artwork = a.artwork;
            }
            return m;
        }

        AppStore.App app() {
            return new AppStore.App(bundleId, name, artist, artwork);
        }
    }

    static final int ART_SIZE = 512;

    private final File file;
    private final File art;
    final Map<String, Match> matches = new java.util.concurrent.ConcurrentHashMap<>();
    String country;
    int lastVersion;

    Store(Context c) {
        file = new File(c.getFilesDir(), "matches.json");
        art = new File(c.getFilesDir(), "art");
        //noinspection ResultOfMethodCallIgnored
        art.mkdirs();
        load();
        if (country == null || country.length() != 2) {
            String cc = c.getResources().getConfiguration().getLocales().get(0).getCountry();
            country = cc != null && cc.length() == 2 ? cc.toLowerCase() : "us";
        }
    }

    File artFile(String bundleId) {
        return new File(art, bundleId.replaceAll("[^A-Za-z0-9._-]", "_") + ".png");
    }

    boolean hasArt(Match m) {
        return m != null && m.hasApp() && artFile(m.bundleId).length() > 0;
    }

    /** The icon of this App Store app, from the cache or downloaded once. */
    File ensureArt(AppStore.App a) throws Exception {
        File f = artFile(a.bundleId);
        if (f.length() > 0) return f;
        AppStore.download(a.artwork(ART_SIZE), f);
        return f;
    }

    private synchronized void load() {
        if (!file.isFile()) return;
        try (FileInputStream in = new FileInputStream(file)) {
            JSONObject root = new JSONObject(new String(PackBuilder.read(in), StandardCharsets.UTF_8));
            country = root.optString("country", null);
            lastVersion = root.optInt("version", 0);
            JSONObject apps = root.optJSONObject("apps");
            if (apps == null) return;
            for (Iterator<String> it = apps.keys(); it.hasNext(); ) {
                String pkg = it.next();
                JSONObject o = apps.getJSONObject(pkg);
                Match m = new Match();
                m.state = o.optString("state", NONE);
                m.bundleId = o.optString("bundleId", null);
                m.name = o.optString("name", null);
                m.artist = o.optString("artist", null);
                m.artwork = o.optString("artwork", null);
                matches.put(pkg, m);
            }
        } catch (Exception e) {
            matches.clear();
        }
    }

    synchronized void save() {
        try {
            JSONObject apps = new JSONObject();
            for (Map.Entry<String, Match> e : new HashMap<>(matches).entrySet()) {
                Match m = e.getValue();
                JSONObject o = new JSONObject();
                o.put("state", m.state);
                if (m.bundleId != null) o.put("bundleId", m.bundleId);
                if (m.name != null) o.put("name", m.name);
                if (m.artist != null) o.put("artist", m.artist);
                if (m.artwork != null) o.put("artwork", m.artwork);
                apps.put(e.getKey(), o);
            }
            JSONObject root = new JSONObject();
            root.put("country", country);
            root.put("version", lastVersion);
            root.put("apps", apps);
            File tmp = new File(file.getPath() + ".tmp");
            try (FileOutputStream out = new FileOutputStream(tmp)) {
                out.write(root.toString(1).getBytes(StandardCharsets.UTF_8));
            }
            //noinspection ResultOfMethodCallIgnored
            tmp.renameTo(file);
        } catch (Exception ignored) {
        }
    }
}
