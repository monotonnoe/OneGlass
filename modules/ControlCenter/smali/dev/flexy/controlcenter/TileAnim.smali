.class final Ldev/flexy/controlcenter/TileAnim;
.super Ljava/lang/Object;
.source "TileAnim.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/flexy/controlcenter/TileAnim$St;,
        Ldev/flexy/controlcenter/TileAnim$Deferred;
    }
.end annotation


# static fields
.field private static final DEFER_MS:J = 0x384L

.field private static final DM_BAND_FROM:F = 0.08f

.field private static final DM_BAND_S:F = 0.45f

.field private static final DM_PUSH:F = 0.1f

.field private static final DM_R:F = 16.3f

.field private static final DM_SPLIT:F = 0.84f

.field private static final DM_THIN:F = 0.08f

.field private static final DOT:Landroid/graphics/Paint;

.field private static final DOT_R:F = 6.0f

.field private static final GLYPH_S:F = 0.075f

.field private static final GROW:F = 0.152f

.field private static final LOCK_B:F = 0.265f

.field private static final LOCK_INK_H:F = 32.59f

.field private static final LOCK_INK_W:F = 36.49f

.field private static final LOCK_L:F = -0.225f

.field private static final LOCK_R:F = 0.13999999f

.field private static final LOCK_SQUEEZE:F = 0.14f

.field private static final LOCK_SQUEEZE_S:F = 0.3f

.field private static final LOCK_T:F = -0.28f

.field private static final MAIN:Landroid/os/Handler;

.field private static final OFF_DELAY:F = 0.095f

.field private static final OFF_S:F = 0.15f

.field private static final ON_DELAY:F = 0.03f

.field private static final ON_S:F = 0.17f

.field private static final PATH:Landroid/graphics/Path;

.field private static final PRESS_GLOW:F = 0.5f

.field private static final PRESS_K:F

.field private static final PRESS_Z:F = 0.45f

.field private static final PULSE:[F

.field private static final PULSE_WHITE:F = 0.46f

.field private static final RELEASE_K:F

.field private static final RELEASE_Z:F = 0.36f

.field private static final ROT_A:D = 6.146594322240899

.field private static final ROT_S:F = 1.6f

.field private static final ROT_V0:D = -3.3333333333333335

.field private static final ROT_W:D = 6.829549246934333

.field private static final ROT_WD:D

.field private static final STATES:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Ldev/flexy/controlcenter/Module;",
            "Ldev/flexy/controlcenter/TileAnim$St;",
            ">;"
        }
    .end annotation
.end field

.field private static final WANT_NS:J = 0xb2d05e00L

.field private static lastView:Ldev/flexy/controlcenter/CCView;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 44
    const v0, 0x3e3851ec    # 0.18f

    invoke-static {v0}, Ldev/flexy/controlcenter/TileAnim;->stiffness(F)F

    move-result v0

    sput v0, Ldev/flexy/controlcenter/TileAnim;->PRESS_K:F

    .line 46
    const v0, 0x3ec7ae14    # 0.39f

    invoke-static {v0}, Ldev/flexy/controlcenter/TileAnim;->stiffness(F)F

    move-result v0

    sput v0, Ldev/flexy/controlcenter/TileAnim;->RELEASE_K:F

    .line 57
    const-wide v0, 0x3fc851eb851eb850L    # 0.18999999999999995

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    const-wide v2, 0x401b51755b98047eL    # 6.829549246934333

    mul-double/2addr v0, v2

    sput-wide v0, Ldev/flexy/controlcenter/TileAnim;->ROT_WD:D

    .line 62
    const/16 v0, 0x3c

    new-array v0, v0, [F

    fill-array-data v0, :array_4e

    sput-object v0, Ldev/flexy/controlcenter/TileAnim;->PULSE:[F

    .line 149
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/TileAnim;->STATES:Ljava/util/WeakHashMap;

    .line 150
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Ldev/flexy/controlcenter/TileAnim;->DOT:Landroid/graphics/Paint;

    .line 151
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/TileAnim;->PATH:Landroid/graphics/Path;

    .line 152
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Ldev/flexy/controlcenter/TileAnim;->MAIN:Landroid/os/Handler;

    return-void

    :array_4e
    .array-data 4
        0x3c03126f    # 0.008f
        0x3c03126f    # 0.008f
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3bc49ba6    # 0.006f
        0x3bc49ba6    # 0.006f
        0x3bc49ba6    # 0.006f
        0x3c1374bc    # 0.009f
        0x3cbc6a7f    # 0.023f
        0x3c83126f    # 0.016f
        0x3cd4fdf4    # 0.026f
        0x3d1ba5e3    # 0.038f
        0x3d3851ec    # 0.045f
        0x3d75c28f    # 0.06f
        0x3d8d4fdf    # 0.069f
        0x3d9fbe77    # 0.078f
        0x3da9fbe7    # 0.083f
        0x3dc49ba6    # 0.096f
        0x3ddd2f1b    # 0.108f
        0x3e000000    # 0.125f
        0x3e1374bc    # 0.144f
        0x3e24dd2f    # 0.161f
        0x3e333333    # 0.175f
        0x3e49ba5e    # 0.197f
        0x3e6353f8    # 0.222f
        0x3e8624dd    # 0.262f
        0x3e970a3d    # 0.295f
        0x3ead9168    # 0.339f
        0x3ec41893    # 0.383f
        0x3ed60419    # 0.418f
        0x3ef2b021    # 0.474f
        0x3f0a7efa    # 0.541f
        0x3f1df3b6    # 0.617f
        0x3f347ae1    # 0.705f
        0x3f456042    # 0.771f
        0x3f5645a2    # 0.837f
        0x3f5f3b64    # 0.872f
        0x3f67ef9e    # 0.906f
        0x3f70624e    # 0.939f
        0x3f791687    # 0.973f
        0x3f791687    # 0.973f
        0x3f7df3b6    # 0.992f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f7e76c9    # 0.994f
        0x3f4b851f    # 0.795f
        0x3f24dd2f    # 0.644f
        0x3f122d0e    # 0.571f
        0x3ebced91    # 0.369f
        0x3e970a3d    # 0.295f
        0x3e6c8b44    # 0.231f
        0x3e23d70a    # 0.16f
        0x3dc6a7f0    # 0.097f
        0x3d8f5c29    # 0.07f
        0x3d1fbe77    # 0.039f
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .line 155
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 156
    return-void
.end method

.method static synthetic access$000()Ljava/util/WeakHashMap;
    .registers 1

    .line 42
    sget-object v0, Ldev/flexy/controlcenter/TileAnim;->STATES:Ljava/util/WeakHashMap;

    return-object v0
.end method

.method static synthetic access$100()J
    .registers 2

    .line 42
    invoke-static {}, Ldev/flexy/controlcenter/TileAnim;->now()J

    move-result-wide v0

    return-wide v0
.end method

.method private static bandBump(F)F
    .registers 5

    .line 501
    const v0, 0x3da3d70a    # 0.08f

    sub-float/2addr p0, v0

    const v0, 0x3ee66666    # 0.45f

    div-float/2addr p0, v0

    .line 502
    const/4 v0, 0x0

    cmpg-float v1, p0, v0

    if-lez v1, :cond_22

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v1, p0, v1

    if-ltz v1, :cond_14

    goto :goto_22

    .line 505
    :cond_14
    const-wide v0, 0x400921fb54442d18L    # Math.PI

    float-to-double v2, p0

    mul-double/2addr v2, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    double-to-float p0, v0

    .line 506
    mul-float/2addr p0, p0

    return p0

    .line 503
    :cond_22
    :goto_22
    return v0
.end method

.method static bg(Ldev/flexy/controlcenter/ToggleModule;)F
    .registers 2

    .line 389
    sget-boolean v0, Ldev/flexy/controlcenter/Motion;->legacy:Z

    if-eqz v0, :cond_7

    .line 390
    iget p0, p0, Ldev/flexy/controlcenter/ToggleModule;->stateT:F

    return p0

    .line 392
    :cond_7
    sget-object v0, Ldev/flexy/controlcenter/TileAnim;->STATES:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/TileAnim$St;

    .line 393
    if-nez v0, :cond_14

    iget p0, p0, Ldev/flexy/controlcenter/ToggleModule;->stateT:F

    goto :goto_16

    :cond_14
    iget p0, v0, Ldev/flexy/controlcenter/TileAnim$St;->bg:F

    :goto_16
    return p0
.end method

.method private static caption(Ldev/flexy/controlcenter/ToggleModule;Z)Ljava/lang/String;
    .registers 5

    .line 380
    invoke-virtual {p0}, Ldev/flexy/controlcenter/ToggleModule;->title()Ljava/lang/String;

    move-result-object p0

    .line 381
    if-nez p0, :cond_8

    .line 382
    const-string p0, ""

    .line 384
    :cond_8
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-eqz p1, :cond_1c

    const-string v2, "\u0432\u043a\u043b."

    goto :goto_1e

    :cond_1c
    const-string v2, "\u0432\u044b\u043a\u043b."

    :goto_1e
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    if-eqz p1, :cond_38

    const-string p1, "On"

    goto :goto_3a

    :cond_38
    const-string p1, "Off"

    :goto_3a
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static clamp(F)F
    .registers 3

    .line 575
    const/4 v0, 0x0

    cmpg-float v1, p0, v0

    if-gez v1, :cond_7

    :goto_5
    move p0, v0

    goto :goto_e

    :cond_7
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v1, p0, v0

    if-lez v1, :cond_e

    goto :goto_5

    :cond_e
    :goto_e
    return p0
.end method

.method private static crossfade(Landroid/graphics/Canvas;Ljava/lang/String;Ljava/lang/String;FFFIFF)V
    .registers 23

    .line 512
    move/from16 v0, p6

    if-nez p1, :cond_7

    move-object/from16 v2, p2

    goto :goto_8

    :cond_7
    move-object v2, p1

    .line 513
    :goto_8
    if-nez p2, :cond_c

    move-object v7, v2

    goto :goto_e

    :cond_c
    move-object/from16 v7, p2

    .line 514
    :goto_e
    if-nez v7, :cond_11

    .line 515
    return-void

    .line 517
    :cond_11
    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_47

    const/4 v1, 0x0

    cmpg-float v1, p8, v1

    if-lez v1, :cond_47

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v3, p8, v1

    if-ltz v3, :cond_23

    goto :goto_47

    .line 521
    :cond_23
    sub-float v1, v1, p8

    mul-float v1, v1, p7

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v6

    move-object v1, p0

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    invoke-static/range {v1 .. v6}, Ldev/flexy/controlcenter/Glyphs;->drawControl(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 522
    mul-float v1, p7, p8

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v8

    move-object v3, p0

    move-object v4, v7

    move/from16 v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    invoke-static/range {v3 .. v8}, Ldev/flexy/controlcenter/Glyphs;->drawControl(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 523
    return-void

    .line 518
    :cond_47
    :goto_47
    const/high16 v1, 0x3f000000    # 0.5f

    cmpl-float v1, p8, v1

    if-ltz v1, :cond_4f

    move-object v9, v7

    goto :goto_50

    :cond_4f
    move-object v9, v2

    :goto_50
    invoke-static/range {p6 .. p7}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v13

    move-object v8, p0

    move/from16 v10, p3

    move/from16 v11, p4

    move/from16 v12, p5

    invoke-static/range {v8 .. v13}, Ldev/flexy/controlcenter/Glyphs;->drawControl(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 519
    return-void
.end method

.method private static darkMode(Landroid/graphics/Canvas;Ljava/lang/String;FFFILdev/flexy/controlcenter/ToggleModule;)V
    .registers 22

    .line 455
    move-object v0, p0

    move/from16 v1, p2

    move/from16 v2, p3

    sget-object v3, Ldev/flexy/controlcenter/TileAnim;->STATES:Ljava/util/WeakHashMap;

    move-object/from16 v4, p6

    invoke-virtual {v3, v4}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldev/flexy/controlcenter/TileAnim$St;

    .line 456
    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    if-nez v3, :cond_1e

    invoke-virtual/range {p6 .. p6}, Ldev/flexy/controlcenter/ToggleModule;->active()Z

    move-result v4

    if-eqz v4, :cond_1c

    move v4, v5

    goto :goto_20

    :cond_1c
    move v4, v6

    goto :goto_20

    :cond_1e
    iget v4, v3, Ldev/flexy/controlcenter/TileAnim$St;->rot:F

    .line 457
    :goto_20
    if-eqz v3, :cond_38

    iget-wide v7, v3, Ldev/flexy/controlcenter/TileAnim$St;->flipNs:J

    const-wide/16 v9, 0x0

    cmp-long v7, v7, v9

    if-nez v7, :cond_2b

    goto :goto_38

    :cond_2b
    invoke-static {}, Ldev/flexy/controlcenter/TileAnim;->now()J

    move-result-wide v7

    iget-wide v9, v3, Ldev/flexy/controlcenter/TileAnim$St;->flipNs:J

    sub-long/2addr v7, v9

    long-to-float v3, v7

    const v7, 0x4e6e6b28    # 1.0E9f

    div-float/2addr v3, v7

    goto :goto_3a

    :cond_38
    :goto_38
    const/high16 v3, -0x40800000    # -1.0f

    .line 458
    :goto_3a
    const/high16 v7, 0x43340000    # 180.0f

    mul-float/2addr v4, v7

    .line 459
    cmpg-float v7, v3, v6

    if-gez v7, :cond_42

    goto :goto_46

    :cond_42
    invoke-static {v3}, Ldev/flexy/controlcenter/TileAnim;->bandBump(F)F

    move-result v6

    .line 460
    :goto_46
    invoke-virtual {p0}, Landroid/graphics/Canvas;->save()I

    move-result v3

    .line 461
    const v7, 0x3b03126f    # 0.002f

    cmpg-float v7, v6, v7

    if-gez v7, :cond_5b

    .line 462
    invoke-virtual {p0, v4, v1, v2}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 463
    invoke-static/range {p0 .. p5}, Ldev/flexy/controlcenter/Glyphs;->drawControl(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 464
    invoke-virtual {p0, v3}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 465
    return-void

    .line 467
    :cond_5b
    const v7, 0x41826666    # 16.3f

    mul-float v7, v7, p4

    .line 468
    const v8, 0x3f570a3d    # 0.84f

    mul-float v9, v7, v8

    .line 469
    sget-object v10, Ldev/flexy/controlcenter/TileAnim;->PATH:Landroid/graphics/Path;

    .line 471
    invoke-virtual {v10}, Landroid/graphics/Path;->rewind()V

    .line 472
    sget-object v11, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v10, v1, v2, v9, v11}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 473
    invoke-virtual {p0, v10}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 474
    invoke-virtual {p0, v4, v1, v2}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 475
    invoke-static/range {p0 .. p5}, Ldev/flexy/controlcenter/Glyphs;->drawControl(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 476
    invoke-virtual {p0, v3}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 478
    const v3, 0x3dcccccd    # 0.1f

    mul-float/2addr v3, v6

    add-float/2addr v3, v5

    .line 479
    invoke-virtual {p0}, Landroid/graphics/Canvas;->save()I

    move-result v5

    .line 480
    invoke-virtual {p0, v4, v1, v2}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 481
    const/high16 v11, 0x40000000    # 2.0f

    mul-float/2addr v11, v7

    sub-float v12, v2, v11

    add-float v13, v1, v11

    add-float v14, v2, v11

    invoke-virtual {p0, v1, v12, v13, v14}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 482
    invoke-virtual {v10}, Landroid/graphics/Path;->rewind()V

    .line 483
    mul-float/2addr v9, v3

    sget-object v13, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v10, v1, v2, v9, v13}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 484
    invoke-virtual {p0, v10}, Landroid/graphics/Canvas;->clipOutPath(Landroid/graphics/Path;)Z

    .line 485
    invoke-virtual {p0, v3, v3, v1, v2}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 486
    invoke-static/range {p0 .. p5}, Ldev/flexy/controlcenter/Glyphs;->drawControl(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 487
    invoke-virtual {p0, v5}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 489
    invoke-virtual {p0}, Landroid/graphics/Canvas;->save()I

    move-result v3

    .line 490
    invoke-virtual {p0, v4, v1, v2}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 491
    sub-float v4, v1, v11

    invoke-virtual {p0, v4, v12, v1, v14}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 492
    invoke-virtual {v10}, Landroid/graphics/Path;->rewind()V

    .line 493
    const v4, 0x3da3d70a    # 0.08f

    mul-float/2addr v6, v4

    add-float/2addr v6, v8

    mul-float/2addr v7, v6

    sget-object v4, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v10, v1, v2, v7, v4}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 494
    invoke-virtual {p0, v10}, Landroid/graphics/Canvas;->clipOutPath(Landroid/graphics/Path;)Z

    .line 495
    invoke-static/range {p0 .. p5}, Ldev/flexy/controlcenter/Glyphs;->drawControl(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 496
    invoke-virtual {p0, v3}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 497
    return-void
.end method

.method static defer(Ldev/flexy/controlcenter/ToggleModule;Ldev/flexy/controlcenter/CCView;Ljava/lang/String;)Z
    .registers 9

    .line 252
    const/4 v0, 0x0

    :try_start_1
    sget-boolean v1, Ldev/flexy/controlcenter/Motion;->legacy:Z

    if-nez v1, :cond_3c

    const-string v1, "darkmode"

    iget-object v2, p0, Ldev/flexy/controlcenter/ToggleModule;->glyphOff:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3c

    iget-object v1, p0, Ldev/flexy/controlcenter/ToggleModule;->tap:Ldev/flexy/controlcenter/Fn$ModuleAction;

    if-nez v1, :cond_14

    goto :goto_3c

    .line 255
    :cond_14
    invoke-static {p0}, Ldev/flexy/controlcenter/TileAnim;->st(Ldev/flexy/controlcenter/Module;)Ldev/flexy/controlcenter/TileAnim$St;

    move-result-object v1

    .line 256
    iget-object v2, v1, Ldev/flexy/controlcenter/TileAnim$St;->pending:Ldev/flexy/controlcenter/TileAnim$Deferred;

    const/4 v3, 0x1

    if-eqz v2, :cond_28

    .line 257
    sget-object p0, Ldev/flexy/controlcenter/TileAnim;->MAIN:Landroid/os/Handler;

    iget-object p1, v1, Ldev/flexy/controlcenter/TileAnim$St;->pending:Ldev/flexy/controlcenter/TileAnim$Deferred;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 258
    const/4 p0, 0x0

    iput-object p0, v1, Ldev/flexy/controlcenter/TileAnim$St;->pending:Ldev/flexy/controlcenter/TileAnim$Deferred;

    .line 259
    return v3

    .line 261
    :cond_28
    new-instance v2, Ldev/flexy/controlcenter/TileAnim$Deferred;

    iget-object v4, p0, Ldev/flexy/controlcenter/ToggleModule;->tap:Ldev/flexy/controlcenter/Fn$ModuleAction;

    invoke-direct {v2, p0, p1, p2, v4}, Ldev/flexy/controlcenter/TileAnim$Deferred;-><init>(Ldev/flexy/controlcenter/ToggleModule;Ldev/flexy/controlcenter/CCView;Ljava/lang/String;Ldev/flexy/controlcenter/Fn$ModuleAction;)V

    .line 262
    iput-object v2, v1, Ldev/flexy/controlcenter/TileAnim$St;->pending:Ldev/flexy/controlcenter/TileAnim$Deferred;

    .line 264
    sget-object p0, Ldev/flexy/controlcenter/TileAnim;->MAIN:Landroid/os/Handler;

    const-wide/16 v4, 0x384

    invoke-virtual {p0, v2, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 265
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->invalidate()V
    :try_end_3b
    .catchall {:try_start_1 .. :try_end_3b} :catchall_3d

    .line 266
    return v3

    .line 253
    :cond_3c
    :goto_3c
    return v0

    .line 267
    :catchall_3d
    move-exception p0

    .line 268
    const-string p1, "tile defer"

    invoke-static {p1, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 269
    return v0
.end method

.method static down(Ldev/flexy/controlcenter/Glass$Press;)V
    .registers 3

    .line 229
    iget-boolean v0, p0, Ldev/flexy/controlcenter/Glass$Press;->bounce:Z

    if-eqz v0, :cond_11

    .line 230
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass$Press;->progress:Ldev/flexy/controlcenter/Glass$Spring;

    sget v1, Ldev/flexy/controlcenter/TileAnim;->PRESS_K:F

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Spring;->stiffness:F

    .line 231
    iget-object p0, p0, Ldev/flexy/controlcenter/Glass$Press;->progress:Ldev/flexy/controlcenter/Glass$Spring;

    const v0, 0x3ee66666    # 0.45f

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Spring;->damping:F

    .line 233
    :cond_11
    return-void
.end method

.method private static easeOut(F)F
    .registers 2

    .line 579
    invoke-static {p0}, Ldev/flexy/controlcenter/TileAnim;->clamp(F)F

    move-result p0

    .line 580
    const/high16 v0, 0x3f800000    # 1.0f

    sub-float p0, v0, p0

    mul-float/2addr p0, p0

    sub-float/2addr v0, p0

    return v0
.end method

.method static glyph(Ldev/flexy/controlcenter/ToggleModule;Ldev/flexy/controlcenter/CCView;)F
    .registers 3

    .line 398
    sget-boolean v0, Ldev/flexy/controlcenter/Motion;->legacy:Z

    if-eqz v0, :cond_7

    .line 399
    iget p0, p0, Ldev/flexy/controlcenter/ToggleModule;->stateT:F

    return p0

    .line 402
    :cond_7
    :try_start_7
    sput-object p1, Ldev/flexy/controlcenter/TileAnim;->lastView:Ldev/flexy/controlcenter/CCView;

    .line 403
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/TileAnim;->tick(Ldev/flexy/controlcenter/ToggleModule;Ldev/flexy/controlcenter/CCView;)Ldev/flexy/controlcenter/TileAnim$St;

    move-result-object p1

    iget p0, p1, Ldev/flexy/controlcenter/TileAnim$St;->glyph:F
    :try_end_f
    .catchall {:try_start_7 .. :try_end_f} :catchall_10

    return p0

    .line 404
    :catchall_10
    move-exception p1

    .line 405
    const-string v0, "tile state"

    invoke-static {v0, p1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 406
    iget p0, p0, Ldev/flexy/controlcenter/ToggleModule;->stateT:F

    return p0
.end method

.method private static now()J
    .registers 4

    .line 303
    :try_start_0
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Choreographer;->getFrameTimeNanos()J

    move-result-wide v0
    :try_end_8
    .catchall {:try_start_0 .. :try_end_8} :catchall_10

    .line 304
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-lez v2, :cond_f

    .line 305
    return-wide v0

    .line 309
    :cond_f
    goto :goto_11

    .line 307
    :catchall_10
    move-exception v0

    .line 310
    :goto_11
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    return-wide v0
.end method

.method static press(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;)V
    .registers 7

    .line 168
    :try_start_0
    iget-object v0, p1, Ldev/flexy/controlcenter/Module;->press:Ldev/flexy/controlcenter/Glass$Press;

    .line 169
    instance-of v1, p1, Ldev/flexy/controlcenter/SliderModule;

    const/4 v2, 0x0

    if-eqz v1, :cond_11

    .line 172
    iget-object v1, v0, Ldev/flexy/controlcenter/Glass$Press;->dx:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v1, v2}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 173
    iget-object v1, v0, Ldev/flexy/controlcenter/Glass$Press;->dy:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v1, v2}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 175
    :cond_11
    sget-boolean v1, Ldev/flexy/controlcenter/Motion;->legacy:Z

    const/high16 v3, 0x3f000000    # 0.5f

    if-nez v1, :cond_3e

    iget v1, p1, Ldev/flexy/controlcenter/Module;->w:I

    const/4 v4, 0x1

    if-ne v1, v4, :cond_3e

    iget v1, p1, Ldev/flexy/controlcenter/Module;->h:I

    if-ne v1, v4, :cond_3e

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v1

    cmpl-float v1, v1, v2

    if-lez v1, :cond_3e

    .line 176
    iput-boolean v4, v0, Ldev/flexy/controlcenter/Glass$Press;->bounce:Z

    .line 177
    iget-object p1, p1, Ldev/flexy/controlcenter/Module;->bounds:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result p1

    const v1, 0x3e1ba5e3    # 0.152f

    mul-float/2addr p1, v1

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result p0

    div-float/2addr p1, p0

    iput p1, v0, Ldev/flexy/controlcenter/Glass$Press;->grow:F

    .line 178
    iput v3, v0, Ldev/flexy/controlcenter/Glass$Press;->glow:F

    goto :goto_57

    .line 180
    :cond_3e
    iget-boolean p0, v0, Ldev/flexy/controlcenter/Glass$Press;->bounce:Z

    if-eqz p0, :cond_4c

    .line 182
    iget-object p0, v0, Ldev/flexy/controlcenter/Glass$Press;->progress:Ldev/flexy/controlcenter/Glass$Spring;

    const/high16 p1, 0x43960000    # 300.0f

    iput p1, p0, Ldev/flexy/controlcenter/Glass$Spring;->stiffness:F

    .line 183
    iget-object p0, v0, Ldev/flexy/controlcenter/Glass$Press;->progress:Ldev/flexy/controlcenter/Glass$Spring;

    iput v3, p0, Ldev/flexy/controlcenter/Glass$Spring;->damping:F

    .line 185
    :cond_4c
    const/4 p0, 0x0

    iput-boolean p0, v0, Ldev/flexy/controlcenter/Glass$Press;->bounce:Z

    .line 186
    const/high16 p0, 0x40a00000    # 5.0f

    iput p0, v0, Ldev/flexy/controlcenter/Glass$Press;->grow:F

    .line 187
    const/high16 p0, 0x3f800000    # 1.0f

    iput p0, v0, Ldev/flexy/controlcenter/Glass$Press;->glow:F
    :try_end_57
    .catchall {:try_start_0 .. :try_end_57} :catchall_58

    .line 191
    :goto_57
    goto :goto_5e

    .line 189
    :catchall_58
    move-exception p0

    .line 190
    const-string p1, "tile press"

    invoke-static {p1, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 192
    :goto_5e
    return-void
.end method

.method private static pulse(F)F
    .registers 6

    .line 564
    const/4 v0, 0x0

    cmpg-float v1, p0, v0

    if-gez v1, :cond_6

    .line 565
    return v0

    .line 567
    :cond_6
    const/high16 v0, 0x3f800000    # 1.0f

    rem-float/2addr p0, v0

    sget-object v0, Ldev/flexy/controlcenter/TileAnim;->PULSE:[F

    array-length v0, v0

    int-to-float v0, v0

    mul-float/2addr p0, v0

    .line 568
    float-to-int v0, p0

    .line 569
    sget-object v1, Ldev/flexy/controlcenter/TileAnim;->PULSE:[F

    sget-object v2, Ldev/flexy/controlcenter/TileAnim;->PULSE:[F

    array-length v2, v2

    rem-int v2, v0, v2

    aget v1, v1, v2

    .line 570
    sget-object v2, Ldev/flexy/controlcenter/TileAnim;->PULSE:[F

    add-int/lit8 v3, v0, 0x1

    sget-object v4, Ldev/flexy/controlcenter/TileAnim;->PULSE:[F

    array-length v4, v4

    rem-int/2addr v3, v4

    aget v2, v2, v3

    .line 571
    sub-float/2addr v2, v1

    int-to-float v0, v0

    sub-float/2addr p0, v0

    mul-float/2addr v2, p0

    add-float/2addr v1, v2

    return v1
.end method

.method private static rotationLock(Landroid/graphics/Canvas;Ljava/lang/String;Ljava/lang/String;FFFIFFLdev/flexy/controlcenter/ToggleModule;)V
    .registers 25

    .line 532
    move-object v6, p0

    sget-object v0, Ldev/flexy/controlcenter/TileAnim;->STATES:Ljava/util/WeakHashMap;

    move-object/from16 v1, p9

    invoke-virtual {v0, v1}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/TileAnim$St;

    .line 533
    if-nez v0, :cond_10

    move/from16 v1, p8

    goto :goto_12

    :cond_10
    iget v1, v0, Ldev/flexy/controlcenter/TileAnim$St;->rot:F

    .line 534
    :goto_12
    if-eqz v0, :cond_2a

    iget-wide v2, v0, Ldev/flexy/controlcenter/TileAnim$St;->flipNs:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-nez v2, :cond_1d

    goto :goto_2a

    :cond_1d
    invoke-static {}, Ldev/flexy/controlcenter/TileAnim;->now()J

    move-result-wide v2

    iget-wide v4, v0, Ldev/flexy/controlcenter/TileAnim$St;->flipNs:J

    sub-long/2addr v2, v4

    long-to-float v0, v2

    const v2, 0x4e6e6b28    # 1.0E9f

    div-float/2addr v0, v2

    goto :goto_2c

    :cond_2a
    :goto_2a
    const/high16 v0, -0x40800000    # -1.0f

    :goto_2c
    move v7, v0

    .line 535
    const v0, 0x4211f5c3    # 36.49f

    mul-float v0, v0, p5

    .line 536
    const v2, 0x42025c29    # 32.59f

    mul-float v2, v2, p5

    .line 537
    const v3, -0x4199999a    # -0.225f

    mul-float/2addr v3, v0

    add-float v8, p3, v3

    .line 538
    const v3, 0x3e0f5c28    # 0.13999999f

    mul-float/2addr v0, v3

    add-float v9, p3, v0

    .line 539
    const v0, -0x4170a3d7    # -0.28f

    mul-float/2addr v0, v2

    add-float v10, p4, v0

    .line 540
    const v0, 0x3e87ae14    # 0.265f

    mul-float/2addr v2, v0

    add-float v11, p4, v2

    .line 541
    add-float v0, v8, v9

    const/high16 v2, 0x40000000    # 2.0f

    div-float v12, v0, v2

    .line 542
    add-float v0, v10, v11

    div-float/2addr v0, v2

    .line 543
    invoke-static/range {p6 .. p7}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v5

    .line 544
    invoke-virtual {p0}, Landroid/graphics/Canvas;->save()I

    move-result v13

    .line 545
    invoke-virtual {p0, v8, v10, v9, v11}, Landroid/graphics/Canvas;->clipOutRect(FFFF)Z

    .line 546
    const/high16 v2, 0x43b40000    # 360.0f

    mul-float/2addr v1, v2

    .line 547
    const/4 v14, 0x0

    cmpl-float v3, v1, v14

    if-eqz v3, :cond_75

    cmpl-float v2, v1, v2

    if-eqz v2, :cond_75

    .line 548
    invoke-virtual {p0, v1, v12, v0}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 549
    invoke-virtual {p0, v8, v10, v9, v11}, Landroid/graphics/Canvas;->clipOutRect(FFFF)Z

    .line 551
    :cond_75
    const/high16 v0, 0x3f000000    # 0.5f

    cmpl-float v0, p8, v0

    if-ltz v0, :cond_7e

    move-object/from16 v1, p2

    goto :goto_80

    :cond_7e
    move-object/from16 v1, p1

    :goto_80
    move-object v0, p0

    move/from16 v2, p3

    move/from16 v3, p4

    move/from16 v4, p5

    invoke-static/range {v0 .. v5}, Ldev/flexy/controlcenter/Glyphs;->drawControl(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 552
    invoke-virtual {p0, v13}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 553
    invoke-virtual {p0}, Landroid/graphics/Canvas;->save()I

    move-result v0

    .line 554
    invoke-virtual {p0, v8, v10, v9, v11}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 555
    cmpl-float v1, v7, v14

    if-ltz v1, :cond_bb

    const v1, 0x3e99999a    # 0.3f

    cmpg-float v1, v7, v1

    if-gez v1, :cond_bb

    .line 556
    const-wide v1, 0x400921fb54442d18L    # Math.PI

    float-to-double v3, v7

    mul-double/2addr v3, v1

    const-wide v1, 0x3fd3333340000000L    # 0.30000001192092896

    div-double/2addr v3, v1

    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    double-to-float v1, v1

    const v2, 0x3e0f5c29    # 0.14f

    mul-float/2addr v1, v2

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float/2addr v2, v1

    .line 557
    invoke-virtual {p0, v2, v2, v12, v11}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 559
    :cond_bb
    invoke-static/range {p0 .. p8}, Ldev/flexy/controlcenter/TileAnim;->crossfade(Landroid/graphics/Canvas;Ljava/lang/String;Ljava/lang/String;FFFIFF)V

    .line 560
    invoke-virtual {p0, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 561
    return-void
.end method

.method private static st(Ldev/flexy/controlcenter/Module;)Ldev/flexy/controlcenter/TileAnim$St;
    .registers 4

    .line 289
    sget-object v0, Ldev/flexy/controlcenter/TileAnim;->STATES:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/TileAnim$St;

    .line 290
    if-nez v0, :cond_33

    .line 291
    new-instance v0, Ldev/flexy/controlcenter/TileAnim$St;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ldev/flexy/controlcenter/TileAnim$St;-><init>(Ldev/flexy/controlcenter/TileAnim$1;)V

    .line 292
    invoke-virtual {p0}, Ldev/flexy/controlcenter/Module;->active()Z

    move-result v1

    iput-boolean v1, v0, Ldev/flexy/controlcenter/TileAnim$St;->on:Z

    .line 293
    iget-boolean v1, v0, Ldev/flexy/controlcenter/TileAnim$St;->on:Z

    if-eqz v1, :cond_1d

    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_1e

    :cond_1d
    const/4 v1, 0x0

    :goto_1e
    iput v1, v0, Ldev/flexy/controlcenter/TileAnim$St;->rot:F

    iput v1, v0, Ldev/flexy/controlcenter/TileAnim$St;->glyph:F

    iput v1, v0, Ldev/flexy/controlcenter/TileAnim$St;->bg:F

    .line 294
    const-wide/16 v1, 0x0

    iput-wide v1, v0, Ldev/flexy/controlcenter/TileAnim$St;->flipNs:J

    .line 295
    invoke-static {}, Ldev/flexy/controlcenter/TileAnim;->now()J

    move-result-wide v1

    iput-wide v1, v0, Ldev/flexy/controlcenter/TileAnim$St;->onNs:J

    .line 296
    sget-object v1, Ldev/flexy/controlcenter/TileAnim;->STATES:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0, v0}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 298
    :cond_33
    return-object v0
.end method

.method static states(Landroid/graphics/Canvas;Ljava/lang/String;Ljava/lang/String;FFFIFFLdev/flexy/controlcenter/ToggleModule;)V
    .registers 20

    .line 415
    move-object v8, p1

    move-object v9, p2

    sget-boolean v0, Ldev/flexy/controlcenter/Motion;->legacy:Z

    if-eqz v0, :cond_a

    .line 416
    invoke-static/range {p0 .. p8}, Ldev/flexy/controlcenter/ToggleModule;->drawStates(Landroid/graphics/Canvas;Ljava/lang/String;Ljava/lang/String;FFFIFF)V

    .line 417
    return-void

    .line 420
    :cond_a
    :try_start_a
    const-string v0, "rotation"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e

    const-string v0, "rotation.locked"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 421
    invoke-static/range {p0 .. p9}, Ldev/flexy/controlcenter/TileAnim;->rotationLock(Landroid/graphics/Canvas;Ljava/lang/String;Ljava/lang/String;FFFIFFLdev/flexy/controlcenter/ToggleModule;)V

    .line 422
    return-void

    .line 424
    :cond_1e
    const-string v0, "darkmode"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_35

    .line 425
    invoke-static/range {p6 .. p7}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v6

    move-object v1, p0

    move-object v2, p1

    move v3, p3

    move v4, p4

    move v5, p5

    move-object/from16 v7, p9

    invoke-static/range {v1 .. v7}, Ldev/flexy/controlcenter/TileAnim;->darkMode(Landroid/graphics/Canvas;Ljava/lang/String;FFFILdev/flexy/controlcenter/ToggleModule;)V

    .line 426
    return-void

    .line 428
    :cond_35
    invoke-static/range {p0 .. p8}, Ldev/flexy/controlcenter/TileAnim;->crossfade(Landroid/graphics/Canvas;Ljava/lang/String;Ljava/lang/String;FFFIFF)V

    .line 429
    const-string v0, "record.on"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9b

    invoke-virtual/range {p9 .. p9}, Ldev/flexy/controlcenter/ToggleModule;->active()Z

    move-result v0

    if-eqz v0, :cond_9b

    .line 430
    sget-object v0, Ldev/flexy/controlcenter/TileAnim;->STATES:Ljava/util/WeakHashMap;

    move-object/from16 v1, p9

    invoke-virtual {v0, v1}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/TileAnim$St;

    .line 431
    if-eqz v0, :cond_9b

    iget v1, v0, Ldev/flexy/controlcenter/TileAnim$St;->bg:F

    const v2, 0x3f7fbe77    # 0.999f

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_9b

    .line 432
    invoke-static {}, Ldev/flexy/controlcenter/TileAnim;->now()J

    move-result-wide v1

    iget-wide v3, v0, Ldev/flexy/controlcenter/TileAnim$St;->onNs:J

    sub-long/2addr v1, v3

    long-to-float v0, v1

    const v1, 0x4e6e6b28    # 1.0E9f

    div-float/2addr v0, v1

    invoke-static {v0}, Ldev/flexy/controlcenter/TileAnim;->pulse(F)F

    move-result v0

    .line 433
    const v1, 0x3b03126f    # 0.002f

    cmpl-float v1, v0, v1

    if-lez v1, :cond_8e

    .line 434
    sget-object v1, Ldev/flexy/controlcenter/TileAnim;->DOT:Landroid/graphics/Paint;

    const v2, 0x3eeb851f    # 0.46f

    mul-float/2addr v0, v2

    mul-float v0, v0, p7

    const/4 v2, -0x1

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 435
    const/high16 v0, 0x40c00000    # 6.0f

    mul-float/2addr v0, p5

    sget-object v1, Ldev/flexy/controlcenter/TileAnim;->DOT:Landroid/graphics/Paint;
    :try_end_87
    .catchall {:try_start_a .. :try_end_87} :catchall_9c

    move-object v2, p0

    move v3, p3

    move v4, p4

    :try_start_8a
    invoke-virtual {p0, p3, p4, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_91

    .line 433
    :cond_8e
    move-object v2, p0

    move v3, p3

    move v4, p4

    .line 437
    :goto_91
    sget-object v0, Ldev/flexy/controlcenter/TileAnim;->lastView:Ldev/flexy/controlcenter/CCView;

    .line 438
    if-eqz v0, :cond_9b

    .line 439
    invoke-virtual {v0}, Ldev/flexy/controlcenter/CCView;->postInvalidateOnAnimation()V
    :try_end_98
    .catchall {:try_start_8a .. :try_end_98} :catchall_99

    goto :goto_9b

    .line 443
    :catchall_99
    move-exception v0

    goto :goto_a0

    .line 446
    :cond_9b
    :goto_9b
    goto :goto_a8

    .line 443
    :catchall_9c
    move-exception v0

    move-object v2, p0

    move v3, p3

    move v4, p4

    .line 444
    :goto_a0
    const-string v1, "tile glyph"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 445
    invoke-static/range {p0 .. p8}, Ldev/flexy/controlcenter/ToggleModule;->drawStates(Landroid/graphics/Canvas;Ljava/lang/String;Ljava/lang/String;FFFIFF)V

    .line 447
    :goto_a8
    return-void
.end method

.method private static stiffness(F)F
    .registers 5

    .line 159
    const-wide v0, 0x401921fb54442d18L    # 6.283185307179586

    float-to-double v2, p0

    div-double/2addr v0, v2

    .line 160
    mul-double/2addr v0, v0

    double-to-float p0, v0

    return p0
.end method

.method static tapped(Ldev/flexy/controlcenter/ToggleModule;)V
    .registers 6

    .line 276
    :try_start_0
    invoke-static {p0}, Ldev/flexy/controlcenter/TileAnim;->st(Ldev/flexy/controlcenter/Module;)Ldev/flexy/controlcenter/TileAnim$St;

    move-result-object v0

    .line 277
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    const-wide/32 v3, 0xf4240

    mul-long/2addr v1, v3

    iput-wide v1, v0, Ldev/flexy/controlcenter/TileAnim$St;->tapNs:J

    .line 278
    sget-boolean v1, Ldev/flexy/controlcenter/Motion;->legacy:Z

    if-nez v1, :cond_2b

    const-string v1, "record.on"

    iget-object p0, p0, Ldev/flexy/controlcenter/ToggleModule;->glyphOn:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2b

    .line 280
    iget-boolean p0, v0, Ldev/flexy/controlcenter/TileAnim$St;->on:Z

    if-nez p0, :cond_22

    const/4 p0, 0x1

    goto :goto_23

    :cond_22
    const/4 p0, 0x0

    :goto_23
    iput-boolean p0, v0, Ldev/flexy/controlcenter/TileAnim$St;->want:Z

    .line 281
    invoke-static {}, Ldev/flexy/controlcenter/TileAnim;->now()J

    move-result-wide v1

    iput-wide v1, v0, Ldev/flexy/controlcenter/TileAnim$St;->wantNs:J
    :try_end_2b
    .catchall {:try_start_0 .. :try_end_2b} :catchall_2c

    .line 285
    :cond_2b
    goto :goto_32

    .line 283
    :catchall_2c
    move-exception p0

    .line 284
    const-string v0, "tile tap"

    invoke-static {v0, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 286
    :goto_32
    return-void
.end method

.method private static tick(Ldev/flexy/controlcenter/ToggleModule;Ldev/flexy/controlcenter/CCView;)Ldev/flexy/controlcenter/TileAnim$St;
    .registers 21

    .line 314
    move-object/from16 v0, p0

    invoke-static/range {p0 .. p0}, Ldev/flexy/controlcenter/TileAnim;->st(Ldev/flexy/controlcenter/Module;)Ldev/flexy/controlcenter/TileAnim$St;

    move-result-object v1

    .line 315
    invoke-static {}, Ldev/flexy/controlcenter/TileAnim;->now()J

    move-result-wide v2

    .line 316
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/ToggleModule;->active()Z

    move-result v4

    .line 317
    nop

    .line 318
    iget-wide v5, v1, Ldev/flexy/controlcenter/TileAnim$St;->wantNs:J

    const-wide/16 v7, 0x0

    cmp-long v5, v5, v7

    if-eqz v5, :cond_2e

    .line 319
    iget-boolean v5, v1, Ldev/flexy/controlcenter/TileAnim$St;->want:Z

    if-eq v4, v5, :cond_2c

    iget-wide v5, v1, Ldev/flexy/controlcenter/TileAnim$St;->wantNs:J

    sub-long v5, v2, v5

    const-wide v9, 0xb2d05e00L

    cmp-long v5, v5, v9

    if-lez v5, :cond_29

    goto :goto_2c

    .line 322
    :cond_29
    iget-boolean v4, v1, Ldev/flexy/controlcenter/TileAnim$St;->want:Z

    goto :goto_2e

    .line 320
    :cond_2c
    :goto_2c
    iput-wide v7, v1, Ldev/flexy/controlcenter/TileAnim$St;->wantNs:J

    .line 326
    :cond_2e
    :goto_2e
    iget-wide v5, v1, Ldev/flexy/controlcenter/TileAnim$St;->seenNs:J

    cmp-long v5, v5, v7

    if-eqz v5, :cond_41

    iget-wide v5, v1, Ldev/flexy/controlcenter/TileAnim$St;->seenNs:J

    sub-long v5, v2, v5

    const-wide/32 v9, 0x1dcd6500

    cmp-long v5, v5, v9

    if-gez v5, :cond_41

    const/4 v5, 0x1

    goto :goto_42

    :cond_41
    const/4 v5, 0x0

    .line 327
    :goto_42
    iput-wide v2, v1, Ldev/flexy/controlcenter/TileAnim$St;->seenNs:J

    .line 328
    iget-boolean v6, v1, Ldev/flexy/controlcenter/TileAnim$St;->on:Z

    if-eq v4, v6, :cond_8c

    .line 329
    iput-boolean v4, v1, Ldev/flexy/controlcenter/TileAnim$St;->on:Z

    .line 330
    if-eqz v4, :cond_4e

    .line 331
    iput-wide v2, v1, Ldev/flexy/controlcenter/TileAnim$St;->onNs:J

    .line 333
    :cond_4e
    if-eqz v5, :cond_8a

    .line 334
    iget v5, v1, Ldev/flexy/controlcenter/TileAnim$St;->bg:F

    iput v5, v1, Ldev/flexy/controlcenter/TileAnim$St;->bgFrom:F

    .line 335
    iget v5, v1, Ldev/flexy/controlcenter/TileAnim$St;->glyph:F

    iput v5, v1, Ldev/flexy/controlcenter/TileAnim$St;->glyphFrom:F

    .line 336
    iget v5, v1, Ldev/flexy/controlcenter/TileAnim$St;->rot:F

    iput v5, v1, Ldev/flexy/controlcenter/TileAnim$St;->rotFrom:F

    .line 337
    iput-wide v2, v1, Ldev/flexy/controlcenter/TileAnim$St;->flipNs:J

    .line 338
    iget-wide v5, v1, Ldev/flexy/controlcenter/TileAnim$St;->tapNs:J

    .line 339
    iput-wide v7, v1, Ldev/flexy/controlcenter/TileAnim$St;->tapNs:J

    .line 340
    cmp-long v9, v5, v7

    if-eqz v9, :cond_89

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v9

    const-wide/32 v11, 0xf4240

    mul-long/2addr v9, v11

    sub-long/2addr v9, v5

    const-wide v5, 0x9502f900L

    cmp-long v5, v9, v5

    if-gez v5, :cond_89

    iget-object v5, v0, Ldev/flexy/controlcenter/ToggleModule;->glyphOn:Ljava/lang/String;

    .line 341
    const-string v6, "record.on"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_89

    .line 342
    invoke-static {v0, v4}, Ldev/flexy/controlcenter/TileAnim;->caption(Ldev/flexy/controlcenter/ToggleModule;Z)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/Caption;->show(Ljava/lang/String;)V

    .line 344
    :cond_89
    goto :goto_8c

    .line 345
    :cond_8a
    iput-wide v7, v1, Ldev/flexy/controlcenter/TileAnim$St;->flipNs:J

    .line 348
    :cond_8c
    :goto_8c
    const/high16 v0, 0x3f800000    # 1.0f

    if-eqz v4, :cond_92

    move v5, v0

    goto :goto_93

    :cond_92
    const/4 v5, 0x0

    .line 349
    :goto_93
    iget-wide v9, v1, Ldev/flexy/controlcenter/TileAnim$St;->flipNs:J

    cmp-long v6, v9, v7

    if-nez v6, :cond_a0

    .line 350
    iput v5, v1, Ldev/flexy/controlcenter/TileAnim$St;->rot:F

    iput v5, v1, Ldev/flexy/controlcenter/TileAnim$St;->glyph:F

    iput v5, v1, Ldev/flexy/controlcenter/TileAnim$St;->bg:F

    .line 351
    return-object v1

    .line 353
    :cond_a0
    iget-wide v9, v1, Ldev/flexy/controlcenter/TileAnim$St;->flipNs:J

    sub-long/2addr v2, v9

    long-to-float v2, v2

    const v3, 0x4e6e6b28    # 1.0E9f

    div-float/2addr v2, v3

    .line 354
    const v3, 0x3d99999a    # 0.075f

    div-float v3, v2, v3

    invoke-static {v3}, Ldev/flexy/controlcenter/TileAnim;->easeOut(F)F

    move-result v3

    .line 356
    if-eqz v4, :cond_ce

    .line 357
    const v4, 0x3cf5c28f    # 0.03f

    sub-float v4, v2, v4

    const v6, 0x3e2e147b    # 0.17f

    div-float/2addr v4, v6

    invoke-static {v4}, Ldev/flexy/controlcenter/TileAnim;->clamp(F)F

    move-result v4

    .line 358
    const/high16 v6, 0x3f000000    # 0.5f

    mul-float/2addr v6, v4

    mul-float v9, v6, v4

    const/high16 v10, 0x40000000    # 2.0f

    mul-float/2addr v4, v10

    const/high16 v10, 0x40400000    # 3.0f

    sub-float/2addr v10, v4

    mul-float/2addr v9, v10

    add-float/2addr v6, v9

    .line 359
    goto :goto_db

    .line 360
    :cond_ce
    const v4, 0x3dc28f5c    # 0.095f

    sub-float v4, v2, v4

    const v6, 0x3e19999a    # 0.15f

    div-float/2addr v4, v6

    invoke-static {v4}, Ldev/flexy/controlcenter/TileAnim;->easeOut(F)F

    move-result v6

    .line 362
    :goto_db
    iget v4, v1, Ldev/flexy/controlcenter/TileAnim$St;->glyphFrom:F

    iget v9, v1, Ldev/flexy/controlcenter/TileAnim$St;->glyphFrom:F

    sub-float v9, v5, v9

    mul-float/2addr v9, v3

    add-float/2addr v4, v9

    iput v4, v1, Ldev/flexy/controlcenter/TileAnim$St;->glyph:F

    .line 363
    iget v3, v1, Ldev/flexy/controlcenter/TileAnim$St;->bgFrom:F

    iget v4, v1, Ldev/flexy/controlcenter/TileAnim$St;->bgFrom:F

    sub-float v4, v5, v4

    mul-float/2addr v4, v6

    add-float/2addr v3, v4

    iput v3, v1, Ldev/flexy/controlcenter/TileAnim$St;->bg:F

    .line 364
    nop

    .line 365
    const v3, 0x3fcccccd    # 1.6f

    cmpg-float v3, v2, v3

    if-gez v3, :cond_121

    .line 366
    float-to-double v9, v2

    const-wide v11, -0x3fe769e32d90c8c2L    # -6.146594322240899

    mul-double/2addr v11, v9

    invoke-static {v11, v12}, Ljava/lang/Math;->exp(D)D

    move-result-wide v11

    .line 367
    sget-wide v13, Ldev/flexy/controlcenter/TileAnim;->ROT_WD:D

    mul-double/2addr v13, v9

    invoke-static {v13, v14}, Ljava/lang/Math;->cos(D)D

    move-result-wide v13

    const-wide v15, 0x4006818efa33c3d1L    # 2.8132609889075657

    sget-wide v17, Ldev/flexy/controlcenter/TileAnim;->ROT_WD:D

    div-double v15, v15, v17

    sget-wide v17, Ldev/flexy/controlcenter/TileAnim;->ROT_WD:D

    mul-double v17, v17, v9

    invoke-static/range {v17 .. v18}, Ljava/lang/Math;->sin(D)D

    move-result-wide v9

    mul-double/2addr v15, v9

    add-double/2addr v13, v15

    mul-double/2addr v11, v13

    const-wide/high16 v9, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v9, v11

    double-to-float v0, v9

    .line 369
    :cond_121
    iget v2, v1, Ldev/flexy/controlcenter/TileAnim$St;->rotFrom:F

    iget v4, v1, Ldev/flexy/controlcenter/TileAnim$St;->rotFrom:F

    sub-float v4, v5, v4

    mul-float/2addr v4, v0

    add-float/2addr v2, v4

    iput v2, v1, Ldev/flexy/controlcenter/TileAnim$St;->rot:F

    .line 370
    if-gez v3, :cond_131

    .line 371
    invoke-virtual/range {p1 .. p1}, Ldev/flexy/controlcenter/CCView;->postInvalidateOnAnimation()V

    goto :goto_139

    .line 373
    :cond_131
    iput-wide v7, v1, Ldev/flexy/controlcenter/TileAnim$St;->flipNs:J

    .line 374
    iput v5, v1, Ldev/flexy/controlcenter/TileAnim$St;->rot:F

    iput v5, v1, Ldev/flexy/controlcenter/TileAnim$St;->glyph:F

    iput v5, v1, Ldev/flexy/controlcenter/TileAnim$St;->bg:F

    .line 376
    :goto_139
    return-object v1
.end method

.method static top(Ljava/util/List;Ldev/flexy/controlcenter/Module;)Ldev/flexy/controlcenter/Module;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldev/flexy/controlcenter/Module;",
            ">;",
            "Ldev/flexy/controlcenter/Module;",
            ")",
            "Ldev/flexy/controlcenter/Module;"
        }
    .end annotation

    .line 200
    if-nez p1, :cond_50

    if-nez p0, :cond_5

    goto :goto_50

    .line 204
    :cond_5
    nop

    .line 205
    nop

    .line 206
    const p1, 0x3a83126f    # 0.001f

    const/4 v0, 0x0

    const/4 v1, 0x0

    move v3, p1

    move-object v2, v0

    :goto_e
    :try_start_e
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v1, v4, :cond_48

    .line 207
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ldev/flexy/controlcenter/Module;

    .line 208
    if-nez v4, :cond_1d

    .line 209
    goto :goto_45

    .line 211
    :cond_1d
    iget-object v5, v4, Ldev/flexy/controlcenter/Module;->press:Ldev/flexy/controlcenter/Glass$Press;

    iget-object v5, v5, Ldev/flexy/controlcenter/Glass$Press;->progress:Ldev/flexy/controlcenter/Glass$Spring;

    iget v5, v5, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    .line 212
    instance-of v6, v4, Ldev/flexy/controlcenter/SliderModule;

    if-eqz v6, :cond_3e

    cmpl-float v6, v5, p1

    if-gtz v6, :cond_3b

    iget v6, v4, Ldev/flexy/controlcenter/Module;->stretchY:F

    const/high16 v7, 0x3f800000    # 1.0f

    sub-float/2addr v6, v7

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6
    :try_end_34
    .catchall {:try_start_e .. :try_end_34} :catchall_49

    const v7, 0x3a03126f    # 5.0E-4f

    cmpl-float v6, v6, v7

    if-lez v6, :cond_3e

    .line 213
    :cond_3b
    const/high16 v6, 0x40000000    # 2.0f

    add-float/2addr v5, v6

    .line 215
    :cond_3e
    cmpl-float v6, v5, v3

    if-lez v6, :cond_45

    .line 216
    nop

    .line 217
    move-object v2, v4

    move v3, v5

    .line 206
    :cond_45
    :goto_45
    add-int/lit8 v1, v1, 0x1

    goto :goto_e

    .line 220
    :cond_48
    return-object v2

    .line 221
    :catchall_49
    move-exception p0

    .line 222
    const-string p1, "tile top"

    invoke-static {p1, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 223
    return-object v0

    .line 201
    :cond_50
    :goto_50
    return-object p1
.end method

.method static up(Ldev/flexy/controlcenter/Glass$Press;)V
    .registers 3

    .line 237
    iget-boolean v0, p0, Ldev/flexy/controlcenter/Glass$Press;->bounce:Z

    if-eqz v0, :cond_11

    .line 238
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass$Press;->progress:Ldev/flexy/controlcenter/Glass$Spring;

    sget v1, Ldev/flexy/controlcenter/TileAnim;->RELEASE_K:F

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Spring;->stiffness:F

    .line 239
    iget-object p0, p0, Ldev/flexy/controlcenter/Glass$Press;->progress:Ldev/flexy/controlcenter/Glass$Spring;

    const v0, 0x3eb851ec    # 0.36f

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Spring;->damping:F

    .line 241
    :cond_11
    return-void
.end method
