/*
 * OneGlass — proprietary. Copyright (c) 2026 OneGlass. All rights reserved.
 * Licensed, not sold; see the LICENSE at the repository root. No reverse
 * engineering, derivative works or redistribution, including ports or
 * adaptations to other vendor firmwares such as Transsion HiOS / XOS / itel OS.
 */
package dev.flexy.controlcenter;

import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RecordingCanvas;
import android.graphics.RectF;
import android.graphics.RenderEffect;
import android.graphics.RenderNode;
import android.graphics.Shader;
import android.os.SystemClock;
import android.view.MotionEvent;
import java.util.ArrayList;
import java.util.List;

/**
 * Added by a local patch (3.44). The compact menus of the Wi-Fi, Quick Share and Bluetooth tiles of the connectivity
 * page, measured frame by frame on the user's iPad recording (iPadOS 26, 2 px per pt, 60 fps). Sizes are iPad points,
 * drawn {@link #K} times larger: the iPad tile is 142 pt, ours 151.85 pt.
 * <ul>
 * <li>look (3.50: remeasured to the pixel on three menus of two recordings): the tile's own glass, corners of 26 pt;
 * rows of 35.5 pt (51 pt with a second line; Quick Share's 37 pt), 14.2 pt text on a baseline 22 pt down the row, the
 * second line 12.5 pt at 52 % 18 pt under it; 8.5 pt above the first row and 7.5 pt under the last; a 16 pt gap around
 * a 1 pt line between the groups; text 20.5 pt in, or 31.75 pt when a row is checked (Quick Share 30.25), the check
 * 8.5 x 8 pt of ink centred 21.5 pt in; a network row has its Wi-Fi glyph at 43.75 pt and its name at 64.25 pt; the
 * menus are 231 (Wi-Fi), 224 (Bluetooth), 215.5 (Quick Share) pt wide or more, the right edge 3 pt past the tile's and
 * the top 2.5 pt above it;</li>
 * <li>opening: the pressed tile squeezes to 0.85 of its size and rounds into a capsule in 0.05 s, then springs out to
 * the menu (17.04 rad/s, damping 0.75, starting at 9.4/s: 4 % past at 0.22 s); on the way the blob hops up by 0.165 of
 * the tile and flattens by 0.18 of it, the corners come back from 0.13 s to 0.28 s, and the content, blurred and
 * stretched with the blob, takes over from the tile's icon and sharpens by 0.23 s;</li>
 * <li>closing: the content blurs and fades in 0.07 s while the menu shrinks back to 0.85 of the tile in 0.18 s, shows
 * the tile's icon, then grows back to the tile in 0.18 s and hands over to it;</li>
 * <li>finger: a pill (white 14 %, 9 pt in from the sides, 5.5 pt shorter than its row) follows the row under the
 * finger with a spring and a tick, fades away off the menu; lifting on a row runs it; above or under the menu the
 * menu leans after the finger by up to 5.5 pt (top) or 4 pt (bottom).</li>
 * </ul>
 * The rows come from the menus' own models (ConnMenus), so the actions and the state are the old menus'.
 * 3.50: on the expanded page the menu goes back to the tile's unpressed shape and scale (ConnExpanded passes them, see
 * {@link #home}), a capsule's icon where the capsule has it, the tile's glass whole under the fading menu
 * ({@link #tileGlass}) and the menu's own rim gone before: no double outline, no dip and jump at the end.
 * 3.49: the Bluetooth menu at the iPad's size, at most 5 devices (connected, then audio), no menu taller than 62 % of
 * the Control Center, at most 260 pt wide (longer names fade out at the end).
 * 3.48: inner glass. The blob and the menu are drawn through GlassPaint's lens: the menu's content and, while it
 * opens (blurred) or closes (sharp), the tiles under it, all bent at the rim (CCView.onDraw keeps the frame under the
 * menu in a RenderNode for that, see drawFrame). Closing in 0.25 s as on the recording.
 * 3.47: the menus of cellular data, hotspot, VPN, NFC and airplane mode (the connectivity list) are these too; their
 * title switch becomes the first row, checked while it is on, with its state as the second line.
 */
final class TileMenu extends ConnMenu {
    static final float K = 1.069f;
    static final float TILE = 151.85f;
    static final float TILE_R = 29.83f;
    static final float DISC_AT = 35.0f;
    static final float DISC = 40.0f;

    static final float ROW = 35.5f;
    static final float ROW2 = 51.0f;
    static final float SEP = 16.0f;
    static final float PAD_TOP = 8.5f;
    static final float PAD_BOTTOM = 7.5f;
    static final float TEXT = 14.2f;
    static final float SUB = 12.5f;
    static final float BASE = 22.0f;
    static final float TITLE2 = 22.0f;
    static final float SUB2 = 40.0f;
    static final float X_PLAIN = 20.5f;
    static final float X_CHECK = 31.75f;
    static final float CHECK_X = 21.5f;
    static final float ICON = 26.75f;
    static final float ICON_TEXT = 47.25f;
    static final float CHECK_SHIFT = 17.0f;
    static final float RIGHT = 16.0f;
    static final float PILL_INSET = 9.0f;
    static final float PILL_LESS = 5.5f;
    static final float MIN_W = 217.5f;
    static final float MAX_W = 260.0f;
    static final float RIGHT_PAD = 46.0f;
    static final float RADIUS = 26.0f;
    static final float OUT = 3.0f;
    static final float OUT_TOP = 2.5f;
    static final int SUB_COLOR = 0x85FFFFFF;
    static final int DIM = 0x73FFFFFF;
    static final int LINE = 0x1AFFFFFF;
    static final int PILL = 0x24FFFFFF;
    static final int DISC_OFF = 0x28FFFFFF;

    // opening (s): squeeze, then the spring
    static final float SQ = 0.05f;
    static final float SQUEEZE = 0.85f;
    static final float SPRING_W = 17.04f;
    static final float SPRING_Z = 0.75f;
    static final float SPRING_V = 9.417f;
    static final float HOP = 0.11f;
    static final float HOP_T = 0.09f;
    static final float FLAT = 0.11f;
    static final float FLAT_T = 0.05f;
    static final float CORNER_FROM = 0.133f;
    static final float CORNER_TIME = 0.15f;
    static final float BLUR = 14.0f;
    // closing (s)
    static final float C_SHRINK = 0.1f;
    static final float C_GROW = 0.1f;
    static final float C_HAND = 0.05f;
    static final float C_FADE = 0.04f;
    // 3.48, inner glass (iPad recording of 23:23): the blob and the menu are a lens over the tiles under them; the
    // tiles show through blurred while it opens and sharp while it closes, and everything bends at its rim
    static final float LENS_H = 12.0f;
    static final float LENS_A = 20.0f;
    static final float LENS_RIM = 0.5f;
    static final float UNDER_OPEN = 0.35f;
    static final float UNDER_OPEN_BLUR = 3.0f;
    static final float UNDER_CLOSE = 0.95f;
    static final float C_QUICK = 0.12f;
    // 3.49: the Bluetooth menu at the iPad's size again, with a few devices: the connected ones, then the audio ones
    static final int BT_MAX = 5;
    // no menu taller than this share of the Control Center (the last choices give way, the settings row stays)
    static final float MAX_H_SHARE = 0.62f;

    private static float backStart;

    private final String id;
    private final Model model;
    private Runnable opener;
    private CCView view;
    private boolean laid;
    private int built = Integer.MIN_VALUE;
    private final List<R> list = new ArrayList<R>();
    private boolean anyCheck;
    private float wPt;
    private float hPt;
    private float kk = 1.0f;
    private final float zm;
    // 3.50: what differs between the iPad's menus (Quick Share's rows are 37 pt, the menus are 231/224/215.5 pt wide)
    private final float rowH;
    private final float baseY;
    private final float padTop;
    private final float padBottom;
    private final float xCheck;
    private final float checkX;
    private final float minW;
    // ConnExpanded: the tile's own place and scale, not its pressed shape (the menu gives the tile back there)
    private final RectF home = new RectF();
    private float homeK;
    private boolean page;
    private boolean wide;
    private boolean quick;
    private float lastAlpha = 1.0f;
    private final Glass.Look mixed = new Glass.Look();
    private float underA;
    private float underBlur;
    private float drawA = 1.0f;
    private RenderNode under;
    private GlassPaint lens;
    private final GlassPaint.Backdrop inside = new GlassPaint.Backdrop() {
        @Override
        public void draw(Canvas c) {
            drawInside(c);
        }
    };
    private static boolean lensBroken;
    private static boolean deferring;
    private static int wanted;
    private static RenderNode frame;
    private static final ArrayList<TileMenu> PENDING = new ArrayList<TileMenu>();

    private final RectF rest = new RectF();
    private final RectF sqz = new RectF();
    private final RectF base = new RectF();
    private final RectF goal = new RectF();
    private final RectF old = new RectF();
    private final RectF cur = new RectF();
    private final RectF closeFrom = new RectF();
    private final RectF tmp = new RectF();
    private float closeFromR;
    private float openT;
    private float closeT = -1.0f;
    private boolean handing;
    private float glassA = 1.0f;
    private float menuA;
    private float ghostA = 1.0f;
    private float blurPt;

    private final Sp resize = new Sp(1.0f);
    private final Sp pillY = new Sp(0.0f);
    private final Sp pillH = new Sp(ROW - PILL_LESS);
    private final Sp pillA = new Sp(0.0f);
    private final Sp sTop = new Sp(0.0f);
    private final Sp sBottom = new Sp(0.0f);
    private final Sp sSide = new Sp(0.0f);
    private R hit;
    private boolean finger;
    private boolean spinning;

    private RenderNode node;
    private final Path path = new Path();
    private final RectF pill = new RectF();
    private static final Paint STROKE = stroke();

    static final class R {
        int kind;
        String title;
        String sub;
        String trail;
        boolean check;
        boolean busy;
        boolean net;
        boolean lock;
        boolean spinner;
        boolean enabled;
        boolean stays;
        int level;
        Runnable action;
        float top;
        float h;
    }

    static final class Sp {
        float v;
        float vel;
        float target;

        Sp(float f) {
            v = f;
            target = f;
        }

        void snap(float f) {
            v = f;
            target = f;
            vel = 0.0f;
        }

        boolean step(float dt, float response, float damping) {
            if (v == target && vel == 0.0f) {
                return false;
            }
            float w = (float) (2.0 * Math.PI / response);
            float k = w * w;
            float c = 2.0f * damping * w;
            int n = Math.max(1, (int) Math.ceil(dt * 480.0f));
            float h = dt / n;
            for (int i = 0; i < n; i++) {
                vel += (-k * (v - target) - c * vel) * h;
                v += vel * h;
            }
            if (Math.abs(v - target) < 0.001f && Math.abs(vel) < 0.01f) {
                v = target;
                vel = 0.0f;
                return false;
            }
            return true;
        }
    }

    private static Paint stroke() {
        Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        p.setStyle(Paint.Style.STROKE);
        p.setStrokeCap(Paint.Cap.ROUND);
        p.setStrokeJoin(Paint.Join.ROUND);
        return p;
    }

    private TileMenu(String id, Model model) {
        super(model);
        this.id = id;
        this.model = model;
        this.zm = 1.0f;
        boolean share = "share".equals(id);
        boolean wifi = "wifi".equals(id);
        rowH = share ? 37.0f : ROW;
        baseY = share ? 22.75f : BASE;
        padTop = share ? 8.75f : PAD_TOP;
        padBottom = share ? 7.25f : PAD_BOTTOM;
        xCheck = share ? 30.25f : X_CHECK;
        checkX = share ? 21.25f : (wifi ? 21.75f : CHECK_X);
        minW = wifi ? 231.0f : ("bluetooth".equals(id) ? 224.0f : (share ? 215.5f : MIN_W));
    }

    /** ConnExpanded.openMenu: where the tile is when it is not pressed, and the page's scale. */
    static void home(ConnMenu m, RectF r, float k) {
        if (m instanceof TileMenu && r != null && !r.isEmpty()) {
            TileMenu t = (TileMenu) m;
            t.home.set(r);
            t.homeK = k;
        }
    }

    /** ConnExpanded.step: the tile's glass while its menu closes. Under this menu it is whole at once: the menu fades
     * over it (two half glasses were a dip in the light, then a jump). */
    static float tileGlass(ConnMenu m) {
        if (m instanceof TileMenu) {
            return 1.0f;
        }
        return 1.0f - Style.clamp01(Style.clamp01(m.progress()) * 3.0f);
    }

    /** ConnExpanded.openMenu: the tiles with a compact menu get this one, the rest their old menus. */
    static ConnMenu forPart(String id) {
        try {
            if ("wifi".equals(id)) {
                return new TileMenu(id, ConnMenus$$Lambda$1.lambdaFactory$())
                        .onOpen(ConnMenus$$Lambda$2.lambdaFactory$()).onDismiss(ConnMenus$$Lambda$3.lambdaFactory$());
            }
            if ("bluetooth".equals(id)) {
                return new TileMenu(id, ConnMenus$$Lambda$4.lambdaFactory$())
                        .onOpen(ConnMenus$$Lambda$5.lambdaFactory$()).onDismiss(ConnMenus$$Lambda$6.lambdaFactory$());
            }
            if ("share".equals(id)) {
                return new TileMenu(id, ConnMenus$$Lambda$13.lambdaFactory$()).onOpen(ConnMenus$$Lambda$14.lambdaFactory$());
            }
            // 3.47: the other menus of the connectivity list the same way (their switch becomes a checked row)
            if ("cellular".equals(id)) {
                return new TileMenu(id, ConnMenus$$Lambda$7.lambdaFactory$());
            }
            if ("hotspot".equals(id)) {
                return new TileMenu(id, ConnMenus$$Lambda$8.lambdaFactory$()).onOpen(ConnMenus$$Lambda$9.lambdaFactory$());
            }
            if ("vpn".equals(id)) {
                return new TileMenu(id, ConnMenus$$Lambda$10.lambdaFactory$());
            }
            if ("nfc".equals(id)) {
                return new TileMenu(id, ConnMenus$$Lambda$11.lambdaFactory$());
            }
            if ("airplane".equals(id)) {
                return new TileMenu(id, ConnMenus$$Lambda$12.lambdaFactory$());
            }
        } catch (Throwable th) {
            XLog.e("tile menu " + id, th);
        }
        return ConnMenus.forPart(id);
    }

    /** ConnExpanded.step: whether the closing menu gives the tile back yet (old menus: at once). */
    static boolean handBack(ConnMenu m) {
        if (m instanceof TileMenu) {
            backStart = 0.27f;
            return ((TileMenu) m).handing;
        }
        backStart = 0.0f;
        return true;
    }

    /** ConnExpanded.step: where the tile's labels start coming back (0.27 s: at once). */
    static float backStart() {
        return backStart;
    }

    /** ConnExpanded.menuGone: whether the tile bounces when its menu is gone (this one grew it back already). */
    static boolean kicks(ConnMenu m) {
        return !(m instanceof TileMenu);
    }

    @Override
    ConnMenu onOpen(Runnable r) {
        opener = r;
        return super.onOpen(r);
    }

    // ---------------------------------------------------------------- rows

    private void rebuild() {
        built = ConnState.version;
        rows.clear();
        try {
            model.build(this);
        } catch (Throwable th) {
            XLog.e("tile menu rows", th);
        }
        list.clear();
        boolean share = "share".equals(id);
        boolean wifi = "wifi".equals(id);
        boolean afterSep = false;
        boolean toggles = !share && !wifi && !"bluetooth".equals(id);
        R head = null;
        int nets = 0;
        for (int i = 0; i < rows.size(); i++) {
            Row row = rows.get(i);
            if (row.kind == HEADER) {
                if (!toggles || row.switchOn == null) {
                    continue;
                }
                // the old menus' title switch: a row checked while it is on, the tap switches it
                R h = new R();
                h.kind = ITEM;
                h.title = row.title;
                h.action = row.action;
                h.stays = true;
                h.enabled = row.enabled && row.action != null;
                try {
                    h.check = row.switchOn.get();
                } catch (Throwable th) {
                    h.check = false;
                }
                list.add(h);
                head = h;
                continue;
            }
            if (head != null) {
                R h = head;
                head = null;
                if (row.kind == INFO && row.title != null && !row.title.equals(ConnText.LOADING)
                        && !row.title.equals(ConnText.SEARCHING)) {
                    // the state under the switch (carrier, connections, status) is its second line
                    h.sub = row.title;
                    continue;
                }
                if (row.kind == ITEM) {
                    // the switch apart from the choices under it (the SIM cards)
                    R gap = new R();
                    gap.kind = SEPARATOR;
                    list.add(gap);
                }
            }
            if (row.kind == SEPARATOR) {
                if (share) {
                    break;
                }
                if (wifi && ConnWifi.waiting && nets > 0) {
                    list.add(loading(true));
                }
                R s = new R();
                s.kind = SEPARATOR;
                list.add(s);
                afterSep = true;
                continue;
            }
            R r = new R();
            r.kind = row.kind;
            r.title = row.title;
            r.action = row.action;
            r.stays = row.stays;
            r.enabled = row.kind == ITEM && row.enabled && row.action != null;
            r.check = (row.checkLeft || row.checkRight) && row.checked;
            r.trail = row.trailText;
            if (row.kind == ITEM && row.wifiLevel >= 0) {
                r.net = true;
                r.level = row.wifiLevel;
                r.lock = row.lock;
                r.busy = row.subtitle != null && row.subtitle.equals(ConnText.CONNECTING);
                nets++;
            } else if (row.kind == ITEM && row.subtitle != null) {
                r.sub = row.subtitle;
            }
            if (row.kind == INFO) {
                boolean wait = row.title != null && (row.title.equals(ConnText.SEARCHING) || row.title.equals(ConnText.LOADING));
                if (wait) {
                    r = loading(wifi);
                }
            }
            if (share && r.title != null) {
                if (r.title.equals(ConnText.QS_NOBODY)) {
                    r.title = Lang.t("Прием выкл.", "Receiving Off");
                } else if (r.title.equals(ConnText.QS_CONTACTS)) {
                    r.title = Lang.t("Только для контактов", "Contacts Only");
                } else if (r.title.equals(ConnText.QS_EVERYONE)) {
                    r.title = Lang.t("Для всех на 10 минут", "Everyone for 10 Minutes");
                }
            }
            if (afterSep && r.kind == ITEM && r.title != null && !r.title.endsWith("…") && !r.title.endsWith("...")) {
                r.title = r.title + "…";
            }
            list.add(r);
        }
        if ("bluetooth".equals(id)) {
            fewDevices();
        }
        anyCheck = false;
        for (R r : list) {
            anyCheck |= r.check || r.busy;
        }
        if (hit != null) {
            R same = null;
            for (R r : list) {
                if (r.enabled && eq(r.title, hit.title)) {
                    same = r;
                }
            }
            hit = same;
        }
    }

    /** The devices of the Bluetooth menu: connected (or connecting) first, then headphones, speakers and cars, at most BT_MAX. */
    private void fewDevices() {
        int end = 0;
        while (end < list.size() && list.get(end).kind != SEPARATOR) {
            end++;
        }
        List<R> devs = new ArrayList<R>();
        for (int i = 0; i < end; i++) {
            R r = list.get(i);
            if (r.kind == ITEM && r.sub != null) {
                devs.add(r);
            }
        }
        if (devs.size() <= 1) {
            return;
        }
        List<R> keep = new ArrayList<R>();
        for (int rank = 0; rank < 3 && keep.size() < BT_MAX; rank++) {
            for (R r : devs) {
                if (keep.size() < BT_MAX && rank(r) == rank) {
                    keep.add(r);
                }
            }
        }
        List<R> out = new ArrayList<R>();
        for (int i = 0; i < end; i++) {
            R r = list.get(i);
            if (!(r.kind == ITEM && r.sub != null)) {
                out.add(r);
            }
        }
        out.addAll(0, keep);
        out.addAll(list.subList(end, list.size()));
        list.clear();
        list.addAll(out);
    }

    private static int rank(R r) {
        if (r.check || r.busy) {
            return 0;
        }
        String g = null;
        try {
            for (ConnBluetooth.Dev d : ConnBluetooth.devs) {
                if (d != null && eq(d.name, r.title)) {
                    g = d.glyph;
                    break;
                }
            }
        } catch (Throwable th) {
            g = null;
        }
        if (g == null || g.equals("bluetooth") || g.equals("conn.phone") || g.equals("conn.laptop") || g.equals("conn.tv")
                || g.equals("conn.watch") || g.equals("conn.keyboard") || g.equals("conn.mouse")) {
            return 2;
        }
        return 1;
    }

    private static R loading(boolean icon) {
        R r = new R();
        r.kind = INFO;
        r.title = ConnText.LOADING;
        r.spinner = true;
        r.net = icon;
        return r;
    }

    private static boolean eq(String a, String b) {
        return a == null ? b == null : a.equals(b);
    }

    private float textX(R r) {
        if (r.net) {
            return ICON_TEXT + (anyCheck ? CHECK_SHIFT : 0.0f);
        }
        return anyCheck ? xCheck : X_PLAIN;
    }

    private float iconX() {
        return ICON + (anyCheck ? CHECK_SHIFT : 0.0f);
    }

    private float size(float f) {
        return f * K * kk * zm;
    }

    /** px per menu unit (iPad pt) */
    private float unit(CCView v) {
        return v.pt() * K * kk * zm;
    }

    private float sub() {
        return SUB;
    }

    private void measure(CCView v, int keep) {
        float s = unit(v);
        float w = minW;
        float y = padTop;
        int shown = 0;
        for (int i = 0; i < list.size(); i++) {
            R r = list.get(i);
            if (r.kind != SEPARATOR) {
                float tw = v.text(size(TEXT), 400, -1).measureText(r.title != null ? r.title : "") / s;
                if (r.sub != null) {
                    tw = Math.max(tw, v.text(size(sub()), 400, -1).measureText(r.sub) / s);
                }
                if (r.trail != null) {
                    tw += v.text(size(sub()), 400, -1).measureText(r.trail) / s + 8.0f;
                }
                w = Math.max(w, textX(r) + tw + RIGHT_PAD);
            }
            r.top = y;
            r.h = r.kind == SEPARATOR ? SEP : (r.sub != null ? ROW2 : rowH);
            y += r.h;
            shown++;
        }
        wPt = Math.min(w, MAX_W);
        hPt = y + padBottom;
    }

    /** Too many networks for the screen: the last ones go (the settings row stays). */
    private void fit(CCView v, RectF area) {
        float s = unit(v);
        int guard = 0;
        while (hPt * s > area.height() * MAX_H_SHARE && guard++ < 80) {
            int drop = -1;
            for (int i = 0; i < list.size(); i++) {
                R r = list.get(i);
                boolean device = r.kind == ITEM && r.sub != null && "bluetooth".equals(id);
                if ((r.net || device) && !r.spinner && !r.check && !r.busy) {
                    drop = i;
                }
            }
            if (drop < 0) {
                break;
            }
            list.remove(drop);
            measure(v, 0);
        }
    }

    // ---------------------------------------------------------------- layout

    @Override
    void layout(CCView v) {
        view = v;
        float pt = v.pt();
        if (!laid) {
            // opened from the connectivity list (FeatureConnectivity): the tile stays drawn under the menu
            page = source != null;
            if (opener != null) {
                try {
                    opener.run();
                } catch (Throwable th) {
                    XLog.e("tile menu open", th);
                }
            }
            if (!page && !home.isEmpty() && homeK > 0.3f && homeK < 2.0f) {
                // the page's own scale: the menu, its corners and the tile's icon in it as the tile under it
                kk = homeK;
            } else if (!from.isEmpty()) {
                kk = Math.max(0.6f, Math.min(1.0f, from.width() / (TILE * pt)));
            }
            rebuild();
        }
        float side = TILE * pt * kk;
        // 3.50: the expanded page gives the tile's place unpressed: the menu goes back to exactly that shape (the
        // pressed one is bigger: the blob and the tile were two outlines and two icons for a moment, then a jump)
        RectF at = !page && !home.isEmpty() ? home : from;
        float cx = at.isEmpty() ? rect.centerX() : at.centerX();
        float cy = at.isEmpty() ? rect.centerY() : at.centerY();
        // a capsule row (airplane mode, hotspot, VPN, NFC) is its own shape, not a tile
        wide = !at.isEmpty() && at.width() > at.height() * 1.5f;
        if (page && !from.isEmpty()) {
            rest.set(from);
            sqz.set(from);
        } else if (wide) {
            rest.set(at);
            float qx = at.width() * SQUEEZE / 2.0f;
            float qy = at.height() * SQUEEZE / 2.0f;
            sqz.set(cx - qx, cy - qy, cx + qx, cy + qy);
        } else if (at == home) {
            rest.set(home);
            float qx = home.width() * SQUEEZE / 2.0f;
            float qy = home.height() * SQUEEZE / 2.0f;
            sqz.set(cx - qx, cy - qy, cx + qx, cy + qy);
        } else {
            rest.set(cx - side / 2.0f, cy - side / 2.0f, cx + side / 2.0f, cy + side / 2.0f);
            float q = side * SQUEEZE / 2.0f;
            sqz.set(cx - q, cy - q, cx + q, cy + q);
        }
        measure(v, 0);
        place(v, goal);
        if (!laid) {
            base.set(goal);
            old.set(goal);
            resize.snap(1.0f);
        } else {
            old.set(base);
            resize.snap(0.0f);
            resize.target = 1.0f;
        }
        to.set(goal);
        toRadius = RADIUS * pt * K * kk * zm;
        laid = true;
    }

    private void place(CCView v, RectF out) {
        float s = unit(v);
        RectF area = v.contentArea(tmp);
        fit(v, area);
        float w = wPt * s;
        float h = Math.min(hPt * s, area.height());
        float right = rest.right + OUT * s;
        float top = rest.top - OUT_TOP * s;
        float left = right - w;
        if (left < area.left) {
            left = area.left;
        }
        if (left + w > area.right) {
            left = Math.max(area.left, area.right - w);
        }
        if (top + h > area.bottom) {
            top = area.bottom - h;
        }
        if (top < area.top) {
            top = area.top;
        }
        out.set(left, top, left + w, top + h);
    }

    // ---------------------------------------------------------------- motion

    private static float smooth(float t) {
        t = Style.clamp01(t);
        return t * t * (3.0f - 2.0f * t);
    }

    private static float lerp(float a, float b, float t) {
        return a + (b - a) * t;
    }

    private static void lerp(RectF out, RectF a, RectF b, float t) {
        out.set(lerp(a.left, b.left, t), lerp(a.top, b.top, t), lerp(a.right, b.right, t), lerp(a.bottom, b.bottom, t));
    }

    /** The bump of the hop and of the flattening: 0 at 0, 1 at u = 1, then gone. */
    private static float bump(float u, float n) {
        if (u <= 0.0f) {
            return 0.0f;
        }
        return (float) (Math.pow(u, n) * Math.exp(n * (1.0f - u)));
    }

    /** The measured spring of the opening, from 0 to 1. */
    private static float spring(float t) {
        if (t <= 0.0f) {
            return 0.0f;
        }
        double a = SPRING_Z * SPRING_W;
        double wd = SPRING_W * Math.sqrt(1.0 - SPRING_Z * SPRING_Z);
        double b = (a - SPRING_V) / wd;
        return (float) (1.0 - Math.exp(-a * t) * (Math.cos(wd * t) + b * Math.sin(wd * t)));
    }

    @Override
    boolean step(CCView v, float dt) {
        view = v;
        // a slow first frame (the menu is built in it) must not eat the squeeze; a dropped frame slows, not jumps
        float d = Math.max(0.0f, Math.min(dt, openT <= 0.0f && !closing ? 0.0167f : 0.0334f));
        boolean more = false;
        if (laid && !closing && built != ConnState.version && !finger) {
            // new data: the rows change in place and the menu resizes, without the content blinking
            rebuild();
            layout(v);
        }
        more |= resize.step(d, 0.32f, 0.86f);
        lerp(base, old, goal, resize.v);
        to.set(base);
        more |= sTop.step(d, 0.25f, 0.8f);
        more |= sBottom.step(d, 0.25f, 0.8f);
        more |= sSide.step(d, 0.25f, 0.8f);
        more |= pillY.step(d, 0.2f, 0.9f);
        more |= pillH.step(d, 0.2f, 0.9f);
        more |= pillA.step(d, 0.15f, 1.0f);
        float s = unit(v);
        cur.set(base.left + sSide.v * s, base.top + sTop.v * s, base.right - sSide.v * s, base.bottom + sBottom.v * s);
        float restR = wide ? rest.height() / 2.0f : TILE_R * v.pt() * kk;
        float startR = !page || wide ? fromRadius : Math.min(fromRadius, restR);
        float sqzK = wide ? 0.5f : 0.375f;
        if (!closing) {
            openT += d;
            // from the list the tile stays under the menu: no squeeze, the blob springs out of the tile itself
            float t = page ? openT + SQ : openT;
            if (t < SQ) {
                float e = smooth(t / SQ);
                lerp(rect, from, sqz, e);
                radius = page ? startR : lerp(fromRadius, Math.min(rect.width(), rect.height()) / 2.0f, e);
                menuA = 0.0f;
                ghostA = 1.0f;
                blurPt = BLUR * e;
                underA = 0.0f;
                morph.value = 0.0f;
            } else {
                float u = t - SQ;
                float p = spring(u);
                float hop = HOP * rest.height() * bump(u / HOP_T, 1.5f);
                float flat = FLAT * rest.height() * bump(u / FLAT_T, 0.7f);
                rect.set(lerp(sqz.left, cur.left, p), lerp(sqz.top, cur.top, p) - hop + flat / 2.0f,
                        lerp(sqz.right, cur.right, p), lerp(sqz.bottom, cur.bottom, p) - hop - flat / 2.0f);
                float round = page ? startR : Math.min(rect.width(), rect.height()) / 2.0f;
                radius = lerp(round, toRadius, smooth((u - CORNER_FROM) / CORNER_TIME));
                menuA = smooth((u - 0.0167f) / 0.1f);
                ghostA = 1.0f - smooth(u / 0.0667f);
                underA = UNDER_OPEN * smooth(u / 0.04f) * (1.0f - smooth((u - 0.12f) / 0.15f));
                underBlur = UNDER_OPEN_BLUR;
                blurPt = BLUR * (1.0f - smooth(u / 0.233f));
                morph.value = Math.min(1.0f, Math.max(0.0f, p));
                if (u < 0.6f) {
                    more = true;
                } else {
                    rect.set(cur);
                    radius = toRadius;
                    morph.value = 1.0f;
                    underA = 0.0f;
                }
            }
            more |= t < SQ;
            glassA = 1.0f;
            handing = false;
        } else {
            if (closeT < 0.0f) {
                closeT = 0.0f;
                closeFrom.set(rect);
                closeFromR = radius;
                finger = false;
                hit = null;
                pillA.target = 0.0f;
            } else {
                closeT += d;
            }
            float c = closeT;
            more = true;
            // the page under the menu (or the whole Control Center) is going too: no way back to the tile, just go
            if (!quick && (lastAlpha < 0.97f || (!page && !(v.topPanel() instanceof ConnExpanded)))) {
                quick = true;
                closeT = 0.0f;
                c = 0.0f;
                closeFrom.set(rect);
                closeFromR = radius;
            }
            menuA = 1.0f - smooth(c / C_FADE);
            ghostA = quick ? 0.0f : smooth((c - 0.04f) / 0.08f);
            // the menu turns clear at once: the tiles under it sharp, until it is the tile again
            underA = quick ? 0.0f : UNDER_CLOSE * smooth(c / 0.03f)
                    * (1.0f - smooth((c - C_SHRINK) / (C_GROW + C_HAND * 0.5f)));
            underBlur = 0.0f;
            if (quick) {
                float f = Style.clamp01(c / C_QUICK);
                rect.set(closeFrom);
                radius = closeFromR;
                blurPt = 0.0f;
                handing = true;
                glassA = 1.0f - smooth(f);
                morph.value = f >= 1.0f ? 0.0f : 0.5f * (1.0f - f);
            } else if (page && c < C_SHRINK + C_GROW) {
                // back to the tile, which is still there under the menu
                float e = smooth(c / (C_SHRINK + C_GROW));
                lerp(rect, closeFrom, rest, e);
                radius = lerp(closeFromR, startR, e);
                blurPt = BLUR * smooth(c / 0.05f) * (1.0f - smooth((c - C_SHRINK) / 0.12f));
                glassA = 1.0f;
                handing = false;
                morph.value = 0.5f;
            } else if (c < C_SHRINK) {
                float e = smooth(c / C_SHRINK);
                lerp(rect, closeFrom, sqz, e);
                radius = lerp(closeFromR, Math.min(rect.width(), rect.height()) * sqzK, e);
                blurPt = BLUR * smooth(c / 0.05f);
                glassA = 1.0f;
                handing = false;
                morph.value = 0.5f;
            } else if (c < C_SHRINK + C_GROW) {
                float e = smooth((c - C_SHRINK) / C_GROW);
                lerp(rect, sqz, rest, e);
                radius = lerp(Math.min(sqz.width(), sqz.height()) * sqzK, restR, e);
                blurPt = BLUR * (1.0f - smooth((c - C_SHRINK) / 0.12f));
                glassA = 1.0f;
                handing = false;
                morph.value = 0.5f;
            } else {
                float f = Style.clamp01((c - C_SHRINK - C_GROW) / C_HAND);
                rect.set(rest);
                radius = page ? startR : restR;
                blurPt = 0.0f;
                handing = true;
                glassA = 1.0f - f;
                morph.value = (1.0f - f) / 3.0f;
                if (f >= 1.0f) {
                    morph.value = 0.0f;
                }
            }
            morph.velocity = 0.0f;
        }
        morph.velocity = 0.0f;
        if (underA > 0.002f) {
            wanted++;
        }
        return more || spinning || closing;
    }

    @Override
    float progress() {
        return morph.value;
    }

    @Override
    boolean contains(float x, float y) {
        return rect.contains(x, y);
    }

    // ---------------------------------------------------------------- drawing

    @Override
    void draw(Canvas c, CCView v, float alpha) {
        view = v;
        lastAlpha = alpha;
        if (deferring) {
            // drawn over the frame right after it, with the frame as what is seen through it
            drawA = alpha;
            PENDING.add(this);
            return;
        }
        drawMenu(c, v, alpha, false);
    }

    /** Privacy.onDraw (CCView.onDraw), in place of drawSafely: while a menu is clear glass, the frame under it is kept. */
    static void drawFrame(CCView v, Canvas c) {
        int want = wanted;
        wanted = 0;
        if (want <= 0 || lensBroken || !c.isHardwareAccelerated() || !GlassPaint.live()) {
            v.drawSafely(c);
            return;
        }
        PENDING.clear();
        boolean drawn = false;
        try {
            if (frame == null) {
                frame = new RenderNode("cc-under-tile-menu");
            }
            frame.setPosition(0, 0, Math.max(1, v.getWidth()), Math.max(1, v.getHeight()));
            RecordingCanvas rc = frame.beginRecording();
            deferring = true;
            try {
                v.drawSafely(rc);
            } finally {
                deferring = false;
                frame.endRecording();
            }
            drawn = true;
            c.drawRenderNode(frame);
        } catch (Throwable th) {
            lensBroken = true;
            XLog.e("tile menu: inner glass", th);
            if (!drawn) {
                PENDING.clear();
                v.drawSafely(c);
                return;
            }
        }
        ArrayList<TileMenu> list = new ArrayList<TileMenu>(PENDING);
        PENDING.clear();
        for (TileMenu m : list) {
            try {
                m.drawMenu(c, v, m.drawA, true);
            } catch (Throwable th) {
                XLog.e("tile menu draw", th);
            }
        }
    }

    private void drawMenu(Canvas c, CCView v, float alpha, boolean withFrame) {
        float a = alpha * glassA;
        if (a <= 0.002f || rect.width() < 1.0f || rect.height() < 1.0f) {
            return;
        }
        float rad = Math.min(radius, Math.min(rect.width(), rect.height()) / 2.0f);
        // the menu's own glass, as the old menus: the backdrop blurred, the tiles under it covered; the tile's
        // glass only while the blob is still the tile
        Glass.Look menuLook = this.look != null ? this.look : CCView.LOOK_MENU;
        Glass.Look look = menuLook;
        float tileShare = 1.0f - Style.clamp01(morph.value * 2.0f);
        if (closing && !quick) {
            tileShare = Math.max(tileShare, 1.0f - Style.clamp01(menuA * 3.0f));
        }
        if (ConnExpanded.TILE_LOOK != null && tileShare > 0.001f) {
            look = mixed.lerp(menuLook, ConnExpanded.TILE_LOOK, tileShare);
        }
        Capsule.exact = true;
        try {
            v.glass(c, look, rect, rad, true, a, null);
        } finally {
            Capsule.exact = false;
        }
        float ua = withFrame && frame != null ? underA : 0.0f;
        if (menuA <= 0.002f && ghostA <= 0.002f && ua <= 0.002f) {
            spinning = false;
            return;
        }
        if (!lensBroken && GlassPaint.live() && c.isHardwareAccelerated()) {
            try {
                // inner glass: what is under the menu and the menu's own content, bent at the rim
                if (lens == null) {
                    lens = new GlassPaint(v.pt());
                }
                float s = unit(v);
                lens.surface = 0;
                lens.blur = 0.0f;
                lens.saturation = 1.0f;
                lens.dispersion = false;
                lens.shadowAlpha = 0.0f;
                lens.innerAlpha = 0.0f;
                lens.pressAlpha = 0.0f;
                float lk = lensShare();
                lens.lensHeight = LENS_H * s * lk;
                lens.lensAmount = LENS_A * s * lk;
                lens.rimAlpha = LENS_RIM * a * lk;
                drawA = a;
                underNow = ua;
                lens.draw(c, rect, rad, inside);
                return;
            } catch (Throwable th) {
                lensBroken = true;
                XLog.e("tile menu: lens", th);
            }
        }
        int save = c.save();
        try {
            c.clipRect(rect);
            NcIcons.clip(c, rect, rad, true);
            float blur = blurPt * v.pt();
            if (blur > 0.5f && c.isHardwareAccelerated()) {
                if (node == null) {
                    node = new RenderNode("cc-tile-menu");
                }
                int l = (int) Math.floor(rect.left);
                int t = (int) Math.floor(rect.top);
                int r = (int) Math.ceil(rect.right);
                int b = (int) Math.ceil(rect.bottom);
                node.setPosition(l, t, r, b);
                RecordingCanvas rc = node.beginRecording();
                try {
                    rc.translate(-l, -t);
                    paint(rc, v, a);
                } finally {
                    node.endRecording();
                }
                node.setRenderEffect(RenderEffect.createBlurEffect(blur, blur, Shader.TileMode.DECAL));
                c.drawRenderNode(node);
            } else {
                paint(c, v, a);
            }
        } catch (Throwable th) {
            XLog.e("tile menu draw", th);
        } finally {
            c.restoreToCount(save);
        }
    }

    private float underNow;

    /** The menu's own rim and bend: none while it is the tile (its brighter rim stayed on the tile, then went). */
    private float lensShare() {
        if (!closing) {
            return smooth(openT / 0.12f);
        }
        if (quick || closeT < 0.0f) {
            return 1.0f;
        }
        return 1.0f - smooth((closeT - C_SHRINK) / C_GROW);
    }

    /** GlassPaint's backdrop (the canvas in screen coordinates): the frame under the menu, then the menu's content. */
    private void drawInside(Canvas c) {
        CCView v = view;
        if (v == null) {
            return;
        }
        int l = (int) Math.floor(rect.left);
        int t = (int) Math.floor(rect.top);
        int r = (int) Math.ceil(rect.right);
        int b = (int) Math.ceil(rect.bottom);
        RenderNode f = frame;
        if (underNow > 0.002f && f != null) {
            if (under == null) {
                under = new RenderNode("cc-tile-menu-under");
            }
            under.setPosition(l, t, r, b);
            RecordingCanvas uc = under.beginRecording();
            try {
                uc.translate(-l, -t);
                uc.drawRenderNode(f);
            } finally {
                under.endRecording();
            }
            float ub = underBlur * v.pt();
            under.setRenderEffect(ub > 0.5f ? RenderEffect.createBlurEffect(ub, ub, Shader.TileMode.CLAMP) : null);
            under.setAlpha(Style.clamp01(underNow));
            c.drawRenderNode(under);
        }
        if (menuA <= 0.002f && ghostA <= 0.002f) {
            spinning = false;
            return;
        }
        float blur = blurPt * v.pt();
        if (blur > 0.5f) {
            if (node == null) {
                node = new RenderNode("cc-tile-menu");
            }
            node.setPosition(l, t, r, b);
            RecordingCanvas rc = node.beginRecording();
            try {
                rc.translate(-l, -t);
                paint(rc, v, drawA);
            } finally {
                node.endRecording();
            }
            node.setRenderEffect(RenderEffect.createBlurEffect(blur, blur, Shader.TileMode.DECAL));
            c.drawRenderNode(node);
        } else {
            paint(c, v, drawA);
        }
    }

    private void paint(Canvas c, CCView v, float a) {
        if (ghostA > 0.002f) {
            ghost(c, v, a * ghostA);
        }
        float ma = a * menuA;
        spinning = false;
        if (ma > 0.002f && base.width() > 1.0f && base.height() > 1.0f) {
            int save = c.save();
            c.translate(rect.left, rect.top);
            c.scale(rect.width() / base.width(), rect.height() / base.height());
            c.translate(-base.left, -base.top);
            rows(c, v, ma);
            c.restoreToCount(save);
        }
    }

    /** The tile's icon, carried in the blob while it turns into the menu and back. */
    private void ghost(Canvas c, CCView v, float a) {
        float pt = v.pt();
        float sx = rect.width() / Math.max(1.0f, rest.width());
        float sy = rect.height() / Math.max(1.0f, rest.height());
        float k = kk * Math.min(sx, sy);
        float x;
        float y;
        if (wide && !page) {
            // as ConnExpanded draws a capsule: the disc half the capsule's height in from its left end
            float in = rest.height() / 2.0f * Math.min(sx, sy);
            x = rect.left + in;
            y = rect.top + in;
        } else {
            x = rect.left + DISC_AT * pt * kk * sx;
            y = rect.top + DISC_AT * pt * kk * sy;
        }
        float on = ConnectivityModule.on(id) ? 1.0f : 0.0f;
        float f = a * (ConnectivityModule.available(id) ? 1.0f : 0.55f);
        v.fillCircle(c, x, y, DISC * pt * k / 2.0f, Style.alpha(Style.mix(DISC_OFF, ConnectivityModule.onColor(id), on), f));
        ConnPageModule.drawGlyph(c, v, id, x, y, k, on, f);
    }

    private void rows(Canvas c, CCView v, float a) {
        float s = unit(v);
        float x0 = base.left;
        float y0 = base.top;
        float pa = pillA.v * a;
        if (pa > 0.002f) {
            float ph = pillH.v * s;
            float py = y0 + pillY.v * s;
            pill.set(x0 + PILL_INSET * s, py - ph / 2.0f, base.right - PILL_INSET * s, py + ph / 2.0f);
            v.fillRoundRect(c, pill, ph / 2.0f, Style.alpha(PILL, pa), false);
        }
        int white = Style.alpha(-1, a);
        for (int i = 0; i < list.size(); i++) {
            R r = list.get(i);
            float top = y0 + r.top * s;
            if (top > base.bottom) {
                break;
            }
            if (r.kind == SEPARATOR) {
                float m = top + r.h * s / 2.0f;
                float half = Math.max(0.5f, s / 2.0f);
                c.drawRect(base.left, m - half, base.right, m + half, v.flat(Style.alpha(LINE, a)));
                continue;
            }
            int color = r.kind == INFO || (r.kind == ITEM && !r.enabled) ? Style.alpha(DIM, a) : white;
            float mid = top + (r.sub != null ? TITLE2 : baseY) * s - 4.5f * s;
            if (r.busy) {
                spinner(c, x0 + checkX * s, mid, s * 0.8f, a);
            } else if (r.check) {
                check(c, x0 + checkX * s, mid, s, white);
            }
            if (r.net) {
                float ix = x0 + iconX() * s;
                if (r.spinner) {
                    spinner(c, ix, mid, s, a);
                } else {
                    ConnMenu.drawWifiLevel(c, v, ix, mid, r.level, a);
                    if (r.lock) {
                        v.glyphPx(c, "conn.lock", ix + 7.0f * s, mid + 4.5f * s, 8.5f * s, white);
                    }
                }
            } else if (r.spinner) {
                spinner(c, x0 + (anyCheck ? checkX : X_PLAIN + 6.5f) * s, mid, s, a);
            }
            float tx = x0 + (r.spinner && !r.net ? (anyCheck ? xCheck : X_PLAIN + 19.0f) : textX(r)) * s;
            float right = base.right - RIGHT * s;
            if (r.trail != null) {
                float tw = v.text(size(sub()), 400, -1).measureText(r.trail);
                v.drawText(c, r.trail, right - tw, top + (r.sub != null ? TITLE2 : baseY) * s, size(sub()), 400,
                        Style.alpha(SUB_COLOR, a), 0.0f, false);
                right -= tw + 8.0f * s;
            }
            float maxW = Math.max(1.0f, right - tx);
            if (r.sub != null) {
                v.drawText(c, r.title, tx, top + TITLE2 * s, size(TEXT), 400, color, maxW, true);
                v.drawText(c, r.sub, tx, top + SUB2 * s, size(sub()), 400, Style.alpha(SUB_COLOR, a), maxW, true);
            } else {
                v.drawText(c, r.title, tx, top + baseY * s, size(TEXT), 400, color, maxW, true);
            }
        }
    }

    /** The menu check: 8.5 x 8 pt of ink with a 1.5 pt line as on the iPad, drawn rather than taken from the font. */
    private void check(Canvas c, float x, float y, float s, int color) {
        path.reset();
        path.moveTo(x - 3.45f * s, y + 0.3f * s);
        path.lineTo(x - 0.8f * s, y + 3.25f * s);
        path.lineTo(x + 3.45f * s, y - 3.45f * s);
        STROKE.setColor(color);
        STROKE.setStrokeWidth(1.5f * s);
        c.drawPath(path, STROKE);
    }

    /** The activity indicator: 8 spokes, 13 pt across, turning a spoke every 1/12 s. */
    private void spinner(Canvas c, float x, float y, float s, float a) {
        spinning = true;
        int phase = (int) ((SystemClock.uptimeMillis() / 83L) % 8L);
        STROKE.setStrokeWidth(1.6f * s);
        for (int i = 0; i < 8; i++) {
            int age = (phase - i + 8) % 8;
            STROKE.setColor(Style.alpha(-1, a * (1.0f - age * 0.1f)));
            double ang = Math.PI / 4.0 * i - Math.PI / 2.0;
            float cos = (float) Math.cos(ang);
            float sin = (float) Math.sin(ang);
            c.drawLine(x + cos * 3.0f * s, y + sin * 3.0f * s, x + cos * 6.0f * s, y + sin * 6.0f * s, STROKE);
        }
    }

    // ---------------------------------------------------------------- finger

    @Override
    void onTouch(CCView v, MotionEvent e, float x, float y) {
        view = v;
        if (closing) {
            return;
        }
        switch (e.getActionMasked()) {
            case MotionEvent.ACTION_DOWN:
            case MotionEvent.ACTION_MOVE:
                finger = true;
                track(v, x, y, e.getActionMasked() == MotionEvent.ACTION_MOVE);
                break;
            case MotionEvent.ACTION_UP: {
                R r = hit;
                letGo();
                if (r != null && r.enabled && r.action != null) {
                    if (!r.stays) {
                        close(v);
                    }
                    try {
                        r.action.run();
                    } catch (Throwable th) {
                        XLog.e("tile menu " + r.title, th);
                    }
                    ControlCenter.refreshAll();
                }
                break;
            }
            case MotionEvent.ACTION_CANCEL:
                letGo();
                break;
            default:
                break;
        }
        v.invalidate();
    }

    private void letGo() {
        finger = false;
        hit = null;
        pillA.target = 0.0f;
        sTop.target = 0.0f;
        sBottom.target = 0.0f;
        sSide.target = 0.0f;
    }

    private void track(CCView v, float x, float y, boolean moving) {
        float s = unit(v);
        R now = null;
        if (x >= base.left && x <= base.right && y >= base.top && y <= base.bottom) {
            float ly = (y - base.top) / s;
            for (R r : list) {
                if (r.kind != SEPARATOR && ly >= r.top && ly < r.top + r.h) {
                    now = r.enabled ? r : null;
                    break;
                }
            }
        }
        if (now != hit) {
            if (now != null) {
                float py = now.top + now.h / 2.0f;
                float ph = now.h - PILL_LESS;
                if (pillA.v < 0.05f) {
                    pillY.snap(py);
                    pillH.snap(ph);
                } else {
                    pillY.target = py;
                    pillH.target = ph;
                }
                pillA.target = 1.0f;
                if (moving) {
                    v.haptic(4);
                }
            } else {
                pillA.target = 0.0f;
            }
            hit = now;
        }
        float up = (base.top - y) / s;
        float down = (y - base.bottom) / s;
        if (up > 0.0f) {
            float rb = (float) (1.0 - Math.exp(-up / 30.0));
            sTop.target = -5.5f * rb;
            sBottom.target = -3.0f * rb;
            sSide.target = 1.5f * rb;
        } else if (down > 0.0f) {
            float rb = (float) (1.0 - Math.exp(-down / 30.0));
            sTop.target = 1.5f * rb;
            sBottom.target = 4.0f * rb;
            sSide.target = 1.5f * rb;
        } else {
            sTop.target = 0.0f;
            sBottom.target = 0.0f;
            sSide.target = 0.0f;
        }
    }

    @Override
    void onClosed(CCView v) {
        letGo();
        handing = false;
        super.onClosed(v);
    }
}