package com.monotonnoe.storeicons;

import android.os.SystemClock;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.List;

/**
 * Apple's public App Store search (the one apps.apple.com and iTunes use):
 * itunes.apple.com/search and /lookup. Apple allows about 20 requests a minute, so requests are
 * spaced out and a refusal waits a minute. Icons come from Apple's image server
 * (is*.mzstatic.com), which has no such limit.
 */
final class AppStore {
    /** One App Store app. */
    static final class App {
        final String bundleId;
        final String name;
        final String artist;
        final String artwork;

        App(String bundleId, String name, String artist, String artwork) {
            this.bundleId = bundleId;
            this.name = name;
            this.artist = artist;
            this.artwork = artwork;
        }

        /** The icon as a PNG of {@code size} px (Apple's server renders any size). */
        String artwork(int size) {
            int slash = artwork.lastIndexOf('/');
            return slash < 0 ? artwork : artwork.substring(0, slash + 1) + size + "x" + size + "bb.png";
        }
    }

    private static final long SPACING_MS = 3200;
    private static final long REFUSED_WAIT_MS = 61000;
    private static final int TRIES = 4;
    private static long lastRequest;

    private AppStore() {
    }

    /** Apps by their iOS bundle IDs (one request for up to 50 of them). */
    static List<App> lookup(List<String> bundleIds, String country) throws IOException, InterruptedException {
        List<App> out = new ArrayList<>();
        for (int i = 0; i < bundleIds.size(); i += 50) {
            StringBuilder ids = new StringBuilder();
            for (String id : bundleIds.subList(i, Math.min(bundleIds.size(), i + 50))) {
                if (ids.length() > 0) ids.append(',');
                ids.append(id);
            }
            out.addAll(parse(api("https://itunes.apple.com/lookup?bundleId=" + enc(ids.toString())
                    + "&country=" + enc(country))));
        }
        return out;
    }

    /** The App Store's search for {@code term}, best first. */
    static List<App> search(String term, String country, int limit) throws IOException, InterruptedException {
        return parse(api("https://itunes.apple.com/search?term=" + enc(term) + "&country=" + enc(country)
                + "&entity=software&limit=" + limit));
    }

    private static List<App> parse(String json) throws IOException {
        try {
            JSONArray results = new JSONObject(json).optJSONArray("results");
            List<App> out = new ArrayList<>();
            if (results == null) return out;
            for (int i = 0; i < results.length(); i++) {
                JSONObject r = results.getJSONObject(i);
                String art = r.optString("artworkUrl512", r.optString("artworkUrl100", ""));
                String id = r.optString("bundleId", "");
                if (art.isEmpty() || id.isEmpty()) continue;
                out.add(new App(id, r.optString("trackName", id), r.optString("artistName", ""), art));
            }
            return out;
        } catch (Exception e) {
            throw new IOException("App Store answer unreadable", e);
        }
    }

    private static String enc(String s) {
        try {
            return URLEncoder.encode(s, "UTF-8");
        } catch (Exception e) {
            return s;
        }
    }

    /** One request to Apple's search, spaced from the last one, waiting out a refusal. */
    private static String api(String url) throws IOException, InterruptedException {
        IOException last = null;
        for (int t = 0; t < TRIES; t++) {
            synchronized (AppStore.class) {
                long wait = lastRequest + SPACING_MS - SystemClock.elapsedRealtime();
                if (wait > 0) Thread.sleep(wait);
                lastRequest = SystemClock.elapsedRealtime();
            }
            HttpURLConnection c = open(url);
            try {
                int code = c.getResponseCode();
                if (code == 200) return new String(read(c.getInputStream()), StandardCharsets.UTF_8);
                last = new IOException("App Store answered " + code);
                if (code == 403 || code == 429 || code >= 500) {
                    synchronized (AppStore.class) {
                        lastRequest = SystemClock.elapsedRealtime() + REFUSED_WAIT_MS - SPACING_MS;
                    }
                    continue;
                }
                throw last;
            } catch (IOException e) {
                last = e;
            } finally {
                c.disconnect();
            }
        }
        throw last;
    }

    /** Downloads a file (an icon) to {@code to}, through a temporary file. */
    static void download(String url, File to) throws IOException {
        HttpURLConnection c = open(url);
        try {
            int code = c.getResponseCode();
            if (code != 200) throw new IOException("icon server answered " + code);
            File tmp = new File(to.getPath() + ".part");
            try (InputStream in = c.getInputStream(); FileOutputStream out = new FileOutputStream(tmp)) {
                byte[] buf = new byte[32768];
                int n;
                while ((n = in.read(buf)) > 0) out.write(buf, 0, n);
            }
            if (!tmp.renameTo(to)) throw new IOException("cannot save " + to);
        } finally {
            c.disconnect();
        }
    }

    static byte[] fetch(String url) throws IOException {
        HttpURLConnection c = open(url);
        try {
            if (c.getResponseCode() != 200) throw new IOException("answered " + c.getResponseCode());
            return read(c.getInputStream());
        } finally {
            c.disconnect();
        }
    }

    private static HttpURLConnection open(String url) throws IOException {
        HttpURLConnection c = (HttpURLConnection) new URL(url).openConnection();
        c.setConnectTimeout(15000);
        c.setReadTimeout(30000);
        c.setRequestProperty("User-Agent", "StoreIcons/1.0 (Android)");
        return c;
    }

    private static byte[] read(InputStream in) throws IOException {
        try (InputStream s = in) {
            ByteArrayOutputStream b = new ByteArrayOutputStream();
            byte[] buf = new byte[16384];
            int n;
            while ((n = s.read(buf)) > 0) b.write(buf, 0, n);
            return b.toByteArray();
        }
    }
}
