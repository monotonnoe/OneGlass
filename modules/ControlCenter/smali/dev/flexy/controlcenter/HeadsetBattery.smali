.class final Ldev/flexy/controlcenter/HeadsetBattery;
.super Ljava/lang/Object;
.source "HeadsetBattery.java"


# static fields
.field private static final QUERY_MS:J = 0xfa0L

.field private static askedAt:J

.field private static volatile asking:Z

.field private static bg:Landroid/os/Handler;

.field private static volatile level:I

.field private static thread:Landroid/os/HandlerThread;

.field private static viewRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ldev/flexy/controlcenter/CCView;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 25
    const/4 v0, -0x1

    sput v0, Ldev/flexy/controlcenter/HeadsetBattery;->level:I

    .line 30
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/HeadsetBattery;->viewRef:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;)I
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 22
    invoke-static {p0}, Ldev/flexy/controlcenter/HeadsetBattery;->read(Landroid/content/Context;)I

    move-result p0

    return p0
.end method

.method static synthetic access$100()I
    .registers 1

    .line 22
    sget v0, Ldev/flexy/controlcenter/HeadsetBattery;->level:I

    return v0
.end method

.method static synthetic access$102(I)I
    .registers 1

    .line 22
    sput p0, Ldev/flexy/controlcenter/HeadsetBattery;->level:I

    return p0
.end method

.method static synthetic access$200()Ljava/lang/ref/WeakReference;
    .registers 1

    .line 22
    sget-object v0, Ldev/flexy/controlcenter/HeadsetBattery;->viewRef:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method static synthetic access$302(Z)Z
    .registers 1

    .line 22
    sput-boolean p0, Ldev/flexy/controlcenter/HeadsetBattery;->asking:Z

    return p0
.end method

.method private static ask(Ldev/flexy/controlcenter/CCView;)V
    .registers 7

    .line 41
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 42
    sget-boolean v2, Ldev/flexy/controlcenter/HeadsetBattery;->asking:Z

    if-nez v2, :cond_72

    sget-wide v2, Ldev/flexy/controlcenter/HeadsetBattery;->askedAt:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_1b

    sget-wide v2, Ldev/flexy/controlcenter/HeadsetBattery;->askedAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0xfa0

    cmp-long v2, v2, v4

    if-gez v2, :cond_1b

    goto :goto_72

    .line 45
    :cond_1b
    sput-wide v0, Ldev/flexy/controlcenter/HeadsetBattery;->askedAt:J

    .line 46
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/HeadsetBattery;->asking:Z

    .line 47
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/HeadsetBattery;->viewRef:Ljava/lang/ref/WeakReference;

    .line 48
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_3a

    .line 49
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    goto :goto_3e

    :cond_3a
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getContext()Landroid/content/Context;

    move-result-object p0

    .line 51
    :goto_3e
    :try_start_3e
    sget-object v0, Ldev/flexy/controlcenter/HeadsetBattery;->bg:Landroid/os/Handler;

    if-nez v0, :cond_5d

    .line 52
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "cc-headset"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    sput-object v0, Ldev/flexy/controlcenter/HeadsetBattery;->thread:Landroid/os/HandlerThread;

    .line 53
    sget-object v0, Ldev/flexy/controlcenter/HeadsetBattery;->thread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 54
    new-instance v0, Landroid/os/Handler;

    sget-object v1, Ldev/flexy/controlcenter/HeadsetBattery;->thread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Ldev/flexy/controlcenter/HeadsetBattery;->bg:Landroid/os/Handler;

    .line 56
    :cond_5d
    sget-object v0, Ldev/flexy/controlcenter/HeadsetBattery;->bg:Landroid/os/Handler;

    new-instance v1, Ldev/flexy/controlcenter/HeadsetBattery$1;

    invoke-direct {v1, p0}, Ldev/flexy/controlcenter/HeadsetBattery$1;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_67
    .catchall {:try_start_3e .. :try_end_67} :catchall_68

    .line 83
    goto :goto_71

    .line 80
    :catchall_68
    move-exception p0

    .line 81
    const/4 v0, 0x0

    sput-boolean v0, Ldev/flexy/controlcenter/HeadsetBattery;->asking:Z

    .line 82
    const-string v0, "headset thread"

    invoke-static {v0, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 84
    :goto_71
    return-void

    .line 43
    :cond_72
    :goto_72
    return-void
.end method

.method static level(Ldev/flexy/controlcenter/CCView;)I
    .registers 1

    .line 36
    invoke-static {p0}, Ldev/flexy/controlcenter/HeadsetBattery;->ask(Ldev/flexy/controlcenter/CCView;)V

    .line 37
    sget p0, Ldev/flexy/controlcenter/HeadsetBattery;->level:I

    return p0
.end method

.method private static read(Landroid/content/Context;)I
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 87
    const-class v0, Landroid/bluetooth/BluetoothManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/bluetooth/BluetoothManager;

    .line 88
    if-eqz p0, :cond_f

    invoke-virtual {p0}, Landroid/bluetooth/BluetoothManager;->getAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object p0

    goto :goto_10

    :cond_f
    const/4 p0, 0x0

    .line 89
    :goto_10
    const/4 v0, -0x1

    if-eqz p0, :cond_95

    invoke-virtual {p0}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v1

    if-nez v1, :cond_1b

    goto/16 :goto_95

    .line 92
    :cond_1b
    invoke-virtual {p0}, Landroid/bluetooth/BluetoothAdapter;->getBondedDevices()Ljava/util/Set;

    move-result-object p0

    .line 93
    if-eqz p0, :cond_94

    invoke-interface {p0}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_29

    goto/16 :goto_94

    .line 96
    :cond_29
    const-class v1, Landroid/bluetooth/BluetoothDevice;

    const-string v2, "isConnected"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 97
    const-class v2, Landroid/bluetooth/BluetoothDevice;

    const-string v4, "getBatteryLevel"

    new-array v5, v3, [Ljava/lang/Class;

    invoke-virtual {v2, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 98
    nop

    .line 99
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    move v4, v0

    :cond_44
    :goto_44
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_93

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/bluetooth/BluetoothDevice;

    .line 100
    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    new-array v7, v3, [Ljava/lang/Object;

    invoke-virtual {v1, v5, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_5f

    .line 101
    goto :goto_44

    .line 103
    :cond_5f
    new-array v6, v3, [Ljava/lang/Object;

    invoke-virtual {v2, v5, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    .line 104
    instance-of v7, v6, Ljava/lang/Integer;

    if-eqz v7, :cond_70

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    goto :goto_71

    :cond_70
    move v6, v0

    .line 105
    :goto_71
    if-ltz v6, :cond_44

    const/16 v7, 0x64

    if-le v6, v7, :cond_78

    .line 106
    goto :goto_44

    .line 108
    :cond_78
    invoke-virtual {v5}, Landroid/bluetooth/BluetoothDevice;->getBluetoothClass()Landroid/bluetooth/BluetoothClass;

    move-result-object v5

    .line 109
    const/16 v7, 0x1f00

    if-eqz v5, :cond_85

    invoke-virtual {v5}, Landroid/bluetooth/BluetoothClass;->getMajorDeviceClass()I

    move-result v5

    goto :goto_86

    :cond_85
    move v5, v7

    .line 110
    :goto_86
    const/16 v8, 0x400

    if-ne v5, v8, :cond_8b

    .line 111
    return v6

    .line 113
    :cond_8b
    if-eq v5, v7, :cond_91

    const/16 v7, 0x700

    if-ne v5, v7, :cond_92

    .line 114
    :cond_91
    move v4, v6

    .line 116
    :cond_92
    goto :goto_44

    .line 117
    :cond_93
    return v4

    .line 94
    :cond_94
    :goto_94
    return v0

    .line 90
    :cond_95
    :goto_95
    return v0
.end method
