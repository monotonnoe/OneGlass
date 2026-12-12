.class Ldev/flexy/controlcenter/VolumeQuiet$1;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "VolumeQuiet.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/VolumeQuiet;->install(Ljava/lang/ClassLoader;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 23
    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected beforeHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 3

    .line 27
    :try_start_0
    invoke-static {}, Ldev/flexy/controlcenter/CCHost;->shown()Z

    move-result v0

    if-eqz v0, :cond_19

    .line 28
    # getter for: Ldev/flexy/controlcenter/VolumeQuiet;->logged:Z
    invoke-static {}, Ldev/flexy/controlcenter/VolumeQuiet;->access$000()Z

    move-result v0

    if-nez v0, :cond_15

    .line 29
    const/4 v0, 0x1

    # setter for: Ldev/flexy/controlcenter/VolumeQuiet;->logged:Z
    invoke-static {v0}, Ldev/flexy/controlcenter/VolumeQuiet;->access$002(Z)Z

    .line 30
    const-string v0, "volume quiet: One UI\'s volume panel kept away while Control Center is open"

    invoke-static {v0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    .line 32
    :cond_15
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->setResult(Ljava/lang/Object;)V
    :try_end_19
    .catchall {:try_start_0 .. :try_end_19} :catchall_1a

    .line 36
    :cond_19
    goto :goto_1b

    .line 34
    :catchall_1a
    move-exception p1

    .line 37
    :goto_1b
    return-void
.end method
