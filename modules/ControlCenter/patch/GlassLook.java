/*
 * OneGlass — proprietary. Copyright (c) 2026 OneGlass. All rights reserved.
 * Licensed, not sold; see the LICENSE at the repository root. No reverse
 * engineering, derivative works or redistribution, including ports or
 * adaptations to other vendor firmwares such as Transsion HiOS / XOS / itel OS.
 */
package dev.flexy.controlcenter;

import android.app.Activity;
import android.content.SharedPreferences;
import android.widget.LinearLayout;

/**
 * Added by a local patch: iOS 27's Liquid Glass controls (after github.com/seunghan91/ios27-design-system,
 * docs/whats-new-in-ios27.md and packages/tokens/src/materials.json).
 *
 * - "Прозрачность стекла": iOS 27's transparency slider, ultra clear (100) ... fully tinted (0), 50 = the module's
 *   own look. The repo's presets: opacity x 1.6 / 1.325 / 1.05 / 0.775 / 0.5 and blur x 0.5 / 0.75 / 1 / 1.15 / 1.3 at
 *   0 / .25 / .5 / .75 / 1, normalized here to 1 at 50. In the dark control center "tinted" lays the look's solid
 *   (dark) colour under the white veil; "clear" thins the veil and darkens the backdrop less.
 * - "Кромка iOS 27": the darkened edge (the module's dark outer ring drawn all around, not only on the unlit sides,
 *   and a little wider) and the brighter specular rim.
 *
 * Prefs glass_clarity (0..100, default 50) and glass_edge27 (default 1) travel to System UI in the settings
 * provider's ios_motion column: bit 4 = edge, bits 8..15 = clarity + 1 (packWith / unpack).
 * Glass.draw / drawMerged / groupAdd pass their Look through adjust(); SystemBlur's and Backdrop's blur radii
 * through blur().
 */
final class GlassLook {
    static volatile float clarity = 0.5f;
    static volatile boolean edge27 = true;

    private static final int TINT_SOLID = 0xff48484a;
    private static boolean prefsRead;

    // 3.26: 128 (a group keeps its look until it is drawn; 32 could be reused under it in a busy frame).
    private static final Glass.Look[] POOL = new Glass.Look[128];
    private static int next;

    private GlassLook() {
    }

    // ---- transport ----

    static int pack(SharedPreferences p) {
        int c = Math.max(0, Math.min(100, p.getInt("glass_clarity", 50)));
        boolean e = p.getInt("glass_edge27", 1) != 0;
        return (e ? 4 : 0) | ((c + 1) << 8);
    }

    /** SettingsProvider.query: the ios_motion column's value (0/1) with the glass bits added. */
    static int packWith(android.content.Context ctx, int iosMotion) {
        try {
            android.content.SharedPreferences p = ctx.getSharedPreferences("controlcenter", 0);
            // 2.97: bit 2 = "Старые анимации" (Motion.legacy)
            return (iosMotion != 0 ? 1 : 0) | (p.getInt("legacy_motion", 0) != 0 ? 2 : 0) | pack(p);
        } catch (Throwable th) {
            return iosMotion;
        }
    }

    /** Symbols.query in System UI: takes the glass bits out of the raw column, returns the module's own value. */
    static int unpack(int raw) {
        Motion.legacy = (raw & 2) != 0;
        int c = (raw >> 8) & 0xff;
        if (c == 0) {
            // an old settings app (no bits): defaults
            clarity = 0.5f;
            edge27 = true;
        } else {
            clarity = Math.min(100, c - 1) / 100.0f;
            edge27 = (raw & 4) != 0;
        }
        return raw & 1;
    }

    // ---- scales ----

    /** The repo's blur presets (piecewise linear), 1 at the default. */
    static float blurScale() {
        float t = clarity;
        return t <= 0.5f ? 0.5f + t : 1.0f + 0.6f * (t - 0.5f);
    }

    static float blur(float px) {
        return px > 0.0f ? px * blurScale() : px;
    }

    private static int alpha(int c) {
        return c >>> 24;
    }

    /** One colour for "solid (alpha s) under white veil (alpha a)" as the shader composites mix(col, rgb, a). */
    private static int over(int veil, int solid, float s) {
        float a = alpha(veil) / 255.0f;
        float all = 1.0f - (1.0f - s) * (1.0f - a);
        if (all <= 0.0f) {
            return veil;
        }
        int out = Math.round(all * 255.0f) << 24;
        for (int sh = 0; sh <= 16; sh += 8) {
            float v = ((veil >> sh) & 255) / 255.0f;
            float d = ((solid >> sh) & 255) / 255.0f;
            float ch = (d * s * (1.0f - a) + v * a) / all;
            out |= Math.max(0, Math.min(255, Math.round(ch * 255.0f))) << sh;
        }
        return out;
    }

    private static int thin(int c, float k) {
        if (c == 0) {
            return 0;
        }
        int a = Math.max(0, Math.min(255, Math.round(alpha(c) * k)));
        return (a << 24) | (c & 0xffffff);
    }

    /** The look to draw: a pooled copy with the settings applied, or the look itself at the defaults. */
    static Glass.Look adjust(Glass.Look look) {
        if (look == null) {
            return null;
        }
        float t = clarity;
        boolean edge = edge27;
        boolean glass = look.tint == 0 && alpha(look.surface) < 0x80;
        boolean clarityOn = glass && Math.abs(t - 0.5f) > 0.004f;
        boolean edgeOn = edge && look.ringAlpha > 0.0f;
        if (!clarityOn && !edgeOn) {
            return look;
        }
        for (Glass.Look l : POOL) {
            if (l == look) {
                return look; // already adjusted
            }
        }
        Glass.Look out = POOL[next];
        if (out == null) {
            out = new Glass.Look();
            POOL[next] = out;
        }
        next = (next + 1) % POOL.length;
        out.set(look);
        if (clarityOn) {
            if (t < 0.5f) {
                // tinted: an opaque grey module (iOS dark systemGray3 #48484A, up to 85 %) under a denser veil
                float v = (0.5f - t) / 0.5f;
                out.surface = over(thin(look.surface, 1.0f + 0.6f * v), TINT_SOLID, 0.85f * v);
                if (look.veil != 0) {
                    out.veil = over(thin(look.veil, 1.0f + 0.6f * v), TINT_SOLID, 0.85f * v);
                }
            } else {
                // clear: the veil down to 15 %, the backdrop less darkened, less of the dim erased under the tile
                float u = (t - 0.5f) / 0.5f;
                float k = 1.0f - 0.85f * u;
                out.surface = thin(look.surface, k);
                out.veil = thin(look.veil, k);
                out.gain = look.gain + (1.0f - look.gain) * 0.5f * u;
                out.erase = look.erase * (1.0f - 0.7f * u);
            }
        }
        if (edgeOn) {
            out.ringFade = look.ringFade * 0.4f;
            out.ringWidth = Math.max(look.ringWidth, 0.9f);
            out.rimAlpha = Math.min(1.0f, look.rimAlpha * 1.3f);
        }
        return out;
    }

    // ---- settings app ----

    /** CcPreview.drawGlass (settings app): the preview's glass veil follows the slider. */
    static int preview(int surface) {
        try {
            if (!prefsRead) {
                prefsRead = true;
                android.app.Application app = (android.app.Application) Class.forName("android.app.ActivityThread")
                    .getMethod("currentApplication").invoke(null);
                if (app != null) {
                    SharedPreferences p = app.getSharedPreferences("controlcenter", 0);
                    clarity = Math.max(0, Math.min(100, p.getInt("glass_clarity", 50))) / 100.0f;
                }
            }
            float t = clarity;
            if (Math.abs(t - 0.5f) <= 0.004f) {
                return surface;
            }
            if (t < 0.5f) {
                float v = (0.5f - t) / 0.5f;
                return over(thin(surface, 1.0f + 0.6f * v), TINT_SOLID, 0.85f * v);
            }
            return thin(surface, 1.0f - 0.85f * (t - 0.5f) / 0.5f);
        } catch (Throwable th) {
            return surface;
        }
    }

    /** SettingsProvider.update: `content update --uri content://dev.flexy.controlcenter.settings --bind glass_clarity:i:0`. */
    static boolean update(android.content.Context ctx, android.content.ContentValues values) {
        if (values == null || !(values.containsKey("glass_clarity") || values.containsKey("glass_edge27"))) {
            return false;
        }
        SharedPreferences.Editor e = ctx.getSharedPreferences("controlcenter", 0).edit();
        if (values.containsKey("glass_clarity")) {
            e.putInt("glass_clarity", Math.max(0, Math.min(100, values.getAsInteger("glass_clarity"))));
        }
        if (values.containsKey("glass_edge27")) {
            e.putInt("glass_edge27", values.getAsInteger("glass_edge27") != 0 ? 1 : 0);
        }
        e.commit();
        ctx.getContentResolver().notifyChange(android.net.Uri.parse("content://dev.flexy.controlcenter.settings"), null);
        return true;
    }

    /** SettingsActivity.buildBackdrop: a "Liquid Glass (iOS 27)" section under the backdrop choices. */
    static void addRows(final Activity activity, Object unusedCard, LinearLayout parent) {
        try {
            final SharedPreferences prefs = activity.getSharedPreferences("controlcenter", 0);
            Object rows = field(activity, "rows");
            Object ui = field(rows, "ui");
            Object section = call(rows, "section", 3, parent, "LIQUID GLASS (iOS 27)",
                Lang.t("Как ползунок «Прозрачность» в iOS 27: влево — плотнее и темнее (тонированное), вправо — "
                    + "прозрачнее, плитки почти растворяются в фоне. 50 % — как было. Кромка iOS 27: тёмный контур вокруг плиток "
                    + "и ярче блик на краю.",
                    "Like iOS 27's transparency slider: left is denser and darker (tinted), right is clearer. 50 % is "
                    + "the previous look. iOS 27 edge: a dark outline around the tiles and a brighter rim."));
            Object card = section.getClass().getDeclaredField("card").get(section);
            int value = Math.max(0, Math.min(100, prefs.getInt("glass_clarity", 50)));
            java.lang.reflect.Constructor<?> ctor = null;
            for (java.lang.reflect.Constructor<?> c : GlassSlider.class.getDeclaredConstructors()) {
                if (c.getParameterTypes().length == 4) {
                    ctor = c;
                }
            }
            ctor.setAccessible(true);
            GlassSlider slider = (GlassSlider) ctor.newInstance(ui, 0, 100, value);
            slider.setContentDescription(Lang.t("Прозрачность стекла", "Glass transparency"));
            Object cell = call(rows, "sliderCell", 3, card, Lang.t("Прозрачность стекла", "Glass transparency"), slider);
            final android.widget.TextView label = cell == null ? null
                : (android.widget.TextView) cell.getClass().getDeclaredField("value").get(cell);
            if (label != null) {
                label.setText(text(value));
            }
            slider.setListener(new GlassSlider.Listener() {
                @Override
                public void onChanged(int v, boolean done) {
                    if (label != null) {
                        label.setText(text(v));
                    }
                    if (done) {
                        clarity = v / 100.0f;
                        prefsRead = true;
                        prefs.edit().putInt("glass_clarity", v).commit();
                        notifyChange(activity);
                    }
                }
            });
            call(rows, "toggleRow", 5, card, Lang.t("Кромка iOS 27", "iOS 27 edge"),
                Lang.t("Тёмный контур вокруг стекла и ярче блик", "Dark outline around the glass, brighter rim"),
                prefs.getInt("glass_edge27", 1) != 0, new GlassToggle.Listener() {
                    @Override
                    public void onChanged(boolean on) {
                        prefs.edit().putInt("glass_edge27", on ? 1 : 0).commit();
                        notifyChange(activity);
                    }
                });
        } catch (Throwable th) {
            XLog.e("glass rows", th);
        }
    }

    private static String text(int v) {
        if (v <= 2) {
            return Lang.t("Тонированное", "Tinted");
        }
        if (v >= 98) {
            return Lang.t("Прозрачное", "Clear");
        }
        return v + " %";
    }

    private static void notifyChange(Activity a) {
        try {
            a.getContentResolver().notifyChange(android.net.Uri.parse("content://dev.flexy.controlcenter.settings"), null);
        } catch (Throwable th) {
            XLog.e("glass notify", th);
        }
    }

    private static Object call(Object o, String name, int n, Object... args) throws Exception {
        for (java.lang.reflect.Method m : o.getClass().getDeclaredMethods()) {
            if (m.getName().equals(name) && m.getParameterTypes().length == n) {
                m.setAccessible(true);
                return m.invoke(o, args);
            }
        }
        throw new NoSuchMethodException(name);
    }

    private static Object field(Object o, String name) throws Exception {
        java.lang.reflect.Field f = o.getClass().getDeclaredField(name);
        f.setAccessible(true);
        return f.get(o);
    }
}