.class final Ldev/flexy/controlcenter/BudsNoise;
.super Ljava/lang/Object;
.source "BudsNoise.java"


# static fields
.field static final ADAPTIVE:I = 0x3

.field static final AMBIENT:I = 0x2

.field static final ANC:I = 0x1

.field private static final FRESH_MS:J = 0x190L

.field static final OFF:I = 0x0

.field private static final ORDER:[I

.field private static final PENDING_MS:J = 0x5dcL

.field private static final SMEP:Ljava/lang/String; = "com.samsung.android.bluetooth.SmepTag"

.field static final UNKNOWN:I = -0x1

.field private static final battery:[I

.field private static device:Landroid/bluetooth/BluetoothDevice;

.field private static deviceName:Ljava/lang/String;

.field private static getTag:Ljava/lang/reflect/Method;

.field private static glyphs:Z

.field private static mode:I

.field private static pending:I

.field private static pendingUntil:J

.field private static readAt:J

.field private static reflectFailed:Z

.field private static semGet:Ljava/lang/reflect/Method;

.field private static semSet:Ljava/lang/reflect/Method;

.field private static smep:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static smepKey:Ljava/lang/reflect/Method;

.field private static supported:[Z


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 33
    const/4 v0, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x3

    filled-new-array {v2, v3, v0, v1}, [I

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/BudsNoise;->ORDER:[I

    .line 48
    const/4 v0, 0x4

    new-array v0, v0, [Z

    sput-object v0, Ldev/flexy/controlcenter/BudsNoise;->supported:[Z

    .line 49
    const/4 v0, -0x1

    sput v0, Ldev/flexy/controlcenter/BudsNoise;->mode:I

    .line 50
    sput v0, Ldev/flexy/controlcenter/BudsNoise;->pending:I

    .line 53
    filled-new-array {v0, v0, v0}, [I

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/BudsNoise;->battery:[I

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    return-void
.end method

.method static synthetic access$000(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/DSSliderPanel$Button;)V
    .registers 2

    .line 24
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/BudsNoise;->menu(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/DSSliderPanel$Button;)V

    return-void
.end method

.method static synthetic access$100()V
    .registers 0

    .line 24
    invoke-static {}, Ldev/flexy/controlcenter/BudsNoise;->settings()V

    return-void
.end method

.method private static active()Landroid/bluetooth/BluetoothDevice;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 320
    invoke-static {}, Ldev/flexy/controlcenter/BudsNoise;->context()Landroid/content/Context;

    move-result-object v0

    .line 321
    const/4 v1, 0x0

    if-eqz v0, :cond_10

    const-class v2, Landroid/bluetooth/BluetoothManager;

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/bluetooth/BluetoothManager;

    goto :goto_11

    :cond_10
    move-object v0, v1

    .line 322
    :goto_11
    if-eqz v0, :cond_18

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothManager;->getAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    goto :goto_19

    :cond_18
    move-object v0, v1

    .line 323
    :goto_19
    if-eqz v0, :cond_6a

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v2

    if-nez v2, :cond_22

    goto :goto_6a

    .line 326
    :cond_22
    const-class v2, Landroid/bluetooth/BluetoothAdapter;

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    const-string v4, "getActiveDevices"

    invoke-virtual {v2, v4, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 327
    const/4 v3, 0x2

    const/16 v4, 0x16

    const/4 v5, 0x1

    filled-new-array {v3, v5, v4}, [I

    move-result-object v3

    const/4 v4, 0x0

    move v5, v4

    :goto_3a
    const/4 v6, 0x3

    if-ge v5, v6, :cond_69

    aget v6, v3, v5

    .line 328
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v2, v0, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    .line 329
    instance-of v7, v6, Ljava/util/List;

    if-eqz v7, :cond_66

    check-cast v6, Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_66

    invoke-interface {v6, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    instance-of v7, v7, Landroid/bluetooth/BluetoothDevice;

    if-eqz v7, :cond_66

    .line 330
    invoke-interface {v6, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/bluetooth/BluetoothDevice;

    return-object v0

    .line 327
    :cond_66
    add-int/lit8 v5, v5, 0x1

    goto :goto_3a

    .line 333
    :cond_69
    return-object v1

    .line 324
    :cond_6a
    :goto_6a
    return-object v1
.end method

.method static addButton(Ldev/flexy/controlcenter/DSSliderPanel;)V
    .registers 11

    .line 63
    :try_start_0
    sget-boolean v0, Ldev/flexy/controlcenter/BudsNoise;->glyphs:Z

    const/4 v1, 0x1

    if-nez v0, :cond_a

    .line 64
    sput-boolean v1, Ldev/flexy/controlcenter/BudsNoise;->glyphs:Z

    .line 65
    invoke-static {}, Ldev/flexy/controlcenter/BudsNoise;->registerGlyphs()V

    .line 67
    :cond_a
    invoke-static {v1}, Ldev/flexy/controlcenter/BudsNoise;->refresh(Z)Z

    move-result v0

    if-eqz v0, :cond_45

    invoke-static {}, Ldev/flexy/controlcenter/BudsNoise;->anySupported()Z

    move-result v0

    if-nez v0, :cond_17

    goto :goto_45

    .line 70
    :cond_17
    invoke-static {}, Ldev/flexy/controlcenter/BudsNoise;->title()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ldev/flexy/controlcenter/BudsNoise$1;

    invoke-direct {v3}, Ldev/flexy/controlcenter/BudsNoise$1;-><init>()V

    new-instance v4, Ldev/flexy/controlcenter/BudsNoise$2;

    invoke-direct {v4}, Ldev/flexy/controlcenter/BudsNoise$2;-><init>()V

    new-instance v5, Ldev/flexy/controlcenter/BudsNoise$3;

    invoke-direct {v5}, Ldev/flexy/controlcenter/BudsNoise$3;-><init>()V

    new-instance v8, Ldev/flexy/controlcenter/BudsNoise$4;

    invoke-direct {v8}, Ldev/flexy/controlcenter/BudsNoise$4;-><init>()V

    const/4 v9, 0x0

    const/4 v6, 0x0

    const v7, -0xff7701

    move-object v1, p0

    invoke-virtual/range {v1 .. v9}, Ldev/flexy/controlcenter/DSSliderPanel;->button(Ljava/lang/String;Ldev/flexy/controlcenter/Fn$Str;Ldev/flexy/controlcenter/Fn$Str;Ldev/flexy/controlcenter/Fn$Bool;IILdev/flexy/controlcenter/DSSliderPanel$Action;Z)Ldev/flexy/controlcenter/DSSliderPanel$Button;

    move-result-object v0

    .line 93
    iget-object v1, p0, Ldev/flexy/controlcenter/DSSliderPanel;->buttons:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 94
    iget-object p0, p0, Ldev/flexy/controlcenter/DSSliderPanel;->buttons:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {p0, v1, v0}, Ljava/util/List;->add(ILjava/lang/Object;)V
    :try_end_44
    .catchall {:try_start_0 .. :try_end_44} :catchall_46

    .line 97
    goto :goto_4c

    .line 68
    :cond_45
    :goto_45
    return-void

    .line 95
    :catchall_46
    move-exception p0

    .line 96
    const-string v0, "buds: button"

    invoke-static {v0, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 98
    :goto_4c
    return-void
.end method

.method private static anySupported()Z
    .registers 3

    .line 207
    sget-object v0, Ldev/flexy/controlcenter/BudsNoise;->supported:[Z

    const/4 v1, 0x1

    aget-boolean v0, v0, v1

    if-nez v0, :cond_17

    sget-object v0, Ldev/flexy/controlcenter/BudsNoise;->supported:[Z

    const/4 v2, 0x2

    aget-boolean v0, v0, v2

    if-nez v0, :cond_17

    sget-object v0, Ldev/flexy/controlcenter/BudsNoise;->supported:[Z

    const/4 v2, 0x3

    aget-boolean v0, v0, v2

    if-eqz v0, :cond_16

    goto :goto_17

    :cond_16
    const/4 v1, 0x0

    :cond_17
    :goto_17
    return v1
.end method

.method private static context()Landroid/content/Context;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 315
    const-string v0, "android.app.ActivityThread"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    const-string v3, "currentApplication"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v2, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    return-object v0
.end method

.method private static feature([BLjava/lang/String;)Z
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 383
    const/4 v0, 0x0

    if-eqz p0, :cond_4a

    array-length v1, p0

    const/4 v2, 0x5

    if-ge v1, v2, :cond_8

    goto :goto_4a

    .line 386
    :cond_8
    invoke-static {p1}, Ldev/flexy/controlcenter/BudsNoise;->smepTag(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 387
    const/4 v1, 0x2

    .line 388
    :goto_d
    add-int/lit8 v2, v1, 0x3

    array-length v3, p0

    if-gt v2, v3, :cond_49

    .line 389
    aget-byte v3, p0, v1

    and-int/lit16 v3, v3, 0xff

    add-int/lit8 v4, v1, 0x1

    aget-byte v4, p0, v4

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x8

    or-int/2addr v3, v4

    .line 390
    add-int/lit8 v4, v1, 0x2

    aget-byte v4, p0, v4

    and-int/lit16 v4, v4, 0xff

    .line 391
    add-int v5, v2, v4

    array-length v6, p0

    if-le v5, v6, :cond_2b

    .line 392
    goto :goto_49

    .line 394
    :cond_2b
    if-lez v4, :cond_45

    sget-object v5, Ldev/flexy/controlcenter/BudsNoise;->smepKey:Ljava/lang/reflect/Method;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const/4 v6, 0x0

    invoke-virtual {v5, v6, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, p1, :cond_45

    .line 395
    aget-byte p0, p0, v2

    const/4 p1, 0x1

    if-ne p0, p1, :cond_44

    move v0, p1

    :cond_44
    return v0

    .line 397
    :cond_45
    add-int/lit8 v4, v4, 0x3

    add-int/2addr v1, v4

    .line 398
    goto :goto_d

    .line 399
    :cond_49
    :goto_49
    return v0

    .line 384
    :cond_4a
    :goto_4a
    return v0
.end method

.method private static get(Landroid/bluetooth/BluetoothDevice;I)[B
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 367
    sget-object v0, Ldev/flexy/controlcenter/BudsNoise;->semGet:Ljava/lang/reflect/Method;

    int-to-byte v1, p1

    shr-int/lit8 p1, p1, 0x8

    int-to-byte p1, p1

    const/4 v2, 0x2

    new-array v2, v2, [B

    const/4 v3, 0x0

    aput-byte v1, v2, v3

    const/4 v1, 0x1

    aput-byte p1, v2, v1

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    return-object p0
.end method

.method static glyph(I)Ljava/lang/String;
    .registers 1

    .line 156
    packed-switch p0, :pswitch_data_10

    .line 164
    const-string p0, "nc.off"

    return-object p0

    .line 162
    :pswitch_6
    const-string p0, "nc.adapt"

    return-object p0

    .line 160
    :pswitch_9
    const-string p0, "nc.amb"

    return-object p0

    .line 158
    :pswitch_c
    const-string p0, "nc.anc"

    return-object p0

    nop

    :pswitch_data_10
    .packed-switch 0x1
        :pswitch_c
        :pswitch_9
        :pswitch_6
    .end packed-switch
.end method

.method private static header()Ljava/lang/String;
    .registers 5

    .line 170
    new-instance v0, Ljava/lang/StringBuilder;

    sget-object v1, Ldev/flexy/controlcenter/BudsNoise;->deviceName:Ljava/lang/String;

    if-eqz v1, :cond_9

    sget-object v1, Ldev/flexy/controlcenter/BudsNoise;->deviceName:Ljava/lang/String;

    goto :goto_b

    :cond_9
    const-string v1, "Buds"

    :goto_b
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 171
    const-string v1, "\u041b"

    const-string v2, "L"

    invoke-static {v1, v2}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041f"

    const-string v3, "R"

    invoke-static {v2, v3}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "\u0424\u0443\u0442\u043b\u044f\u0440"

    const-string v4, "Case"

    invoke-static {v3, v4}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    filled-new-array {v1, v2, v3}, [Ljava/lang/String;

    move-result-object v1

    .line 172
    const/4 v2, 0x0

    :goto_2b
    const/4 v3, 0x3

    if-ge v2, v3, :cond_56

    .line 173
    sget-object v3, Ldev/flexy/controlcenter/BudsNoise;->battery:[I

    aget v3, v3, v2

    if-ltz v3, :cond_53

    .line 174
    const-string v3, " \u00b7 "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    aget-object v4, v1, v2

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v4, 0x20

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v4, Ldev/flexy/controlcenter/BudsNoise;->battery:[I

    aget v4, v4, v2

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " %"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 172
    :cond_53
    add-int/lit8 v2, v2, 0x1

    goto :goto_2b

    .line 177
    :cond_56
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static menu(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/DSSliderPanel$Button;)V
    .registers 10

    .line 102
    const/4 v0, 0x1

    :try_start_1
    invoke-static {v0}, Ldev/flexy/controlcenter/BudsNoise;->refresh(Z)Z

    .line 103
    new-instance v0, Ldev/flexy/controlcenter/Menu;

    invoke-direct {v0}, Ldev/flexy/controlcenter/Menu;-><init>()V

    iget-object v1, p1, Ldev/flexy/controlcenter/DSSliderPanel$Button;->circle:Landroid/graphics/RectF;

    iget-object p1, p1, Ldev/flexy/controlcenter/DSSliderPanel$Button;->circle:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result p1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr p1, v2

    invoke-virtual {v0, v1, p1}, Ldev/flexy/controlcenter/Menu;->from(Landroid/graphics/RectF;F)Ldev/flexy/controlcenter/Menu;

    move-result-object p1

    .line 104
    const-string v0, "headphones"

    invoke-static {}, Ldev/flexy/controlcenter/BudsNoise;->header()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Ldev/flexy/controlcenter/Menu;->header(Ljava/lang/String;Ljava/lang/String;)Ldev/flexy/controlcenter/Menu;

    .line 105
    sget-object v0, Ldev/flexy/controlcenter/BudsNoise;->ORDER:[I

    array-length v1, v0

    const/4 v2, 0x0

    :goto_25
    if-ge v2, v1, :cond_4a

    aget v3, v0, v2

    .line 106
    if-eqz v3, :cond_32

    sget-object v4, Ldev/flexy/controlcenter/BudsNoise;->supported:[Z

    aget-boolean v4, v4, v3

    if-nez v4, :cond_32

    .line 107
    goto :goto_47

    .line 109
    :cond_32
    invoke-static {v3}, Ldev/flexy/controlcenter/BudsNoise;->glyph(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3}, Ldev/flexy/controlcenter/BudsNoise;->name(I)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ldev/flexy/controlcenter/BudsNoise$5;

    invoke-direct {v6, v3}, Ldev/flexy/controlcenter/BudsNoise$5;-><init>(I)V

    new-instance v7, Ldev/flexy/controlcenter/BudsNoise$6;

    invoke-direct {v7, v3}, Ldev/flexy/controlcenter/BudsNoise$6;-><init>(I)V

    invoke-virtual {p1, v4, v5, v6, v7}, Ldev/flexy/controlcenter/Menu;->check(Ljava/lang/String;Ljava/lang/String;Ldev/flexy/controlcenter/Fn$Bool;Ljava/lang/Runnable;)Ldev/flexy/controlcenter/Menu;

    .line 105
    :goto_47
    add-int/lit8 v2, v2, 0x1

    goto :goto_25

    .line 121
    :cond_4a
    invoke-virtual {p1}, Ldev/flexy/controlcenter/Menu;->separator()Ldev/flexy/controlcenter/Menu;

    .line 122
    const-string v0, "gear"

    const-string v1, "\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u043d\u0430\u0443\u0448\u043d\u0438\u043a\u043e\u0432"

    const-string v2, "Earbuds Settings"

    invoke-static {v1, v2}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ldev/flexy/controlcenter/BudsNoise$7;

    invoke-direct {v2}, Ldev/flexy/controlcenter/BudsNoise$7;-><init>()V

    invoke-virtual {p1, v0, v1, v2}, Ldev/flexy/controlcenter/Menu;->item(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Ldev/flexy/controlcenter/Menu;

    .line 128
    invoke-virtual {p1, p0}, Ldev/flexy/controlcenter/Menu;->show(Ldev/flexy/controlcenter/CCView;)Ldev/flexy/controlcenter/Menu;
    :try_end_62
    .catchall {:try_start_1 .. :try_end_62} :catchall_63

    .line 131
    goto :goto_69

    .line 129
    :catchall_63
    move-exception p0

    .line 130
    const-string p1, "buds: menu"

    invoke-static {p1, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 132
    :goto_69
    return-void
.end method

.method static name(I)Ljava/lang/String;
    .registers 2

    .line 141
    packed-switch p0, :pswitch_data_2a

    .line 151
    const-string p0, ""

    return-object p0

    .line 147
    :pswitch_6
    const-string p0, "\u0410\u0434\u0430\u043f\u0442\u0438\u0432\u043d\u044b\u0439"

    const-string v0, "Adaptive"

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 145
    :pswitch_f
    const-string p0, "\u041e\u043a\u0440\u0443\u0436\u0430\u044e\u0449\u0438\u0435 \u0437\u0432\u0443\u043a\u0438"

    const-string v0, "Ambient Sound"

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 143
    :pswitch_18
    const-string p0, "\u0428\u0443\u043c\u043e\u043f\u043e\u0434\u0430\u0432\u043b\u0435\u043d\u0438\u0435"

    const-string v0, "Noise Cancellation"

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 149
    :pswitch_21
    const-string p0, "\u0412\u044b\u043a\u043b."

    const-string v0, "Off"

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_data_2a
    .packed-switch 0x0
        :pswitch_21
        :pswitch_18
        :pswitch_f
        :pswitch_6
    .end packed-switch
.end method

.method private static put(Landroid/bluetooth/BluetoothDevice;Ljava/lang/String;Z)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 377
    invoke-static {p1}, Ldev/flexy/controlcenter/BudsNoise;->tag(Ljava/lang/String;)I

    move-result p1

    .line 378
    sget-object v0, Ldev/flexy/controlcenter/BudsNoise;->semSet:Ljava/lang/reflect/Method;

    int-to-byte v1, p1

    shr-int/lit8 p1, p1, 0x8

    int-to-byte p1, p1

    int-to-byte p2, p2

    const/4 v2, 0x4

    new-array v2, v2, [B

    const/4 v3, 0x0

    aput-byte v1, v2, v3

    const/4 v1, 0x1

    aput-byte p1, v2, v1

    const/4 p1, 0x2

    aput-byte v1, v2, p1

    const/4 p1, 0x3

    aput-byte p2, v2, p1

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 379
    return-void
.end method

.method private static reflect()Z
    .registers 6

    .line 337
    const-class v0, [B

    sget-object v1, Ldev/flexy/controlcenter/BudsNoise;->semGet:Ljava/lang/reflect/Method;

    const/4 v2, 0x1

    if-eqz v1, :cond_8

    .line 338
    return v2

    .line 340
    :cond_8
    sget-boolean v1, Ldev/flexy/controlcenter/BudsNoise;->reflectFailed:Z

    const/4 v3, 0x0

    if-eqz v1, :cond_e

    .line 341
    return v3

    .line 344
    :cond_e
    :try_start_e
    const-string v1, "com.samsung.android.bluetooth.SmepTag"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    sput-object v1, Ldev/flexy/controlcenter/BudsNoise;->smep:Ljava/lang/Class;

    .line 345
    sget-object v1, Ldev/flexy/controlcenter/BudsNoise;->smep:Ljava/lang/Class;

    const-string v4, "getTag"

    new-array v5, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Ldev/flexy/controlcenter/BudsNoise;->getTag:Ljava/lang/reflect/Method;

    .line 346
    sget-object v1, Ldev/flexy/controlcenter/BudsNoise;->smep:Ljava/lang/Class;

    const-string v4, "getSmepKey"

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v5}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v1, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Ldev/flexy/controlcenter/BudsNoise;->smepKey:Ljava/lang/reflect/Method;

    .line 347
    const-class v1, Landroid/bluetooth/BluetoothDevice;

    const-string v4, "semGetMetadata"

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v1, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Ldev/flexy/controlcenter/BudsNoise;->semGet:Ljava/lang/reflect/Method;

    .line 348
    const-class v1, Landroid/bluetooth/BluetoothDevice;

    const-string v4, "semSetMetadata"

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v1, v4, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/BudsNoise;->semSet:Ljava/lang/reflect/Method;
    :try_end_4e
    .catchall {:try_start_e .. :try_end_4e} :catchall_4f

    .line 349
    return v2

    .line 350
    :catchall_4f
    move-exception v0

    .line 351
    sput-boolean v2, Ldev/flexy/controlcenter/BudsNoise;->reflectFailed:Z

    .line 352
    const-string v1, "buds: no SMEP on this phone"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 353
    return v3
.end method

.method private static refresh(Z)Z
    .registers 9

    .line 212
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Ldev/flexy/controlcenter/BudsNoise;->readAt:J

    .line 214
    const/4 v0, 0x0

    :try_start_7
    invoke-static {}, Ldev/flexy/controlcenter/BudsNoise;->reflect()Z

    move-result v1

    if-nez v1, :cond_e

    .line 215
    return v0

    .line 217
    :cond_e
    invoke-static {}, Ldev/flexy/controlcenter/BudsNoise;->active()Landroid/bluetooth/BluetoothDevice;

    move-result-object v1

    .line 218
    sput-object v1, Ldev/flexy/controlcenter/BudsNoise;->device:Landroid/bluetooth/BluetoothDevice;

    .line 219
    const/4 v2, -0x1

    if-nez v1, :cond_1a

    .line 220
    sput v2, Ldev/flexy/controlcenter/BudsNoise;->mode:I
    :try_end_19
    .catchall {:try_start_7 .. :try_end_19} :catchall_c0

    .line 221
    return v0

    .line 223
    :cond_1a
    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-eqz p0, :cond_8c

    .line 225
    :try_start_1f
    invoke-virtual {v1}, Landroid/bluetooth/BluetoothDevice;->getAlias()Ljava/lang/String;

    move-result-object p0

    .line 226
    if-eqz p0, :cond_2c

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_2c

    goto :goto_30

    :cond_2c
    invoke-virtual {v1}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object p0

    :goto_30
    sput-object p0, Ldev/flexy/controlcenter/BudsNoise;->deviceName:Ljava/lang/String;
    :try_end_32
    .catchall {:try_start_1f .. :try_end_32} :catchall_33

    .line 229
    goto :goto_37

    .line 227
    :catchall_33
    move-exception p0

    .line 228
    const/4 p0, 0x0

    :try_start_35
    sput-object p0, Ldev/flexy/controlcenter/BudsNoise;->deviceName:Ljava/lang/String;

    .line 230
    :goto_37
    const/4 p0, 0x4

    new-array p0, p0, [Z

    .line 231
    const-string v6, "SUPPORTED_FEATURES"

    invoke-static {v6}, Ldev/flexy/controlcenter/BudsNoise;->tag(Ljava/lang/String;)I

    move-result v6

    invoke-static {v1, v6}, Ldev/flexy/controlcenter/BudsNoise;->get(Landroid/bluetooth/BluetoothDevice;I)[B

    move-result-object v6

    .line 232
    const-string v7, "FEATURE_ANC_LEVEL"

    invoke-static {v6, v7}, Ldev/flexy/controlcenter/BudsNoise;->feature([BLjava/lang/String;)Z

    move-result v7

    aput-boolean v7, p0, v5

    .line 233
    const-string v7, "FEATURE_AMBIENT_LEVEL"

    invoke-static {v6, v7}, Ldev/flexy/controlcenter/BudsNoise;->feature([BLjava/lang/String;)Z

    move-result v7

    aput-boolean v7, p0, v4

    .line 234
    const-string v7, "FEATURE_RESPONSIVE_HEARING"

    invoke-static {v6, v7}, Ldev/flexy/controlcenter/BudsNoise;->feature([BLjava/lang/String;)Z

    move-result v7

    aput-boolean v7, p0, v3

    .line 235
    sput-object p0, Ldev/flexy/controlcenter/BudsNoise;->supported:[Z

    .line 236
    const-string p0, "FEATURE_BATTERY"

    invoke-static {v6, p0}, Ldev/flexy/controlcenter/BudsNoise;->feature([BLjava/lang/String;)Z

    move-result p0

    .line 237
    sget-object v6, Ldev/flexy/controlcenter/BudsNoise;->battery:[I

    if-eqz p0, :cond_6f

    const-string v7, "STATE_BATTERY_L"

    invoke-static {v1, v7}, Ldev/flexy/controlcenter/BudsNoise;->value(Landroid/bluetooth/BluetoothDevice;Ljava/lang/String;)I

    move-result v7

    goto :goto_70

    :cond_6f
    move v7, v2

    :goto_70
    aput v7, v6, v0

    .line 238
    sget-object v6, Ldev/flexy/controlcenter/BudsNoise;->battery:[I

    if-eqz p0, :cond_7d

    const-string v7, "STATE_BATTERY_R"

    invoke-static {v1, v7}, Ldev/flexy/controlcenter/BudsNoise;->value(Landroid/bluetooth/BluetoothDevice;Ljava/lang/String;)I

    move-result v7

    goto :goto_7e

    :cond_7d
    move v7, v2

    :goto_7e
    aput v7, v6, v5

    .line 239
    sget-object v6, Ldev/flexy/controlcenter/BudsNoise;->battery:[I

    if-eqz p0, :cond_8a

    const-string p0, "STATE_BATTERY_CRADLE"

    invoke-static {v1, p0}, Ldev/flexy/controlcenter/BudsNoise;->value(Landroid/bluetooth/BluetoothDevice;Ljava/lang/String;)I

    move-result v2

    :cond_8a
    aput v2, v6, v4

    .line 241
    :cond_8c
    nop

    .line 242
    sget-object p0, Ldev/flexy/controlcenter/BudsNoise;->supported:[Z

    aget-boolean p0, p0, v5

    if-eqz p0, :cond_9d

    const-string p0, "STATE_ANC"

    invoke-static {v1, p0}, Ldev/flexy/controlcenter/BudsNoise;->value(Landroid/bluetooth/BluetoothDevice;Ljava/lang/String;)I

    move-result p0

    if-ne p0, v5, :cond_9d

    .line 243
    move v3, v5

    goto :goto_bd

    .line 244
    :cond_9d
    sget-object p0, Ldev/flexy/controlcenter/BudsNoise;->supported:[Z

    aget-boolean p0, p0, v4

    if-eqz p0, :cond_ad

    const-string p0, "STATE_AMBIENT"

    invoke-static {v1, p0}, Ldev/flexy/controlcenter/BudsNoise;->value(Landroid/bluetooth/BluetoothDevice;Ljava/lang/String;)I

    move-result p0

    if-ne p0, v5, :cond_ad

    .line 245
    move v3, v4

    goto :goto_bd

    .line 246
    :cond_ad
    sget-object p0, Ldev/flexy/controlcenter/BudsNoise;->supported:[Z

    aget-boolean p0, p0, v3

    if-eqz p0, :cond_bc

    const-string p0, "STATE_RESPONSIVE_HEARING"

    invoke-static {v1, p0}, Ldev/flexy/controlcenter/BudsNoise;->value(Landroid/bluetooth/BluetoothDevice;Ljava/lang/String;)I

    move-result p0

    if-ne p0, v5, :cond_bc

    .line 247
    goto :goto_bd

    .line 249
    :cond_bc
    move v3, v0

    :goto_bd
    sput v3, Ldev/flexy/controlcenter/BudsNoise;->mode:I
    :try_end_bf
    .catchall {:try_start_35 .. :try_end_bf} :catchall_c0

    .line 250
    return v5

    .line 251
    :catchall_c0
    move-exception p0

    .line 252
    const-string v1, "buds: read"

    invoke-static {v1, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 253
    return v0
.end method

.method static registerGlyphs()V
    .registers 5

    .line 182
    const-string v0, "nc.off"

    const/4 v1, 0x0

    const-string v2, "M8.25 19.95L8.25 16.95C6.5 15.7 5.5 13.7 5.5 11.45C5.5 7.57 8.62 4.45 12.5 4.45C15.75 4.45 18.38 6.7 18.88 9.7L20 12.33C20.19 12.76 19.88 13.2 19.44 13.2L18.62 13.2L18.62 14.95C18.62 15.95 17.88 16.7 16.88 16.7L15.25 16.7L15.25 19.95Z"

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/GlyphData;->add(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;F)V

    .line 183
    const-string v0, "nc.anc"

    const-string v2, "M9.6 17.76L9.6 15.84C8.48 15.04 7.84 13.76 7.84 12.32C7.84 9.84 9.84 7.84 12.32 7.84C14.4 7.84 16.08 9.28 16.4 11.2L17.12 12.88C17.24 13.16 17.04 13.44 16.76 13.44L16.24 13.44L16.24 14.56C16.24 15.2 15.76 15.68 15.12 15.68L14.08 15.68L14.08 17.76ZM17.51 2.4A11.1 11.1 0 0 1 17.51 22A0.85 0.85 0 0 1 16.71 20.5A9.4 9.4 0 0 0 16.71 3.9A0.85 0.85 0 0 1 17.51 2.4ZM7.09 22A11.1 11.1 0 0 1 7.09 2.4A0.85 0.85 0 0 1 7.89 3.9A9.4 9.4 0 0 0 7.89 20.5A0.85 0.85 0 0 1 7.09 22Z"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/GlyphData;->add(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;F)V

    .line 184
    const-string v0, "nc.amb"

    const-string v2, "M5.95 18.69L5.95 16.41C4.62 15.46 3.86 13.94 3.86 12.23C3.86 9.29 6.24 6.91 9.18 6.91C11.65 6.91 13.65 8.62 14.03 10.9L14.88 12.89C15.02 13.23 14.79 13.56 14.45 13.56L13.84 13.56L13.84 14.89C13.84 15.65 13.27 16.22 12.5 16.22L11.27 16.22L11.27 18.69ZM18 8.34A6 6 0 0 1 18 16.06A0.7 0.7 0 0 1 16.92 15.16A4.6 4.6 0 0 0 16.92 9.24A0.7 0.7 0 0 1 18 8.34ZM20.09 6.18A9 9 0 0 1 20.09 18.22A0.7 0.7 0 0 1 19.05 17.29A7.6 7.6 0 0 0 19.05 7.11A0.7 0.7 0 0 1 20.09 6.18Z"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/GlyphData;->add(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;F)V

    .line 185
    const-string v0, "nc.adapt"

    const-string v2, "M7.55 19.29L7.55 17.01C6.22 16.06 5.46 14.54 5.46 12.83C5.46 9.88 7.84 7.51 10.78 7.51C13.25 7.51 15.25 9.22 15.63 11.5L16.48 13.49C16.62 13.83 16.38 14.16 16.05 14.16L15.44 14.16L15.44 15.49C15.44 16.25 14.87 16.82 14.11 16.82L12.87 16.82L12.87 19.29ZM19.4 1.8Q20.35 4.25 22.8 5.2Q20.35 6.15 19.4 8.6Q18.45 6.15 16 5.2Q18.45 4.25 19.4 1.8Z"

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/GlyphData;->add(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;F)V

    .line 186
    return-void
.end method

.method static set(I)V
    .registers 7

    .line 258
    sget-object v0, Ldev/flexy/controlcenter/BudsNoise;->device:Landroid/bluetooth/BluetoothDevice;

    .line 259
    if-eqz v0, :cond_77

    const/4 v1, -0x1

    if-ne p0, v1, :cond_8

    goto :goto_77

    .line 262
    :cond_8
    sput p0, Ldev/flexy/controlcenter/BudsNoise;->pending:I

    .line 263
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    const-wide/16 v3, 0x5dc

    add-long/2addr v1, v3

    sput-wide v1, Ldev/flexy/controlcenter/BudsNoise;->pendingUntil:J

    .line 265
    const-string v1, "STATE_RESPONSIVE_HEARING"

    const-string v2, "STATE_AMBIENT"

    const-string v3, "STATE_ANC"

    const/4 v4, 0x1

    packed-switch p0, :pswitch_data_78

    .line 277
    :try_start_1d
    sget-object v5, Ldev/flexy/controlcenter/BudsNoise;->supported:[Z

    goto :goto_2c

    .line 273
    :pswitch_20
    invoke-static {v0, v1, v4}, Ldev/flexy/controlcenter/BudsNoise;->put(Landroid/bluetooth/BluetoothDevice;Ljava/lang/String;Z)V

    .line 274
    goto :goto_48

    .line 270
    :pswitch_24
    invoke-static {v0, v2, v4}, Ldev/flexy/controlcenter/BudsNoise;->put(Landroid/bluetooth/BluetoothDevice;Ljava/lang/String;Z)V

    .line 271
    goto :goto_48

    .line 267
    :pswitch_28
    invoke-static {v0, v3, v4}, Ldev/flexy/controlcenter/BudsNoise;->put(Landroid/bluetooth/BluetoothDevice;Ljava/lang/String;Z)V

    .line 268
    goto :goto_48

    .line 277
    :goto_2c
    aget-boolean v4, v5, v4

    const/4 v5, 0x0

    if-eqz v4, :cond_34

    .line 278
    invoke-static {v0, v3, v5}, Ldev/flexy/controlcenter/BudsNoise;->put(Landroid/bluetooth/BluetoothDevice;Ljava/lang/String;Z)V

    .line 280
    :cond_34
    sget-object v3, Ldev/flexy/controlcenter/BudsNoise;->supported:[Z

    const/4 v4, 0x2

    aget-boolean v3, v3, v4

    if-eqz v3, :cond_3e

    .line 281
    invoke-static {v0, v2, v5}, Ldev/flexy/controlcenter/BudsNoise;->put(Landroid/bluetooth/BluetoothDevice;Ljava/lang/String;Z)V

    .line 283
    :cond_3e
    sget-object v2, Ldev/flexy/controlcenter/BudsNoise;->supported:[Z

    const/4 v3, 0x3

    aget-boolean v2, v2, v3

    if-eqz v2, :cond_48

    .line 284
    invoke-static {v0, v1, v5}, Ldev/flexy/controlcenter/BudsNoise;->put(Landroid/bluetooth/BluetoothDevice;Ljava/lang/String;Z)V

    .line 288
    :cond_48
    :goto_48
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "buds: mode "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V
    :try_end_5e
    .catchall {:try_start_1d .. :try_end_5e} :catchall_5f

    .line 291
    goto :goto_76

    .line 289
    :catchall_5f
    move-exception v0

    .line 290
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "buds: set "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 292
    :goto_76
    return-void

    .line 260
    :cond_77
    :goto_77
    return-void

    :pswitch_data_78
    .packed-switch 0x1
        :pswitch_28
        :pswitch_24
        :pswitch_20
    .end packed-switch
.end method

.method private static settings()V
    .registers 4

    .line 297
    const-string v0, "com.samsung.accessory.budsunitemgr"

    :try_start_2
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    .line 298
    new-instance v2, Landroid/content/ComponentName;

    const-string v3, "com.samsung.accessory.hearablemgr.module.soundeffect.SoundEffectActivity"

    invoke-direct {v2, v0, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 300
    const/high16 v2, 0x10000000

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 301
    invoke-static {v1}, Ldev/flexy/controlcenter/Launch;->start(Landroid/content/Intent;)Z

    move-result v1

    if-nez v1, :cond_25

    .line 302
    invoke-static {v0}, Ldev/flexy/controlcenter/Launch;->app(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 303
    if-eqz v0, :cond_25

    .line 304
    invoke-static {v0}, Ldev/flexy/controlcenter/Launch;->start(Landroid/content/Intent;)Z
    :try_end_25
    .catchall {:try_start_2 .. :try_end_25} :catchall_26

    .line 309
    :cond_25
    goto :goto_2c

    .line 307
    :catchall_26
    move-exception v0

    .line 308
    const-string v1, "buds: settings"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 310
    :goto_2c
    return-void
.end method

.method static shown()I
    .registers 6

    .line 192
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 193
    sget-wide v2, Ldev/flexy/controlcenter/BudsNoise;->readAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x190

    cmp-long v2, v2, v4

    if-lez v2, :cond_12

    .line 194
    const/4 v2, 0x0

    invoke-static {v2}, Ldev/flexy/controlcenter/BudsNoise;->refresh(Z)Z

    .line 196
    :cond_12
    sget-wide v2, Ldev/flexy/controlcenter/BudsNoise;->pendingUntil:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_2c

    .line 197
    sget v2, Ldev/flexy/controlcenter/BudsNoise;->mode:I

    sget v3, Ldev/flexy/controlcenter/BudsNoise;->pending:I

    if-eq v2, v3, :cond_2a

    sget-wide v2, Ldev/flexy/controlcenter/BudsNoise;->pendingUntil:J

    cmp-long v0, v0, v2

    if-lez v0, :cond_27

    goto :goto_2a

    .line 200
    :cond_27
    sget v0, Ldev/flexy/controlcenter/BudsNoise;->pending:I

    return v0

    .line 198
    :cond_2a
    :goto_2a
    sput-wide v4, Ldev/flexy/controlcenter/BudsNoise;->pendingUntil:J

    .line 203
    :cond_2c
    sget v0, Ldev/flexy/controlcenter/BudsNoise;->mode:I

    return v0
.end method

.method private static smepTag(Ljava/lang/String;)Ljava/lang/Object;
    .registers 2

    .line 359
    sget-object v0, Ldev/flexy/controlcenter/BudsNoise;->smep:Ljava/lang/Class;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    return-object p0
.end method

.method private static tag(Ljava/lang/String;)I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 363
    sget-object v0, Ldev/flexy/controlcenter/BudsNoise;->getTag:Ljava/lang/reflect/Method;

    invoke-static {p0}, Ldev/flexy/controlcenter/BudsNoise;->smepTag(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method static title()Ljava/lang/String;
    .registers 2

    .line 137
    const-string v0, "\u0423\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u0438\u0435 \u0448\u0443\u043c\u043e\u043c"

    const-string v1, "Noise Control"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static value(Landroid/bluetooth/BluetoothDevice;Ljava/lang/String;)I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 372
    invoke-static {p1}, Ldev/flexy/controlcenter/BudsNoise;->tag(Ljava/lang/String;)I

    move-result p1

    invoke-static {p0, p1}, Ldev/flexy/controlcenter/BudsNoise;->get(Landroid/bluetooth/BluetoothDevice;I)[B

    move-result-object p0

    .line 373
    if-eqz p0, :cond_11

    array-length p1, p0

    const/4 v0, 0x3

    if-le p1, v0, :cond_11

    aget-byte p0, p0, v0

    goto :goto_12

    :cond_11
    const/4 p0, -0x1

    :goto_12
    return p0
.end method
