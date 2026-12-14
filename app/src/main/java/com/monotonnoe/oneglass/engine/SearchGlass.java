package com.monotonnoe.oneglass.engine;

import android.content.res.Resources;
import android.graphics.PixelFormat;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Outline;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import com.monotonnoe.oneglass.engine.LiquidGlass;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Locale;
import java.util.Map;
import java.util.WeakHashMap;

final class SearchGlass extends Drawable implements Drawable.Callback {
    static final int GRAY = 9342611;
    static final float HOME_PILL_GRAY = 0.2f;
    static final float HOME_PILL_LENS_AMOUNT = 0.24f;
    static final float HOME_PILL_LENS_HEIGHT = 0.26f;
    static final float HOME_PILL_RIM = 0.5f;
    private static final float MIN_ASPECT = 2.5f;
    private static final float MIN_ROUNDNESS = 0.3f;
    private final SearchGlass child;
    private boolean delegated;
    private boolean drawnActive;
    private final Drawable original;
    private boolean parentInstalled;
    private Path pillPath;
    private boolean showing;
    private final WeakReference<View> viewRef;
    private static final Map<SearchGlass, Boolean> ALL = new WeakHashMap();
    private static final Map<Class<?>, Boolean> FINDER = new HashMap();
    private static final ArrayList<SearchGlass> SYNC_LIST = new ArrayList<>();
    private final LiquidGlass.Glass glass = new LiquidGlass.Glass();
    private final Outline outline = new Outline();
    private final RectF rect = new RectF();
    private final Paint gray = new Paint(1);
    private final RectF pillPathRect = new RectF();
    private float pillPathCorner = -1.0f;
    private int drawableAlpha = 255;

    private SearchGlass(View view, Drawable original, SearchGlass child) {
        this.viewRef = new WeakReference<>(view);
        this.original = original;
        this.child = child;
        original.setCallback(this);
        ALL.put(this, Boolean.TRUE);
    }

    static Drawable wrap(View view, Drawable background) {
        if (background == null || background instanceof SearchGlass) return background;
        if (!isSearchBar(view)) return background;
        PillLook.install(view);
        // The bar's previous wrapper, if any, is done with: out of the synced set at once.
        Drawable old = view.getBackground();
        if (old instanceof SearchGlass) ALL.remove(old);
        return new SearchGlass(view, background, null);
    }

    private static boolean isSearchBar(View view) {
        if (view.getClass().getName().toLowerCase(Locale.ROOT).contains("search")) return true;
        int id = view.getId();
        if (id == View.NO_ID) return false;
        try {
            Resources r = view.getResources();
            return r.getResourceEntryName(id).toLowerCase(Locale.ROOT).contains("search");
        } catch (Throwable t) {
            return false;
        }
    }

    private static boolean active(View v) {
        if (v.hasFocus() || v.isPressed() || v.isActivated()) return true;
        for (ViewParent p = v.getParent(); p instanceof View; p = p.getParent()) {
            if (isFinder(p.getClass())) return true;
        }
        return false;
    }

    private static boolean isFinder(Class<?> c) {
        Boolean b = FINDER.get(c);
        if (b == null) {
            b = c.getName().toLowerCase(Locale.ROOT).contains("finder");
            FINDER.put(c, b);
        }
        return b;
    }

    private static boolean enabled(Canvas canvas) {
        return Config.glassSearch && Settings.style == Settings.STYLE_LIQUID
                && LiquidGlass.available() && canvas.isHardwareAccelerated();
    }

    private float pillCorner(Rect b) {
        // Search Pill's capsule is one whatever its width (its settings make it narrower).
        View v = pill();
        boolean homePill = v != null && v.getClass().getName().startsWith("dev.flexy.searchpill.");
        if (b.height() <= 0 || (!homePill && b.width() < b.height() * MIN_ASPECT)) return -1f;
        original.getOutline(outline);
        float corner = Math.min(b.height() / 2f, outline.getRadius());
        return corner >= b.height() * MIN_ROUNDNESS ? corner : -1f;
    }

    private View pill() {
        return child != null ? child.viewRef.get() : viewRef.get();
    }

    static void invalidateAll() {
        ArrayList<SearchGlass> list = new ArrayList<>(ALL.keySet());
        for (SearchGlass g : list) {
            View v = g.viewRef.get();
            if (v != null) v.invalidate();
        }
    }

    static void sync() {
        if (ALL.isEmpty()) return;
        // Reused every frame: the pre-draw pass allocates nothing.
        ArrayList<SearchGlass> list = SYNC_LIST;
        list.clear();
        list.addAll(ALL.keySet());
        for (SearchGlass g : list) {
            View v = g.viewRef.get();
            View pill = g.pill();
            if (v == null || pill == null || !v.isAttachedToWindow()) continue;
            // A wrapper the bar no longer draws (its background was set again; the old one
            // stays here until collected) or a bar under a hidden parent never draws, so its
            // drawnActive never catches up: asking for a frame would ask for one on every
            // pass, a redraw loop at the display's rate until the next collection.
            if (v.getBackground() != g || !v.isShown()) continue;
            // Only a change of search state needs a redraw. Comparing with whether the glass
            // showed redrew, every frame, a bar that could not have glass (not a pill,
            // delegated to its parent), and kept the launcher drawing frames at rest.
            if (g.drawnActive != active(pill)) v.invalidate();
        }
        list.clear();
    }

    @Override // android.graphics.drawable.Drawable
    public void draw(Canvas canvas) {
        if (child != null) {
            forChild(canvas);
            return;
        }
        View v = viewRef.get();
        boolean act = v != null && active(v);
        drawnActive = act;
        float corner = pillCorner(getBounds());
        if (v == null || corner < 0f || !enabled(canvas) || act) {
            showing = false;
            original.draw(canvas);
            return;
        }
        if (!(v instanceof ViewGroup) || ((ViewGroup) v).getChildCount() == 0) {
            // A pill layer over the bar's text: the parent draws the glass under both.
            installParent(v);
            showing = delegated;
            if (!delegated) original.draw(canvas);
            return;
        }
        rect.set(getBounds());
        showing = drawGlass(canvas, v, v, rect, corner, 1f);
        if (!showing) original.draw(canvas);
    }

    private void forChild(Canvas canvas) {
        original.draw(canvas);
        View parent = viewRef.get();
        View pill = child.viewRef.get();
        boolean was = child.delegated;
        child.delegated = false;
        boolean act = pill != null && active(pill);
        drawnActive = act;
        if (parent != null && pill != null && pill.getVisibility() == View.VISIBLE
                && pill.getParent() == parent && enabled(canvas) && !act) {
            float corner = child.pillCorner(child.getBounds());
            if (corner >= 0f) {
                float left = pill.getLeft() + pill.getTranslationX();
                float top = pill.getTop() + pill.getTranslationY();
                rect.set(left, top, left + pill.getWidth(), top + pill.getHeight());
                child.delegated = drawGlass(canvas, parent, pill, rect, corner, pill.getAlpha());
            }
        }
        showing = child.delegated;
        if (pill != null && was != child.delegated) pill.invalidate();
    }

    private boolean drawGlass(Canvas canvas, View view, View view2, RectF rectF, float f, float f2) {
        int i;
        boolean startsWith = view2.getClass().getName().startsWith("dev.flexy.searchpill.");
        this.glass.saturation = startsWith ? -1.0f : Config.searchSaturation;
        this.glass.lensHeight = startsWith ? HOME_PILL_LENS_HEIGHT : -1.0f;
        this.glass.lensAmount = startsWith ? HOME_PILL_LENS_AMOUNT : Config.searchLens;
        this.glass.zoom = 1.0f;
        this.glass.rimScale = startsWith ? HOME_PILL_RIM : 1.0f;
        float f3 = startsWith ? Config.glassBlur : Config.searchBlur;
        int max = Math.max(0, Math.min(255, Math.round((startsWith ? Config.searchGray * HOME_PILL_GRAY : Config.searchGray) * f2 * this.drawableAlpha)));
        this.glass.faceGain = 1.0f;
        this.glass.faceOffset = 0.0f;
        this.glass.iosLook = false;
        this.glass.iosPill = false;
        this.glass.adaptive = true;
        this.glass.wideShare = 0.0f;
        this.glass.lensK = 1.73f;
        this.glass.milk = Float.NaN;
        if (startsWith && IconBlur.iosUncoloured()) {
            // The pill whatever the glass opacity. 9.28, again in 9.35 with the true outline:
            // fitted to iOS 26's own pill on the user's 1080 px reference (see
            // LiquidGlass.iosPillLook): the wallpaper barely blurred (a gaussian of 0.97 px: its
            // grain and the line through it show sharp), saturated x 1.21, then x 0.930 + 0.019
            // (a little milk, none of the colour under it laid over); a narrow strong lens:
            // 12.5 px in from the edge (0.170 of the height), pulling up to 27.3 px (0.371), the
            // circle map's exponent 1.70. At the default settings; each follows its own
            // setting from there.
            this.glass.faceGain = 0.9299f;
            this.glass.faceOffset = 0.0186f;
            this.glass.wideShare = 0f;
            this.glass.saturation = (1.2074f / 1.5f) * Config.glassSaturation;
            this.glass.lensHeight = Math.min(HOME_PILL_RIM, (0.1697f * Config.lensHeight) / 0.22f);
            this.glass.lensAmount = (0.3709f * Config.lensAmount) / 0.4f;
            this.glass.lensK = 1.70f;
            this.glass.iosLook = true;
            this.glass.iosPill = true;
            this.glass.adaptive = false;
            // 9.35: no milky layer from the Home screen glass's setting: the pill has its own.
            this.glass.milk = 0f;
            f3 = LiquidGlass.iosBlur(0.004413f, Math.min(rectF.width(), rectF.height()), 1.0f);
            i = 0;
        } else {
            i = max;
        }
        this.glass.tint = i > 0 ? (i << 24) | GRAY : 0;
        if (startsWith && !this.glass.iosPill && Build.VERSION.SDK_INT >= 33) {
            if (this.pillPath == null || this.pillPathCorner != f || !this.pillPathRect.equals(rectF)) {
                this.pillPath = ContinuousCorners.path(new Path(), rectF, f);
                this.pillPathRect.set(rectF);
                this.pillPathCorner = f;
            }
            this.glass.shape = this.pillPath;
        } else {
            this.glass.shape = null;
        }
        try {
            if (this.glass.draw(canvas, view, rectF, f, f2, f3)) {
                CellGlass.watch(view2, view, this.glass);
                if (i > 0 && !this.glass.tintDrawn) {
                    this.gray.setColor((i << 24) | GRAY);
                    if (this.glass.shape != null) {
                        canvas.drawPath(this.glass.shape, this.gray);
                    } else {
                        canvas.drawRoundRect(rectF, f, f, this.gray);
                    }
                }
                return true;
            }
        } catch (Throwable th) {
            XLog.e("search glass", th);
        }
        return false;
    }

    private void installParent(View v) {
        if (parentInstalled) return;
        parentInstalled = true;
        v.post(() -> {
            ViewParent p = v.getParent();
            if (!(p instanceof ViewGroup)) return;
            ViewGroup parent = (ViewGroup) p;
            Drawable bg = parent.getBackground();
            if (bg instanceof SearchGlass) {
                // Already drawing glass for a pill layer, or just wrapped as a (non-pill)
                // search container itself: keep its original background under the glass.
                if (((SearchGlass) bg).child != null) return;
                bg = ((SearchGlass) bg).original;
            }
            parent.setBackground(new SearchGlass(parent,
                    bg != null ? bg : new ColorDrawable(0), this));
        });
    }

    @Override // android.graphics.drawable.Drawable
    protected void onBoundsChange(Rect bounds) {
        original.setBounds(bounds);
    }

    @Override // android.graphics.drawable.Drawable
    public boolean isStateful() {
        return original.isStateful();
    }

    @Override // android.graphics.drawable.Drawable
    protected boolean onStateChange(int[] state) {
        return original.setState(state);
    }

    @Override // android.graphics.drawable.Drawable
    public boolean getPadding(Rect padding) {
        return original.getPadding(padding);
    }

    @Override // android.graphics.drawable.Drawable
    public void getOutline(Outline o) {
        original.getOutline(o);
    }

    @Override // android.graphics.drawable.Drawable
    public int getIntrinsicWidth() {
        return original.getIntrinsicWidth();
    }

    @Override // android.graphics.drawable.Drawable
    public int getIntrinsicHeight() {
        return original.getIntrinsicHeight();
    }

    @Override // android.graphics.drawable.Drawable
    public void setAlpha(int alpha) {
        original.setAlpha(alpha);
        drawableAlpha = alpha;
    }

    @Override // android.graphics.drawable.Drawable
    public void setColorFilter(ColorFilter colorFilter) {
        original.setColorFilter(colorFilter);
    }

    @Override // android.graphics.drawable.Drawable
    public int getOpacity() {
        return PixelFormat.TRANSLUCENT;
    }

    @Override // android.graphics.drawable.Drawable.Callback
    public void invalidateDrawable(Drawable who) {
        invalidateSelf();
    }

    @Override // android.graphics.drawable.Drawable.Callback
    public void scheduleDrawable(Drawable who, Runnable what, long when) {
        scheduleSelf(what, when);
    }

    @Override // android.graphics.drawable.Drawable.Callback
    public void unscheduleDrawable(Drawable who, Runnable what) {
        unscheduleSelf(what);
    }
}
