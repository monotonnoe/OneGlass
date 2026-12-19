.class final Ldev/flexy/controlcenter/Owegv;
.super Ljava/lang/Object;
.source "Owegv.java"


# static fields
.field static final GET:Ljava/lang/String; = "owegv_get"

.field static final K_CODE:Ljava/lang/String; = "owegv_code"

.field static final K_LICENSE:Ljava/lang/String; = "owegv_license"

.field static final K_LOG:Ljava/lang/String; = "owegv_log"

.field static final K_REQUEST:Ljava/lang/String; = "owegv_request"

.field static final K_REQUEST_CODE:Ljava/lang/String; = "owegv_request_code"

.field static final K_STATUS:Ljava/lang/String; = "owegv_status"

.field static final PICK_LICENSE:I = 0x4f57

.field private static final PREFS:Ljava/lang/String; = "controlcenter"

.field static final PUT:Ljava/lang/String; = "owegv_put"

.field static final ST_ERROR:Ljava/lang/String; = "error"

.field static final ST_READY:Ljava/lang/String; = "ready"

.field static final ST_REQUEST:Ljava/lang/String; = "request"

.field private static final SYSTEMUI:Ljava/lang/String; = "com.android.systemui"

.field static final URI:Landroid/net/Uri;

.field private static loaded:Ljava/lang/String;

.field private static worker:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 54
    const-string v0, "content://dev.flexy.controlcenter.settings/owegv"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/Owegv;->URI:Landroid/net/Uri;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;)Ljava/lang/String;
    .registers 1

    .line 40
    invoke-static {p0}, Ldev/flexy/controlcenter/Owegv;->longStatus(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Landroid/content/Context;)Ljava/lang/String;
    .registers 1

    .line 40
    invoke-static {p0}, Ldev/flexy/controlcenter/Owegv;->shortStatus(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 40
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/Owegv;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(Landroid/content/Context;)V
    .registers 1

    .line 40
    invoke-static {p0}, Ldev/flexy/controlcenter/Owegv;->notifySystemUi(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$400(Landroid/app/Activity;)V
    .registers 1

    .line 40
    invoke-static {p0}, Ldev/flexy/controlcenter/Owegv;->send(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic access$500(Landroid/app/Activity;)V
    .registers 1

    .line 40
    invoke-static {p0}, Ldev/flexy/controlcenter/Owegv;->chooseLicense(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic access$600(Landroid/app/Activity;)V
    .registers 1

    .line 40
    invoke-static {p0}, Ldev/flexy/controlcenter/Owegv;->pickFile(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic access$700(Landroid/app/Activity;)V
    .registers 1

    .line 40
    invoke-static {p0}, Ldev/flexy/controlcenter/Owegv;->pasteLicense(Landroid/app/Activity;)V

    return-void
.end method

.method static call(Landroid/content/ContentProvider;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    .registers 11

    .line 63
    invoke-virtual {p0}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object p2

    .line 64
    const/4 v0, 0x0

    if-nez p2, :cond_8

    return-object v0

    .line 65
    :cond_8
    const-string v1, "controlcenter"

    const/4 v2, 0x0

    invoke-virtual {p2, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 66
    const-string v3, "owegv_get"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v4, "com.android.systemui"

    const-string v5, "owegv_status"

    const-string v6, "owegv_request_code"

    if-eqz v3, :cond_5a

    .line 67
    invoke-static {p0}, Ldev/flexy/controlcenter/Owegv;->caller(Landroid/content/ContentProvider;)Ljava/lang/String;

    move-result-object p0

    .line 68
    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_32

    invoke-virtual {p2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_32

    return-object v0

    .line 69
    :cond_32
    new-instance p0, Landroid/os/Bundle;

    invoke-direct {p0}, Landroid/os/Bundle;-><init>()V

    .line 70
    const-string p1, "owegv_code"

    const-string p2, ""

    invoke-interface {v1, p1, p2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p0, p1, p3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 71
    const-string p1, "owegv_license"

    invoke-interface {v1, p1, p2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p0, p1, p3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 72
    invoke-interface {v1, v6, p2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v6, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 73
    invoke-interface {v1, v5, p2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v5, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 74
    return-object p0

    .line 76
    :cond_5a
    const-string v3, "owegv_put"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_a1

    if-eqz p3, :cond_a1

    .line 77
    invoke-static {p0}, Ldev/flexy/controlcenter/Owegv;->caller(Landroid/content/ContentProvider;)Ljava/lang/String;

    move-result-object p0

    .line 78
    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_79

    invoke-virtual {p2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_79

    return-object v0

    .line 79
    :cond_79
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 80
    const-string p1, "owegv_request"

    const-string p2, "owegv_log"

    filled-new-array {p1, v6, v5, p2}, [Ljava/lang/String;

    move-result-object p1

    .line 81
    nop

    :goto_86
    const/4 p2, 0x4

    if-ge v2, p2, :cond_9b

    aget-object p2, p1, v2

    .line 82
    invoke-virtual {p3, p2}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_98

    invoke-virtual {p3, p2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, p2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 81
    :cond_98
    add-int/lit8 v2, v2, 0x1

    goto :goto_86

    .line 84
    :cond_9b
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 85
    sget-object p0, Landroid/os/Bundle;->EMPTY:Landroid/os/Bundle;

    return-object p0

    .line 87
    :cond_a1
    return-object v0
.end method

.method private static caller(Landroid/content/ContentProvider;)Ljava/lang/String;
    .registers 1

    .line 92
    :try_start_0
    invoke-virtual {p0}, Landroid/content/ContentProvider;->getCallingPackage()Ljava/lang/String;

    move-result-object p0
    :try_end_4
    .catchall {:try_start_0 .. :try_end_4} :catchall_5

    return-object p0

    .line 93
    :catchall_5
    move-exception p0

    .line 94
    const/4 p0, 0x0

    return-object p0
.end method

.method private static chooseLicense(Landroid/app/Activity;)V
    .registers 4

    .line 445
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

    .line 446
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 447
    const-string v2, "license.json"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Ldev/flexy/controlcenter/Owegv$7;

    invoke-direct {v2, p0}, Ldev/flexy/controlcenter/Owegv$7;-><init>(Landroid/app/Activity;)V

    .line 448
    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 455
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 456
    return-void
.end method

.method private static describe(Ljava/lang/Throwable;)Ljava/lang/String;
    .registers 4

    .line 198
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 199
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

    .line 200
    const-string v1, "\n\nAndroid "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 201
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

    .line 202
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 203
    invoke-static {p0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 204
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static install(Landroid/content/Context;)V
    .registers 6

    .line 106
    const-string v0, "owegv"

    :try_start_2
    sget-object v1, Ldev/flexy/controlcenter/Owegv;->worker:Landroid/os/Handler;

    if-eqz v1, :cond_7

    return-void

    .line 107
    :cond_7
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 108
    if-eqz v1, :cond_e

    move-object p0, v1

    .line 109
    :cond_e
    new-instance v1, Landroid/os/HandlerThread;

    invoke-direct {v1, v0}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 110
    invoke-virtual {v1}, Landroid/os/HandlerThread;->start()V

    .line 111
    new-instance v2, Landroid/os/Handler;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v2, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v2, Ldev/flexy/controlcenter/Owegv;->worker:Landroid/os/Handler;

    .line 112
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v2, Ldev/flexy/controlcenter/Owegv;->URI:Landroid/net/Uri;

    new-instance v3, Ldev/flexy/controlcenter/Owegv$1;

    sget-object v4, Ldev/flexy/controlcenter/Owegv;->worker:Landroid/os/Handler;

    invoke-direct {v3, v4, p0}, Ldev/flexy/controlcenter/Owegv$1;-><init>(Landroid/os/Handler;Landroid/content/Context;)V

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 118
    sget-object v1, Ldev/flexy/controlcenter/Owegv;->worker:Landroid/os/Handler;

    new-instance v2, Ldev/flexy/controlcenter/Owegv$2;

    invoke-direct {v2, p0}, Ldev/flexy/controlcenter/Owegv$2;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_3c
    .catchall {:try_start_2 .. :try_end_3c} :catchall_3d

    .line 126
    goto :goto_41

    .line 124
    :catchall_3d
    move-exception p0

    .line 125
    invoke-static {v0, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 127
    :goto_41
    return-void
.end method

.method private static longStatus(Landroid/content/Context;)Ljava/lang/String;
    .registers 8

    .line 244
    const-string v0, "controlcenter"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 245
    const-string v0, "owegv_code"

    const-string v2, ""

    invoke-interface {p0, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 246
    const-string v3, "owegv_license"

    invoke-interface {p0, v3, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 247
    const-string v4, "owegv_request"

    invoke-interface {p0, v4, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 248
    const-string v5, "owegv_status"

    invoke-interface {p0, v5, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 249
    const-string v6, "owegv_log"

    invoke-interface {p0, v6, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 250
    const-string v2, "error"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_68

    .line 251
    nop

    .line 252
    const/16 v0, 0xa

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 253
    if-lez v0, :cond_3c

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 254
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

    .line 255
    const-string v0, "\u00ab\u041e\u0442\u043f\u0440\u0430\u0432\u0438\u0442\u044c\u00bb \u043f\u043e\u0434\u0435\u043b\u0438\u0442\u0441\u044f \u043f\u043e\u043b\u043d\u044b\u043c \u043b\u043e\u0433\u043e\u043c \u0434\u043b\u044f \u0432\u043b\u0430\u0434\u0435\u043b\u044c\u0446\u0430 SDK."

    const-string v1, "\u201cSend\u201d shares the full log for the SDK owner."

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Owegv;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 254
    return-object p0

    .line 258
    :cond_68
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result p0

    if-lez p0, :cond_88

    .line 259
    const-string p0, "ready"

    invoke-virtual {p0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7f

    const-string p0, "\u041b\u0438\u0446\u0435\u043d\u0437\u0438\u044f \u0430\u043a\u0442\u0438\u0432\u043d\u0430. \u0420\u0430\u0431\u043e\u0442\u0430\u0435\u0442 \u043e\u0444\u043b\u0430\u0439\u043d."

    const-string v0, "Licence active. Works offline."

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/Owegv;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 261
    :cond_7f
    const-string p0, "\u041b\u0438\u0446\u0435\u043d\u0437\u0438\u044f \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0430. \u041e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u041f\u0443\u043d\u043a\u0442 \u0443\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u0438\u044f, \u0447\u0442\u043e\u0431\u044b System UI \u0435\u0451 \u0437\u0430\u0433\u0440\u0443\u0437\u0438\u043b."

    const-string v0, "Licence saved. Open Control Center so System UI loads it."

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/Owegv;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 264
    :cond_88
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result p0

    if-lez p0, :cond_97

    .line 265
    const-string p0, "\u0417\u0430\u043f\u0440\u043e\u0441 \u0433\u043e\u0442\u043e\u0432. \u041d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u041e\u0442\u043f\u0440\u0430\u0432\u0438\u0442\u044c\u00bb \u0438 \u043f\u0435\u0440\u0435\u0448\u043b\u0438\u0442\u0435 request.json \u0432\u043b\u0430\u0434\u0435\u043b\u044c\u0446\u0443 SDK. \u041a\u043e\u0433\u0434\u0430 \u043e\u043d \u043f\u0440\u0438\u0448\u043b\u0451\u0442 license.json, \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u041b\u0438\u0446\u0435\u043d\u0437\u0438\u044f\u2026\u00bb \u0438 \u0432\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u0444\u0430\u0439\u043b."

    const-string v0, "Request ready. Tap \u201cSend\u201d and forward request.json to the SDK owner. When the licence arrives, tap \u201cLicence\u2026\u201d and pick the file."

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/Owegv;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 270
    :cond_97
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p0

    if-lez p0, :cond_a6

    .line 271
    const-string p0, "\u041a\u043e\u0434 \u0441\u043e\u0445\u0440\u0430\u043d\u0451\u043d. \u041e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u041f\u0443\u043d\u043a\u0442 \u0443\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u0438\u044f \u043e\u0434\u0438\u043d \u0440\u0430\u0437: System UI \u0441\u043e\u0437\u0434\u0430\u0441\u0442 \u0437\u0430\u043f\u0440\u043e\u0441 \u0441\u0432\u043e\u0438\u043c \u0430\u043f\u043f\u0430\u0440\u0430\u0442\u043d\u044b\u043c \u043a\u043b\u044e\u0447\u043e\u043c. \u041f\u043e\u0442\u043e\u043c \u0432\u0435\u0440\u043d\u0438\u0442\u0435\u0441\u044c \u0441\u044e\u0434\u0430."

    const-string v0, "Code saved. Open Control Center once: System UI makes the request with its hardware key. Then come back here."

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/Owegv;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 276
    :cond_a6
    const-string p0, "\u0412\u0432\u0435\u0434\u0438\u0442\u0435 \u043a\u043e\u0434 \u0430\u043a\u0442\u0438\u0432\u0430\u0446\u0438\u0438 \u043e\u0442 \u0432\u043b\u0430\u0434\u0435\u043b\u044c\u0446\u0430 SDK \u0438 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0421\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c\u00bb."

    const-string v0, "Enter the activation code from the SDK owner and tap \u201cSave\u201d."

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/Owegv;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static mainRow(Landroid/app/Activity;Ldev/flexy/controlcenter/Rows;Landroid/widget/LinearLayout;)V
    .registers 11

    .line 219
    const/4 v0, 0x1

    :try_start_1
    new-array v0, v0, [Landroid/widget/TextView;

    .line 220
    const/4 v1, 0x0

    invoke-virtual {p1, p2, v1, v1}, Ldev/flexy/controlcenter/Rows;->section(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Ldev/flexy/controlcenter/Rows$Section;

    move-result-object p2

    .line 221
    iget-object v2, p2, Ldev/flexy/controlcenter/Rows$Section;->card:Ldev/flexy/controlcenter/Rows$Card;

    const-string v4, "sparkles"

    const-string v5, "Glass by Owegv"

    .line 222
    invoke-static {p0}, Ldev/flexy/controlcenter/Owegv;->shortStatus(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ldev/flexy/controlcenter/Owegv$3;

    invoke-direct {v7, p0, v0}, Ldev/flexy/controlcenter/Owegv$3;-><init>(Landroid/app/Activity;[Landroid/widget/TextView;)V

    .line 221
    const v3, -0xa1a31a

    move-object v1, p1

    invoke-virtual/range {v1 .. v7}, Ldev/flexy/controlcenter/Rows;->navRow(Ldev/flexy/controlcenter/Rows$Card;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Ldev/flexy/controlcenter/Rows$Row;

    move-result-object p0

    .line 228
    if-eqz p0, :cond_26

    iget-object p0, p0, Ldev/flexy/controlcenter/Rows$Row;->value:Landroid/widget/TextView;

    const/4 p1, 0x0

    aput-object p0, v0, p1
    :try_end_26
    .catchall {:try_start_1 .. :try_end_26} :catchall_27

    .line 231
    :cond_26
    goto :goto_2d

    .line 229
    :catchall_27
    move-exception p0

    .line 230
    const-string p1, "owegv"

    invoke-static {p1, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 232
    :goto_2d
    return-void
.end method

.method private static notifySystemUi(Landroid/content/Context;)V
    .registers 3

    .line 369
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    sget-object v0, Ldev/flexy/controlcenter/Owegv;->URI:Landroid/net/Uri;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V
    :try_end_a
    .catchall {:try_start_0 .. :try_end_a} :catchall_b

    .line 372
    goto :goto_11

    .line 370
    :catchall_b
    move-exception p0

    .line 371
    const-string v0, "owegv"

    invoke-static {v0, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 373
    :goto_11
    return-void
.end method

.method static onResult(Landroid/app/Activity;IILandroid/content/Intent;)Z
    .registers 9

    .line 474
    const/16 v0, 0x4f57

    const/4 v1, 0x0

    if-eq p1, v0, :cond_6

    return v1

    .line 475
    :cond_6
    const/4 p1, -0x1

    const/4 v0, 0x1

    if-ne p2, p1, :cond_73

    if-eqz p3, :cond_73

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-nez p1, :cond_13

    goto :goto_73

    .line 476
    :cond_13
    nop

    .line 478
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

    .line 479
    if-eqz p2, :cond_54

    .line 481
    :try_start_23
    new-instance p3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 482
    const/16 v2, 0x2000

    new-array v2, v2, [B

    .line 484
    :cond_2c
    invoke-virtual {p2, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_3d

    .line 485
    invoke-virtual {p3, v2, v1, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 486
    invoke-virtual {p3}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v3

    const/high16 v4, 0x100000

    if-le v3, v4, :cond_2c

    .line 488
    :cond_3d
    new-instance v1, Ljava/lang/String;

    invoke-virtual {p3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p3

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, p3, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_48
    .catchall {:try_start_23 .. :try_end_48} :catchall_4f

    .line 490
    :try_start_48
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V
    :try_end_4b
    .catchall {:try_start_48 .. :try_end_4b} :catchall_4d

    .line 491
    move-object p1, v1

    goto :goto_54

    .line 493
    :catchall_4d
    move-exception p1

    goto :goto_58

    .line 490
    :catchall_4f
    move-exception p3

    :try_start_50
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V

    .line 491
    throw p3
    :try_end_54
    .catchall {:try_start_50 .. :try_end_54} :catchall_55

    .line 495
    :cond_54
    :goto_54
    goto :goto_5e

    .line 493
    :catchall_55
    move-exception p2

    move-object v1, p1

    move-object p1, p2

    .line 494
    :goto_58
    const-string p2, "owegv"

    invoke-static {p2, p1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    move-object p1, v1

    .line 496
    :goto_5e
    if-nez p1, :cond_63

    const-string p1, ""

    goto :goto_67

    :cond_63
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 497
    :goto_67
    const-string p2, "\u0412 \u0444\u0430\u0439\u043b\u0435 \u043d\u0435\u0442 \u043b\u0438\u0446\u0435\u043d\u0437\u0438\u0438: \u043d\u0443\u0436\u0435\u043d license.json \u043e\u0442 \u0432\u043b\u0430\u0434\u0435\u043b\u044c\u0446\u0430 SDK."

    const-string p3, "The file has no licence: pick the license.json from the SDK owner."

    invoke-static {p2, p3}, Ldev/flexy/controlcenter/Owegv;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 496
    invoke-static {p0, p1, p2}, Ldev/flexy/controlcenter/Owegv;->saveLicense(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)Z

    .line 499
    return v0

    .line 475
    :cond_73
    :goto_73
    return v0
.end method

.method static open(Landroid/app/Activity;Landroid/widget/TextView;)V
    .registers 10

    .line 281
    const-string v0, "controlcenter"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 282
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    const/high16 v3, 0x41a00000    # 20.0f

    mul-float/2addr v2, v3

    float-to-int v2, v2

    .line 284
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 285
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 286
    div-int/lit8 v5, v2, 0x2

    invoke-virtual {v3, v2, v5, v2, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 288
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 289
    const/high16 v2, 0x41600000    # 14.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 290
    invoke-static {p0}, Ldev/flexy/controlcenter/Owegv;->longStatus(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 291
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 293
    new-instance v2, Landroid/widget/EditText;

    invoke-direct {v2, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 294
    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 295
    const v4, 0x80091

    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setInputType(I)V

    .line 297
    const-string v4, "\u041a\u043e\u0434 \u0430\u043a\u0442\u0438\u0432\u0430\u0446\u0438\u0438"

    const-string v6, "Activation code"

    invoke-static {v4, v6}, Ldev/flexy/controlcenter/Owegv;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 298
    const-string v4, "owegv_code"

    const-string v6, ""

    invoke-interface {v0, v4, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 299
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    const/4 v7, -0x2

    invoke-direct {v4, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 300
    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 301
    invoke-virtual {v3, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 303
    new-instance v4, Landroid/app/AlertDialog$Builder;

    invoke-direct {v4, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 304
    const-string v5, "Glass by Owegv"

    invoke-virtual {v4, v5}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    .line 305
    invoke-virtual {v4, v3}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    .line 306
    const-string v4, "\u0421\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c"

    const-string v5, "Save"

    invoke-static {v4, v5}, Ldev/flexy/controlcenter/Owegv;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    .line 307
    const-string v4, "\u041e\u0442\u043f\u0440\u0430\u0432\u0438\u0442\u044c"

    const-string v6, "Send"

    invoke-static {v4, v6}, Ldev/flexy/controlcenter/Owegv;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4, v5}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    .line 308
    const-string v4, "\u041b\u0438\u0446\u0435\u043d\u0437\u0438\u044f\u2026"

    const-string v6, "Licence\u2026"

    invoke-static {v4, v6}, Ldev/flexy/controlcenter/Owegv;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4, v5}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    .line 309
    invoke-virtual {v3}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v3

    .line 311
    new-instance v4, Ldev/flexy/controlcenter/Owegv$4;

    invoke-direct {v4, v1, p0, p1}, Ldev/flexy/controlcenter/Owegv$4;-><init>(Landroid/widget/TextView;Landroid/app/Activity;Landroid/widget/TextView;)V

    .line 325
    invoke-interface {v0, v4}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 326
    new-instance p1, Ldev/flexy/controlcenter/Owegv$5;

    invoke-direct {p1, v0, v4}, Ldev/flexy/controlcenter/Owegv$5;-><init>(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    invoke-virtual {v3, p1}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 333
    new-instance p1, Ldev/flexy/controlcenter/Owegv$6;

    invoke-direct {p1, v3, v2, v0, p0}, Ldev/flexy/controlcenter/Owegv$6;-><init>(Landroid/app/AlertDialog;Landroid/widget/EditText;Landroid/content/SharedPreferences;Landroid/app/Activity;)V

    invoke-virtual {v3, p1}, Landroid/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 364
    invoke-virtual {v3}, Landroid/app/AlertDialog;->show()V

    .line 365
    return-void
.end method

.method private static pasteLicense(Landroid/app/Activity;)V
    .registers 4

    .line 516
    const-string v0, "clipboard"

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 517
    nop

    .line 519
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

    .line 520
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

    .line 522
    :catchall_2b
    move-exception v0

    .line 523
    const-string v2, "owegv"

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_33

    .line 524
    :cond_32
    :goto_32
    nop

    .line 525
    :goto_33
    if-nez v1, :cond_38

    const-string v0, ""

    goto :goto_40

    :cond_38
    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 526
    :goto_40
    const-string v1, "\u0412 \u0431\u0443\u0444\u0435\u0440\u0435 \u043d\u0435\u0442 license.json: \u0441\u043a\u043e\u043f\u0438\u0440\u0443\u0439\u0442\u0435 \u0432\u0435\u0441\u044c \u0442\u0435\u043a\u0441\u0442 \u0444\u0430\u0439\u043b\u0430 \u043b\u0438\u0446\u0435\u043d\u0437\u0438\u0438."

    const-string v2, "The clipboard has no license.json: copy the whole licence file text."

    invoke-static {v1, v2}, Ldev/flexy/controlcenter/Owegv;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v0, v1}, Ldev/flexy/controlcenter/Owegv;->saveLicense(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)Z

    .line 528
    return-void
.end method

.method private static pickFile(Landroid/app/Activity;)V
    .registers 6

    .line 459
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 460
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 461
    const-string v1, "*/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 462
    const-string v1, "application/octet-stream"

    const-string v2, "text/*"

    const-string v3, "application/json"

    const-string v4, "text/plain"

    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "android.intent.extra.MIME_TYPES"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 465
    const/16 v1, 0x4f57

    :try_start_24
    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_27
    .catchall {:try_start_24 .. :try_end_27} :catchall_28

    .line 469
    goto :goto_39

    .line 466
    :catchall_28
    move-exception v0

    .line 467
    const-string v1, "owegv"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 468
    const-string v0, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043e\u0442\u043a\u0440\u044b\u0442\u044c \u00ab\u0424\u0430\u0439\u043b\u044b\u00bb"

    const-string v1, "Could not open Files"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Owegv;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/Owegv;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 470
    :goto_39
    return-void
.end method

.method static ready()Z
    .registers 2

    .line 191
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

    .line 192
    :catchall_d
    move-exception v1

    .line 193
    return v0
.end method

.method private static ru()Z
    .registers 2

    .line 210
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
    .registers 6

    .line 503
    const-string v0, "\ufeff"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_d

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 504
    :cond_d
    const-string v0, "{"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_57

    const-string v0, "\"payload\""

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_57

    const-string v0, "\"signature\""

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_27

    goto :goto_57

    .line 508
    :cond_27
    const-string p2, "controlcenter"

    invoke-virtual {p0, p2, v2}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string v0, "owegv_license"

    invoke-interface {p2, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 509
    const-string p2, "owegv_status"

    const-string v0, ""

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "owegv_log"

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 510
    invoke-static {p0}, Ldev/flexy/controlcenter/Owegv;->notifySystemUi(Landroid/content/Context;)V

    .line 511
    const-string p1, "\u041b\u0438\u0446\u0435\u043d\u0437\u0438\u044f \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0430. \u041e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u041f\u0443\u043d\u043a\u0442 \u0443\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u0438\u044f."

    const-string p2, "Licence saved. Open Control Center."

    invoke-static {p1, p2}, Ldev/flexy/controlcenter/Owegv;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Ldev/flexy/controlcenter/Owegv;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 512
    return v1

    .line 505
    :cond_57
    :goto_57
    invoke-static {p0, p2}, Ldev/flexy/controlcenter/Owegv;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 506
    return v2
.end method

.method private static saveToDownloads(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;
    .registers 7

    .line 422
    const/4 v0, 0x0

    :try_start_1
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 423
    const-string v2, "_display_name"

    invoke-virtual {v1, v2, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 424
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

    .line 425
    const-string p1, "relative_path"

    const-string v2, "Download/"

    invoke-virtual {v1, p1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 426
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    sget-object v2, Landroid/provider/MediaStore$Downloads;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {p1, v2, v1}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object p1

    .line 427
    if-nez p1, :cond_31

    return-object v0

    .line 428
    :cond_31
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v1, "w"

    invoke-virtual {p0, p1, v1}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/OutputStream;

    move-result-object p0
    :try_end_3b
    .catchall {:try_start_1 .. :try_end_3b} :catchall_51

    .line 429
    if-nez p0, :cond_3e

    return-object v0

    .line 431
    :cond_3e
    :try_start_3e
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p2

    invoke-virtual {p0, p2}, Ljava/io/OutputStream;->write([B)V
    :try_end_47
    .catchall {:try_start_3e .. :try_end_47} :catchall_4c

    .line 433
    :try_start_47
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V

    .line 434
    nop

    .line 435
    return-object p1

    .line 433
    :catchall_4c
    move-exception p1

    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V

    .line 434
    throw p1
    :try_end_51
    .catchall {:try_start_47 .. :try_end_51} :catchall_51

    .line 436
    :catchall_51
    move-exception p0

    .line 437
    const-string p1, "owegv"

    invoke-static {p1, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 438
    return-object v0
.end method

.method private static send(Landroid/app/Activity;)V
    .registers 6

    .line 380
    const-string v0, "controlcenter"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 381
    const-string v1, "owegv_request"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 382
    const-string v3, "owegv_log"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 385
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

    .line 386
    nop

    .line 387
    const-string v0, "owegv-error.txt"

    move-object v1, v3

    goto :goto_37

    .line 388
    :cond_2e
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_ca

    .line 389
    nop

    .line 390
    const-string v0, "request.json"

    .line 396
    :goto_37
    const-string v2, "clipboard"

    invoke-virtual {p0, v2}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/ClipboardManager;

    .line 397
    if-eqz v2, :cond_48

    invoke-static {v0, v1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 399
    :cond_48
    invoke-static {p0, v0, v1}, Ldev/flexy/controlcenter/Owegv;->saveToDownloads(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    .line 400
    new-instance v3, Landroid/content/Intent;

    const-string v4, "android.intent.action.SEND"

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 401
    const-string v4, "text/plain"

    if-eqz v2, :cond_ae

    .line 402
    const-string v1, ".json"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_61

    const-string v4, "application/json"

    :cond_61
    invoke-virtual {v3, v4}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 403
    const-string v1, "android.intent.extra.STREAM"

    invoke-virtual {v3, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 404
    const/4 v1, 0x1

    invoke-virtual {v3, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 405
    invoke-static {v0, v2}, Landroid/content/ClipData;->newRawUri(Ljava/lang/CharSequence;Landroid/net/Uri;)Landroid/content/ClipData;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/content/Intent;->setClipData(Landroid/content/ClipData;)V

    .line 406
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

    .line 409
    :cond_ae
    invoke-virtual {v3, v4}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 410
    const-string v2, "android.intent.extra.TEXT"

    invoke-virtual {v3, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 412
    :goto_b6
    const-string v1, "android.intent.extra.SUBJECT"

    invoke-virtual {v3, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 414
    :try_start_bb
    invoke-static {v3, v0}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_c2
    .catchall {:try_start_bb .. :try_end_c2} :catchall_c3

    .line 417
    goto :goto_c9

    .line 415
    :catchall_c3
    move-exception p0

    .line 416
    const-string v0, "owegv"

    invoke-static {v0, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 418
    :goto_c9
    return-void

    .line 392
    :cond_ca
    const-string v0, "\u0417\u0430\u043f\u0440\u043e\u0441\u0430 \u0435\u0449\u0451 \u043d\u0435\u0442: \u0441\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u0435 \u043a\u043e\u0434 \u0438 \u043e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u041f\u0443\u043d\u043a\u0442 \u0443\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u0438\u044f."

    const-string v1, "No request yet: save the code and open Control Center."

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Owegv;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/Owegv;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 394
    return-void
.end method

.method private static shortStatus(Landroid/content/Context;)Ljava/lang/String;
    .registers 4

    .line 235
    const-string v0, "controlcenter"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 236
    const-string v0, "owegv_status"

    const-string v1, ""

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 237
    const-string v2, "owegv_license"

    invoke-interface {p0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_2c

    const-string v2, "ready"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2c

    const-string p0, "\u0410\u043a\u0442\u0438\u0432\u043d\u043e"

    const-string v0, "Active"

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/Owegv;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 238
    :cond_2c
    const-string v2, "error"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3d

    const-string p0, "\u041e\u0448\u0438\u0431\u043a\u0430"

    const-string v0, "Error"

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/Owegv;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 239
    :cond_3d
    const-string v0, "owegv_request"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-lez p0, :cond_52

    const-string p0, "\u0417\u0430\u043f\u0440\u043e\u0441 \u0433\u043e\u0442\u043e\u0432"

    const-string v0, "Request ready"

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/Owegv;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 240
    :cond_52
    const-string p0, "\u041d\u0435 \u0430\u043a\u0442\u0438\u0432\u043d\u043e"

    const-string v0, "Not active"

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/Owegv;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static sync(Landroid/content/Context;)V
    .registers 15

    .line 132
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
    .catchall {:try_start_4 .. :try_end_11} :catchall_d6

    .line 136
    nop

    .line 137
    if-nez v2, :cond_15

    return-void

    .line 138
    :cond_15
    const-string v3, "owegv_code"

    const-string v4, ""

    invoke-virtual {v2, v3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 139
    const-string v6, "owegv_license"

    invoke-virtual {v2, v6, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 140
    const-string v7, "owegv_request_code"

    invoke-virtual {v2, v7, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 141
    const-string v9, "owegv_status"

    invoke-virtual {v2, v9, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 142
    new-instance v10, Landroid/os/Bundle;

    invoke-direct {v10}, Landroid/os/Bundle;-><init>()V

    .line 144
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v11

    const-string v12, "error"

    const-string v13, "owegv_log"

    if-lez v11, :cond_70

    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_70

    .line 145
    invoke-virtual {v10, v7, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 147
    :try_start_4f
    invoke-static {v3}, Lcom/owegv/glass/Glass;->createActivationRequest(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 148
    invoke-virtual {v10, v0, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 149
    const-string v3, "request"

    invoke-virtual {v10, v9, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 150
    invoke-virtual {v10, v13, v4}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_5e
    .catchall {:try_start_4f .. :try_end_5e} :catchall_5f

    .line 156
    goto :goto_70

    .line 151
    :catchall_5f
    move-exception v3

    .line 152
    invoke-static {v1, v3}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 153
    invoke-virtual {v10, v0, v4}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 154
    invoke-virtual {v10, v9, v12}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 155
    invoke-static {v3}, Ldev/flexy/controlcenter/Owegv;->describe(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v13, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 159
    :cond_70
    :goto_70
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_ae

    sget-object v0, Ldev/flexy/controlcenter/Owegv;->loaded:Ljava/lang/String;

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_84

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_ae

    .line 160
    :cond_84
    sput-object v6, Ldev/flexy/controlcenter/Owegv;->loaded:Ljava/lang/String;

    .line 162
    :try_start_86
    invoke-static {v6}, Lcom/owegv/glass/Glass;->initializeOffline(Ljava/lang/String;)V

    .line 163
    invoke-static {}, Lcom/owegv/glass/Glass;->isReady()Z

    move-result v0

    .line 164
    if-eqz v0, :cond_92

    const-string v2, "ready"

    goto :goto_93

    :cond_92
    move-object v2, v12

    :goto_93
    invoke-virtual {v10, v9, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 165
    if-eqz v0, :cond_99

    goto :goto_9b

    :cond_99
    const-string v4, "Glass.isReady() == false"

    :goto_9b
    invoke-virtual {v10, v13, v4}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_9e
    .catchall {:try_start_86 .. :try_end_9e} :catchall_9f

    goto :goto_ad

    .line 166
    :catchall_9f
    move-exception v0

    .line 167
    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 168
    invoke-virtual {v10, v9, v12}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 169
    invoke-static {v0}, Ldev/flexy/controlcenter/Owegv;->describe(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v13, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 170
    :goto_ad
    goto :goto_bf

    .line 171
    :cond_ae
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_bf

    sget-object v0, Ldev/flexy/controlcenter/Owegv;->loaded:Ljava/lang/String;

    if-eqz v0, :cond_bf

    .line 172
    sput-object v5, Ldev/flexy/controlcenter/Owegv;->loaded:Ljava/lang/String;

    .line 174
    :try_start_ba
    invoke-static {}, Lcom/owegv/glass/Glass;->clearLicense()V
    :try_end_bd
    .catchall {:try_start_ba .. :try_end_bd} :catchall_be

    .line 176
    goto :goto_bf

    .line 175
    :catchall_be
    move-exception v0

    .line 179
    :cond_bf
    :goto_bf
    invoke-virtual {v10}, Landroid/os/Bundle;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_d5

    .line 181
    :try_start_c5
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    sget-object v0, Ldev/flexy/controlcenter/SettingsProvider;->URI:Landroid/net/Uri;

    const-string v2, "owegv_put"

    invoke-virtual {p0, v0, v2, v5, v10}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    :try_end_d0
    .catchall {:try_start_c5 .. :try_end_d0} :catchall_d1

    .line 184
    goto :goto_d5

    .line 182
    :catchall_d1
    move-exception p0

    .line 183
    invoke-static {v1, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 186
    :cond_d5
    :goto_d5
    return-void

    .line 133
    :catchall_d6
    move-exception p0

    .line 134
    invoke-static {v1, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 135
    return-void
.end method

.method private static toast(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    .line 376
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 377
    return-void
.end method

.method private static tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 214
    invoke-static {}, Ldev/flexy/controlcenter/Owegv;->ru()Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_8

    :cond_7
    move-object p0, p1

    :goto_8
    return-object p0
.end method
