package dev.flexy.controlcenter;

import android.content.Context;
import android.content.res.AssetManager;
import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.RecordingCanvas;
import android.graphics.RectF;
import android.graphics.RenderNode;
import android.os.Bundle;
import android.util.Base64;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewGroupOverlay;
import android.view.ViewParent;
import android.widget.FrameLayout;

import com.owegv.glass.gpu.GpuGlass;
import com.owegv.glass.gpu.GpuGlassView;
import com.owegv.glass.gpu.GpuParams;

import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;

/**
 * 3.78: Glass by Owegv GPU SDK (native Vulkan renderer) on the search field of the controls
 * gallery, and nowhere else.
 *
 * The SDK renders into its own TextureView from a backdrop the caller records. The field is
 * drawn inside CCView, so the TextureView sits in the overlay of CCView's parent exactly over
 * the field, and its backdrop is the gallery content node (the list scrolling under the field)
 * on the gallery's own ground colour. The icon and the text of the field, drawn by EditGallery
 * after the capsule, are recorded into a node of their own and replayed by a view in the same
 * overlay above the glass. Parameters: GpuParams.original(), as the SDK owner ships them.
 *
 * Licence: assets/gpu-license.json in the module APK (issued by the SDK owner for the package
 * and the signing certificate), or the GPU licence file picked in the settings. Without it,
 * or after any error, the AGSL path / stock capsule draws as before.
 */
final class OwegvGpu {
    static final String K_LICENSE = "owegv_gpu_license";
    static final String K_STATUS = "owegv_gpu_status";
    static final String K_LOG = "owegv_gpu_log";
    static final String ASSET = "gpu-license.json";
    private static final String MODULE = "dev.flexy.controlcenter";

    private OwegvGpu() {}

    /** True when the text is a GPU SDK licence (payload type "gpu-app"). */
    static boolean isGpuLicense(String json) {
        try {
            org.json.JSONObject o = new org.json.JSONObject(json);
            String p = new String(Base64.decode(o.getString("payload"), 0), StandardCharsets.UTF_8);
            return "gpu-app".equals(new org.json.JSONObject(p).optString("type"));
        } catch (Throwable t) {
            return false;
        }
    }

    /** The licence shipped in the module APK, or null. */
    static String assetLicense(AssetManager am) {
        if (am == null) return null;
        try {
            InputStream in = am.open(ASSET);
            try {
                ByteArrayOutputStream bo = new ByteArrayOutputStream();
                byte[] buf = new byte[8192];
                int n;
                while ((n = in.read(buf)) > 0) bo.write(buf, 0, n);
                String s = new String(bo.toByteArray(), StandardCharsets.UTF_8).trim();
                if (s.startsWith("\uFEFF")) s = s.substring(1);
                return s.length() > 0 ? s : null;
            } finally {
                in.close();
            }
        } catch (Throwable t) {
            return null;
        }
    }

    // ---------------------------------------------------------------- System UI, worker thread

    private static volatile boolean ready;
    private static volatile AssetManager assets;
    private static String loaded;

    /** Owegv.sync on the "owegv" thread: loads the GPU licence, reports the result in out. */
    static void sync(Context host, String prefsLicense, String status, Bundle out) {
        try {
            if (assets == null) {
                assets = host.createPackageContext(MODULE, Context.CONTEXT_IGNORE_SECURITY).getAssets();
            }
        } catch (Throwable t) {
            XLog.e("owegv gpu assets", t);
        }
        String json = assetLicense(assets);
        if (json == null && prefsLicense != null && prefsLicense.trim().length() > 0) json = prefsLicense.trim();
        if (json == null) {
            if (loaded != null) {
                loaded = null;
                ready = false;
                try {
                    GpuGlass.clearLicense();
                } catch (Throwable ignored) {
                }
            }
            return;
        }
        if (json.equals(loaded) && status != null && status.length() > 0) return;
        loaded = json;
        try {
            GpuGlass.initialize(host, json);
            boolean ok = GpuGlass.isReady();
            ready = ok;
            out.putString(K_STATUS, ok ? Owegv.ST_READY : Owegv.ST_ERROR);
            out.putString(K_LOG, ok ? "" : "GpuGlass.isReady() == false");
        } catch (Throwable t) {
            ready = false;
            XLog.e("owegv gpu", t);
            out.putString(K_STATUS, Owegv.ST_ERROR);
            out.putString(K_LOG, Owegv.describe(t));
        }
    }

    // ---------------------------------------------------------------- System UI, UI thread

    private static View host;
    private static ViewGroup parent;
    private static FrameLayout box;
    private static GpuGlassView glass;
    private static Fg fg;
    private static boolean broken, creating, seen, shown, framePosted, recording;
    private static RenderNode content;
    private static int ground;
    private static final RenderNode FG = new RenderNode("owegv-gpu-fg");
    private static RecordingCanvas fgCanvas;
    private static boolean fgPending;
    private static final Matrix CANVAS = new Matrix();
    private static final Matrix VIEW = new Matrix();
    private static final Matrix LAST_VIEW = new Matrix();
    /** Canvas coordinates of the field -> local coordinates of the glass view. */
    private static final Matrix BACK = new Matrix();
    private static final RectF MAP = new RectF();
    private static int bl, bt, bw, bh;
    private static float fx, fy;

    /** EditGallery.drawSearch: the CCView the field is drawn in. */
    static void host(View v) {
        host = v;
    }

    /** CCView.onDraw start. */
    static void frameStart() {
        seen = false;
    }

    /** CCView.onDraw end: a redraw without the search field hides the glass. */
    static void frameEnd(View v) {
        try {
            endFg();
            if (!seen && shown && v == host) show(false);
        } catch (Throwable t) {
            XLog.e("owegv gpu", t);
        }
    }

    /**
     * GalleryGlass.capsule (through OwegvSearch): true when the GPU glass covers the field, so
     * nothing more is drawn for the capsule itself.
     */
    static boolean capsule(GalleryGlass g, Canvas c, RectF r, int groundColor, float alpha) {
        if (broken || !ready || host == null || g.content == null) return false;
        if (r.width() <= 0f || r.height() <= 0f || !c.isHardwareAccelerated()) return false;
        try {
            ViewParent p = host.getParent();
            if (!(p instanceof ViewGroup)) return false;
            if (glass == null || parent != p) {
                create((ViewGroup) p);
                return false;
            }
            Throwable err = glass.getLastError();
            if (err != null) {
                fail(err);
                return false;
            }
            content = g.content;
            ground = groundColor;

            // field in the coordinates of the parent: canvas matrix, then the view's own
            // transform and position
            c.getMatrix(CANVAS);
            BACK.set(CANVAS);
            VIEW.set(host.getMatrix());
            BACK.postConcat(VIEW);
            BACK.postTranslate(host.getLeft(), host.getTop());
            MAP.set(r);
            BACK.mapRect(MAP);
            int l = Math.round(MAP.left), t = Math.round(MAP.top);
            int w = Math.max(1, Math.round(MAP.right) - l), h = Math.max(1, Math.round(MAP.bottom) - t);
            BACK.postTranslate(-l, -t);

            if (l != bl || t != bt || w != bw || h != bh) {
                bl = l;
                bt = t;
                bw = w;
                bh = h;
                box.measure(View.MeasureSpec.makeMeasureSpec(w, View.MeasureSpec.EXACTLY),
                        View.MeasureSpec.makeMeasureSpec(h, View.MeasureSpec.EXACTLY));
                box.layout(l, t, l + w, t + h);
            }
            float a = Math.max(0f, Math.min(1f, alpha));
            if (box.getAlpha() != a) box.setAlpha(a);
            float hx = host.getLeft(), hy = host.getTop();
            if (fx != hx || fy != hy || !VIEW.equals(LAST_VIEW)
                    || fg.getWidth() != parent.getWidth() || fg.getHeight() != parent.getHeight()) {
                fx = hx;
                fy = hy;
                LAST_VIEW.set(VIEW);
                fg.layout(0, 0, parent.getWidth(), parent.getHeight());
                fg.invalidate();
            }
            if (!shown) show(true);
            seen = true;
            fgPending = true;
            frame();
            return true;
        } catch (Throwable t) {
            fail(t);
            return false;
        }
    }

    /** EditGallery.drawSearch after the capsule: the canvas for the icon and the text. */
    static Canvas fg(Canvas c) {
        if (!fgPending) return c;
        fgPending = false;
        try {
            endFg();
            View h = host;
            FG.setPosition(0, 0, Math.max(1, h.getWidth()), Math.max(1, h.getHeight()));
            RecordingCanvas rc = FG.beginRecording();
            recording = true;
            c.getMatrix(CANVAS);
            rc.concat(CANVAS);
            fgCanvas = rc;
            return rc;
        } catch (Throwable t) {
            XLog.e("owegv gpu fg", t);
            endFg();
            return c;
        }
    }

    /** EditGallery.drawSearch return. */
    static void endFg() {
        fgPending = false;
        fgCanvas = null;
        if (recording) {
            recording = false;
            try {
                FG.endRecording();
            } catch (Throwable t) {
                XLog.e("owegv gpu fg", t);
            }
        }
    }

    private static void frame() {
        if (framePosted) return;
        framePosted = true;
        host.post(new Runnable() {
            @Override
            public void run() {
                framePosted = false;
                try {
                    if (glass != null && shown) glass.requestFrame();
                } catch (Throwable t) {
                    fail(t);
                }
            }
        });
    }

    private static void create(final ViewGroup p) {
        if (creating) return;
        creating = true;
        final View h = host;
        h.post(new Runnable() {
            @Override
            public void run() {
                creating = false;
                try {
                    release();
                    AssetManager am = assets;
                    if (am == null) {
                        am = h.getContext().createPackageContext(MODULE, Context.CONTEXT_IGNORE_SECURITY).getAssets();
                        assets = am;
                    }
                    GpuGlassView v = new GpuGlassView(h.getContext(), am);
                    v.setParams(GpuParams.original());
                    v.setBackdropRenderer(new GpuGlassView.BackdropRenderer() {
                        @Override
                        public void draw(Canvas cv) {
                            RenderNode n = content;
                            if (n == null) return;
                            cv.save();
                            cv.concat(BACK);
                            cv.drawColor(ground);
                            cv.drawRenderNode(n);
                            cv.restore();
                        }
                    });
                    FrameLayout b = new FrameLayout(h.getContext());
                    b.addView(v, new FrameLayout.LayoutParams(-1, -1));
                    b.setVisibility(View.INVISIBLE);
                    Fg f = new Fg(h.getContext());
                    f.setVisibility(View.INVISIBLE);
                    ViewGroupOverlay o = p.getOverlay();
                    o.add(b);
                    o.add(f);
                    parent = p;
                    box = b;
                    glass = v;
                    fg = f;
                    bl = bt = bw = bh = -1;
                    fx = fy = Float.NaN;
                    shown = false;
                    h.invalidate();
                } catch (Throwable t) {
                    fail(t);
                }
            }
        });
    }

    private static void show(boolean on) {
        shown = on;
        int vis = on ? View.VISIBLE : View.INVISIBLE;
        if (box != null) box.setVisibility(vis);
        if (fg != null) fg.setVisibility(vis);
    }

    private static void release() {
        try {
            if (glass != null) glass.release();
        } catch (Throwable ignored) {
        }
        try {
            if (parent != null) {
                if (box != null) parent.getOverlay().remove(box);
                if (fg != null) parent.getOverlay().remove(fg);
            }
        } catch (Throwable ignored) {
        }
        glass = null;
        box = null;
        fg = null;
        parent = null;
        shown = false;
    }

    private static void fail(Throwable t) {
        broken = true;
        XLog.e("owegv gpu", t);
        release();
        if (host != null) host.invalidate();
        Bundle out = new Bundle();
        out.putString(K_STATUS, Owegv.ST_ERROR);
        out.putString(K_LOG, Owegv.describe(t));
        Owegv.report(out);
    }

    /** Draws the field's icon and text above the glass, where CCView would have drawn them. */
    private static final class Fg extends View {
        Fg(Context c) {
            super(c);
        }

        @Override
        protected void onDraw(Canvas c) {
            if (!c.isHardwareAccelerated()) return;
            c.save();
            c.translate(fx, fy);
            c.concat(LAST_VIEW);
            c.drawRenderNode(FG);
            c.restore();
        }
    }
}
