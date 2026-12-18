/*
 * OneGlass — proprietary. Copyright (c) 2026 OneGlass. All rights reserved.
 * Licensed, not sold; see the LICENSE at the repository root. No reverse
 * engineering, derivative works or redistribution, including ports or
 * adaptations to other vendor firmwares such as Transsion HiOS / XOS / itel OS.
 */
package dev.flexy.controlcenter;

import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.database.Cursor;
import android.database.MatrixCursor;
import android.net.Uri;
import android.widget.LinearLayout;
import android.widget.TextView;
import java.lang.ref.WeakReference;
import java.util.Locale;

/**
 * The settings of the page column's vibration (2.46), in the module's own app: the "Vibration"
 * row on the main page, its page, and what System UI reads of them through the module's
 * provider ({@code content://dev.flexy.controlcenter.settings/haptic}). {@link PageTick} plays
 * them in System UI.
 *
 * <p>Wired from the smali: SettingsActivity.buildMain (the row, after the motion section),
 * titleOf and build (the page), SettingsProvider.query (the values).
 */
final class Haptics {
    static final String PAGE = "haptics";
    static final String PATH = "/haptic";
    static final String ON = "haptic_on";
    static final String STYLE = "haptic_style";
    static final String STRENGTH = "haptic_strength";
    static final String TOUCH = "haptic_touch";
    static final int STYLE_PAGE = 0;
    static final int STYLE_CLICK = 1;
    static final int STYLE_TICK = 2;
    static final int STRENGTH_MIN = 10;
    static final int STRENGTH_MAX = 200;
    static final int STRENGTH_DEFAULT = 100;
    /** Broadcast to System UI: play this style at this strength once ("Try", a new setting). */
    static final String ACTION_TRY = "dev.flexy.controlcenter.HAPTIC_TRY";
    static final String EXTRA_STYLE = "style";
    static final String EXTRA_STRENGTH = "strength";
    private static final String PREFS = "controlcenter";
    private static final Uri SETTINGS = Uri.parse("content://dev.flexy.controlcenter.settings");
    /** Sounds & Haptics' colour on iOS. */
    private static final int ROW_COLOR = 0xFFFF2D55;
    private static WeakReference<TextView> mainValue = new WeakReference<>(null);

    private Haptics() {
    }

    // ---- System UI side: the values, through the provider.

    static Cursor query(Context context, Uri uri) {
        Cursor icons = NcIcons.query(context, uri);
        if (icons != null) return icons;
        if (uri == null || !PATH.equals(uri.getPath())) return null;
        MatrixCursor c = new MatrixCursor(new String[]{ON, STYLE, STRENGTH, TOUCH,
                NotifCenter.COLUMN, NotifCenter.BLUR_COLUMN});
        int on = 1;
        int style = STYLE_PAGE;
        int strength = STRENGTH_DEFAULT;
        int touch = 1;
        int center = 1;
        int blur = 1;
        try {
            SharedPreferences p = context.getSharedPreferences(PREFS, 0);
            on = p.getInt(ON, 1);
            style = p.getInt(STYLE, STYLE_PAGE);
            strength = p.getInt(STRENGTH, STRENGTH_DEFAULT);
            touch = p.getInt(TOUCH, 1);
            center = p.getInt(NotifCenter.COLUMN, 1);
            blur = p.getInt(NotifCenter.BLUR_COLUMN, 1);
        } catch (Throwable ignored) {
            // The defaults.
        }
        c.addRow(new Object[]{on, style, strength, touch, center, blur});
        return c;
    }

    // ---- The settings app.

    static String title(Rows rows, String page) {
        if (NcIcons.PAGE.equals(page)) return NcIcons.title(rows);
        return PAGE.equals(page) ? text(rows).title : null;
    }

    /** The "Vibration" row of the main page, in its own section after the motion one. */
    static void mainRow(final SettingsActivity activity, Rows rows, LinearLayout parent) {
        Text t = text(rows);
        SharedPreferences p = activity.getSharedPreferences(PREFS, 0);
        Rows.Section s = rows.section(parent, null, null);
        Rows.Row row = rows.navRow(s.card, ROW_COLOR, "speaker", t.title,
                p.getInt(ON, 1) != 0 ? t.on : t.off, new Runnable() {
                    @Override
                    public void run() {
                        SettingsActivity.access$9001(activity, PAGE);
                    }
                });
        mainValue = new WeakReference<>(row != null ? row.value : null);
        // 2.47: iOS's Notification Center in place of One UI's notification panel.
        Rows.Section nc = rows.section(parent, null, t.centerFooter);
        rows.toggleRow(nc.card, t.center, null, p.getInt(NotifCenter.COLUMN, 1) != 0,
                new GlassToggle.Listener() {
                    @Override
                    public void onChanged(boolean on) {
                        save(activity, activity.getSharedPreferences(PREFS, 0),
                                NotifCenter.COLUMN, on ? 1 : 0);
                    }
                });
        // 2.56: its background blurred as Control Center's (the same blur and tone).
        rows.toggleRow(nc.card, t.ccBlur, null, p.getInt(NotifCenter.BLUR_COLUMN, 1) != 0,
                new GlassToggle.Listener() {
                    @Override
                    public void onChanged(boolean on) {
                        save(activity, activity.getSharedPreferences(PREFS, 0),
                                NotifCenter.BLUR_COLUMN, on ? 1 : 0);
                    }
                });
        // 2.53: the notification center's app icons (One UI's, or pictures of one's own).
        NcIcons.mainRow(activity, rows, nc.card);
    }

    static boolean build(final SettingsActivity activity, final Rows rows, Page page) {
        if (NcIcons.build(activity, rows, page)) return true;
        if (page == null || !PAGE.equals(page.id)) return false;
        final Text t = text(rows);
        final SharedPreferences p = activity.getSharedPreferences(PREFS, 0);
        LinearLayout c = page.content;

        Rows.Section main = rows.section(c, null, t.intro);
        rows.toggleRow(main.card, t.vibration, null, p.getInt(ON, 1) != 0,
                new GlassToggle.Listener() {
                    @Override
                    public void onChanged(boolean on) {
                        save(activity, p, ON, on ? 1 : 0);
                        TextView v = mainValue.get();
                        if (v != null) v.setText(on ? t.on : t.off);
                        if (on) tryIt(activity, p);
                    }
                });

        Rows.Section feel = rows.section(c, t.feelHeader, t.feelFooter);
        GlassSegmented style = new GlassSegmented(rows.ui,
                new String[]{t.stylePage, t.styleClick, t.styleTick},
                clamp(p.getInt(STYLE, STYLE_PAGE), 0, 2));
        style.setContentDescription(t.feelHeader);
        style.setListener(new GlassSegmented.Listener() {
            @Override
            public void onSelected(int index) {
                save(activity, p, STYLE, index);
                tryIt(activity, p);
            }
        });
        rows.cell(feel.card, style);
        GlassSlider strength = new GlassSlider(rows.ui, STRENGTH_MIN, STRENGTH_MAX,
                clamp(p.getInt(STRENGTH, STRENGTH_DEFAULT), STRENGTH_MIN, STRENGTH_MAX));
        final Rows.SliderCell cell = rows.sliderCell(feel.card, t.strength, strength);
        if (cell != null && cell.value != null) {
            cell.value.setText(percent(p.getInt(STRENGTH, STRENGTH_DEFAULT)));
        }
        strength.setListener(new GlassSlider.Listener() {
            @Override
            public void onChanged(int value, boolean done) {
                if (cell != null && cell.value != null) cell.value.setText(percent(value));
                if (done) {
                    save(activity, p, STRENGTH, value);
                    tryIt(activity, p);
                }
            }
        });

        Rows.Section touch = rows.section(c, null, t.touchFooter);
        rows.toggleRow(touch.card, t.touch, null, p.getInt(TOUCH, 1) != 0,
                new GlassToggle.Listener() {
                    @Override
                    public void onChanged(boolean on) {
                        save(activity, p, TOUCH, on ? 1 : 0);
                    }
                });

        Rows.Section test = rows.section(c, null, t.tryFooter);
        rows.actionRow(test.card, t.tryIt, false, new Runnable() {
            @Override
            public void run() {
                tryIt(activity, p);
            }
        });
        return true;
    }

    private static void save(Context context, SharedPreferences p, String key, int value) {
        p.edit().putInt(key, value).commit();
        try {
            context.getContentResolver().notifyChange(SETTINGS, null);
        } catch (Throwable ignored) {
            // System UI reads them when Control Center opens next.
        }
    }

    /** System UI plays the vibration as set now, once (the app itself may not vibrate). */
    private static void tryIt(Context context, SharedPreferences p) {
        try {
            context.sendBroadcast(new Intent(ACTION_TRY).setPackage("com.android.systemui")
                    .putExtra(EXTRA_STYLE, p.getInt(STYLE, STYLE_PAGE))
                    .putExtra(EXTRA_STRENGTH, p.getInt(STRENGTH, STRENGTH_DEFAULT)));
        } catch (Throwable ignored) {
            // Nothing to feel then.
        }
    }

    private static int clamp(int v, int min, int max) {
        return Math.max(min, Math.min(max, v));
    }

    private static String percent(int v) {
        return String.format(Locale.getDefault(), "%d %%", v);
    }

    // ---- Text, in the app's own languages (it chooses its language itself).

    private static final class Text {
        String title, on, off, vibration, intro, feelHeader, feelFooter, stylePage, styleClick,
                styleTick, strength, touch, touchFooter, tryIt, tryFooter, center, centerFooter, ccBlur;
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
                t.title = "Вибрация";
                t.on = "Вкл.";
                t.off = "Выкл.";
                t.vibration = "Вибрация при перелистывании";
                t.intro = "Отклик, когда колонка страниц справа выбирает другую страницу.";
                t.feelHeader = "Отклик";
                t.feelFooter = "Страница — мягкая волна, как перелистывание книги. Щелчок — "
                        + "короткий толчок. Тик — самый лёгкий.";
                t.stylePage = "Страница";
                t.styleClick = "Щелчок";
                t.styleTick = "Тик";
                t.strength = "Сила";
                t.touch = "При касании колонки";
                t.touchFooter = "Отклик сразу, как палец касается колонки, даже на текущей "
                        + "странице (на сердечке после открытия панели).";
                t.tryIt = "Проверить";
                t.tryFooter = "Сила вибрации в настройках One UI тоже влияет на отклик.";
                t.center = "Центр уведомлений iOS";
                t.ccBlur = "Размытие как в пункте управления";
                t.centerFooter = "Шторка уведомлений как центр уведомлений iOS 26: время и дата, «Приоритет» и «Недавние», плеер и стеклянные карточки. Размытие как в пункте управления: фон центра размыт и затемнён так же, как у пункта управления, и следует его настройке фона (системное размытие или снимок экрана). Выключите его — будет фон из концепта (сильнее размыт, затемнён сверху вниз). Выключите центр, чтобы вернуть уведомления One UI.";
                break;
            case "es":
                t.title = "Vibración";
                t.on = "Sí";
                t.off = "No";
                t.vibration = "Vibrar al pasar páginas";
                t.intro = "Un toque cada vez que la columna de la derecha elige otra página.";
                t.feelHeader = "Respuesta";
                t.feelFooter = "Página: una ola suave, como pasar la hoja de un libro. Clic: "
                        + "un toque corto. Tic: el más ligero.";
                t.stylePage = "Página";
                t.styleClick = "Clic";
                t.styleTick = "Tic";
                t.strength = "Intensidad";
                t.touch = "Al tocar la columna";
                t.touchFooter = "Responde en cuanto el dedo toca la columna, también en la "
                        + "página actual (el corazón al abrir el panel).";
                t.tryIt = "Probar";
                t.tryFooter = "La intensidad de vibración de One UI también influye.";
                t.center = "Centro de notificaciones iOS";
                t.ccBlur = "Desenfoque como en el Centro de control";
                t.centerFooter = "El panel de notificaciones como el de iOS 26: hora y fecha, «Prioridad» y «Recientes», el reproductor y tarjetas de cristal. Desenfoque como en el Centro de control: el mismo fondo que el Centro de control y su ajuste de fondo. Desactívalo para el fondo del concepto. Desactiva el centro para volver a las de One UI.";
                break;
            case "pt":
                t.title = "Vibração";
                t.on = "Sim";
                t.off = "Não";
                t.vibration = "Vibrar ao trocar de página";
                t.intro = "Um toque cada vez que a coluna à direita escolhe outra página.";
                t.feelHeader = "Resposta";
                t.feelFooter = "Página: uma onda suave, como virar a folha de um livro. "
                        + "Clique: um toque curto. Tique: o mais leve.";
                t.stylePage = "Página";
                t.styleClick = "Clique";
                t.styleTick = "Tique";
                t.strength = "Intensidade";
                t.touch = "Ao tocar a coluna";
                t.touchFooter = "Responde assim que o dedo toca a coluna, também na página "
                        + "atual (o coração ao abrir o painel).";
                t.tryIt = "Testar";
                t.tryFooter = "A intensidade de vibração do One UI também influi.";
                t.center = "Central de notificações iOS";
                t.ccBlur = "Desfoque como na Central de controle";
                t.centerFooter = "O painel de notificações como o do iOS 26: hora e data, «Prioridade» e «Recentes», o player e cartões de vidro. Desfoque como na Central de controle: o mesmo fundo da Central de controle e o seu ajuste de fundo. Desative para o fundo do conceito. Desative a central para voltar às do One UI.";
                break;
            case "in":
            case "id":
                t.title = "Getaran";
                t.on = "Aktif";
                t.off = "Nonaktif";
                t.vibration = "Getar saat ganti halaman";
                t.intro = "Sentuhan getar setiap kali kolom di kanan memilih halaman lain.";
                t.feelHeader = "Respons";
                t.feelFooter = "Halaman: gelombang lembut, seperti membalik halaman buku. "
                        + "Klik: satu ketukan pendek. Tik: yang paling ringan.";
                t.stylePage = "Halaman";
                t.styleClick = "Klik";
                t.styleTick = "Tik";
                t.strength = "Kekuatan";
                t.touch = "Saat menyentuh kolom";
                t.touchFooter = "Merespons begitu jari menyentuh kolom, juga di halaman yang "
                        + "sedang tampil (hati saat panel dibuka).";
                t.tryIt = "Coba";
                t.tryFooter = "Kekuatan getar di pengaturan One UI juga berpengaruh.";
                t.center = "Pusat Notifikasi iOS";
                t.ccBlur = "Buram seperti Pusat Kontrol";
                t.centerFooter = "Panel notifikasi seperti iOS 26: jam dan tanggal, «Prioritas» dan «Terbaru», pemutar, dan kartu kaca. Buram seperti Pusat Kontrol: latar sama seperti Pusat Kontrol dan mengikuti pengaturan latarnya. Matikan untuk latar konsep. Matikan pusat untuk kembali ke One UI.";
                break;
            case "ar":
                t.title = "الاهتزاز";
                t.on = "تشغيل";
                t.off = "إيقاف";
                t.vibration = "الاهتزاز عند تقليب الصفحات";
                t.intro = "لمسة اهتزاز كلما اختار العمود على اليمين صفحة أخرى.";
                t.feelHeader = "الاستجابة";
                t.feelFooter = "صفحة: موجة ناعمة مثل تقليب صفحة كتاب. نقرة: لمسة قصيرة. "
                        + "تكة: الأخف.";
                t.stylePage = "صفحة";
                t.styleClick = "نقرة";
                t.styleTick = "تكة";
                t.strength = "القوة";
                t.touch = "عند لمس العمود";
                t.touchFooter = "يستجيب بمجرد أن يلمس الإصبع العمود، حتى في الصفحة الحالية "
                        + "(القلب عند فتح اللوحة).";
                t.tryIt = "تجربة";
                t.tryFooter = "قوة الاهتزاز في إعدادات One UI تؤثر أيضًا.";
                t.center = "مركز الإشعارات iOS";
                t.ccBlur = "تمويه مثل مركز التحكم";
                t.centerFooter = "لوحة الإشعارات مثل iOS 26: الوقت والتاريخ و«الأولوية» و«الأحدث» والمشغل وبطاقات زجاجية. تمويه مثل مركز التحكم: نفس خلفية مركز التحكم وإعداد خلفيته. أوقفه لخلفية التصميم الأصلي. أوقف المركز للعودة إلى One UI.";
                break;
            default:
                t.title = "Vibration";
                t.on = "On";
                t.off = "Off";
                t.vibration = "Vibrate When Paging";
                t.intro = "A light touch each time the column on the right picks another page.";
                t.feelHeader = "Feel";
                t.feelFooter = "Page: a soft swell, like turning a book's page. Click: one short "
                        + "tap. Tick: the lightest.";
                t.stylePage = "Page";
                t.styleClick = "Click";
                t.styleTick = "Tick";
                t.strength = "Strength";
                t.touch = "On Touching the Column";
                t.touchFooter = "At once as the finger lands on the column, on the page already "
                        + "shown as well (the heart as the panel opens).";
                t.tryIt = "Try";
                t.tryFooter = "One UI's vibration intensity also scales it.";
                t.center = "iOS Notification Center";
                t.ccBlur = "Blur Like Control Center";
                t.centerFooter = "The notification panel as iOS 26's Notification Center: the time and date, Priority and Recent, the player and glass cards. Blur Like Control Center: the same background as Control Center, following its Background setting (system blur or screen capture); off, the concept's stronger blur with its top-to-bottom dimming. Turn the center off for One UI's notifications.";
                break;
        }
        return t;
    }
}