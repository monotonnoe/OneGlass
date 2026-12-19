package dev.flexy.controlcenter;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.ContentProvider;
import android.content.ContentValues;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.database.ContentObserver;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.os.HandlerThread;
import android.provider.MediaStore;
import android.text.InputType;
import android.util.Log;
import android.view.View;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.TextView;

import com.owegv.glass.Glass;

import java.io.OutputStream;
import java.nio.charset.StandardCharsets;
import java.util.Locale;

/**
 * 3.69: Glass by Owegv activation.
 *
 * The SDK binds its licence to a hardware Keystore key of the process that renders, so the
 * activation request is made inside System UI, not in this app. The code and the licence are
 * entered in the module's settings; System UI fetches them through the settings provider
 * (call "owegv_get"), makes the request or loads the licence, and hands the result back
 * (call "owegv_put"). The settings screen shows it and shares request.json.
 */
final class Owegv {
    static final String K_CODE = "owegv_code";
    static final String K_LICENSE = "owegv_license";
    static final String K_REQUEST = "owegv_request";
    static final String K_REQUEST_CODE = "owegv_request_code";
    static final String K_STATUS = "owegv_status";
    static final String K_LOG = "owegv_log";
    static final String K_PRESET = "owegv_preset";

    static final String GET = "owegv_get";
    static final String PUT = "owegv_put";
    static final String ST_REQUEST = "request";
    static final String ST_READY = "ready";
    static final String ST_ERROR = "error";

    static final Uri URI = Uri.parse("content://dev.flexy.controlcenter.settings/owegv");
    private static final String SYSTEMUI = "com.android.systemui";
    private static final String PREFS = "controlcenter";

    private Owegv() {}

    // ---------------------------------------------------------------- provider (module process)

    static Bundle call(ContentProvider p, String method, String arg, Bundle extras) {
        Context c = p.getContext();
        if (c == null) return null;
        SharedPreferences sp = c.getSharedPreferences(PREFS, 0);
        if (GET.equals(method)) {
            String pkg = caller(p);
            if (!SYSTEMUI.equals(pkg) && !c.getPackageName().equals(pkg)) return null;
            Bundle b = new Bundle();
            b.putString(K_CODE, sp.getString(K_CODE, ""));
            b.putString(K_LICENSE, sp.getString(K_LICENSE, ""));
            b.putString(K_REQUEST_CODE, sp.getString(K_REQUEST_CODE, ""));
            b.putString(K_STATUS, sp.getString(K_STATUS, ""));
            b.putInt(K_PRESET, sp.getInt(K_PRESET, OwegvSearch.IOS));
            b.putString(OwegvGpu.K_LICENSE, sp.getString(OwegvGpu.K_LICENSE, ""));
            b.putString(OwegvGpu.K_STATUS, sp.getString(OwegvGpu.K_STATUS, ""));
            return b;
        }
        if (PUT.equals(method) && extras != null) {
            String pkg = caller(p);
            if (!SYSTEMUI.equals(pkg) && !c.getPackageName().equals(pkg)) return null;
            SharedPreferences.Editor e = sp.edit();
            String[] keys = {K_REQUEST, K_REQUEST_CODE, K_STATUS, K_LOG, OwegvGpu.K_STATUS, OwegvGpu.K_LOG};
            for (String k : keys) {
                if (extras.containsKey(k)) e.putString(k, extras.getString(k));
            }
            e.apply();
            return Bundle.EMPTY;
        }
        return null;
    }

    private static String caller(ContentProvider p) {
        try {
            return p.getCallingPackage();
        } catch (Throwable t) {
            return null;
        }
    }

    // ---------------------------------------------------------------- System UI

    private static Handler worker;
    private static Context appContext;
    /** Glass style used by OwegvSearch in System UI (OwegvSearch.OFF .. DARK). */
    static volatile int preset = OwegvSearch.IOS;
    private static String loaded;

    /** Called with every Control Center install; sets itself up once. */
    static void install(Context ctx) {
        try {
            if (worker != null) return;
            Context app = ctx.getApplicationContext();
            final Context c = app != null ? app : ctx;
            appContext = c;
            HandlerThread t = new HandlerThread("owegv");
            t.start();
            worker = new Handler(t.getLooper());
            c.getContentResolver().registerContentObserver(URI, false, new ContentObserver(worker) {
                @Override
                public void onChange(boolean self) {
                    sync(c);
                }
            });
            worker.post(new Runnable() {
                @Override
                public void run() {
                    sync(c);
                }
            });
        } catch (Throwable t) {
            XLog.e("owegv", t);
        }
    }

    static void sync(Context c) {
        Bundle b;
        try {
            b = c.getContentResolver().call(SettingsProvider.URI, GET, null, null);
        } catch (Throwable t) {
            XLog.e("owegv", t);
            return;
        }
        if (b == null) return;
        String code = b.getString(K_CODE, "").trim();
        String license = b.getString(K_LICENSE, "").trim();
        String requestCode = b.getString(K_REQUEST_CODE, "");
        String status = b.getString(K_STATUS, "");
        int pr = b.getInt(K_PRESET, OwegvSearch.IOS);
        preset = pr < OwegvSearch.OFF || pr > OwegvSearch.DARK ? OwegvSearch.IOS : pr;
        Bundle out = new Bundle();

        if (code.length() > 0 && !code.equals(requestCode)) {
            out.putString(K_REQUEST_CODE, code);
            try {
                String request = Glass.createActivationRequest(code);
                out.putString(K_REQUEST, request);
                out.putString(K_STATUS, ST_REQUEST);
                out.putString(K_LOG, "");
            } catch (Throwable t) {
                XLog.e("owegv", t);
                out.putString(K_REQUEST, "");
                out.putString(K_STATUS, ST_ERROR);
                out.putString(K_LOG, describe(t));
            }
        }

        if (license.length() > 0 && (!license.equals(loaded) || status.length() == 0)) {
            loaded = license;
            try {
                Glass.initializeOffline(license);
                boolean ready = Glass.isReady();
                out.putString(K_STATUS, ready ? ST_READY : ST_ERROR);
                out.putString(K_LOG, ready ? "" : "Glass.isReady() == false");
            } catch (Throwable t) {
                XLog.e("owegv", t);
                out.putString(K_STATUS, ST_ERROR);
                out.putString(K_LOG, describe(t));
            }
        } else if (license.length() == 0 && loaded != null) {
            loaded = null;
            try {
                Glass.clearLicense();
            } catch (Throwable ignored) {
            }
        }

        // 3.78: the GPU SDK licence (module assets or the picked file)
        OwegvGpu.sync(c, b.getString(OwegvGpu.K_LICENSE, ""), b.getString(OwegvGpu.K_STATUS, ""), out);

        if (!out.isEmpty()) {
            try {
                c.getContentResolver().call(SettingsProvider.URI, PUT, null, out);
            } catch (Throwable t) {
                XLog.e("owegv", t);
            }
        }
    }

    /** True once a licence is loaded in this process. Safe without the SDK. */
    static boolean ready() {
        try {
            return loaded != null && Glass.isReady();
        } catch (Throwable t) {
            return false;
        }
    }

    /** Hands a status update to the settings from any thread (System UI). */
    static void report(final Bundle out) {
        final Handler w = worker;
        final Context c = appContext;
        if (w == null || c == null) return;
        w.post(new Runnable() {
            @Override
            public void run() {
                try {
                    c.getContentResolver().call(SettingsProvider.URI, PUT, null, out);
                } catch (Throwable t) {
                    XLog.e("owegv", t);
                }
            }
        });
    }

    static String describe(Throwable t) {
        StringBuilder s = new StringBuilder();
        s.append(t.getClass().getName()).append(": ").append(t.getMessage());
        s.append("\n\nAndroid ").append(android.os.Build.VERSION.RELEASE)
                .append(" (API ").append(android.os.Build.VERSION.SDK_INT).append("), ")
                .append(android.os.Build.MODEL).append("\n\n");
        s.append(Log.getStackTraceString(t));
        return s.toString();
    }

    // ---------------------------------------------------------------- settings screen

    private static boolean ru() {
        return "ru".equals(Locale.getDefault().getLanguage());
    }

    private static String tr(String ru, String en) {
        return ru() ? ru : en;
    }

    static void mainRow(final Activity a, Rows rows, LinearLayout root) {
        try {
            final TextView[] value = new TextView[1];
            Rows.Section s = rows.section(root, null, null);
            Rows.Row row = rows.navRow(s.card, 0xFF5E5CE6, "sparkles", "Glass by Owegv",
                    shortStatus(a), new Runnable() {
                        @Override
                        public void run() {
                            open(a, value[0]);
                        }
                    });
            if (row != null) value[0] = row.value;
        } catch (Throwable t) {
            XLog.e("owegv", t);
        }
    }

    private static String shortStatus(Context c) {
        SharedPreferences sp = c.getSharedPreferences(PREFS, 0);
        if (ST_READY.equals(sp.getString(OwegvGpu.K_STATUS, ""))) return tr("Активно (GPU)", "Active (GPU)");
        String st = sp.getString(K_STATUS, "");
        if (sp.getString(K_LICENSE, "").length() > 0 && ST_READY.equals(st)) return tr("Активно", "Active");
        if (ST_ERROR.equals(st)) return tr("Ошибка", "Error");
        if (sp.getString(K_REQUEST, "").length() > 0) return tr("Запрос готов", "Request ready");
        return tr("Не активно", "Not active");
    }

    /** 3.78: the GPU SDK part of the status, with what the SDK owner needs for its licence. */
    private static String gpuStatus(Context c) {
        SharedPreferences sp = c.getSharedPreferences(PREFS, 0);
        String st = sp.getString(OwegvGpu.K_STATUS, "");
        boolean have = sp.getString(OwegvGpu.K_LICENSE, "").length() > 0
                || OwegvGpu.assetLicense(c.getAssets()) != null;
        StringBuilder b = new StringBuilder("\n\nGPU SDK: ");
        if (ST_READY.equals(st)) {
            b.append(tr("лицензия активна, стекло поиска рисует Vulkan.", "licence active, Vulkan draws the search glass."));
        } else if (ST_ERROR.equals(st)) {
            String log = sp.getString(OwegvGpu.K_LOG, "");
            int nl = log.indexOf('\n');
            b.append(tr("ошибка: ", "error: ")).append(nl > 0 ? log.substring(0, nl) : log);
        } else if (have) {
            b.append(tr("лицензия есть. Откройте Пункт управления.", "licence found. Open Control Center."));
        } else {
            b.append(tr("нет gpu-license.json. Для неё владельцу SDK нужны:",
                    "no gpu-license.json. The SDK owner needs:"));
        }
        if (!ST_READY.equals(st)) {
            b.append("\n").append(tr("пакет ", "package ")).append(c.getPackageName())
                    .append("\nSHA-256: ").append(signer(c));
        }
        return b.toString();
    }

    private static String signer(Context c) {
        try {
            android.content.pm.PackageInfo pi = c.getPackageManager().getPackageInfo(c.getPackageName(),
                    android.content.pm.PackageManager.GET_SIGNING_CERTIFICATES);
            android.content.pm.Signature[] s = pi.signingInfo.getApkContentsSigners();
            byte[] d = java.security.MessageDigest.getInstance("SHA-256").digest(s[0].toByteArray());
            StringBuilder h = new StringBuilder();
            for (byte x : d) h.append(String.format(Locale.ROOT, "%02x", x & 0xff));
            return h.toString();
        } catch (Throwable t) {
            return "?";
        }
    }

    private static String longStatus(Context c) {
        return agslStatus(c) + gpuStatus(c);
    }

    private static String agslStatus(Context c) {
        SharedPreferences sp = c.getSharedPreferences(PREFS, 0);
        String code = sp.getString(K_CODE, "");
        String license = sp.getString(K_LICENSE, "");
        String request = sp.getString(K_REQUEST, "");
        String st = sp.getString(K_STATUS, "");
        String log = sp.getString(K_LOG, "");
        if (ST_ERROR.equals(st)) {
            String first = log;
            int nl = first.indexOf('\n');
            if (nl > 0) first = first.substring(0, nl);
            return tr("Ошибка: ", "Error: ") + first + "\n\n"
                    + tr("«Отправить» поделится полным логом для владельца SDK.",
                    "“Send” shares the full log for the SDK owner.");
        }
        if (license.length() > 0) {
            if (ST_READY.equals(st)) return tr("Лицензия активна. Работает офлайн.",
                    "Licence active. Works offline.");
            return tr("Лицензия сохранена. Откройте Пункт управления, чтобы System UI её загрузил.",
                    "Licence saved. Open Control Center so System UI loads it.");
        }
        if (request.length() > 0) {
            return tr("Запрос готов. Нажмите «Отправить» и перешлите request.json владельцу SDK. "
                            + "Когда он пришлёт license.json, нажмите «Лицензия…» и выберите файл.",
                    "Request ready. Tap “Send” and forward request.json to the SDK owner. "
                            + "When the licence arrives, tap “Licence…” and pick the file.");
        }
        if (code.length() > 0) {
            return tr("Код сохранён. Откройте Пункт управления один раз: System UI создаст запрос "
                            + "своим аппаратным ключом. Потом вернитесь сюда.",
                    "Code saved. Open Control Center once: System UI makes the request with its "
                            + "hardware key. Then come back here.");
        }
        return tr("Введите код активации от владельца SDK и нажмите «Сохранить».",
                "Enter the activation code from the SDK owner and tap “Save”.");
    }

    static void open(final Activity a, final TextView rowValue) {
        final SharedPreferences sp = a.getSharedPreferences(PREFS, 0);
        int pad = (int) (20 * a.getResources().getDisplayMetrics().density);

        LinearLayout box = new LinearLayout(a);
        box.setOrientation(LinearLayout.VERTICAL);
        box.setPadding(pad, pad / 2, pad, 0);

        final TextView status = new TextView(a);
        status.setTextSize(14);
        status.setText(longStatus(a));
        status.setTextIsSelectable(true);
        box.addView(status);

        final TextView style = new TextView(a);
        style.setTextSize(16);
        style.setPadding(0, pad / 2, 0, pad / 4);
        style.setText(styleLine(a));
        style.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                chooseStyle(a, style);
            }
        });
        box.addView(style);

        final EditText code = new EditText(a);
        code.setSingleLine(true);
        code.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_NO_SUGGESTIONS
                | InputType.TYPE_TEXT_VARIATION_VISIBLE_PASSWORD);
        code.setHint(tr("Код активации", "Activation code"));
        code.setText(sp.getString(K_CODE, ""));
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-1, -2);
        lp.topMargin = pad / 2;
        box.addView(code, lp);

        final AlertDialog d = new AlertDialog.Builder(a)
                .setTitle("Glass by Owegv")
                .setView(box)
                .setPositiveButton(tr("Сохранить", "Save"), null)
                .setNeutralButton(tr("Отправить", "Send"), null)
                .setNegativeButton(tr("Лицензия…", "Licence…"), null)
                .create();

        final SharedPreferences.OnSharedPreferenceChangeListener listener =
                new SharedPreferences.OnSharedPreferenceChangeListener() {
                    @Override
                    public void onSharedPreferenceChanged(SharedPreferences p, String key) {
                        if (key == null || !key.startsWith("owegv_")) return;
                        status.post(new Runnable() {
                            @Override
                            public void run() {
                                status.setText(longStatus(a));
                                if (rowValue != null) rowValue.setText(shortStatus(a));
                            }
                        });
                    }
                };
        sp.registerOnSharedPreferenceChangeListener(listener);
        d.setOnDismissListener(new android.content.DialogInterface.OnDismissListener() {
            @Override
            public void onDismiss(android.content.DialogInterface x) {
                sp.unregisterOnSharedPreferenceChangeListener(listener);
            }
        });

        d.setOnShowListener(new android.content.DialogInterface.OnShowListener() {
            @Override
            public void onShow(android.content.DialogInterface x) {
                d.getButton(AlertDialog.BUTTON_POSITIVE).setOnClickListener(new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        String c = code.getText().toString().trim();
                        if (!c.matches("[a-f0-9]{24}(\\.[A-Za-z0-9_-]{43})?")) {
                            code.setError(tr("Неверный формат кода", "Wrong code format"));
                            return;
                        }
                        sp.edit().putString(K_CODE, c).putString(K_REQUEST_CODE, "")
                                .putString(K_REQUEST, "").putString(K_STATUS, "")
                                .putString(K_LOG, "").apply();
                        notifySystemUi(a);
                    }
                });
                d.getButton(AlertDialog.BUTTON_NEUTRAL).setOnClickListener(new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        send(a);
                    }
                });
                d.getButton(AlertDialog.BUTTON_NEGATIVE).setOnClickListener(new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        chooseLicense(a);
                    }
                });
            }
        });
        d.show();
    }

    private static final String[] STYLES = {"Owegv", "Liquid", "Clear", "Frosted", "Dark"};

    private static String styleName(Context c) {
        int p = c.getSharedPreferences(PREFS, 0).getInt(K_PRESET, OwegvSearch.IOS);
        if (p < OwegvSearch.OFF || p > STYLES.length) p = OwegvSearch.IOS;
        if (p == OwegvSearch.OFF) return tr("Выкл. (штатное стекло)", "Off (stock glass)");
        return STYLES[p - 1];
    }

    private static String styleLine(Context c) {
        return tr("Стекло поиска: ", "Search glass: ") + styleName(c) + "  ›";
    }

    private static void chooseStyle(final Activity a, final TextView line) {
        String[] items = {tr("Выкл. (штатное стекло)", "Off (stock glass)"),
                tr("Как у Owegv (пример из инструкции)", "As Owegv (guide example)"), STYLES[1], STYLES[2], STYLES[3], STYLES[4]};
        int cur = a.getSharedPreferences(PREFS, 0).getInt(K_PRESET, OwegvSearch.IOS);
        new AlertDialog.Builder(a)
                .setTitle(tr("Стекло строки поиска", "Search field glass"))
                .setSingleChoiceItems(items, Math.max(0, Math.min(items.length - 1, cur)),
                        new android.content.DialogInterface.OnClickListener() {
                            @Override
                            public void onClick(android.content.DialogInterface d, int which) {
                                a.getSharedPreferences(PREFS, 0).edit().putInt(K_PRESET, which).apply();
                                line.setText(styleLine(a));
                                notifySystemUi(a);
                                d.dismiss();
                            }
                        })
                .show();
    }

    private static void notifySystemUi(Context c) {
        try {
            c.getContentResolver().notifyChange(URI, null);
        } catch (Throwable t) {
            XLog.e("owegv", t);
        }
    }

    private static void toast(Context c, String s) {
        android.widget.Toast.makeText(c, s, android.widget.Toast.LENGTH_LONG).show();
    }

    private static void send(Activity a) {
        SharedPreferences sp = a.getSharedPreferences(PREFS, 0);
        String request = sp.getString(K_REQUEST, "");
        String log = sp.getString(K_LOG, "");
        String name;
        String body;
        if (ST_ERROR.equals(sp.getString(K_STATUS, "")) && log.length() > 0) {
            name = "owegv-error.txt";
            body = log;
        } else if (request.length() > 0) {
            name = "request.json";
            body = request;
        } else {
            toast(a, tr("Запроса ещё нет: сохраните код и откройте Пункт управления.",
                    "No request yet: save the code and open Control Center."));
            return;
        }
        ClipboardManager cm = (ClipboardManager) a.getSystemService(Context.CLIPBOARD_SERVICE);
        if (cm != null) cm.setPrimaryClip(ClipData.newPlainText(name, body));

        Uri file = saveToDownloads(a, name, body);
        Intent i = new Intent(Intent.ACTION_SEND);
        if (file != null) {
            i.setType(name.endsWith(".json") ? "application/json" : "text/plain");
            i.putExtra(Intent.EXTRA_STREAM, file);
            i.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
            i.setClipData(ClipData.newRawUri(name, file));
            toast(a, tr("Сохранено в Загрузки/" + name + " и скопировано",
                    "Saved to Downloads/" + name + " and copied"));
        } else {
            i.setType("text/plain");
            i.putExtra(Intent.EXTRA_TEXT, body);
        }
        i.putExtra(Intent.EXTRA_SUBJECT, name);
        try {
            a.startActivity(Intent.createChooser(i, name));
        } catch (Throwable t) {
            XLog.e("owegv", t);
        }
    }

    private static Uri saveToDownloads(Context c, String name, String body) {
        try {
            ContentValues v = new ContentValues();
            v.put(MediaStore.MediaColumns.DISPLAY_NAME, name);
            v.put(MediaStore.MediaColumns.MIME_TYPE, name.endsWith(".json") ? "application/json" : "text/plain");
            v.put(MediaStore.MediaColumns.RELATIVE_PATH, "Download/");
            Uri uri = c.getContentResolver().insert(MediaStore.Downloads.EXTERNAL_CONTENT_URI, v);
            if (uri == null) return null;
            OutputStream os = c.getContentResolver().openOutputStream(uri, "w");
            if (os == null) return null;
            try {
                os.write(body.getBytes(StandardCharsets.UTF_8));
            } finally {
                os.close();
            }
            return uri;
        } catch (Throwable t) {
            XLog.e("owegv", t);
            return null;
        }
    }

    static final int PICK_LICENSE = 0x4f57;

    private static void chooseLicense(final Activity a) {
        String[] items = {tr("Выбрать файл", "Choose file"), tr("Вставить из буфера", "Paste from clipboard")};
        new AlertDialog.Builder(a)
                .setTitle("license.json / gpu-license.json")
                .setItems(items, new android.content.DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(android.content.DialogInterface d, int which) {
                        if (which == 0) pickFile(a);
                        else pasteLicense(a);
                    }
                })
                .show();
    }

    private static void pickFile(Activity a) {
        Intent i = new Intent(Intent.ACTION_OPEN_DOCUMENT);
        i.addCategory(Intent.CATEGORY_OPENABLE);
        i.setType("*/*");
        i.putExtra(Intent.EXTRA_MIME_TYPES, new String[]{"application/json", "text/plain",
                "application/octet-stream", "text/*"});
        try {
            a.startActivityForResult(i, PICK_LICENSE);
        } catch (Throwable t) {
            XLog.e("owegv", t);
            toast(a, tr("Не удалось открыть «Файлы»", "Could not open Files"));
        }
    }

    /** SettingsActivity.onActivityResult hook; true when the result was ours. */
    static boolean onResult(Activity a, int request, int result, Intent data) {
        if (request != PICK_LICENSE) return false;
        if (result != Activity.RESULT_OK || data == null || data.getData() == null) return true;
        String s = null;
        try {
            java.io.InputStream in = a.getContentResolver().openInputStream(data.getData());
            if (in != null) {
                try {
                    java.io.ByteArrayOutputStream bo = new java.io.ByteArrayOutputStream();
                    byte[] buf = new byte[8192];
                    int n;
                    while ((n = in.read(buf)) > 0) {
                        bo.write(buf, 0, n);
                        if (bo.size() > 1 << 20) break;
                    }
                    s = new String(bo.toByteArray(), StandardCharsets.UTF_8);
                } finally {
                    in.close();
                }
            }
        } catch (Throwable t) {
            XLog.e("owegv", t);
        }
        saveLicense(a, s == null ? "" : s.trim(),
                tr("В файле нет лицензии: нужен license.json от владельца SDK.",
                        "The file has no licence: pick the license.json from the SDK owner."));
        return true;
    }

    private static boolean saveLicense(Activity a, String s, String bad) {
        if (s.startsWith("\uFEFF")) s = s.substring(1);
        if (!s.startsWith("{") || !s.contains("\"payload\"") || !s.contains("\"signature\"")) {
            toast(a, bad);
            return false;
        }
        if (OwegvGpu.isGpuLicense(s)) {
            // 3.78: a GPU SDK licence (gpu-license.json) is kept apart from the AGSL one
            a.getSharedPreferences(PREFS, 0).edit().putString(OwegvGpu.K_LICENSE, s)
                    .putString(OwegvGpu.K_STATUS, "").putString(OwegvGpu.K_LOG, "").apply();
            notifySystemUi(a);
            toast(a, tr("GPU-лицензия сохранена. Откройте Пункт управления.",
                    "GPU licence saved. Open Control Center."));
            return true;
        }
        a.getSharedPreferences(PREFS, 0).edit().putString(K_LICENSE, s)
                .putString(K_STATUS, "").putString(K_LOG, "").apply();
        notifySystemUi(a);
        toast(a, tr("Лицензия сохранена. Откройте Пункт управления.", "Licence saved. Open Control Center."));
        return true;
    }

    private static void pasteLicense(Activity a) {
        ClipboardManager cm = (ClipboardManager) a.getSystemService(Context.CLIPBOARD_SERVICE);
        CharSequence text = null;
        try {
            if (cm != null && cm.hasPrimaryClip() && cm.getPrimaryClip().getItemCount() > 0) {
                text = cm.getPrimaryClip().getItemAt(0).coerceToText(a);
            }
        } catch (Throwable t) {
            XLog.e("owegv", t);
        }
        String s = text == null ? "" : text.toString().trim();
        saveLicense(a, s, tr("В буфере нет license.json: скопируйте весь текст файла лицензии.",
                "The clipboard has no license.json: copy the whole licence file text."));
    }
}
