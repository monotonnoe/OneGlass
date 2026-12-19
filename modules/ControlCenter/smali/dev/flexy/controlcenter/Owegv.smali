.class final Ldev/flexy/controlcenter/Owegv;
.super Ljava/lang/Object;
.source "Owegv.java"


# static fields
.field static final GET:Ljava/lang/String; = "owegv_get"

.field static final K_CODE:Ljava/lang/String; = "owegv_code"

.field static final K_LICENSE:Ljava/lang/String; = "owegv_license"

.field static final K_LOG:Ljava/lang/String; = "owegv_log"

.field static final K_PRESET:Ljava/lang/String; = "owegv_preset"

.field static final K_REQUEST:Ljava/lang/String; = "owegv_request"

.field static final K_REQUEST_CODE:Ljava/lang/String; = "owegv_request_code"

.field static final K_STATUS:Ljava/lang/String; = "owegv_status"

.field static final PICK_LICENSE:I = 0x4f57

.field private static final PREFS:Ljava/lang/String; = "controlcenter"

.field static final PUT:Ljava/lang/String; = "owegv_put"

.field private static final STYLES:[Ljava/lang/String;

.field static final ST_ERROR:Ljava/lang/String; = "error"

.field static final ST_READY:Ljava/lang/String; = "ready"

.field static final ST_REQUEST:Ljava/lang/String; = "request"

.field private static final SYSTEMUI:Ljava/lang/String; = "com.android.systemui"

.field static final URI:Landroid/net/Uri;

.field private static appContext:Landroid/content/Context;

.field private static loaded:Ljava/lang/String;

.field static volatile preset:I

.field private static worker:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 55
    const-string v0, "content://dev.flexy.controlcenter.settings/owegv"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/Owegv;->URI:Landroid/net/Uri;

    .line 107
    const/4 v0, 0x1

    sput v0, Ldev/flexy/controlcenter/Owegv;->preset:I

    .line 455
    const-string v0, "Frosted"

    const-string v1, "Dark"

    const-string v2, "Owegv"

    const-string v3, "Liquid"

    const-string v4, "Clear"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/Owegv;->STYLES:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/app/Activity;Landroid/widget/TextView;)V
    .registers 2

    .line 40
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/Owegv;->chooseStyle(Landroid/app/Activity;Landroid/widget/TextView;)V

    return-void
.end method

.method static synthetic access$100(Landroid/content/Context;)Ljava/lang/String;
    .registers 1

    .line 40
    invoke-static {p0}, Ldev/flexy/controlcenter/Owegv;->longStatus(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Landroid/content/Context;)Ljava/lang/String;
    .registers 1

    .line 40
    invoke-static {p0}, Ldev/flexy/controlcenter/Owegv;->shortStatus(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 40
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/Owegv;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$400(Landroid/content/Context;)V
    .registers 1

    .line 40
    invoke-static {p0}, Ldev/flexy/controlcenter/Owegv;->notifySystemUi(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$500(Landroid/app/Activity;)V
    .registers 1

    .line 40
    invoke-static {p0}, Ldev/flexy/controlcenter/Owegv;->send(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic access$600(Landroid/app/Activity;)V
    .registers 1

    .line 40
    invoke-static {p0}, Ldev/flexy/controlcenter/Owegv;->chooseLicense(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic access$700(Landroid/content/Context;)Ljava/lang/String;
    .registers 1

    .line 40
    invoke-static {p0}, Ldev/flexy/controlcenter/Owegv;->styleLine(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$800(Landroid/app/Activity;)V
    .registers 1

    .line 40
    invoke-static {p0}, Ldev/flexy/controlcenter/Owegv;->pickFile(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic access$900(Landroid/app/Activity;)V
    .registers 1

    .line 40
    invoke-static {p0}, Ldev/flexy/controlcenter/Owegv;->pasteLicense(Landroid/app/Activity;)V

    return-void
.end method

.method private static agslStatus(Landroid/content/Context;)Ljava/lang/String;
    .registers 8

    .line 319
    const-string v0, "controlcenter"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 320
    const-string v0, "owegv_code"

    const-string v2, ""

    invoke-interface {p0, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 321
    const-string v3, "owegv_license"

    invoke-interface {p0, v3, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 322
    const-string v4, "owegv_request"

    invoke-interface {p0, v4, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 323
    const-string v5, "owegv_status"

    invoke-interface {p0, v5, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 324
    const-string v6, "owegv_log"

    invoke-interface {p0, v6, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 325
    const-string v2, "error"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_68

    .line 326
    nop

    .line 327
    const/16 v0, 0xa

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 328
    if-lez v0, :cond_3c

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 329
    :cond_3c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u041e\u0448\u0438\u0431\u043a\u0430: "

    const-string v2, "Error: "

    invoke-static {v1, v2}, Ldev/flexy/controlcenter/Owegv;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\n\n"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 330
    const-string v0, "\u00ab\u041e\u0442\u043f\u0440\u0430\u0432\u0438\u0442\u044c\u00bb \u043f\u043e\u0434\u0435\u043b\u0438\u0442\u0441\u044f \u043f\u043e\u043b\u043d\u044b\u043c \u043b\u043e\u0433\u043e\u043c \u0434\u043b\u044f \u0432\u043b\u0430\u0434\u0435\u043b\u044c\u0446\u0430 SDK."

    const-string v1, "\u201cSend\u201d shares the full log for the SDK owner."

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Owegv;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 329
    return-object p0

    .line 333
    :cond_68
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result p0

    if-lez p0, :cond_88

    .line 334
    const-string p0, "ready"

    invoke-virtual {p0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7f

    const-string p0, "\u041b\u0438\u0446\u0435\u043d\u0437\u0438\u044f \u0430\u043a\u0442\u0438\u0432\u043d\u0430. \u0420\u0430\u0431\u043e\u0442\u0430\u0435\u0442 \u043e\u0444\u043b\u0430\u0439\u043d."

    const-string v0, "Licence active. Works offline."

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/Owegv;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 336
    :cond_7f
    const-string p0, "\u041b\u0438\u0446\u0435\u043d\u0437\u0438\u044f \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0430. \u041e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u041f\u0443\u043d\u043a\u0442 \u0443\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u0438\u044f, \u0447\u0442\u043e\u0431\u044b System UI \u0435\u0451 \u0437\u0430\u0433\u0440\u0443\u0437\u0438\u043b."

    const-string v0, "Licence saved. Open Control Center so System UI loads it."

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/Owegv;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 339
    :cond_88
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result p0

    if-lez p0, :cond_97

    .line 340
    const-string p0, "\u0417\u0430\u043f\u0440\u043e\u0441 \u0433\u043e\u0442\u043e\u0432. \u041d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u041e\u0442\u043f\u0440\u0430\u0432\u0438\u0442\u044c\u00bb \u0438 \u043f\u0435\u0440\u0435\u0448\u043b\u0438\u0442\u0435 request.json \u0432\u043b\u0430\u0434\u0435\u043b\u044c\u0446\u0443 SDK. \u041a\u043e\u0433\u0434\u0430 \u043e\u043d \u043f\u0440\u0438\u0448\u043b\u0451\u0442 license.json, \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u041b\u0438\u0446\u0435\u043d\u0437\u0438\u044f\u2026\u00bb \u0438 \u0432\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u0444\u0430\u0439\u043b."

    const-string v0, "Request ready. Tap \u201cSend\u201d and forward request.json to the SDK owner. When the licence arrives, tap \u201cLicence\u2026\u201d and pick the file."

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/Owegv;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 345
    :cond_97
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p0

    if-lez p0, :cond_a6

    .line 346
    const-string p0, "\u041a\u043e\u0434 \u0441\u043e\u0445\u0440\u0430\u043d\u0451\u043d. \u041e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u041f\u0443\u043d\u043a\u0442 \u0443\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u0438\u044f \u043e\u0434\u0438\u043d \u0440\u0430\u0437: System UI \u0441\u043e\u0437\u0434\u0430\u0441\u0442 \u0437\u0430\u043f\u0440\u043e\u0441 \u0441\u0432\u043e\u0438\u043c \u0430\u043f\u043f\u0430\u0440\u0430\u0442\u043d\u044b\u043c \u043a\u043b\u044e\u0447\u043e\u043c. \u041f\u043e\u0442\u043e\u043c \u0432\u0435\u0440\u043d\u0438\u0442\u0435\u0441\u044c \u0441\u044e\u0434\u0430."

    const-string v0, "Code saved. Open Control Center once: System UI makes the request with its hardware key. Then come back here."

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/Owegv;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 351
    :cond_a6
    const-string p0, "\u0412\u0432\u0435\u0434\u0438\u0442\u0435 \u043a\u043e\u0434 \u0430\u043a\u0442\u0438\u0432\u0430\u0446\u0438\u0438 \u043e\u0442 \u0432\u043b\u0430\u0434\u0435\u043b\u044c\u0446\u0430 SDK \u0438 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0421\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c\u00bb."

    const-string v0, "Enter the activation code from the SDK owner and tap \u201cSave\u201d."

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/Owegv;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static call(Landroid/content/ContentProvider;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    .registers 13

    .line 64
    invoke-virtual {p0}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object p2

    .line 65
    const/4 v0, 0x0

    if-nez p2, :cond_8

    return-object v0

    .line 66
    :cond_8
    const-string v1, "controlcenter"

    const/4 v2, 0x0

    invoke-virtual {p2, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 67
    const-string v3, "owegv_get"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v4, "com.android.systemui"

    if-eqz v3, :cond_76

    .line 68
    invoke-static {p0}, Ldev/flexy/controlcenter/Owegv;->caller(Landroid/content/ContentProvider;)Ljava/lang/String;

    move-result-object p0

    .line 69
    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2e

    invoke-virtual {p2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2e

    return-object v0

    .line 70
    :cond_2e
    new-instance p0, Landroid/os/Bundle;

    invoke-direct {p0}, Landroid/os/Bundle;-><init>()V

    .line 71
    const-string p1, "owegv_code"

    const-string p2, ""

    invoke-interface {v1, p1, p2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p0, p1, p3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 72
    const-string p1, "owegv_license"

    invoke-interface {v1, p1, p2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p0, p1, p3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 73
    const-string p1, "owegv_request_code"

    invoke-interface {v1, p1, p2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p0, p1, p3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 74
    const-string p1, "owegv_status"

    invoke-interface {v1, p1, p2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p0, p1, p3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 75
    const-string p1, "owegv_preset"

    const/4 p3, 0x1

    invoke-interface {v1, p1, p3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p3

    invoke-virtual {p0, p1, p3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 76
    const-string p1, "owegv_gpu_license"

    invoke-interface {v1, p1, p2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p0, p1, p3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 77
    const-string p1, "owegv_gpu_status"

    invoke-interface {v1, p1, p2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 78
    return-object p0

    .line 80
    :cond_76
    const-string v3, "owegv_put"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_c5

    if-eqz p3, :cond_c5

    .line 81
    invoke-static {p0}, Ldev/flexy/controlcenter/Owegv;->caller(Landroid/content/ContentProvider;)Ljava/lang/String;

    move-result-object p0

    .line 82
    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_95

    invoke-virtual {p2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_95

    return-object v0

    .line 83
    :cond_95
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 84
    const-string v7, "owegv_gpu_status"

    const-string v8, "owegv_gpu_log"

    const-string v3, "owegv_request"

    const-string v4, "owegv_request_code"

    const-string v5, "owegv_status"

    const-string v6, "owegv_log"

    filled-new-array/range {v3 .. v8}, [Ljava/lang/String;

    move-result-object p1

    .line 85
    nop

    :goto_aa
    const/4 p2, 0x6

    if-ge v2, p2, :cond_bf

    aget-object p2, p1, v2

    .line 86
    invoke-virtual {p3, p2}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_bc

    invoke-virtual {p3, p2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, p2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 85
    :cond_bc
    add-int/lit8 v2, v2, 0x1

    goto :goto_aa

    .line 88
    :cond_bf
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 89
    sget-object p0, Landroid/os/Bundle;->EMPTY:Landroid/os/Bundle;

    return-object p0

    .line 91
    :cond_c5
    return-object v0
.end method

.method private static caller(Landroid/content/ContentProvider;)Ljava/lang/String;
    .registers 1

    .line 96
    :try_start_0
    invoke-virtual {p0}, Landroid/content/ContentProvider;->getCallingPackage()Ljava/lang/String;

    move-result-object p0
    :try_end_4
    .catchall {:try_start_0 .. :try_end_4} :catchall_5

    return-object p0

    .line 97
    :catchall_5
    move-exception p0

    .line 98
    const/4 p0, 0x0

    return-object p0
.end method

.method private static chooseLicense(Landroid/app/Activity;)V
    .registers 4

    .line 565
    const-string v0, "\u0412\u044b\u0431\u0440\u0430\u0442\u044c \u0444\u0430\u0439\u043b"

    const-string v1, "Choose file"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Owegv;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u0412\u0441\u0442\u0430\u0432\u0438\u0442\u044c \u0438\u0437 \u0431\u0443\u0444\u0435\u0440\u0430"

    const-string v2, "Paste from clipboard"

    invoke-static {v1, v2}, Ldev/flexy/controlcenter/Owegv;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 566
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 567
    const-string v2, "license.json / gpu-license.json"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Ldev/flexy/controlcenter/Owegv$10;

    invoke-direct {v2, p0}, Ldev/flexy/controlcenter/Owegv$10;-><init>(Landroid/app/Activity;)V

    .line 568
    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 575
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 576
    return-void
.end method

.method private static chooseStyle(Landroid/app/Activity;Landroid/widget/TextView;)V
    .registers 10

    .line 469
    const-string v0, "\u0412\u044b\u043a\u043b. (\u0448\u0442\u0430\u0442\u043d\u043e\u0435 \u0441\u0442\u0435\u043a\u043b\u043e)"

    const-string v1, "Off (stock glass)"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Owegv;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 470
    const-string v0, "\u041a\u0430\u043a \u0443 Owegv (\u043f\u0440\u0438\u043c\u0435\u0440 \u0438\u0437 \u0438\u043d\u0441\u0442\u0440\u0443\u043a\u0446\u0438\u0438)"

    const-string v1, "As Owegv (guide example)"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Owegv;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget-object v0, Ldev/flexy/controlcenter/Owegv;->STYLES:[Ljava/lang/String;

    const/4 v1, 0x1

    aget-object v4, v0, v1

    sget-object v0, Ldev/flexy/controlcenter/Owegv;->STYLES:[Ljava/lang/String;

    const/4 v5, 0x2

    aget-object v5, v0, v5

    sget-object v0, Ldev/flexy/controlcenter/Owegv;->STYLES:[Ljava/lang/String;

    const/4 v6, 0x3

    aget-object v6, v0, v6

    sget-object v0, Ldev/flexy/controlcenter/Owegv;->STYLES:[Ljava/lang/String;

    const/4 v7, 0x4

    aget-object v7, v0, v7

    filled-new-array/range {v2 .. v7}, [Ljava/lang/String;

    move-result-object v0

    .line 471
    const-string v2, "controlcenter"

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v4, "owegv_preset"

    invoke-interface {v2, v4, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 472
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 473
    const-string v4, "\u0421\u0442\u0435\u043a\u043b\u043e \u0441\u0442\u0440\u043e\u043a\u0438 \u043f\u043e\u0438\u0441\u043a\u0430"

    const-string v5, "Search field glass"

    invoke-static {v4, v5}, Ldev/flexy/controlcenter/Owegv;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    .line 474
    const/4 v4, 0x5

    invoke-static {v4, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    new-instance v3, Ldev/flexy/controlcenter/Owegv$9;

    invoke-direct {v3, p0, p1}, Ldev/flexy/controlcenter/Owegv$9;-><init>(Landroid/app/Activity;Landroid/widget/TextView;)V

    invoke-virtual {v2, v0, v1, v3}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 484
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 485
    return-void
.end method

.method static describe(Ljava/lang/Throwable;)Ljava/lang/String;
    .registers 4

    .line 228
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 229
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ": "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 230
    const-string v1, "\n\nAndroid "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 231
    const-string v2, " (API "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "), "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 232
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 233
    invoke-static {p0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 234
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static gpuStatus(Landroid/content/Context;)Ljava/lang/String;
    .registers 9

    .line 276
    const-string v0, "controlcenter"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 277
    const-string v2, "owegv_gpu_status"

    const-string v3, ""

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 278
    const-string v4, "owegv_gpu_license"

    invoke-interface {v0, v4, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-gtz v4, :cond_28

    .line 279
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v4

    invoke-static {v4}, Ldev/flexy/controlcenter/OwegvGpu;->assetLicense(Landroid/content/res/AssetManager;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_26

    goto :goto_28

    :cond_26
    move v4, v1

    goto :goto_29

    :cond_28
    :goto_28
    const/4 v4, 0x1

    .line 280
    :goto_29
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\n\nGPU SDK: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 281
    const-string v6, "ready"

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_44

    .line 282
    const-string v0, "\u043b\u0438\u0446\u0435\u043d\u0437\u0438\u044f \u0430\u043a\u0442\u0438\u0432\u043d\u0430, \u0441\u0442\u0435\u043a\u043b\u043e \u043f\u043e\u0438\u0441\u043a\u0430 \u0440\u0438\u0441\u0443\u0435\u0442 Vulkan."

    const-string v1, "licence active, Vulkan draws the search glass."

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Owegv;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_87

    .line 283
    :cond_44
    const-string v7, "error"

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_6e

    .line 284
    const-string v4, "owegv_gpu_log"

    invoke-interface {v0, v4, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 285
    const/16 v3, 0xa

    invoke-virtual {v0, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    .line 286
    const-string v4, "\u043e\u0448\u0438\u0431\u043a\u0430: "

    const-string v7, "error: "

    invoke-static {v4, v7}, Ldev/flexy/controlcenter/Owegv;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    if-lez v3, :cond_6a

    invoke-virtual {v0, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    :cond_6a
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 287
    goto :goto_87

    :cond_6e
    if-eqz v4, :cond_7c

    .line 288
    const-string v0, "\u043b\u0438\u0446\u0435\u043d\u0437\u0438\u044f \u0435\u0441\u0442\u044c. \u041e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u041f\u0443\u043d\u043a\u0442 \u0443\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u0438\u044f."

    const-string v1, "licence found. Open Control Center."

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Owegv;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_87

    .line 290
    :cond_7c
    const-string v0, "\u043d\u0435\u0442 gpu-license.json. \u0414\u043b\u044f \u043d\u0435\u0451 \u0432\u043b\u0430\u0434\u0435\u043b\u044c\u0446\u0443 SDK \u043d\u0443\u0436\u043d\u044b:"

    const-string v1, "no gpu-license.json. The SDK owner needs:"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Owegv;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 293
    :goto_87
    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b4

    .line 294
    const-string v0, "\n"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\u043f\u0430\u043a\u0435\u0442 "

    const-string v2, "package "

    invoke-static {v1, v2}, Ldev/flexy/controlcenter/Owegv;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 295
    const-string v1, "\nSHA-256: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Ldev/flexy/controlcenter/Owegv;->signer(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 297
    :cond_b4
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static install(Landroid/content/Context;)V
    .registers 6

    .line 113
    const-string v0, "owegv"

    :try_start_2
    sget-object v1, Ldev/flexy/controlcenter/Owegv;->worker:Landroid/os/Handler;

    if-eqz v1, :cond_7

    return-void

    .line 114
    :cond_7
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 115
    if-eqz v1, :cond_e

    move-object p0, v1

    .line 116
    :cond_e
    sput-object p0, Ldev/flexy/controlcenter/Owegv;->appContext:Landroid/content/Context;

    .line 117
    new-instance v1, Landroid/os/HandlerThread;

    invoke-direct {v1, v0}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 118
    invoke-virtual {v1}, Landroid/os/HandlerThread;->start()V

    .line 119
    new-instance v2, Landroid/os/Handler;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v2, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v2, Ldev/flexy/controlcenter/Owegv;->worker:Landroid/os/Handler;

    .line 120
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v2, Ldev/flexy/controlcenter/Owegv;->URI:Landroid/net/Uri;

    new-instance v3, Ldev/flexy/controlcenter/Owegv$1;

    sget-object v4, Ldev/flexy/controlcenter/Owegv;->worker:Landroid/os/Handler;

    invoke-direct {v3, v4, p0}, Ldev/flexy/controlcenter/Owegv$1;-><init>(Landroid/os/Handler;Landroid/content/Context;)V

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 126
    sget-object v1, Ldev/flexy/controlcenter/Owegv;->worker:Landroid/os/Handler;

    new-instance v2, Ldev/flexy/controlcenter/Owegv$2;

    invoke-direct {v2, p0}, Ldev/flexy/controlcenter/Owegv$2;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_3e
    .catchall {:try_start_2 .. :try_end_3e} :catchall_3f

    .line 134
    goto :goto_43

    .line 132
    :catchall_3f
    move-exception p0

    .line 133
    invoke-static {v0, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 135
    :goto_43
    return-void
.end method

.method private static longStatus(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    .line 315
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Ldev/flexy/controlcenter/Owegv;->agslStatus(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Ldev/flexy/controlcenter/Owegv;->gpuStatus(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static mainRow(Landroid/app/Activity;Ldev/flexy/controlcenter/Rows;Landroid/widget/LinearLayout;)V
    .registers 11

    .line 249
    const/4 v0, 0x1

    :try_start_1
    new-array v0, v0, [Landroid/widget/TextView;

    .line 250
    const/4 v1, 0x0

    invoke-virtual {p1, p2, v1, v1}, Ldev/flexy/controlcenter/Rows;->section(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Ldev/flexy/controlcenter/Rows$Section;

    move-result-object p2

    .line 251
    iget-object v2, p2, Ldev/flexy/controlcenter/Rows$Section;->card:Ldev/flexy/controlcenter/Rows$Card;

    const-string v4, "sparkles"

    const-string v5, "Glass by Owegv"

    .line 252
    invoke-static {p0}, Ldev/flexy/controlcenter/Owegv;->shortStatus(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ldev/flexy/controlcenter/Owegv$4;

    invoke-direct {v7, p0, v0}, Ldev/flexy/controlcenter/Owegv$4;-><init>(Landroid/app/Activity;[Landroid/widget/TextView;)V

    .line 251
    const v3, -0xa1a31a

    move-object v1, p1

    invoke-virtual/range {v1 .. v7}, Ldev/flexy/controlcenter/Rows;->navRow(Ldev/flexy/controlcenter/Rows$Card;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Ldev/flexy/controlcenter/Rows$Row;

    move-result-object p0

    .line 258
    if-eqz p0, :cond_26

    iget-object p0, p0, Ldev/flexy/controlcenter/Rows$Row;->value:Landroid/widget/TextView;

    const/4 p1, 0x0

    aput-object p0, v0, p1
    :try_end_26
    .catchall {:try_start_1 .. :try_end_26} :catchall_27

    .line 261
    :cond_26
    goto :goto_2d

    .line 259
    :catchall_27
    move-exception p0

    .line 260
    const-string p1, "owegv"

    invoke-static {p1, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 262
    :goto_2d
    return-void
.end method

.method private static notifySystemUi(Landroid/content/Context;)V
    .registers 3

    .line 489
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    sget-object v0, Ldev/flexy/controlcenter/Owegv;->URI:Landroid/net/Uri;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V
    :try_end_a
    .catchall {:try_start_0 .. :try_end_a} :catchall_b

    .line 492
    goto :goto_11

    .line 490
    :catchall_b
    move-exception p0

    .line 491
    const-string v0, "owegv"

    invoke-static {v0, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 493
    :goto_11
    return-void
.end method

.method static onResult(Landroid/app/Activity;IILandroid/content/Intent;)Z
    .registers 9

    .line 594
    const/16 v0, 0x4f57

    const/4 v1, 0x0

    if-eq p1, v0, :cond_6

    return v1

    .line 595
    :cond_6
    const/4 p1, -0x1

    const/4 v0, 0x1

    if-ne p2, p1, :cond_73

    if-eqz p3, :cond_73

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-nez p1, :cond_13

    goto :goto_73

    .line 596
    :cond_13
    nop

    .line 598
    const/4 p1, 0x0

    :try_start_15
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p2

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p2
    :try_end_21
    .catchall {:try_start_15 .. :try_end_21} :catchall_55

    .line 599
    if-eqz p2, :cond_54

    .line 601
    :try_start_23
    new-instance p3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 602
    const/16 v2, 0x2000

    new-array v2, v2, [B

    .line 604
    :cond_2c
    invoke-virtual {p2, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_3d

    .line 605
    invoke-virtual {p3, v2, v1, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 606
    invoke-virtual {p3}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v3

    const/high16 v4, 0x100000

    if-le v3, v4, :cond_2c

    .line 608
    :cond_3d
    new-instance v1, Ljava/lang/String;

    invoke-virtual {p3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p3

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, p3, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_48
    .catchall {:try_start_23 .. :try_end_48} :catchall_4f

    .line 610
    :try_start_48
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V
    :try_end_4b
    .catchall {:try_start_48 .. :try_end_4b} :catchall_4d

    .line 611
    move-object p1, v1

    goto :goto_54

    .line 613
    :catchall_4d
    move-exception p1

    goto :goto_58

    .line 610
    :catchall_4f
    move-exception p3

    :try_start_50
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V

    .line 611
    throw p3
    :try_end_54
    .catchall {:try_start_50 .. :try_end_54} :catchall_55

    .line 615
    :cond_54
    :goto_54
    goto :goto_5e

    .line 613
    :catchall_55
    move-exception p2

    move-object v1, p1

    move-object p1, p2

    .line 614
    :goto_58
    const-string p2, "owegv"

    invoke-static {p2, p1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    move-object p1, v1

    .line 616
    :goto_5e
    if-nez p1, :cond_63

    const-string p1, ""

    goto :goto_67

    :cond_63
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 617
    :goto_67
    const-string p2, "\u0412 \u0444\u0430\u0439\u043b\u0435 \u043d\u0435\u0442 \u043b\u0438\u0446\u0435\u043d\u0437\u0438\u0438: \u043d\u0443\u0436\u0435\u043d license.json \u043e\u0442 \u0432\u043b\u0430\u0434\u0435\u043b\u044c\u0446\u0430 SDK."

    const-string p3, "The file has no licence: pick the license.json from the SDK owner."

    invoke-static {p2, p3}, Ldev/flexy/controlcenter/Owegv;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 616
    invoke-static {p0, p1, p2}, Ldev/flexy/controlcenter/Owegv;->saveLicense(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)Z

    .line 619
    return v0

    .line 595
    :cond_73
    :goto_73
    return v0
.end method

.method static open(Landroid/app/Activity;Landroid/widget/TextView;)V
    .registers 11

    .line 356
    const-string v0, "controlcenter"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 357
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    const/high16 v3, 0x41a00000    # 20.0f

    mul-float/2addr v2, v3

    float-to-int v2, v2

    .line 359
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 360
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 361
    div-int/lit8 v5, v2, 0x2

    invoke-virtual {v3, v2, v5, v2, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 363
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 364
    const/high16 v7, 0x41600000    # 14.0f

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 365
    invoke-static {p0}, Ldev/flexy/controlcenter/Owegv;->longStatus(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 366
    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 367
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 369
    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 370
    const/high16 v8, 0x41800000    # 16.0f

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 371
    div-int/lit8 v2, v2, 0x4

    invoke-virtual {v7, v1, v5, v1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 372
    invoke-static {p0}, Ldev/flexy/controlcenter/Owegv;->styleLine(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 373
    new-instance v1, Ldev/flexy/controlcenter/Owegv$5;

    invoke-direct {v1, p0, v7}, Ldev/flexy/controlcenter/Owegv$5;-><init>(Landroid/app/Activity;Landroid/widget/TextView;)V

    invoke-virtual {v7, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 379
    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 381
    new-instance v1, Landroid/widget/EditText;

    invoke-direct {v1, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 382
    invoke-virtual {v1, v4}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 383
    const v2, 0x80091

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setInputType(I)V

    .line 385
    const-string v2, "\u041a\u043e\u0434 \u0430\u043a\u0442\u0438\u0432\u0430\u0446\u0438\u0438"

    const-string v4, "Activation code"

    invoke-static {v2, v4}, Ldev/flexy/controlcenter/Owegv;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 386
    const-string v2, "owegv_code"

    const-string v4, ""

    invoke-interface {v0, v2, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 387
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v7, -0x2

    invoke-direct {v2, v4, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 388
    iput v5, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 389
    invoke-virtual {v3, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 391
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 392
    const-string v4, "Glass by Owegv"

    invoke-virtual {v2, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    .line 393
    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    .line 394
    const-string v3, "\u0421\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c"

    const-string v4, "Save"

    invoke-static {v3, v4}, Ldev/flexy/controlcenter/Owegv;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    .line 395
    const-string v3, "\u041e\u0442\u043f\u0440\u0430\u0432\u0438\u0442\u044c"

    const-string v5, "Send"

    invoke-static {v3, v5}, Ldev/flexy/controlcenter/Owegv;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3, v4}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    .line 396
    const-string v3, "\u041b\u0438\u0446\u0435\u043d\u0437\u0438\u044f\u2026"

    const-string v5, "Licence\u2026"

    invoke-static {v3, v5}, Ldev/flexy/controlcenter/Owegv;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    .line 397
    invoke-virtual {v2}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v2

    .line 399
    new-instance v3, Ldev/flexy/controlcenter/Owegv$6;

    invoke-direct {v3, v6, p0, p1}, Ldev/flexy/controlcenter/Owegv$6;-><init>(Landroid/widget/TextView;Landroid/app/Activity;Landroid/widget/TextView;)V

    .line 413
    invoke-interface {v0, v3}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 414
    new-instance p1, Ldev/flexy/controlcenter/Owegv$7;

    invoke-direct {p1, v0, v3}, Ldev/flexy/controlcenter/Owegv$7;-><init>(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    invoke-virtual {v2, p1}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 421
    new-instance p1, Ldev/flexy/controlcenter/Owegv$8;

    invoke-direct {p1, v2, v1, v0, p0}, Ldev/flexy/controlcenter/Owegv$8;-><init>(Landroid/app/AlertDialog;Landroid/widget/EditText;Landroid/content/SharedPreferences;Landroid/app/Activity;)V

    invoke-virtual {v2, p1}, Landroid/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 452
    invoke-virtual {v2}, Landroid/app/AlertDialog;->show()V

    .line 453
    return-void
.end method

.method private static pasteLicense(Landroid/app/Activity;)V
    .registers 4

    .line 645
    const-string v0, "clipboard"

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 646
    nop

    .line 648
    const/4 v1, 0x0

    if-eqz v0, :cond_32

    :try_start_c
    invoke-virtual {v0}, Landroid/content/ClipboardManager;->hasPrimaryClip()Z

    move-result v2

    if-eqz v2, :cond_32

    invoke-virtual {v0}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/ClipData;->getItemCount()I

    move-result v2

    if-lez v2, :cond_32

    .line 649
    invoke-virtual {v0}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/content/ClipData$Item;->coerceToText(Landroid/content/Context;)Ljava/lang/CharSequence;

    move-result-object v0
    :try_end_29
    .catchall {:try_start_c .. :try_end_29} :catchall_2b

    move-object v1, v0

    goto :goto_32

    .line 651
    :catchall_2b
    move-exception v0

    .line 652
    const-string v2, "owegv"

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_33

    .line 653
    :cond_32
    :goto_32
    nop

    .line 654
    :goto_33
    if-nez v1, :cond_38

    const-string v0, ""

    goto :goto_40

    :cond_38
    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 655
    :goto_40
    const-string v1, "\u0412 \u0431\u0443\u0444\u0435\u0440\u0435 \u043d\u0435\u0442 license.json: \u0441\u043a\u043e\u043f\u0438\u0440\u0443\u0439\u0442\u0435 \u0432\u0435\u0441\u044c \u0442\u0435\u043a\u0441\u0442 \u0444\u0430\u0439\u043b\u0430 \u043b\u0438\u0446\u0435\u043d\u0437\u0438\u0438."

    const-string v2, "The clipboard has no license.json: copy the whole licence file text."

    invoke-static {v1, v2}, Ldev/flexy/controlcenter/Owegv;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v0, v1}, Ldev/flexy/controlcenter/Owegv;->saveLicense(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)Z

    .line 657
    return-void
.end method

.method private static pickFile(Landroid/app/Activity;)V
    .registers 6

    .line 579
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 580
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 581
    const-string v1, "*/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 582
    const-string v1, "application/octet-stream"

    const-string v2, "text/*"

    const-string v3, "application/json"

    const-string v4, "text/plain"

    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "android.intent.extra.MIME_TYPES"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 585
    const/16 v1, 0x4f57

    :try_start_24
    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_27
    .catchall {:try_start_24 .. :try_end_27} :catchall_28

    .line 589
    goto :goto_39

    .line 586
    :catchall_28
    move-exception v0

    .line 587
    const-string v1, "owegv"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 588
    const-string v0, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043e\u0442\u043a\u0440\u044b\u0442\u044c \u00ab\u0424\u0430\u0439\u043b\u044b\u00bb"

    const-string v1, "Could not open Files"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Owegv;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/Owegv;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 590
    :goto_39
    return-void
.end method

.method static ready()Z
    .registers 2

    .line 204
    const/4 v0, 0x0

    :try_start_1
    sget-object v1, Ldev/flexy/controlcenter/Owegv;->loaded:Ljava/lang/String;

    if-eqz v1, :cond_c

    invoke-static {}, Lcom/owegv/glass/Glass;->isReady()Z

    move-result v1
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_d

    if-eqz v1, :cond_c

    const/4 v0, 0x1

    :cond_c
    return v0

    .line 205
    :catchall_d
    move-exception v1

    .line 206
    return v0
.end method

.method static report(Landroid/os/Bundle;)V
    .registers 4

    .line 212
    sget-object v0, Ldev/flexy/controlcenter/Owegv;->worker:Landroid/os/Handler;

    .line 213
    sget-object v1, Ldev/flexy/controlcenter/Owegv;->appContext:Landroid/content/Context;

    .line 214
    if-eqz v0, :cond_12

    if-nez v1, :cond_9

    goto :goto_12

    .line 215
    :cond_9
    new-instance v2, Ldev/flexy/controlcenter/Owegv$3;

    invoke-direct {v2, v1, p0}, Ldev/flexy/controlcenter/Owegv$3;-><init>(Landroid/content/Context;Landroid/os/Bundle;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 225
    return-void

    .line 214
    :cond_12
    :goto_12
    return-void
.end method

.method private static ru()Z
    .registers 2

    .line 240
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ru"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private static saveLicense(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 7

    .line 623
    const-string v0, "\ufeff"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_d

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 624
    :cond_d
    const-string v0, "{"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_89

    const-string v0, "\"payload\""

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_89

    const-string v0, "\"signature\""

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_27

    goto :goto_89

    .line 628
    :cond_27
    invoke-static {p1}, Ldev/flexy/controlcenter/OwegvGpu;->isGpuLicense(Ljava/lang/String;)Z

    move-result p2

    const-string v0, "controlcenter"

    const-string v3, ""

    if-eqz p2, :cond_5d

    .line 630
    invoke-virtual {p0, v0, v2}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string v0, "owegv_gpu_license"

    invoke-interface {p2, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 631
    const-string p2, "owegv_gpu_status"

    invoke-interface {p1, p2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "owegv_gpu_log"

    invoke-interface {p1, p2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 632
    invoke-static {p0}, Ldev/flexy/controlcenter/Owegv;->notifySystemUi(Landroid/content/Context;)V

    .line 633
    const-string p1, "GPU-\u043b\u0438\u0446\u0435\u043d\u0437\u0438\u044f \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0430. \u041e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u041f\u0443\u043d\u043a\u0442 \u0443\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u0438\u044f."

    const-string p2, "GPU licence saved. Open Control Center."

    invoke-static {p1, p2}, Ldev/flexy/controlcenter/Owegv;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Ldev/flexy/controlcenter/Owegv;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 635
    return v1

    .line 637
    :cond_5d
    invoke-virtual {p0, v0, v2}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string v0, "owegv_license"

    invoke-interface {p2, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 638
    const-string p2, "owegv_status"

    invoke-interface {p1, p2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "owegv_log"

    invoke-interface {p1, p2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 639
    invoke-static {p0}, Ldev/flexy/controlcenter/Owegv;->notifySystemUi(Landroid/content/Context;)V

    .line 640
    const-string p1, "\u041b\u0438\u0446\u0435\u043d\u0437\u0438\u044f \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0430. \u041e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u041f\u0443\u043d\u043a\u0442 \u0443\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u0438\u044f."

    const-string p2, "Licence saved. Open Control Center."

    invoke-static {p1, p2}, Ldev/flexy/controlcenter/Owegv;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Ldev/flexy/controlcenter/Owegv;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 641
    return v1

    .line 625
    :cond_89
    :goto_89
    invoke-static {p0, p2}, Ldev/flexy/controlcenter/Owegv;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 626
    return v2
.end method

.method private static saveToDownloads(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;
    .registers 7

    .line 542
    const/4 v0, 0x0

    :try_start_1
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 543
    const-string v2, "_display_name"

    invoke-virtual {v1, v2, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 544
    const-string v2, "mime_type"

    const-string v3, ".json"

    invoke-virtual {p1, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_18

    const-string p1, "application/json"

    goto :goto_1a

    :cond_18
    const-string p1, "text/plain"

    :goto_1a
    invoke-virtual {v1, v2, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 545
    const-string p1, "relative_path"

    const-string v2, "Download/"

    invoke-virtual {v1, p1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 546
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    sget-object v2, Landroid/provider/MediaStore$Downloads;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {p1, v2, v1}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object p1

    .line 547
    if-nez p1, :cond_31

    return-object v0

    .line 548
    :cond_31
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v1, "w"

    invoke-virtual {p0, p1, v1}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/OutputStream;

    move-result-object p0
    :try_end_3b
    .catchall {:try_start_1 .. :try_end_3b} :catchall_51

    .line 549
    if-nez p0, :cond_3e

    return-object v0

    .line 551
    :cond_3e
    :try_start_3e
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p2

    invoke-virtual {p0, p2}, Ljava/io/OutputStream;->write([B)V
    :try_end_47
    .catchall {:try_start_3e .. :try_end_47} :catchall_4c

    .line 553
    :try_start_47
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V

    .line 554
    nop

    .line 555
    return-object p1

    .line 553
    :catchall_4c
    move-exception p1

    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V

    .line 554
    throw p1
    :try_end_51
    .catchall {:try_start_47 .. :try_end_51} :catchall_51

    .line 556
    :catchall_51
    move-exception p0

    .line 557
    const-string p1, "owegv"

    invoke-static {p1, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 558
    return-object v0
.end method

.method private static send(Landroid/app/Activity;)V
    .registers 6

    .line 500
    const-string v0, "controlcenter"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 501
    const-string v1, "owegv_request"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 502
    const-string v3, "owegv_log"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 505
    const-string v4, "owegv_status"

    invoke-interface {v0, v4, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "error"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2e

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_2e

    .line 506
    nop

    .line 507
    const-string v0, "owegv-error.txt"

    move-object v1, v3

    goto :goto_37

    .line 508
    :cond_2e
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_ca

    .line 509
    nop

    .line 510
    const-string v0, "request.json"

    .line 516
    :goto_37
    const-string v2, "clipboard"

    invoke-virtual {p0, v2}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/ClipboardManager;

    .line 517
    if-eqz v2, :cond_48

    invoke-static {v0, v1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 519
    :cond_48
    invoke-static {p0, v0, v1}, Ldev/flexy/controlcenter/Owegv;->saveToDownloads(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    .line 520
    new-instance v3, Landroid/content/Intent;

    const-string v4, "android.intent.action.SEND"

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 521
    const-string v4, "text/plain"

    if-eqz v2, :cond_ae

    .line 522
    const-string v1, ".json"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_61

    const-string v4, "application/json"

    :cond_61
    invoke-virtual {v3, v4}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 523
    const-string v1, "android.intent.extra.STREAM"

    invoke-virtual {v3, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 524
    const/4 v1, 0x1

    invoke-virtual {v3, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 525
    invoke-static {v0, v2}, Landroid/content/ClipData;->newRawUri(Ljava/lang/CharSequence;Landroid/net/Uri;)Landroid/content/ClipData;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/content/Intent;->setClipData(Landroid/content/ClipData;)V

    .line 526
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0421\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u043e \u0432 \u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0438/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u0438 \u0441\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u043d\u043e"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Saved to Downloads/"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " and copied"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ldev/flexy/controlcenter/Owegv;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Ldev/flexy/controlcenter/Owegv;->toast(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_b6

    .line 529
    :cond_ae
    invoke-virtual {v3, v4}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 530
    const-string v2, "android.intent.extra.TEXT"

    invoke-virtual {v3, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 532
    :goto_b6
    const-string v1, "android.intent.extra.SUBJECT"

    invoke-virtual {v3, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 534
    :try_start_bb
    invoke-static {v3, v0}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_c2
    .catchall {:try_start_bb .. :try_end_c2} :catchall_c3

    .line 537
    goto :goto_c9

    .line 535
    :catchall_c3
    move-exception p0

    .line 536
    const-string v0, "owegv"

    invoke-static {v0, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 538
    :goto_c9
    return-void

    .line 512
    :cond_ca
    const-string v0, "\u0417\u0430\u043f\u0440\u043e\u0441\u0430 \u0435\u0449\u0451 \u043d\u0435\u0442: \u0441\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u0435 \u043a\u043e\u0434 \u0438 \u043e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u041f\u0443\u043d\u043a\u0442 \u0443\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u0438\u044f."

    const-string v1, "No request yet: save the code and open Control Center."

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Owegv;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/Owegv;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 514
    return-void
.end method

.method private static shortStatus(Landroid/content/Context;)Ljava/lang/String;
    .registers 5

    .line 265
    const-string v0, "controlcenter"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 266
    const-string v0, "owegv_gpu_status"

    const-string v1, ""

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "ready"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_20

    const-string p0, "\u0410\u043a\u0442\u0438\u0432\u043d\u043e (GPU)"

    const-string v0, "Active (GPU)"

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/Owegv;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 267
    :cond_20
    const-string v0, "owegv_status"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 268
    const-string v3, "owegv_license"

    invoke-interface {p0, v3, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_41

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_41

    const-string p0, "\u0410\u043a\u0442\u0438\u0432\u043d\u043e"

    const-string v0, "Active"

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/Owegv;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 269
    :cond_41
    const-string v2, "error"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_52

    const-string p0, "\u041e\u0448\u0438\u0431\u043a\u0430"

    const-string v0, "Error"

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/Owegv;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 270
    :cond_52
    const-string v0, "owegv_request"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-lez p0, :cond_67

    const-string p0, "\u0417\u0430\u043f\u0440\u043e\u0441 \u0433\u043e\u0442\u043e\u0432"

    const-string v0, "Request ready"

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/Owegv;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 271
    :cond_67
    const-string p0, "\u041d\u0435 \u0430\u043a\u0442\u0438\u0432\u043d\u043e"

    const-string v0, "Not active"

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/Owegv;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static signer(Landroid/content/Context;)Ljava/lang/String;
    .registers 7

    .line 302
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const/high16 v1, 0x8000000

    invoke-virtual {v0, p0, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    .line 304
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    invoke-virtual {p0}, Landroid/content/pm/SigningInfo;->getApkContentsSigners()[Landroid/content/pm/Signature;

    move-result-object p0

    .line 305
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    const/4 v1, 0x0

    aget-object p0, p0, v1

    invoke-virtual {p0}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    .line 306
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 307
    array-length v2, p0

    :goto_2b
    if-ge v1, v2, :cond_47

    aget-byte v3, p0, v1

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v5, "%02x"

    and-int/lit16 v3, v3, 0xff

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v4, v5, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_2b

    .line 308
    :cond_47
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_4b
    .catchall {:try_start_0 .. :try_end_4b} :catchall_4c

    return-object p0

    .line 309
    :catchall_4c
    move-exception p0

    .line 310
    const-string p0, "?"

    return-object p0
.end method

.method private static styleLine(Landroid/content/Context;)Ljava/lang/String;
    .registers 4

    .line 465
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0421\u0442\u0435\u043a\u043b\u043e \u043f\u043e\u0438\u0441\u043a\u0430: "

    const-string v2, "Search glass: "

    invoke-static {v1, v2}, Ldev/flexy/controlcenter/Owegv;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Ldev/flexy/controlcenter/Owegv;->styleName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "  \u203a"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static styleName(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    .line 458
    const-string v0, "controlcenter"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "owegv_preset"

    const/4 v1, 0x1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    .line 459
    if-ltz p0, :cond_15

    sget-object v0, Ldev/flexy/controlcenter/Owegv;->STYLES:[Ljava/lang/String;

    array-length v0, v0

    if-le p0, v0, :cond_16

    :cond_15
    move p0, v1

    .line 460
    :cond_16
    if-nez p0, :cond_21

    const-string p0, "\u0412\u044b\u043a\u043b. (\u0448\u0442\u0430\u0442\u043d\u043e\u0435 \u0441\u0442\u0435\u043a\u043b\u043e)"

    const-string v0, "Off (stock glass)"

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/Owegv;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 461
    :cond_21
    sget-object v0, Ldev/flexy/controlcenter/Owegv;->STYLES:[Ljava/lang/String;

    sub-int/2addr p0, v1

    aget-object p0, v0, p0

    return-object p0
.end method

.method static sync(Landroid/content/Context;)V
    .registers 16

    .line 140
    const-string v0, "owegv_request"

    const-string v1, "owegv"

    :try_start_4
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    sget-object v3, Ldev/flexy/controlcenter/SettingsProvider;->URI:Landroid/net/Uri;

    const-string v4, "owegv_get"

    const/4 v5, 0x0

    invoke-virtual {v2, v3, v4, v5, v5}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v2
    :try_end_11
    .catchall {:try_start_4 .. :try_end_11} :catchall_f6

    .line 144
    nop

    .line 145
    if-nez v2, :cond_15

    return-void

    .line 146
    :cond_15
    const-string v3, "owegv_code"

    const-string v4, ""

    invoke-virtual {v2, v3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 147
    const-string v6, "owegv_license"

    invoke-virtual {v2, v6, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 148
    const-string v7, "owegv_request_code"

    invoke-virtual {v2, v7, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 149
    const-string v9, "owegv_status"

    invoke-virtual {v2, v9, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 150
    const-string v11, "owegv_preset"

    const/4 v12, 0x1

    invoke-virtual {v2, v11, v12}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v11

    .line 151
    if-ltz v11, :cond_45

    const/4 v13, 0x5

    if-le v11, v13, :cond_44

    goto :goto_45

    :cond_44
    move v12, v11

    :cond_45
    :goto_45
    sput v12, Ldev/flexy/controlcenter/Owegv;->preset:I

    .line 152
    new-instance v11, Landroid/os/Bundle;

    invoke-direct {v11}, Landroid/os/Bundle;-><init>()V

    .line 154
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v12

    const-string v13, "error"

    const-string v14, "owegv_log"

    if-lez v12, :cond_80

    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_80

    .line 155
    invoke-virtual {v11, v7, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 157
    :try_start_5f
    invoke-static {v3}, Lcom/owegv/glass/Glass;->createActivationRequest(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 158
    invoke-virtual {v11, v0, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 159
    const-string v3, "request"

    invoke-virtual {v11, v9, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 160
    invoke-virtual {v11, v14, v4}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_6e
    .catchall {:try_start_5f .. :try_end_6e} :catchall_6f

    .line 166
    goto :goto_80

    .line 161
    :catchall_6f
    move-exception v3

    .line 162
    invoke-static {v1, v3}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 163
    invoke-virtual {v11, v0, v4}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 164
    invoke-virtual {v11, v9, v13}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 165
    invoke-static {v3}, Ldev/flexy/controlcenter/Owegv;->describe(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v14, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 169
    :cond_80
    :goto_80
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_bf

    sget-object v0, Ldev/flexy/controlcenter/Owegv;->loaded:Ljava/lang/String;

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_94

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_bf

    .line 170
    :cond_94
    sput-object v6, Ldev/flexy/controlcenter/Owegv;->loaded:Ljava/lang/String;

    .line 172
    :try_start_96
    invoke-static {v6}, Lcom/owegv/glass/Glass;->initializeOffline(Ljava/lang/String;)V

    .line 173
    invoke-static {}, Lcom/owegv/glass/Glass;->isReady()Z

    move-result v0

    .line 174
    if-eqz v0, :cond_a2

    const-string v3, "ready"

    goto :goto_a3

    :cond_a2
    move-object v3, v13

    :goto_a3
    invoke-virtual {v11, v9, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 175
    if-eqz v0, :cond_aa

    move-object v0, v4

    goto :goto_ac

    :cond_aa
    const-string v0, "Glass.isReady() == false"

    :goto_ac
    invoke-virtual {v11, v14, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_af
    .catchall {:try_start_96 .. :try_end_af} :catchall_b0

    goto :goto_be

    .line 176
    :catchall_b0
    move-exception v0

    .line 177
    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 178
    invoke-virtual {v11, v9, v13}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 179
    invoke-static {v0}, Ldev/flexy/controlcenter/Owegv;->describe(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v14, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 180
    :goto_be
    goto :goto_d0

    .line 181
    :cond_bf
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_d0

    sget-object v0, Ldev/flexy/controlcenter/Owegv;->loaded:Ljava/lang/String;

    if-eqz v0, :cond_d0

    .line 182
    sput-object v5, Ldev/flexy/controlcenter/Owegv;->loaded:Ljava/lang/String;

    .line 184
    :try_start_cb
    invoke-static {}, Lcom/owegv/glass/Glass;->clearLicense()V
    :try_end_ce
    .catchall {:try_start_cb .. :try_end_ce} :catchall_cf

    .line 186
    goto :goto_d0

    .line 185
    :catchall_cf
    move-exception v0

    .line 190
    :cond_d0
    :goto_d0
    const-string v0, "owegv_gpu_license"

    invoke-virtual {v2, v0, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "owegv_gpu_status"

    invoke-virtual {v2, v3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v0, v2, v11}, Ldev/flexy/controlcenter/OwegvGpu;->sync(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)V

    .line 192
    invoke-virtual {v11}, Landroid/os/Bundle;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_f5

    .line 194
    :try_start_e5
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    sget-object v0, Ldev/flexy/controlcenter/SettingsProvider;->URI:Landroid/net/Uri;

    const-string v2, "owegv_put"

    invoke-virtual {p0, v0, v2, v5, v11}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    :try_end_f0
    .catchall {:try_start_e5 .. :try_end_f0} :catchall_f1

    .line 197
    goto :goto_f5

    .line 195
    :catchall_f1
    move-exception p0

    .line 196
    invoke-static {v1, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 199
    :cond_f5
    :goto_f5
    return-void

    .line 141
    :catchall_f6
    move-exception p0

    .line 142
    invoke-static {v1, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 143
    return-void
.end method

.method private static toast(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    .line 496
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 497
    return-void
.end method

.method private static tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 244
    invoke-static {}, Ldev/flexy/controlcenter/Owegv;->ru()Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_8

    :cond_7
    move-object p0, p1

    :goto_8
    return-object p0
.end method
