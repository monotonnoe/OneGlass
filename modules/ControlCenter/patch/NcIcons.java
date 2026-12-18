/*
 * OneGlass — proprietary. Copyright (c) 2026 OneGlass. All rights reserved.
 * Licensed, not sold; see the LICENSE at the repository root. No reverse
 * engineering, derivative works or redistribution, including ports or
 * adaptations to other vendor firmwares such as Transsion HiOS / XOS / itel OS.
 */
package dev.flexy.controlcenter;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.ContentResolver;
import android.content.ContentValues;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.content.res.Resources;
import android.content.res.XmlResourceParser;
import android.util.DisplayMetrics;
import android.util.LruCache;
import android.view.Gravity;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import android.widget.GridView;
import android.widget.Toast;
import android.content.SharedPreferences;
import android.os.HandlerThread;
import java.util.HashMap;
import java.util.LinkedHashSet;
import java.util.Map;
import java.util.Set;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserFactory;
import android.database.Cursor;
import android.database.MatrixCursor;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.text.Editable;
import android.text.TextWatcher;
import android.view.View;
import android.widget.EditText;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.lang.ref.WeakReference;
import java.text.Collator;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;

/**
 * The notification center's own app icons (2.53): in the module's settings a page lists the
 * apps (name, search, the icon used now on the right); a tap picks a picture for that app or
 * puts One UI's icon back. The pictures live in the module app's files and reach System UI
 * through the module's provider: {@code /nc_icons} lists them (package, stamp) and
 * {@code /nc_icon?p=package} gives one as PNG bytes.
 *
 * <p>Wired from Haptics (the row under the notification center switch, the page, the provider)
 * and from SettingsActivity.onActivityResult (the picked picture).
 */
final class NcIcons {
    // ---- 2.90: a panel's content is cut to the panel's own rounded shape (it came out of the
    // corners and over the top edge, as the sheet of the controls' gallery and the menus).
    private static final Path CLIP = new Path();
    private static final RectF CLIP_RECT = new RectF();

    /** Clips the canvas to {@code r} with corners of {@code radius} (as the glass has them). */
    static void clip(Canvas c, RectF r, float radius, boolean continuous) {
        float m = Math.min(radius, Math.min(r.width(), r.height()) / 2f);
        if (!(m >= 1f)) {
            c.clipRect(r);
            return;
        }
        CLIP.rewind();
        if (continuous) {
            ContinuousCorners.path(CLIP, r, m);
        } else {
            CLIP.addRoundRect(r, m, m, Path.Direction.CW);
        }
        c.clipPath(CLIP);
    }

    /** The gallery's sheet: rounded at the top, going on below the screen. */
    static void clipSheet(Canvas c, RectF r, float radius, float screenH) {
        CLIP_RECT.set(r.left, r.top, r.right, Math.max(r.bottom, screenH) + radius);
        clip(c, CLIP_RECT, radius, true);
    }

    static final String PAGE = "nc_icons";
    static final String LIST = "/nc_icons";
    static final String ONE = "/nc_icon";
    /** 2.57: System UI tells which apps post notifications (with their name and One UI icon). */
    static final String SEEN = "/nc_seen";
    private static final String SEEN_DIR = "nc_seen";
    private static final String SEEN_SET = "nc_seen";
    private static final String SEEN_LABEL = "nc_seen_l_";
    /** The pack setting meaning "every app's own icon" (as BlurIcons' "app"). */
    private static final String APP = "app";
    static final Uri SETTINGS = Uri.parse("content://dev.flexy.controlcenter.settings");
    private static final String DIR = "nc_icons";
    private static final int SIZE = 192;
    private static final int REQUEST = 0x4E43;
    /** Notifications' colour on iOS. */
    private static final int ROW_COLOR = 0xFFFF3B30;
    private static final Handler MAIN = new Handler(Looper.getMainLooper());

    private static String pendingPkg;
    private static WeakReference<ImageView> pendingView = new WeakReference<>(null);
    private static List<App> apps;

    private NcIcons() {
    }

    private static final class App {
        String pkg;
        String cls;
        String label;
        String search;
        Drawable icon;
    }

    // ---- the provider (the module app's process)

    static Cursor query(Context c, Uri uri) {
        if (uri == null) return null;
        String path = uri.getPath();
        if (LIST.equals(path)) {
            MatrixCursor m = new MatrixCursor(new String[]{"pkg", "stamp"});
            File[] fs = dir(c).listFiles();
            if (fs != null) {
                for (File f : fs) {
                    String n = f.getName();
                    if (!n.endsWith(".png")) continue;
                    m.addRow(new Object[]{n.substring(0, n.length() - 4), f.lastModified()});
                }
            }
            return m;
        }
        if (ONE.equals(path)) {
            String pkg = uri.getQueryParameter("p");
            MatrixCursor m = new MatrixCursor(new String[]{"png"});
            if (pkg == null || !safe(pkg)) return m;
            File f = new File(dir(c), pkg + ".png");
            if (!f.isFile()) return m;
            try (FileInputStream in = new FileInputStream(f)) {
                m.addRow(new Object[]{read(in)});
            } catch (Throwable ignored) {
                // None then.
            }
            return m;
        }
        return null;
    }

    private static File dir(Context c) {
        File d = new File(c.getFilesDir(), DIR);
        if (!d.isDirectory()) d.mkdirs();
        return d;
    }

    private static boolean safe(String pkg) {
        return pkg.matches("[A-Za-z0-9_.]+");
    }

    private static byte[] read(InputStream in) throws Exception {
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        byte[] b = new byte[16384];
        int n;
        while ((n = in.read(b)) > 0) out.write(b, 0, n);
        return out.toByteArray();
    }

    /** The provider's update(): an app seen posting notifications (from System UI). */
    static int update(Context c, Uri uri, ContentValues v) {
        if (uri == null || v == null || !SEEN.equals(uri.getPath())) return 0;
        String pkg = v.getAsString("pkg");
        if (pkg == null || !safe(pkg)) return 0;
        SharedPreferences p = prefs(c);
        Set<String> had = p.getStringSet(SEEN_SET, null);
        Set<String> set = had != null ? new HashSet<>(had) : new HashSet<String>();
        set.add(pkg);
        SharedPreferences.Editor e = p.edit().putStringSet(SEEN_SET, set);
        String label = v.getAsString("label");
        if (label != null && !label.isEmpty()) e.putString(SEEN_LABEL + pkg, label);
        e.commit();
        byte[] png = v.getAsByteArray("png");
        if (png != null && png.length > 0) {
            File d = new File(c.getFilesDir(), SEEN_DIR);
            if (!d.isDirectory()) d.mkdirs();
            try (FileOutputStream out = new FileOutputStream(new File(d, pkg + ".png"))) {
                out.write(png);
            } catch (Throwable ignored) {
                // The name is enough.
            }
        }
        return 1;
    }

    private static final HashSet<String> reported = new HashSet<>();

    /** System UI: tell the settings app about an app with notifications, once per start. */
    static void report(final Context c, final String pkg, final Drawable icon) {
        synchronized (reported) {
            if (pkg == null || !reported.add(pkg)) return;
        }
        new Thread(new Runnable() {
            @Override
            public void run() {
                try {
                    PackageManager pm = c.getPackageManager();
                    ContentValues v = new ContentValues();
                    v.put("pkg", pkg);
                    try {
                        v.put("label", String.valueOf(pm.getApplicationLabel(
                                pm.getApplicationInfo(pkg, 0))));
                    } catch (Throwable ignored) {
                        // No name then.
                    }
                    if (icon != null) {
                        Bitmap b = Bitmap.createBitmap(96, 96, Bitmap.Config.ARGB_8888);
                        Drawable d = icon.getConstantState() != null
                                ? icon.getConstantState().newDrawable().mutate() : icon;
                        d.setBounds(0, 0, 96, 96);
                        d.draw(new Canvas(b));
                        ByteArrayOutputStream out = new ByteArrayOutputStream();
                        b.compress(Bitmap.CompressFormat.PNG, 100, out);
                        v.put("png", out.toByteArray());
                    }
                    c.getContentResolver().update(Uri.withAppendedPath(SETTINGS, SEEN.substring(1)),
                            v, null, null);
                } catch (Throwable ignored) {
                    // The settings app is not there.
                }
            }
        }, "nc-seen").start();
    }

    // ---- System UI: reading them

    /** Package to picture, as the provider has them now (on a worker thread). */
    static void load(Context c, java.util.Map<String, Bitmap> into, java.util.Map<String, Long> stamps) {
        ContentResolver r = c.getContentResolver();
        HashSet<String> seen = new HashSet<>();
        try (Cursor cur = r.query(Uri.withAppendedPath(SETTINGS, LIST.substring(1)), null, null,
                null, null)) {
            if (cur == null) return;
            while (cur.moveToNext()) {
                String pkg = cur.getString(0);
                long stamp = cur.getLong(1);
                seen.add(pkg);
                Long had = stamps.get(pkg);
                if (had != null && had == stamp && into.containsKey(pkg)) continue;
                Bitmap b = null;
                try (Cursor one = r.query(SETTINGS.buildUpon().appendPath(ONE.substring(1))
                        .appendQueryParameter("p", pkg).build(), null, null, null, null)) {
                    if (one != null && one.moveToFirst()) {
                        byte[] png = one.getBlob(0);
                        if (png != null) b = BitmapFactory.decodeByteArray(png, 0, png.length);
                    }
                }
                if (b != null) {
                    into.put(pkg, b);
                    stamps.put(pkg, stamp);
                }
            }
        } catch (Throwable t) {
            return;
        }
        into.keySet().retainAll(seen);
        stamps.keySet().retainAll(seen);
    }

    // ---- the settings app

    static String title(Rows rows) {
        return text(rows).title;
    }

    static void mainRow(final SettingsActivity activity, Rows rows, Rows.Card card) {
        final Text t = text(rows);
        int n = 0;
        File[] fs = dir(activity).listFiles();
        if (fs != null) for (File f : fs) if (f.getName().endsWith(".png")) n++;
        rows.navRow(card, ROW_COLOR, "bell", t.title, n > 0 ? String.valueOf(n) : t.standard,
                new Runnable() {
                    @Override
                    public void run() {
                        SettingsActivity.access$9001(activity, PAGE);
                    }
                });
    }

    static boolean build(final SettingsActivity activity, final Rows rows, Page page) {
        if (page == null || !PAGE.equals(page.id)) return false;
        final Text t = text(rows);
        LinearLayout c = page.content;
        final EditText search = SettingsActivity.access$9002(activity, c);
        // 2.56: a whole icon pack at once.
        Rows.Section ps = rows.section(c, t.packHeader, t.packFooter);
        final Rows.Row[] packRow = new Rows.Row[1];
        packRow[0] = rows.navRow(ps.card, PACK_COLOR, "grid", t.pack, packName(activity, t),
                new Runnable() {
                    @Override
                    public void run() {
                        choosePack(activity, t, packRow[0]);
                    }
                });
        final Rows.Section list = rows.section(c, null, t.footer);
        final Rows.Row loading = rows.row(list.card, t.loading, null);
        final TextView none = rows.footer(c, t.noResults);
        none.setVisibility(View.GONE);
        final List<Rows.Row> made = new ArrayList<>();
        final Runnable filter = new Runnable() {
            @Override
            public void run() {
                String q = search.getText().toString().trim().toLowerCase(Locale.ROOT);
                int shown = 0;
                for (Rows.Row r : made) {
                    boolean on = q.isEmpty() || ((App) r.getTag()).search.contains(q);
                    r.setVisibility(on ? View.VISIBLE : View.GONE);
                    if (on) shown++;
                }
                boolean empty = !made.isEmpty() && shown == 0;
                list.card.setVisibility(empty ? View.GONE : View.VISIBLE);
                none.setVisibility(empty ? View.VISIBLE : View.GONE);
                list.card.invalidate();
            }
        };
        search.addTextChangedListener(new TextWatcher() {
            @Override
            public void beforeTextChanged(CharSequence s, int a, int b, int d) {
            }

            @Override
            public void onTextChanged(CharSequence s, int a, int b, int d) {
            }

            @Override
            public void afterTextChanged(Editable e) {
                filter.run();
            }
        });
        withApps(activity, new Runnable() {
            @Override
            public void run() {
                if (activity.isDestroyed()) return;
                list.card.removeView(loading);
                icons.clear();
                for (final App a : apps) {
                    final Rows.Row r = rows.row(list.card, a.label, null);
                    final ImageView iv = new ImageView(activity);
                    iv.setScaleType(ImageView.ScaleType.FIT_CENTER);
                    iv.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO);
                    show(activity, iv, a);
                    icons.put(a.pkg, new WeakReference<>(iv));
                    LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                            rows.ui.px(30f), rows.ui.px(30f));
                    lp.leftMargin = rows.ui.px(8f);
                    r.addView(iv, lp);
                    r.icon = iv;
                    r.setTag(a);
                    rows.tappable(r, new Runnable() {
                        @Override
                        public void run() {
                            choose(activity, t, a, iv);
                        }
                    });
                    made.add(r);
                }
                filter.run();
            }
        });
        return true;
    }

    /** The icon the notification center uses for the app now: its own picture or One UI's. */
    private static void show(Context c, ImageView iv, App a) {
        File f = new File(dir(c), a.pkg + ".png");
        Bitmap b = f.isFile() ? BitmapFactory.decodeFile(f.getPath()) : null;
        if (b != null) iv.setImageDrawable(new BitmapDrawable(c.getResources(), b));
        else iv.setImageDrawable(a.icon);
    }

    private static void choose(final Activity activity, final Text t, final App a, final ImageView iv) {
        final File f = new File(dir(activity), a.pkg + ".png");
        String[] items = f.isFile() ? new String[]{t.fromPack, t.appIcon, t.pick, t.reset}
                : new String[]{t.fromPack, t.appIcon, t.pick};
        new AlertDialog.Builder(activity)
                .setTitle(a.label)
                .setItems(items, (d, which) -> {
                    if (which == 0) {
                        fromPack(activity, t, a, iv);
                    } else if (which == 1) {
                        appIcon(activity, a, iv);
                    } else if (which == 2) {
                        pick(activity, a.pkg, iv);
                    } else {
                        f.delete();
                        unpack(activity, a.pkg);
                        iv.setImageDrawable(a.icon);
                        changed(activity);
                    }
                })
                .show();
    }

    private static void pick(Activity activity, String pkg, ImageView iv) {
        pendingPkg = pkg;
        pendingView = new WeakReference<>(iv);
        try {
            Intent i = new Intent(Intent.ACTION_OPEN_DOCUMENT);
            i.addCategory(Intent.CATEGORY_OPENABLE);
            i.setType("image/*");
            activity.startActivityForResult(i, REQUEST);
        } catch (Throwable t) {
            try {
                activity.startActivityForResult(new Intent(Intent.ACTION_GET_CONTENT)
                        .setType("image/*"), REQUEST);
            } catch (Throwable ignored) {
                pendingPkg = null;
            }
        }
    }

    /** From SettingsActivity.onActivityResult: true when the result was ours. */
    static boolean onResult(final Activity activity, int request, int result, Intent data) {
        if (request != REQUEST) return false;
        final String pkg = pendingPkg;
        pendingPkg = null;
        final Uri uri = data != null ? data.getData() : null;
        if (result != Activity.RESULT_OK || uri == null || pkg == null) return true;
        final Context app = activity.getApplicationContext();
        new Thread(new Runnable() {
            @Override
            public void run() {
                final Bitmap b = square(app, uri);
                boolean ok = false;
                if (b != null) {
                    File f = new File(dir(app), pkg + ".png");
                    File tmp = new File(dir(app), pkg + ".tmp");
                    try (FileOutputStream out = new FileOutputStream(tmp)) {
                        ok = b.compress(Bitmap.CompressFormat.PNG, 100, out);
                    } catch (Throwable ignored) {
                        ok = false;
                    }
                    ok = ok && tmp.renameTo(f);
                    if (!ok) tmp.delete();
                }
                final boolean saved = ok;
                if (ok) unpack(app, pkg);
                MAIN.post(new Runnable() {
                    @Override
                    public void run() {
                        if (!saved) return;
                        ImageView iv = pendingView.get();
                        if (iv != null) {
                            iv.setImageDrawable(new BitmapDrawable(app.getResources(), b));
                        }
                        changed(app);
                    }
                });
            }
        }, "nc-icon").start();
        return true;
    }

    /** The picture's middle square at 192 px. */
    private static Bitmap square(Context c, Uri uri) {
        try {
            BitmapFactory.Options o = new BitmapFactory.Options();
            o.inJustDecodeBounds = true;
            try (InputStream in = c.getContentResolver().openInputStream(uri)) {
                BitmapFactory.decodeStream(in, null, o);
            }
            int side = Math.min(o.outWidth, o.outHeight);
            if (side <= 0) return null;
            int sample = 1;
            while (side / (sample * 2) >= SIZE) sample *= 2;
            BitmapFactory.Options d = new BitmapFactory.Options();
            d.inSampleSize = sample;
            Bitmap src;
            try (InputStream in = c.getContentResolver().openInputStream(uri)) {
                src = BitmapFactory.decodeStream(in, null, d);
            }
            if (src == null) return null;
            int s = Math.min(src.getWidth(), src.getHeight());
            int x = (src.getWidth() - s) / 2;
            int y = (src.getHeight() - s) / 2;
            Bitmap out = Bitmap.createBitmap(SIZE, SIZE, Bitmap.Config.ARGB_8888);
            new Canvas(out).drawBitmap(src, new Rect(x, y, x + s, y + s),
                    new Rect(0, 0, SIZE, SIZE), new Paint(Paint.FILTER_BITMAP_FLAG));
            src.recycle();
            return out;
        } catch (Throwable t) {
            return null;
        }
    }

    private static void changed(Context c) {
        try {
            c.getContentResolver().notifyChange(SETTINGS, null);
        } catch (Throwable ignored) {
            // System UI reads them when the notification center opens next.
        }
    }

    /** The launcher's apps, one row each, sorted by name (loaded once, off the main thread). */
    private static void withApps(final Activity activity, final Runnable then) {
        if (apps != null) {
            then.run();
            return;
        }
        final PackageManager pm = activity.getPackageManager();
        final String me = activity.getPackageName();
        new Thread(new Runnable() {
            @Override
            public void run() {
                final List<App> out = new ArrayList<>();
                HashSet<String> seen = new HashSet<>();
                try {
                    for (ResolveInfo ri : pm.queryIntentActivities(new Intent(Intent.ACTION_MAIN)
                            .addCategory(Intent.CATEGORY_LAUNCHER), 0)) {
                        if (ri.activityInfo == null) continue;
                        String pkg = ri.activityInfo.packageName;
                        if (me.equals(pkg) || !seen.add(pkg)) continue;
                        App a = new App();
                        a.pkg = pkg;
                        a.cls = ri.activityInfo.name;
                        CharSequence l = null;
                        try {
                            ApplicationInfo ai = pm.getApplicationInfo(pkg, 0);
                            l = pm.getApplicationLabel(ai);
                            a.icon = pm.getApplicationIcon(ai);
                        } catch (Throwable ignored) {
                            a.icon = ri.loadIcon(pm);
                        }
                        a.label = l != null ? l.toString() : pkg;
                        a.search = (a.label + " " + pkg).toLowerCase(Locale.ROOT);
                        out.add(a);
                    }
                    // Apps that post notifications without a launcher icon (screenshots, the
                    // system's own): as System UI told, with its name and One UI icon.
                    SharedPreferences sp = activity.getSharedPreferences(PREFS, 0);
                    Set<String> seenSet = sp.getStringSet(SEEN_SET, null);
                    if (seenSet != null) {
                        for (String pkg : new ArrayList<>(seenSet)) {
                            if (me.equals(pkg) || !safe(pkg) || !seen.add(pkg)) continue;
                            App a = new App();
                            a.pkg = pkg;
                            String l = sp.getString(SEEN_LABEL + pkg, null);
                            try {
                                ApplicationInfo ai = pm.getApplicationInfo(pkg, 0);
                                if (l == null) l = String.valueOf(pm.getApplicationLabel(ai));
                                a.icon = pm.getApplicationIcon(ai);
                            } catch (Throwable ignored) {
                                // Not visible to the settings app: what System UI sent.
                            }
                            if (a.icon == null) {
                                File f = new File(new File(activity.getFilesDir(), SEEN_DIR),
                                        pkg + ".png");
                                Bitmap b = f.isFile() ? BitmapFactory.decodeFile(f.getPath()) : null;
                                if (b != null) {
                                    a.icon = new BitmapDrawable(activity.getResources(), b);
                                }
                            }
                            a.label = l != null ? l : pkg;
                            a.search = (a.label + " " + pkg).toLowerCase(Locale.ROOT);
                            out.add(a);
                        }
                    }
                    final Collator col = Collator.getInstance();
                    Collections.sort(out, new Comparator<App>() {
                        @Override
                        public int compare(App x, App y) {
                            int c = col.compare(x.label, y.label);
                            return c != 0 ? c : x.pkg.compareTo(y.pkg);
                        }
                    });
                } catch (Throwable ignored) {
                    // What there is.
                }
                MAIN.post(new Runnable() {
                    @Override
                    public void run() {
                        apps = out;
                        then.run();
                    }
                });
            }
        }, "nc-icon-apps").start();
    }

    // ---- icon packs (2.56): ADW / Nova style packs, appfilter.xml and drawable.xml

    private static final int PACK_COLOR = 0xFF5856D6;
    private static final String PREFS = "controlcenter";
    private static final String PACK = "nc_pack";
    private static final String PACK_APPS = "nc_pack_apps";
    private static final String[] PACK_ACTIONS = {
        "org.adw.launcher.THEMES", "com.novalauncher.THEME", "com.teslacoilsw.launcher.THEME",
        "com.gau.go.launcherex.theme", "com.anddoes.launcher.THEME",
        "com.fede.launcher.THEME_ICONPACK", "org.adw.ActivityStarter.THEMES",
        "com.dlto.atom.launcher.THEME", "ch.deletescape.lawnchair.ICONPACK",
        "app.lawnchair.icons.THEMED_ICON", "com.lge.launcher2.THEME",
    };
    private static final Map<String, WeakReference<ImageView>> icons = new HashMap<>();
    private static PackData opened;

    private static final class Pack {
        String pkg;
        String label;
    }

    private static final class PackData {
        String pkg;
        Resources res;
        final Map<String, String> byComponent = new HashMap<>();
        final Map<String, String> byPkg = new HashMap<>();
        final List<String> all = new ArrayList<>();
    }

    private static SharedPreferences prefs(Context c) {
        return c.getSharedPreferences(PREFS, 0);
    }

    private static String packName(Context c, Text t) {
        String p = prefs(c).getString(PACK, null);
        if (p == null) return t.none;
        if (APP.equals(p)) return t.appIcons;
        try {
            PackageManager pm = c.getPackageManager();
            return pm.getApplicationLabel(pm.getApplicationInfo(p, 0)).toString();
        } catch (Throwable e) {
            return t.none;
        }
    }

    /** The app's icon is its own again (a picture picked by hand, or none): not the pack's. */
    private static void unpack(Context c, String pkg) {
        SharedPreferences p = prefs(c);
        Set<String> set = p.getStringSet(PACK_APPS, null);
        if (set == null || !set.contains(pkg)) return;
        Set<String> n = new HashSet<>(set);
        n.remove(pkg);
        p.edit().putStringSet(PACK_APPS, n).commit();
    }

    private static List<Pack> packs(PackageManager pm) {
        LinkedHashSet<String> seen = new LinkedHashSet<>();
        List<Pack> out = new ArrayList<>();
        for (String a : PACK_ACTIONS) {
            try {
                for (ResolveInfo ri : pm.queryIntentActivities(new Intent(a), 0)) {
                    if (ri.activityInfo == null || !seen.add(ri.activityInfo.packageName)) continue;
                    Pack k = new Pack();
                    k.pkg = ri.activityInfo.packageName;
                    try {
                        k.label = pm.getApplicationLabel(pm.getApplicationInfo(k.pkg, 0)).toString();
                    } catch (Throwable e) {
                        k.label = k.pkg;
                    }
                    out.add(k);
                }
            } catch (Throwable ignored) {
                // The next kind.
            }
        }
        final Collator col = Collator.getInstance();
        Collections.sort(out, new Comparator<Pack>() {
            @Override
            public int compare(Pack x, Pack y) {
                return col.compare(x.label, y.label);
            }
        });
        return out;
    }

    private static XmlPullParser xml(Resources res, String pkg, String name) {
        try {
            int id = res.getIdentifier(name, "xml", pkg);
            if (id != 0) return res.getXml(id);
        } catch (Throwable ignored) {
            // Then the assets.
        }
        try {
            InputStream in = res.getAssets().open(name + ".xml");
            XmlPullParser x = XmlPullParserFactory.newInstance().newPullParser();
            x.setInput(in, null);
            return x;
        } catch (Throwable e) {
            return null;
        }
    }

    /** A pack's appfilter (component to drawable) and its list of drawables. */
    private static PackData open(Context c, String pkg) {
        PackData cached = opened;
        if (cached != null && pkg.equals(cached.pkg)) return cached;
        PackData d = new PackData();
        d.pkg = pkg;
        try {
            d.res = c.getPackageManager().getResourcesForApplication(pkg);
        } catch (Throwable e) {
            return null;
        }
        LinkedHashSet<String> names = new LinkedHashSet<>();
        XmlPullParser x = xml(d.res, pkg, "appfilter");
        if (x != null) {
            try {
                for (int e = x.getEventType(); e != XmlPullParser.END_DOCUMENT; e = x.next()) {
                    if (e != XmlPullParser.START_TAG || !"item".equals(x.getName())) continue;
                    String comp = x.getAttributeValue(null, "component");
                    String draw = x.getAttributeValue(null, "drawable");
                    if (comp == null || draw == null || draw.isEmpty()) continue;
                    names.add(draw);
                    int a = comp.indexOf('{');
                    int b = comp.lastIndexOf('}');
                    String cn = comp.substring(a + 1, b > a ? b : comp.length());
                    int slash = cn.indexOf('/');
                    if (slash <= 0) continue;
                    String p = cn.substring(0, slash);
                    String k = cn.substring(slash + 1);
                    if (k.startsWith(".")) k = p + k;
                    d.byComponent.put(p + "/" + k, draw);
                    if (!d.byPkg.containsKey(p)) d.byPkg.put(p, draw);
                }
            } catch (Throwable ignored) {
                // What was read.
            }
            if (x instanceof XmlResourceParser) ((XmlResourceParser) x).close();
        }
        LinkedHashSet<String> listed = new LinkedHashSet<>();
        XmlPullParser y = xml(d.res, pkg, "drawable");
        if (y != null) {
            try {
                for (int e = y.getEventType(); e != XmlPullParser.END_DOCUMENT; e = y.next()) {
                    if (e != XmlPullParser.START_TAG || !"item".equals(y.getName())) continue;
                    String draw = y.getAttributeValue(null, "drawable");
                    if (draw != null && !draw.isEmpty()) listed.add(draw);
                }
            } catch (Throwable ignored) {
                // What was read.
            }
            if (y instanceof XmlResourceParser) ((XmlResourceParser) y).close();
        }
        listed.addAll(names);
        for (String n : listed) {
            if (d.res.getIdentifier(n, "drawable", pkg) != 0) d.all.add(n);
        }
        Collections.sort(d.all);
        opened = d;
        return d;
    }

    private static String drawableFor(PackData d, App a) {
        String n = a.cls != null ? d.byComponent.get(a.pkg + "/" + a.cls) : null;
        return n != null ? n : d.byPkg.get(a.pkg);
    }

    private static Bitmap render(PackData d, String name, int size) {
        try {
            int id = d.res.getIdentifier(name, "drawable", d.pkg);
            if (id == 0) return null;
            Drawable dr = d.res.getDrawableForDensity(id, DisplayMetrics.DENSITY_XXXHIGH, null);
            if (dr == null) return null;
            Bitmap b = Bitmap.createBitmap(size, size, Bitmap.Config.ARGB_8888);
            dr.setBounds(0, 0, size, size);
            dr.draw(new Canvas(b));
            return b;
        } catch (Throwable e) {
            return null;
        }
    }

    private static boolean save(Context c, String pkg, Bitmap b) {
        File f = new File(dir(c), pkg + ".png");
        File tmp = new File(dir(c), pkg + ".tmp");
        boolean ok;
        try (FileOutputStream out = new FileOutputStream(tmp)) {
            ok = b.compress(Bitmap.CompressFormat.PNG, 100, out);
        } catch (Throwable e) {
            ok = false;
        }
        ok = ok && tmp.renameTo(f);
        if (!ok) tmp.delete();
        return ok;
    }

    /** The app's own icon (not One UI's tray version) as its picture. */
    private static void appIcon(Activity activity, final App a, final ImageView iv) {
        final Context c = activity.getApplicationContext();
        final Bitmap b = renderApp(a, SIZE);
        if (b == null || !save(c, a.pkg, b)) return;
        unpack(c, a.pkg);
        iv.setImageDrawable(new BitmapDrawable(c.getResources(), b));
        changed(c);
    }

    private static Bitmap renderApp(App a, int size) {
        if (a.icon == null) return null;
        try {
            Bitmap b = Bitmap.createBitmap(size, size, Bitmap.Config.ARGB_8888);
            Drawable d = a.icon.getConstantState() != null
                    ? a.icon.getConstantState().newDrawable().mutate() : a.icon;
            d.setBounds(0, 0, size, size);
            d.draw(new Canvas(b));
            return b;
        } catch (Throwable e) {
            return null;
        }
    }

    /** The installed packs, off the main thread, then {@code then} with them. */
    private interface PacksThen {
        void run(List<Pack> packs);
    }

    private static void withPacks(final Activity activity, final PacksThen then) {
        final PackageManager pm = activity.getPackageManager();
        new Thread(new Runnable() {
            @Override
            public void run() {
                final List<Pack> ps = packs(pm);
                MAIN.post(new Runnable() {
                    @Override
                    public void run() {
                        if (!activity.isDestroyed()) then.run(ps);
                    }
                });
            }
        }, "nc-icon-packs").start();
    }

    /** The page's "Icon Pack" row: none, or a pack put on every app it has. */
    private static void choosePack(final Activity activity, final Text t, final Rows.Row row) {
        withPacks(activity, new PacksThen() {
            @Override
            public void run(final List<Pack> ps) {
                String cur = prefs(activity).getString(PACK, null);
                // As BlurIcons: One UI's, every app's own, or a pack.
                Pack own = new Pack();
                own.pkg = APP;
                own.label = t.appIcons;
                ps.add(0, own);
                String[] items = new String[ps.size() + 1];
                int checked = 0;
                items[0] = t.none;
                for (int i = 0; i < ps.size(); i++) {
                    items[i + 1] = ps.get(i).label;
                    if (ps.get(i).pkg.equals(cur)) checked = i + 1;
                }
                AlertDialog.Builder b = new AlertDialog.Builder(activity).setTitle(t.choosePack);
                if (ps.size() == 1) b.setMessage(t.noPacks + ".\n\n" + t.packFooter);
                b.setSingleChoiceItems(items, checked, (d, which) -> {
                    d.dismiss();
                    applyPack(activity, t, which == 0 ? null : ps.get(which - 1), row);
                });
                b.show();
            }
        });
    }

    private static void applyPack(final Activity activity, final Text t, final Pack pack,
            final Rows.Row row) {
        if (row != null && row.value != null) row.value.setText(t.applying);
        final Context app = activity.getApplicationContext();
        withApps(activity, new Runnable() {
            @Override
            public void run() {
                final List<App> list = apps;
                new Thread(new Runnable() {
                    @Override
                    public void run() {
                        SharedPreferences p = prefs(app);
                        Set<String> old = p.getStringSet(PACK_APPS, null);
                        Set<String> was = old != null ? new HashSet<>(old) : new HashSet<String>();
                        for (String pkg : was) {
                            if (safe(pkg)) new File(dir(app), pkg + ".png").delete();
                        }
                        Set<String> now = new HashSet<>();
                        boolean own = pack != null && APP.equals(pack.pkg);
                        PackData d = pack != null && !own ? open(app, pack.pkg) : null;
                        if (own) {
                            for (App a : list) {
                                if (new File(dir(app), a.pkg + ".png").isFile()) continue; // by hand
                                Bitmap b = renderApp(a, SIZE);
                                if (b != null && save(app, a.pkg, b)) now.add(a.pkg);
                            }
                        }
                        if (d != null) {
                            for (App a : list) {
                                if (new File(dir(app), a.pkg + ".png").isFile()) continue; // by hand
                                String n = drawableFor(d, a);
                                if (n == null) continue;
                                Bitmap b = render(d, n, SIZE);
                                if (b != null && save(app, a.pkg, b)) now.add(a.pkg);
                            }
                        }
                        p.edit().putString(PACK, d != null || own ? pack.pkg : null)
                                .putStringSet(PACK_APPS, now).commit();
                        final int n = now.size();
                        final Set<String> touched = new HashSet<>(was);
                        touched.addAll(now);
                        MAIN.post(new Runnable() {
                            @Override
                            public void run() {
                                changed(app);
                                if (row != null && row.value != null) {
                                    row.value.setText(packName(app, t));
                                }
                                if (pack != null) {
                                    Toast.makeText(app, t.applied + n, Toast.LENGTH_SHORT).show();
                                }
                                for (App a : list) {
                                    if (!touched.contains(a.pkg)) continue;
                                    WeakReference<ImageView> r = icons.get(a.pkg);
                                    ImageView iv = r != null ? r.get() : null;
                                    if (iv != null) show(app, iv, a);
                                }
                            }
                        });
                    }
                }, "nc-icon-pack").start();
            }
        });
    }

    /** One app's icon picked from a pack: its own first, then every icon, with a search. */
    private static void fromPack(final Activity activity, final Text t, final App a,
            final ImageView iv) {
        withPacks(activity, new PacksThen() {
            @Override
            public void run(final List<Pack> ps) {
                if (ps.isEmpty()) {
                    Toast.makeText(activity, t.noPacks, Toast.LENGTH_LONG).show();
                    return;
                }
                if (ps.size() == 1) {
                    grid(activity, t, a, iv, ps.get(0));
                    return;
                }
                String[] items = new String[ps.size()];
                for (int i = 0; i < items.length; i++) items[i] = ps.get(i).label;
                new AlertDialog.Builder(activity).setTitle(t.choosePack)
                        .setItems(items, (d, which) -> grid(activity, t, a, iv, ps.get(which)))
                        .show();
            }
        });
    }

    private static void grid(final Activity activity, final Text t, final App a,
            final ImageView iv, final Pack pack) {
        final Context app = activity.getApplicationContext();
        final Toast wait = Toast.makeText(activity, t.loading, Toast.LENGTH_SHORT);
        wait.show();
        new Thread(new Runnable() {
            @Override
            public void run() {
                final PackData d = open(app, pack.pkg);
                MAIN.post(new Runnable() {
                    @Override
                    public void run() {
                        wait.cancel();
                        if (d == null || activity.isDestroyed()) return;
                        showGrid(activity, t, a, iv, pack, d);
                    }
                });
            }
        }, "nc-icon-pack-open").start();
    }

    private static void showGrid(final Activity activity, final Text t, final App a,
            final ImageView iv, final Pack pack, final PackData d) {
        final float dp = activity.getResources().getDisplayMetrics().density;
        final int cell = Math.round(56 * dp);
        final String mine = drawableFor(d, a);
        final List<String> base = new ArrayList<>(d.all);
        if (mine != null) {
            base.remove(mine);
            base.add(0, mine);
        }
        final List<String> shown = new ArrayList<>(base);
        final LruCache<String, Bitmap> cache = new LruCache<String, Bitmap>(8 * 1024 * 1024) {
            @Override
            protected int sizeOf(String k, Bitmap v) {
                return v.getByteCount();
            }
        };
        final HandlerThread ht = new HandlerThread("nc-icon-thumbs");
        ht.start();
        final Handler loader = new Handler(ht.getLooper());
        final int thumb = Math.round(48 * dp);

        LinearLayout box = new LinearLayout(activity);
        box.setOrientation(LinearLayout.VERTICAL);
        int pad = Math.round(16 * dp);
        box.setPadding(pad, Math.round(8 * dp), pad, 0);
        final EditText q = new EditText(activity);
        q.setHint(t.search);
        q.setSingleLine(true);
        box.addView(q, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.WRAP_CONTENT));
        if (mine == null) {
            TextView note = new TextView(activity);
            note.setText(t.notInPack);
            note.setPadding(0, Math.round(4 * dp), 0, Math.round(4 * dp));
            box.addView(note);
        }
        final GridView g = new GridView(activity);
        g.setNumColumns(GridView.AUTO_FIT);
        g.setColumnWidth(cell);
        g.setStretchMode(GridView.STRETCH_SPACING_UNIFORM);
        g.setVerticalSpacing(Math.round(8 * dp));
        int h = Math.round(activity.getResources().getDisplayMetrics().heightPixels * 0.55f);
        box.addView(g, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, h));

        final BaseAdapter ad = new BaseAdapter() {
            @Override
            public int getCount() {
                return shown.size();
            }

            @Override
            public Object getItem(int i) {
                return shown.get(i);
            }

            @Override
            public long getItemId(int i) {
                return i;
            }

            @Override
            public View getView(int i, View old, ViewGroup parent) {
                final ImageView v = old instanceof ImageView ? (ImageView) old
                        : new ImageView(activity);
                if (old == null) {
                    v.setLayoutParams(new GridView.LayoutParams(cell, cell));
                    v.setScaleType(ImageView.ScaleType.FIT_CENTER);
                    int p = Math.round(4 * dp);
                    v.setPadding(p, p, p, p);
                }
                final String name = shown.get(i);
                v.setTag(name);
                v.setContentDescription(name);
                Bitmap b = cache.get(name);
                if (b != null) {
                    v.setImageBitmap(b);
                } else {
                    v.setImageDrawable(null);
                    loader.post(new Runnable() {
                        @Override
                        public void run() {
                            if (!name.equals(v.getTag())) return;
                            final Bitmap r = render(d, name, thumb);
                            MAIN.post(new Runnable() {
                                @Override
                                public void run() {
                                    if (r == null) return;
                                    cache.put(name, r);
                                    if (name.equals(v.getTag())) v.setImageBitmap(r);
                                }
                            });
                        }
                    });
                }
                return v;
            }
        };
        g.setAdapter(ad);
        q.addTextChangedListener(new TextWatcher() {
            @Override
            public void beforeTextChanged(CharSequence s, int x, int y, int z) {
            }

            @Override
            public void onTextChanged(CharSequence s, int x, int y, int z) {
            }

            @Override
            public void afterTextChanged(Editable e) {
                String w = e.toString().trim().toLowerCase(Locale.ROOT).replace(' ', '_');
                shown.clear();
                for (String n : base) {
                    if (w.isEmpty() || n.toLowerCase(Locale.ROOT).contains(w)) shown.add(n);
                }
                loader.removeCallbacksAndMessages(null);
                ad.notifyDataSetChanged();
            }
        });
        final AlertDialog dlg = new AlertDialog.Builder(activity)
                .setTitle(a.label + " · " + pack.label)
                .setView(box)
                .setNegativeButton(android.R.string.cancel, null)
                .create();
        dlg.setOnDismissListener(x -> ht.quitSafely());
        g.setOnItemClickListener((parent, view, i, id) -> {
            final String name = shown.get(i);
            dlg.dismiss();
            final Context c = activity.getApplicationContext();
            new Thread(new Runnable() {
                @Override
                public void run() {
                    final Bitmap b = render(d, name, SIZE);
                    final boolean ok = b != null && save(c, a.pkg, b);
                    if (ok) unpack(c, a.pkg);
                    MAIN.post(new Runnable() {
                        @Override
                        public void run() {
                            if (!ok) return;
                            iv.setImageDrawable(new BitmapDrawable(c.getResources(), b));
                            changed(c);
                        }
                    });
                }
            }, "nc-icon-from-pack").start();
        });
        dlg.show();
    }

    // ---- text

    private static final class Text {
        String title, standard, footer, loading, noResults, pick, reset;
        String packHeader, pack, packFooter, none, fromPack, noPacks, applying, applied, search,
                choosePack, notInPack, appIcon, appIcons;
    }

    private static Text text(Rows rows) {
        String lang = "en";
        try {
            lang = rows.ui.context.getResources().getConfiguration().getLocales().get(0)
                    .getLanguage();
        } catch (Throwable ignored) {
            // English.
        }
        Text t = new Text();
        switch (lang) {
            case "ru":
                t.title = "Иконки уведомлений";
                t.standard = "One UI";
                t.footer = "Справа — иконка, которую центр уведомлений показывает сейчас. Нажмите на приложение, чтобы выбрать свою картинку (берётся середина, квадрат) или вернуть иконку One UI.";
                t.loading = "Загрузка…";
                t.noResults = "Ничего не найдено";
                t.pick = "Выбрать картинку";
                t.reset = "Вернуть иконку One UI";
                t.packHeader = "Пак иконок";
                t.pack = "Пак иконок";
                t.packFooter = "Ставит иконки пака сразу всем приложениям, которые в нём есть. Картинки, выбранные вручную, остаются. Пак должен быть установлен и виден в списке приложений.";
                t.none = "Нет";
                t.fromPack = "Из пака иконок";
                t.noPacks = "Паки иконок не найдены";
                t.applying = "Ставится…";
                t.applied = "Иконок поставлено: ";
                t.search = "Поиск";
                t.choosePack = "Пак иконок";
                t.notInPack = "В этом паке нет иконки для приложения — выберите любую";
                t.appIcon = "Значок приложения";
                t.appIcons = "Значки приложений";
                break;
            case "es":
                t.title = "Iconos de notificaciones";
                t.standard = "One UI";
                t.footer = "A la derecha, el icono que usa ahora el centro de notificaciones. Toca una app para elegir tu imagen (el cuadrado central) o volver al de One UI.";
                t.loading = "Cargando…";
                t.noResults = "Sin resultados";
                t.pick = "Elegir imagen";
                t.reset = "Volver al icono de One UI";
                t.packHeader = "Paquete de iconos";
                t.pack = "Paquete de iconos";
                t.packFooter = "Pone los iconos del paquete a todas las apps que incluye. Las imágenes elegidas a mano se quedan. El paquete debe estar instalado y verse en la lista de apps.";
                t.none = "Ninguno";
                t.fromPack = "Del paquete de iconos";
                t.noPacks = "No hay paquetes de iconos";
                t.applying = "Aplicando…";
                t.applied = "Iconos puestos: ";
                t.search = "Buscar";
                t.choosePack = "Paquete de iconos";
                t.notInPack = "Este paquete no tiene icono para la app: elige cualquiera";
                t.appIcon = "Icono de la app";
                t.appIcons = "Iconos de las apps";
                break;
            case "pt":
                t.title = "Ícones das notificações";
                t.standard = "One UI";
                t.footer = "À direita, o ícone que a central de notificações usa agora. Toque num app para escolher sua imagem (o quadrado central) ou voltar ao do One UI.";
                t.loading = "Carregando…";
                t.noResults = "Nenhum resultado";
                t.pick = "Escolher imagem";
                t.reset = "Voltar ao ícone do One UI";
                t.packHeader = "Pacote de ícones";
                t.pack = "Pacote de ícones";
                t.packFooter = "Coloca os ícones do pacote em todos os apps que ele inclui. As imagens escolhidas à mão ficam. O pacote deve estar instalado e aparecer na lista de apps.";
                t.none = "Nenhum";
                t.fromPack = "Do pacote de ícones";
                t.noPacks = "Nenhum pacote de ícones";
                t.applying = "Aplicando…";
                t.applied = "Ícones colocados: ";
                t.search = "Buscar";
                t.choosePack = "Pacote de ícones";
                t.notInPack = "Este pacote não tem ícone para o app: escolha qualquer um";
                t.appIcon = "Ícone do app";
                t.appIcons = "Ícones dos apps";
                break;
            case "in":
            case "id":
                t.title = "Ikon notifikasi";
                t.standard = "One UI";
                t.footer = "Di kanan, ikon yang dipakai pusat notifikasi sekarang. Ketuk aplikasi untuk memilih gambar sendiri (persegi tengah) atau kembali ke ikon One UI.";
                t.loading = "Memuat…";
                t.noResults = "Tidak ada hasil";
                t.pick = "Pilih gambar";
                t.reset = "Kembali ke ikon One UI";
                t.packHeader = "Paket ikon";
                t.pack = "Paket ikon";
                t.packFooter = "Memasang ikon paket ke semua aplikasi yang ada di dalamnya. Gambar yang dipilih sendiri tetap. Paket harus terpasang dan terlihat di daftar aplikasi.";
                t.none = "Tidak ada";
                t.fromPack = "Dari paket ikon";
                t.noPacks = "Tidak ada paket ikon";
                t.applying = "Memasang…";
                t.applied = "Ikon dipasang: ";
                t.search = "Cari";
                t.choosePack = "Paket ikon";
                t.notInPack = "Paket ini tidak punya ikon untuk aplikasi ini: pilih yang mana saja";
                t.appIcon = "Ikon aplikasi";
                t.appIcons = "Ikon aplikasi";
                break;
            case "ar":
                t.title = "أيقونات الإشعارات";
                t.standard = "One UI";
                t.footer = "على اليمين الأيقونة التي يعرضها مركز الإشعارات الآن. انقر على تطبيق لاختيار صورتك (المربع الأوسط) أو للعودة إلى أيقونة One UI.";
                t.loading = "جارٍ التحميل…";
                t.noResults = "لا نتائج";
                t.pick = "اختيار صورة";
                t.reset = "العودة إلى أيقونة One UI";
                t.packHeader = "حزمة الأيقونات";
                t.pack = "حزمة الأيقونات";
                t.packFooter = "تضع أيقونات الحزمة لكل التطبيقات الموجودة فيها. الصور المختارة يدويًا تبقى. يجب أن تكون الحزمة مثبتة وظاهرة في قائمة التطبيقات.";
                t.none = "لا شيء";
                t.fromPack = "من حزمة أيقونات";
                t.noPacks = "لا توجد حزم أيقونات";
                t.applying = "جارٍ التطبيق…";
                t.applied = "أيقونات موضوعة: ";
                t.search = "بحث";
                t.choosePack = "حزمة الأيقونات";
                t.notInPack = "لا توجد أيقونة لهذا التطبيق في الحزمة: اختر أيًا منها";
                t.appIcon = "أيقونة التطبيق";
                t.appIcons = "أيقونات التطبيقات";
                break;
            default:
                t.title = "Notification Icons";
                t.standard = "One UI";
                t.footer = "On the right, the icon the notification center shows now. Tap an app to pick your own picture (its middle square) or go back to One UI's icon.";
                t.loading = "Loading…";
                t.noResults = "No Results";
                t.pick = "Choose Picture";
                t.reset = "Use One UI's Icon";
                t.packHeader = "Icon Pack";
                t.pack = "Icon Pack";
                t.packFooter = "Puts the pack's icons on every app it has, at once. Pictures picked by hand stay. The pack must be installed and show in the app list.";
                t.none = "None";
                t.fromPack = "From an Icon Pack";
                t.noPacks = "No icon packs found";
                t.applying = "Applying…";
                t.applied = "Icons set: ";
                t.search = "Search";
                t.choosePack = "Icon Pack";
                t.notInPack = "This pack has no icon for the app: pick any";
                t.appIcon = "App's Icon";
                t.appIcons = "Apps' Own Icons";
                break;
        }
        return t;
    }
}