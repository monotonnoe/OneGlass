.class Ldev/flexy/controlcenter/ConnectivityModule;
.super Ldev/flexy/controlcenter/Module;
.source "ConnectivityModule.java"


# static fields
.field private static final AT:[[F

.field private static final BAR:Landroid/graphics/RectF;

.field static final BARS_PER_BOX:F = 0.7f

.field private static final BAR_ASPECT:F = 1.568f

.field private static final BAR_DIM:F = 0.3f

.field private static final BAR_H:[F

.field private static final BAR_PITCH:F = 0.2735f

.field private static final BAR_R:F = 0.284f

.field private static final BAR_W:F = 0.1793f

.field static final BIG:F = 56.0f

.field private static final C1:F = 42.33f

.field private static final C2:F = 112.67f

.field private static final GLYPH_SHARE:F = 0.46f

.field private static final IDS:[Ljava/lang/String;

.field static final LIST:[Ljava/lang/String;

.field private static final LIST_MODE:I = 0x2

.field static final MINI:F = 25.2f

.field private static final MINI_DX:F = 15.4f

.field static final OFF:I = 0x28ffffff

.field static final ON_BLUE:I = -0xed7b03

.field static final ON_GREEN:I = -0xc23ba1

.field static final REF:F = 155.0f

.field private static final SQUARE:I = 0x0

.field private static final SQUEEZE:F = 0.96f

.field private static final SQUEEZE_AFTER:F = 0.2f

.field private static final SQUEEZE_RESPONSE:F = 0.2f

.field private static final TILES_LANDSCAPE:[[I

.field private static final TILES_PORTRAIT:[[I

.field private static final TILES_SQUARE:[[I

.field private static final TILE_COMPACT:F = 106.0f

.field private static final TOUCH:F = 35.0f

.field private static final WIDE:I = 0x1


# instance fields
.field private final fitMax:[F

.field private final fitSize:[F

.field private final fitTitle:[Ljava/lang/String;

.field private holdT:F

.field private laidMode:I

.field private final row:Landroid/graphics/RectF;

.field private final squeeze:Ldev/flexy/controlcenter/Glass$Spring;


# direct methods
.method static constructor <clinit>()V
    .registers 8

    .prologue
    const/4 v7, 0x1

    const/4 v6, 0x0

    const/4 v5, 0x3

    const/4 v4, 0x2

    const/4 v3, 0x4

    .line 29
    const/16 v0, 0x8

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "airplane"

    aput-object v1, v0, v6

    const-string v1, "share"

    aput-object v1, v0, v7

    const-string v1, "wifi"

    aput-object v1, v0, v4

    const-string v1, "cellular"

    aput-object v1, v0, v5

    const-string v1, "bluetooth"

    aput-object v1, v0, v3

    const/4 v1, 0x5

    const-string v2, "hotspot"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "vpn"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "nfc"

    aput-object v2, v0, v1

    sput-object v0, Ldev/flexy/controlcenter/ConnectivityModule;->LIST:[Ljava/lang/String;

    .line 42
    const/4 v0, 0x7

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "airplane"

    aput-object v1, v0, v6

    const-string v1, "share"

    aput-object v1, v0, v7

    const-string v1, "wifi"

    aput-object v1, v0, v4

    const-string v1, "cellular"

    aput-object v1, v0, v5

    const-string v1, "bluetooth"

    aput-object v1, v0, v3

    const/4 v1, 0x5

    const-string v2, "hotspot"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "vpn"

    aput-object v2, v0, v1

    sput-object v0, Ldev/flexy/controlcenter/ConnectivityModule;->IDS:[Ljava/lang/String;

    .line 44
    const/4 v0, 0x7

    new-array v0, v0, [[F

    new-array v1, v5, [F

    fill-array-data v1, :array_15c

    aput-object v1, v0, v6

    new-array v1, v5, [F

    fill-array-data v1, :array_166

    aput-object v1, v0, v7

    new-array v1, v5, [F

    fill-array-data v1, :array_170

    aput-object v1, v0, v4

    new-array v1, v5, [F

    fill-array-data v1, :array_17a

    aput-object v1, v0, v5

    new-array v1, v5, [F

    fill-array-data v1, :array_184

    aput-object v1, v0, v3

    const/4 v1, 0x5

    new-array v2, v5, [F

    fill-array-data v2, :array_18e

    aput-object v2, v0, v1

    const/4 v1, 0x6

    new-array v2, v5, [F

    fill-array-data v2, :array_198

    aput-object v2, v0, v1

    sput-object v0, Ldev/flexy/controlcenter/ConnectivityModule;->AT:[[F

    .line 95
    const/16 v0, 0x8

    new-array v0, v0, [[I

    new-array v1, v3, [I

    fill-array-data v1, :array_1a2

    aput-object v1, v0, v6

    new-array v1, v3, [I

    fill-array-data v1, :array_1ae

    aput-object v1, v0, v7

    new-array v1, v3, [I

    fill-array-data v1, :array_1ba

    aput-object v1, v0, v4

    new-array v1, v3, [I

    fill-array-data v1, :array_1c6

    aput-object v1, v0, v5

    new-array v1, v3, [I

    fill-array-data v1, :array_1d2

    aput-object v1, v0, v3

    const/4 v1, 0x5

    new-array v2, v3, [I

    fill-array-data v2, :array_1de

    aput-object v2, v0, v1

    const/4 v1, 0x6

    new-array v2, v3, [I

    fill-array-data v2, :array_1ea

    aput-object v2, v0, v1

    const/4 v1, 0x7

    new-array v2, v3, [I

    fill-array-data v2, :array_1f6

    aput-object v2, v0, v1

    sput-object v0, Ldev/flexy/controlcenter/ConnectivityModule;->TILES_PORTRAIT:[[I

    .line 98
    const/16 v0, 0x8

    new-array v0, v0, [[I

    new-array v1, v3, [I

    fill-array-data v1, :array_202

    aput-object v1, v0, v6

    new-array v1, v3, [I

    fill-array-data v1, :array_20e

    aput-object v1, v0, v7

    new-array v1, v3, [I

    fill-array-data v1, :array_21a

    aput-object v1, v0, v4

    new-array v1, v3, [I

    fill-array-data v1, :array_226

    aput-object v1, v0, v5

    new-array v1, v3, [I

    fill-array-data v1, :array_232

    aput-object v1, v0, v3

    const/4 v1, 0x5

    new-array v2, v3, [I

    fill-array-data v2, :array_23e

    aput-object v2, v0, v1

    const/4 v1, 0x6

    new-array v2, v3, [I

    fill-array-data v2, :array_24a

    aput-object v2, v0, v1

    const/4 v1, 0x7

    new-array v2, v3, [I

    fill-array-data v2, :array_256

    aput-object v2, v0, v1

    sput-object v0, Ldev/flexy/controlcenter/ConnectivityModule;->TILES_LANDSCAPE:[[I

    .line 104
    const/16 v0, 0x8

    new-array v0, v0, [[I

    new-array v1, v4, [I

    fill-array-data v1, :array_262

    aput-object v1, v0, v6

    new-array v1, v4, [I

    fill-array-data v1, :array_26a

    aput-object v1, v0, v7

    new-array v1, v4, [I

    fill-array-data v1, :array_272

    aput-object v1, v0, v4

    new-array v1, v4, [I

    fill-array-data v1, :array_27a

    aput-object v1, v0, v5

    new-array v1, v4, [I

    fill-array-data v1, :array_282

    aput-object v1, v0, v3

    const/4 v1, 0x5

    new-array v2, v4, [I

    fill-array-data v2, :array_28a

    aput-object v2, v0, v1

    const/4 v1, 0x6

    new-array v2, v4, [I

    fill-array-data v2, :array_292

    aput-object v2, v0, v1

    const/4 v1, 0x7

    new-array v2, v4, [I

    fill-array-data v2, :array_29a

    aput-object v2, v0, v1

    sput-object v0, Ldev/flexy/controlcenter/ConnectivityModule;->TILES_SQUARE:[[I

    .line 542
    new-array v0, v3, [F

    fill-array-data v0, :array_2a2

    sput-object v0, Ldev/flexy/controlcenter/ConnectivityModule;->BAR_H:[F

    .line 546
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/ConnectivityModule;->BAR:Landroid/graphics/RectF;

    return-void

    .line 44
    nop

    :array_15c
    .array-data 4
        0x422951ec    # 42.33f
        0x422951ec    # 42.33f
        0x42600000    # 56.0f
    .end array-data

    :array_166
    .array-data 4
        0x42e1570a    # 112.67f
        0x422951ec    # 42.33f
        0x42600000    # 56.0f
    .end array-data

    :array_170
    .array-data 4
        0x422951ec    # 42.33f
        0x42e1570a    # 112.67f
        0x42600000    # 56.0f
    .end array-data

    :array_17a
    .array-data 4
        0x42c28a3d    # 97.27f
        0x42c28a3d    # 97.27f
        0x41c9999a    # 25.2f
    .end array-data

    :array_184
    .array-data 4
        0x430011eb    # 128.06999f
        0x42c28a3d    # 97.27f
        0x41c9999a    # 25.2f
    .end array-data

    :array_18e
    .array-data 4
        0x42c28a3d    # 97.27f
        0x430011eb    # 128.06999f
        0x41c9999a    # 25.2f
    .end array-data

    :array_198
    .array-data 4
        0x430011eb    # 128.06999f
        0x430011eb    # 128.06999f
        0x41c9999a    # 25.2f
    .end array-data

    .line 95
    :array_1a2
    .array-data 4
        0x0
        0x0
        0x4
        0x1
    .end array-data

    :array_1ae
    .array-data 4
        0x2
        0x1
        0x2
        0x2
    .end array-data

    :array_1ba
    .array-data 4
        0x0
        0x1
        0x2
        0x2
    .end array-data

    :array_1c6
    .array-data 4
        0x0
        0x3
        0x2
        0x2
    .end array-data

    :array_1d2
    .array-data 4
        0x2
        0x3
        0x2
        0x2
    .end array-data

    :array_1de
    .array-data 4
        0x0
        0x5
        0x4
        0x1
    .end array-data

    :array_1ea
    .array-data 4
        0x0
        0x6
        0x4
        0x1
    .end array-data

    :array_1f6
    .array-data 4
        0x0
        0x7
        0x4
        0x1
    .end array-data

    .line 98
    :array_202
    .array-data 4
        0x4
        0x0
        0x4
        0x1
    .end array-data

    :array_20e
    .array-data 4
        0x2
        0x0
        0x2
        0x2
    .end array-data

    :array_21a
    .array-data 4
        0x0
        0x0
        0x2
        0x2
    .end array-data

    :array_226
    .array-data 4
        0x0
        0x2
        0x2
        0x2
    .end array-data

    :array_232
    .array-data 4
        0x2
        0x2
        0x2
        0x2
    .end array-data

    :array_23e
    .array-data 4
        0x4
        0x1
        0x4
        0x1
    .end array-data

    :array_24a
    .array-data 4
        0x4
        0x2
        0x4
        0x1
    .end array-data

    :array_256
    .array-data 4
        0x4
        0x3
        0x4
        0x1
    .end array-data

    .line 104
    :array_262
    .array-data 4
        0x0
        0x0
    .end array-data

    :array_26a
    .array-data 4
        0x1
        0x1
    .end array-data

    :array_272
    .array-data 4
        0x0
        0x1
    .end array-data

    :array_27a
    .array-data 4
        0x0
        0x2
    .end array-data

    :array_282
    .array-data 4
        0x1
        0x2
    .end array-data

    :array_28a
    .array-data 4
        0x1
        0x0
    .end array-data

    :array_292
    .array-data 4
        0x0
        0x3
    .end array-data

    :array_29a
    .array-data 4
        0x1
        0x3
    .end array-data

    .line 542
    :array_2a2
    .array-data 4
        0x3ec9374c    # 0.393f
        0x3f10e560    # 0.566f
        0x3f45e354    # 0.773f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method constructor <init>(Ldev/flexy/controlcenter/Modules$Info;)V
    .registers 6

    .prologue
    .line 120
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/Module;-><init>(Ldev/flexy/controlcenter/Modules$Info;)V

    .line 81
    new-instance v0, Ldev/flexy/controlcenter/Glass$Spring;

    const/high16 v1, 0x3f800000    # 1.0f

    const v2, 0x3e99999a    # 0.3f

    invoke-static {v2}, Ldev/flexy/controlcenter/Style;->stiffness(F)F

    move-result v2

    const v3, 0x3a03126f    # 5.0E-4f

    invoke-direct {v0, v1, v2, v3}, Ldev/flexy/controlcenter/Glass$Spring;-><init>(FFF)V

    iput-object v0, p0, Ldev/flexy/controlcenter/ConnectivityModule;->squeeze:Ldev/flexy/controlcenter/Glass$Spring;

    .line 87
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/ConnectivityModule;->row:Landroid/graphics/RectF;

    .line 109
    sget-object v0, Ldev/flexy/controlcenter/ConnectivityModule;->LIST:[Ljava/lang/String;

    array-length v0, v0

    new-array v0, v0, [Ljava/lang/String;

    iput-object v0, p0, Ldev/flexy/controlcenter/ConnectivityModule;->fitTitle:[Ljava/lang/String;

    .line 110
    sget-object v0, Ldev/flexy/controlcenter/ConnectivityModule;->LIST:[Ljava/lang/String;

    array-length v0, v0

    new-array v0, v0, [F

    iput-object v0, p0, Ldev/flexy/controlcenter/ConnectivityModule;->fitMax:[F

    .line 111
    sget-object v0, Ldev/flexy/controlcenter/ConnectivityModule;->LIST:[Ljava/lang/String;

    array-length v0, v0

    new-array v0, v0, [F

    iput-object v0, p0, Ldev/flexy/controlcenter/ConnectivityModule;->fitSize:[F

    .line 117
    const/4 v0, -0x1

    iput v0, p0, Ldev/flexy/controlcenter/ConnectivityModule;->laidMode:I

    .line 121
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnectivityModule;->squeeze:Ldev/flexy/controlcenter/Glass$Spring;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 122
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnectivityModule;->press:Ldev/flexy/controlcenter/Glass$Press;

    const v1, 0x3f75c28f    # 0.96f

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Press;->squeezeTo:F

    .line 123
    return-void
.end method

.method static available(Ljava/lang/String;)Z
    .registers 6

    .prologue
    const/4 v1, 0x0

    const/4 v0, 0x1

    .line 339
    const/4 v2, 0x0

    .line 341
    :try_start_3
    invoke-static {p0}, Ldev/flexy/controlcenter/FeatureConnectivity;->available(Ljava/lang/String;)Ljava/lang/Boolean;
    :try_end_6
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_6} :catch_e

    move-result-object v2

    .line 345
    :goto_7
    if-eqz v2, :cond_15

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 353
    :cond_d
    :goto_d
    return v0

    .line 342
    :catch_e
    move-exception v3

    .line 343
    const-string v4, "connectivity available"

    invoke-static {v4, v3}, Ldev/flexy/controlcenter/Features;->failed(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_7

    .line 346
    :cond_15
    sget-object v3, Ldev/flexy/controlcenter/Controls;->now:Ldev/flexy/controlcenter/Controls$State;

    .line 347
    const/4 v2, -0x1

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v4

    sparse-switch v4, :sswitch_data_44

    :cond_1f
    :goto_1f
    packed-switch v2, :pswitch_data_4e

    goto :goto_d

    .line 349
    :pswitch_23
    iget-boolean v2, v3, Ldev/flexy/controlcenter/Controls$State;->hasSim:Z

    if-eqz v2, :cond_2b

    iget-boolean v2, v3, Ldev/flexy/controlcenter/Controls$State;->airplane:Z

    if-eqz v2, :cond_d

    :cond_2b
    move v0, v1

    goto :goto_d

    .line 347
    :sswitch_2d
    const-string v4, "cellular"

    invoke-virtual {p0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1f

    move v2, v1

    goto :goto_1f

    :sswitch_37
    const-string v4, "nfc"

    invoke-virtual {p0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1f

    move v2, v0

    goto :goto_1f

    .line 351
    :pswitch_41
    iget-boolean v0, v3, Ldev/flexy/controlcenter/Controls$State;->nfcPresent:Z

    goto :goto_d

    .line 347
    :sswitch_data_44
    .sparse-switch
        -0x36a22696 -> :sswitch_2d
        0x1a9ab -> :sswitch_37
    .end sparse-switch

    :pswitch_data_4e
    .packed-switch 0x0
        :pswitch_23
        :pswitch_41
    .end packed-switch
.end method

.method private static box(Ljava/lang/String;)F
    .registers 4

    .prologue
    const/high16 v0, 0x41680000    # 14.5f

    .line 478
    const/4 v1, -0x1

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v2

    sparse-switch v2, :sswitch_data_6c

    :cond_a
    :goto_a
    packed-switch v1, :pswitch_data_8a

    .line 494
    :goto_d
    :pswitch_d
    return v0

    .line 478
    :sswitch_e
    const-string v2, "airplane"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    const/4 v1, 0x0

    goto :goto_a

    :sswitch_18
    const-string v2, "share"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    const/4 v1, 0x1

    goto :goto_a

    :sswitch_22
    const-string v2, "wifi"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    const/4 v1, 0x2

    goto :goto_a

    :sswitch_2c
    const-string v2, "cellular"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    const/4 v1, 0x3

    goto :goto_a

    :sswitch_36
    const-string v2, "bluetooth"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    const/4 v1, 0x4

    goto :goto_a

    :sswitch_40
    const-string v2, "hotspot"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    const/4 v1, 0x5

    goto :goto_a

    :sswitch_4a
    const-string v2, "vpn"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    const/4 v1, 0x6

    goto :goto_a

    .line 480
    :pswitch_54
    const/high16 v0, 0x41d40000    # 26.5f

    goto :goto_d

    .line 482
    :pswitch_57
    const v0, 0x41d1999a    # 26.2f

    goto :goto_d

    .line 484
    :pswitch_5b
    const v0, 0x41c1999a    # 24.2f

    goto :goto_d

    .line 486
    :pswitch_5f
    const v0, 0x41b17c58

    goto :goto_d

    .line 488
    :pswitch_63
    const v0, 0x416e6666    # 14.9f

    goto :goto_d

    .line 492
    :pswitch_67
    const v0, 0x41733333    # 15.2f

    goto :goto_d

    .line 478
    nop

    :sswitch_data_6c
    .sparse-switch
        -0x36a22696 -> :sswitch_2c
        -0x285a60ae -> :sswitch_e
        0x1c8f4 -> :sswitch_4a
        0x37af15 -> :sswitch_22
        0x6854fdf -> :sswitch_18
        0x418a9ecf -> :sswitch_40
        0x755ac2ae -> :sswitch_36
    .end sparse-switch

    :pswitch_data_8a
    .packed-switch 0x0
        :pswitch_54
        :pswitch_57
        :pswitch_5b
        :pswitch_5f
        :pswitch_63
        :pswitch_d
        :pswitch_67
    .end packed-switch
.end method

.method static drawBars(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FFFIF)V
    .registers 20

    .prologue
    .line 555
    const/4 v1, 0x0

    const/4 v2, 0x4

    move/from16 v0, p5

    invoke-static {v2, v0}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v8

    .line 556
    const v1, 0x3fc8b439    # 1.568f

    div-float v9, p4, v1

    .line 557
    const v1, 0x3e379a6b    # 0.1793f

    mul-float v10, p4, v1

    .line 558
    const/high16 v1, 0x40000000    # 2.0f

    div-float v1, p4, v1

    sub-float v11, p2, v1

    .line 559
    const/high16 v1, 0x40000000    # 2.0f

    div-float v1, v9, v1

    add-float v12, p3, v1

    .line 560
    const/4 v1, 0x0

    move v7, v1

    :goto_24
    const/4 v1, 0x4

    if-ge v7, v1, :cond_5d

    .line 561
    int-to-float v1, v7

    mul-float v1, v1, p4

    const v2, 0x3e8c0831    # 0.2735f

    mul-float/2addr v1, v2

    add-float/2addr v1, v11

    .line 562
    sget-object v2, Ldev/flexy/controlcenter/ConnectivityModule;->BAR:Landroid/graphics/RectF;

    sget-object v3, Ldev/flexy/controlcenter/ConnectivityModule;->BAR_H:[F

    aget v3, v3, v7

    mul-float/2addr v3, v9

    sub-float v3, v12, v3

    add-float v4, v1, v10

    invoke-virtual {v2, v1, v3, v4, v12}, Landroid/graphics/RectF;->set(FFFF)V

    .line 563
    sget-object v3, Ldev/flexy/controlcenter/ConnectivityModule;->BAR:Landroid/graphics/RectF;

    const v1, 0x3e916873    # 0.284f

    mul-float v4, v10, v1

    const/4 v2, -0x1

    .line 564
    if-ge v7, v8, :cond_59

    const/high16 v1, 0x3f800000    # 1.0f

    :goto_49
    mul-float v1, v1, p6

    invoke-static {v2, v1}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v5

    const/4 v6, 0x0

    move-object v1, p1

    move-object v2, p0

    .line 563
    invoke-virtual/range {v1 .. v6}, Ldev/flexy/controlcenter/CCView;->fillRoundRect(Landroid/graphics/Canvas;Landroid/graphics/RectF;FIZ)V

    .line 560
    add-int/lit8 v1, v7, 0x1

    move v7, v1

    goto :goto_24

    .line 564
    :cond_59
    const v1, 0x3e99999a    # 0.3f

    goto :goto_49

    .line 566
    :cond_5d
    return-void
.end method

.method private static drawGlyph(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Ljava/lang/String;FFFFF)V
    .registers 25

    .prologue
    .line 506
    sget-object v1, Ldev/flexy/controlcenter/Controls;->now:Ldev/flexy/controlcenter/Controls$State;

    iget v14, v1, Ldev/flexy/controlcenter/Controls$State;->cellLevel:I

    .line 507
    const-string v1, "wifi"

    move-object/from16 v0, p2

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_18

    const-string v1, "cellular"

    move-object/from16 v0, p2

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_98

    .line 508
    :cond_18
    const-string v1, "wifi"

    move-object/from16 v0, p2

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    .line 509
    const v1, 0x3f333333    # 0.7f

    mul-float v16, p5, v1

    .line 510
    const/high16 v1, 0x3f800000    # 1.0f

    cmpg-float v1, p6, v1

    if-gez v1, :cond_51

    .line 511
    const v1, 0x3f4ccccd    # 0.8f

    const v2, 0x3e4ccccd    # 0.2f

    const/high16 v3, 0x3f800000    # 1.0f

    sub-float v3, v3, p6

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    .line 512
    const/4 v2, -0x1

    const/high16 v3, 0x3f800000    # 1.0f

    sub-float v3, v3, p6

    mul-float v3, v3, p7

    invoke-static {v2, v3}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v6

    .line 513
    if-eqz v15, :cond_76

    const-string v2, "wifi.slash"

    mul-float v5, p5, v1

    move-object/from16 v1, p0

    move/from16 v3, p3

    move/from16 v4, p4

    invoke-static/range {v1 .. v6}, Ldev/flexy/controlcenter/Glyphs;->drawFit(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 516
    :cond_51
    :goto_51
    const/4 v1, 0x0

    cmpl-float v1, p6, v1

    if-lez v1, :cond_75

    .line 517
    const v1, 0x3f4ccccd    # 0.8f

    const v2, 0x3e4ccccd    # 0.2f

    mul-float v2, v2, p6

    add-float/2addr v1, v2

    .line 518
    if-eqz v15, :cond_87

    .line 519
    const-string v2, "wifi"

    mul-float v5, p5, v1

    const/4 v1, -0x1

    mul-float v3, p7, p6

    invoke-static {v1, v3}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v6

    move-object/from16 v1, p0

    move/from16 v3, p3

    move/from16 v4, p4

    invoke-static/range {v1 .. v6}, Ldev/flexy/controlcenter/Glyphs;->drawFit(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 527
    :cond_75
    :goto_75
    return-void

    .line 514
    :cond_76
    const-string v8, "cellular"

    mul-float v11, v16, v1

    mul-float v12, v16, v1

    move-object/from16 v7, p0

    move/from16 v9, p3

    move/from16 v10, p4

    move v13, v6

    invoke-static/range {v7 .. v13}, Ldev/flexy/controlcenter/Glyphs;->drawInkFit(Landroid/graphics/Canvas;Ljava/lang/String;FFFFI)V

    goto :goto_51

    .line 521
    :cond_87
    mul-float v5, v16, v1

    mul-float v7, p7, p6

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v3, p3

    move/from16 v4, p4

    move v6, v14

    invoke-static/range {v1 .. v7}, Ldev/flexy/controlcenter/ConnectivityModule;->drawBars(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FFFIF)V

    goto :goto_75

    .line 526
    :cond_98
    invoke-static/range {p2 .. p2}, Ldev/flexy/controlcenter/ConnectivityModule;->glyph(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v1, -0x1

    move/from16 v0, p7

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v6

    move-object/from16 v1, p0

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    invoke-static/range {v1 .. v6}, Ldev/flexy/controlcenter/Glyphs;->drawFit(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    goto :goto_75
.end method

.method private drawList(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    .registers 35

    .prologue
    .line 589
    invoke-virtual/range {p2 .. p2}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v28

    .line 590
    const/4 v3, 0x0

    move/from16 v26, v3

    :goto_7
    sget-object v3, Ldev/flexy/controlcenter/ConnectivityModule;->LIST:[Ljava/lang/String;

    array-length v3, v3

    move/from16 v0, v26

    if-ge v0, v3, :cond_291

    .line 591
    sget-object v3, Ldev/flexy/controlcenter/ConnectivityModule;->LIST:[Ljava/lang/String;

    aget-object v15, v3, v26

    .line 592
    move-object/from16 v0, p0

    invoke-virtual {v0, v15}, Ldev/flexy/controlcenter/ConnectivityModule;->part(Ljava/lang/String;)Ldev/flexy/controlcenter/Module$Part;

    move-result-object v21

    .line 593
    if-nez v21, :cond_1f

    .line 590
    :goto_1a
    add-int/lit8 v3, v26, 0x1

    move/from16 v26, v3

    goto :goto_7

    .line 594
    :cond_1f
    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/ConnectivityModule;->row:Landroid/graphics/RectF;

    move-object/from16 v0, v21

    iget-object v4, v0, Ldev/flexy/controlcenter/Module$Part;->r:Landroid/graphics/RectF;

    invoke-virtual {v3, v4}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 595
    const/high16 v3, 0x3f800000    # 1.0f

    const v4, 0x3cf5c28f    # 0.03f

    move-object/from16 v0, v21

    iget-object v5, v0, Ldev/flexy/controlcenter/Module$Part;->press:Ldev/flexy/controlcenter/Glass$Spring;

    iget v5, v5, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    .line 596
    move-object/from16 v0, p0

    iget-object v4, v0, Ldev/flexy/controlcenter/ConnectivityModule;->row:Landroid/graphics/RectF;

    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/ConnectivityModule;->row:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->width()F

    move-result v5

    neg-float v5, v5

    const/high16 v6, 0x3f800000    # 1.0f

    sub-float v6, v3, v6

    mul-float/2addr v5, v6

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    move-object/from16 v0, p0

    iget-object v6, v0, Ldev/flexy/controlcenter/ConnectivityModule;->row:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->height()F

    move-result v6

    neg-float v6, v6

    const/high16 v7, 0x3f800000    # 1.0f

    sub-float/2addr v3, v7

    mul-float/2addr v3, v6

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v3, v6

    invoke-virtual {v4, v5, v3}, Landroid/graphics/RectF;->inset(FF)V

    .line 597
    invoke-static {v15}, Ldev/flexy/controlcenter/ConnectivityModule;->isTile(Ljava/lang/String;)Z

    move-result v8

    .line 598
    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/ConnectivityModule;->row:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    move-object/from16 v0, p0

    iget-object v4, v0, Ldev/flexy/controlcenter/ConnectivityModule;->row:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->height()F

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float v7, v3, v4

    .line 599
    invoke-static {}, Ldev/flexy/controlcenter/Glass$Look;->connShared()Ldev/flexy/controlcenter/Glass$Look;

    move-result-object v5

    if-nez v8, :conn_tile_look

    invoke-static {}, Ldev/flexy/controlcenter/Glass$Look;->connPillShared()Ldev/flexy/controlcenter/Glass$Look;

    move-result-object v5

    :conn_tile_look

    move-object/from16 v0, p0

    iget-object v6, v0, Ldev/flexy/controlcenter/ConnectivityModule;->row:Landroid/graphics/RectF;

    .line 600
    if-eqz v8, :cond_8c

    const v3, 0x3ec92f6f    # 0.39294f: r = 0.19647 of the tile's side, as iOS (3.28)

    mul-float v3, v3, v7

    invoke-static {v3, v7}, Ljava/lang/Math;->min(FF)F

    move-result v7

    :cond_8c
    const/4 v8, 0x1

    sput-boolean v8, Ldev/flexy/controlcenter/Capsule;->exact:Z

    const/4 v10, 0x0

    move-object/from16 v3, p2

    move-object/from16 v4, p1

    move/from16 v9, p3

    .line 599
    invoke-virtual/range {v3 .. v10}, Ldev/flexy/controlcenter/CCView;->glass(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FZFLdev/flexy/controlcenter/Glass$Press;)V

    const/4 v8, 0x0

    sput-boolean v8, Ldev/flexy/controlcenter/Capsule;->exact:Z

    invoke-static {v15}, Ldev/flexy/controlcenter/ConnectivityModule;->isTile(Ljava/lang/String;)Z

    move-result v8

    .line 601
    const/4 v3, 0x0

    move-object/from16 v0, v21

    iget v4, v0, Ldev/flexy/controlcenter/Module$Part;->stateT:F

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v19

    .line 602
    invoke-static {v15}, Ldev/flexy/controlcenter/ConnectivityModule;->available(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1e4

    const/high16 v3, 0x3f800000    # 1.0f

    :goto_a7
    mul-float v20, p3, v3

    .line 611
    if-eqz v8, :cond_206

    .line 612
    move-object/from16 v0, v21

    iget-object v3, v0, Ldev/flexy/controlcenter/Module$Part;->r:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    const/high16 v4, 0x42d40000    # 106.0f

    mul-float v4, v4, v28

    cmpg-float v3, v3, v4

    if-gez v3, :cond_1e9

    const/4 v3, 0x1

    move v10, v3

    .line 613
    :goto_bd
    if-eqz v10, :cond_1ed

    const/high16 v3, 0x41f00000    # 30.0f

    :goto_c1
    mul-float v9, v3, v28

    .line 614
    if-eqz v10, :cond_1f1

    const/high16 v3, 0x41500000    # 13.0f

    :goto_c7
    mul-float v3, v3, v28

    .line 615
    move-object/from16 v0, p0

    iget-object v4, v0, Ldev/flexy/controlcenter/ConnectivityModule;->row:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->left:F

    add-float/2addr v4, v3

    const/high16 v5, 0x40000000    # 2.0f

    div-float v5, v9, v5

    add-float v11, v4, v5

    .line 616
    move-object/from16 v0, p0

    iget-object v4, v0, Ldev/flexy/controlcenter/ConnectivityModule;->row:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    add-float/2addr v3, v4

    const/high16 v4, 0x40000000    # 2.0f

    div-float v4, v9, v4

    add-float v12, v3, v4

    .line 617
    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/ConnectivityModule;->row:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    const v4, 0x419b3333    # 19.4f

    mul-float v4, v4, v28

    add-float v6, v3, v4

    .line 618
    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/ConnectivityModule;->row:Landroid/graphics/RectF;

    iget v4, v3, Landroid/graphics/RectF;->bottom:F

    if-eqz v10, :cond_1f5

    const/high16 v3, 0x41c80000    # 25.0f

    :goto_fa
    mul-float v3, v3, v28

    sub-float v5, v4, v3

    .line 619
    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/ConnectivityModule;->row:Landroid/graphics/RectF;

    iget v4, v3, Landroid/graphics/RectF;->bottom:F

    if-eqz v10, :cond_1fa

    const/high16 v3, 0x41200000    # 10.0f

    :goto_108
    mul-float v3, v3, v28

    sub-float v7, v4, v3

    .line 620
    if-eqz v10, :cond_1fe

    const/high16 v4, 0x41600000    # 14.0f

    .line 621
    :goto_110
    if-eqz v10, :cond_202

    const/high16 v3, 0x41400000    # 12.0f

    :goto_114
    move/from16 v27, v3

    move/from16 v16, v9

    .line 634
    :goto_118
    const/high16 v3, 0x40000000    # 2.0f

    div-float v13, v16, v3

    const v3, 0x28ffffff

    invoke-static {v15}, Ldev/flexy/controlcenter/ConnectivityModule;->onColor(Ljava/lang/String;)I

    move-result v9

    move/from16 v0, v19

    invoke-static {v3, v9, v0}, Ldev/flexy/controlcenter/Style;->mix(IIF)I

    move-result v3

    move/from16 v0, v20

    invoke-static {v3, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v14

    move-object/from16 v9, p2

    move-object/from16 v10, p1

    invoke-virtual/range {v9 .. v14}, Ldev/flexy/controlcenter/CCView;->fillCircle(Landroid/graphics/Canvas;FFFI)V

    .line 635
    const/high16 v3, 0x42200000    # 40.0f

    mul-float v3, v3, v28

    div-float v18, v16, v3

    move-object/from16 v13, p1

    move-object/from16 v14, p2

    move/from16 v16, v11

    move/from16 v17, v12

    invoke-static/range {v13 .. v20}, Ldev/flexy/controlcenter/ConnPageModule;->drawGlyph(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Ljava/lang/String;FFFFF)V

    .line 637
    move-object/from16 v0, v21

    iget-object v3, v0, Ldev/flexy/controlcenter/Module$Part;->r:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    move-object/from16 v0, p0

    iget-object v9, v0, Ldev/flexy/controlcenter/ConnectivityModule;->row:Landroid/graphics/RectF;

    iget v9, v9, Landroid/graphics/RectF;->left:F

    sub-float v9, v6, v9

    sub-float/2addr v3, v9

    const/high16 v9, 0x41400000    # 12.0f

    mul-float v9, v9, v28

    sub-float v14, v3, v9

    .line 638
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v29

    .line 640
    :try_start_162
    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/ConnectivityModule;->row:Landroid/graphics/RectF;

    move-object/from16 v0, p1

    invoke-virtual {v0, v3}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    .line 641
    const/4 v3, -0x1

    move/from16 v0, v20

    invoke-static {v3, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v23

    .line 642
    const v3, -0x66000001

    move/from16 v0, v20

    invoke-static {v3, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v30

    .line 643
    invoke-static {v15}, Ldev/flexy/controlcenter/ConnectivityModule;->title(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    move-object/from16 v9, p0

    move-object/from16 v10, p2

    move/from16 v11, v26

    move v13, v4

    .line 644
    invoke-direct/range {v9 .. v14}, Ldev/flexy/controlcenter/ConnectivityModule;->fitTitle(Ldev/flexy/controlcenter/CCView;ILjava/lang/String;FF)F

    move-result v21

    const/16 v22, 0x258

    const/16 v25, 0x1

    move-object/from16 v16, p2

    move-object/from16 v17, p1

    move-object/from16 v18, v12

    move/from16 v19, v6

    move/from16 v20, v5

    move/from16 v24, v14

    invoke-virtual/range {v16 .. v25}, Ldev/flexy/controlcenter/CCView;->drawText(Landroid/graphics/Canvas;Ljava/lang/CharSequence;FFFIIFZ)F

    .line 646
    if-eqz v8, :cond_281

    invoke-static {v15}, Ldev/flexy/controlcenter/ConnectivityModule;->hasChevron(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_281

    const/4 v3, 0x1

    move v13, v3

    .line 647
    :goto_1a7
    if-eqz v13, :cond_285

    const v3, 0x416b3333    # 14.7f

    mul-float v3, v3, v28

    sub-float v11, v14, v3

    .line 649
    :goto_1b0
    invoke-static {v15}, Ldev/flexy/controlcenter/ConnectivityModule;->status(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/16 v9, 0x190

    const/4 v12, 0x1

    move-object/from16 v3, p2

    move-object/from16 v4, p1

    move/from16 v8, v27

    move/from16 v10, v30

    invoke-virtual/range {v3 .. v12}, Ldev/flexy/controlcenter/CCView;->drawText(Landroid/graphics/Canvas;Ljava/lang/CharSequence;FFFIIFZ)F

    move-result v3

    .line 651
    if-eqz v13, :cond_1db

    .line 652
    add-float/2addr v3, v6

    const v4, 0x41333333    # 11.2f

    mul-float v4, v4, v28

    add-float/2addr v3, v4

    const/high16 v4, 0x40a00000    # 5.0f

    mul-float v4, v4, v28

    sub-float v4, v7, v4

    move-object/from16 v0, p1

    move/from16 v1, v28

    move/from16 v2, v30

    invoke-static {v0, v3, v4, v1, v2}, Ldev/flexy/controlcenter/Glyphs;->chevronUpDown(Landroid/graphics/Canvas;FFFI)V
    :try_end_1db
    .catchall {:try_start_162 .. :try_end_1db} :catchall_288

    .line 657
    :cond_1db
    move-object/from16 v0, p1

    move/from16 v1, v29

    invoke-virtual {v0, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    goto/16 :goto_1a

    .line 602
    :cond_1e4
    const v3, 0x3ecccccd    # 0.4f

    goto/16 :goto_a7

    .line 612
    :cond_1e9
    const/4 v3, 0x0

    move v10, v3

    goto/16 :goto_bd

    .line 613
    :cond_1ed
    const/high16 v3, 0x42200000    # 40.0f

    goto/16 :goto_c1

    .line 614
    :cond_1f1
    const/high16 v3, 0x41700000    # 15.0f

    goto/16 :goto_c7

    .line 618
    :cond_1f5
    const v3, 0x421d999a    # 39.4f

    goto/16 :goto_fa

    .line 619
    :cond_1fa
    const/high16 v3, 0x41b00000    # 22.0f

    goto/16 :goto_108

    .line 620
    :cond_1fe
    const/high16 v4, 0x41600000    # 14.0f

    goto/16 :goto_110

    .line 621
    :cond_202
    const/high16 v3, 0x41500000    # 13.0f

    goto/16 :goto_114

    .line 623
    :cond_206
    move-object/from16 v0, v21

    iget-object v3, v0, Ldev/flexy/controlcenter/Module$Part;->r:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v4

    .line 624
    const/high16 v3, 0x42600000    # 56.0f

    mul-float v3, v3, v28

    cmpg-float v3, v4, v3

    if-gez v3, :cond_273

    const/4 v3, 0x1

    .line 625
    :goto_217
    const/high16 v5, 0x42200000    # 40.0f

    mul-float v5, v5, v28

    const/high16 v6, 0x41200000    # 10.0f

    mul-float v6, v6, v28

    sub-float v6, v4, v6

    invoke-static {v5, v6}, Ljava/lang/Math;->min(FF)F

    move-result v9

    .line 626
    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/ConnectivityModule;->row:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->left:F

    move-object/from16 v0, p0

    iget-object v6, v0, Ldev/flexy/controlcenter/ConnectivityModule;->row:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->height()F

    move-result v6

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v6, v7

    add-float v11, v5, v6

    .line 627
    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/ConnectivityModule;->row:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->centerY()F

    move-result v12

    .line 628
    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/ConnectivityModule;->row:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->left:F

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v4, v6

    add-float/2addr v4, v5

    const/high16 v5, 0x40000000    # 2.0f

    div-float v5, v9, v5

    add-float/2addr v4, v5

    const/high16 v5, 0x410c0000    # 8.75f

    mul-float v5, v5, v28

    add-float v6, v4, v5

    .line 629
    if-eqz v3, :cond_275

    const/high16 v4, 0x40000000    # 2.0f

    :goto_259
    mul-float v4, v4, v28

    sub-float v5, v12, v4

    .line 630
    if-eqz v3, :cond_278

    const/high16 v4, 0x41480000    # 12.5f

    :goto_261
    mul-float v4, v4, v28

    add-float v7, v12, v4

    .line 631
    if-eqz v3, :cond_27b

    const/high16 v4, 0x41600000    # 14.0f

    .line 632
    :goto_269
    if-eqz v3, :cond_27e

    const/high16 v3, 0x41400000    # 12.0f

    :goto_26d
    move/from16 v27, v3

    move/from16 v16, v9

    goto/16 :goto_118

    .line 624
    :cond_273
    const/4 v3, 0x0

    goto :goto_217

    .line 629
    :cond_275
    const/high16 v4, 0x40800000    # 4.0f

    goto :goto_259

    .line 630
    :cond_278
    const/high16 v4, 0x41500000    # 13.0f

    goto :goto_261

    .line 631
    :cond_27b
    const/high16 v4, 0x41600000    # 14.0f

    goto :goto_269

    .line 632
    :cond_27e
    const/high16 v3, 0x41500000    # 13.0f

    goto :goto_26d

    .line 646
    :cond_281
    const/4 v3, 0x0

    move v13, v3

    goto/16 :goto_1a7

    :cond_285
    move v11, v14

    .line 648
    goto/16 :goto_1b0

    .line 657
    :catchall_288
    move-exception v3

    move-object/from16 v0, p1

    move/from16 v1, v29

    invoke-virtual {v0, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 658
    throw v3

    .line 660
    :cond_291
    return-void
.end method

.method private drawPlatter(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    .registers 22

    .prologue
    .line 443
    invoke-virtual/range {p2 .. p2}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v16

    .line 444
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/ConnectivityModule;->mode()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_4d

    const/4 v1, 0x1

    move v13, v1

    .line 445
    :goto_d
    move-object/from16 v0, p0

    iget-object v1, v0, Ldev/flexy/controlcenter/ConnectivityModule;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/ConnectivityModule;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 446
    if-eqz v13, :cond_2b

    move-object/from16 v0, p0

    iget-object v1, v0, Ldev/flexy/controlcenter/ConnectivityModule;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    :cond_2b
    const/high16 v2, 0x431b0000    # 155.0f

    mul-float v2, v2, v16

    div-float v17, v1, v2

    .line 447
    if-eqz v13, :cond_50

    sget-object v1, Ldev/flexy/controlcenter/ConnectivityModule;->LIST:[Ljava/lang/String;

    array-length v1, v1

    move v14, v1

    .line 448
    :goto_37
    const/4 v1, 0x0

    move v15, v1

    :goto_39
    if-ge v15, v14, :cond_e5

    .line 449
    if-eqz v13, :cond_55

    sget-object v1, Ldev/flexy/controlcenter/ConnectivityModule;->LIST:[Ljava/lang/String;

    aget-object v7, v1, v15

    .line 450
    :goto_41
    move-object/from16 v0, p0

    invoke-virtual {v0, v7}, Ldev/flexy/controlcenter/ConnectivityModule;->part(Ljava/lang/String;)Ldev/flexy/controlcenter/Module$Part;

    move-result-object v8

    .line 451
    if-nez v8, :cond_5a

    .line 448
    :goto_49
    add-int/lit8 v1, v15, 0x1

    move v15, v1

    goto :goto_39

    .line 444
    :cond_4d
    const/4 v1, 0x0

    move v13, v1

    goto :goto_d

    .line 447
    :cond_50
    sget-object v1, Ldev/flexy/controlcenter/ConnectivityModule;->IDS:[Ljava/lang/String;

    array-length v1, v1

    move v14, v1

    goto :goto_37

    .line 449
    :cond_55
    sget-object v1, Ldev/flexy/controlcenter/ConnectivityModule;->IDS:[Ljava/lang/String;

    aget-object v7, v1, v15

    goto :goto_41

    .line 452
    :cond_5a
    invoke-virtual {v8}, Ldev/flexy/controlcenter/Module$Part;->scale()F

    move-result v9

    .line 453
    iget-object v1, v8, Ldev/flexy/controlcenter/Module$Part;->r:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    .line 454
    iget-object v1, v8, Ldev/flexy/controlcenter/Module$Part;->r:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    .line 455
    if-eqz v13, :cond_d0

    const/high16 v1, 0x42600000    # 56.0f

    :goto_6e
    mul-float v1, v1, v16

    mul-float v10, v1, v17

    .line 456
    const/high16 v1, 0x40000000    # 2.0f

    div-float v1, v10, v1

    mul-float v5, v1, v9

    .line 457
    const/4 v1, 0x0

    iget v2, v8, Ldev/flexy/controlcenter/Module$Part;->stateT:F

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v11

    .line 458
    invoke-static {v7}, Ldev/flexy/controlcenter/ConnectivityModule;->available(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_d8

    const/high16 v1, 0x3f800000    # 1.0f

    :goto_87
    mul-float v12, p3, v1

    .line 459
    const v1, 0x28ffffff

    invoke-static {v7}, Ldev/flexy/controlcenter/ConnectivityModule;->onColor(Ljava/lang/String;)I

    move-result v2

    invoke-static {v1, v2, v11}, Ldev/flexy/controlcenter/Style;->mix(IIF)I

    move-result v1

    invoke-static {v1, v12}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v6

    move-object/from16 v1, p2

    move-object/from16 v2, p1

    invoke-virtual/range {v1 .. v6}, Ldev/flexy/controlcenter/CCView;->fillCircle(Landroid/graphics/Canvas;FFFI)V

    .line 460
    iget-object v1, v8, Ldev/flexy/controlcenter/Module$Part;->press:Ldev/flexy/controlcenter/Glass$Spring;

    iget v1, v1, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    const v2, 0x3a83126f    # 0.001f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_bd

    .line 461
    const v1, 0x1affffff

    iget-object v2, v8, Ldev/flexy/controlcenter/Module$Part;->press:Ldev/flexy/controlcenter/Glass$Spring;

    iget v2, v2, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    mul-float/2addr v2, v12

    invoke-static {v1, v2}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v6

    move-object/from16 v1, p2

    move-object/from16 v2, p1

    invoke-virtual/range {v1 .. v6}, Ldev/flexy/controlcenter/CCView;->fillCircle(Landroid/graphics/Canvas;FFFI)V

    .line 464
    :cond_bd
    if-eqz v13, :cond_dc

    const v1, 0x3eeb851f    # 0.46f

    mul-float/2addr v1, v10

    :goto_c3
    mul-float v10, v1, v9

    move-object/from16 v5, p1

    move-object/from16 v6, p2

    move v8, v3

    move v9, v4

    .line 465
    invoke-static/range {v5 .. v12}, Ldev/flexy/controlcenter/ConnectivityModule;->drawGlyph(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Ljava/lang/String;FFFFF)V

    goto/16 :goto_49

    .line 455
    :cond_d0
    sget-object v1, Ldev/flexy/controlcenter/ConnectivityModule;->AT:[[F

    aget-object v1, v1, v15

    const/4 v2, 0x2

    aget v1, v1, v2

    goto :goto_6e

    .line 458
    :cond_d8
    const v1, 0x3ecccccd    # 0.4f

    goto :goto_87

    .line 464
    :cond_dc
    invoke-static {v7}, Ldev/flexy/controlcenter/ConnectivityModule;->box(Ljava/lang/String;)F

    move-result v1

    mul-float v1, v1, v16

    mul-float v1, v1, v17

    goto :goto_c3

    .line 467
    :cond_e5
    return-void
.end method

.method private fitTitle(Ldev/flexy/controlcenter/CCView;ILjava/lang/String;FF)F
    .registers 11

    .prologue
    const/high16 v4, 0x40000000    # 2.0f

    const/high16 v3, 0x3f000000    # 0.5f

    .line 667
    if-nez p3, :cond_7

    .line 679
    :goto_6
    return p4

    .line 668
    :cond_7
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnectivityModule;->fitTitle:[Ljava/lang/String;

    aget-object v0, v0, p2

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_35

    iget-object v0, p0, Ldev/flexy/controlcenter/ConnectivityModule;->fitMax:[F

    aget v0, v0, p2

    sub-float/2addr v0, p5

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpg-float v0, v0, v3

    if-gez v0, :cond_35

    iget-object v0, p0, Ldev/flexy/controlcenter/ConnectivityModule;->fitSize:[F

    aget v0, v0, p2

    cmpg-float v0, v0, p4

    if-gtz v0, :cond_35

    iget-object v0, p0, Ldev/flexy/controlcenter/ConnectivityModule;->fitSize:[F

    aget v0, v0, p2

    sub-float v1, p4, v4

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_35

    .line 670
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnectivityModule;->fitSize:[F

    aget p4, v0, p2

    goto :goto_6

    :cond_35
    move v0, p4

    .line 673
    :goto_36
    sub-float v1, p4, v4

    cmpl-float v1, v0, v1

    if-lez v1, :cond_4d

    const/16 v1, 0x258

    const/4 v2, -0x1

    invoke-virtual {p1, v0, v1, v2}, Ldev/flexy/controlcenter/CCView;->text(FII)Landroid/text/TextPaint;

    move-result-object v1

    invoke-virtual {v1, p3}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v1

    cmpl-float v1, v1, p5

    if-lez v1, :cond_4d

    .line 674
    sub-float/2addr v0, v3

    goto :goto_36

    .line 676
    :cond_4d
    iget-object v1, p0, Ldev/flexy/controlcenter/ConnectivityModule;->fitTitle:[Ljava/lang/String;

    aput-object p3, v1, p2

    .line 677
    iget-object v1, p0, Ldev/flexy/controlcenter/ConnectivityModule;->fitMax:[F

    aput p5, v1, p2

    .line 678
    iget-object v1, p0, Ldev/flexy/controlcenter/ConnectivityModule;->fitSize:[F

    aput v0, v1, p2

    move p4, v0

    .line 679
    goto :goto_6
.end method

.method static glyph(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .prologue
    .line 370
    const/4 v0, -0x1

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_46

    :cond_8
    :goto_8
    packed-switch v0, :pswitch_data_54

    move-object v0, p0

    .line 379
    :goto_c
    return-object v0

    .line 370
    :sswitch_d
    const-string v1, "share"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    const/4 v0, 0x0

    goto :goto_8

    :sswitch_17
    const-string v1, "wifi"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    const/4 v0, 0x1

    goto :goto_8

    :sswitch_21
    const-string v1, "hotspot"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    const/4 v0, 0x2

    goto :goto_8

    .line 372
    :pswitch_2b
    const-string v0, "airdrop"

    goto :goto_c

    .line 374
    :pswitch_2e
    sget-object v0, Ldev/flexy/controlcenter/Controls;->now:Ldev/flexy/controlcenter/Controls$State;

    iget-boolean v0, v0, Ldev/flexy/controlcenter/Controls$State;->wifi:Z

    if-eqz v0, :cond_37

    const-string v0, "wifi"

    goto :goto_c

    :cond_37
    const-string v0, "wifi.slash"

    goto :goto_c

    .line 377
    :pswitch_3a
    invoke-static {p0}, Ldev/flexy/controlcenter/ConnectivityModule;->available(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_43

    const-string v0, "hotspot"

    goto :goto_c

    :cond_43
    const-string v0, "hotspot.off"

    goto :goto_c

    .line 370
    :sswitch_data_46
    .sparse-switch
        0x37af15 -> :sswitch_17
        0x6854fdf -> :sswitch_d
        0x418a9ecf -> :sswitch_21
    .end sparse-switch

    :pswitch_data_54
    .packed-switch 0x0
        :pswitch_2b
        :pswitch_2e
        :pswitch_3a
    .end packed-switch
.end method

.method static hasChevron(Ljava/lang/String;)Z
    .registers 2

    .prologue
    .line 576
    const-string v0, "wifi"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_18

    const-string v0, "share"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_18

    const-string v0, "bluetooth"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    :cond_18
    const/4 v0, 0x1

    :goto_19
    return v0

    :cond_1a
    const/4 v0, 0x0

    goto :goto_19
.end method

.method static isTile(Ljava/lang/String;)Z
    .registers 2

    .prologue
    .line 570
    const-string v0, "wifi"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_20

    const-string v0, "share"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_20

    const-string v0, "cellular"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_20

    const-string v0, "bluetooth"

    .line 571
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_22

    :cond_20
    const/4 v0, 0x1

    .line 570
    :goto_21
    return v0

    .line 571
    :cond_22
    const/4 v0, 0x0

    goto :goto_21
.end method

.method static synthetic lambda$onTap$0(Z)V
    .registers 1

    .prologue
    .line 690
    invoke-static {p0}, Ldev/flexy/controlcenter/Controls;->setAirplane(Z)V

    return-void
.end method

.method static synthetic lambda$onTap$1(Z)V
    .registers 1

    .prologue
    .line 695
    invoke-static {p0}, Ldev/flexy/controlcenter/Controls;->setWifi(Z)V

    return-void
.end method

.method static synthetic lambda$onTap$2(Z)V
    .registers 1

    .prologue
    .line 700
    invoke-static {p0}, Ldev/flexy/controlcenter/Controls;->setBluetooth(Z)V

    return-void
.end method

.method static synthetic lambda$onTap$3(Z)V
    .registers 1

    .prologue
    .line 706
    invoke-static {p0}, Ldev/flexy/controlcenter/Controls;->setMobileData(Z)V

    return-void
.end method

.method private mode()I
    .registers 3

    .prologue
    const/4 v1, 0x3

    .line 177
    iget v0, p0, Ldev/flexy/controlcenter/ConnectivityModule;->h:I

    if-lt v0, v1, :cond_7

    const/4 v0, 0x2

    .line 179
    :goto_6
    return v0

    .line 178
    :cond_7
    iget v0, p0, Ldev/flexy/controlcenter/ConnectivityModule;->w:I

    if-lt v0, v1, :cond_d

    const/4 v0, 0x1

    goto :goto_6

    .line 179
    :cond_d
    const/4 v0, 0x0

    goto :goto_6
.end method

.method static on(Ljava/lang/String;)Z
    .registers 6

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 305
    sget-object v3, Ldev/flexy/controlcenter/Controls;->now:Ldev/flexy/controlcenter/Controls$State;

    .line 306
    const/4 v2, -0x1

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v4

    sparse-switch v4, :sswitch_data_8e

    :cond_c
    :goto_c
    packed-switch v2, :pswitch_data_b0

    .line 329
    :goto_f
    return v1

    .line 306
    :sswitch_10
    const-string v4, "airplane"

    invoke-virtual {p0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_c

    move v2, v1

    goto :goto_c

    :sswitch_1a
    const-string v4, "share"

    invoke-virtual {p0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_c

    move v2, v0

    goto :goto_c

    :sswitch_24
    const-string v4, "wifi"

    invoke-virtual {p0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_c

    const/4 v2, 0x2

    goto :goto_c

    :sswitch_2e
    const-string v4, "cellular"

    invoke-virtual {p0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_c

    const/4 v2, 0x3

    goto :goto_c

    :sswitch_38
    const-string v4, "bluetooth"

    invoke-virtual {p0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_c

    const/4 v2, 0x4

    goto :goto_c

    :sswitch_42
    const-string v4, "hotspot"

    invoke-virtual {p0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_c

    const/4 v2, 0x5

    goto :goto_c

    :sswitch_4c
    const-string v4, "vpn"

    invoke-virtual {p0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_c

    const/4 v2, 0x6

    goto :goto_c

    :sswitch_56
    const-string v4, "nfc"

    invoke-virtual {p0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_c

    const/4 v2, 0x7

    goto :goto_c

    .line 308
    :pswitch_60
    iget-boolean v1, v3, Ldev/flexy/controlcenter/Controls$State;->airplane:Z

    goto :goto_f

    .line 311
    :pswitch_63
    :try_start_63
    invoke-static {}, Ldev/flexy/controlcenter/FeatureConnectivity;->quickShareOn()Z
    :try_end_66
    .catch Ljava/lang/Throwable; {:try_start_63 .. :try_end_66} :catch_68

    move-result v1

    goto :goto_f

    .line 312
    :catch_68
    move-exception v0

    .line 313
    const-string v2, "connectivity quickShareOn"

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/Features;->failed(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_f

    .line 317
    :pswitch_6f
    iget-boolean v1, v3, Ldev/flexy/controlcenter/Controls$State;->wifi:Z

    goto :goto_f

    .line 319
    :pswitch_72
    iget-boolean v2, v3, Ldev/flexy/controlcenter/Controls$State;->data:Z

    if-eqz v2, :cond_80

    iget-boolean v2, v3, Ldev/flexy/controlcenter/Controls$State;->hasSim:Z

    if-eqz v2, :cond_80

    iget-boolean v2, v3, Ldev/flexy/controlcenter/Controls$State;->airplane:Z

    if-nez v2, :cond_80

    :goto_7e
    move v1, v0

    goto :goto_f

    :cond_80
    move v0, v1

    goto :goto_7e

    .line 321
    :pswitch_82
    iget-boolean v1, v3, Ldev/flexy/controlcenter/Controls$State;->bluetooth:Z

    goto :goto_f

    .line 323
    :pswitch_85
    iget-boolean v1, v3, Ldev/flexy/controlcenter/Controls$State;->hotspot:Z

    goto :goto_f

    .line 325
    :pswitch_88
    iget-boolean v1, v3, Ldev/flexy/controlcenter/Controls$State;->vpn:Z

    goto :goto_f

    .line 327
    :pswitch_8b
    iget-boolean v1, v3, Ldev/flexy/controlcenter/Controls$State;->nfc:Z

    goto :goto_f

    .line 306
    :sswitch_data_8e
    .sparse-switch
        -0x36a22696 -> :sswitch_2e
        -0x285a60ae -> :sswitch_10
        0x1a9ab -> :sswitch_56
        0x1c8f4 -> :sswitch_4c
        0x37af15 -> :sswitch_24
        0x6854fdf -> :sswitch_1a
        0x418a9ecf -> :sswitch_42
        0x755ac2ae -> :sswitch_38
    .end sparse-switch

    :pswitch_data_b0
    .packed-switch 0x0
        :pswitch_60
        :pswitch_63
        :pswitch_6f
        :pswitch_72
        :pswitch_82
        :pswitch_85
        :pswitch_88
        :pswitch_8b
    .end packed-switch
.end method

.method static onColor(Ljava/lang/String;)I
    .registers 3

    .prologue
    .line 358
    const/4 v0, -0x1

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_36

    :cond_8
    :goto_8
    packed-switch v0, :pswitch_data_44

    .line 365
    const v0, -0xed7b03

    :goto_e
    return v0

    .line 358
    :sswitch_f
    const-string v1, "airplane"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    const/4 v0, 0x0

    goto :goto_8

    :sswitch_19
    const-string v1, "cellular"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    const/4 v0, 0x1

    goto :goto_8

    :sswitch_23
    const-string v1, "hotspot"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    const/4 v0, 0x2

    goto :goto_8

    .line 360
    :pswitch_2d
    const v0, -0x167c3

    goto :goto_e

    .line 363
    :pswitch_31
    const v0, -0xc23ba1

    goto :goto_e

    .line 358
    nop

    :sswitch_data_36
    .sparse-switch
        -0x36a22696 -> :sswitch_19
        -0x285a60ae -> :sswitch_f
        0x418a9ecf -> :sswitch_23
    .end sparse-switch

    :pswitch_data_44
    .packed-switch 0x0
        :pswitch_2d
        :pswitch_31
        :pswitch_31
    .end packed-switch
.end method

.method static status(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .prologue
    .line 407
    sget-object v1, Ldev/flexy/controlcenter/Controls;->now:Ldev/flexy/controlcenter/Controls$State;

    .line 408
    const/4 v0, 0x0

    .line 410
    :try_start_3
    invoke-static {p0}, Ldev/flexy/controlcenter/FeatureConnectivity;->status(Ljava/lang/String;)Ljava/lang/String;
    :try_end_6
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_6} :catch_a

    move-result-object v0

    .line 414
    :goto_7
    if-eqz v0, :cond_11

    .line 425
    :goto_9
    return-object v0

    .line 411
    :catch_a
    move-exception v2

    .line 412
    const-string v3, "connectivity status"

    invoke-static {v3, v2}, Ldev/flexy/controlcenter/Features;->failed(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_7

    .line 415
    :cond_11
    const/4 v0, -0x1

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v2

    sparse-switch v2, :sswitch_data_78

    :cond_19
    :goto_19
    packed-switch v0, :pswitch_data_86

    .line 425
    invoke-static {p0}, Ldev/flexy/controlcenter/ConnectivityModule;->on(Ljava/lang/String;)Z

    move-result v0

    invoke-static {v0}, Ldev/flexy/controlcenter/Text;->onOff(Z)Ljava/lang/String;

    move-result-object v0

    goto :goto_9

    .line 415
    :sswitch_25
    const-string v2, "wifi"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_19

    const/4 v0, 0x0

    goto :goto_19

    :sswitch_2f
    const-string v2, "cellular"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_19

    const/4 v0, 0x1

    goto :goto_19

    :sswitch_39
    const-string v2, "vpn"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_19

    const/4 v0, 0x2

    goto :goto_19

    .line 417
    :pswitch_43
    iget-boolean v0, v1, Ldev/flexy/controlcenter/Controls$State;->wifi:Z

    if-nez v0, :cond_4a

    sget-object v0, Ldev/flexy/controlcenter/Text;->OFF:Ljava/lang/String;

    goto :goto_9

    .line 418
    :cond_4a
    iget-object v0, v1, Ldev/flexy/controlcenter/Controls$State;->wifiName:Ljava/lang/String;

    if-eqz v0, :cond_51

    iget-object v0, v1, Ldev/flexy/controlcenter/Controls$State;->wifiName:Ljava/lang/String;

    goto :goto_9

    :cond_51
    sget-object v0, Ldev/flexy/controlcenter/Text;->NOT_CONNECTED:Ljava/lang/String;

    goto :goto_9

    .line 420
    :pswitch_54
    iget-boolean v0, v1, Ldev/flexy/controlcenter/Controls$State;->hasSim:Z

    if-nez v0, :cond_5b

    sget-object v0, Ldev/flexy/controlcenter/Text;->NOT_CONNECTED:Ljava/lang/String;

    goto :goto_9

    .line 421
    :cond_5b
    iget-object v0, v1, Ldev/flexy/controlcenter/Controls$State;->carrier:Ljava/lang/String;

    if-eqz v0, :cond_66

    iget-boolean v0, v1, Ldev/flexy/controlcenter/Controls$State;->data:Z

    if-eqz v0, :cond_66

    iget-object v0, v1, Ldev/flexy/controlcenter/Controls$State;->carrier:Ljava/lang/String;

    goto :goto_9

    :cond_66
    iget-boolean v0, v1, Ldev/flexy/controlcenter/Controls$State;->data:Z

    invoke-static {v0}, Ldev/flexy/controlcenter/Text;->onOff(Z)Ljava/lang/String;

    move-result-object v0

    goto :goto_9

    .line 423
    :pswitch_6d
    iget-boolean v0, v1, Ldev/flexy/controlcenter/Controls$State;->vpn:Z

    if-eqz v0, :cond_74

    sget-object v0, Ldev/flexy/controlcenter/Text;->ON:Ljava/lang/String;

    goto :goto_9

    :cond_74
    sget-object v0, Ldev/flexy/controlcenter/Text;->NOT_CONNECTED:Ljava/lang/String;

    goto :goto_9

    .line 415
    nop

    :sswitch_data_78
    .sparse-switch
        -0x36a22696 -> :sswitch_2f
        0x1c8f4 -> :sswitch_39
        0x37af15 -> :sswitch_25
    .end sparse-switch

    :pswitch_data_86
    .packed-switch 0x0
        :pswitch_43
        :pswitch_54
        :pswitch_6d
    .end packed-switch
.end method

.method private stepSqueeze(F)Z
    .registers 10

    .prologue
    const v7, 0x3e4ccccd    # 0.2f

    const/4 v1, 0x1

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    const/4 v6, 0x0

    .line 147
    iget-boolean v0, p0, Ldev/flexy/controlcenter/ConnectivityModule;->hidden:Z

    if-nez v0, :cond_12

    invoke-virtual {p0}, Ldev/flexy/controlcenter/ConnectivityModule;->list()Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 149
    :cond_12
    iput v6, p0, Ldev/flexy/controlcenter/ConnectivityModule;->holdT:F

    .line 150
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnectivityModule;->squeeze:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v0, v6}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 151
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnectivityModule;->press:Ldev/flexy/controlcenter/Glass$Press;

    iput v6, v0, Ldev/flexy/controlcenter/Glass$Press;->squeezeT:F

    .line 173
    :cond_1d
    :goto_1d
    return v2

    .line 154
    :cond_1e
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnectivityModule;->press:Ldev/flexy/controlcenter/Glass$Press;

    iget-object v0, v0, Ldev/flexy/controlcenter/Glass$Press;->progress:Ldev/flexy/controlcenter/Glass$Spring;

    iget v0, v0, Ldev/flexy/controlcenter/Glass$Spring;->target:F

    cmpl-float v0, v0, v5

    if-ltz v0, :cond_43

    move v0, v1

    :goto_29
    move v3, v2

    move v4, v0

    .line 155
    :goto_2b
    if-nez v4, :cond_45

    iget-object v0, p0, Ldev/flexy/controlcenter/ConnectivityModule;->parts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v3, v0, :cond_45

    iget-object v0, p0, Ldev/flexy/controlcenter/ConnectivityModule;->parts:Ljava/util/List;

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/Module$Part;

    iget-boolean v4, v0, Ldev/flexy/controlcenter/Module$Part;->down:Z

    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_2b

    :cond_43
    move v0, v2

    .line 154
    goto :goto_29

    .line 157
    :cond_45
    const v0, 0x3dcccccd    # 0.1f

    invoke-static {p1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v6, v0}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 158
    if-eqz v4, :cond_88

    .line 159
    iget v0, p0, Ldev/flexy/controlcenter/ConnectivityModule;->holdT:F

    add-float/2addr v0, v3

    iput v0, p0, Ldev/flexy/controlcenter/ConnectivityModule;->holdT:F

    .line 160
    iget v0, p0, Ldev/flexy/controlcenter/ConnectivityModule;->holdT:F

    cmpl-float v0, v0, v7

    if-ltz v0, :cond_86

    .line 161
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnectivityModule;->squeeze:Ldev/flexy/controlcenter/Glass$Spring;

    iget v0, v0, Ldev/flexy/controlcenter/Glass$Spring;->target:F

    cmpl-float v0, v0, v5

    if-eqz v0, :cond_9d

    iget-object v0, p0, Ldev/flexy/controlcenter/ConnectivityModule;->squeeze:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v0, v5, v7, v5}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    move v0, v2

    .line 170
    :goto_6b
    iget-object v4, p0, Ldev/flexy/controlcenter/ConnectivityModule;->squeeze:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v4, v3}, Ldev/flexy/controlcenter/Glass$Spring;->step(F)Z

    move-result v3

    .line 171
    iget-object v4, p0, Ldev/flexy/controlcenter/ConnectivityModule;->press:Ldev/flexy/controlcenter/Glass$Press;

    const v5, 0x3f75c28f    # 0.96f

    iput v5, v4, Ldev/flexy/controlcenter/Glass$Press;->squeezeTo:F

    .line 172
    iget-object v4, p0, Ldev/flexy/controlcenter/ConnectivityModule;->press:Ldev/flexy/controlcenter/Glass$Press;

    iget-object v5, p0, Ldev/flexy/controlcenter/ConnectivityModule;->squeeze:Ldev/flexy/controlcenter/Glass$Spring;

    iget v5, v5, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    iput v5, v4, Ldev/flexy/controlcenter/Glass$Press;->squeezeT:F

    .line 173
    if-nez v3, :cond_84

    if-eqz v0, :cond_1d

    :cond_84
    move v2, v1

    goto :goto_1d

    :cond_86
    move v0, v1

    .line 164
    goto :goto_6b

    .line 167
    :cond_88
    iput v6, p0, Ldev/flexy/controlcenter/ConnectivityModule;->holdT:F

    .line 168
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnectivityModule;->squeeze:Ldev/flexy/controlcenter/Glass$Spring;

    iget v0, v0, Ldev/flexy/controlcenter/Glass$Spring;->target:F

    cmpl-float v0, v0, v6

    if-eqz v0, :cond_9d

    iget-object v0, p0, Ldev/flexy/controlcenter/ConnectivityModule;->squeeze:Ldev/flexy/controlcenter/Glass$Spring;

    const v4, 0x3e99999a    # 0.3f

    const v5, 0x3f4ccccd    # 0.8f

    invoke-virtual {v0, v6, v4, v5}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    :cond_9d
    move v0, v2

    goto :goto_6b
.end method

.method static title(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .prologue
    .line 384
    const/4 v0, -0x1

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_74

    :cond_8
    :goto_8
    packed-switch v0, :pswitch_data_96

    .line 402
    :goto_b
    return-object p0

    .line 384
    :sswitch_c
    const-string v1, "airplane"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    const/4 v0, 0x0

    goto :goto_8

    :sswitch_16
    const-string v1, "share"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    const/4 v0, 0x1

    goto :goto_8

    :sswitch_20
    const-string v1, "wifi"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    const/4 v0, 0x2

    goto :goto_8

    :sswitch_2a
    const-string v1, "cellular"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    const/4 v0, 0x3

    goto :goto_8

    :sswitch_34
    const-string v1, "bluetooth"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    const/4 v0, 0x4

    goto :goto_8

    :sswitch_3e
    const-string v1, "hotspot"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    const/4 v0, 0x5

    goto :goto_8

    :sswitch_48
    const-string v1, "vpn"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    const/4 v0, 0x6

    goto :goto_8

    :sswitch_52
    const-string v1, "nfc"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    const/4 v0, 0x7

    goto :goto_8

    .line 386
    :pswitch_5c
    sget-object p0, Ldev/flexy/controlcenter/Text;->AIRPLANE:Ljava/lang/String;

    goto :goto_b

    .line 388
    :pswitch_5f
    sget-object p0, Ldev/flexy/controlcenter/Text;->QUICK_SHARE:Ljava/lang/String;

    goto :goto_b

    .line 390
    :pswitch_62
    sget-object p0, Ldev/flexy/controlcenter/Text;->WIFI:Ljava/lang/String;

    goto :goto_b

    .line 392
    :pswitch_65
    sget-object p0, Ldev/flexy/controlcenter/Text;->MOBILE_DATA:Ljava/lang/String;

    goto :goto_b

    .line 394
    :pswitch_68
    sget-object p0, Ldev/flexy/controlcenter/Text;->BLUETOOTH:Ljava/lang/String;

    goto :goto_b

    .line 396
    :pswitch_6b
    sget-object p0, Ldev/flexy/controlcenter/Text;->HOTSPOT:Ljava/lang/String;

    goto :goto_b

    .line 398
    :pswitch_6e
    sget-object p0, Ldev/flexy/controlcenter/Text;->VPN:Ljava/lang/String;

    goto :goto_b

    .line 400
    :pswitch_71
    sget-object p0, Ldev/flexy/controlcenter/Text;->NFC:Ljava/lang/String;

    goto :goto_b

    .line 384
    :sswitch_data_74
    .sparse-switch
        -0x36a22696 -> :sswitch_2a
        -0x285a60ae -> :sswitch_c
        0x1a9ab -> :sswitch_52
        0x1c8f4 -> :sswitch_48
        0x37af15 -> :sswitch_20
        0x6854fdf -> :sswitch_16
        0x418a9ecf -> :sswitch_3e
        0x755ac2ae -> :sswitch_34
    .end sparse-switch

    :pswitch_data_96
    .packed-switch 0x0
        :pswitch_5c
        :pswitch_5f
        :pswitch_62
        :pswitch_65
        :pswitch_68
        :pswitch_6b
        :pswitch_6e
        :pswitch_71
    .end packed-switch
.end method


# virtual methods
.method drawContent(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    .registers 5

    .prologue
    .line 438
    invoke-virtual {p0}, Ldev/flexy/controlcenter/ConnectivityModule;->list()Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-direct {p0, p1, p2, p3}, Ldev/flexy/controlcenter/ConnectivityModule;->drawList(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V

    .line 440
    :goto_9
    return-void

    .line 439
    :cond_a
    invoke-direct {p0, p1, p2, p3}, Ldev/flexy/controlcenter/ConnectivityModule;->drawPlatter(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V

    goto :goto_9
.end method

.method drawsOwnGlass()Z
    .registers 2

    .prologue
    .line 188
    invoke-virtual {p0}, Ldev/flexy/controlcenter/ConnectivityModule;->list()Z

    move-result v0

    return v0
.end method

.method glassCount()I
    .registers 2

    .prologue
    .line 194
    invoke-virtual {p0}, Ldev/flexy/controlcenter/ConnectivityModule;->list()Z

    move-result v0

    if-eqz v0, :cond_9

    const/16 v0, 0x8

    :goto_8
    return v0

    :cond_9
    const/4 v0, 0x1

    goto :goto_8
.end method

.method layout(Ldev/flexy/controlcenter/CCView;)V
    .registers 16

    .prologue
    .line 199
    invoke-direct {p0}, Ldev/flexy/controlcenter/ConnectivityModule;->mode()I

    move-result v0

    .line 200
    iget v1, p0, Ldev/flexy/controlcenter/ConnectivityModule;->laidMode:I

    if-eq v0, v1, :cond_f

    .line 202
    iget-object v1, p0, Ldev/flexy/controlcenter/ConnectivityModule;->parts:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 203
    iput v0, p0, Ldev/flexy/controlcenter/ConnectivityModule;->laidMode:I

    .line 205
    :cond_f
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v3

    .line 206
    packed-switch v0, :pswitch_data_220

    .line 289
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnectivityModule;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    iget-object v1, p0, Ldev/flexy/controlcenter/ConnectivityModule;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 290
    const/high16 v1, 0x431b0000    # 155.0f

    mul-float/2addr v1, v3

    div-float v1, v0, v1

    .line 291
    const/4 v0, 0x0

    :goto_2c
    sget-object v2, Ldev/flexy/controlcenter/ConnectivityModule;->IDS:[Ljava/lang/String;

    array-length v2, v2

    if-ge v0, v2, :cond_21b

    .line 292
    sget-object v2, Ldev/flexy/controlcenter/ConnectivityModule;->AT:[[F

    aget-object v2, v2, v0

    const/4 v4, 0x2

    aget v2, v2, v4

    mul-float/2addr v2, v3

    mul-float/2addr v2, v1

    .line 294
    const/high16 v4, 0x420c0000    # 35.0f

    mul-float/2addr v4, v3

    mul-float/2addr v4, v1

    invoke-static {v2, v4}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 295
    sget-object v4, Ldev/flexy/controlcenter/ConnectivityModule;->IDS:[Ljava/lang/String;

    aget-object v4, v4, v0

    iget-object v5, p0, Ldev/flexy/controlcenter/ConnectivityModule;->bounds:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->left:F

    sget-object v6, Ldev/flexy/controlcenter/ConnectivityModule;->AT:[[F

    aget-object v6, v6, v0

    const/4 v7, 0x0

    aget v6, v6, v7

    mul-float/2addr v6, v3

    mul-float/2addr v6, v1

    add-float/2addr v5, v6

    iget-object v6, p0, Ldev/flexy/controlcenter/ConnectivityModule;->bounds:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->top:F

    sget-object v7, Ldev/flexy/controlcenter/ConnectivityModule;->AT:[[F

    aget-object v7, v7, v0

    const/4 v8, 0x1

    aget v7, v7, v8

    mul-float/2addr v7, v3

    mul-float/2addr v7, v1

    add-float/2addr v6, v7

    invoke-virtual {p0, v4, v5, v6, v2}, Ldev/flexy/controlcenter/ConnectivityModule;->circlePart(Ljava/lang/String;FFF)Ldev/flexy/controlcenter/Module$Part;

    .line 291
    add-int/lit8 v0, v0, 0x1

    goto :goto_2c

    .line 208
    :pswitch_68
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->u()F

    move-result v2

    .line 209
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->gap()F

    move-result v10

    .line 210
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnectivityModule;->bounds:Landroid/graphics/RectF;

    iget v11, v0, Landroid/graphics/RectF;->left:F

    .line 211
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnectivityModule;->bounds:Landroid/graphics/RectF;

    iget v9, v0, Landroid/graphics/RectF;->top:F

    .line 212
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnectivityModule;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v4

    .line 213
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnectivityModule;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v5

    .line 214
    const/high16 v0, 0x3fc00000    # 1.5f

    mul-float/2addr v0, v5

    cmpl-float v0, v4, v0

    if-lez v0, :cond_e2

    .line 216
    const/high16 v0, 0x40e00000    # 7.0f

    mul-float/2addr v0, v10

    sub-float v0, v4, v0

    const/high16 v1, 0x41000000    # 8.0f

    div-float v7, v0, v1

    .line 217
    const/high16 v0, 0x40400000    # 3.0f

    mul-float/2addr v0, v10

    sub-float v0, v5, v0

    const/high16 v1, 0x40800000    # 4.0f

    div-float v8, v0, v1

    .line 218
    const/4 v0, 0x0

    move v6, v0

    :goto_9f
    sget-object v0, Ldev/flexy/controlcenter/ConnectivityModule;->LIST:[Ljava/lang/String;

    array-length v0, v0

    if-ge v6, v0, :cond_21b

    .line 219
    sget-object v0, Ldev/flexy/controlcenter/ConnectivityModule;->TILES_LANDSCAPE:[[I

    aget-object v0, v0, v6

    .line 220
    const/4 v1, 0x0

    aget v1, v0, v1

    int-to-float v1, v1

    add-float v2, v7, v10

    mul-float/2addr v1, v2

    add-float v2, v11, v1

    .line 221
    const/4 v1, 0x1

    aget v1, v0, v1

    int-to-float v1, v1

    add-float v3, v8, v10

    mul-float/2addr v1, v3

    add-float v3, v9, v1

    .line 222
    sget-object v1, Ldev/flexy/controlcenter/ConnectivityModule;->LIST:[Ljava/lang/String;

    aget-object v1, v1, v6

    const/4 v4, 0x2

    aget v4, v0, v4

    int-to-float v4, v4

    mul-float/2addr v4, v7

    add-float/2addr v4, v2

    const/4 v5, 0x2

    aget v5, v0, v5

    add-int/lit8 v5, v5, -0x1

    int-to-float v5, v5

    mul-float/2addr v5, v10

    add-float/2addr v4, v5

    const/4 v5, 0x3

    aget v5, v0, v5

    int-to-float v5, v5

    mul-float/2addr v5, v8

    add-float/2addr v5, v3

    const/4 v12, 0x3

    aget v0, v0, v12

    add-int/lit8 v0, v0, -0x1

    int-to-float v0, v0

    mul-float/2addr v0, v10

    add-float/2addr v5, v0

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Ldev/flexy/controlcenter/ConnectivityModule;->rectPart(Ljava/lang/String;FFFF)Ldev/flexy/controlcenter/Module$Part;

    .line 218
    add-int/lit8 v0, v6, 0x1

    move v6, v0

    goto :goto_9f

    .line 230
    :cond_e2
    const/high16 v0, 0x41000000    # 8.0f

    mul-float/2addr v0, v2

    const/high16 v1, 0x40e00000    # 7.0f

    mul-float/2addr v1, v10

    add-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v0, v1

    cmpl-float v0, v5, v0

    if-ltz v0, :cond_15b

    move v0, v2

    .line 231
    :goto_f1
    const/high16 v1, 0x42300000    # 44.0f

    mul-float/2addr v1, v3

    cmpg-float v1, v0, v1

    if-gez v1, :cond_21c

    .line 232
    const/high16 v0, 0x41000000    # 8.0f

    mul-float v1, v0, v3

    .line 233
    const/high16 v0, 0x40e00000    # 7.0f

    mul-float/2addr v0, v1

    sub-float v0, v5, v0

    const/high16 v6, 0x41000000    # 8.0f

    div-float/2addr v0, v6

    move v7, v0

    move v8, v1

    .line 235
    :goto_106
    const/high16 v0, 0x42200000    # 40.0f

    mul-float/2addr v0, v3

    cmpl-float v0, v7, v0

    if-ltz v0, :cond_164

    .line 236
    const/high16 v0, 0x40400000    # 3.0f

    mul-float/2addr v0, v10

    sub-float v0, v4, v0

    const/high16 v1, 0x40800000    # 4.0f

    div-float v12, v0, v1

    .line 237
    const/4 v0, 0x0

    move v6, v0

    :goto_118
    sget-object v0, Ldev/flexy/controlcenter/ConnectivityModule;->LIST:[Ljava/lang/String;

    array-length v0, v0

    if-ge v6, v0, :cond_21b

    .line 238
    sget-object v0, Ldev/flexy/controlcenter/ConnectivityModule;->TILES_PORTRAIT:[[I

    aget-object v0, v0, v6

    .line 239
    const/4 v1, 0x0

    aget v1, v0, v1

    int-to-float v1, v1

    add-float v2, v12, v10

    mul-float/2addr v1, v2

    add-float v2, v11, v1

    .line 240
    const/4 v1, 0x1

    aget v1, v0, v1

    int-to-float v1, v1

    add-float v3, v7, v8

    mul-float/2addr v1, v3

    add-float v3, v9, v1

    .line 241
    sget-object v1, Ldev/flexy/controlcenter/ConnectivityModule;->LIST:[Ljava/lang/String;

    aget-object v1, v1, v6

    const/4 v4, 0x2

    aget v4, v0, v4

    int-to-float v4, v4

    mul-float/2addr v4, v12

    add-float/2addr v4, v2

    const/4 v5, 0x2

    aget v5, v0, v5

    add-int/lit8 v5, v5, -0x1

    int-to-float v5, v5

    mul-float/2addr v5, v10

    add-float/2addr v4, v5

    const/4 v5, 0x3

    aget v5, v0, v5

    int-to-float v5, v5

    mul-float/2addr v5, v7

    add-float/2addr v5, v3

    const/4 v13, 0x3

    aget v0, v0, v13

    add-int/lit8 v0, v0, -0x1

    int-to-float v0, v0

    mul-float/2addr v0, v8

    add-float/2addr v5, v0

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Ldev/flexy/controlcenter/ConnectivityModule;->rectPart(Ljava/lang/String;FFFF)Ldev/flexy/controlcenter/Module$Part;

    .line 237
    add-int/lit8 v0, v6, 0x1

    move v6, v0

    goto :goto_118

    .line 230
    :cond_15b
    const/high16 v0, 0x40e00000    # 7.0f

    mul-float/2addr v0, v10

    sub-float v0, v5, v0

    const/high16 v1, 0x41000000    # 8.0f

    div-float/2addr v0, v1

    goto :goto_f1

    .line 247
    :cond_164
    sub-float v0, v4, v10

    const/high16 v1, 0x40000000    # 2.0f

    div-float v12, v0, v1

    .line 248
    const/high16 v0, 0x42300000    # 44.0f

    mul-float/2addr v0, v3

    const/high16 v1, 0x40400000    # 3.0f

    mul-float/2addr v1, v10

    sub-float v1, v5, v1

    const v3, 0x3e428f5c    # 0.19f

    mul-float/2addr v1, v3

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v7

    .line 249
    const/high16 v0, 0x40400000    # 3.0f

    mul-float/2addr v0, v10

    sub-float v0, v5, v0

    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr v1, v7

    sub-float/2addr v0, v1

    const/high16 v1, 0x40000000    # 2.0f

    div-float v8, v0, v1

    .line 250
    const/4 v0, 0x0

    move v6, v0

    :goto_18d
    sget-object v0, Ldev/flexy/controlcenter/ConnectivityModule;->LIST:[Ljava/lang/String;

    array-length v0, v0

    if-ge v6, v0, :cond_21b

    .line 251
    sget-object v0, Ldev/flexy/controlcenter/ConnectivityModule;->TILES_SQUARE:[[I

    aget-object v0, v0, v6

    .line 252
    const/4 v1, 0x0

    aget v1, v0, v1

    int-to-float v1, v1

    add-float v2, v12, v10

    mul-float/2addr v1, v2

    add-float v2, v11, v1

    .line 255
    const/4 v1, 0x1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_228

    .line 269
    add-float v0, v9, v7

    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr v1, v8

    add-float/2addr v0, v1

    const/high16 v1, 0x40400000    # 3.0f

    mul-float/2addr v1, v10

    add-float v3, v0, v1

    move v0, v7

    .line 273
    :goto_1b1
    sget-object v1, Ldev/flexy/controlcenter/ConnectivityModule;->LIST:[Ljava/lang/String;

    aget-object v1, v1, v6

    add-float v4, v2, v12

    add-float v5, v3, v0

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Ldev/flexy/controlcenter/ConnectivityModule;->rectPart(Ljava/lang/String;FFFF)Ldev/flexy/controlcenter/Module$Part;

    .line 250
    add-int/lit8 v0, v6, 0x1

    move v6, v0

    goto :goto_18d

    :pswitch_1c1
    move v0, v7

    move v3, v9

    .line 259
    goto :goto_1b1

    .line 261
    :pswitch_1c4
    add-float v0, v9, v7

    add-float v3, v0, v10

    move v0, v8

    .line 263
    goto :goto_1b1

    .line 265
    :pswitch_1ca
    add-float v0, v9, v7

    add-float/2addr v0, v8

    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr v1, v10

    add-float v3, v0, v1

    move v0, v8

    .line 267
    goto :goto_1b1

    .line 278
    :pswitch_1d4
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnectivityModule;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    const/high16 v1, 0x431b0000    # 155.0f

    mul-float/2addr v1, v3

    div-float v2, v0, v1

    .line 279
    const/high16 v0, 0x42600000    # 56.0f

    mul-float/2addr v0, v3

    mul-float v4, v0, v2

    .line 280
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnectivityModule;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    const/high16 v1, 0x40800000    # 4.0f

    div-float v5, v0, v1

    .line 281
    const/4 v0, 0x0

    :goto_1ef
    sget-object v1, Ldev/flexy/controlcenter/ConnectivityModule;->LIST:[Ljava/lang/String;

    array-length v1, v1

    if-ge v0, v1, :cond_21b

    .line 282
    iget-object v1, p0, Ldev/flexy/controlcenter/ConnectivityModule;->bounds:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    rem-int/lit8 v6, v0, 0x4

    int-to-float v6, v6

    const/high16 v7, 0x3f000000    # 0.5f

    add-float/2addr v6, v7

    mul-float/2addr v6, v5

    add-float/2addr v6, v1

    .line 283
    iget-object v1, p0, Ldev/flexy/controlcenter/ConnectivityModule;->bounds:Landroid/graphics/RectF;

    iget v7, v1, Landroid/graphics/RectF;->top:F

    const/4 v1, 0x4

    if-ge v0, v1, :cond_217

    const v1, 0x422951ec    # 42.33f

    :goto_20a
    mul-float/2addr v1, v3

    mul-float/2addr v1, v2

    add-float/2addr v1, v7

    .line 284
    sget-object v7, Ldev/flexy/controlcenter/ConnectivityModule;->LIST:[Ljava/lang/String;

    aget-object v7, v7, v0

    invoke-virtual {p0, v7, v6, v1, v4}, Ldev/flexy/controlcenter/ConnectivityModule;->circlePart(Ljava/lang/String;FFF)Ldev/flexy/controlcenter/Module$Part;

    .line 281
    add-int/lit8 v0, v0, 0x1

    goto :goto_1ef

    .line 283
    :cond_217
    const v1, 0x42e1570a    # 112.67f

    goto :goto_20a

    .line 300
    :cond_21b
    return-void

    :cond_21c
    move v7, v0

    move v8, v10

    goto/16 :goto_106

    .line 206
    :pswitch_data_220
    .packed-switch 0x1
        :pswitch_1d4
        :pswitch_68
    .end packed-switch

    .line 255
    :pswitch_data_228
    .packed-switch 0x0
        :pswitch_1c1
        :pswitch_1c4
        :pswitch_1ca
    .end packed-switch
.end method

.method list()Z
    .registers 3

    .prologue
    .line 183
    invoke-direct {p0}, Ldev/flexy/controlcenter/ConnectivityModule;->mode()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_9

    const/4 v0, 0x1

    :goto_8
    return v0

    :cond_9
    const/4 v0, 0x0

    goto :goto_8
.end method

.method onLongPress(Ldev/flexy/controlcenter/CCView;Ljava/lang/String;)V
    .registers 5

    .prologue
    .line 723
    :try_start_0
    invoke-static {p1, p0, p2}, Ldev/flexy/controlcenter/FeatureConnectivity;->onLongPress(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3} :catch_4

    .line 727
    :goto_3
    return-void

    .line 724
    :catch_4
    move-exception v0

    .line 725
    const-string v1, "connectivity hold"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Features;->failed(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_3
.end method

.method onTap(Ldev/flexy/controlcenter/CCView;Ljava/lang/String;)V
    .registers 7

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 686
    if-nez p2, :cond_5

    .line 718
    :goto_4
    return-void

    .line 687
    :cond_5
    const/4 v2, -0x1

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v3

    sparse-switch v3, :sswitch_data_8c

    :cond_d
    :goto_d
    packed-switch v2, :pswitch_data_9e

    .line 711
    :try_start_10
    invoke-static {p1, p0, p2}, Ldev/flexy/controlcenter/FeatureConnectivity;->onTap(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;Ljava/lang/String;)V
    :try_end_13
    .catch Ljava/lang/Throwable; {:try_start_10 .. :try_end_13} :catch_85

    .line 717
    :cond_13
    :goto_13
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    goto :goto_4

    .line 687
    :sswitch_17
    const-string v3, "airplane"

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_d

    move v2, v1

    goto :goto_d

    :sswitch_21
    const-string v3, "wifi"

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_d

    move v2, v0

    goto :goto_d

    :sswitch_2b
    const-string v3, "bluetooth"

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_d

    const/4 v2, 0x2

    goto :goto_d

    :sswitch_35
    const-string v3, "cellular"

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_d

    const/4 v2, 0x3

    goto :goto_d

    .line 689
    :pswitch_3f
    sget-object v2, Ldev/flexy/controlcenter/Controls;->now:Ldev/flexy/controlcenter/Controls$State;

    iget-boolean v2, v2, Ldev/flexy/controlcenter/Controls$State;->airplane:Z

    if-nez v2, :cond_4d

    .line 690
    :goto_45
    invoke-static {v0}, Ldev/flexy/controlcenter/ConnectivityModule$$Lambda$1;->lambdaFactory$(Z)Ljava/lang/Runnable;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/Launch;->secured(Ljava/lang/Runnable;)V

    goto :goto_13

    :cond_4d
    move v0, v1

    .line 689
    goto :goto_45

    .line 694
    :pswitch_4f
    sget-object v2, Ldev/flexy/controlcenter/Controls;->now:Ldev/flexy/controlcenter/Controls$State;

    iget-boolean v2, v2, Ldev/flexy/controlcenter/Controls$State;->wifi:Z

    if-nez v2, :cond_5d

    .line 695
    :goto_55
    invoke-static {v0}, Ldev/flexy/controlcenter/ConnectivityModule$$Lambda$2;->lambdaFactory$(Z)Ljava/lang/Runnable;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/Launch;->secured(Ljava/lang/Runnable;)V

    goto :goto_13

    :cond_5d
    move v0, v1

    .line 694
    goto :goto_55

    .line 699
    :pswitch_5f
    sget-object v2, Ldev/flexy/controlcenter/Controls;->now:Ldev/flexy/controlcenter/Controls$State;

    iget-boolean v2, v2, Ldev/flexy/controlcenter/Controls$State;->bluetooth:Z

    if-nez v2, :cond_6d

    .line 700
    :goto_65
    invoke-static {v0}, Ldev/flexy/controlcenter/ConnectivityModule$$Lambda$3;->lambdaFactory$(Z)Ljava/lang/Runnable;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/Launch;->secured(Ljava/lang/Runnable;)V

    goto :goto_13

    :cond_6d
    move v0, v1

    .line 699
    goto :goto_65

    .line 704
    :pswitch_6f
    invoke-static {p2}, Ldev/flexy/controlcenter/ConnectivityModule;->available(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_13

    .line 705
    sget-object v2, Ldev/flexy/controlcenter/Controls;->now:Ldev/flexy/controlcenter/Controls$State;

    iget-boolean v2, v2, Ldev/flexy/controlcenter/Controls$State;->data:Z

    if-nez v2, :cond_83

    .line 706
    :goto_7b
    invoke-static {v0}, Ldev/flexy/controlcenter/ConnectivityModule$$Lambda$4;->lambdaFactory$(Z)Ljava/lang/Runnable;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/Launch;->secured(Ljava/lang/Runnable;)V

    goto :goto_13

    :cond_83
    move v0, v1

    .line 705
    goto :goto_7b

    .line 712
    :catch_85
    move-exception v0

    .line 713
    const-string v1, "connectivity tap"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Features;->failed(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_13

    .line 687
    :sswitch_data_8c
    .sparse-switch
        -0x36a22696 -> :sswitch_35
        -0x285a60ae -> :sswitch_17
        0x37af15 -> :sswitch_21
        0x755ac2ae -> :sswitch_2b
    .end sparse-switch

    :pswitch_data_9e
    .packed-switch 0x0
        :pswitch_3f
        :pswitch_4f
        :pswitch_5f
        :pswitch_6f
    .end packed-switch
.end method

.method partActive(Ldev/flexy/controlcenter/Module$Part;)Z
    .registers 3

    .prologue
    .line 431
    iget-object v0, p1, Ldev/flexy/controlcenter/Module$Part;->id:Ljava/lang/String;

    invoke-static {v0}, Ldev/flexy/controlcenter/ConnectivityModule;->on(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method step(FJ)Z
    .registers 8

    .prologue
    const/4 v2, 0x0

    .line 136
    invoke-super {p0, p1, p2, p3}, Ldev/flexy/controlcenter/Module;->step(FJ)Z

    move-result v0

    .line 138
    :try_start_5
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/ConnectivityModule;->stepSqueeze(F)Z
    :try_end_8
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_8} :catch_b

    move-result v1

    or-int/2addr v0, v1

    .line 143
    :goto_a
    return v0

    .line 139
    :catch_b
    move-exception v1

    .line 140
    iget-object v1, p0, Ldev/flexy/controlcenter/ConnectivityModule;->squeeze:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v1, v2}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 141
    iget-object v1, p0, Ldev/flexy/controlcenter/ConnectivityModule;->press:Ldev/flexy/controlcenter/Glass$Press;

    iput v2, v1, Ldev/flexy/controlcenter/Glass$Press;->squeezeT:F

    goto :goto_a
.end method
