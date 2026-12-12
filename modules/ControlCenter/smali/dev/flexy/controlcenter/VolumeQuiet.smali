.class final Ldev/flexy/controlcenter/VolumeQuiet;
.super Ljava/lang/Object;
.source "VolumeQuiet.java"


# static fields
.field private static final CALLBACKS:Ljava/lang/String; = "com.android.systemui.volume.VolumeDialogControllerImpl$C"

.field private static logged:Z


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    return-void
.end method

.method static synthetic access$000()Z
    .registers 1

    .line 13
    sget-boolean v0, Ldev/flexy/controlcenter/VolumeQuiet;->logged:Z

    return v0
.end method

.method static synthetic access$002(Z)Z
    .registers 1

    .line 13
    sput-boolean p0, Ldev/flexy/controlcenter/VolumeQuiet;->logged:Z

    return p0
.end method

.method static install(Ljava/lang/ClassLoader;)V
    .registers 4

    .line 22
    :try_start_0
    const-string v0, "com.android.systemui.volume.VolumeDialogControllerImpl$C"

    const/4 v1, 0x0

    invoke-static {v0, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 23
    new-instance v0, Ldev/flexy/controlcenter/VolumeQuiet$1;

    invoke-direct {v0}, Ldev/flexy/controlcenter/VolumeQuiet$1;-><init>()V

    .line 39
    const-string v1, "onShowRequested"

    invoke-static {p0, v1, v0}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v1

    .line 40
    const-string v2, "onKeyEvent"

    invoke-static {p0, v2, v0}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->size()I

    move-result p0

    add-int/2addr v1, p0

    .line 41
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "volume quiet: "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " hooks"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V
    :try_end_3d
    .catchall {:try_start_0 .. :try_end_3d} :catchall_3e

    .line 44
    goto :goto_44

    .line 42
    :catchall_3e
    move-exception p0

    .line 43
    const-string v0, "volume quiet: no com.android.systemui.volume.VolumeDialogControllerImpl$C"

    invoke-static {v0, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 45
    :goto_44
    return-void
.end method
