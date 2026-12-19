.class final Ldev/flexy/controlcenter/TileAnim;
.super Ljava/lang/Object;
.source "TileAnim.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/flexy/controlcenter/TileAnim$St;
    }
.end annotation


# static fields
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

.field private static final OFF_DELAY:F = 0.095f

.field private static final OFF_S:F = 0.15f

.field private static final ON_DELAY:F = 0.03f

.field private static final ON_S:F = 0.17f

.field private static final PRESS_K:F

.field private static final PRESS_WHITE:F = 0.2f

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

.field private static lastView:Ldev/flexy/controlcenter/CCView;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 37
    const v0, 0x3e3851ec    # 0.18f

    invoke-static {v0}, Ldev/flexy/controlcenter/TileAnim;->stiffness(F)F

    move-result v0

    sput v0, Ldev/flexy/controlcenter/TileAnim;->PRESS_K:F

    .line 39
    const v0, 0x3ec7ae14    # 0.39f

    invoke-static {v0}, Ldev/flexy/controlcenter/TileAnim;->stiffness(F)F

    move-result v0

    sput v0, Ldev/flexy/controlcenter/TileAnim;->RELEASE_K:F

    .line 50
    const-wide v0, 0x3fc851eb851eb850L    # 0.18999999999999995

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    const-wide v2, 0x401b51755b98047eL    # 6.829549246934333

    mul-double/2addr v0, v2

    sput-wide v0, Ldev/flexy/controlcenter/TileAnim;->ROT_WD:D

    .line 55
    const/16 v0, 0x3c

    new-array v0, v0, [F

    fill-array-data v0, :array_3c

    sput-object v0, Ldev/flexy/controlcenter/TileAnim;->PULSE:[F

    .line 90
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/TileAnim;->STATES:Ljava/util/WeakHashMap;

    .line 91
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Ldev/flexy/controlcenter/TileAnim;->DOT:Landroid/graphics/Paint;

    return-void

    :array_3c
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

    .line 94
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 95
    return-void
.end method

.method static bg(Ldev/flexy/controlcenter/ToggleModule;)F
    .registers 2

    .line 245
    sget-boolean v0, Ldev/flexy/controlcenter/Motion;->legacy:Z

    if-eqz v0, :cond_7

    .line 246
    iget p0, p0, Ldev/flexy/controlcenter/ToggleModule;->stateT:F

    return p0

    .line 248
    :cond_7
    sget-object v0, Ldev/flexy/controlcenter/TileAnim;->STATES:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/TileAnim$St;

    .line 249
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

    .line 236
    invoke-virtual {p0}, Ldev/flexy/controlcenter/ToggleModule;->title()Ljava/lang/String;

    move-result-object p0

    .line 237
    if-nez p0, :cond_8

    .line 238
    const-string p0, ""

    .line 240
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

    .line 397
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

    .line 334
    move/from16 v0, p6

    if-nez p1, :cond_7

    move-object/from16 v2, p2

    goto :goto_8

    :cond_7
    move-object v2, p1

    .line 335
    :goto_8
    if-nez p2, :cond_c

    move-object v7, v2

    goto :goto_e

    :cond_c
    move-object/from16 v7, p2

    .line 336
    :goto_e
    if-nez v7, :cond_11

    .line 337
    return-void

    .line 339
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

    .line 343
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

    .line 344
    mul-float v1, p7, p8

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v8

    move-object v3, p0

    move-object v4, v7

    move/from16 v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    invoke-static/range {v3 .. v8}, Ldev/flexy/controlcenter/Glyphs;->drawControl(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 345
    return-void

    .line 340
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

    .line 341
    return-void
.end method

.method static down(Ldev/flexy/controlcenter/Glass$Press;)V
    .registers 3

    .line 127
    iget-boolean v0, p0, Ldev/flexy/controlcenter/Glass$Press;->bounce:Z

    if-eqz v0, :cond_11

    .line 128
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass$Press;->progress:Ldev/flexy/controlcenter/Glass$Spring;

    sget v1, Ldev/flexy/controlcenter/TileAnim;->PRESS_K:F

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Spring;->stiffness:F

    .line 129
    iget-object p0, p0, Ldev/flexy/controlcenter/Glass$Press;->progress:Ldev/flexy/controlcenter/Glass$Spring;

    const v0, 0x3ee66666    # 0.45f

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Spring;->damping:F

    .line 131
    :cond_11
    return-void
.end method

.method private static easeOut(F)F
    .registers 2

    .line 401
    invoke-static {p0}, Ldev/flexy/controlcenter/TileAnim;->clamp(F)F

    move-result p0

    .line 402
    const/high16 v0, 0x3f800000    # 1.0f

    sub-float p0, v0, p0

    mul-float/2addr p0, p0

    sub-float/2addr v0, p0

    return v0
.end method

.method static glyph(Ldev/flexy/controlcenter/ToggleModule;Ldev/flexy/controlcenter/CCView;)F
    .registers 3

    .line 254
    sget-boolean v0, Ldev/flexy/controlcenter/Motion;->legacy:Z

    if-eqz v0, :cond_7

    .line 255
    iget p0, p0, Ldev/flexy/controlcenter/ToggleModule;->stateT:F

    return p0

    .line 258
    :cond_7
    :try_start_7
    sput-object p1, Ldev/flexy/controlcenter/TileAnim;->lastView:Ldev/flexy/controlcenter/CCView;

    .line 259
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/TileAnim;->tick(Ldev/flexy/controlcenter/ToggleModule;Ldev/flexy/controlcenter/CCView;)Ldev/flexy/controlcenter/TileAnim$St;

    move-result-object p1

    iget p0, p1, Ldev/flexy/controlcenter/TileAnim$St;->glyph:F
    :try_end_f
    .catchall {:try_start_7 .. :try_end_f} :catchall_10

    return p0

    .line 260
    :catchall_10
    move-exception p1

    .line 261
    const-string v0, "tile state"

    invoke-static {v0, p1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 262
    iget p0, p0, Ldev/flexy/controlcenter/ToggleModule;->stateT:F

    return p0
.end method

.method private static lighten(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/ToggleModule;)V
    .registers 5

    .line 316
    iget-object v0, p1, Ldev/flexy/controlcenter/ToggleModule;->press:Ldev/flexy/controlcenter/Glass$Press;

    .line 317
    iget-boolean v1, v0, Ldev/flexy/controlcenter/Glass$Press;->bounce:Z

    if-nez v1, :cond_7

    .line 318
    return-void

    .line 320
    :cond_7
    sget-object v1, Ldev/flexy/controlcenter/TileAnim;->STATES:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p1}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/flexy/controlcenter/TileAnim$St;

    .line 321
    if-nez v1, :cond_14

    iget v1, p1, Ldev/flexy/controlcenter/ToggleModule;->stateT:F

    goto :goto_16

    :cond_14
    iget v1, v1, Ldev/flexy/controlcenter/TileAnim$St;->bg:F

    .line 322
    :goto_16
    iget-object v0, v0, Ldev/flexy/controlcenter/Glass$Press;->progress:Ldev/flexy/controlcenter/Glass$Spring;

    iget v0, v0, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    invoke-static {v0}, Ldev/flexy/controlcenter/TileAnim;->clamp(F)F

    move-result v0

    const v2, 0x3e4ccccd    # 0.2f

    mul-float/2addr v0, v2

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v1}, Ldev/flexy/controlcenter/TileAnim;->clamp(F)F

    move-result v1

    sub-float/2addr v2, v1

    mul-float/2addr v0, v2

    .line 323
    const v1, 0x3b449ba6    # 0.003f

    cmpg-float v1, v0, v1

    if-gez v1, :cond_32

    .line 324
    return-void

    .line 326
    :cond_32
    sget-object v1, Ldev/flexy/controlcenter/TileAnim;->DOT:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 327
    iget-object v0, p1, Ldev/flexy/controlcenter/ToggleModule;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    iget-object v1, p1, Ldev/flexy/controlcenter/ToggleModule;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    .line 328
    iget-object v1, p1, Ldev/flexy/controlcenter/ToggleModule;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    iget-object p1, p1, Ldev/flexy/controlcenter/ToggleModule;->bounds:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/RectF;->centerY()F

    move-result p1

    sget-object v2, Ldev/flexy/controlcenter/TileAnim;->DOT:Landroid/graphics/Paint;

    invoke-virtual {p0, v1, p1, v0, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 329
    return-void
.end method

.method private static now()J
    .registers 4

    .line 167
    :try_start_0
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Choreographer;->getFrameTimeNanos()J

    move-result-wide v0
    :try_end_8
    .catchall {:try_start_0 .. :try_end_8} :catchall_10

    .line 168
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-lez v2, :cond_f

    .line 169
    return-wide v0

    .line 173
    :cond_f
    goto :goto_11

    .line 171
    :catchall_10
    move-exception v0

    .line 174
    :goto_11
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    return-wide v0
.end method

.method static press(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;)V
    .registers 6

    .line 107
    :try_start_0
    iget-object v0, p1, Ldev/flexy/controlcenter/Module;->press:Ldev/flexy/controlcenter/Glass$Press;

    .line 108
    sget-boolean v1, Ldev/flexy/controlcenter/Motion;->legacy:Z

    if-nez v1, :cond_2c

    iget v1, p1, Ldev/flexy/controlcenter/Module;->w:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_2c

    iget v1, p1, Ldev/flexy/controlcenter/Module;->h:I

    if-ne v1, v2, :cond_2c

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v1

    const/4 v3, 0x0

    cmpl-float v1, v1, v3

    if-lez v1, :cond_2c

    .line 109
    iput-boolean v2, v0, Ldev/flexy/controlcenter/Glass$Press;->bounce:Z

    .line 110
    iget-object p1, p1, Ldev/flexy/controlcenter/Module;->bounds:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result p1

    const v1, 0x3e1ba5e3    # 0.152f

    mul-float/2addr p1, v1

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result p0

    div-float/2addr p1, p0

    iput p1, v0, Ldev/flexy/controlcenter/Glass$Press;->grow:F

    goto :goto_43

    .line 112
    :cond_2c
    iget-boolean p0, v0, Ldev/flexy/controlcenter/Glass$Press;->bounce:Z

    if-eqz p0, :cond_3c

    .line 114
    iget-object p0, v0, Ldev/flexy/controlcenter/Glass$Press;->progress:Ldev/flexy/controlcenter/Glass$Spring;

    const/high16 p1, 0x43960000    # 300.0f

    iput p1, p0, Ldev/flexy/controlcenter/Glass$Spring;->stiffness:F

    .line 115
    iget-object p0, v0, Ldev/flexy/controlcenter/Glass$Press;->progress:Ldev/flexy/controlcenter/Glass$Spring;

    const/high16 p1, 0x3f000000    # 0.5f

    iput p1, p0, Ldev/flexy/controlcenter/Glass$Spring;->damping:F

    .line 117
    :cond_3c
    const/4 p0, 0x0

    iput-boolean p0, v0, Ldev/flexy/controlcenter/Glass$Press;->bounce:Z

    .line 118
    const/high16 p0, 0x40a00000    # 5.0f

    iput p0, v0, Ldev/flexy/controlcenter/Glass$Press;->grow:F
    :try_end_43
    .catchall {:try_start_0 .. :try_end_43} :catchall_44

    .line 122
    :goto_43
    goto :goto_4a

    .line 120
    :catchall_44
    move-exception p0

    .line 121
    const-string p1, "tile press"

    invoke-static {p1, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 123
    :goto_4a
    return-void
.end method

.method private static pulse(F)F
    .registers 6

    .line 386
    const/4 v0, 0x0

    cmpg-float v1, p0, v0

    if-gez v1, :cond_6

    .line 387
    return v0

    .line 389
    :cond_6
    const/high16 v0, 0x3f800000    # 1.0f

    rem-float/2addr p0, v0

    sget-object v0, Ldev/flexy/controlcenter/TileAnim;->PULSE:[F

    array-length v0, v0

    int-to-float v0, v0

    mul-float/2addr p0, v0

    .line 390
    float-to-int v0, p0

    .line 391
    sget-object v1, Ldev/flexy/controlcenter/TileAnim;->PULSE:[F

    sget-object v2, Ldev/flexy/controlcenter/TileAnim;->PULSE:[F

    array-length v2, v2

    rem-int v2, v0, v2

    aget v1, v1, v2

    .line 392
    sget-object v2, Ldev/flexy/controlcenter/TileAnim;->PULSE:[F

    add-int/lit8 v3, v0, 0x1

    sget-object v4, Ldev/flexy/controlcenter/TileAnim;->PULSE:[F

    array-length v4, v4

    rem-int/2addr v3, v4

    aget v2, v2, v3

    .line 393
    sub-float/2addr v2, v1

    int-to-float v0, v0

    sub-float/2addr p0, v0

    mul-float/2addr v2, p0

    add-float/2addr v1, v2

    return v1
.end method

.method private static rotationLock(Landroid/graphics/Canvas;Ljava/lang/String;Ljava/lang/String;FFFIFFLdev/flexy/controlcenter/ToggleModule;)V
    .registers 25

    .line 354
    move-object v6, p0

    sget-object v0, Ldev/flexy/controlcenter/TileAnim;->STATES:Ljava/util/WeakHashMap;

    move-object/from16 v1, p9

    invoke-virtual {v0, v1}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/TileAnim$St;

    .line 355
    if-nez v0, :cond_10

    move/from16 v1, p8

    goto :goto_12

    :cond_10
    iget v1, v0, Ldev/flexy/controlcenter/TileAnim$St;->rot:F

    .line 356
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

    .line 357
    const v0, 0x4211f5c3    # 36.49f

    mul-float v0, v0, p5

    .line 358
    const v2, 0x42025c29    # 32.59f

    mul-float v2, v2, p5

    .line 359
    const v3, -0x4199999a    # -0.225f

    mul-float/2addr v3, v0

    add-float v8, p3, v3

    .line 360
    const v3, 0x3e0f5c28    # 0.13999999f

    mul-float/2addr v0, v3

    add-float v9, p3, v0

    .line 361
    const v0, -0x4170a3d7    # -0.28f

    mul-float/2addr v0, v2

    add-float v10, p4, v0

    .line 362
    const v0, 0x3e87ae14    # 0.265f

    mul-float/2addr v2, v0

    add-float v11, p4, v2

    .line 363
    add-float v0, v8, v9

    const/high16 v2, 0x40000000    # 2.0f

    div-float v12, v0, v2

    .line 364
    add-float v0, v10, v11

    div-float/2addr v0, v2

    .line 365
    invoke-static/range {p6 .. p7}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v5

    .line 366
    invoke-virtual {p0}, Landroid/graphics/Canvas;->save()I

    move-result v13

    .line 367
    invoke-virtual {p0, v8, v10, v9, v11}, Landroid/graphics/Canvas;->clipOutRect(FFFF)Z

    .line 368
    const/high16 v2, 0x43b40000    # 360.0f

    mul-float/2addr v1, v2

    .line 369
    const/4 v14, 0x0

    cmpl-float v3, v1, v14

    if-eqz v3, :cond_75

    cmpl-float v2, v1, v2

    if-eqz v2, :cond_75

    .line 370
    invoke-virtual {p0, v1, v12, v0}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 371
    invoke-virtual {p0, v8, v10, v9, v11}, Landroid/graphics/Canvas;->clipOutRect(FFFF)Z

    .line 373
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

    .line 374
    invoke-virtual {p0, v13}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 375
    invoke-virtual {p0}, Landroid/graphics/Canvas;->save()I

    move-result v0

    .line 376
    invoke-virtual {p0, v8, v10, v9, v11}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 377
    cmpl-float v1, v7, v14

    if-ltz v1, :cond_bb

    const v1, 0x3e99999a    # 0.3f

    cmpg-float v1, v7, v1

    if-gez v1, :cond_bb

    .line 378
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

    .line 379
    invoke-virtual {p0, v2, v2, v12, v11}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 381
    :cond_bb
    invoke-static/range {p0 .. p8}, Ldev/flexy/controlcenter/TileAnim;->crossfade(Landroid/graphics/Canvas;Ljava/lang/String;Ljava/lang/String;FFFIFF)V

    .line 382
    invoke-virtual {p0, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 383
    return-void
.end method

.method private static st(Ldev/flexy/controlcenter/Module;)Ldev/flexy/controlcenter/TileAnim$St;
    .registers 4

    .line 153
    sget-object v0, Ldev/flexy/controlcenter/TileAnim;->STATES:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/TileAnim$St;

    .line 154
    if-nez v0, :cond_33

    .line 155
    new-instance v0, Ldev/flexy/controlcenter/TileAnim$St;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ldev/flexy/controlcenter/TileAnim$St;-><init>(Ldev/flexy/controlcenter/TileAnim$1;)V

    .line 156
    invoke-virtual {p0}, Ldev/flexy/controlcenter/Module;->active()Z

    move-result v1

    iput-boolean v1, v0, Ldev/flexy/controlcenter/TileAnim$St;->on:Z

    .line 157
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

    .line 158
    const-wide/16 v1, 0x0

    iput-wide v1, v0, Ldev/flexy/controlcenter/TileAnim$St;->flipNs:J

    .line 159
    invoke-static {}, Ldev/flexy/controlcenter/TileAnim;->now()J

    move-result-wide v1

    iput-wide v1, v0, Ldev/flexy/controlcenter/TileAnim$St;->onNs:J

    .line 160
    sget-object v1, Ldev/flexy/controlcenter/TileAnim;->STATES:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0, v0}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 162
    :cond_33
    return-object v0
.end method

.method static states(Landroid/graphics/Canvas;Ljava/lang/String;Ljava/lang/String;FFFIFFLdev/flexy/controlcenter/ToggleModule;)V
    .registers 23

    .line 271
    move-object v7, p0

    move-object v8, p1

    move-object v9, p2

    move/from16 v10, p3

    move/from16 v11, p4

    move-object/from16 v0, p9

    sget-boolean v1, Ldev/flexy/controlcenter/Motion;->legacy:Z

    if-eqz v1, :cond_11

    .line 272
    invoke-static/range {p0 .. p8}, Ldev/flexy/controlcenter/ToggleModule;->drawStates(Landroid/graphics/Canvas;Ljava/lang/String;Ljava/lang/String;FFFIFF)V

    .line 273
    return-void

    .line 276
    :cond_11
    :try_start_11
    invoke-static {p0, v0}, Ldev/flexy/controlcenter/TileAnim;->lighten(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/ToggleModule;)V

    .line 277
    const-string v1, "rotation"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_28

    const-string v1, "rotation.locked"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_28

    .line 278
    invoke-static/range {p0 .. p9}, Ldev/flexy/controlcenter/TileAnim;->rotationLock(Landroid/graphics/Canvas;Ljava/lang/String;Ljava/lang/String;FFFIFFLdev/flexy/controlcenter/ToggleModule;)V

    .line 279
    return-void

    .line 281
    :cond_28
    const-string v1, "darkmode"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5c

    .line 282
    sget-object v1, Ldev/flexy/controlcenter/TileAnim;->STATES:Ljava/util/WeakHashMap;

    invoke-virtual {v1, v0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/TileAnim$St;

    .line 283
    if-nez v0, :cond_3d

    move/from16 v0, p8

    goto :goto_3f

    :cond_3d
    iget v0, v0, Ldev/flexy/controlcenter/TileAnim$St;->rot:F

    .line 284
    :goto_3f
    invoke-virtual {p0}, Landroid/graphics/Canvas;->save()I

    move-result v12

    .line 285
    const/high16 v1, 0x43340000    # 180.0f

    mul-float/2addr v0, v1

    invoke-virtual {p0, v0, v10, v11}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 286
    invoke-static/range {p6 .. p7}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v6

    move-object v1, p0

    move-object v2, p1

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    invoke-static/range {v1 .. v6}, Ldev/flexy/controlcenter/Glyphs;->drawControl(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 287
    invoke-virtual {p0, v12}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 288
    return-void

    .line 290
    :cond_5c
    invoke-static/range {p0 .. p8}, Ldev/flexy/controlcenter/TileAnim;->crossfade(Landroid/graphics/Canvas;Ljava/lang/String;Ljava/lang/String;FFFIFF)V

    .line 291
    const-string v1, "record.on"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b7

    invoke-virtual/range {p9 .. p9}, Ldev/flexy/controlcenter/ToggleModule;->active()Z

    move-result v1

    if-eqz v1, :cond_b7

    .line 292
    sget-object v1, Ldev/flexy/controlcenter/TileAnim;->STATES:Ljava/util/WeakHashMap;

    invoke-virtual {v1, v0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/TileAnim$St;

    .line 293
    if-eqz v0, :cond_b7

    iget v1, v0, Ldev/flexy/controlcenter/TileAnim$St;->bg:F

    const v2, 0x3f7fbe77    # 0.999f

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_b7

    .line 294
    invoke-static {}, Ldev/flexy/controlcenter/TileAnim;->now()J

    move-result-wide v1

    iget-wide v3, v0, Ldev/flexy/controlcenter/TileAnim$St;->onNs:J

    sub-long/2addr v1, v3

    long-to-float v0, v1

    const v1, 0x4e6e6b28    # 1.0E9f

    div-float/2addr v0, v1

    invoke-static {v0}, Ldev/flexy/controlcenter/TileAnim;->pulse(F)F

    move-result v0

    .line 295
    const v1, 0x3b03126f    # 0.002f

    cmpl-float v1, v0, v1

    if-lez v1, :cond_b0

    .line 296
    sget-object v1, Ldev/flexy/controlcenter/TileAnim;->DOT:Landroid/graphics/Paint;

    const v2, 0x3eeb851f    # 0.46f

    mul-float/2addr v0, v2

    mul-float v0, v0, p7

    const/4 v2, -0x1

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 297
    const/high16 v0, 0x40c00000    # 6.0f

    mul-float v0, v0, p5

    sget-object v1, Ldev/flexy/controlcenter/TileAnim;->DOT:Landroid/graphics/Paint;

    invoke-virtual {p0, v10, v11, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 299
    :cond_b0
    sget-object v0, Ldev/flexy/controlcenter/TileAnim;->lastView:Ldev/flexy/controlcenter/CCView;

    .line 300
    if-eqz v0, :cond_b7

    .line 301
    invoke-virtual {v0}, Ldev/flexy/controlcenter/CCView;->postInvalidateOnAnimation()V
    :try_end_b7
    .catchall {:try_start_11 .. :try_end_b7} :catchall_b8

    .line 308
    :cond_b7
    goto :goto_c1

    .line 305
    :catchall_b8
    move-exception v0

    .line 306
    const-string v1, "tile glyph"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 307
    invoke-static/range {p0 .. p8}, Ldev/flexy/controlcenter/ToggleModule;->drawStates(Landroid/graphics/Canvas;Ljava/lang/String;Ljava/lang/String;FFFIFF)V

    .line 309
    :goto_c1
    return-void
.end method

.method private static stiffness(F)F
    .registers 5

    .line 98
    const-wide v0, 0x401921fb54442d18L    # 6.283185307179586

    float-to-double v2, p0

    div-double/2addr v0, v2

    .line 99
    mul-double/2addr v0, v0

    double-to-float p0, v0

    return p0
.end method

.method static tapped(Ldev/flexy/controlcenter/ToggleModule;)V
    .registers 5

    .line 146
    :try_start_0
    invoke-static {p0}, Ldev/flexy/controlcenter/TileAnim;->st(Ldev/flexy/controlcenter/Module;)Ldev/flexy/controlcenter/TileAnim$St;

    move-result-object p0

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const-wide/32 v2, 0xf4240

    mul-long/2addr v0, v2

    iput-wide v0, p0, Ldev/flexy/controlcenter/TileAnim$St;->tapNs:J
    :try_end_e
    .catchall {:try_start_0 .. :try_end_e} :catchall_f

    .line 149
    goto :goto_15

    .line 147
    :catchall_f
    move-exception p0

    .line 148
    const-string v0, "tile tap"

    invoke-static {v0, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 150
    :goto_15
    return-void
.end method

.method private static tick(Ldev/flexy/controlcenter/ToggleModule;Ldev/flexy/controlcenter/CCView;)Ldev/flexy/controlcenter/TileAnim$St;
    .registers 21

    .line 178
    move-object/from16 v0, p0

    invoke-static/range {p0 .. p0}, Ldev/flexy/controlcenter/TileAnim;->st(Ldev/flexy/controlcenter/Module;)Ldev/flexy/controlcenter/TileAnim$St;

    move-result-object v1

    .line 179
    invoke-static {}, Ldev/flexy/controlcenter/TileAnim;->now()J

    move-result-wide v2

    .line 180
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/ToggleModule;->active()Z

    move-result v4

    .line 182
    iget-wide v5, v1, Ldev/flexy/controlcenter/TileAnim$St;->seenNs:J

    const-wide/16 v7, 0x0

    cmp-long v5, v5, v7

    if-eqz v5, :cond_23

    iget-wide v5, v1, Ldev/flexy/controlcenter/TileAnim$St;->seenNs:J

    sub-long v5, v2, v5

    const-wide/32 v9, 0x1dcd6500

    cmp-long v5, v5, v9

    if-gez v5, :cond_23

    const/4 v5, 0x1

    goto :goto_24

    :cond_23
    const/4 v5, 0x0

    .line 183
    :goto_24
    iput-wide v2, v1, Ldev/flexy/controlcenter/TileAnim$St;->seenNs:J

    .line 184
    iget-boolean v6, v1, Ldev/flexy/controlcenter/TileAnim$St;->on:Z

    if-eq v4, v6, :cond_6e

    .line 185
    iput-boolean v4, v1, Ldev/flexy/controlcenter/TileAnim$St;->on:Z

    .line 186
    if-eqz v4, :cond_30

    .line 187
    iput-wide v2, v1, Ldev/flexy/controlcenter/TileAnim$St;->onNs:J

    .line 189
    :cond_30
    if-eqz v5, :cond_6c

    .line 190
    iget v5, v1, Ldev/flexy/controlcenter/TileAnim$St;->bg:F

    iput v5, v1, Ldev/flexy/controlcenter/TileAnim$St;->bgFrom:F

    .line 191
    iget v5, v1, Ldev/flexy/controlcenter/TileAnim$St;->glyph:F

    iput v5, v1, Ldev/flexy/controlcenter/TileAnim$St;->glyphFrom:F

    .line 192
    iget v5, v1, Ldev/flexy/controlcenter/TileAnim$St;->rot:F

    iput v5, v1, Ldev/flexy/controlcenter/TileAnim$St;->rotFrom:F

    .line 193
    iput-wide v2, v1, Ldev/flexy/controlcenter/TileAnim$St;->flipNs:J

    .line 194
    iget-wide v5, v1, Ldev/flexy/controlcenter/TileAnim$St;->tapNs:J

    .line 195
    iput-wide v7, v1, Ldev/flexy/controlcenter/TileAnim$St;->tapNs:J

    .line 196
    cmp-long v9, v5, v7

    if-eqz v9, :cond_6b

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v9

    const-wide/32 v11, 0xf4240

    mul-long/2addr v9, v11

    sub-long/2addr v9, v5

    const-wide v5, 0x9502f900L

    cmp-long v5, v9, v5

    if-gez v5, :cond_6b

    iget-object v5, v0, Ldev/flexy/controlcenter/ToggleModule;->glyphOn:Ljava/lang/String;

    .line 197
    const-string v6, "record.on"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_6b

    .line 198
    invoke-static {v0, v4}, Ldev/flexy/controlcenter/TileAnim;->caption(Ldev/flexy/controlcenter/ToggleModule;Z)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/Caption;->show(Ljava/lang/String;)V

    .line 200
    :cond_6b
    goto :goto_6e

    .line 201
    :cond_6c
    iput-wide v7, v1, Ldev/flexy/controlcenter/TileAnim$St;->flipNs:J

    .line 204
    :cond_6e
    :goto_6e
    const/high16 v0, 0x3f800000    # 1.0f

    if-eqz v4, :cond_74

    move v5, v0

    goto :goto_75

    :cond_74
    const/4 v5, 0x0

    .line 205
    :goto_75
    iget-wide v9, v1, Ldev/flexy/controlcenter/TileAnim$St;->flipNs:J

    cmp-long v6, v9, v7

    if-nez v6, :cond_82

    .line 206
    iput v5, v1, Ldev/flexy/controlcenter/TileAnim$St;->rot:F

    iput v5, v1, Ldev/flexy/controlcenter/TileAnim$St;->glyph:F

    iput v5, v1, Ldev/flexy/controlcenter/TileAnim$St;->bg:F

    .line 207
    return-object v1

    .line 209
    :cond_82
    iget-wide v9, v1, Ldev/flexy/controlcenter/TileAnim$St;->flipNs:J

    sub-long/2addr v2, v9

    long-to-float v2, v2

    const v3, 0x4e6e6b28    # 1.0E9f

    div-float/2addr v2, v3

    .line 210
    const v3, 0x3d99999a    # 0.075f

    div-float v3, v2, v3

    invoke-static {v3}, Ldev/flexy/controlcenter/TileAnim;->easeOut(F)F

    move-result v3

    .line 212
    if-eqz v4, :cond_b0

    .line 213
    const v4, 0x3cf5c28f    # 0.03f

    sub-float v4, v2, v4

    const v6, 0x3e2e147b    # 0.17f

    div-float/2addr v4, v6

    invoke-static {v4}, Ldev/flexy/controlcenter/TileAnim;->clamp(F)F

    move-result v4

    .line 214
    const/high16 v6, 0x3f000000    # 0.5f

    mul-float/2addr v6, v4

    mul-float v9, v6, v4

    const/high16 v10, 0x40000000    # 2.0f

    mul-float/2addr v4, v10

    const/high16 v10, 0x40400000    # 3.0f

    sub-float/2addr v10, v4

    mul-float/2addr v9, v10

    add-float/2addr v6, v9

    .line 215
    goto :goto_bd

    .line 216
    :cond_b0
    const v4, 0x3dc28f5c    # 0.095f

    sub-float v4, v2, v4

    const v6, 0x3e19999a    # 0.15f

    div-float/2addr v4, v6

    invoke-static {v4}, Ldev/flexy/controlcenter/TileAnim;->easeOut(F)F

    move-result v6

    .line 218
    :goto_bd
    iget v4, v1, Ldev/flexy/controlcenter/TileAnim$St;->glyphFrom:F

    iget v9, v1, Ldev/flexy/controlcenter/TileAnim$St;->glyphFrom:F

    sub-float v9, v5, v9

    mul-float/2addr v9, v3

    add-float/2addr v4, v9

    iput v4, v1, Ldev/flexy/controlcenter/TileAnim$St;->glyph:F

    .line 219
    iget v3, v1, Ldev/flexy/controlcenter/TileAnim$St;->bgFrom:F

    iget v4, v1, Ldev/flexy/controlcenter/TileAnim$St;->bgFrom:F

    sub-float v4, v5, v4

    mul-float/2addr v4, v6

    add-float/2addr v3, v4

    iput v3, v1, Ldev/flexy/controlcenter/TileAnim$St;->bg:F

    .line 220
    nop

    .line 221
    const v3, 0x3fcccccd    # 1.6f

    cmpg-float v3, v2, v3

    if-gez v3, :cond_103

    .line 222
    float-to-double v9, v2

    const-wide v11, -0x3fe769e32d90c8c2L    # -6.146594322240899

    mul-double/2addr v11, v9

    invoke-static {v11, v12}, Ljava/lang/Math;->exp(D)D

    move-result-wide v11

    .line 223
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

    .line 225
    :cond_103
    iget v2, v1, Ldev/flexy/controlcenter/TileAnim$St;->rotFrom:F

    iget v4, v1, Ldev/flexy/controlcenter/TileAnim$St;->rotFrom:F

    sub-float v4, v5, v4

    mul-float/2addr v4, v0

    add-float/2addr v2, v4

    iput v2, v1, Ldev/flexy/controlcenter/TileAnim$St;->rot:F

    .line 226
    if-gez v3, :cond_113

    .line 227
    invoke-virtual/range {p1 .. p1}, Ldev/flexy/controlcenter/CCView;->postInvalidateOnAnimation()V

    goto :goto_11b

    .line 229
    :cond_113
    iput-wide v7, v1, Ldev/flexy/controlcenter/TileAnim$St;->flipNs:J

    .line 230
    iput v5, v1, Ldev/flexy/controlcenter/TileAnim$St;->rot:F

    iput v5, v1, Ldev/flexy/controlcenter/TileAnim$St;->glyph:F

    iput v5, v1, Ldev/flexy/controlcenter/TileAnim$St;->bg:F

    .line 232
    :goto_11b
    return-object v1
.end method

.method static up(Ldev/flexy/controlcenter/Glass$Press;)V
    .registers 3

    .line 135
    iget-boolean v0, p0, Ldev/flexy/controlcenter/Glass$Press;->bounce:Z

    if-eqz v0, :cond_11

    .line 136
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass$Press;->progress:Ldev/flexy/controlcenter/Glass$Spring;

    sget v1, Ldev/flexy/controlcenter/TileAnim;->RELEASE_K:F

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Spring;->stiffness:F

    .line 137
    iget-object p0, p0, Ldev/flexy/controlcenter/Glass$Press;->progress:Ldev/flexy/controlcenter/Glass$Spring;

    const v0, 0x3eb851ec    # 0.36f

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Spring;->damping:F

    .line 139
    :cond_11
    return-void
.end method
