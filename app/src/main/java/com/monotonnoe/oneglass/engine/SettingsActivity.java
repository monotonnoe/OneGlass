package com.monotonnoe.oneglass.engine;

import android.provider.MediaStore;
import com.monotonnoe.oneglass.R;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.database.ContentObserver;
import android.database.Cursor;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ImageDecoder;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.fonts.Font;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.text.Editable;
import android.text.TextWatcher;
import android.util.LruCache;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowInsetsController;
import android.view.WindowManager;
import android.widget.AbsListView;
import android.widget.AdapterView;
import android.widget.BaseAdapter;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.GridView;
import android.widget.HorizontalScrollView;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ListAdapter;
import android.widget.TextView;
import android.widget.Toast;
import com.monotonnoe.oneglass.engine.Rows;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Properties;

public final class SettingsActivity extends Activity implements Intro.Host {
    private static final int COUNT = 5;
    /** The introduction's photo for the Home screen wallpaper. */
    static final int PICK_WALLPAPER = 7;
    /** The longest side the wallpaper is set at: the phone's screen at most, with room. */
    private static final int WALLPAPER_MAX_SIDE = 3200;
    private static final String STATE_INTRO = "intro";
    private FrameLayout root;
    private Intro intro;
    private static final int DP = 1;
    private static final int EXPORT_SETTINGS = 2;
    private static final int IMPORT_SETTINGS = 3;
    static final String PAGE_ADVANCED = "advanced";
    static final String PAGE_BACKUP = "backup";
    static final String PAGE_HOME = "home";
    static final String PAGE_LOCK = "lock";
    static final String PAGE_LOCK_LEFT = "lock_left";
    static final String PAGE_LOCK_RIGHT = "lock_right";
    static final String PAGE_MAIN = "main";
    private static final int PERCENT_OR_HOME = 6;
    static final int PICK_FONT_SYMBOLS = 41;
    static final int PICK_FONT_TEXT = 5;
    static final int PICK_FONT_TITLE = 4;
    static final int PICK_PICTURE = 1;
    private static final int PICTURE_MAX_SIDE = 2400;
    private static final int PX = 2;
    private static final String STATE_PAGES = "pages";
    private static final int TENTH_DP = 3;
    private static final int TENTH_TIMES = 4;
    private TextView fontSymbolsValue;
    /** 9.37: the search pill's font row's value. */
    private TextView pillFontValue;
    static final int PICK_FONT_PILL = 43;
    private TextView fontTextValue;
    private TextView fontTitleValue;
    private int[] glass;
    private TextView homeValue;
    private TextView iconPackValue;
    private TextView lockButtonsValue;
    private TextView lockValue;
    private NavHost nav;
    private int opacity;
    private TextView perAppValue;
    private View pictureRemove;
    private TextView pictureValue;
    private SharedPreferences prefs;
    private HomePreview preview;
    private Rows rows;
    private TextView statusFooter;
    private TextView statusHome;
    private TextView statusLock;
    private int style;
    private Typeface symbolsFace;
    private String symbolsFaceOf;
    private boolean symbolsFontLacks;
    private int tintColor;
    private TextView tintFooter;
    private LinearLayout tintRow;
    private LinearLayout clockTintRow;
    private GlassSlider tintedSlider;
    private TextView transferFooter;
    private Ui ui;
    private static final int[] CLOCK = {11, 12, 13, 14, 15, 16, 17, 18, 34, 35, 36, 37, 67, 68, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103};
    private static final int PERCENT = 0;
    private static final int[] TINT_COLORS = {PERCENT, 9342611, 689407, 6184166, 12540658, 16725855, 16752394, 16766474, 3199320, 6607615};
    private static final int[] RIM_COLOR_NAMES = {R.string.rim_white, R.string.rim_cool, R.string.rim_warm, R.string.rim_lilac, R.string.rim_pink, R.string.rim_mint};
    private final Handler main = new Handler(Looper.getMainLooper());
    private final ContentObserver lockObserver = new ContentObserver(new Handler(Looper.getMainLooper())) { // from class: com.monotonnoe.oneglass.engine.SettingsActivity.1
        @Override // android.database.ContentObserver
        public void onChange(boolean selfChange) {
            updateStatus();
        }
    };
    private final SharedPreferences.OnSharedPreferenceChangeListener statusListener = SettingsActivity$$Lambda$1.lambdaFactory$(this);
    private int sentLeftSymbol = -1;
    private int sentRightSymbol = -1;

    static /* synthetic */ void lam$new$1(SettingsActivity settingsActivity, SharedPreferences sharedPreferences, String str) {
        if ("glass_status".equals(str)) {
            settingsActivity.runOnUiThread(SettingsActivity$$Lambda$49.lambdaFactory$(settingsActivity));
        }
    }

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        requestWindowFeature(1);
        this.prefs = getSharedPreferences("settings", PERCENT);
        Settings.migrate(this.prefs);
        loadValues();
        this.ui = new Ui(this);
        this.rows = new Rows(this.ui);
        Window window = getWindow();
        window.setDecorFitsSystemWindows(false);
        window.setStatusBarColor(PERCENT);
        window.setNavigationBarColor(PERCENT);
        window.setNavigationBarContrastEnforced(false);
        window.setStatusBarContrastEnforced(false);
        WindowManager.LayoutParams attributes = window.getAttributes();
        attributes.layoutInDisplayCutoutMode = 1;
        window.setAttributes(attributes);
        window.setBackgroundDrawable(new ColorDrawable(this.ui.background));
        this.nav = new NavHost(this.ui);
        this.nav.setTextDirection(5);
        // The introduction, when it is shown, lies over the settings.
        this.root = new FrameLayout(this);
        this.root.addView(this.nav, new FrameLayout.LayoutParams(-1, -1));
        setContentView(this.root);
        WindowInsetsController insetsController = window.getInsetsController();
        if (insetsController != null) {
            insetsController.setSystemBarsAppearance(this.ui.night ? PERCENT : 24, 24);
        }
        this.nav.push(page(PAGE_MAIN), false);
        String[] stringArray = bundle != null ? bundle.getStringArray(STATE_PAGES) : null;
        if (stringArray != null) {
            for (int i = 1; i < stringArray.length; i++) {
                this.nav.push(page(stringArray[i]), false);
            }
        }
        // Once, on the first start after a fresh install (never after an update); a recreated
        // screen keeps it at the step it was on.
        int introStep = bundle != null ? bundle.getInt(STATE_INTRO, -1) : -1;
        if (introStep >= 0) {
            showIntro(introStep, false);
        } else if (bundle == null && Intro.wanted(this)) {
            showIntro(Intro.STEP_WALLPAPER, false);
        }
        applyPreview();
        sendToPhotoTile();
    }

    void showIntro(int step, boolean animate) {
        if (intro != null) return;
        Intro.markShown(this);
        intro = new Intro(ui, this, step);
        intro.setTextDirection(5);
        root.addView(intro, new FrameLayout.LayoutParams(-1, -1));
        intro.requestApplyInsets();
        if (animate) {
            intro.setAlpha(0f);
            intro.animate().alpha(1f).setDuration(260).start();
        }
    }

    @Override
    public void introFinished() {
        Intro gone = intro;
        if (gone == null) return;
        intro = null;
        gone.animate().alpha(0f).setDuration(260).withEndAction(() -> root.removeView(gone))
                .start();
        updateStatus();
    }

    @Override
    public void introPickWallpaper() {
        try {
            startActivityForResult(new Intent(MediaStore.ACTION_PICK_IMAGES), PICK_WALLPAPER);
        } catch (Throwable t) {
            try {
                startActivityForResult(new Intent(Intent.ACTION_OPEN_DOCUMENT)
                        .addCategory(Intent.CATEGORY_OPENABLE).setType("image/*"), PICK_WALLPAPER);
            } catch (Throwable ignored) {
                // No picker at all.
            }
        }
    }

    @Override
    public void introWallpaperSettings() {
        try {
            startActivity(new Intent(Intent.ACTION_SET_WALLPAPER));
        } catch (Throwable t) {
            toast(R.string.intro_wallpaper_style_missing);
        }
    }

    @Override
    public boolean introLockOn() {
        return glass[Settings.LOCK_NOTIF_GLASS] != 0 && glass[Settings.GLASS_CLOCK] != 0;
    }

    /** The liquid glass Lock screen: its clock and its notification cards, on or off. */
    @Override
    public void introSetLock(boolean on) {
        glass[Settings.GLASS_CLOCK] = on ? 1 : 0;
        glass[Settings.LOCK_NOTIF_GLASS] = on ? 1 : 0;
        applyPreview();
        save();
        updateMainValues();
    }

    /**
     * Sets the photo as the Home screen wallpaper (the Lock screen keeps its own) and returns a
     * small copy for the introduction's pictures; null if it could not be set. Off the main
     * thread.
     */
    private Bitmap setHomeWallpaper(Uri uri) {
        Bitmap full = null;
        try {
            full = ImageDecoder.decodeBitmap(ImageDecoder.createSource(getContentResolver(), uri),
                    (decoder, info, source) -> {
                        int w = info.getSize().getWidth();
                        int h = info.getSize().getHeight();
                        float k = Math.min(1f, WALLPAPER_MAX_SIDE / (float) Math.max(w, h));
                        decoder.setTargetSize(Math.max(1, Math.round(w * k)),
                                Math.max(1, Math.round(h * k)));
                        decoder.setAllocator(ImageDecoder.ALLOCATOR_SOFTWARE);
                    });
            android.app.WallpaperManager.getInstance(this).setBitmap(full, null, true,
                    android.app.WallpaperManager.FLAG_SYSTEM);
            Bitmap shown = Intro.small(full);
            if (shown != full) full.recycle();
            return shown;
        } catch (Throwable t) {
            XLog.e("intro wallpaper", t);
            if (full != null) full.recycle();
            return null;
        }
    }

    private void loadValues() {
        opacity = prefs.getInt(Settings.KEY_OPACITY, Settings.DEFAULT_OPACITY);
        tintColor = prefs.getInt(Settings.KEY_TINT_COLOR, Settings.DEFAULT_TINT);
        style = prefs.getInt(Settings.KEY_STYLE, Settings.DEFAULT_STYLE);
        if (style != Settings.STYLE_BLUR) style = Settings.STYLE_LIQUID;
        glass = new int[Settings.GLASS_KEYS.length];
        for (int i = 0; i < glass.length; i++) {
            glass[i] = prefs.getInt(Settings.GLASS_KEYS[i], Settings.GLASS_DEFAULTS[i]);
        }
        // The load readout was a diagnostic for the old status text, which is gone: off.
        glass[Settings.LOAD_READOUT] = 0;
    }

    @Override // android.app.Activity
    protected void onSaveInstanceState(Bundle out) {
        super.onSaveInstanceState(out);
        ArrayList<String> ids = new ArrayList<>();
        for (Page p : nav.pages()) ids.add(p.id);
        out.putStringArray(STATE_PAGES, ids.toArray(new String[0]));
        if (intro != null) out.putInt(STATE_INTRO, intro.step());
    }

    @Override // android.app.Activity
    public void onBackPressed() {
        if (intro != null) {
            // Back on the introduction's first page: on to the settings.
            if (!intro.back()) introFinished();
            return;
        }
        if (nav.busy()) return;
        if (!nav.pop()) super.onBackPressed();
    }

    @Override // android.app.Activity
    protected void onResume() {
        super.onResume();
        prefs.registerOnSharedPreferenceChangeListener(statusListener);
        getContentResolver().registerContentObserver(
                android.provider.Settings.Global.getUriFor(Settings.GLOBAL_LOCK_STATUS), false,
                lockObserver);
        updateStatus();
    }

    @Override // android.app.Activity
    protected void onPause() {
        prefs.unregisterOnSharedPreferenceChangeListener(statusListener);
        getContentResolver().unregisterContentObserver(lockObserver);
        super.onPause();
    }

    @Override // android.app.Activity
    protected void onDestroy() {
        if (preview != null) preview.release();
        super.onDestroy();
    }

    private Page page(String id) {
        Page p = new Page(ui, id, getString(titleOf(id)), PAGE_MAIN.equals(id));
        build(p);
        return p;
    }

    private static int titleOf(String str) {
        switch (str) {
            case "home":
                return R.string.page_home;
            case "lock":
                return R.string.page_lock;
            case "advanced":
                return R.string.page_advanced;
            case "backup":
                return R.string.page_backup;
            case "lock_left":
                return R.string.lock_left;
            case "lock_right":
                return R.string.lock_right;
            default:
                return R.string.app_name;
        }
    }

    private void build(Page page) {
        switch (page.id) {
            case "home":
                buildHome(page.content);
                break;
            case "lock":
                buildLock(page.content);
                break;
            case "advanced":
                buildAdvanced(page.content);
                break;
            case "backup":
                buildBackup(page.content);
                break;
            case "lock_left":
                buildSymbols(page.content, 73);
                break;
            case "lock_right":
                buildSymbols(page.content, 74);
                break;
            default:
                buildMain(page.content);
                break;
        }
    }

    void open(String id) {
        if (nav.busy()) return;
        nav.push(page(id), true);
    }

    private void rebuildAll() {
        if (preview != null) {
            preview.release();
            preview = null;
        }
        tintedSlider = null;
        for (Page p : nav.pages()) {
            int y = p.scrollY();
            p.clearRows();
            build(p);
            p.scroll.post(() -> p.scroll.scrollTo(0, y));
        }
        applyPreview();
        updateStatus();
    }

    private void buildMain(LinearLayout linearLayout) {
        Rows.Section section = this.rows.section(linearLayout, null, null);
        this.homeValue = this.rows.navRow(section.card, -16087809, 1, getString(R.string.page_home), null, SettingsActivity$$Lambda$3.lambdaFactory$(this)).value;
        this.lockValue = this.rows.navRow(section.card, -10593050, 2, getString(R.string.page_lock), null, SettingsActivity$$Lambda$4.lambdaFactory$(this)).value;
        updateMainValues();
        Rows.Section section2 = this.rows.section(linearLayout, null, null);
        this.rows.navRow(section2.card, -7434605, 3, getString(R.string.page_advanced), null, SettingsActivity$$Lambda$5.lambdaFactory$(this));
        this.rows.navRow(section2.card, -13586088, 4, getString(R.string.page_backup), null, SettingsActivity$$Lambda$6.lambdaFactory$(this));
        this.rows.navRow(section2.card, 0xFF5856D6, Rows.GLYPH_INTRO, getString(R.string.intro_again), null, () -> showIntro(Intro.STEP_WALLPAPER, true));
        Rows.Section section3 = this.rows.section(linearLayout, getString(R.string.status), getString(R.string.status_hint));
        this.statusHome = this.rows.valueRow(section3.card, getString(R.string.status_home), "", false, null).value;
        this.statusLock = this.rows.valueRow(section3.card, getString(R.string.status_lock), "", false, SettingsActivity$$Lambda$7.lambdaFactory$(this)).value;
        this.statusHome.setMaxWidth(this.ui.px(200.0f));
        this.statusLock.setMaxWidth(this.ui.px(200.0f));
        this.statusFooter = section3.footer;
        updateStatus();
        String str = Config.VERSION;
        try {
            str = getPackageManager().getPackageInfo(getPackageName(), PERCENT).versionName;
        } catch (Throwable th) {
        }
        this.rows.footer(linearLayout, getString(R.string.about, new Object[]{str})).setPadding(this.ui.px(32.0f), this.ui.px(28.0f), this.ui.px(32.0f), PERCENT);
    }

    private void updateMainValues() {
        if (homeValue != null) {
            homeValue.setText(style == Settings.STYLE_BLUR ? R.string.style_blur
                    : R.string.style_liquid);
        }
        if (lockValue != null) {
            lockValue.setText(glass[Settings.LOCK_NOTIF_GLASS] != 0 ? R.string.on
                    : R.string.off);
        }
    }

    public void updateStatus() {
        boolean z;
        int i;
        int i2 = R.string.status_restart;
        updateButtonsState();
        if (this.statusHome != null) {
            String string = this.prefs.getString("glass_status", null);
            if (string == null) {
                i = R.string.status_not_running;
                z = false;
            } else if (!string.startsWith("[" + Config.VERSION + "]")) {
                z = true;
                i = R.string.status_restart;
            } else if (this.style == 1) {
                i = R.string.status_active_blur;
                z = false;
            } else if (string.contains("off, plain blur") || string.contains("BUT")) {
                z = false;
                i = R.string.status_blur_only;
            } else {
                z = false;
                i = R.string.status_active;
            }
            this.statusHome.setText(i);
            this.statusHome.setTextColor(z ? this.ui.red : this.ui.secondaryLabel);
            String str = null;
            try {
                str = android.provider.Settings.Global.getString(getContentResolver(), "oneglass_lock_status");
            } catch (Throwable th) {
            }
            boolean z2 = (str == null || str.isEmpty() || str.startsWith("[" + Config.VERSION + "]")) ? false : true;
            TextView textView = this.statusLock;
            if (str == null || str.isEmpty()) {
                i2 = R.string.status_not_running;
            } else if (!z2) {
                i2 = R.string.status_active;
            }
            textView.setText(i2);
            this.statusLock.setTextColor(z2 ? this.ui.red : this.ui.secondaryLabel);
            if (this.statusFooter != null) {
                this.statusFooter.setText(i == R.string.status_blur_only ? getString(R.string.status_hint_picture) + "\n\n" + getString(R.string.status_hint) : getString(R.string.status_hint));
            }
        }
    }

    private void updateButtonsState() {
        String str;
        int i = R.string.lock_symbols_state_wait;
        boolean z = true;
        if (this.lockButtonsValue != null) {
            try {
                str = android.provider.Settings.Global.getString(getContentResolver(), "oneglass_lock_status");
            } catch (Throwable th) {
                str = null;
            }
            if (str == null || str.isEmpty()) {
                i = R.string.status_not_running;
                z = false;
            } else if (!str.startsWith("[" + Config.VERSION + "]")) {
                i = R.string.status_restart;
            } else if (str.contains("buttons: not drawn yet")) {
                z = false;
            } else if (str.contains("the font has no SF Symbols")) {
                i = R.string.lock_symbols_state_missing;
            } else if (str.contains(", no SF Pro")) {
                i = R.string.lock_symbols_state_none;
                z = false;
            } else if (!str.contains(", SF Symbols")) {
                z = false;
            } else {
                i = R.string.lock_symbols_state_ok;
                z = false;
            }
            this.lockButtonsValue.setText(i);
            this.lockButtonsValue.setTextColor(z ? this.ui.red : this.ui.secondaryLabel);
        }
    }

    public void showLockStatus() {
        String str;
        try {
            str = android.provider.Settings.Global.getString(getContentResolver(), "oneglass_lock_status");
        } catch (Throwable th) {
            str = null;
        }
        if (str == null || str.isEmpty()) {
            str = getString(R.string.status_not_running);
        }
        new AlertDialog.Builder(this).setTitle(R.string.status_lock).setMessage(str.replace("; ", "\n")).setPositiveButton(android.R.string.ok, (DialogInterface.OnClickListener) null).show();
    }

    private void buildHome(LinearLayout linearLayout) {
        if (this.preview != null) {
            this.preview.release();
        }
        this.preview = new HomePreview(this.ui, SettingsActivity$$Lambda$8.lambdaFactory$(this));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.leftMargin = this.ui.px(16.0f);
        layoutParams.rightMargin = this.ui.px(16.0f);
        layoutParams.topMargin = this.ui.px(8.0f);
        linearLayout.addView(this.preview, layoutParams);
        Rows.Section section = this.rows.section(linearLayout, null, getString(R.string.tinted_hint));
        ((LinearLayout.LayoutParams) section.card.getLayoutParams()).topMargin = this.ui.px(16.0f);
        int i = Settings.OPACITY_PRESETS[Settings.OPACITY_PRESETS.length - 1];
        this.tintedSlider = new GlassSlider(this.ui, PERCENT, i, Math.min(i, this.opacity));
        this.tintedSlider.setClearTintedIcons(true);
        this.tintedSlider.setTicks(Settings.OPACITY_PRESETS);
        this.tintedSlider.setContentDescription(getString(R.string.tinted));
        this.tintedSlider.setListener(SettingsActivity$$Lambda$9.lambdaFactory$(this));
        this.rows.sliderCell(section.card, null, this.tintedSlider);
        Rows.Section section2 = this.rows.section(linearLayout, getString(R.string.style), getString(R.string.style_hint));
        GlassSegmented glassSegmented = new GlassSegmented(this.ui, new String[]{getString(R.string.style_liquid), getString(R.string.style_blur)}, this.style);
        glassSegmented.setListener(SettingsActivity$$Lambda$10.lambdaFactory$(this));
        this.rows.cell(section2.card, glassSegmented);
        Rows.Section section3 = this.rows.section(linearLayout, getString(R.string.tint_color), null);
        HorizontalScrollView horizontalScrollView = new HorizontalScrollView(this);
        horizontalScrollView.setHorizontalScrollBarEnabled(false);
        horizontalScrollView.setClipToPadding(false);
        this.tintRow = new LinearLayout(this);
        this.tintRow.setOrientation(PERCENT);
        this.tintRow.setPadding(PERCENT, this.ui.px(6.0f), PERCENT, this.ui.px(6.0f));
        horizontalScrollView.addView(this.tintRow);
        int[] iArr = TINT_COLORS;
        int length = iArr.length;
        for (int i2 = PERCENT; i2 < length; i2++) {
            int i3 = iArr[i2];
            TintChip tintChip = new TintChip(i3);
            tintChip.setOnClickListener(SettingsActivity$$Lambda$11.lambdaFactory$(this, i3));
            tintChip.setContentDescription(i3 == 0 ? getString(R.string.tint_automatic) : String.format(Locale.ROOT, "#%06X", Integer.valueOf(i3)));
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(this.ui.px(40.0f), this.ui.px(40.0f));
            layoutParams2.setMarginEnd(this.ui.px(8.0f));
            this.tintRow.addView(tintChip, layoutParams2);
        }
        this.rows.cell(section3.card, horizontalScrollView);
        this.rows.actionRow(section3.card, getString(R.string.tint_custom), false, SettingsActivity$$Lambda$12.lambdaFactory$(this));
        this.tintFooter = this.rows.footer(linearLayout, "");
        updateTint();
        Rows.Section section4 = this.rows.section(linearLayout, getString(R.string.group_glass), getString(R.string.group_glass_hint));
        slider(section4.card, R.string.glass_blur, PERCENT, PERCENT);
        slider(section4.card, R.string.lens_amount, 2, PERCENT);
        slider(section4.card, R.string.glass_rim, 32, PERCENT);
        slider(section4.card, R.string.glass_hairline, 33, PERCENT);
        slider(section4.card, R.string.glass_milk, Settings.GLASS_MILK, PERCENT);
        Rows.Section section5 = this.rows.section(linearLayout, getString(R.string.group_where), null);
        toggle(section5.card, R.string.glass_folders, PERCENT, 5);
        toggle(section5.card, R.string.glass_widgets, PERCENT, PERCENT_OR_HOME);
        toggle(section5.card, R.string.glass_search, R.string.glass_search_sub, 9);
        toggle(section5.card, R.string.glass_drawer, PERCENT, 7);
        // 8.89: the dock's own group: its platter, icon size and the platter's glass.
        Rows.Section dock = this.rows.section(linearLayout, getString(R.string.group_dock), getString(R.string.dock_hint));
        toggle(dock.card, R.string.dock_platter, R.string.glass_dock_sub, Settings.DOCK_TRAY);
        GlassSegmented glassSegmented2 = new GlassSegmented(this.ui, new String[]{getString(R.string.dock_size_auto), getString(R.string.dock_size_small), getString(R.string.dock_size_large)}, Math.max(PERCENT, Math.min(2, this.glass[70])));
        glassSegmented2.setContentDescription(getString(R.string.dock_size));
        glassSegmented2.setListener(SettingsActivity$$Lambda$13.lambdaFactory$(this));
        TextView text = this.rows.text(getString(R.string.dock_size), 17.0f, this.ui.label);
        text.setPadding(PERCENT, this.ui.px(8.0f), PERCENT, PERCENT);
        this.rows.cell(dock.card, glassSegmented2).addView(text, PERCENT);
        slider(dock.card, R.string.glass_milk, Settings.DOCK_MILK, PERCENT);
        slider(dock.card, R.string.glass_blur, Settings.DOCK_BLUR, PERCENT);
        slider(dock.card, R.string.lens_amount, Settings.DOCK_LENS, PERCENT);
        slider(dock.card, R.string.lens_height, Settings.DOCK_LENS_HEIGHT, PERCENT);
        slider(dock.card, R.string.glass_saturation, Settings.DOCK_SATURATION, PERCENT);
        slider(dock.card, R.string.glass_rim, Settings.DOCK_RIM, PERCENT);
        slider(dock.card, R.string.glass_hairline, Settings.DOCK_HAIRLINE, PERCENT);
        Rows.Section section6 = this.rows.section(linearLayout, getString(R.string.group_folder), null);
        toggle(section6.card, R.string.glass_folder_panel, PERCENT, 25);
        toggle(section6.card, R.string.glass_open_folder, PERCENT, 23);
        toggle(section6.card, R.string.folder_morph, PERCENT, 66);
        Rows.Section section7 = this.rows.section(linearLayout, getString(R.string.group_widgets), getString(R.string.gallery_hint));
        toggle(section7.card, R.string.widget_ios_corners, R.string.widget_ios_corners_sub, 31);
        GlassSegmented glassSegmented3 = new GlassSegmented(this.ui, new String[]{getString(R.string.gallery_look_full), getString(R.string.gallery_look_mono), getString(R.string.gallery_look_tinted)}, Math.max(PERCENT, Math.min(2, this.glass[39])));
        glassSegmented3.setContentDescription(getString(R.string.gallery_look));
        glassSegmented3.setListener(SettingsActivity$$Lambda$14.lambdaFactory$(this));
        TextView text2 = this.rows.text(getString(R.string.gallery_look), 17.0f, this.ui.label);
        text2.setPadding(PERCENT, this.ui.px(8.0f), PERCENT, PERCENT);
        this.rows.cell(section7.card, glassSegmented3).addView(text2, PERCENT);
        slider(section7.card, R.string.gallery_light, PICK_FONT_SYMBOLS, PERCENT);
        toggle(section7.card, R.string.gallery_spatial, R.string.gallery_spatial_sub, 40);
        Rows.Section section8 = this.rows.section(linearLayout, getString(R.string.group_motion), null);
        slider(section8.card, R.string.glass_light, 64, PERCENT);
        slider(section8.card, R.string.glass_luminance, 72, PERCENT);
        toggle(section8.card, R.string.glass_condense, R.string.glass_condense_sub, 65);
        toggle(section8.card, R.string.home_parallax, R.string.home_parallax_sub, Settings.HOME_PARALLAX);
        Rows.Section section9 = this.rows.section(linearLayout, getString(R.string.group_icons), getString(R.string.icons_hint));
        toggle(section9.card, R.string.pack_peel, R.string.pack_peel_sub, 42);
        toggle(section9.card, R.string.glyph_tint, R.string.glyph_tint_sub, 71);
        toggle(section9.card, R.string.hide_badges, PERCENT, 43);
        toggle(section9.card, R.string.ios_badges, R.string.ios_badges_sub, Settings.IOS_BADGES);
        Rows.Section statusBar = this.rows.section(linearLayout, getString(R.string.group_status_bar), null);
        toggle(statusBar.card, R.string.ios_status_bar, R.string.ios_status_bar_sub, Settings.IOS_STATUS_BAR);
        toggle(statusBar.card, R.string.ios_status_bar_always, R.string.ios_status_bar_always_sub, Settings.IOS_STATUS_BAR_ALWAYS);
        Rows.Section section10 = this.rows.section(linearLayout, getString(R.string.picture), getString(R.string.picture_hint));
        this.pictureValue = this.rows.valueRow(section10.card, getString(R.string.picture_current), "", false, null).value;
        this.rows.actionRow(section10.card, getString(R.string.picture_choose), false, SettingsActivity$$Lambda$15.lambdaFactory$(this));
        this.pictureRemove = this.rows.actionRow(section10.card, getString(R.string.picture_remove), true, SettingsActivity$$Lambda$16.lambdaFactory$(this));
        updatePicture();
        this.rows.navRow(this.rows.section(linearLayout, null, null).card, -7434605, 3, getString(R.string.page_advanced), null, SettingsActivity$$Lambda$17.lambdaFactory$(this));
    }

    static /* synthetic */ void lam$buildHome$9(SettingsActivity settingsActivity, int i, boolean z) {
        settingsActivity.opacity = i;
        settingsActivity.applyPreview();
        if (z) {
            settingsActivity.save();
        }
    }

    static /* synthetic */ void lam$buildHome$10(SettingsActivity settingsActivity, int i) {
        settingsActivity.style = i != 1 ? PERCENT : 1;
        settingsActivity.applyPreview();
        settingsActivity.save();
        settingsActivity.updateMainValues();
    }

    static /* synthetic */ void lam$buildHome$13(SettingsActivity settingsActivity, int i) {
        settingsActivity.glass[70] = i;
        settingsActivity.save();
    }

    static /* synthetic */ void lam$buildHome$14(SettingsActivity settingsActivity, int i) {
        settingsActivity.glass[39] = i;
        settingsActivity.save();
    }

    private final class TintChip extends View {
        private final int color;
        private final Paint paint;

        TintChip(int i) {
            super(SettingsActivity.this);
            this.paint = new Paint(1);
            this.color = i;
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float width = getWidth() / 2.0f;
            float height = getHeight() / 2.0f;
            float min = Math.min(width, height);
            boolean z = this.color == 0 ? SettingsActivity.this.tintColor == 0 ? true : false : SettingsActivity.this.tintColor == (this.color | (-16777216)) ? true : false;
            float dp = z ? min - SettingsActivity.this.ui.dp(5.0f) : min - SettingsActivity.this.ui.dp(2.0f);
            this.paint.setStyle(Paint.Style.FILL);
            if (this.color == 0) {
                this.paint.setColor(-1);
                canvas.drawArc(width - dp, height - dp, width + dp, height + dp, 135.0f, 180.0f, true, this.paint);
                this.paint.setColor(-14935010);
                canvas.drawArc(width - dp, height - dp, width + dp, height + dp, 315.0f, 180.0f, true, this.paint);
                this.paint.setStyle(Paint.Style.STROKE);
                this.paint.setStrokeWidth(Math.max(1.0f, SettingsActivity.this.ui.dp(0.5f)));
                this.paint.setColor(SettingsActivity.this.ui.separator);
                canvas.drawCircle(width, height, dp, this.paint);
            } else {
                this.paint.setColor(this.color | (-16777216));
                canvas.drawCircle(width, height, dp, this.paint);
            }
            if (z) {
                this.paint.setStyle(Paint.Style.STROKE);
                this.paint.setStrokeWidth(SettingsActivity.this.ui.dp(2.5f));
                this.paint.setColor(SettingsActivity.this.ui.accent);
                canvas.drawCircle(width, height, min - SettingsActivity.this.ui.dp(1.5f), this.paint);
            }
        }
    }

    /** The clock glass's colour (RGB, 0: none). */
    void pickClockTint(int color) {
        glass[Settings.CG_TINT] = color & 0xFFFFFF;
        if (clockTintRow != null) {
            for (int i = 0; i < clockTintRow.getChildCount(); i++) clockTintRow.getChildAt(i).invalidate();
        }
        applyPreview();
        save();
    }

    void customClockTint() {
        EditText editText = new EditText(this);
        editText.setHint("#RRGGBB");
        editText.setSingleLine(true);
        int cur = glass[Settings.CG_TINT];
        if (cur != 0) editText.setText(String.format(Locale.ROOT, "#%06X", cur & 0xFFFFFF));
        LinearLayout box = new LinearLayout(this);
        box.setPadding(ui.px(20.0f), ui.px(8.0f), ui.px(20.0f), PERCENT);
        box.addView(editText, new LinearLayout.LayoutParams(-1, -2));
        new AlertDialog.Builder(this).setTitle(R.string.tint_custom).setView(box)
                .setPositiveButton(android.R.string.ok, (d, w) -> {
                    try {
                        int c = Color.parseColor(editText.getText().toString().trim()) & 0xFFFFFF;
                        pickClockTint(c);
                    } catch (IllegalArgumentException e) {
                        android.widget.Toast.makeText(this, R.string.tint_invalid, android.widget.Toast.LENGTH_SHORT).show();
                    }
                }).setNegativeButton(android.R.string.cancel, (DialogInterface.OnClickListener) null).show();
    }

    private final class ClockChip extends View {
        private final int color;
        private final Paint paint = new Paint(1);

        ClockChip(int color) {
            super(SettingsActivity.this);
            this.color = color;
        }

        @Override
        protected void onDraw(Canvas canvas) {
            float cx = getWidth() / 2.0f;
            float cy = getHeight() / 2.0f;
            float min = Math.min(cx, cy);
            boolean on = (glass[Settings.CG_TINT] & 0xFFFFFF) == color;
            float r = on ? min - ui.dp(5.0f) : min - ui.dp(2.0f);
            paint.setStyle(Paint.Style.FILL);
            if (color == 0) {
                paint.setColor(-1);
                canvas.drawArc(cx - r, cy - r, cx + r, cy + r, 135.0f, 180.0f, true, paint);
                paint.setColor(-14935010);
                canvas.drawArc(cx - r, cy - r, cx + r, cy + r, 315.0f, 180.0f, true, paint);
                paint.setStyle(Paint.Style.STROKE);
                paint.setStrokeWidth(Math.max(1.0f, ui.dp(0.5f)));
                paint.setColor(ui.separator);
                canvas.drawCircle(cx, cy, r, paint);
            } else {
                paint.setColor(color | 0xFF000000);
                canvas.drawCircle(cx, cy, r, paint);
            }
            if (on) {
                paint.setStyle(Paint.Style.STROKE);
                paint.setStrokeWidth(ui.dp(2.5f));
                paint.setColor(ui.accent);
                canvas.drawCircle(cx, cy, min - ui.dp(1.5f), paint);
            }
        }
    }

    void pickTint(int color) {
        tintColor = color == 0 ? 0 : 0xFF000000 | color;
        if (tintColor != 0 && opacity == 0) {
            // A colour needs some tone to show: start from Light.
            opacity = Settings.OPACITY_PRESETS[2];
            if (tintedSlider != null) tintedSlider.setValue(opacity);
        }
        updateTint();
        applyPreview();
        save();
    }

    public void customTint() {
        EditText editText = new EditText(this);
        editText.setHint("#RRGGBB");
        editText.setSingleLine(true);
        if (this.tintColor != 0) {
            editText.setText(String.format(Locale.ROOT, "#%06X", Integer.valueOf(this.tintColor & 16777215)));
        }
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setPadding(this.ui.px(20.0f), this.ui.px(8.0f), this.ui.px(20.0f), PERCENT);
        linearLayout.addView(editText, new LinearLayout.LayoutParams(-1, -2));
        new AlertDialog.Builder(this).setTitle(R.string.tint_custom).setView(linearLayout).setPositiveButton(android.R.string.ok, SettingsActivity$$Lambda$18.lambdaFactory$(this, editText)).setNegativeButton(android.R.string.cancel, (DialogInterface.OnClickListener) null).show();
    }

    static /* synthetic */ void lam$customTint$18(SettingsActivity settingsActivity, EditText editText, DialogInterface dialogInterface, int i) {
        try {
            settingsActivity.pickTint(Color.parseColor(editText.getText().toString().trim()) & 16777215);
        } catch (IllegalArgumentException e) {
            if (settingsActivity.tintFooter != null) {
                settingsActivity.tintFooter.setText(R.string.tint_invalid);
            }
        }
    }

    private void updateTint() {
        if (tintRow != null) {
            for (int i = 0; i < tintRow.getChildCount(); i++) tintRow.getChildAt(i).invalidate();
        }
        if (tintFooter != null) {
            String which = tintColor == 0 ? getString(R.string.tint_auto)
                    : getString(R.string.tint_value,
                    String.format(Locale.ROOT, "#%06X", tintColor & 0xFFFFFF));
            tintFooter.setText(which + " " + getString(R.string.tint_color_hint));
        }
    }

    private void buildLock(LinearLayout linearLayout) {
        Rows.Section section = this.rows.section(linearLayout, getString(R.string.group_lock_notif), getString(R.string.lock_notif_hint));
        toggle(section.card, R.string.lock_notif_glass, PERCENT, 45);
        toggle(section.card, R.string.lock_notif_bottom, PERCENT, 61);
        toggle(section.card, R.string.lock_notif_pile, PERCENT, 63);
        Rows.Section section2 = this.rows.section(linearLayout, getString(R.string.group_card_look), getString(R.string.lock_notif_refraction_hint));
        slider(section2.card, R.string.lock_notif_radius, 46, 1);
        slider(section2.card, R.string.lock_notif_shade, 47, PERCENT);
        slider(section2.card, R.string.lock_notif_blur, 48, 2);
        slider(section2.card, R.string.lock_notif_refraction, 52, PERCENT);
        // 9.09: the clock's glass as iOS 26 draws it, fitted on an iPhone's screenshot.
        Rows.Section clock = this.rows.section(linearLayout, getString(R.string.group_clock_glass), getString(R.string.clock_glass_hint));
        slider(clock.card, R.string.clock_blur_label, Settings.CG_FROST, PERCENT);
        slider(clock.card, R.string.clock_saturation_label, Settings.CG_SATURATION, PERCENT);
        slider(clock.card, R.string.clock_lift_label, Settings.CG_LIGHT, PERCENT);
        slider(clock.card, R.string.clock_brightness_label, Settings.CG_BRIGHTNESS, PERCENT);
        slider(clock.card, R.string.clock_refraction_label, Settings.CG_REFRACTION, PERCENT);
        slider(clock.card, R.string.clock_bevel_label, Settings.CG_LENS, PERCENT);
        slider(clock.card, R.string.clock_highlight_label, Settings.CG_RIM, PERCENT);
        slider(clock.card, R.string.clock_depth_label, Settings.CG_RING, PERCENT);
        // 9.18: the clock glass's colour.
        slider(clock.card, R.string.clock_tint_amount_label, Settings.CG_TINT_AMOUNT, PERCENT);
        HorizontalScrollView clockScroll = new HorizontalScrollView(this);
        clockScroll.setHorizontalScrollBarEnabled(false);
        clockScroll.setClipToPadding(false);
        clockTintRow = new LinearLayout(this);
        clockTintRow.setOrientation(LinearLayout.HORIZONTAL);
        clockTintRow.setPadding(PERCENT, ui.px(6.0f), PERCENT, ui.px(6.0f));
        clockScroll.addView(clockTintRow);
        for (int c : TINT_COLORS) {
            ClockChip chip = new ClockChip(c);
            chip.setOnClickListener(v -> pickClockTint(c));
            chip.setContentDescription(c == 0 ? getString(R.string.tint_automatic)
                    : String.format(Locale.ROOT, "#%06X", c));
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(ui.px(40.0f), ui.px(40.0f));
            lp.setMarginEnd(ui.px(8.0f));
            clockTintRow.addView(chip, lp);
        }
        TextView clockTintTitle = rows.text(getString(R.string.clock_tint_label), 17.0f, ui.label);
        clockTintTitle.setPadding(PERCENT, ui.px(8.0f), PERCENT, PERCENT);
        rows.cell(clock.card, clockScroll).addView(clockTintTitle, PERCENT);
        rows.actionRow(clock.card, getString(R.string.tint_custom), false, () -> customClockTint());
        // 9.10: a stencil font's cuts filled, so each digit is one body of glass.
        toggle(clock.card, R.string.clock_bridge, R.string.clock_bridge_sub, Settings.CG_BRIDGE);
        Rows.Section section3 = this.rows.section(linearLayout, getString(R.string.font), getString(R.string.font_hint));
        this.fontTitleValue = this.rows.valueRow(section3.card, getString(R.string.font_title), "", true, SettingsActivity$$Lambda$20.lambdaFactory$(this)).value;
        this.fontTextValue = this.rows.valueRow(section3.card, getString(R.string.font_text), "", true, SettingsActivity$$Lambda$21.lambdaFactory$(this)).value;
        this.rows.actionRow(section3.card, getString(R.string.font_system), false, SettingsActivity$$Lambda$22.lambdaFactory$(this));
        updateFonts();
        Rows.Section section4 = this.rows.section(linearLayout, getString(R.string.lock_buttons), getString(R.string.lock_buttons_hint));
        this.fontSymbolsValue = this.rows.valueRow(section4.card, getString(R.string.lock_symbols_font), "", true, SettingsActivity$$Lambda$23.lambdaFactory$(this)).value;
        valueSymbol(this.rows.valueRow(section4.card, getString(R.string.lock_left), symbolLabel(this.glass[73]), true, SettingsActivity$$Lambda$24.lambdaFactory$(this)), this.glass[73]);
        valueSymbol(this.rows.valueRow(section4.card, getString(R.string.lock_right), symbolLabel(this.glass[74]), true, SettingsActivity$$Lambda$25.lambdaFactory$(this)), this.glass[74]);
        this.lockButtonsValue = this.rows.valueRow(section4.card, getString(R.string.lock_buttons_state), "", false, SettingsActivity$$Lambda$26.lambdaFactory$(this)).value;
        updateButtonsState();
        updateFonts();
        Rows.Section section5 = this.rows.section(linearLayout, getString(R.string.lock_icons), getString(R.string.lock_icons_hint));
        this.iconPackValue = this.rows.valueRow(section5.card, getString(R.string.lock_icons_pack), "", true, SettingsActivity$$Lambda$27.lambdaFactory$(this)).value;
        this.perAppValue = this.rows.valueRow(section5.card, getString(R.string.lock_icons_apps), "", true, SettingsActivity$$Lambda$28.lambdaFactory$(this)).value;
        updateLockIcons();
        toggle(this.rows.section(linearLayout, getString(R.string.group_fingerprint), getString(R.string.lock_hide_fp_icon_hint)).card, R.string.lock_hide_fp_icon, PERCENT, 62);
    }

    static /* synthetic */ void lam$buildLock$19(SettingsActivity settingsActivity, int i) {
        settingsActivity.glass[54] = i;
        settingsActivity.save();
    }

    private void buildAdvanced(LinearLayout linearLayout) {
        Rows.Section section = this.rows.section(linearLayout, getString(R.string.group_home), null);
        slider(section.card, R.string.lens_height, 1, PERCENT);
        slider(section.card, R.string.glass_saturation, 3, PERCENT);
        toggle(section.card, R.string.lens_depth, R.string.lens_depth_sub, 4);
        Rows.Section section2 = this.rows.section(linearLayout, getString(R.string.group_drawer), null);
        // 8.81: the Apps screen's icons have the Home screen's shape and lens; only the frost
        // and the tint of its glass are its own.
        slider(section2.card, R.string.drawer_blur, 8, PERCENT);
        slider(section2.card, R.string.drawer_tint, 22, PERCENT_OR_HOME);
        Rows.Section section3 = this.rows.section(linearLayout, getString(R.string.group_folder), null);
        slider(section3.card, R.string.folder_blur, 24, PERCENT);
        slider(section3.card, R.string.folder_panel_tint, 26, PERCENT);
        slider(section3.card, R.string.folder_panel_lens, 27, PERCENT);
        Rows.Section section4 = this.rows.section(linearLayout, getString(R.string.group_search), null);
        slider(section4.card, R.string.search_gray, 10, PERCENT);
        slider(section4.card, R.string.search_blur, 28, PERCENT);
        slider(section4.card, R.string.search_saturation, 29, PERCENT);
        slider(section4.card, R.string.search_lens, 30, PERCENT);
        // 9.37: the Home screen's search pill's own font (OneGlass draws its label).
        this.pillFontValue = this.rows.valueRow(section4.card, getString(R.string.pill_font), "",
                true, () -> pickFont(PICK_FONT_PILL)).value;
        slider(section4.card, R.string.pill_font_weight, Settings.PILL_FONT_WEIGHT, COUNT);
        this.rows.actionRow(section4.card, getString(R.string.pill_font_default), false,
                () -> removePillFont());
        updatePillFont();
        slider(this.rows.section(linearLayout, getString(R.string.group_gallery), null).card, R.string.gallery_glare, 38, PERCENT);
        Rows.Section section5 = this.rows.section(linearLayout, getString(R.string.group_card_rim), getString(R.string.card_rim_hint));
        slider(section5.card, R.string.lock_notif_rim, 49, PERCENT);
        colorRow(section5.card, R.string.lock_notif_rim_color, 55);
        slider(section5.card, R.string.lock_notif_rings, 56, 5);
        slider(section5.card, R.string.lock_notif_band, 57, 3);
        slider(section5.card, R.string.lock_notif_corner_shadow, 58, 4);
        slider(section5.card, R.string.lock_notif_border, 59, 3);
        colorRow(section5.card, R.string.lock_notif_border_color, 60);
        GlassButton glassButton = new GlassButton(this.ui, getString(R.string.glass_reset), PERCENT, false);
        glassButton.setColors(this.ui.night ? -13882322 : -1, this.ui.red);
        glassButton.setOnClickListener(SettingsActivity$$Lambda$29.lambdaFactory$(this));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.leftMargin = this.ui.px(12.0f);
        layoutParams.rightMargin = this.ui.px(12.0f);
        layoutParams.topMargin = this.ui.px(30.0f);
        linearLayout.addView(glassButton, layoutParams);
        this.rows.footer(linearLayout, getString(R.string.glass_reset_hint));
    }

    private void colorRow(Rows.Card card, int i, int i2) {
        Rows.Row valueRow = this.rows.valueRow(card, getString(i), colorName(this.glass[i2]), true, null);
        this.rows.tappable(valueRow, SettingsActivity$$Lambda$30.lambdaFactory$(this, i, i2, valueRow));
    }

    static /* synthetic */ void lam$colorRow$31(SettingsActivity settingsActivity, int i, int i2, Rows.Row row) {
        CharSequence[] charSequenceArr = new CharSequence[RIM_COLOR_NAMES.length];
        for (int i3 = PERCENT; i3 < charSequenceArr.length; i3++) {
            charSequenceArr[i3] = settingsActivity.getString(RIM_COLOR_NAMES[i3]);
        }
        new AlertDialog.Builder(settingsActivity).setTitle(i).setSingleChoiceItems(charSequenceArr, Math.max(PERCENT, Math.min(charSequenceArr.length - 1, settingsActivity.glass[i2])), SettingsActivity$$Lambda$48.lambdaFactory$(settingsActivity, i2, row)).setNegativeButton(android.R.string.cancel, (DialogInterface.OnClickListener) null).show();
    }

    static /* synthetic */ void lam$colorRow$30(SettingsActivity settingsActivity, int i, Rows.Row row, DialogInterface dialogInterface, int i2) {
        settingsActivity.glass[i] = i2;
        row.value.setText(settingsActivity.colorName(i2));
        settingsActivity.save();
        dialogInterface.dismiss();
    }

    private String colorName(int v) {
        return getString(RIM_COLOR_NAMES[Math.max(0, Math.min(RIM_COLOR_NAMES.length - 1, v))]);
    }

    public void confirmReset() {
        new AlertDialog.Builder(this).setTitle(R.string.glass_reset_confirm).setMessage(R.string.glass_reset_hint).setPositiveButton(R.string.glass_reset_do, SettingsActivity$$Lambda$31.lambdaFactory$(this)).setNegativeButton(android.R.string.cancel, (DialogInterface.OnClickListener) null).show();
    }

    void resetGlass() {
        for (int i = 0; i < glass.length; i++) {
            boolean clock = false;
            for (int k : CLOCK) clock |= k == i;
            if (!clock) glass[i] = Settings.GLASS_DEFAULTS[i];
        }
        glass[Settings.LOAD_READOUT] = 0;
        opacity = Settings.DEFAULT_OPACITY;
        tintColor = Settings.DEFAULT_TINT;
        style = Settings.DEFAULT_STYLE;
        save();
        rebuildAll();
    }

    private void buildBackup(LinearLayout linearLayout) {
        Rows.Section section = this.rows.section(linearLayout, null, getString(R.string.transfer_hint));
        this.rows.actionRow(section.card, getString(R.string.transfer_export), false, SettingsActivity$$Lambda$32.lambdaFactory$(this));
        this.rows.actionRow(section.card, getString(R.string.transfer_import), false, SettingsActivity$$Lambda$33.lambdaFactory$(this));
        this.transferFooter = this.rows.footer(linearLayout, "");
        this.transferFooter.setTextColor(this.ui.label);
    }

    static /* synthetic */ void lam$buildBackup$33(SettingsActivity settingsActivity) {
        settingsActivity.startActivityForResult(new Intent("android.intent.action.CREATE_DOCUMENT").addCategory("android.intent.category.OPENABLE").setType("text/plain").putExtra("android.intent.extra.TITLE", "oneglass-settings.txt"), 2);
    }

    static /* synthetic */ void lam$buildBackup$34(SettingsActivity settingsActivity) {
        settingsActivity.startActivityForResult(new Intent("android.intent.action.OPEN_DOCUMENT").addCategory("android.intent.category.OPENABLE").setType("*/*"), 3);
    }

    private void transferStatus(String s) {
        if (transferFooter != null) transferFooter.setText(s);
    }

    private void toggle(Rows.Card card, int i, int i2, int i3) {
        this.rows.toggleRow(card, getString(i), i2 != 0 ? getString(i2) : null, this.glass[i3] != 0, SettingsActivity$$Lambda$34.lambdaFactory$(this, i3));
    }

    static /* synthetic */ void lam$toggle$35(SettingsActivity settingsActivity, int i, boolean z) {
        settingsActivity.glass[i] = z ? 1 : PERCENT;
        settingsActivity.applyPreview();
        settingsActivity.save();
        if (i == 45) {
            settingsActivity.updateMainValues();
        }
    }

    private void slider(Rows.Card card, int i, int i2, int i3) {
        GlassSlider glassSlider = new GlassSlider(this.ui, Settings.GLASS_MIN[i2], Settings.GLASS_MAX[i2], this.glass[i2]);
        Rows.SliderCell sliderCell = this.rows.sliderCell(card, getString(i), glassSlider);
        sliderCell.value.setText(format(this.glass[i2], i3));
        glassSlider.setListener(SettingsActivity$$Lambda$35.lambdaFactory$(this, i2, sliderCell, i3));
    }

    static /* synthetic */ void lam$slider$36(SettingsActivity settingsActivity, int i, Rows.SliderCell sliderCell, int i2, int i3, boolean z) {
        settingsActivity.glass[i] = i3;
        sliderCell.value.setText(settingsActivity.format(i3, i2));
        settingsActivity.applyPreview();
        if (z) {
            settingsActivity.save();
        }
    }

    private String format(int v, int format) {
        switch (format) {
            case DP:
                return getString(R.string.value_dp, String.valueOf(v));
            case PX:
                return getString(R.string.value_px, v);
            case TENTH_DP:
                return v == 0 ? getString(R.string.off)
                        : getString(R.string.value_dp, tenths(v));
            case TENTH_TIMES:
                return getString(R.string.value_times, tenths(v));
            case COUNT:
                return String.valueOf(v);
            case PERCENT_OR_HOME:
                return v == 0 ? getString(R.string.value_as_home)
                        : getString(R.string.value_percent, v);
            default:
                return getString(R.string.value_percent, v);
        }
    }

    private static String tenths(int v) {
        return String.format(Locale.getDefault(), "%.1f", v / 10f);
    }

    private void applyPreview() {
        Settings.preview(glass, opacity, style, tintColor);
        if (preview != null) preview.refresh();
    }

    private void save() {
        SharedPreferences.Editor putInt = this.prefs.edit().putInt("background_opacity", this.opacity).putInt("style", this.style).putInt("tint_color", this.tintColor);
        Intent putExtra = new Intent("com.monotonnoe.oneglass.engine.SETTINGS_CHANGED").setPackage("com.sec.android.app.launcher").putExtra("background_opacity", this.opacity).putExtra("style", this.style).putExtra("tint_color", this.tintColor);
        for (int i = PERCENT; i < this.glass.length; i++) {
            putInt.putInt(Settings.GLASS_KEYS[i], this.glass[i]);
            putExtra.putExtra(Settings.GLASS_KEYS[i], this.glass[i]);
        }
        putInt.apply();
        sendBroadcast(putExtra);
        sendClockGlass();
        sendToPhotoTile();
        announceSymbols();
    }

    /**
     * The clock glass's values straight to System UI (9.09): through the launcher they came
     * only once it ran this module's code, which needs it restarted.
     */
    private void sendClockGlass() {
        int[] clock = new int[Settings.CLOCK_GLASS_COUNT];
        System.arraycopy(this.glass, Settings.CLOCK_GLASS, clock, 0, clock.length);
        try {
            sendBroadcast(new Intent(LockGlass.ACTION_PICTURE).setPackage(LockScreenDiag.SYSTEMUI)
                    .putExtra(LockGlass.EXTRA_CLOCK_GLASS, clock));
        } catch (Throwable th) {
            // System UI listens again when it starts, reading the values itself.
        }
    }

    private void announceSymbols() {
        int i = this.glass[73];
        int i2 = this.glass[74];
        if (i != this.sentLeftSymbol || i2 != this.sentRightSymbol) {
            this.sentLeftSymbol = i;
            this.sentRightSymbol = i2;
            sendBroadcast(new Intent("com.monotonnoe.oneglass.engine.LOCK_SYMBOLS").setPackage("com.android.systemui").putExtra("left", i).putExtra("right", i2));
        }
    }

    private void sendToPhotoTile() {
        try {
            sendBroadcast(new Intent("com.monotonnoe.oneglass.engine.SETTINGS_CHANGED").setPackage("dev.flexy.phototile").putExtra("tint_color", this.tintColor).putExtra(Settings.GLASS_KEYS[39], this.glass[39]).putExtra(Settings.GLASS_KEYS[PICK_FONT_SYMBOLS], this.glass[PICK_FONT_SYMBOLS]));
        } catch (Throwable th) {
        }
    }

    private File pictureFile() {
        return new File(getFilesDir(), SettingsProvider.PICTURE_FILE);
    }

    private void updatePicture() {
        boolean set = pictureFile().isFile();
        if (pictureValue != null) {
            pictureValue.setText(set ? R.string.picture_set : R.string.picture_none);
        }
        if (pictureRemove != null) pictureRemove.setVisibility(set ? View.VISIBLE : View.GONE);
    }

    void pickPicture() {
        try {
            startActivityForResult(new Intent(MediaStore.ACTION_PICK_IMAGES), PICK_PICTURE);
        } catch (Throwable t) {
            try {
                startActivityForResult(new Intent(Intent.ACTION_OPEN_DOCUMENT)
                        .addCategory(Intent.CATEGORY_OPENABLE).setType("image/*"), PICK_PICTURE);
            } catch (Throwable ignored) {
                // No picker at all.
            }
        }
    }

    void removePicture() {
        if (pictureFile().delete()) announcePicture();
        updatePicture();
        if (preview != null) preview.reloadPicture();
    }

    private void announcePicture() {
        sendBroadcast(new Intent(Settings.ACTION_CHANGED)
                .setPackage(Settings.LAUNCHER)
                .putExtra(Settings.KEY_PICTURE, true));
    }

    @Override // android.app.Activity
    protected void onActivityResult(int i, int i2, Intent intent) {
        String str;
        TextView textView;
        super.onActivityResult(i, i2, intent);
        if (i2 == -1 && intent != null && intent.getData() != null) {
            Uri data = intent.getData();
            if (i == PICK_WALLPAPER) {
                if (intro != null) intro.wallpaperSetting();
                new Thread(() -> {
                    Bitmap shown = setHomeWallpaper(data);
                    runOnUiThread(() -> {
                        if (intro != null) {
                            intro.wallpaperSet(shown);
                        } else if (shown == null) {
                            toast(R.string.intro_wallpaper_failed);
                        }
                    });
                }, "OneGlassWallpaper").start();
                return;
            }
            if (i == 2) {
                exportSettings(data);
                return;
            }
            if (i == 3) {
                importSettings(data);
                return;
            }
            if (i == PICK_FONT_PILL) {
                if (pillFontValue != null) pillFontValue.setText(R.string.picture_saving);
                new Thread(() -> {
                    boolean ok = storeFont(data, PillLook.FONT);
                    runOnUiThread(() -> {
                        updatePillFont();
                        if (!ok) {
                            toast(R.string.font_failed);
                        } else {
                            announcePillFont();
                            if (preview != null) preview.refresh();
                        }
                    });
                }, "OneGlassPillFont").start();
                return;
            }
            if (i == 4 || i == 5 || i == PICK_FONT_SYMBOLS) {
                if (i == 4) {
                    str = "title";
                } else {
                    str = i == 5 ? "text" : "symbols";
                }
                if (i == 4) {
                    textView = this.fontTitleValue;
                } else {
                    textView = i == 5 ? this.fontTextValue : this.fontSymbolsValue;
                }
                if (textView != null) {
                    textView.setText(R.string.picture_saving);
                }
                new Thread(SettingsActivity$$Lambda$36.lambdaFactory$(this, data, str), "BlurIconsFont").start();
                return;
            }
            if (i == 1) {
                if (this.pictureValue != null) {
                    this.pictureValue.setText(R.string.picture_saving);
                }
                new Thread(SettingsActivity$$Lambda$37.lambdaFactory$(this, data), "BlurIconsPicture").start();
            }
        }
    }

    static /* synthetic */ void lam$onActivityResult$38(SettingsActivity settingsActivity, Uri uri, String str) {
        settingsActivity.runOnUiThread(SettingsActivity$$Lambda$47.lambdaFactory$(settingsActivity, settingsActivity.storeFont(uri, str)));
    }

    static /* synthetic */ void lam$onActivityResult$37(SettingsActivity settingsActivity, boolean z) {
        settingsActivity.updateFonts();
        if (!z) {
            settingsActivity.toast(R.string.font_failed);
        } else {
            settingsActivity.announceFonts();
            settingsActivity.rebuildAll();
        }
    }

    static /* synthetic */ void lam$onActivityResult$40(SettingsActivity settingsActivity, Uri uri) {
        settingsActivity.runOnUiThread(SettingsActivity$$Lambda$46.lambdaFactory$(settingsActivity, settingsActivity.storePicture(uri)));
    }

    static /* synthetic */ void lam$onActivityResult$39(SettingsActivity settingsActivity, boolean z) {
        settingsActivity.updatePicture();
        if (!z) {
            settingsActivity.toast(R.string.picture_failed);
            return;
        }
        settingsActivity.announcePicture();
        if (settingsActivity.preview != null) {
            settingsActivity.preview.reloadPicture();
        }
    }

    private void toast(int text) {
        android.widget.Toast.makeText(this, text, android.widget.Toast.LENGTH_LONG).show();
    }

    private boolean storePicture(Uri uri) {
        ImageDecoder.OnHeaderDecodedListener onHeaderDecodedListener;
        File file = new File(getFilesDir(), "glass_picture.jpg.tmp");
        try {
            ImageDecoder.Source createSource = ImageDecoder.createSource(getContentResolver(), uri);
            onHeaderDecodedListener = SettingsActivity$$Lambda$38.instance;
            Bitmap decodeBitmap = ImageDecoder.decodeBitmap(createSource, onHeaderDecodedListener);
            try (FileOutputStream fileOutputStream = new FileOutputStream(file)) {
                decodeBitmap.compress(Bitmap.CompressFormat.JPEG, 92, fileOutputStream);
            }
            decodeBitmap.recycle();
            return file.renameTo(pictureFile());
        } catch (Throwable th) {
            file.delete();
            return false;
        }
    }

    static /* synthetic */ void lam$storePicture$41(ImageDecoder imageDecoder, ImageDecoder.ImageInfo imageInfo, ImageDecoder.Source source) {
        int width = imageInfo.getSize().getWidth();
        int height = imageInfo.getSize().getHeight();
        float min = Math.min(1.0f, 2400.0f / Math.max(width, height));
        imageDecoder.setTargetSize(Math.max(1, Math.round(width * min)), Math.max(1, Math.round(height * min)));
        imageDecoder.setAllocator(1);
    }

    private void exportSettings(Uri uri) {
        Properties properties = new Properties();
        properties.setProperty("background_opacity", "" + this.opacity);
        properties.setProperty("style", "" + this.style);
        properties.setProperty("tint_color", "" + this.tintColor);
        properties.setProperty("white_foreground", "" + this.prefs.getBoolean("white_foreground", true));
        for (int i = PERCENT; i < this.glass.length; i++) {
            properties.setProperty(Settings.GLASS_KEYS[i], "" + this.glass[i]);
        }
        try (OutputStream openOutputStream = getContentResolver().openOutputStream(uri, "wt")) {
            properties.store(openOutputStream, "OneGlass " + Config.VERSION);
            transferStatus(getString(R.string.transfer_exported));
        } catch (Throwable th) {
            transferStatus(getString(R.string.transfer_failed, new Object[]{String.valueOf(th.getMessage())}));
        }
    }

    private void importSettings(Uri uri) {
        int i;
        int i2;
        int i3;
        int i4;
        Boolean bool;
        Properties properties = new Properties();
        try {
            try (InputStream openInputStream = getContentResolver().openInputStream(uri)) {
                properties.load(openInputStream);
            }
            {
                int i5 = this.opacity;
                int i6 = this.style;
                int i7 = this.tintColor;
                int[] iArr = (int[]) this.glass.clone();
                try {
                    if (properties.containsKey("background_opacity")) {
                        i = Math.max(PERCENT, Math.min(255, Integer.parseInt(properties.getProperty("background_opacity").trim())));
                        i2 = 1;
                    } else {
                        i = i5;
                        i2 = PERCENT;
                    }
                    if (properties.containsKey("style")) {
                        int parseInt = Integer.parseInt(properties.getProperty("style").trim());
                        if (parseInt != 1) {
                            parseInt = PERCENT;
                        }
                        i2++;
                        i3 = parseInt;
                    } else {
                        i3 = i6;
                    }
                    if (properties.containsKey("tint_color")) {
                        i2++;
                        i4 = Integer.parseInt(properties.getProperty("tint_color").trim());
                    } else {
                        i4 = i7;
                    }
                    if (!properties.containsKey("white_foreground")) {
                        bool = null;
                    } else {
                        bool = Boolean.valueOf(Boolean.parseBoolean(properties.getProperty("white_foreground").trim()));
                        i2++;
                    }
                    int i8 = i2;
                    for (int i9 = PERCENT; i9 < iArr.length; i9++) {
                        String property = properties.getProperty(Settings.GLASS_KEYS[i9]);
                        if (property != null) {
                            iArr[i9] = Settings.clampGlass(i9, Integer.parseInt(property.trim()));
                            i8++;
                        }
                    }
                    this.opacity = i;
                    this.style = i3;
                    this.tintColor = i4;
                    this.glass = iArr;
                    this.glass[Settings.LOAD_READOUT] = 0;
                    if (bool != null) {
                        this.prefs.edit().putBoolean("white_foreground", bool.booleanValue()).apply();
                    }
                    save();
                    rebuildAll();
                    transferStatus(getString(R.string.transfer_imported, new Object[]{Integer.valueOf(i8)}));
                } catch (Throwable th) {
                    transferStatus(getString(R.string.transfer_failed, new Object[]{String.valueOf(th.getMessage())}));
                }
            }
        } catch (Throwable th2) {
            transferStatus(getString(R.string.transfer_failed, new Object[]{String.valueOf(th2.getMessage())}));
        }
    }

    void pickFont(int request) {
        try {
            startActivityForResult(new Intent(Intent.ACTION_OPEN_DOCUMENT)
                    .addCategory(Intent.CATEGORY_OPENABLE).setType("*/*"), request);
        } catch (Throwable ignored) {
            // No document picker.
        }
    }

    private boolean storeFont(Uri uri, String which) {
        File out = SettingsProvider.fontFile(this, which);
        File tmp = new File(out.getPath() + ".tmp");
        try {
            try (java.io.InputStream in = getContentResolver().openInputStream(uri);
                 OutputStream o = new FileOutputStream(tmp)) {
                byte[] buf = new byte[64 * 1024];
                for (int n; (n = in.read(buf)) > 0; ) o.write(buf, 0, n);
            }
            new android.graphics.fonts.Font.Builder(tmp).build();
            if (!tmp.renameTo(out)) return false;
            prefs.edit().putString(fontNameKey(which), displayName(uri)).apply();
            return true;
        } catch (Throwable t) {
            tmp.delete();
            return false;
        }
    }

    private String displayName(Uri uri) {
        try (android.database.Cursor c = getContentResolver().query(uri,
                new String[]{android.provider.OpenableColumns.DISPLAY_NAME}, null, null, null)) {
            if (c != null && c.moveToFirst() && c.getString(0) != null) return c.getString(0);
        } catch (Throwable ignored) {
        }
        String last = uri.getLastPathSegment();
        return last != null ? last : "?";
    }

    private static String fontNameKey(String which) {
        return "font_" + which + "_name";
    }

    public void removeFonts() {
        String[] strArr = {"title", "text"};
        int length = strArr.length;
        int i = PERCENT;
        boolean z = false;
        while (i < length) {
            String str = strArr[i];
            boolean delete = SettingsProvider.fontFile(this, str).delete() | z;
            this.prefs.edit().remove(fontNameKey(str)).apply();
            i++;
            z = delete;
        }
        if (z) {
            announceFonts();
            rebuildAll();
        }
        updateFonts();
    }

    private void updateFonts() {
        String str;
        String str2;
        String string = getString(R.string.font_none);
        String string2 = SettingsProvider.fontFile(this, "title").isFile() ? this.prefs.getString(fontNameKey("title"), "?") : null;
        String string3 = SettingsProvider.fontFile(this, "text").isFile() ? this.prefs.getString(fontNameKey("text"), "?") : null;
        if (this.fontTitleValue != null) {
            TextView textView = this.fontTitleValue;
            if (string2 != null) {
                str2 = string2;
            } else {
                str2 = string3 != null ? string3 : string;
            }
            textView.setText(str2);
        }
        if (this.fontTextValue != null) {
            TextView textView2 = this.fontTextValue;
            if (string3 != null) {
                str = string3;
            } else {
                str = string2 != null ? string2 : string;
            }
            textView2.setText(str);
        }
        if (this.fontSymbolsValue != null) {
            String string4 = SettingsProvider.fontFile(this, "symbols").isFile() ? this.prefs.getString(fontNameKey("symbols"), "?") : null;
            TextView textView3 = this.fontSymbolsValue;
            if (string4 == null) {
                if (string3 != null) {
                    string4 = string3;
                } else {
                    string4 = string2 != null ? string2 : string;
                }
            }
            textView3.setText(string4);
            symbolsFace();
            this.fontSymbolsValue.setTextColor(this.symbolsFontLacks ? this.ui.red : this.ui.secondaryLabel);
        }
    }

    private String symbolLabel(int i) {
        if (i == 0) {
            return getString(R.string.lock_symbol_auto);
        }
        if (i == 1) {
            return getString(R.string.lock_symbol_app);
        }
        int i2 = i - 2;
        if (i2 < 0 || i2 >= LockSymbols.NAMES.length) {
            return getString(R.string.lock_symbol_auto);
        }
        String str = LockSymbols.NAMES[i2];
        return str.startsWith("flashlight.") ? "flashlight" : str;
    }

    private Typeface symbolsFace() {
        StringBuilder sb = new StringBuilder();
        ArrayList arrayList = new ArrayList();
        String[] strArr = {"symbols", "text", "title"};
        int length = strArr.length;
        for (int i = PERCENT; i < length; i++) {
            File fontFile = SettingsProvider.fontFile(this, strArr[i]);
            if (fontFile != null && fontFile.isFile()) {
                arrayList.add(fontFile);
                sb.append(fontFile.getName()).append(fontFile.lastModified()).append(fontFile.length()).append('|');
            }
        }
        String sb2 = sb.toString();
        if (sb2.equals(this.symbolsFaceOf)) {
            return this.symbolsFace;
        }
        this.symbolsFaceOf = sb2;
        this.symbolsFace = null;
        this.symbolsFontLacks = arrayList.isEmpty() ? false : true;
        String chars = LockSymbols.chars(Math.max(PERCENT, LockSymbols.index("phone.fill")));
        Paint paint = new Paint();
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            try {
                Typeface build = new Typeface.Builder((File) it.next()).setFontVariationSettings("'wght' 500").build();
                paint.setTypeface(build);
                if (build != null && paint.hasGlyph(chars)) {
                    this.symbolsFace = build;
                    this.symbolsFontLacks = false;
                    break;
                }
            } catch (Throwable th) {
            }
        }
        return this.symbolsFace;
    }

    private void buildSymbols(LinearLayout linearLayout, int i) {
        int i2;
        int i3 = this.glass[i];
        Typeface symbolsFace = symbolsFace();
        if (symbolsFace != null) {
            i2 = R.string.lock_symbols_hint;
        } else {
            i2 = this.symbolsFontLacks ? R.string.lock_symbols_missing : R.string.lock_symbols_no_font;
        }
        Rows.Section section = this.rows.section(linearLayout, null, getString(i2));
        symbolRow(section.card, getString(R.string.lock_symbol_auto), symbolsFace != null ? LockSymbols.index("sparkles") : -1, symbolsFace, i, PERCENT, i3);
        symbolRow(section.card, getString(R.string.lock_symbol_app), -1, symbolsFace, i, 1, i3);
        Rows.Section section2 = this.rows.section(linearLayout, null, null);
        for (int i4 = PERCENT; i4 < LockSymbols.NAMES.length; i4++) {
            String str = LockSymbols.NAMES[i4];
            if (!str.equals("flashlight.on.fill")) {
                Rows.Card card = section2.card;
                if (str.startsWith("flashlight.")) {
                    str = "flashlight";
                }
                symbolRow(card, str, i4, symbolsFace, i, i4 + 2, i3);
            }
        }
    }

    private void symbolRow(Rows.Card card, String str, int i, Typeface typeface, int i2, int i3, int i4) {
        Rows.Row valueRow = this.rows.valueRow(card, str, i3 == i4 ? "✓" : "", false, SettingsActivity$$Lambda$39.lambdaFactory$(this, i2, i3));
        if (i3 == i4) {
            valueRow.value.setTextColor(this.ui.accent);
        }
        if (typeface != null) {
            View symbolIcon = i >= 0 ? new SymbolIcon(this, typeface, LockSymbols.chars(i), this.ui.label) : new View(this);
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(this.ui.px(30.0f), this.ui.px(30.0f));
            layoutParams.setMarginEnd(this.ui.px(14.0f));
            valueRow.addView(symbolIcon, PERCENT, layoutParams);
            valueRow.separatorInset = this.ui.dp(60.0f);
        }
    }

    static /* synthetic */ void lam$symbolRow$42(SettingsActivity settingsActivity, int i, int i2) {
        if (settingsActivity.glass[i] != i2) {
            settingsActivity.glass[i] = i2;
            settingsActivity.save();
            settingsActivity.rebuildAll();
        }
    }

    private void valueSymbol(Rows.Row row, int i) {
        int i2 = i - 2;
        Typeface symbolsFace = symbolsFace();
        if (symbolsFace != null && i2 >= 0 && i2 < LockSymbols.NAMES.length) {
            View symbolIcon = new SymbolIcon(this, symbolsFace, LockSymbols.chars(i2), this.ui.secondaryLabel);
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(this.ui.px(22.0f), this.ui.px(22.0f));
            layoutParams.setMarginStart(this.ui.px(8.0f));
            layoutParams.setMarginEnd(this.ui.px(-2.0f));
            row.addView(symbolIcon, row.indexOfChild(row.value), layoutParams);
        }
    }

    private static final class SymbolIcon extends View {
        private final String chars;
        private final Rect ink;
        private final Paint paint;

        SymbolIcon(Context context, Typeface typeface, String str, int i) {
            super(context);
            this.paint = new Paint(1);
            this.ink = new Rect();
            this.chars = str;
            this.paint.setTypeface(typeface);
            this.paint.setColor(i);
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float width = getWidth();
            float height = getHeight();
            if (width > 0.0f && height > 0.0f) {
                this.paint.setTextSize(100.0f);
                this.paint.getTextBounds(this.chars, SettingsActivity.PERCENT, this.chars.length(), this.ink);
                if (!this.ink.isEmpty()) {
                    this.paint.setTextSize(0.8f * Math.min(width / this.ink.width(), height / this.ink.height()) * 100.0f);
                    this.paint.getTextBounds(this.chars, SettingsActivity.PERCENT, this.chars.length(), this.ink);
                    canvas.drawText(this.chars, (width / 2.0f) - this.ink.exactCenterX(), (height / 2.0f) - this.ink.exactCenterY(), this.paint);
                }
            }
        }
    }

    private void updatePillFont() {
        if (pillFontValue == null) return;
        boolean set = SettingsProvider.fontFile(this, PillLook.FONT).isFile();
        pillFontValue.setText(set ? prefs.getString(fontNameKey(PillLook.FONT), "?")
                : getString(R.string.font_none));
    }

    void removePillFont() {
        boolean gone = SettingsProvider.fontFile(this, PillLook.FONT).delete();
        prefs.edit().remove(fontNameKey(PillLook.FONT)).apply();
        if (gone) {
            announcePillFont();
            if (preview != null) preview.refresh();
        }
        updatePillFont();
    }

    private void announcePillFont() {
        sendBroadcast(new Intent(Settings.ACTION_CHANGED).setPackage(Settings.LAUNCHER)
                .putExtra(Settings.KEY_PILL_FONT, true));
    }

    private void announceFonts() {
        sendBroadcast(new Intent(LockFonts.ACTION_FONTS).setPackage(LockScreenDiag.SYSTEMUI));
    }

    private void updateLockIcons() {
        String pack = prefs.getString(IconPacks.KEY_PACK, "");
        String name = pack.isEmpty() ? getString(R.string.lock_icons_oneui)
                : IconPacks.APP.equals(pack) ? getString(R.string.lock_icons_own)
                : IconPacks.installed(this).getOrDefault(pack, pack);
        int chosen = 0;
        for (String k : prefs.getAll().keySet()) {
            if (k.startsWith(IconPacks.KEY_FOR)) chosen++;
        }
        if (iconPackValue != null) iconPackValue.setText(name);
        if (perAppValue != null) {
            perAppValue.setText(chosen == 0 ? getString(R.string.lock_icons_none_chosen)
                    : getResources().getQuantityString(R.plurals.lock_icons_chosen, chosen,
                    chosen));
        }
    }

    private void announceLockIcons() {
        IconPacks.clearCache(this);
        sendBroadcast(new Intent(LockIcons.ACTION).setPackage(LockScreenDiag.SYSTEMUI));
        updateLockIcons();
    }

    public void pickIconPack() {
        Map<String, String> installed = IconPacks.installed(this);
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        arrayList.add("");
        arrayList2.add(getString(R.string.lock_icons_oneui));
        arrayList.add("app");
        arrayList2.add(getString(R.string.lock_icons_own));
        for (Map.Entry<String, String> entry : installed.entrySet()) {
            arrayList.add(entry.getKey());
            arrayList2.add(entry.getValue());
        }
        AlertDialog.Builder items = new AlertDialog.Builder(this).setTitle(R.string.lock_icons_pack).setItems((CharSequence[]) arrayList2.toArray(new CharSequence[PERCENT]), SettingsActivity$$Lambda$40.lambdaFactory$(this, arrayList));
        if (installed.isEmpty()) {
            items.setMessage(R.string.lock_icons_no_packs);
        }
        items.show();
    }

    static /* synthetic */ void lam$pickIconPack$43(SettingsActivity settingsActivity, List list, DialogInterface dialogInterface, int i) {
        settingsActivity.prefs.edit().putString("lock_icon_pack", (String) list.get(i)).apply();
        IconPacks.forget();
        settingsActivity.announceLockIcons();
    }

    public void pickAppForIcon() {
        String str;
        PackageManager packageManager = getPackageManager();
        HashMap hashMap = new HashMap();
        for (ResolveInfo resolveInfo : packageManager.queryIntentActivities(new Intent("android.intent.action.MAIN").addCategory("android.intent.category.LAUNCHER"), PERCENT)) {
            hashMap.put(resolveInfo.activityInfo.packageName, String.valueOf(resolveInfo.loadLabel(packageManager)));
        }
        for (String str2 : this.prefs.getStringSet("lock_icons_seen", new HashSet<String>())) {
            if (!hashMap.containsKey(str2)) {
                try {
                    str = String.valueOf(packageManager.getApplicationLabel(packageManager.getApplicationInfo(str2, PERCENT)));
                } catch (Throwable th) {
                    str = str2;
                }
                hashMap.put(str2, str);
            }
        }
        ArrayList arrayList = new ArrayList(hashMap.keySet());
        arrayList.sort(SettingsActivity$$Lambda$41.lambdaFactory$(hashMap));
        CharSequence[] charSequenceArr = new CharSequence[arrayList.size()];
        for (int i = PERCENT; i < charSequenceArr.length; i++) {
            String string = this.prefs.getString("lock_icon_for_" + ((String) arrayList.get(i)), "");
            charSequenceArr[i] = string.isEmpty() ? (CharSequence) hashMap.get(arrayList.get(i)) : ((String) hashMap.get(arrayList.get(i))) + "  ·  " + choiceName(string);
        }
        new AlertDialog.Builder(this).setTitle(R.string.lock_icons_apps).setItems(charSequenceArr, SettingsActivity$$Lambda$42.lambdaFactory$(this, arrayList, hashMap)).show();
    }

    static /* synthetic */ int lam$pickAppForIcon$44(Map map, String str, String str2) {
        return ((String) map.get(str)).compareToIgnoreCase((String) map.get(str2));
    }

    static /* synthetic */ void lam$pickAppForIcon$45(SettingsActivity settingsActivity, List list, Map map, DialogInterface dialogInterface, int i) {
        settingsActivity.chooseIconFor((String) list.get(i), (String) map.get(list.get(i)));
    }

    private String choiceName(String choice) {
        if (IconPacks.APP.equals(choice)) return getString(R.string.lock_icons_app_own);
        if (IconPacks.ONEUI.equals(choice)) return getString(R.string.lock_icons_app_oneui);
        if (choice.startsWith(IconPacks.FROM_PACK)) {
            return choice.substring(IconPacks.FROM_PACK.length());
        }
        return getString(R.string.lock_icons_default);
    }

    private void chooseIconFor(String str, String str2) {
        String string = this.prefs.getString("lock_icon_pack", "");
        boolean z = (string.isEmpty() || "app".equals(string)) ? false : true;
        ArrayList arrayList = new ArrayList();
        arrayList.add(getString(R.string.lock_icons_default));
        arrayList.add(getString(R.string.lock_icons_app_own));
        arrayList.add(getString(R.string.lock_icons_app_oneui));
        if (z) {
            arrayList.add(getString(R.string.lock_icons_from_pack));
        }
        new AlertDialog.Builder(this).setTitle(str2).setItems((CharSequence[]) arrayList.toArray(new CharSequence[PERCENT]), SettingsActivity$$Lambda$43.lambdaFactory$(this, str, str2, string)).show();
    }

    static /* synthetic */ void lam$chooseIconFor$46(SettingsActivity settingsActivity, String str, String str2, String str3, DialogInterface dialogInterface, int i) {
        String str4 = "lock_icon_for_" + str;
        if (i == 0) {
            settingsActivity.prefs.edit().remove(str4).apply();
        } else if (i == 1) {
            settingsActivity.prefs.edit().putString(str4, "app").apply();
        } else if (i == 2) {
            settingsActivity.prefs.edit().putString(str4, "oneui").apply();
        } else {
            settingsActivity.pickPackIcon(str, str2, str3);
            return;
        }
        settingsActivity.announceLockIcons();
    }

    private void pickPackIcon(String str, String str2, final String str3) {
        List<String> drawables = IconPacks.drawables(this, str3);
        final ArrayList arrayList = new ArrayList();
        final LruCache lruCache = new LruCache(150);
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(this.ui.px(16.0f), this.ui.px(8.0f), this.ui.px(16.0f), PERCENT);
        EditText editText = new EditText(this);
        editText.setHint(R.string.lock_icons_search);
        editText.setSingleLine(true);
        linearLayout.addView(editText);
        GridView gridView = new GridView(this);
        gridView.setNumColumns(5);
        gridView.setVerticalSpacing(this.ui.px(8.0f));
        linearLayout.addView(gridView, new LinearLayout.LayoutParams(-1, this.ui.px(420.0f)));
        BaseAdapter baseAdapter = new BaseAdapter() { // from class: com.monotonnoe.oneglass.engine.SettingsActivity.2
            @Override // android.widget.Adapter
            public int getCount() {
                return arrayList.size();
            }

            @Override // android.widget.Adapter
            public Object getItem(int i) {
                return arrayList.get(i);
            }

            @Override // android.widget.Adapter
            public long getItemId(int i) {
                return i;
            }

            @Override // android.widget.Adapter
            public View getView(int i, View view, ViewGroup viewGroup) {
                ImageView imageView = view instanceof ImageView ? (ImageView) view : new ImageView(SettingsActivity.this);
                imageView.setLayoutParams(new AbsListView.LayoutParams(SettingsActivity.this.ui.px(52.0f), SettingsActivity.this.ui.px(52.0f)));
                String str4 = (String) arrayList.get(i);
                Drawable drawable = (Drawable) lruCache.get(str4);
                if (drawable == null && (drawable = IconPacks.packDrawable(SettingsActivity.this, str3, str4)) != null) {
                    lruCache.put(str4, drawable);
                }
                imageView.setImageDrawable(drawable);
                return imageView;
            }
        };
        gridView.setAdapter((ListAdapter) baseAdapter);
        final Runnable lambdaFactory$ = SettingsActivity$$Lambda$44.lambdaFactory$(editText, arrayList, drawables, baseAdapter);
        String drawableFor = IconPacks.drawableFor(this, str3, str);
        String lowerCase = str2.split(" ")[PERCENT].toLowerCase(Locale.ROOT);
        if (drawableFor == null) {
            drawableFor = lowerCase;
        }
        editText.setText(drawableFor);
        lambdaFactory$.run();
        editText.addTextChangedListener(new TextWatcher() { // from class: com.monotonnoe.oneglass.engine.SettingsActivity.3
            @Override // android.text.TextWatcher
            public void beforeTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            @Override // android.text.TextWatcher
            public void onTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            @Override // android.text.TextWatcher
            public void afterTextChanged(Editable editable) {
                lambdaFactory$.run();
            }
        });
        AlertDialog create = new AlertDialog.Builder(this).setTitle(str2).setView(linearLayout).setNegativeButton(android.R.string.cancel, (DialogInterface.OnClickListener) null).create();
        gridView.setOnItemClickListener(SettingsActivity$$Lambda$45.lambdaFactory$(this, str, arrayList, create));
        create.show();
    }

    static /* synthetic */ void lam$pickPackIcon$47(EditText editText, List list, List list2, BaseAdapter baseAdapter) {
        String replace = editText.getText().toString().trim().toLowerCase(Locale.ROOT).replace(' ', '_');
        list.clear();
        Iterator it = list2.iterator();
        while (it.hasNext()) {
            String str = (String) it.next();
            if (replace.isEmpty() || str.toLowerCase(Locale.ROOT).contains(replace)) {
                list.add(str);
            }
            if (list.size() >= 300) {
                break;
            }
        }
        baseAdapter.notifyDataSetChanged();
    }

    static /* synthetic */ void lam$pickPackIcon$48(SettingsActivity settingsActivity, String str, List list, AlertDialog alertDialog, AdapterView adapterView, View view, int i, long j) {
        settingsActivity.prefs.edit().putString("lock_icon_for_" + str, "pack:" + ((String) list.get(i))).apply();
        alertDialog.dismiss();
        settingsActivity.announceLockIcons();
    }
}
