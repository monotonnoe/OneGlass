package com.monotonnoe.oneglass.engine;

import com.monotonnoe.oneglass.R;

import android.app.WallpaperColors;
import android.app.WallpaperManager;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.BitmapShader;
import android.graphics.BlendMode;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.Outline;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RadialGradient;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.drawable.AdaptiveIconDrawable;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.view.View;
import android.view.ViewOutlineProvider;
import android.widget.FrameLayout;
import com.monotonnoe.oneglass.engine.LiquidGlass;
import java.io.File;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

final class HomePreview extends FrameLayout {
    private static final int FOLDER_ICONS = 4;
    private static final int ICONS = 7;
    private static final int MAX_SIDE = 1440;
    private static final String[] PREFERRED = {"com.sec.android.app.camera", "com.sec.android.gallery3d", "com.android.chrome", "com.samsung.android.messaging", "com.samsung.android.dialer", "com.google.android.youtube", "com.google.android.gm", "com.google.android.apps.maps", "com.android.vending", "com.sec.android.app.clockpackage", "com.samsung.android.calendar", "com.sec.android.app.popupcalculator", "com.samsung.android.app.notes", "com.spotify.music", "org.telegram.messenger", "com.whatsapp", "com.android.settings"};
    private final List<Drawable> appIcons;
    private final List<String> appLabels;
    private final Paint big;
    private final Paint bitmapPaint;
    private Bitmap blurCopy;
    private float blurWanted;
    private final Paint colour;
    private final Map<Integer, Bitmap> copies;
    private int copiesSat;
    private final Matrix copyToView;
    private final Paint fill;
    private final RectF folder;
    private final Paint hue;
    private float iconSize;
    private final RectF[] icons;
    private final Paint label;
    private float labelGap;
    private final Handler main;
    private final Set<Integer> needed;
    private final Path path;
    private final Set<Integer> pending;
    private final GlassButton pictureButton;
    private final RectF pill;
    private boolean released;
    private final LiquidGlass.Sample[] samples;
    private Bitmap source;
    private final Matrix srcToView;
    private final RectF tmp;
    private final Ui ui;
    private final RectF widget;
    private final ExecutorService worker;

    HomePreview(final Ui ui, Runnable runnable) {
        super(ui.context);
        this.worker = Executors.newSingleThreadExecutor();
        this.main = new Handler(Looper.getMainLooper());
        this.bitmapPaint = new Paint(3);
        this.fill = new Paint(1);
        this.hue = new Paint(1);
        this.colour = new Paint(1);
        this.label = new Paint(1);
        this.big = new Paint(1);
        this.path = new Path();
        this.srcToView = new Matrix();
        this.copyToView = new Matrix();
        this.widget = new RectF();
        this.folder = new RectF();
        this.pill = new RectF();
        this.icons = new RectF[ICONS];
        this.tmp = new RectF();
        this.samples = new LiquidGlass.Sample[10];
        this.copies = new HashMap();
        this.pending = new HashSet();
        this.needed = new HashSet();
        this.copiesSat = -1;
        this.blurWanted = Float.NaN;
        this.appIcons = new ArrayList();
        this.appLabels = new ArrayList();
        this.ui = ui;
        setWillNotDraw(false);
        setClipChildren(false);
        for (int i = 0; i < this.icons.length; i++) {
            this.icons[i] = new RectF();
        }
        for (int i2 = 0; i2 < this.samples.length; i2++) {
            this.samples[i2] = new LiquidGlass.Sample();
        }
        this.hue.setBlendMode(BlendMode.HUE);
        this.colour.setBlendMode(BlendMode.COLOR);
        this.label.setColor(-1);
        this.label.setTextAlign(Paint.Align.CENTER);
        this.label.setTypeface(ui.medium);
        this.label.setTextSize(ui.sp(11.5f));
        this.label.setShadowLayer(ui.dp(2.0f), 0.0f, ui.dp(0.5f), 1711276032);
        this.big.setTextAlign(Paint.Align.LEFT);
        this.big.setColor(-1);
        setOutlineProvider(new ViewOutlineProvider() { // from class: com.monotonnoe.oneglass.engine.HomePreview.1
            @Override // android.view.ViewOutlineProvider
            public void getOutline(View view, Outline outline) {
                outline.setRoundRect(0, 0, view.getWidth(), view.getHeight(), ui.dp(30.0f));
            }
        });
        setClipToOutline(true);
        setLayoutDirection(0);
        setContentDescription(ui.context.getString(R.string.preview_description));
        this.pictureButton = new GlassButton(ui, null, 2, true);
        this.pictureButton.setColors(ui.night ? 855638016 : 872415231, -1);
        this.pictureButton.setContentDescription(ui.context.getString(R.string.picture_choose));
        this.pictureButton.setOnClickListener(HomePreview$$Lambda$1.lambdaFactory$(runnable));
        this.pictureButton.setBackdrop(HomePreview$$Lambda$2.lambdaFactory$(this));
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-2, -2, 8388693);
        layoutParams.rightMargin = ui.px(14.0f);
        layoutParams.bottomMargin = ui.px(13.0f);
        addView(this.pictureButton, layoutParams);
        load();
    }

    static /* synthetic */ void lam$new$1(HomePreview homePreview, Canvas canvas) {
        canvas.save();
        canvas.translate(-homePreview.pictureButton.getLeft(), -homePreview.pictureButton.getTop());
        homePreview.drawBackground(canvas);
        canvas.restore();
    }

    void reloadPicture() {
        load();
    }

    void refresh() {
        updateCopy();
        invalidate();
        pictureButton.invalidate();
    }

    void release() {
        released = true;
        worker.shutdownNow();
    }

    private void load() {
        android.content.Context ctx = ui.context.getApplicationContext();
        worker.execute(() -> {
            Bitmap pic = readPicture(ctx);
            List<Drawable> found = new ArrayList<>();
            List<String> names = new ArrayList<>();
            readApps(ctx, found, names);
            Bitmap result = pic;
            main.post(() -> {
                if (released) return;
                source = result;
                copies.clear();
                pending.clear();
                copiesSat = -1;
                blurCopy = null;
                blurWanted = Float.NaN;
                appIcons.clear();
                appIcons.addAll(found);
                appLabels.clear();
                appLabels.addAll(names);
                mapPicture();
                refresh();
            });
        });
    }

    private static Bitmap readPicture(android.content.Context ctx) {
        File f = new File(ctx.getFilesDir(), SettingsProvider.PICTURE_FILE);
        if (f.isFile()) {
            Bitmap b = decode(f);
            if (b != null) return b;
        }
        WallpaperManager wm = null;
        try {
            wm = WallpaperManager.getInstance(ctx);
            if (wm.getWallpaperInfo() == null) {
                // Most phones refuse this without a permission the module does not ask for.
                Drawable d = wm.getDrawable();
                if (d instanceof BitmapDrawable && ((BitmapDrawable) d).getBitmap() != null) {
                    Bitmap b = soft(((BitmapDrawable) d).getBitmap());
                    try {
                        wm.forgetLoadedWallpaper();
                    } catch (Throwable ignored) {
                    }
                    return b;
                }
            }
        } catch (Throwable ignored) {
            // Not readable: the colours below.
        }
        WallpaperColors colors = null;
        try {
            if (wm != null) colors = wm.getWallpaperColors(WallpaperManager.FLAG_SYSTEM);
        } catch (Throwable ignored) {
        }
        return generated(colors);
    }

    private static Bitmap decode(File f) {
        try {
            BitmapFactory.Options o = new BitmapFactory.Options();
            o.inJustDecodeBounds = true;
            BitmapFactory.decodeFile(f.getPath(), o);
            int side = Math.max(o.outWidth, o.outHeight);
            o.inJustDecodeBounds = false;
            o.inSampleSize = 1;
            while (side / (o.inSampleSize * 2) >= MAX_SIDE) o.inSampleSize *= 2;
            return BitmapFactory.decodeFile(f.getPath(), o);
        } catch (Throwable t) {
            return null;
        }
    }

    private static Bitmap soft(Bitmap b) {
        Bitmap s = b.getConfig() == Bitmap.Config.HARDWARE
                ? b.copy(Bitmap.Config.ARGB_8888, false) : b;
        float k = Math.min(1f, MAX_SIDE / (float) Math.max(s.getWidth(), s.getHeight()));
        if (k >= 1f) return s == b ? s.copy(Bitmap.Config.ARGB_8888, false) : s;
        return Bitmap.createScaledBitmap(s, Math.max(1, Math.round(s.getWidth() * k)),
                Math.max(1, Math.round(s.getHeight() * k)), true);
    }

    static Bitmap generated(WallpaperColors colors) {
        int a = 0xFF1E3A8A;
        int b = 0xFF7C3AED;
        int c = 0xFFF97316;
        if (colors != null) {
            a = 0xFF000000 | colors.getPrimaryColor().toArgb();
            if (colors.getSecondaryColor() != null) b = 0xFF000000 | colors.getSecondaryColor().toArgb();
            if (colors.getTertiaryColor() != null) c = 0xFF000000 | colors.getTertiaryColor().toArgb();
            a = vivid(a, 0.42f);
            b = vivid(b, 0.6f);
            c = vivid(c, 0.78f);
        }
        int w = 720;
        int h = 1440;
        Bitmap bmp = Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888);
        Canvas cv = new Canvas(bmp);
        Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        p.setShader(new LinearGradient(0, 0, w * 0.3f, h, new int[]{a, b, c},
                new float[]{0f, 0.55f, 1f}, Shader.TileMode.CLAMP));
        cv.drawRect(0, 0, w, h, p);
        float[][] blobs = {{0.15f, 0.2f, 0.55f}, {0.9f, 0.45f, 0.5f}, {0.3f, 0.8f, 0.6f},
                {0.75f, 0.05f, 0.35f}};
        int[] blobColors = {lighter(c, 0.25f), lighter(a, 0.35f), lighter(b, 0.3f),
                lighter(c, 0.5f)};
        for (int i = 0; i < blobs.length; i++) {
            float cx = blobs[i][0] * w;
            float cy = blobs[i][1] * h;
            float r = blobs[i][2] * w;
            p.setShader(new RadialGradient(cx, cy, r, blobColors[i] & 0xD0FFFFFF | 0xB0000000,
                    blobColors[i] & 0x00FFFFFF, Shader.TileMode.CLAMP));
            cv.drawCircle(cx, cy, r, p);
        }
        p.setShader(null);
        p.setStyle(Paint.Style.STROKE);
        Path band = new Path();
        for (int i = 0; i < 5; i++) {
            band.reset();
            float y0 = h * (0.12f + i * 0.19f);
            band.moveTo(-w * 0.1f, y0);
            band.cubicTo(w * 0.3f, y0 - h * 0.12f, w * 0.65f, y0 + h * 0.14f, w * 1.1f,
                    y0 - h * 0.05f);
            p.setStrokeWidth(w * (0.05f + 0.02f * (i % 3)));
            p.setColor(Ui.alpha(lighter(i % 2 == 0 ? b : c, 0.55f), 0.55f));
            cv.drawPath(band, p);
            p.setStrokeWidth(w * 0.008f);
            p.setColor(0x73FFFFFF);
            cv.drawPath(band, p);
        }
        return bmp;
    }

    private static int vivid(int color, float value) {
        float[] hsv = new float[3];
        Color.colorToHSV(color, hsv);
        hsv[1] = Math.max(hsv[1], 0.55f);
        hsv[2] = value;
        return Color.HSVToColor(hsv);
    }

    private static int lighter(int color, float t) {
        return Ui.mix(color, 0xFFFFFFFF, t);
    }

    private static void readApps(android.content.Context ctx, List<Drawable> icons,
                                 List<String> names) {
        try {
            PackageManager pm = ctx.getPackageManager();
            List<ResolveInfo> all = pm.queryIntentActivities(new Intent(Intent.ACTION_MAIN)
                    .addCategory(Intent.CATEGORY_LAUNCHER), 0);
            List<ResolveInfo> picked = new ArrayList<>();
            for (String pkg : PREFERRED) {
                for (ResolveInfo ri : all) {
                    if (pkg.equals(ri.activityInfo.packageName) && !picked.contains(ri)) {
                        picked.add(ri);
                        break;
                    }
                }
            }
            for (ResolveInfo ri : all) {
                if (picked.size() >= ICONS + FOLDER_ICONS) break;
                if (picked.contains(ri) || ctx.getPackageName().equals(ri.activityInfo.packageName)) {
                    continue;
                }
                picked.add(ri);
            }
            for (int i = 0; i < picked.size() && i < ICONS + FOLDER_ICONS; i++) {
                ResolveInfo ri = picked.get(i);
                icons.add(ri.loadIcon(pm));
                names.add(String.valueOf(ri.loadLabel(pm)));
            }
        } catch (Throwable ignored) {
            // No icons: the glass alone.
        }
    }

    @Override // android.widget.FrameLayout, android.view.View
    protected void onMeasure(int wSpec, int hSpec) {
        int w = MeasureSpec.getSize(wSpec);
        float pad = ui.dp(18);
        float cell = (w - 2f * pad) / 4f;
        float icon = Math.min(cell * 0.72f, ui.dp(60));
        float row = icon + ui.dp(30);
        int h = Math.round(pad + ui.dp(4) + 3f * row + ui.dp(8) + ui.dp(44) + pad);
        super.onMeasure(MeasureSpec.makeMeasureSpec(w, MeasureSpec.EXACTLY),
                MeasureSpec.makeMeasureSpec(h, MeasureSpec.EXACTLY));
    }

    @Override // android.view.View
    protected void onSizeChanged(int w, int h, int ow, int oh) {
        super.onSizeChanged(w, h, ow, oh);
        float pad = ui.dp(18);
        float cell = (w - 2f * pad) / 4f;
        iconSize = Math.min(cell * 0.72f, ui.dp(60));
        float row = iconSize + ui.dp(30);
        labelGap = ui.dp(6);
        float top = pad + ui.dp(4);
        float inset = (cell - iconSize) / 2f;
        // The widget over the first two columns of the first two rows, as One UI's 2 x 2.
        widget.set(pad + inset, top, pad + cell + inset + iconSize, top + row + iconSize);
        int k = 0;
        for (int r = 0; r < 3; r++) {
            for (int col = 0; col < 4; col++) {
                if (r < 2 && col < 2) continue;
                if (k >= ICONS + 1) break;
                float x = pad + col * cell + inset;
                float y = top + r * row;
                if (r == 1 && col == 3) {
                    folder.set(x, y, x + iconSize, y + iconSize);
                } else {
                    icons[k].set(x, y, x + iconSize, y + iconSize);
                    k++;
                }
            }
        }
        float pillH = ui.dp(40);
        float pillW = Math.min(w * 0.42f, ui.dp(150));
        if (PillLook.on()) {
            // 9.34: iOS's pill around its magnifier and label (see PillLook).
            android.graphics.Typeface own = PillLook.previewFace(ui.context);
            big.setTypeface(own != null ? own : ui.semibold);
            pillW = Math.min(w * 0.6f, PillLook.pillWidth(big,
                    ui.context.getString(R.string.preview_search), pillH, 1f));
        }
        float py = h - pad - ui.dp(2) - pillH;
        pill.set(w / 2f - pillW / 2f, py, w / 2f + pillW / 2f, py + pillH);
        mapPicture();
        updateCopy();
    }

    private void mapPicture() {
        srcToView.reset();
        if (source == null || getWidth() == 0) return;
        float s = Math.max(getWidth() / (float) source.getWidth(),
                getHeight() / (float) source.getHeight());
        srcToView.setScale(s, s);
        srcToView.postTranslate((getWidth() - source.getWidth() * s) / 2f,
                (getHeight() - source.getHeight() * s) / 2f);
    }

    private float viewPerSource() {
        float[] v = new float[9];
        srcToView.getValues(v);
        return v[Matrix.MSCALE_X] > 0f ? v[Matrix.MSCALE_X] : 1f;
    }

    private void iconRegion(RectF icon, RectF out) {
        out.set(icon);
        float inset = icon.width() * Config.blurInset;
        out.inset(inset, inset);
    }

    private static int bucketOf(RectF r) {
        float radius = Config.glassBlur * Math.min(r.width(), r.height());
        return Math.max(0, Math.round(radius / LiquidGlass.BLUR_STEP));
    }

    private void updateCopy() {
        Bitmap src = source;
        if (src == null || getWidth() == 0) return;
        int sat = Math.round(Config.glassSaturation * 100f);
        if (sat != copiesSat) {
            copies.clear();
            pending.clear();
            copiesSat = sat;
        }
        float scale = viewPerSource();
        needed.clear();
        iconRegion(icons[0], tmp);
        needed.add(bucketOf(tmp));
        needed.add(bucketOf(widget));
        needed.add(bucketOf(pill));
        for (Integer bucket : needed) {
            if (copies.containsKey(bucket) || pending.contains(bucket)) continue;
            pending.add(bucket);
            float radiusSrc = bucket * LiquidGlass.BLUR_STEP / scale;
            worker.execute(() -> {
                Bitmap c;
                try {
                    c = LiquidGlass.previewCopy(src, radiusSrc, sat / 100f);
                } catch (Throwable t) {
                    XLog.e("preview copy", t);
                    return;
                }
                main.post(() -> {
                    if (released || source != src || sat != copiesSat) return;
                    pending.remove(bucket);
                    if (!needed.contains(bucket)) return;
                    copies.put(bucket, c);
                    // The ones no glass takes any more go once every glass has its own.
                    if (copies.keySet().containsAll(needed)) copies.keySet().retainAll(needed);
                    invalidate();
                    pictureButton.invalidate();
                });
            });
        }
        // The Blur effect is the compositor's blur (One UI's own radius) and no lens.
        float heavy = Config.blurRadius / 3f / scale;
        if (Settings.style == Settings.STYLE_BLUR && heavy != blurWanted) {
            blurWanted = heavy;
            worker.execute(() -> {
                Bitmap b;
                try {
                    b = LiquidGlass.previewCopy(src, heavy, 1f);
                } catch (Throwable t) {
                    XLog.e("preview copy", t);
                    return;
                }
                main.post(() -> {
                    if (released || source != src || heavy != blurWanted) return;
                    blurCopy = b;
                    invalidate();
                    pictureButton.invalidate();
                });
            });
        }
    }

    private Bitmap copyFor(RectF r) {
        int bucket = bucketOf(r);
        Bitmap own = copies.get(bucket);
        if (own != null) return own;
        Bitmap near = null;
        int best = Integer.MAX_VALUE;
        for (java.util.Map.Entry<Integer, Bitmap> e : copies.entrySet()) {
            int d = Math.abs(e.getKey() - bucket);
            if (d < best) {
                best = d;
                near = e.getValue();
            }
        }
        return near;
    }

    private void drawBackground(Canvas c) {
        if (source == null) {
            c.drawColor(ui.night ? 0xFF1C1C1E : 0xFFD1D1D6);
            return;
        }
        c.drawBitmap(source, srcToView, bitmapPaint);
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        drawBackground(canvas);
        if (this.source != null) {
            boolean z = this.ui.night;
            int i = Settings.backgroundAlpha;
            boolean z2 = Settings.style == 0;
            float min = Math.min(0.5f, (0.166f * Config.lensHeight) / 0.09f);
            float f = (0.714f * Config.lensAmount) / 0.46f;
            drawGlass(canvas, 0, this.widget, widgetCorner(), Config.glassWidgets && z2, Math.min(0.5f, (0.098f * Config.lensHeight) / 0.09f), (0.309f * Config.lensAmount) / 0.46f, i, z, false);
            drawWidgetContent(canvas);
            int i2 = 0;
            while (true) {
                int i3 = i2;
                if (i3 >= ICONS) {
                    break;
                }
                iconRegion(this.icons[i3], this.tmp);
                drawGlass(canvas, i3 + 1, this.tmp, Config.corner * this.tmp.width(), true, min, f, i, z, false);
                drawIcon(canvas, i3, this.icons[i3]);
                drawLabel(canvas, i3 < this.appLabels.size() ? this.appLabels.get(i3) : null, this.icons[i3]);
                i2 = i3 + 1;
            }
            iconRegion(this.folder, this.tmp);
            drawGlass(canvas, 8, this.tmp, Config.corner * this.tmp.width(), Config.glassFolders && z2, min, f, i, z, false);
            drawFolderContent(canvas);
            drawLabel(canvas, this.ui.context.getString(R.string.preview_folder), this.folder);
            drawGlass(canvas, 9, this.pill, this.pill.height() / 2.0f, Config.glassSearch && z2, Math.min(0.5f, Config.dockLensHeight), Config.dockLens, i, z, true);
            drawPillContent(canvas);
        }
    }

    private float widgetCorner() {
        if (Config.iosWidgetCorners) {
            return Math.min(Math.min(widget.width(), widget.height()) / 2f,
                    WidgetCorners.radius(widget.width(), widget.height(), new int[]{2, 2})
                            * WidgetCorners.CIRCLE);
        }
        return ui.dp(26);
    }

    private void drawGlass(Canvas canvas, int i, RectF rectF, float f, boolean z, float f2, float f3, int i2, boolean z2, boolean z3) {
        int i3;
        int i4;
        int i5;
        int i6;
        int i7;
        if (!z) {
            this.fill.setShader(null);
            Paint paint = this.fill;
            if (z3) {
                i7 = 1501593728;
            } else {
                i7 = z2 ? -1943262162 : 1946157055;
            }
            paint.setColor(i7);
            canvas.drawRoundRect(rectF, f, f, this.fill);
            return;
        }
        if (z3) {
            int max = Math.max(0, Math.min(255, Math.round(Config.searchGray * 0.2f * 255.0f)));
            i3 = max > 0 ? (max << 24) | 9342611 : 0;
            i4 = 0;
        } else {
            if (i2 <= 0 || Settings.tintColor != 0) {
                i3 = 0;
            } else {
                i3 = (z2 ? 1052688 : 16777215) | (Math.min(255, i2) << 24);
            }
            i4 = i2;
        }
        this.samples[i].iosLook = !z3;
        this.samples[i].iosPill = false;
        this.samples[i].lensK = i == 0 ? 1.73f : 0.0f;
        boolean iosWidget = i == 0 && !z3 && Config.iosWidgetCorners;
        this.samples[i].cornerN = iosWidget ? WidgetCorners.N : (i == 0 || z3) ? 0.0f : 2.61f;
        this.samples[i].cornerK = iosWidget ? 1f / WidgetCorners.CIRCLE : (i == 0 || z3) ? 1.0f : 1.238f;
        this.samples[i].lift = 0.0f;
        this.samples[i].gain = 1.0f;
        int i8 = Settings.tintColor;
        if (!z3 && !z2 && (i8 == 0 || !coloured(i8))) {
            float iosVeil = LiquidGlass.iosVeil(i == 0 ? 0.14f : 0.122f, i2);
            this.samples[i].gain = 1.0f - iosVeil;
            this.samples[i].lift = iosVeil;
            i5 = 0;
            i6 = 0;
        } else if (z3 && (i8 == 0 || !coloured(i8))) {
            // 9.36: as the Home screen's pill (SearchGlass): the dock platter's glass in
            // iOS's continuous capsule, whatever the glass opacity.
            float milk = Math.max(0f, Math.min(1f, Config.dockMilk * (z2 ? 1f : 0.45f)));
            this.samples[i].iosLook = true;
            this.samples[i].iosPill = false;
            this.samples[i].cornerN = LiquidGlass.IOS_PILL_CORNER_N;
            this.samples[i].cornerK = 1.0f;
            this.samples[i].gain = Config.dockTrayGain * (1f - milk);
            this.samples[i].lift = milk;
            this.samples[i].lensK = LiquidGlass.IOS_LENS_K;
            i5 = i4;
            i6 = 0;
        } else if (z3 || !IconBlur.isWhiteVeil(i3)) {
            i5 = i4;
            i6 = i3;
        } else {
            this.samples[i].lift = (0.5f * i2) / 255.0f;
            i5 = 0;
            i6 = 0;
        }
        Bitmap copyFor = copyFor(rectF);
        if (Settings.style == 0 && copyFor != null && Build.VERSION.SDK_INT >= 33 && canvas.isHardwareAccelerated()) {
            try {
                this.copyToView.setScale(this.source.getWidth() / (float) copyFor.getWidth(), this.source.getHeight() / (float) copyFor.getHeight());
                this.copyToView.postConcat(this.srcToView);
                this.samples[i].draw(canvas, copyFor, this.copyToView, rectF, f, f2, f3, i6, this.ui.density, z2);
                if (z3 || i6 != 0) {
                    return;
                }
                drawTint(canvas, rectF, f, i5, z2);
                return;
            } catch (Throwable th) {
                XLog.e("preview glass", th);
            }
        }
        if (this.blurCopy != null && Settings.style == 1) {
            copyFor = this.blurCopy;
        }
        if (copyFor != null) {
            BitmapShader bitmapShader = new BitmapShader(copyFor, Shader.TileMode.CLAMP, Shader.TileMode.CLAMP);
            Matrix matrix = new Matrix();
            matrix.setScale(this.source.getWidth() / (float) copyFor.getWidth(), this.source.getHeight() / (float) copyFor.getHeight());
            matrix.postConcat(this.srcToView);
            bitmapShader.setLocalMatrix(matrix);
            this.fill.setShader(bitmapShader);
            canvas.drawRoundRect(rectF, f, f, this.fill);
            this.fill.setShader(null);
        }
        if (z3) {
            if (i6 != 0) {
                this.fill.setColor(i6);
                canvas.drawRoundRect(rectF, f, f, this.fill);
                return;
            }
            return;
        }
        drawTint(canvas, rectF, f, i5, z2);
    }

    private void drawTint(Canvas canvas, RectF rectF, float f, int i, boolean z) {
        int i2 = 16777215;
        if (i > 0) {
            int i3 = Settings.tintColor;
            if (i3 != 0 && coloured(i3)) {
                this.colour.setColor((16777215 & i3) | (Math.min(255, i * 3) << 24));
                canvas.drawRoundRect(rectF, f, f, this.colour);
                return;
            }
            int i4 = i3 & 16777215;
            if (i3 == 0) {
                if (z) {
                    i2 = 1052688;
                }
            } else {
                this.hue.setColor((Math.min(255, i * 2) << 24) | i4);
                canvas.drawRoundRect(rectF, f, f, this.hue);
                i2 = i4;
            }
            this.fill.setShader(null);
            this.fill.setColor(i2 | (Math.min(255, i) << 24));
            canvas.drawRoundRect(rectF, f, f, this.fill);
        }
    }

    private static boolean coloured(int i) {
        int i2 = (i >> 16) & 255;
        int i3 = (i >> 8) & 255;
        int i4 = i & 255;
        int max = Math.max(i2, Math.max(i3, i4));
        int min = Math.min(i2, Math.min(i3, i4));
        float f = (max + min) / 510.0f;
        float f2 = (max - min) / 255.0f;
        return f2 > 0.0f && f2 / (1.0f - Math.abs((f * 2.0f) - 1.0f)) >= 0.12f;
    }

    private void drawIcon(Canvas c, int i, RectF r) {
        if (i >= appIcons.size()) return;
        drawAppGlyph(c, appIcons.get(i), r);
    }

    private void drawAppGlyph(Canvas c, Drawable d, RectF r) {
        if (d instanceof AdaptiveIconDrawable) {
            Drawable fg = ((AdaptiveIconDrawable) d).getForeground();
            if (fg != null) {
                // The layer is 108 units with the icon's 72 in the middle.
                float grow = r.width() * 0.25f;
                fg.setBounds(Math.round(r.left - grow), Math.round(r.top - grow),
                        Math.round(r.right + grow), Math.round(r.bottom + grow));
                c.save();
                c.clipRect(r);
                fg.draw(c);
                c.restore();
                return;
            }
        }
        float in = r.width() * 0.14f;
        d.setBounds(Math.round(r.left + in), Math.round(r.top + in), Math.round(r.right - in),
                Math.round(r.bottom - in));
        d.draw(c);
    }

    private void drawLabel(Canvas c, String text, RectF icon) {
        if (text == null) return;
        float max = icon.width() + ui.dp(18);
        String s = text;
        if (label.measureText(s) > max) {
            int n = label.breakText(s, true, max - label.measureText("…"), null);
            s = s.substring(0, Math.max(0, n)) + "…";
        }
        c.drawText(s, icon.centerX(), icon.bottom + labelGap - label.ascent(), label);
    }

    private void drawFolderContent(Canvas c) {
        iconRegion(folder, tmp);
        float g = tmp.width() * 0.3f;
        float gap = tmp.width() * 0.07f;
        float x0 = tmp.centerX() - gap / 2f - g;
        float y0 = tmp.centerY() - gap / 2f - g;
        for (int i = 0; i < FOLDER_ICONS; i++) {
            float x = x0 + (i % 2) * (g + gap);
            float y = y0 + (i / 2) * (g + gap);
            RectF r = new RectF(x, y, x + g, y + g);
            int idx = ICONS + i;
            if (idx < appIcons.size()) {
                Drawable d = appIcons.get(idx);
                float in = -g * 0.04f;
                d.setBounds(Math.round(r.left + in), Math.round(r.top + in),
                        Math.round(r.right - in), Math.round(r.bottom - in));
                c.save();
                path.reset();
                path.addRoundRect(r, g * 0.24f, g * 0.24f, Path.Direction.CW);
                c.clipPath(path);
                d.draw(c);
                c.restore();
            } else {
                fill.setColor(0x80FFFFFF);
                c.drawRoundRect(r, g * 0.24f, g * 0.24f, fill);
            }
        }
    }

    private void drawWidgetContent(Canvas c) {
        boolean glass = Config.glassWidgets && Settings.style == Settings.STYLE_LIQUID;
        int color = glass ? 0xFFFFFFFF : ui.label;
        int soft = Ui.alpha(color, 0.75f);
        float x = widget.left + widget.width() * 0.12f;
        float y = widget.top + widget.height() * 0.12f;
        big.setShadowLayer(glass ? ui.dp(2f) : 0f, 0f, ui.dp(0.5f), 0x40000000);
        big.setTypeface(ui.semibold);
        big.setTextSize(ui.sp(13f));
        big.setColor(soft);
        String day = ui.context.getString(R.string.preview_widget_place);
        c.drawText(day, x, y - big.ascent(), big);
        y += big.getFontSpacing();
        big.setTypeface(ui.regular);
        big.setTextSize(widget.height() * 0.3f);
        big.setColor(color);
        c.drawText("21°", x - big.getTextSize() * 0.04f, y - big.ascent() * 0.92f, big);
        // A sun.
        fill.setShader(null);
        fill.setColor(0xFFFFD60A);
        float sr = widget.width() * 0.07f;
        float sx = widget.left + widget.width() * 0.17f;
        float sy = widget.bottom - widget.height() * 0.3f;
        c.drawCircle(sx, sy, sr, fill);
        big.setTypeface(ui.semibold);
        big.setTextSize(ui.sp(12f));
        big.setColor(soft);
        float ly = widget.bottom - widget.height() * 0.1f;
        c.drawText(ui.context.getString(R.string.preview_widget_sunny), x, ly, big);
    }

    private void drawPillContent(Canvas c) {
        int color = 0xFFFFFFFF;
        String s = ui.context.getString(R.string.preview_search);
        big.setTypeface(ui.semibold);
        if (PillLook.on()) {
            big.clearShadowLayer();
            android.graphics.Typeface own = PillLook.previewFace(ui.context);
            if (own != null) big.setTypeface(own);
            PillLook.drawContent(c, big, s, pill.left, pill.top, pill.width(), pill.height(),
                    1f, PillLook.inkAlpha());
            return;
        }
        big.setTextSize(ui.sp(15f));
        big.setColor(color);
        big.setShadowLayer(ui.dp(2f), 0f, ui.dp(0.5f), 0x33000000);
        float glass = ui.dp(15);
        float gap = ui.dp(6);
        float tw = big.measureText(s);
        float x = pill.centerX() - (glass + gap + tw) / 2f;
        float cy = pill.centerY();
        Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        p.setStyle(Paint.Style.STROKE);
        p.setStrokeWidth(ui.dp(2f));
        p.setStrokeCap(Paint.Cap.ROUND);
        p.setColor(color);
        float r = glass * 0.34f;
        float gx = x + r + ui.dp(1);
        float gy = cy - ui.dp(1.5f);
        c.drawCircle(gx, gy, r, p);
        c.drawLine(gx + r * 0.72f, gy + r * 0.72f, gx + r * 1.55f, gy + r * 1.55f, p);
        Paint.FontMetrics fm = big.getFontMetrics();
        c.drawText(s, x + glass + gap, cy - (fm.ascent + fm.descent) / 2f, big);
    }
}
