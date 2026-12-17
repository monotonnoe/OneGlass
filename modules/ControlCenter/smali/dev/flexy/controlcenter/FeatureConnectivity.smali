.class final Ldev/flexy/controlcenter/FeatureConnectivity;
.super Ljava/lang/Object;
.source "FeatureConnectivity.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .prologue
    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    return-void
.end method

.method static available(Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 2

    .prologue
    .line 92
    :try_start_0
    invoke-static {p0}, Ldev/flexy/controlcenter/ConnState;->available(Ljava/lang/String;)Ljava/lang/Boolean;
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3} :catch_5

    move-result-object v0

    .line 94
    :goto_4
    return-object v0

    .line 93
    :catch_5
    move-exception v0

    .line 94
    const/4 v0, 0x0

    goto :goto_4
.end method

.method static installHooks(Ljava/lang/ClassLoader;)V
    .registers 4

    .prologue
    .line 31
    :try_start_0
    const-string v0, "com.android.systemui.statusbar.policy.SBluetoothControllerImpl"

    const/4 v1, 0x0

    invoke-static {v0, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 33
    const-string v1, "conn: bluetooth controller"

    invoke-static {}, Ldev/flexy/controlcenter/FeatureConnectivity$$Lambda$1;->lambdaFactory$()Ldev/flexy/controlcenter/SafeHook$Body;

    move-result-object v2

    invoke-static {v1, v2}, Ldev/flexy/controlcenter/SafeHook;->after(Ljava/lang/String;Ldev/flexy/controlcenter/SafeHook$Body;)Lde/robv/android/xposed/XC_MethodHook;

    move-result-object v1

    invoke-static {v0, v1}, Lde/robv/android/xposed/XposedBridge;->hookAllConstructors(Ljava/lang/Class;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;
    :try_end_14
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_14} :catch_15

    .line 38
    :goto_14
    return-void

    .line 35
    :catch_15
    move-exception v0

    .line 36
    const-string v1, "conn: no SBluetoothControllerImpl"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/ConnRefl;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_14
.end method

.method static synthetic lambda$installHooks$0(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .prologue
    .line 34
    new-instance v0, Ljava/lang/ref/WeakReference;

    iget-object v1, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/ConnState;->sbt:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method static synthetic lambda$register$1(Ldev/flexy/controlcenter/Modules$Info;)Ldev/flexy/controlcenter/Module;
    .registers 2

    .prologue
    .line 44
    new-instance v0, Ldev/flexy/controlcenter/ConnPageModule;

    invoke-direct {v0, p0}, Ldev/flexy/controlcenter/ConnPageModule;-><init>(Ldev/flexy/controlcenter/Modules$Info;)V

    return-object v0
.end method

.method static onLongPress(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;Ljava/lang/String;)V
    .registers 7

    .prologue
    .line 130
    :try_start_0
    instance-of v1, p1, Ldev/flexy/controlcenter/ConnectivityModule;

    if-eqz v1, :cond_1c

    move-object v0, p1

    check-cast v0, Ldev/flexy/controlcenter/ConnectivityModule;

    move-object v1, v0

    invoke-virtual {v1}, Ldev/flexy/controlcenter/ConnectivityModule;->list()Z

    move-result v1

    if-eqz v1, :cond_1c

    .line 131
    invoke-static {p2}, Ldev/flexy/controlcenter/TileMenu;->forPart(Ljava/lang/String;)Ldev/flexy/controlcenter/ConnMenu;

    move-result-object v1

    .line 132
    if-eqz v1, :cond_1b

    invoke-virtual {v1, p0, p1, p2}, Ldev/flexy/controlcenter/ConnMenu;->fromPart(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;Ljava/lang/String;)Ldev/flexy/controlcenter/ConnMenu;

    move-result-object v1

    invoke-virtual {v1, p0}, Ldev/flexy/controlcenter/ConnMenu;->show(Ldev/flexy/controlcenter/CCView;)Ldev/flexy/controlcenter/ConnMenu;

    .line 139
    :cond_1b
    :goto_1b
    return-void

    .line 135
    :cond_1c
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/ConnExpanded;->open(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;)V
    :try_end_1f
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_1f} :catch_20

    goto :goto_1b

    .line 136
    :catch_20
    move-exception v1

    .line 137
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "conn: hold "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_1b
.end method

.method static onShown(Z)V
    .registers 3

    .prologue
    .line 67
    if-eqz p0, :cond_5

    :try_start_2
    invoke-static {}, Ldev/flexy/controlcenter/ConnState;->changed()V
    :try_end_5
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_5} :catch_6

    .line 71
    :cond_5
    :goto_5
    return-void

    .line 68
    :catch_6
    move-exception v0

    .line 69
    const-string v1, "conn: shown"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/ConnRefl;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_5
.end method

.method static onTap(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;Ljava/lang/String;)V
    .registers 6

    .prologue
    .line 100
    if-nez p2, :cond_3

    .line 122
    :goto_2
    return-void

    .line 102
    :cond_3
    const/4 v0, -0x1

    :try_start_4
    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_60

    :cond_b
    :goto_b
    packed-switch v0, :pswitch_data_72

    goto :goto_2

    .line 105
    :pswitch_f
    invoke-static {}, Ldev/flexy/controlcenter/ConnState;->toggleQuickShare()V
    :try_end_12
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_12} :catch_13

    goto :goto_2

    .line 119
    :catch_13
    move-exception v0

    .line 120
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "conn: tap "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_2

    .line 102
    :sswitch_2b
    :try_start_2b
    const-string v1, "share"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    const/4 v0, 0x0

    goto :goto_b

    :sswitch_35
    const-string v1, "hotspot"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    const/4 v0, 0x1

    goto :goto_b

    :sswitch_3f
    const-string v1, "vpn"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    const/4 v0, 0x2

    goto :goto_b

    :sswitch_49
    const-string v1, "nfc"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    const/4 v0, 0x3

    goto :goto_b

    .line 108
    :pswitch_53
    invoke-static {}, Ldev/flexy/controlcenter/ConnState;->toggleHotspot()V

    goto :goto_2

    .line 111
    :pswitch_57
    invoke-static {}, Ldev/flexy/controlcenter/ConnState;->toggleVpn()V

    goto :goto_2

    .line 114
    :pswitch_5b
    invoke-static {}, Ldev/flexy/controlcenter/ConnState;->toggleNfc()V
    :try_end_5e
    .catch Ljava/lang/Throwable; {:try_start_2b .. :try_end_5e} :catch_13

    goto :goto_2

    .line 102
    nop

    :sswitch_data_60
    .sparse-switch
        0x1a9ab -> :sswitch_49
        0x1c8f4 -> :sswitch_3f
        0x6854fdf -> :sswitch_2b
        0x418a9ecf -> :sswitch_35
    .end sparse-switch

    :pswitch_data_72
    .packed-switch 0x0
        :pswitch_f
        :pswitch_53
        :pswitch_57
        :pswitch_5b
    .end packed-switch
.end method

.method static quickShareOn()Z
    .registers 1

    .prologue
    .line 75
    :try_start_0
    invoke-static {}, Ldev/flexy/controlcenter/ConnState;->quickShareOn()Z
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3} :catch_5

    move-result v0

    .line 77
    :goto_4
    return v0

    .line 76
    :catch_5
    move-exception v0

    .line 77
    const/4 v0, 0x0

    goto :goto_4
.end method

.method static register()V
    .registers 2

    .prologue
    .line 43
    :try_start_0
    const-string v0, "connectivity"

    invoke-static {v0}, Ldev/flexy/controlcenter/Modules;->info(Ljava/lang/String;)Ldev/flexy/controlcenter/Modules$Info;

    move-result-object v0

    .line 44
    if-eqz v0, :cond_f

    invoke-static {}, Ldev/flexy/controlcenter/FeatureConnectivity$$Lambda$2;->lambdaFactory$()Ldev/flexy/controlcenter/Fn$Factory;

    move-result-object v1

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Modules;->register(Ldev/flexy/controlcenter/Modules$Info;Ldev/flexy/controlcenter/Fn$Factory;)V
    :try_end_f
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_f} :catch_18

    .line 49
    :cond_f
    :goto_f
    :try_start_f
    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus;->registerGlyphs()V
    :try_end_12
    .catch Ljava/lang/Throwable; {:try_start_f .. :try_end_12} :catch_1f

    .line 54
    :goto_12
    :try_start_12
    sget-object v0, Ldev/flexy/controlcenter/ConnState;->LISTENER:Ldev/flexy/controlcenter/Controls$Listener;

    invoke-static {v0}, Ldev/flexy/controlcenter/Controls;->listen(Ldev/flexy/controlcenter/Controls$Listener;)V
    :try_end_17
    .catch Ljava/lang/Throwable; {:try_start_12 .. :try_end_17} :catch_26

    .line 58
    :goto_17
    return-void

    .line 45
    :catch_18
    move-exception v0

    .line 46
    const-string v1, "conn: register kind"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_f

    .line 50
    :catch_1f
    move-exception v0

    .line 51
    const-string v1, "conn: glyphs"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_12

    .line 55
    :catch_26
    move-exception v0

    .line 56
    const-string v1, "conn: listen"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_17
.end method

.method static status(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .prologue
    .line 83
    :try_start_0
    invoke-static {p0}, Ldev/flexy/controlcenter/ConnState;->status(Ljava/lang/String;)Ljava/lang/String;
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3} :catch_5

    move-result-object v0

    .line 86
    :goto_4
    return-object v0

    .line 84
    :catch_5
    move-exception v0

    .line 85
    const-string v1, "conn: status"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/ConnRefl;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 86
    const/4 v0, 0x0

    goto :goto_4
.end method
