package com.monotonnoe.storeicons;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.res.Configuration;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Typeface;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.provider.Settings;
import android.text.InputFilter;
import android.text.InputType;
import android.util.LruCache;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowInsets;
import android.view.inputmethod.EditorInfo;
import android.widget.BaseAdapter;
import android.widget.Button;
import android.widget.EditText;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ListView;
import android.widget.ProgressBar;
import android.widget.TextView;
import android.widget.Toast;

import java.io.File;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/**
 * The app's one screen: the phone's apps with the App Store icon found for each, the scan, the
 * choice by hand, and building and installing the icon pack for Theme Park.
 */
public final class MainActivity extends Activity implements Engine.Progress, InstallReceiver.Listener {
    private static final String THEME_PARK = "com.samsung.android.themedesigner";
    private static final String GOOD_LOCK = "com.samsung.android.goodlock";

    private final Handler ui = new Handler(Looper.getMainLooper());
    private final ExecutorService work = Executors.newSingleThreadExecutor();
    private final ExecutorService images = Executors.newFixedThreadPool(3);
    private final LruCache<String, Bitmap> thumbs = new LruCache<String, Bitmap>(24 * 1024 * 1024) {
        @Override
        protected int sizeOf(String key, Bitmap value) {
            return value.getByteCount();
        }
    };

    private Store store;
    private List<Engine.Entry> apps = new ArrayList<>();
    private TextView status;
    private ProgressBar spinner;
    private EditText country;
    private final List<Button> buttons = new ArrayList<>();
    private Adapter adapter;
    private boolean busy;
    private int text;
    private int sub;
    private int accent;

    @Override
    protected void onCreate(Bundle state) {
        super.onCreate(state);
        boolean night = (getResources().getConfiguration().uiMode & Configuration.UI_MODE_NIGHT_MASK)
                == Configuration.UI_MODE_NIGHT_YES;
        text = night ? 0xFFF2F2F7 : 0xFF111114;
        sub = night ? 0xFF98989F : 0xFF6C6C70;
        accent = 0xFF0A84FF;
        store = new Store(this);

        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setBackgroundColor(night ? 0xFF000000 : 0xFFF2F2F7);
        int pad = dp(16);
        root.setOnApplyWindowInsetsListener((v, in) -> {
            android.graphics.Insets bars = in.getInsets(WindowInsets.Type.systemBars() | WindowInsets.Type.ime());
            v.setPadding(pad + bars.left, pad + bars.top, pad + bars.right, bars.bottom);
            return WindowInsets.CONSUMED;
        });

        TextView title = new TextView(this);
        title.setText("Иконки App Store");
        title.setTextColor(text);
        title.setTextSize(TypedValue.COMPLEX_UNIT_SP, 28);
        title.setTypeface(Typeface.create("sans-serif", Typeface.BOLD));
        root.addView(title);

        LinearLayout statusRow = new LinearLayout(this);
        statusRow.setGravity(Gravity.CENTER_VERTICAL);
        spinner = new ProgressBar(this);
        spinner.setVisibility(View.GONE);
        statusRow.addView(spinner, new LinearLayout.LayoutParams(dp(20), dp(20)));
        status = new TextView(this);
        status.setTextColor(sub);
        status.setTextSize(TypedValue.COMPLEX_UNIT_SP, 14);
        status.setPadding(dp(6), dp(4), 0, dp(4));
        statusRow.addView(status, new LinearLayout.LayoutParams(0, -2, 1));
        root.addView(statusRow);

        LinearLayout countryRow = new LinearLayout(this);
        countryRow.setGravity(Gravity.CENTER_VERTICAL);
        TextView cl = new TextView(this);
        cl.setText("Страна App Store (две буквы):");
        cl.setTextColor(text);
        cl.setTextSize(TypedValue.COMPLEX_UNIT_SP, 15);
        countryRow.addView(cl);
        country = new EditText(this);
        country.setText(store.country);
        country.setTextColor(text);
        country.setSingleLine();
        country.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_NO_SUGGESTIONS);
        country.setFilters(new InputFilter[]{new InputFilter.LengthFilter(2)});
        country.setImeOptions(EditorInfo.IME_ACTION_DONE);
        countryRow.addView(country, new LinearLayout.LayoutParams(dp(64), -2));
        root.addView(countryRow);

        LinearLayout row1 = new LinearLayout(this);
        row1.addView(button("Сканировать", v -> scan(false)), weight());
        row1.addView(button("Собрать пак", v -> buildPack()), weight());
        root.addView(row1);
        LinearLayout row2 = new LinearLayout(this);
        row2.addView(button("Искать заново", v -> confirmRescan()), weight());
        row2.addView(button("Theme Park", v -> openThemePark()), weight());
        root.addView(row2);

        TextView hint = new TextView(this);
        hint.setText("Нажми на приложение, чтобы выбрать иконку вручную.");
        hint.setTextColor(sub);
        hint.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13);
        hint.setPadding(0, dp(8), 0, dp(4));
        root.addView(hint);

        ListView list = new ListView(this);
        list.setDivider(null);
        list.setClipToPadding(false);
        adapter = new Adapter();
        list.setAdapter(adapter);
        list.setOnItemClickListener((parent, view, position, id) -> choose(apps.get(position)));
        root.addView(list, new LinearLayout.LayoutParams(-1, 0, 1));
        setContentView(root);

        status("Загрузка списка приложений…");
        setBusy(true);
        work.execute(() -> {
            List<Engine.Entry> found = Engine.scan(this);
            ui.post(() -> {
                apps = found;
                adapter.notifyDataSetChanged();
                setBusy(false);
                status(Engine.summary(apps, store) + (store.matches.isEmpty() ? "\nНажми «Сканировать»." : ""));
            });
        });
    }

    @Override
    protected void onResume() {
        super.onResume();
        InstallReceiver.listener = this;
    }

    @Override
    protected void onPause() {
        super.onPause();
        if (InstallReceiver.listener == this) InstallReceiver.listener = null;
        saveCountry();
    }

    @Override
    protected void onDestroy() {
        super.onDestroy();
        work.shutdownNow();
        images.shutdownNow();
    }

    // ----- actions -----

    private void saveCountry() {
        String cc = country.getText().toString().trim().toLowerCase();
        if (cc.matches("[a-z]{2}") && !cc.equals(store.country)) {
            store.country = cc;
            store.save();
        }
    }

    private void confirmRescan() {
        new AlertDialog.Builder(this)
                .setTitle("Искать заново?")
                .setMessage("Все приложения, кроме выбранных вручную, будут найдены в App Store заново. "
                        + "Уже скачанные иконки снова не скачиваются.")
                .setPositiveButton("Искать", (d, w) -> scan(true))
                .setNegativeButton("Отмена", null)
                .show();
    }

    private void scan(boolean again) {
        if (busy) return;
        saveCountry();
        setBusy(true);
        work.execute(() -> {
            try {
                List<Engine.Entry> found = Engine.scan(this);
                ui.post(() -> {
                    apps = found;
                    adapter.notifyDataSetChanged();
                });
                Engine.resolve(found, store, again, this);
            } catch (Exception e) {
                status("Ошибка: " + e.getMessage());
            } finally {
                ui.post(() -> setBusy(false));
            }
        });
    }

    private void buildPack() {
        if (busy) return;
        if (!getPackageManager().canRequestPackageInstalls()) {
            new AlertDialog.Builder(this)
                    .setTitle("Нужно разрешение")
                    .setMessage("Чтобы установить собранный пак, разреши этому приложению установку "
                            + "приложений, вернись и нажми «Собрать пак» ещё раз.")
                    .setPositiveButton("Открыть настройки", (d, w) -> startActivity(new Intent(
                            Settings.ACTION_MANAGE_UNKNOWN_APP_SOURCES, Uri.parse("package:" + getPackageName()))))
                    .setNegativeButton("Отмена", null)
                    .show();
            return;
        }
        setBusy(true);
        status("Сборка пака…");
        work.execute(() -> {
            try {
                Engine.downloadArt(apps, store, this);
                int[] count = new int[1];
                File apk = Engine.buildPack(this, apps, store, count);
                status("Пак собран: " + count[0] + " иконок. Установка…");
                Engine.install(this, apk);
            } catch (Exception e) {
                status("Не удалось собрать пак: " + e.getMessage());
                ui.post(() -> setBusy(false));
            }
        });
    }

    @Override
    public void confirm(Intent confirm) {
        ui.post(() -> {
            try {
                startActivity(confirm);
            } catch (Exception e) {
                status("Установщик не открылся: " + e.getMessage());
                setBusy(false);
            }
        });
    }

    @Override
    public void installed(boolean ok, String message) {
        ui.post(() -> {
            setBusy(false);
            status(message);
            if (!ok) return;
            new AlertDialog.Builder(this)
                    .setTitle("Пак установлен")
                    .setMessage("Theme Park → Значки → Создать → Пак значков → «App Store Icons», "
                            + "затем Применить.\n\nПосле нового сканирования или выбора иконок собери "
                            + "пак ещё раз и примени его в Theme Park заново.")
                    .setPositiveButton("Открыть Theme Park", (d, w) -> openThemePark())
                    .setNegativeButton("Готово", null)
                    .show();
        });
    }

    private void openThemePark() {
        PackageManager pm = getPackageManager();
        Intent i = pm.getLaunchIntentForPackage(THEME_PARK);
        if (i == null) i = pm.getLaunchIntentForPackage(GOOD_LOCK);
        if (i == null) {
            i = new Intent(Intent.ACTION_VIEW, Uri.parse("samsungapps://ProductDetail/" + THEME_PARK));
        }
        try {
            startActivity(i);
        } catch (Exception e) {
            Toast.makeText(this, "Theme Park не найден: поставь Good Lock из Galaxy Store", Toast.LENGTH_LONG).show();
        }
    }

    // ----- choosing by hand -----

    private void choose(Engine.Entry e) {
        if (busy) {
            Toast.makeText(this, "Подожди, идёт поиск", Toast.LENGTH_SHORT).show();
            return;
        }
        LinearLayout box = new LinearLayout(this);
        box.setOrientation(LinearLayout.VERTICAL);
        box.setPadding(dp(20), dp(8), dp(20), 0);
        LinearLayout searchRow = new LinearLayout(this);
        EditText query = new EditText(this);
        query.setSingleLine();
        query.setText(e.label);
        query.setImeOptions(EditorInfo.IME_ACTION_SEARCH);
        searchRow.addView(query, new LinearLayout.LayoutParams(0, -2, 1));
        Button go = new Button(this);
        go.setText("Найти");
        searchRow.addView(go);
        box.addView(searchRow);
        TextView note = new TextView(this);
        note.setTextColor(sub);
        note.setPadding(0, dp(4), 0, dp(4));
        box.addView(note);
        ListView results = new ListView(this);
        box.addView(results, new LinearLayout.LayoutParams(-1, dp(360)));
        List<AppStore.App> found = new ArrayList<>();
        ResultAdapter ra = new ResultAdapter(found);
        results.setAdapter(ra);

        AlertDialog d = new AlertDialog.Builder(this)
                .setTitle(e.label)
                .setView(box)
                .setNeutralButton("Своя иконка", (di, w) -> {
                    store.matches.put(e.pkg, Store.Match.of(Store.OFF, null));
                    store.save();
                    adapter.notifyDataSetChanged();
                    status(Engine.summary(apps, store));
                })
                .setNegativeButton("Отмена", null)
                .create();
        Runnable search = () -> {
            String q = query.getText().toString().trim();
            if (q.isEmpty()) return;
            note.setText("Поиск…");
            String cc = store.country;
            images.execute(() -> {
                try {
                    List<AppStore.App> r = AppStore.search(q, cc, 25);
                    ui.post(() -> {
                        found.clear();
                        found.addAll(r);
                        ra.notifyDataSetChanged();
                        note.setText(r.isEmpty() ? "Ничего не найдено" : "Выбери иконку:");
                    });
                } catch (Exception ex) {
                    ui.post(() -> note.setText("Ошибка поиска: " + ex.getMessage()));
                }
            });
        };
        go.setOnClickListener(v -> search.run());
        query.setOnEditorActionListener((v, actionId, ev) -> {
            search.run();
            return true;
        });
        results.setOnItemClickListener((parent, view, position, id) -> {
            AppStore.App a = found.get(position);
            d.dismiss();
            store.matches.put(e.pkg, Store.Match.of(Store.MANUAL, a));
            store.save();
            adapter.notifyDataSetChanged();
            status("Загрузка иконки " + a.name + "…");
            images.execute(() -> {
                try {
                    store.ensureArt(a);
                } catch (Exception ex) {
                    status("Иконка не загрузилась: " + ex.getMessage());
                }
                ui.post(() -> {
                    thumbs.remove("art:" + a.bundleId);
                    adapter.notifyDataSetChanged();
                    status(Engine.summary(apps, store));
                });
            });
        });
        d.show();
        search.run();
    }

    // ----- Engine.Progress -----

    @Override
    public void status(String s) {
        ui.post(() -> status.setText(s));
    }

    @Override
    public void changed() {
        ui.post(() -> adapter.notifyDataSetChanged());
    }

    private void setBusy(boolean b) {
        busy = b;
        spinner.setVisibility(b ? View.VISIBLE : View.GONE);
        for (Button btn : buttons) {
            CharSequence t = btn.getText();
            btn.setEnabled(!b || t.toString().equals("Theme Park"));
        }
    }

    // ----- views -----

    private Button button(String label, View.OnClickListener l) {
        Button b = new Button(this);
        b.setText(label);
        b.setAllCaps(false);
        b.setOnClickListener(l);
        buttons.add(b);
        return b;
    }

    private LinearLayout.LayoutParams weight() {
        return new LinearLayout.LayoutParams(0, -2, 1);
    }

    private int dp(float v) {
        return Math.round(v * getResources().getDisplayMetrics().density);
    }

    /** A shaped App Store icon from the cache, loaded in the background into {@code view}. */
    private void showArt(ImageView view, String bundleId) {
        String key = "art:" + bundleId;
        view.setTag(key);
        Bitmap b = thumbs.get(key);
        if (b != null) {
            view.setImageBitmap(b);
            return;
        }
        view.setImageDrawable(null);
        File f = store.artFile(bundleId);
        images.execute(() -> {
            Bitmap s = IconArt.shaped(f, dp(44));
            if (s == null) return;
            ui.post(() -> {
                thumbs.put(key, s);
                if (key.equals(view.getTag())) view.setImageBitmap(s);
            });
        });
    }

    private void showUrl(ImageView view, String url) {
        String key = "url:" + url;
        view.setTag(key);
        Bitmap b = thumbs.get(key);
        if (b != null) {
            view.setImageBitmap(b);
            return;
        }
        view.setImageDrawable(null);
        images.execute(() -> {
            try {
                byte[] data = AppStore.fetch(url);
                Bitmap src = BitmapFactory.decodeByteArray(data, 0, data.length);
                if (src == null) return;
                Bitmap s = IconArt.shape(src, dp(44));
                ui.post(() -> {
                    thumbs.put(key, s);
                    if (key.equals(view.getTag())) view.setImageBitmap(s);
                });
            } catch (Exception ignored) {
            }
        });
    }

    private final class Row {
        final LinearLayout view;
        final ImageView own;
        final ImageView ios;
        final TextView name;
        final TextView detail;

        Row() {
            view = new LinearLayout(MainActivity.this);
            view.setGravity(Gravity.CENTER_VERTICAL);
            view.setPadding(0, dp(7), 0, dp(7));
            own = new ImageView(MainActivity.this);
            view.addView(own, new LinearLayout.LayoutParams(dp(44), dp(44)));
            TextView arrow = new TextView(MainActivity.this);
            arrow.setText("→");
            arrow.setTextColor(sub);
            arrow.setPadding(dp(6), 0, dp(6), 0);
            view.addView(arrow);
            ios = new ImageView(MainActivity.this);
            view.addView(ios, new LinearLayout.LayoutParams(dp(44), dp(44)));
            LinearLayout texts = new LinearLayout(MainActivity.this);
            texts.setOrientation(LinearLayout.VERTICAL);
            texts.setPadding(dp(12), 0, 0, 0);
            name = new TextView(MainActivity.this);
            name.setTextColor(text);
            name.setTextSize(TypedValue.COMPLEX_UNIT_SP, 16);
            name.setSingleLine();
            detail = new TextView(MainActivity.this);
            detail.setTextColor(sub);
            detail.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13);
            detail.setSingleLine();
            texts.addView(name);
            texts.addView(detail);
            view.addView(texts, new LinearLayout.LayoutParams(0, -2, 1));
            view.setTag(this);
        }
    }

    private final class Adapter extends BaseAdapter {
        @Override
        public int getCount() {
            return apps.size();
        }

        @Override
        public Object getItem(int position) {
            return apps.get(position);
        }

        @Override
        public long getItemId(int position) {
            return position;
        }

        @Override
        public View getView(int position, View convert, ViewGroup parent) {
            Row r = convert != null ? (Row) convert.getTag() : new Row();
            Engine.Entry e = apps.get(position);
            r.own.setImageDrawable(e.info.loadIcon(getPackageManager()));
            r.name.setText(e.label);
            Store.Match m = store.matches.get(e.pkg);
            if (m == null) {
                r.detail.setText("ещё не искали");
                r.detail.setTextColor(sub);
                r.ios.setTag(null);
                r.ios.setImageDrawable(null);
            } else if (store.hasArt(m)) {
                r.detail.setText((Store.MANUAL.equals(m.state) ? "✓ " : "") + m.name
                        + (m.artist != null && !m.artist.isEmpty() ? " · " + m.artist : ""));
                r.detail.setTextColor(sub);
                showArt(r.ios, m.bundleId);
            } else {
                r.ios.setTag(null);
                r.ios.setImageDrawable(null);
                if (Store.OFF.equals(m.state)) {
                    r.detail.setText("своя иконка");
                    r.detail.setTextColor(sub);
                } else if (m.hasApp()) {
                    r.detail.setText(m.name + " · иконка не скачана");
                    r.detail.setTextColor(sub);
                } else {
                    r.detail.setText("не найдено в App Store — нажми, чтобы выбрать");
                    r.detail.setTextColor(0xFFFF9F0A);
                }
            }
            return r.view;
        }
    }

    private final class ResultAdapter extends BaseAdapter {
        private final List<AppStore.App> list;

        ResultAdapter(List<AppStore.App> list) {
            this.list = list;
        }

        @Override
        public int getCount() {
            return list.size();
        }

        @Override
        public Object getItem(int position) {
            return list.get(position);
        }

        @Override
        public long getItemId(int position) {
            return position;
        }

        @Override
        public View getView(int position, View convert, ViewGroup parent) {
            Row r = convert != null ? (Row) convert.getTag() : new Row();
            AppStore.App a = list.get(position);
            r.own.setVisibility(View.GONE);
            ((View) r.view.getChildAt(1)).setVisibility(View.GONE);
            showUrl(r.ios, a.artwork(100));
            r.name.setText(a.name);
            r.detail.setText(a.artist);
            return r.view;
        }
    }
}
