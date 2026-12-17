package com.monotonnoe.storeicons;

import java.text.Normalizer;
import java.util.Arrays;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;

/** Which App Store app an Android app is. */
final class Matcher {
    /**
     * The phone's own apps (Samsung's, Google's system apps) and the iPhone app that does the same,
     * by its iOS bundle ID. Apple's own apps are on the App Store (lookup by bundle ID), even those
     * that cannot be deleted (Phone, Messages, Camera, Photos, Safari, Wallet).
     */
    static final Map<String, String> SYSTEM = new HashMap<>();

    static {
        sys("com.apple.mobilephone", "com.samsung.android.dialer", "com.google.android.dialer", "com.android.dialer");
        sys("com.apple.MobileSMS", "com.samsung.android.messaging", "com.google.android.apps.messaging",
                "com.android.mms");
        sys("com.apple.camera", "com.sec.android.app.camera", "com.google.android.GoogleCamera",
                "com.android.camera2");
        sys("com.apple.mobileslideshow", "com.sec.android.gallery3d", "com.android.gallery3d");
        sys("com.apple.mobilesafari", "com.sec.android.app.sbrowser", "com.sec.android.app.sbrowser.beta");
        sys("com.apple.MobileAddressBook", "com.samsung.android.app.contacts", "com.google.android.contacts",
                "com.android.contacts");
        sys("com.apple.mobiletimer", "com.sec.android.app.clockpackage", "com.google.android.deskclock",
                "com.android.deskclock");
        sys("com.apple.calculator", "com.sec.android.app.popupcalculator", "com.google.android.calculator",
                "com.android.calculator2");
        sys("com.apple.mobilecal", "com.samsung.android.calendar", "com.android.calendar");
        sys("com.apple.mobilenotes", "com.samsung.android.app.notes");
        sys("com.apple.reminders", "com.samsung.android.app.reminder");
        sys("com.apple.weather", "com.sec.android.daemonapp", "com.samsung.android.weather");
        sys("com.apple.VoiceMemos", "com.sec.android.app.voicenote");
        sys("com.apple.mobilemail", "com.samsung.android.email.provider", "com.android.email");
        sys("com.apple.DocumentsApp", "com.sec.android.app.myfiles", "com.google.android.documentsui",
                "com.android.documentsui");
        sys("com.apple.Music", "com.sec.android.app.music");
        sys("com.apple.tips", "com.samsung.android.app.tips");
        sys("com.apple.Home", "com.samsung.android.oneconnect");
        sys("com.apple.Bridge", "com.samsung.android.app.watchmanager");
        sys("com.apple.findmy", "com.samsung.android.fmm");
        sys("com.apple.Translate", "com.samsung.android.app.interpreter");
        sys("com.apple.tv", "com.samsung.android.tvplus");
        sys("com.apple.Passbook", "com.samsung.android.spay");
        sys("com.apple.Health", "com.sec.android.app.shealth");
        sys("com.apple.shortcuts", "com.samsung.android.app.routines");
        sys("com.apple.Magnifier", "com.sec.android.app.magnifier", "com.samsung.android.app.magnifier");
        sys("com.apple.compass", "com.samsung.android.app.compass");
        sys("com.apple.measure", "com.samsung.android.app.measure");
        sys("com.apple.podcasts", "com.samsung.android.app.podcast");
        sys("com.apple.facetime", "com.google.android.apps.tachyon");
    }

    private static void sys(String bundleId, String... packages) {
        for (String p : packages) SYSTEM.put(p, bundleId);
    }

    private static final Set<String> NOISE = new HashSet<>(Arrays.asList(
            "com", "org", "net", "io", "co", "me", "de", "fr", "ru", "uk", "app", "apps", "android",
            "ios", "iphone", "mobile", "client", "the", "free", "pro", "lite", "www", "inc", "ltd",
            "llc", "gmbh", "sa", "sas", "limited", "corporation", "corp"));

    /** Accept a search result from this score on. */
    static final int ACCEPT = 70;

    private Matcher() {
    }

    /** How well an App Store result fits an app with this label and package (0 = not at all). */
    static int score(String label, String pkg, AppStore.App a, int rank) {
        String l = norm(label);
        String t = norm(a.name);
        String t0 = norm(head(a.name));
        if (l.isEmpty() || t.isEmpty()) return 0;
        int s;
        if (t.equals(l) || t0.equals(l)) s = 100;
        else if (t.startsWith(l + " ") || (!t0.isEmpty() && l.startsWith(t0 + " "))) s = 75;
        else if ((" " + t + " ").contains(" " + l + " ") || (" " + l + " ").contains(" " + t0 + " ")) s = 55;
        else s = 0;
        if (s == 0) return 0;
        Set<String> mine = tokens(pkg);
        Set<String> theirs = tokens(a.bundleId);
        theirs.addAll(tokens(a.artist));
        int common = 0;
        for (String w : mine) if (theirs.contains(w)) common++;
        s += 30 * Math.min(2, common);
        // Apple's own apps stand in only for the phone's own (SYSTEM): Google Maps, labelled
        // "Maps", is Google Maps on the iPhone too, not Apple's Maps.
        if (a.bundleId.startsWith("com.apple.") && !SYSTEM.containsKey(pkg)) s -= 50;
        if (rank < 5) s += 2 * (5 - rank);
        return s;
    }

    /** The best result of a search for this app, or null. */
    static AppStore.App best(String label, String pkg, List<AppStore.App> results) {
        AppStore.App best = null;
        int bestScore = 0;
        for (int i = 0; i < results.size(); i++) {
            int s = score(label, pkg, results.get(i), i);
            if (s > bestScore) {
                bestScore = s;
                best = results.get(i);
            }
        }
        return bestScore >= ACCEPT ? best : null;
    }

    /** The name before a subtitle ("Spotify : Musique et podcasts" -> "Spotify"). */
    private static String head(String name) {
        int cut = name.length();
        for (String sep : new String[]{" : ", ": ", " - ", " – ", " — ", " | ", "：", " ("}) {
            int i = name.indexOf(sep);
            if (i > 0) cut = Math.min(cut, i);
        }
        return name.substring(0, cut);
    }

    static String norm(String s) {
        String n = Normalizer.normalize(s, Normalizer.Form.NFD).replaceAll("\\p{M}+", "");
        return n.toLowerCase(Locale.ROOT).replaceAll("[^\\p{L}\\p{N}]+", " ").trim();
    }

    private static Set<String> tokens(String s) {
        Set<String> out = new HashSet<>();
        for (String w : norm(s.replace('.', ' ').replace('_', ' ')).split(" ")) {
            if (w.length() >= 3 && !NOISE.contains(w)) out.add(w);
        }
        return out;
    }
}
