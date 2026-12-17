.class final Ldev/flexy/controlcenter/ConnExpanded;
.super Ldev/flexy/controlcenter/Panel;
.source "ConnExpanded.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/flexy/controlcenter/ConnExpanded$Item;
    }
.end annotation


# static fields
.field static final CHEVRON_GAP:F = 7.7f

.field static final CHEVRON_UP:F = 5.0f

.field static final CLOSE_FADE:F = 0.55f

.field static final DISC:F = 40.0f

.field private static final GAP:F = 14.99f

.field static final H:F = 652.37f

.field private static final IDS:[Ljava/lang/String;

.field static final LABEL_BACK_AT:F = 0.27f

.field static final LABEL_BACK_FOR:F = 0.23f

.field private static final LANDSCAPE:[[I

.field static final MENU_ZONE:F = 96.0f

.field static final OPEN_DAMPING:F = 0.95f

.field static final OPEN_RESPONSE:F = 0.23f

.field static final PILL_STATE_DOWN:F = 13.0f

.field static final PILL_TEXT_X:F = 63.8f

.field static final PILL_TITLE_UP:F = 4.0f

.field static final PLATTER_FADE:F = 0.85f

.field private static final PORTRAIT:[[I

.field static final REST_BACK:F = 0.3f

.field static final RISE:F = 28.0f

.field static final SOURCE_BACK:F = 0.12f

.field static final STATE:F = 13.0f

.field static final TEXT_RIGHT:F = 12.0f

.field static final TILE_DISC:F = 35.0f

.field static final TILE_LOOK:Ldev/flexy/controlcenter/Glass$Look;

.field static final ROW_LOOK:Ldev/flexy/controlcenter/Glass$Look;

.field static final TILE_R:F = 29.83f

.field static final TILE_STATE_UP:F = 22.0f

.field static final TILE_TEXT_X:F = 19.4f

.field static final TILE_TITLE_UP:F = 39.4f

.field static final TITLE:F = 14.0f

.field static final TITLE_MIN:F = 12.5f

.field private static final U:F = 68.43f

.field static final UNAVAILABLE:F = 0.55f

.field static final W:F = 318.69f

.field static final WOBBLE_DAMPING:F = 0.56f

.field static final WOBBLE_KICK:F = 0.343f

.field static final WOBBLE_RESPONSE:F = 0.39f


# instance fields
.field private final area:Landroid/graphics/RectF;

.field private armed:Z

.field private cc:Ldev/flexy/controlcenter/CCView;

.field private down:Ldev/flexy/controlcenter/ConnExpanded$Item;

.field private downMenu:Z

.field private downX:F

.field private downY:F

.field private fromRest:Z

.field private handover:Ldev/flexy/controlcenter/Panel;

.field private final items:[Ldev/flexy/controlcenter/ConnExpanded$Item;

.field private k:F

.field private lastX:F

.field private lastY:F

.field private longDone:Z

.field private final longPress:Ljava/lang/Runnable;

.field private lpX:F

.field private lpY:F

.field private final menuFrom:Landroid/graphics/RectF;

.field private menuItem:Ldev/flexy/controlcenter/ConnExpanded$Item;

.field private menuOpen:Ldev/flexy/controlcenter/ConnMenu;

.field private moved:Z

.field private platter:Z

.field private platterLogged:Z

.field private touchSlop:I

.field private tracking:Z


# direct methods
.method static constructor <clinit>()V
    .registers 8

    .prologue
    const/4 v7, 0x3

    const/4 v6, 0x2

    const/4 v5, 0x1

    const/4 v4, 0x0

    const/4 v3, 0x4

    .line 144
    invoke-static {}, Ldev/flexy/controlcenter/ConnExpanded;->tileLook()Ldev/flexy/controlcenter/Glass$Look;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/ConnExpanded;->TILE_LOOK:Ldev/flexy/controlcenter/Glass$Look;

    invoke-static {}, Ldev/flexy/controlcenter/Glass$Look;->connPill()Ldev/flexy/controlcenter/Glass$Look;

    move-result-object v0

    iput-boolean v5, v0, Ldev/flexy/controlcenter/Glass$Look;->eraseExact:Z

    sput-object v0, Ldev/flexy/controlcenter/ConnExpanded;->ROW_LOOK:Ldev/flexy/controlcenter/Glass$Look;

    .line 153
    const/16 v0, 0x8

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "airplane"

    aput-object v1, v0, v4

    const-string v1, "wifi"

    aput-object v1, v0, v5

    const-string v1, "share"

    aput-object v1, v0, v6

    const-string v1, "cellular"

    aput-object v1, v0, v7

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

    sput-object v0, Ldev/flexy/controlcenter/ConnExpanded;->IDS:[Ljava/lang/String;

    .line 156
    const/16 v0, 0x8

    new-array v0, v0, [[I

    new-array v1, v3, [I

    fill-array-data v1, :array_b8

    aput-object v1, v0, v4

    new-array v1, v3, [I

    fill-array-data v1, :array_c4

    aput-object v1, v0, v5

    new-array v1, v3, [I

    fill-array-data v1, :array_d0

    aput-object v1, v0, v6

    new-array v1, v3, [I

    fill-array-data v1, :array_dc

    aput-object v1, v0, v7

    new-array v1, v3, [I

    fill-array-data v1, :array_e8

    aput-object v1, v0, v3

    const/4 v1, 0x5

    new-array v2, v3, [I

    fill-array-data v2, :array_f4

    aput-object v2, v0, v1

    const/4 v1, 0x6

    new-array v2, v3, [I

    fill-array-data v2, :array_100

    aput-object v2, v0, v1

    const/4 v1, 0x7

    new-array v2, v3, [I

    fill-array-data v2, :array_10c

    aput-object v2, v0, v1

    sput-object v0, Ldev/flexy/controlcenter/ConnExpanded;->PORTRAIT:[[I

    .line 159
    const/16 v0, 0x8

    new-array v0, v0, [[I

    new-array v1, v3, [I

    fill-array-data v1, :array_118

    aput-object v1, v0, v4

    new-array v1, v3, [I

    fill-array-data v1, :array_124

    aput-object v1, v0, v5

    new-array v1, v3, [I

    fill-array-data v1, :array_130

    aput-object v1, v0, v6

    new-array v1, v3, [I

    fill-array-data v1, :array_13c

    aput-object v1, v0, v7

    new-array v1, v3, [I

    fill-array-data v1, :array_148

    aput-object v1, v0, v3

    const/4 v1, 0x5

    new-array v2, v3, [I

    fill-array-data v2, :array_154

    aput-object v2, v0, v1

    const/4 v1, 0x6

    new-array v2, v3, [I

    fill-array-data v2, :array_160

    aput-object v2, v0, v1

    const/4 v1, 0x7

    new-array v2, v3, [I

    fill-array-data v2, :array_16c

    aput-object v2, v0, v1

    sput-object v0, Ldev/flexy/controlcenter/ConnExpanded;->LANDSCAPE:[[I

    return-void

    .line 156
    nop

    :array_b8
    .array-data 4
        0x0
        0x0
        0x4
        0x1
    .end array-data

    :array_c4
    .array-data 4
        0x0
        0x1
        0x2
        0x2
    .end array-data

    :array_d0
    .array-data 4
        0x2
        0x1
        0x2
        0x2
    .end array-data

    :array_dc
    .array-data 4
        0x0
        0x3
        0x2
        0x2
    .end array-data

    :array_e8
    .array-data 4
        0x2
        0x3
        0x2
        0x2
    .end array-data

    :array_f4
    .array-data 4
        0x0
        0x5
        0x4
        0x1
    .end array-data

    :array_100
    .array-data 4
        0x0
        0x6
        0x4
        0x1
    .end array-data

    :array_10c
    .array-data 4
        0x0
        0x7
        0x4
        0x1
    .end array-data

    .line 159
    :array_118
    .array-data 4
        0x4
        0x0
        0x4
        0x1
    .end array-data

    :array_124
    .array-data 4
        0x0
        0x0
        0x2
        0x2
    .end array-data

    :array_130
    .array-data 4
        0x2
        0x0
        0x2
        0x2
    .end array-data

    :array_13c
    .array-data 4
        0x0
        0x2
        0x2
        0x2
    .end array-data

    :array_148
    .array-data 4
        0x2
        0x2
        0x2
        0x2
    .end array-data

    :array_154
    .array-data 4
        0x4
        0x1
        0x4
        0x1
    .end array-data

    :array_160
    .array-data 4
        0x4
        0x2
        0x4
        0x1
    .end array-data

    :array_16c
    .array-data 4
        0x4
        0x3
        0x4
        0x1
    .end array-data
.end method

.method private constructor <init>()V
    .registers 5

    .prologue
    const/4 v1, 0x1

    .line 238
    invoke-direct {p0, v1}, Ldev/flexy/controlcenter/Panel;-><init>(I)V

    .line 197
    sget-object v0, Ldev/flexy/controlcenter/ConnExpanded;->IDS:[Ljava/lang/String;

    array-length v0, v0

    new-array v0, v0, [Ldev/flexy/controlcenter/ConnExpanded$Item;

    iput-object v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->items:[Ldev/flexy/controlcenter/ConnExpanded$Item;

    .line 199
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->area:Landroid/graphics/RectF;

    .line 200
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->menuFrom:Landroid/graphics/RectF;

    .line 203
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->k:F

    .line 213
    const/16 v0, 0x10

    iput v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->touchSlop:I

    .line 229
    invoke-static {p0}, Ldev/flexy/controlcenter/ConnExpanded$$Lambda$1;->lambdaFactory$(Ldev/flexy/controlcenter/ConnExpanded;)Ljava/lang/Runnable;

    move-result-object v0

    iput-object v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->longPress:Ljava/lang/Runnable;

    .line 239
    sget-object v0, Ldev/flexy/controlcenter/ConnExpanded;->TILE_LOOK:Ldev/flexy/controlcenter/Glass$Look;

    iput-object v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->look:Ldev/flexy/controlcenter/Glass$Look;

    .line 240
    iput-boolean v1, p0, Ldev/flexy/controlcenter/ConnExpanded;->continuous:Z

    .line 241
    const/4 v0, 0x0

    :goto_2e
    iget-object v1, p0, Ldev/flexy/controlcenter/ConnExpanded;->items:[Ldev/flexy/controlcenter/ConnExpanded$Item;

    array-length v1, v1

    if-ge v0, v1, :cond_43

    iget-object v1, p0, Ldev/flexy/controlcenter/ConnExpanded;->items:[Ldev/flexy/controlcenter/ConnExpanded$Item;

    new-instance v2, Ldev/flexy/controlcenter/ConnExpanded$Item;

    sget-object v3, Ldev/flexy/controlcenter/ConnExpanded;->IDS:[Ljava/lang/String;

    aget-object v3, v3, v0

    invoke-direct {v2, v3}, Ldev/flexy/controlcenter/ConnExpanded$Item;-><init>(Ljava/lang/String;)V

    aput-object v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_2e

    .line 242
    :cond_43
    return-void
.end method

.method private cancelHold()V
    .registers 3

    .prologue
    .line 665
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->cc:Ldev/flexy/controlcenter/CCView;

    if-eqz v0, :cond_b

    iget-object v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->cc:Ldev/flexy/controlcenter/CCView;

    iget-object v1, p0, Ldev/flexy/controlcenter/ConnExpanded;->longPress:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/CCView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 666
    :cond_b
    return-void
.end method

.method private drawItem(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/ConnExpanded$Item;FF)V
    .registers 24

    .prologue
    .line 484
    move-object/from16 v0, p3

    iget-boolean v1, v0, Ldev/flexy/controlcenter/ConnExpanded$Item;->hidden:Z

    if-eqz v1, :cond_10

    move-object/from16 v0, p3

    iget v1, v0, Ldev/flexy/controlcenter/ConnExpanded$Item;->back:F

    const/4 v2, 0x0

    cmpg-float v1, v1, v2

    if-gez v1, :cond_10

    .line 530
    :cond_f
    :goto_f
    return-void

    .line 485
    :cond_10
    invoke-virtual/range {p2 .. p2}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v1

    .line 486
    move-object/from16 v0, p0

    iget v2, v0, Ldev/flexy/controlcenter/ConnExpanded;->k:F

    mul-float v17, v1, v2

    .line 488
    move-object/from16 v0, p3

    iget-object v2, v0, Ldev/flexy/controlcenter/ConnExpanded$Item;->base:Landroid/graphics/RectF;

    move-object/from16 v0, p3

    iget-object v3, v0, Ldev/flexy/controlcenter/ConnExpanded$Item;->to:Landroid/graphics/RectF;

    invoke-virtual {v2, v3}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 489
    move-object/from16 v0, p3

    iget-object v2, v0, Ldev/flexy/controlcenter/ConnExpanded$Item;->base:Landroid/graphics/RectF;

    const/4 v3, 0x0

    move/from16 v0, p4

    invoke-virtual {v2, v3, v0}, Landroid/graphics/RectF;->offset(FF)V

    .line 490
    move-object/from16 v0, p3

    iget-object v2, v0, Ldev/flexy/controlcenter/ConnExpanded$Item;->press:Ldev/flexy/controlcenter/Glass$Press;

    move-object/from16 v0, p3

    iget-object v3, v0, Ldev/flexy/controlcenter/ConnExpanded$Item;->base:Landroid/graphics/RectF;

    move-object/from16 v0, p3

    iget-object v4, v0, Ldev/flexy/controlcenter/ConnExpanded$Item;->shape:Landroid/graphics/RectF;

    const/4 v5, 0x0

    invoke-virtual {v2, v3, v4, v1, v5}, Ldev/flexy/controlcenter/Glass$Press;->apply(Landroid/graphics/RectF;Landroid/graphics/RectF;F[F)V

    .line 491
    move-object/from16 v0, p3

    iget-object v4, v0, Ldev/flexy/controlcenter/ConnExpanded$Item;->shape:Landroid/graphics/RectF;

    .line 492
    move-object/from16 v0, p3

    iget-object v1, v0, Ldev/flexy/controlcenter/ConnExpanded$Item;->wobble:Ldev/flexy/controlcenter/Glass$Spring;

    iget v1, v1, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    .line 493
    const/4 v2, 0x0

    cmpl-float v2, v1, v2

    if-eqz v2, :cond_75

    .line 494
    invoke-virtual {v4}, Landroid/graphics/RectF;->width()F

    move-result v2

    const/high16 v3, 0x3f800000    # 1.0f

    add-float/2addr v3, v1

    mul-float/2addr v2, v3

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    .line 495
    invoke-virtual {v4}, Landroid/graphics/RectF;->height()F

    move-result v3

    const/high16 v5, 0x3f800000    # 1.0f

    add-float/2addr v1, v5

    mul-float/2addr v1, v3

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v1, v3

    .line 496
    invoke-virtual {v4}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    .line 497
    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v5

    .line 498
    sub-float v6, v3, v2

    sub-float v7, v5, v1

    add-float/2addr v2, v3

    add-float/2addr v1, v5

    invoke-virtual {v4, v6, v7, v2, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 502
    :cond_75
    invoke-virtual {v4}, Landroid/graphics/RectF;->height()F

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    move-object/from16 v0, p3

    iget-object v3, v0, Ldev/flexy/controlcenter/ConnExpanded$Item;->base:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    div-float v12, v1, v2

    .line 503
    invoke-virtual {v4}, Landroid/graphics/RectF;->width()F

    move-result v1

    invoke-virtual {v4}, Landroid/graphics/RectF;->height()F

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float v5, v1, v2

    .line 504
    move-object/from16 v0, p3

    iget-boolean v1, v0, Ldev/flexy/controlcenter/ConnExpanded$Item;->hidden:Z

    if-eqz v1, :cond_172

    move-object/from16 v0, p3

    iget v1, v0, Ldev/flexy/controlcenter/ConnExpanded$Item;->glassBack:F

    :goto_a3
    mul-float v7, p5, v1

    .line 505
    sget-object v3, Ldev/flexy/controlcenter/ConnExpanded;->TILE_LOOK:Ldev/flexy/controlcenter/Glass$Look;

    move-object/from16 v0, p3

    iget-boolean v1, v0, Ldev/flexy/controlcenter/ConnExpanded$Item;->tile:Z

    if-nez v1, :row_look_done

    sget-object v3, Ldev/flexy/controlcenter/ConnExpanded;->ROW_LOOK:Ldev/flexy/controlcenter/Glass$Look;

    :row_look_done

    if-eqz v1, :cond_b6

    move-object/from16 v0, p3

    iget v1, v0, Ldev/flexy/controlcenter/ConnExpanded$Item;->toR:F

    mul-float/2addr v1, v12

    invoke-static {v1, v5}, Ljava/lang/Math;->min(FF)F

    move-result v5

    :cond_b6
    const/4 v6, 0x1

    sput-boolean v6, Ldev/flexy/controlcenter/Capsule;->exact:Z

    move-object/from16 v0, p3

    iget-object v8, v0, Ldev/flexy/controlcenter/ConnExpanded$Item;->press:Ldev/flexy/controlcenter/Glass$Press;

    move-object/from16 v1, p2

    move-object/from16 v2, p1

    invoke-virtual/range {v1 .. v8}, Ldev/flexy/controlcenter/CCView;->glass(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FZFLdev/flexy/controlcenter/Glass$Press;)V

    const/4 v0, 0x0

    sput-boolean v0, Ldev/flexy/controlcenter/Capsule;->exact:Z

    .line 507
    move-object/from16 v0, p3

    iget-object v11, v0, Ldev/flexy/controlcenter/ConnExpanded$Item;->id:Ljava/lang/String;

    .line 508
    invoke-static {v11}, Ldev/flexy/controlcenter/ConnectivityModule;->available(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_176

    const/high16 v1, 0x3f800000    # 1.0f

    .line 509
    :goto_d1
    const/4 v2, 0x0

    move-object/from16 v0, p3

    iget v3, v0, Ldev/flexy/controlcenter/ConnExpanded$Item;->stateT:F

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v15

    .line 511
    move-object/from16 v0, p3

    iget-boolean v2, v0, Ldev/flexy/controlcenter/ConnExpanded$Item;->tile:Z

    if-eqz v2, :cond_17b

    iget v2, v4, Landroid/graphics/RectF;->left:F

    const/high16 v3, 0x420c0000    # 35.0f

    mul-float v3, v3, v17

    mul-float/2addr v3, v12

    add-float v7, v2, v3

    .line 512
    :goto_e9
    move-object/from16 v0, p3

    iget-boolean v2, v0, Ldev/flexy/controlcenter/ConnExpanded$Item;->tile:Z

    if-eqz v2, :cond_188

    iget v2, v4, Landroid/graphics/RectF;->top:F

    const/high16 v3, 0x420c0000    # 35.0f

    mul-float v3, v3, v17

    mul-float/2addr v3, v12

    add-float v8, v2, v3

    .line 513
    :goto_f8
    const/high16 v2, 0x42200000    # 40.0f

    mul-float v2, v2, v17

    mul-float/2addr v2, v12

    .line 514
    mul-float v16, p5, v1

    .line 515
    const v3, 0x3b03126f    # 0.002f

    cmpl-float v3, v16, v3

    if-lez v3, :cond_131

    .line 516
    const/high16 v3, 0x40000000    # 2.0f

    div-float v9, v2, v3

    const v2, 0x28ffffff

    .line 517
    invoke-static {v11}, Ldev/flexy/controlcenter/ConnectivityModule;->onColor(Ljava/lang/String;)I

    move-result v3

    .line 516
    invoke-static {v2, v3, v15}, Ldev/flexy/controlcenter/Style;->mix(IIF)I

    move-result v2

    move/from16 v0, v16

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v10

    move-object/from16 v5, p2

    move-object/from16 v6, p1

    invoke-virtual/range {v5 .. v10}, Ldev/flexy/controlcenter/CCView;->fillCircle(Landroid/graphics/Canvas;FFFI)V

    .line 518
    move-object/from16 v0, p0

    iget v2, v0, Ldev/flexy/controlcenter/ConnExpanded;->k:F

    mul-float v14, v2, v12

    move-object/from16 v9, p1

    move-object/from16 v10, p2

    move v12, v7

    move v13, v8

    invoke-static/range {v9 .. v16}, Ldev/flexy/controlcenter/ConnPageModule;->drawGlyph(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Ljava/lang/String;FFFFF)V

    .line 520
    :cond_131
    mul-float v11, p5, v1

    .line 521
    move-object/from16 v0, p3

    iget v1, v0, Ldev/flexy/controlcenter/ConnExpanded$Item;->back:F

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_14d

    move-object/from16 v0, p3

    iget v1, v0, Ldev/flexy/controlcenter/ConnExpanded$Item;->back:F

    const v2, 0x3e8a3d71    # 0.27f

    sub-float/2addr v1, v2

    const v2, 0x3e6b851f    # 0.23f

    div-float/2addr v1, v2

    invoke-static {v1}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v1

    mul-float/2addr v11, v1

    .line 522
    :cond_14d
    const v1, 0x3b03126f    # 0.002f

    cmpg-float v1, v11, v1

    if-lez v1, :cond_f

    .line 523
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v2

    .line 525
    :try_start_158
    move-object/from16 v0, p1

    invoke-virtual {v0, v4}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    move-object/from16 v5, p0

    move-object/from16 v6, p1

    move-object/from16 v7, p2

    move-object/from16 v8, p3

    move-object v9, v4

    move/from16 v10, v17

    .line 526
    invoke-direct/range {v5 .. v11}, Ldev/flexy/controlcenter/ConnExpanded;->drawLabels(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/ConnExpanded$Item;Landroid/graphics/RectF;FF)V
    :try_end_16b
    .catchall {:try_start_158 .. :try_end_16b} :catchall_18e

    .line 528
    move-object/from16 v0, p1

    invoke-virtual {v0, v2}, Landroid/graphics/Canvas;->restoreToCount(I)V

    goto/16 :goto_f

    .line 504
    :cond_172
    const/high16 v1, 0x3f800000    # 1.0f

    goto/16 :goto_a3

    .line 508
    :cond_176
    const v1, 0x3f0ccccd    # 0.55f

    goto/16 :goto_d1

    .line 511
    :cond_17b
    iget v2, v4, Landroid/graphics/RectF;->left:F

    invoke-virtual {v4}, Landroid/graphics/RectF;->height()F

    move-result v3

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v3, v5

    add-float v7, v2, v3

    goto/16 :goto_e9

    .line 512
    :cond_188
    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v8

    goto/16 :goto_f8

    .line 528
    :catchall_18e
    move-exception v1

    move-object/from16 v0, p1

    invoke-virtual {v0, v2}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 529
    throw v1
.end method

.method private drawLabels(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/ConnExpanded$Item;Landroid/graphics/RectF;FF)V
    .registers 20

    .prologue
    .line 534
    move-object/from16 v0, p3

    invoke-direct {p0, v0, p2}, Ldev/flexy/controlcenter/ConnExpanded;->fitTitle(Ldev/flexy/controlcenter/ConnExpanded$Item;Ldev/flexy/controlcenter/CCView;)V

    .line 535
    move-object/from16 v0, p3

    iget-boolean v1, v0, Ldev/flexy/controlcenter/ConnExpanded$Item;->tile:Z

    if-eqz v1, :cond_a8

    const v1, 0x419b3333    # 19.4f

    .line 536
    :goto_e
    move-object/from16 v0, p4

    iget v2, v0, Landroid/graphics/RectF;->left:F

    mul-float v3, v1, p5

    add-float v4, v2, v3

    .line 537
    move-object/from16 v0, p3

    iget-boolean v2, v0, Ldev/flexy/controlcenter/ConnExpanded$Item;->tile:Z

    if-eqz v2, :cond_ad

    move-object/from16 v0, p4

    iget v2, v0, Landroid/graphics/RectF;->bottom:F

    const v3, 0x421d999a    # 39.4f

    mul-float v3, v3, p5

    sub-float v5, v2, v3

    .line 539
    :goto_27
    move-object/from16 v0, p3

    iget-boolean v2, v0, Ldev/flexy/controlcenter/ConnExpanded$Item;->tile:Z

    if-eqz v2, :cond_b9

    move-object/from16 v0, p4

    iget v2, v0, Landroid/graphics/RectF;->bottom:F

    const/high16 v3, 0x41b00000    # 22.0f

    mul-float v3, v3, p5

    sub-float/2addr v2, v3

    move v11, v2

    .line 542
    :goto_37
    move-object/from16 v0, p3

    iget-object v2, v0, Ldev/flexy/controlcenter/ConnExpanded$Item;->to:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    const/high16 v3, 0x41400000    # 12.0f

    add-float/2addr v1, v3

    mul-float v1, v1, p5

    sub-float v9, v2, v1

    .line 543
    const/4 v1, -0x1

    move/from16 v0, p6

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v8

    .line 544
    const v1, -0x66000001

    move/from16 v0, p6

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v12

    .line 545
    move-object/from16 v0, p3

    iget-object v3, v0, Ldev/flexy/controlcenter/ConnExpanded$Item;->title:Ljava/lang/String;

    move-object/from16 v0, p3

    iget v1, v0, Ldev/flexy/controlcenter/ConnExpanded$Item;->titleSize:F

    iget v2, p0, Ldev/flexy/controlcenter/ConnExpanded;->k:F

    mul-float v6, v1, v2

    const/16 v7, 0x258

    const/4 v10, 0x1

    move-object v1, p2

    move-object v2, p1

    invoke-virtual/range {v1 .. v10}, Ldev/flexy/controlcenter/CCView;->drawText(Landroid/graphics/Canvas;Ljava/lang/CharSequence;FFFIIFZ)F

    .line 547
    move-object/from16 v0, p3

    iget-boolean v1, v0, Ldev/flexy/controlcenter/ConnExpanded$Item;->menu:Z

    if-eqz v1, :cond_76

    const v1, 0x416b3333    # 14.7f

    mul-float v1, v1, p5

    sub-float/2addr v9, v1

    .line 548
    :cond_76
    move-object/from16 v0, p3

    iget-object v1, v0, Ldev/flexy/controlcenter/ConnExpanded$Item;->id:Ljava/lang/String;

    invoke-static {v1}, Ldev/flexy/controlcenter/ConnectivityModule;->status(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/high16 v1, 0x41500000    # 13.0f

    iget v2, p0, Ldev/flexy/controlcenter/ConnExpanded;->k:F

    mul-float v6, v1, v2

    const/16 v7, 0x190

    const/4 v10, 0x1

    move-object v1, p2

    move-object v2, p1

    move v5, v11

    move v8, v12

    invoke-virtual/range {v1 .. v10}, Ldev/flexy/controlcenter/CCView;->drawText(Landroid/graphics/Canvas;Ljava/lang/CharSequence;FFFIIFZ)F

    move-result v1

    .line 550
    move-object/from16 v0, p3

    iget-boolean v2, v0, Ldev/flexy/controlcenter/ConnExpanded$Item;->menu:Z

    if-eqz v2, :cond_a7

    .line 551
    add-float/2addr v1, v4

    const v2, 0x41333333    # 11.2f

    mul-float v2, v2, p5

    add-float/2addr v1, v2

    const/high16 v2, 0x40a00000    # 5.0f

    mul-float v2, v2, p5

    sub-float v2, v11, v2

    move/from16 v0, p5

    invoke-static {p1, v1, v2, v0, v12}, Ldev/flexy/controlcenter/Glyphs;->chevronUpDown(Landroid/graphics/Canvas;FFFI)V

    .line 554
    :cond_a7
    return-void

    .line 535
    :cond_a8
    const v1, 0x427f3333    # 63.8f

    goto/16 :goto_e

    .line 538
    :cond_ad
    invoke-virtual/range {p4 .. p4}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    const/high16 v3, 0x40800000    # 4.0f

    mul-float v3, v3, p5

    sub-float v5, v2, v3

    goto/16 :goto_27

    .line 540
    :cond_b9
    invoke-virtual/range {p4 .. p4}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    const/high16 v3, 0x41500000    # 13.0f

    mul-float v3, v3, p5

    add-float/2addr v2, v3

    move v11, v2

    goto/16 :goto_37
.end method

.method private drawPlatter(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    .registers 9

    .prologue
    .line 461
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->source:Ldev/flexy/controlcenter/Module;

    .line 462
    const v1, 0x3b03126f    # 0.002f

    cmpg-float v1, p3, v1

    if-lez v1, :cond_d

    instance-of v1, v0, Ldev/flexy/controlcenter/ConnectivityModule;

    if-nez v1, :cond_e

    .line 475
    :cond_d
    :goto_d
    return-void

    .line 463
    :cond_e
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v1

    .line 465
    :try_start_12
    iget-object v2, p0, Ldev/flexy/controlcenter/ConnExpanded;->rect:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    iget-object v3, v0, Ldev/flexy/controlcenter/Module;->bounds:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    sub-float/2addr v2, v3

    iget-object v3, p0, Ldev/flexy/controlcenter/ConnExpanded;->rect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    iget-object v4, v0, Ldev/flexy/controlcenter/Module;->bounds:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    sub-float/2addr v3, v4

    invoke-virtual {p1, v2, v3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 466
    invoke-virtual {v0, p1, p2, p3}, Ldev/flexy/controlcenter/Module;->drawContent(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    :try_end_2a
    .catch Ljava/lang/Throwable; {:try_start_12 .. :try_end_2a} :catch_2e
    .catchall {:try_start_12 .. :try_end_2a} :catchall_3f

    .line 473
    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    goto :goto_d

    .line 467
    :catch_2e
    move-exception v0

    .line 468
    :try_start_2f
    iget-boolean v2, p0, Ldev/flexy/controlcenter/ConnExpanded;->platterLogged:Z

    if-nez v2, :cond_3b

    .line 469
    const/4 v2, 0x1

    iput-boolean v2, p0, Ldev/flexy/controlcenter/ConnExpanded;->platterLogged:Z

    .line 470
    const-string v2, "conn expanded platter"

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_3b
    .catchall {:try_start_2f .. :try_end_3b} :catchall_3f

    .line 473
    :cond_3b
    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    goto :goto_d

    :catchall_3f
    move-exception v0

    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 474
    throw v0
.end method

.method private fitTitle(Ldev/flexy/controlcenter/ConnExpanded$Item;Ldev/flexy/controlcenter/CCView;)V
    .registers 8

    .prologue
    .line 558
    iget-object v0, p1, Ldev/flexy/controlcenter/ConnExpanded$Item;->title:Ljava/lang/String;

    if-eqz v0, :cond_5

    .line 571
    :goto_4
    return-void

    .line 559
    :cond_5
    iget-object v0, p1, Ldev/flexy/controlcenter/ConnExpanded$Item;->id:Ljava/lang/String;

    invoke-static {v0}, Ldev/flexy/controlcenter/ConnectivityModule;->title(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 560
    if-eqz v0, :cond_4d

    :goto_d
    iput-object v0, p1, Ldev/flexy/controlcenter/ConnExpanded$Item;->title:Ljava/lang/String;

    .line 561
    invoke-virtual {p2}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v1

    .line 562
    iget-boolean v0, p1, Ldev/flexy/controlcenter/ConnExpanded$Item;->tile:Z

    if-eqz v0, :cond_50

    const v0, 0x419b3333    # 19.4f

    .line 564
    :goto_1a
    iget-object v2, p1, Ldev/flexy/controlcenter/ConnExpanded$Item;->to:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    const v3, 0x3c23d70a    # 0.01f

    iget v4, p0, Ldev/flexy/controlcenter/ConnExpanded;->k:F

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    div-float/2addr v2, v3

    const/high16 v3, 0x41400000    # 12.0f

    add-float/2addr v0, v3

    mul-float/2addr v0, v1

    sub-float v1, v2, v0

    .line 565
    const/high16 v0, 0x41600000    # 14.0f

    .line 566
    :goto_32
    const/high16 v2, 0x41480000    # 12.5f

    cmpl-float v2, v0, v2

    if-lez v2, :cond_54

    const/16 v2, 0x258

    const/4 v3, -0x1

    invoke-virtual {p2, v0, v2, v3}, Ldev/flexy/controlcenter/CCView;->text(FII)Landroid/text/TextPaint;

    move-result-object v2

    iget-object v3, p1, Ldev/flexy/controlcenter/ConnExpanded$Item;->title:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v2

    cmpl-float v2, v2, v1

    if-lez v2, :cond_54

    .line 568
    const/high16 v2, 0x3f000000    # 0.5f

    sub-float/2addr v0, v2

    goto :goto_32

    .line 560
    :cond_4d
    const-string v0, ""

    goto :goto_d

    .line 562
    :cond_50
    const v0, 0x427f3333    # 63.8f

    goto :goto_1a

    .line 570
    :cond_54
    iput v0, p1, Ldev/flexy/controlcenter/ConnExpanded$Item;->titleSize:F

    goto :goto_4
.end method

.method private inMenuZone(Ldev/flexy/controlcenter/ConnExpanded$Item;F)Z
    .registers 6

    .prologue
    .line 585
    iget-boolean v0, p1, Ldev/flexy/controlcenter/ConnExpanded$Item;->menu:Z

    if-eqz v0, :cond_1f

    iget-object v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->cc:Ldev/flexy/controlcenter/CCView;

    if-eqz v0, :cond_1f

    iget-object v0, p1, Ldev/flexy/controlcenter/ConnExpanded$Item;->shape:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    const/high16 v1, 0x42c00000    # 96.0f

    iget-object v2, p0, Ldev/flexy/controlcenter/ConnExpanded;->cc:Ldev/flexy/controlcenter/CCView;

    invoke-virtual {v2}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v2

    mul-float/2addr v1, v2

    iget v2, p0, Ldev/flexy/controlcenter/ConnExpanded;->k:F

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    cmpl-float v0, p2, v0

    if-ltz v0, :cond_1f

    const/4 v0, 0x1

    :goto_1e
    return v0

    :cond_1f
    const/4 v0, 0x0

    goto :goto_1e
.end method

.method private itemAt(FF)Ldev/flexy/controlcenter/ConnExpanded$Item;
    .registers 8

    .prologue
    .line 576
    iget-object v2, p0, Ldev/flexy/controlcenter/ConnExpanded;->items:[Ldev/flexy/controlcenter/ConnExpanded$Item;

    array-length v3, v2

    const/4 v0, 0x0

    move v1, v0

    :goto_5
    if-ge v1, v3, :cond_1a

    aget-object v0, v2, v1

    .line 577
    iget-boolean v4, v0, Ldev/flexy/controlcenter/ConnExpanded$Item;->hidden:Z

    if-eqz v4, :cond_11

    .line 576
    :cond_d
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_5

    .line 578
    :cond_11
    iget-object v4, v0, Ldev/flexy/controlcenter/ConnExpanded$Item;->shape:Landroid/graphics/RectF;

    invoke-virtual {v4, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v4

    if-eqz v4, :cond_d

    .line 580
    :goto_19
    return-object v0

    :cond_1a
    const/4 v0, 0x0

    goto :goto_19
.end method

.method static synthetic lambda$new$0(Ldev/flexy/controlcenter/ConnExpanded;)V
    .registers 3

    .prologue
    .line 231
    :try_start_0
    invoke-direct {p0}, Ldev/flexy/controlcenter/ConnExpanded;->onHold()V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3} :catch_4

    .line 235
    :goto_3
    return-void

    .line 232
    :catch_4
    move-exception v0

    .line 233
    const-string v1, "conn expanded hold"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_3
.end method

.method static synthetic lambda$openMenu$5(Ldev/flexy/controlcenter/ConnExpanded;Ldev/flexy/controlcenter/ConnMenu;Ldev/flexy/controlcenter/ConnExpanded$Item;)V
    .registers 3

    .prologue
    .line 750
    invoke-direct {p0, p1, p2}, Ldev/flexy/controlcenter/ConnExpanded;->menuGone(Ldev/flexy/controlcenter/ConnMenu;Ldev/flexy/controlcenter/ConnExpanded$Item;)V

    return-void
.end method

.method static synthetic lambda$tap$1(Z)V
    .registers 1

    .prologue
    .line 680
    invoke-static {p0}, Ldev/flexy/controlcenter/Controls;->setAirplane(Z)V

    return-void
.end method

.method static synthetic lambda$tap$2(Z)V
    .registers 1

    .prologue
    .line 685
    invoke-static {p0}, Ldev/flexy/controlcenter/Controls;->setWifi(Z)V

    return-void
.end method

.method static synthetic lambda$tap$3(Z)V
    .registers 1

    .prologue
    .line 690
    invoke-static {p0}, Ldev/flexy/controlcenter/Controls;->setBluetooth(Z)V

    return-void
.end method

.method static synthetic lambda$tap$4(Z)V
    .registers 1

    .prologue
    .line 696
    invoke-static {p0}, Ldev/flexy/controlcenter/Controls;->setMobileData(Z)V

    return-void
.end method

.method private menuGone(Ldev/flexy/controlcenter/ConnMenu;Ldev/flexy/controlcenter/ConnExpanded$Item;)V
    .registers 8

    .prologue
    const/4 v4, 0x0

    const/4 v1, 0x0

    const/4 v3, 0x0

    .line 768
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->menuOpen:Ldev/flexy/controlcenter/ConnMenu;

    if-eq v0, p1, :cond_8

    .line 782
    :cond_7
    :goto_7
    return-void

    .line 769
    :cond_8
    invoke-static {p1}, Ldev/flexy/controlcenter/TileMenu;->kicks(Ldev/flexy/controlcenter/ConnMenu;)Z

    move-result v0

    if-nez v0, :tile_kick

    iput-boolean v1, p2, Ldev/flexy/controlcenter/ConnExpanded$Item;->hidden:Z

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p2, Ldev/flexy/controlcenter/ConnExpanded$Item;->glassBack:F

    goto :goto_2e

    :tile_kick
    iget v0, p2, Ldev/flexy/controlcenter/ConnExpanded$Item;->back:F

    cmpl-float v0, v0, v3

    if-ltz v0, :cond_3c

    const/4 v0, 0x1

    .line 770
    :goto_f
    iput-boolean v1, p2, Ldev/flexy/controlcenter/ConnExpanded$Item;->hidden:Z

    .line 771
    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, p2, Ldev/flexy/controlcenter/ConnExpanded$Item;->glassBack:F

    .line 772
    if-eqz v0, :cond_3e

    .line 773
    iget-object v0, p2, Ldev/flexy/controlcenter/ConnExpanded$Item;->wobble:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v0, v3}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 774
    iget-object v0, p2, Ldev/flexy/controlcenter/ConnExpanded$Item;->wobble:Ldev/flexy/controlcenter/Glass$Spring;

    const v1, 0x3ec7ae14    # 0.39f

    const v2, 0x3f0f5c29    # 0.56f

    invoke-virtual {v0, v3, v1, v2}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 775
    iget-object v0, p2, Ldev/flexy/controlcenter/ConnExpanded$Item;->wobble:Ldev/flexy/controlcenter/Glass$Spring;

    const v1, 0x3eaf9db2    # 0.343f

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Spring;->velocity:F

    .line 779
    :goto_2e
    iput-object v4, p0, Ldev/flexy/controlcenter/ConnExpanded;->menuOpen:Ldev/flexy/controlcenter/ConnMenu;

    .line 780
    iput-object v4, p0, Ldev/flexy/controlcenter/ConnExpanded;->menuItem:Ldev/flexy/controlcenter/ConnExpanded$Item;

    .line 781
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->cc:Ldev/flexy/controlcenter/CCView;

    if-eqz v0, :cond_7

    iget-object v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->cc:Ldev/flexy/controlcenter/CCView;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    goto :goto_7

    :cond_3c
    move v0, v1

    .line 769
    goto :goto_f

    .line 777
    :cond_3e
    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p2, Ldev/flexy/controlcenter/ConnExpanded$Item;->back:F

    goto :goto_2e
.end method

.method private onHold()V
    .registers 4

    .prologue
    const/4 v2, 0x0

    .line 720
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->down:Ldev/flexy/controlcenter/ConnExpanded$Item;

    if-eqz v0, :cond_11

    iget-boolean v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->moved:Z

    if-nez v0, :cond_11

    iget-boolean v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->closing:Z

    if-nez v0, :cond_11

    iget-object v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->cc:Ldev/flexy/controlcenter/CCView;

    if-nez v0, :cond_12

    .line 734
    :cond_11
    :goto_11
    return-void

    .line 721
    :cond_12
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->longDone:Z

    .line 722
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->down:Ldev/flexy/controlcenter/ConnExpanded$Item;

    .line 723
    invoke-direct {p0}, Ldev/flexy/controlcenter/ConnExpanded;->release()V

    .line 724
    iget-object v1, p0, Ldev/flexy/controlcenter/ConnExpanded;->cc:Ldev/flexy/controlcenter/CCView;

    invoke-virtual {v1, v2}, Ldev/flexy/controlcenter/CCView;->haptic(I)V

    .line 725
    iget-object v1, p0, Ldev/flexy/controlcenter/ConnExpanded;->cc:Ldev/flexy/controlcenter/CCView;

    invoke-virtual {v1}, Ldev/flexy/controlcenter/CCView;->topPanel()Ldev/flexy/controlcenter/Panel;

    move-result-object v1

    .line 726
    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/ConnExpanded;->openMenu(Ldev/flexy/controlcenter/ConnExpanded$Item;)V

    .line 727
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->cc:Ldev/flexy/controlcenter/CCView;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/CCView;->topPanel()Ldev/flexy/controlcenter/Panel;

    move-result-object v0

    .line 728
    if-eqz v0, :cond_11

    if-eq v0, v1, :cond_11

    if-eq v0, p0, :cond_11

    .line 729
    iput-object v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->handover:Ldev/flexy/controlcenter/Panel;

    .line 730
    iput-boolean v2, p0, Ldev/flexy/controlcenter/ConnExpanded;->armed:Z

    .line 731
    iget v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->lastX:F

    iput v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->lpX:F

    .line 732
    iget v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->lastY:F

    iput v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->lpY:F

    goto :goto_11
.end method

.method static open(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;)V
    .registers 3

    .prologue
    .line 246
    new-instance v0, Ldev/flexy/controlcenter/ConnExpanded;

    invoke-direct {v0}, Ldev/flexy/controlcenter/ConnExpanded;-><init>()V

    .line 247
    iput-object p0, v0, Ldev/flexy/controlcenter/ConnExpanded;->cc:Ldev/flexy/controlcenter/CCView;

    .line 248
    invoke-virtual {v0, p0, p1}, Ldev/flexy/controlcenter/ConnExpanded;->from(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;)Ldev/flexy/controlcenter/Panel;

    .line 249
    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/CCView;->open(Ldev/flexy/controlcenter/Panel;)V

    .line 250
    return-void
.end method

.method private openMenu(Ldev/flexy/controlcenter/ConnExpanded$Item;)V
    .registers 6

    .prologue
    .line 741
    iget-object v0, p1, Ldev/flexy/controlcenter/ConnExpanded$Item;->id:Ljava/lang/String;

    invoke-static {v0}, Ldev/flexy/controlcenter/TileMenu;->forPart(Ljava/lang/String;)Ldev/flexy/controlcenter/ConnMenu;

    move-result-object v1

    .line 742
    if-eqz v1, :cond_c

    iget-object v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->cc:Ldev/flexy/controlcenter/CCView;

    if-nez v0, :cond_d

    .line 761
    :cond_c
    :goto_c
    return-void

    .line 743
    :cond_d
    iget-object v2, p0, Ldev/flexy/controlcenter/ConnExpanded;->menuFrom:Landroid/graphics/RectF;

    iget-object v0, p1, Ldev/flexy/controlcenter/ConnExpanded$Item;->shape:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_76

    iget-object v0, p1, Ldev/flexy/controlcenter/ConnExpanded$Item;->to:Landroid/graphics/RectF;

    :goto_19
    invoke-virtual {v2, v0}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 744
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->menuFrom:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    iget-object v2, p0, Ldev/flexy/controlcenter/ConnExpanded;->menuFrom:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v0, v2

    .line 745
    iget-boolean v2, p1, Ldev/flexy/controlcenter/ConnExpanded$Item;->tile:Z

    if-eqz v2, :cond_43

    const v2, 0x41eea3d7    # 29.83f

    iget-object v3, p0, Ldev/flexy/controlcenter/ConnExpanded;->cc:Ldev/flexy/controlcenter/CCView;

    invoke-virtual {v3}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v3

    mul-float/2addr v2, v3

    iget v3, p0, Ldev/flexy/controlcenter/ConnExpanded;->k:F

    mul-float/2addr v2, v3

    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 747
    :cond_43
    invoke-direct {p0}, Ldev/flexy/controlcenter/ConnExpanded;->unhide()V

    .line 750
    invoke-static {p0, v1, p1}, Ldev/flexy/controlcenter/ConnExpanded$$Lambda$6;->lambdaFactory$(Ldev/flexy/controlcenter/ConnExpanded;Ldev/flexy/controlcenter/ConnMenu;Ldev/flexy/controlcenter/ConnExpanded$Item;)Ljava/lang/Runnable;

    move-result-object v2

    invoke-virtual {v1, v2}, Ldev/flexy/controlcenter/ConnMenu;->onGone(Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu;

    .line 751
    iput-object v1, p0, Ldev/flexy/controlcenter/ConnExpanded;->menuOpen:Ldev/flexy/controlcenter/ConnMenu;

    .line 752
    iput-object p1, p0, Ldev/flexy/controlcenter/ConnExpanded;->menuItem:Ldev/flexy/controlcenter/ConnExpanded$Item;

    .line 753
    const/4 v2, 0x1

    iput-boolean v2, p1, Ldev/flexy/controlcenter/ConnExpanded$Item;->hidden:Z

    .line 754
    const/high16 v2, -0x40800000    # -1.0f

    iput v2, p1, Ldev/flexy/controlcenter/ConnExpanded$Item;->back:F

    .line 755
    const/4 v2, 0x0

    iput v2, p1, Ldev/flexy/controlcenter/ConnExpanded$Item;->glassBack:F

    iget-object v2, p1, Ldev/flexy/controlcenter/ConnExpanded$Item;->base:Landroid/graphics/RectF;

    iget v3, p0, Ldev/flexy/controlcenter/ConnExpanded;->k:F

    invoke-static {v1, v2, v3}, Ldev/flexy/controlcenter/TileMenu;->home(Ldev/flexy/controlcenter/ConnMenu;Landroid/graphics/RectF;F)V

    .line 756
    iget-object v2, p0, Ldev/flexy/controlcenter/ConnExpanded;->menuFrom:Landroid/graphics/RectF;

    invoke-virtual {v1, v2, v0}, Ldev/flexy/controlcenter/ConnMenu;->from(Landroid/graphics/RectF;F)Ldev/flexy/controlcenter/ConnMenu;

    move-result-object v0

    iget-object v2, p0, Ldev/flexy/controlcenter/ConnExpanded;->cc:Ldev/flexy/controlcenter/CCView;

    invoke-virtual {v0, v2}, Ldev/flexy/controlcenter/ConnMenu;->show(Ldev/flexy/controlcenter/CCView;)Ldev/flexy/controlcenter/ConnMenu;

    .line 757
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->cc:Ldev/flexy/controlcenter/CCView;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/CCView;->topPanel()Ldev/flexy/controlcenter/Panel;

    move-result-object v0

    if-eq v0, v1, :cond_c

    iget-object v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->menuOpen:Ldev/flexy/controlcenter/ConnMenu;

    if-ne v0, v1, :cond_c

    .line 759
    invoke-direct {p0}, Ldev/flexy/controlcenter/ConnExpanded;->unhide()V

    goto :goto_c

    .line 743
    :cond_76
    iget-object v0, p1, Ldev/flexy/controlcenter/ConnExpanded$Item;->shape:Landroid/graphics/RectF;

    goto :goto_19
.end method

.method private release()V
    .registers 2

    .prologue
    .line 669
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->down:Ldev/flexy/controlcenter/ConnExpanded$Item;

    if-eqz v0, :cond_b

    iget-object v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->down:Ldev/flexy/controlcenter/ConnExpanded$Item;

    iget-object v0, v0, Ldev/flexy/controlcenter/ConnExpanded$Item;->press:Ldev/flexy/controlcenter/Glass$Press;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/Glass$Press;->up()V

    .line 670
    :cond_b
    const/4 v0, 0x0

    iput-object v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->down:Ldev/flexy/controlcenter/ConnExpanded$Item;

    .line 671
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->downMenu:Z

    .line 672
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->cc:Ldev/flexy/controlcenter/CCView;

    if-eqz v0, :cond_1a

    iget-object v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->cc:Ldev/flexy/controlcenter/CCView;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    .line 673
    :cond_1a
    return-void
.end method

.method private slide(F)F
    .registers 7

    .prologue
    .line 358
    const/high16 v0, 0x41e00000    # 28.0f

    mul-float/2addr v0, p1

    .line 359
    iget-boolean v1, p0, Ldev/flexy/controlcenter/ConnExpanded;->platter:Z

    if-eqz v1, :cond_27

    .line 360
    iget-object v1, p0, Ldev/flexy/controlcenter/ConnExpanded;->from:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    iget-object v2, p0, Ldev/flexy/controlcenter/ConnExpanded;->to:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    sub-float/2addr v1, v2

    .line 361
    const/high16 v2, 0x42600000    # 56.0f

    mul-float/2addr v2, p1

    .line 362
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const/high16 v4, 0x41000000    # 8.0f

    mul-float/2addr v4, p1

    cmpl-float v3, v3, v4

    if-ltz v3, :cond_27

    neg-float v0, v2

    invoke-static {v2, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 364
    :cond_27
    return v0
.end method

.method private tap(Ldev/flexy/controlcenter/ConnExpanded$Item;)V
    .registers 7

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 676
    iget-object v3, p1, Ldev/flexy/controlcenter/ConnExpanded$Item;->id:Ljava/lang/String;

    .line 677
    const/4 v2, -0x1

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v4

    sparse-switch v4, :sswitch_data_c0

    :cond_c
    :goto_c
    packed-switch v2, :pswitch_data_e2

    .line 716
    :cond_f
    :goto_f
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->refreshAll()V

    .line 717
    return-void

    .line 677
    :sswitch_13
    const-string v4, "airplane"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_c

    move v2, v1

    goto :goto_c

    :sswitch_1d
    const-string v4, "wifi"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_c

    move v2, v0

    goto :goto_c

    :sswitch_27
    const-string v4, "bluetooth"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_c

    const/4 v2, 0x2

    goto :goto_c

    :sswitch_31
    const-string v4, "cellular"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_c

    const/4 v2, 0x3

    goto :goto_c

    :sswitch_3b
    const-string v4, "share"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_c

    const/4 v2, 0x4

    goto :goto_c

    :sswitch_45
    const-string v4, "hotspot"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_c

    const/4 v2, 0x5

    goto :goto_c

    :sswitch_4f
    const-string v4, "vpn"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_c

    const/4 v2, 0x6

    goto :goto_c

    :sswitch_59
    const-string v4, "nfc"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_c

    const/4 v2, 0x7

    goto :goto_c

    .line 679
    :pswitch_63
    sget-object v2, Ldev/flexy/controlcenter/Controls;->now:Ldev/flexy/controlcenter/Controls$State;

    iget-boolean v2, v2, Ldev/flexy/controlcenter/Controls$State;->airplane:Z

    if-nez v2, :cond_71

    .line 680
    :goto_69
    invoke-static {v0}, Ldev/flexy/controlcenter/ConnExpanded$$Lambda$2;->lambdaFactory$(Z)Ljava/lang/Runnable;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/Launch;->secured(Ljava/lang/Runnable;)V

    goto :goto_f

    :cond_71
    move v0, v1

    .line 679
    goto :goto_69

    .line 684
    :pswitch_73
    sget-object v2, Ldev/flexy/controlcenter/Controls;->now:Ldev/flexy/controlcenter/Controls$State;

    iget-boolean v2, v2, Ldev/flexy/controlcenter/Controls$State;->wifi:Z

    if-nez v2, :cond_81

    .line 685
    :goto_79
    invoke-static {v0}, Ldev/flexy/controlcenter/ConnExpanded$$Lambda$3;->lambdaFactory$(Z)Ljava/lang/Runnable;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/Launch;->secured(Ljava/lang/Runnable;)V

    goto :goto_f

    :cond_81
    move v0, v1

    .line 684
    goto :goto_79

    .line 689
    :pswitch_83
    sget-object v2, Ldev/flexy/controlcenter/Controls;->now:Ldev/flexy/controlcenter/Controls$State;

    iget-boolean v2, v2, Ldev/flexy/controlcenter/Controls$State;->bluetooth:Z

    if-nez v2, :cond_92

    .line 690
    :goto_89
    invoke-static {v0}, Ldev/flexy/controlcenter/ConnExpanded$$Lambda$4;->lambdaFactory$(Z)Ljava/lang/Runnable;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/Launch;->secured(Ljava/lang/Runnable;)V

    goto/16 :goto_f

    :cond_92
    move v0, v1

    .line 689
    goto :goto_89

    .line 694
    :pswitch_94
    invoke-static {v3}, Ldev/flexy/controlcenter/ConnectivityModule;->available(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_f

    .line 695
    sget-object v2, Ldev/flexy/controlcenter/Controls;->now:Ldev/flexy/controlcenter/Controls$State;

    iget-boolean v2, v2, Ldev/flexy/controlcenter/Controls$State;->data:Z

    if-nez v2, :cond_a9

    .line 696
    :goto_a0
    invoke-static {v0}, Ldev/flexy/controlcenter/ConnExpanded$$Lambda$5;->lambdaFactory$(Z)Ljava/lang/Runnable;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/Launch;->secured(Ljava/lang/Runnable;)V

    goto/16 :goto_f

    :cond_a9
    move v0, v1

    .line 695
    goto :goto_a0

    .line 702
    :pswitch_ab
    invoke-static {}, Ldev/flexy/controlcenter/ConnState;->toggleQuickShare()V

    goto/16 :goto_f

    .line 705
    :pswitch_b0
    invoke-static {}, Ldev/flexy/controlcenter/ConnState;->toggleHotspot()V

    goto/16 :goto_f

    .line 708
    :pswitch_b5
    invoke-static {}, Ldev/flexy/controlcenter/ConnState;->toggleVpn()V

    goto/16 :goto_f

    .line 711
    :pswitch_ba
    invoke-static {}, Ldev/flexy/controlcenter/ConnState;->toggleNfc()V

    goto/16 :goto_f

    .line 677
    nop

    :sswitch_data_c0
    .sparse-switch
        -0x36a22696 -> :sswitch_31
        -0x285a60ae -> :sswitch_13
        0x1a9ab -> :sswitch_59
        0x1c8f4 -> :sswitch_4f
        0x37af15 -> :sswitch_1d
        0x6854fdf -> :sswitch_3b
        0x418a9ecf -> :sswitch_45
        0x755ac2ae -> :sswitch_27
    .end sparse-switch

    :pswitch_data_e2
    .packed-switch 0x0
        :pswitch_63
        :pswitch_73
        :pswitch_83
        :pswitch_94
        :pswitch_ab
        :pswitch_b0
        :pswitch_b5
        :pswitch_ba
    .end packed-switch
.end method

.method private static tileLook()Ldev/flexy/controlcenter/Glass$Look;
    .registers 2

    .prologue
    .line 147
    invoke-static {}, Ldev/flexy/controlcenter/Glass$Look;->conn()Ldev/flexy/controlcenter/Glass$Look;

    move-result-object v0

    .line 148
    const/4 v1, 0x1

    iput-boolean v1, v0, Ldev/flexy/controlcenter/Glass$Look;->eraseExact:Z

    .line 149
    return-object v0
.end method

.method private unhide()V
    .registers 4

    .prologue
    const/4 v2, 0x0

    .line 786
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->menuItem:Ldev/flexy/controlcenter/ConnExpanded$Item;

    .line 787
    if-eqz v0, :cond_10

    .line 788
    const/4 v1, 0x0

    iput-boolean v1, v0, Ldev/flexy/controlcenter/ConnExpanded$Item;->hidden:Z

    .line 789
    const/high16 v1, -0x40800000    # -1.0f

    iput v1, v0, Ldev/flexy/controlcenter/ConnExpanded$Item;->back:F

    .line 790
    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, v0, Ldev/flexy/controlcenter/ConnExpanded$Item;->glassBack:F

    .line 792
    :cond_10
    iput-object v2, p0, Ldev/flexy/controlcenter/ConnExpanded;->menuOpen:Ldev/flexy/controlcenter/ConnMenu;

    .line 793
    iput-object v2, p0, Ldev/flexy/controlcenter/ConnExpanded;->menuItem:Ldev/flexy/controlcenter/ConnExpanded$Item;

    .line 794
    return-void
.end method


# virtual methods
.method draw(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    .registers 16

    .prologue
    const/high16 v11, 0x3f800000    # 1.0f

    .line 424
    iput-object p2, p0, Ldev/flexy/controlcenter/ConnExpanded;->cc:Ldev/flexy/controlcenter/CCView;

    .line 425
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    iget v10, v0, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    .line 426
    invoke-static {v10}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v2

    .line 430
    iget-boolean v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->closing:Z

    if-nez v0, :cond_72

    .line 434
    const v0, 0x3f59999a    # 0.85f

    div-float v0, v10, v0

    invoke-static {v0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v0

    sub-float v0, v11, v0

    move v8, v0

    move v1, v0

    move v9, v2

    .line 444
    :goto_1e
    iget-boolean v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->platter:Z

    if-eqz v0, :cond_4e

    .line 447
    iget-object v2, p0, Ldev/flexy/controlcenter/ConnExpanded;->look:Ldev/flexy/controlcenter/Glass$Look;

    iget-object v3, p0, Ldev/flexy/controlcenter/ConnExpanded;->rect:Landroid/graphics/RectF;

    iget v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->radius:F

    iget-object v4, p0, Ldev/flexy/controlcenter/ConnExpanded;->rect:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->width()F

    move-result v4

    iget-object v5, p0, Ldev/flexy/controlcenter/ConnExpanded;->rect:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    invoke-static {v0, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    iget-boolean v5, p0, Ldev/flexy/controlcenter/ConnExpanded;->continuous:Z

    mul-float v6, p3, v1

    const/4 v7, 0x0

    move-object v0, p2

    move-object v1, p1

    invoke-virtual/range {v0 .. v7}, Ldev/flexy/controlcenter/CCView;->glass(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FZFLdev/flexy/controlcenter/Glass$Press;)V

    .line 449
    mul-float v0, p3, v8

    invoke-direct {p0, p1, p2, v0}, Ldev/flexy/controlcenter/ConnExpanded;->drawPlatter(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V

    .line 451
    :cond_4e
    sub-float v0, v11, v10

    invoke-virtual {p2}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v1

    iget v2, p0, Ldev/flexy/controlcenter/ConnExpanded;->k:F

    mul-float/2addr v1, v2

    invoke-direct {p0, v1}, Ldev/flexy/controlcenter/ConnExpanded;->slide(F)F

    move-result v1

    mul-float v4, v0, v1

    .line 452
    mul-float v5, p3, v9

    .line 453
    iget-object v7, p0, Ldev/flexy/controlcenter/ConnExpanded;->items:[Ldev/flexy/controlcenter/ConnExpanded$Item;

    array-length v8, v7

    const/4 v0, 0x0

    move v6, v0

    :goto_64
    if-ge v6, v8, :cond_95

    aget-object v3, v7, v6

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    invoke-direct/range {v0 .. v5}, Ldev/flexy/controlcenter/ConnExpanded;->drawItem(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/ConnExpanded$Item;FF)V

    add-int/lit8 v0, v6, 0x1

    move v6, v0

    goto :goto_64

    .line 440
    :cond_72
    const v0, 0x3f0ccccd    # 0.55f

    sub-float v0, v10, v0

    const v1, 0x3ee66666    # 0.45f

    div-float/2addr v0, v1

    invoke-static {v0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v2

    .line 441
    const v0, 0x3df5c28f    # 0.12f

    div-float v0, v10, v0

    invoke-static {v0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v1

    .line 442
    sub-float v0, v11, v10

    const/high16 v3, 0x3f000000    # 0.5f

    div-float/2addr v0, v3

    invoke-static {v0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v0

    mul-float/2addr v0, v1

    move v8, v0

    move v9, v2

    goto :goto_1e

    .line 454
    :cond_95
    return-void
.end method

.method drawContent(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    .registers 4

    .prologue
    .line 480
    return-void
.end method

.method layout(Ldev/flexy/controlcenter/CCView;)V
    .registers 19

    .prologue
    .line 281
    move-object/from16 v0, p1

    move-object/from16 v1, p0

    iput-object v0, v1, Ldev/flexy/controlcenter/ConnExpanded;->cc:Ldev/flexy/controlcenter/CCView;

    .line 283
    :try_start_6
    invoke-virtual/range {p1 .. p1}, Ldev/flexy/controlcenter/CCView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v2

    move-object/from16 v0, p0

    iput v2, v0, Ldev/flexy/controlcenter/ConnExpanded;->touchSlop:I
    :try_end_16
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_16} :catch_196

    .line 286
    :goto_16
    invoke-virtual/range {p1 .. p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v4

    .line 287
    invoke-virtual/range {p1 .. p1}, Ldev/flexy/controlcenter/CCView;->landscape()Z

    move-result v6

    .line 290
    if-eqz v6, :cond_d1

    .line 292
    invoke-virtual/range {p1 .. p1}, Ldev/flexy/controlcenter/CCView;->gridScale()F

    move-result v2

    .line 293
    const/4 v3, 0x0

    cmpl-float v3, v2, v3

    if-lez v3, :cond_cd

    const/high16 v3, 0x3f800000    # 1.0f

    cmpg-float v3, v2, v3

    if-gtz v3, :cond_cd

    :goto_2f
    move-object/from16 v0, p0

    iput v2, v0, Ldev/flexy/controlcenter/ConnExpanded;->k:F

    .line 294
    invoke-virtual/range {p1 .. p1}, Ldev/flexy/controlcenter/CCView;->gridLeft()F

    move-result v3

    .line 295
    invoke-virtual/range {p1 .. p1}, Ldev/flexy/controlcenter/CCView;->gridRestTop()F

    move-result v2

    .line 311
    :cond_3b
    :goto_3b
    move-object/from16 v0, p0

    iget v5, v0, Ldev/flexy/controlcenter/ConnExpanded;->k:F

    mul-float v7, v4, v5

    .line 312
    const v4, 0x4288dc29    # 68.43f

    mul-float v8, v4, v7

    .line 313
    const v4, 0x416fd70a    # 14.99f

    mul-float v9, v4, v7

    .line 314
    if-eqz v6, :cond_142

    const/16 v4, 0x8

    move v5, v4

    .line 315
    :goto_50
    if-eqz v6, :cond_146

    const/4 v4, 0x4

    .line 316
    :goto_53
    move-object/from16 v0, p0

    iget-object v10, v0, Ldev/flexy/controlcenter/ConnExpanded;->to:Landroid/graphics/RectF;

    int-to-float v11, v5

    mul-float/2addr v11, v8

    add-float/2addr v11, v3

    add-int/lit8 v5, v5, -0x1

    int-to-float v5, v5

    mul-float/2addr v5, v9

    add-float/2addr v5, v11

    int-to-float v11, v4

    mul-float/2addr v11, v8

    add-float/2addr v11, v2

    add-int/lit8 v4, v4, -0x1

    int-to-float v4, v4

    mul-float/2addr v4, v9

    add-float/2addr v4, v11

    invoke-virtual {v10, v3, v2, v5, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 317
    const v4, 0x41eea3d7    # 29.83f

    mul-float/2addr v4, v7

    move-object/from16 v0, p0

    iput v4, v0, Ldev/flexy/controlcenter/ConnExpanded;->toRadius:F

    .line 318
    if-eqz v6, :cond_14a

    sget-object v4, Ldev/flexy/controlcenter/ConnExpanded;->LANDSCAPE:[[I

    .line 319
    :goto_75
    const/4 v5, 0x0

    :goto_76
    move-object/from16 v0, p0

    iget-object v6, v0, Ldev/flexy/controlcenter/ConnExpanded;->items:[Ldev/flexy/controlcenter/ConnExpanded$Item;

    array-length v6, v6

    if-ge v5, v6, :cond_159

    .line 320
    move-object/from16 v0, p0

    iget-object v6, v0, Ldev/flexy/controlcenter/ConnExpanded;->items:[Ldev/flexy/controlcenter/ConnExpanded$Item;

    aget-object v10, v6, v5

    .line 321
    aget-object v6, v4, v5

    .line 322
    const/4 v11, 0x0

    aget v11, v6, v11

    int-to-float v11, v11

    add-float v12, v8, v9

    mul-float/2addr v11, v12

    add-float/2addr v11, v3

    .line 323
    const/4 v12, 0x1

    aget v12, v6, v12

    int-to-float v12, v12

    add-float v13, v8, v9

    mul-float/2addr v12, v13

    add-float/2addr v12, v2

    .line 324
    iget-object v13, v10, Ldev/flexy/controlcenter/ConnExpanded$Item;->to:Landroid/graphics/RectF;

    const/4 v14, 0x2

    aget v14, v6, v14

    int-to-float v14, v14

    mul-float/2addr v14, v8

    add-float/2addr v14, v11

    const/4 v15, 0x2

    aget v15, v6, v15

    add-int/lit8 v15, v15, -0x1

    int-to-float v15, v15

    mul-float/2addr v15, v9

    add-float/2addr v14, v15

    const/4 v15, 0x3

    aget v15, v6, v15

    int-to-float v15, v15

    mul-float/2addr v15, v8

    add-float/2addr v15, v12

    const/16 v16, 0x3

    aget v6, v6, v16

    add-int/lit8 v6, v6, -0x1

    int-to-float v6, v6

    mul-float/2addr v6, v9

    add-float/2addr v6, v15

    invoke-virtual {v13, v11, v12, v14, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 325
    iget-boolean v6, v10, Ldev/flexy/controlcenter/ConnExpanded$Item;->tile:Z

    if-eqz v6, :cond_14e

    const v6, 0x41eea3d7    # 29.83f

    mul-float/2addr v6, v7

    :goto_be
    iput v6, v10, Ldev/flexy/controlcenter/ConnExpanded$Item;->toR:F

    .line 326
    const/4 v6, 0x0

    iput-object v6, v10, Ldev/flexy/controlcenter/ConnExpanded$Item;->title:Ljava/lang/String;

    .line 328
    iget-object v6, v10, Ldev/flexy/controlcenter/ConnExpanded$Item;->shape:Landroid/graphics/RectF;

    iget-object v10, v10, Ldev/flexy/controlcenter/ConnExpanded$Item;->to:Landroid/graphics/RectF;

    invoke-virtual {v6, v10}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 319
    add-int/lit8 v5, v5, 0x1

    goto :goto_76

    .line 293
    :cond_cd
    const/high16 v2, 0x3f800000    # 1.0f

    goto/16 :goto_2f

    .line 299
    :cond_d1
    const/high16 v2, 0x3f800000    # 1.0f

    move-object/from16 v0, p0

    iput v2, v0, Ldev/flexy/controlcenter/ConnExpanded;->k:F

    .line 300
    invoke-virtual/range {p1 .. p1}, Ldev/flexy/controlcenter/CCView;->gridLeft()F

    move-result v3

    .line 301
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/ConnExpanded;->area:Landroid/graphics/RectF;

    move-object/from16 v0, p1

    invoke-virtual {v0, v2}, Ldev/flexy/controlcenter/CCView;->contentArea(Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object v5

    .line 302
    iget v2, v5, Landroid/graphics/RectF;->top:F

    invoke-virtual/range {p1 .. p1}, Ldev/flexy/controlcenter/CCView;->gridRestTop()F

    move-result v7

    const/high16 v8, 0x41e00000    # 28.0f

    mul-float/2addr v8, v4

    sub-float/2addr v7, v8

    invoke-static {v2, v7}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 303
    const v7, 0x442317ae    # 652.37f

    mul-float/2addr v7, v4

    .line 304
    add-float v8, v2, v7

    iget v9, v5, Landroid/graphics/RectF;->bottom:F

    cmpl-float v8, v8, v9

    if-gtz v8, :cond_place_scaled

    sub-float v9, v9, v7

    move-object/from16 v10, p1

    move-object/from16 v0, p0

    iget-object v11, v0, Ldev/flexy/controlcenter/ConnExpanded;->from:Landroid/graphics/RectF;

    invoke-static {v10, v11, v2, v9}, Ldev/flexy/controlcenter/PanelPlace;->top(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;FF)F

    move-result v2

    goto/16 :cond_3b

    :cond_place_scaled
    .line 305
    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v3

    div-float/2addr v3, v7

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 306
    const/4 v3, 0x0

    cmpl-float v3, v2, v3

    if-lez v3, :cond_13f

    :goto_10f
    move-object/from16 v0, p0

    iput v2, v0, Ldev/flexy/controlcenter/ConnExpanded;->k:F

    .line 307
    iget v2, v5, Landroid/graphics/RectF;->top:F

    iget v3, v5, Landroid/graphics/RectF;->bottom:F

    move-object/from16 v0, p0

    iget v5, v0, Ldev/flexy/controlcenter/ConnExpanded;->k:F

    mul-float/2addr v5, v7

    sub-float/2addr v3, v5

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 308
    invoke-virtual/range {p1 .. p1}, Ldev/flexy/controlcenter/CCView;->screenWidth()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v3, v5

    move-object/from16 v0, p1

    invoke-virtual {v0, v3}, Ldev/flexy/controlcenter/CCView;->sx(F)F

    move-result v3

    const v5, 0x439f5852    # 318.69f

    mul-float/2addr v5, v4

    move-object/from16 v0, p0

    iget v7, v0, Ldev/flexy/controlcenter/ConnExpanded;->k:F

    mul-float/2addr v5, v7

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v5, v7

    sub-float/2addr v3, v5

    goto/16 :goto_3b

    .line 306
    :cond_13f
    const/high16 v2, 0x3f800000    # 1.0f

    goto :goto_10f

    .line 314
    :cond_142
    const/4 v4, 0x4

    move v5, v4

    goto/16 :goto_50

    .line 315
    :cond_146
    const/16 v4, 0x8

    goto/16 :goto_53

    .line 318
    :cond_14a
    sget-object v4, Ldev/flexy/controlcenter/ConnExpanded;->PORTRAIT:[[I

    goto/16 :goto_75

    .line 325
    :cond_14e
    iget-object v6, v10, Ldev/flexy/controlcenter/ConnExpanded$Item;->to:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->height()F

    move-result v6

    const/high16 v11, 0x40000000    # 2.0f

    div-float/2addr v6, v11

    goto/16 :goto_be

    .line 330
    :cond_159
    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/ConnExpanded;->source:Ldev/flexy/controlcenter/Module;

    .line 333
    instance-of v2, v3, Ldev/flexy/controlcenter/ConnectivityModule;

    if-eqz v2, :cond_194

    move-object v2, v3

    check-cast v2, Ldev/flexy/controlcenter/ConnectivityModule;

    invoke-virtual {v2}, Ldev/flexy/controlcenter/ConnectivityModule;->list()Z

    move-result v2

    if-nez v2, :cond_194

    iget-boolean v2, v3, Ldev/flexy/controlcenter/Module;->offGrid:Z

    if-nez v2, :cond_194

    iget-object v2, v3, Ldev/flexy/controlcenter/Module;->bounds:Landroid/graphics/RectF;

    .line 334
    invoke-virtual {v2}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_194

    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/ConnExpanded;->from:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_194

    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/ConnExpanded;->from:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    cmpl-float v2, v2, v3

    if-lez v2, :cond_194

    const/4 v2, 0x1

    :goto_18f
    move-object/from16 v0, p0

    iput-boolean v2, v0, Ldev/flexy/controlcenter/ConnExpanded;->platter:Z

    .line 335
    return-void

    .line 334
    :cond_194
    const/4 v2, 0x0

    goto :goto_18f

    .line 284
    :catch_196
    move-exception v2

    goto/16 :goto_16
.end method

.method onClosed(Ldev/flexy/controlcenter/CCView;)V
    .registers 8

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x0

    .line 798
    invoke-direct {p0}, Ldev/flexy/controlcenter/ConnExpanded;->cancelHold()V

    .line 799
    iput-object v2, p0, Ldev/flexy/controlcenter/ConnExpanded;->handover:Ldev/flexy/controlcenter/Panel;

    .line 800
    iput-boolean v1, p0, Ldev/flexy/controlcenter/ConnExpanded;->tracking:Z

    .line 801
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->down:Ldev/flexy/controlcenter/ConnExpanded$Item;

    if-eqz v0, :cond_14

    iget-object v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->down:Ldev/flexy/controlcenter/ConnExpanded$Item;

    iget-object v0, v0, Ldev/flexy/controlcenter/ConnExpanded$Item;->press:Ldev/flexy/controlcenter/Glass$Press;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/Glass$Press;->up()V

    .line 802
    :cond_14
    iput-object v2, p0, Ldev/flexy/controlcenter/ConnExpanded;->down:Ldev/flexy/controlcenter/ConnExpanded$Item;

    .line 803
    invoke-direct {p0}, Ldev/flexy/controlcenter/ConnExpanded;->unhide()V

    .line 804
    iget-object v2, p0, Ldev/flexy/controlcenter/ConnExpanded;->items:[Ldev/flexy/controlcenter/ConnExpanded$Item;

    array-length v3, v2

    move v0, v1

    :goto_1d
    if-ge v0, v3, :cond_34

    aget-object v4, v2, v0

    .line 805
    iput-boolean v1, v4, Ldev/flexy/controlcenter/ConnExpanded$Item;->hidden:Z

    .line 806
    const/high16 v5, -0x40800000    # -1.0f

    iput v5, v4, Ldev/flexy/controlcenter/ConnExpanded$Item;->back:F

    .line 807
    const/high16 v5, 0x3f800000    # 1.0f

    iput v5, v4, Ldev/flexy/controlcenter/ConnExpanded$Item;->glassBack:F

    .line 808
    iget-object v4, v4, Ldev/flexy/controlcenter/ConnExpanded$Item;->wobble:Ldev/flexy/controlcenter/Glass$Spring;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 804
    add-int/lit8 v0, v0, 0x1

    goto :goto_1d

    .line 810
    :cond_34
    return-void
.end method

.method onOrientationChanged(Ldev/flexy/controlcenter/CCView;)V
    .registers 4

    .prologue
    const/4 v1, 0x0

    .line 344
    iput-object p1, p0, Ldev/flexy/controlcenter/ConnExpanded;->cc:Ldev/flexy/controlcenter/CCView;

    .line 345
    invoke-direct {p0}, Ldev/flexy/controlcenter/ConnExpanded;->cancelHold()V

    .line 346
    const/4 v0, 0x0

    iput-object v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->handover:Ldev/flexy/controlcenter/Panel;

    .line 347
    iput-boolean v1, p0, Ldev/flexy/controlcenter/ConnExpanded;->armed:Z

    .line 348
    iput-boolean v1, p0, Ldev/flexy/controlcenter/ConnExpanded;->tracking:Z

    .line 349
    invoke-direct {p0}, Ldev/flexy/controlcenter/ConnExpanded;->release()V

    .line 350
    return-void
.end method

.method onTouch(Ldev/flexy/controlcenter/CCView;Landroid/view/MotionEvent;FF)V
    .registers 11

    .prologue
    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 590
    iput-object p1, p0, Ldev/flexy/controlcenter/ConnExpanded;->cc:Ldev/flexy/controlcenter/CCView;

    .line 591
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v3

    packed-switch v3, :pswitch_data_12e

    .line 662
    :cond_c
    :goto_c
    return-void

    .line 593
    :pswitch_d
    invoke-direct {p0}, Ldev/flexy/controlcenter/ConnExpanded;->cancelHold()V

    .line 594
    iput-object v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->handover:Ldev/flexy/controlcenter/Panel;

    .line 595
    iput-boolean v2, p0, Ldev/flexy/controlcenter/ConnExpanded;->armed:Z

    .line 596
    iput-boolean v1, p0, Ldev/flexy/controlcenter/ConnExpanded;->tracking:Z

    .line 597
    iput-boolean v2, p0, Ldev/flexy/controlcenter/ConnExpanded;->moved:Z

    .line 598
    iput-boolean v2, p0, Ldev/flexy/controlcenter/ConnExpanded;->longDone:Z

    .line 599
    iput p3, p0, Ldev/flexy/controlcenter/ConnExpanded;->downX:F

    .line 600
    iput p4, p0, Ldev/flexy/controlcenter/ConnExpanded;->downY:F

    .line 601
    iput p3, p0, Ldev/flexy/controlcenter/ConnExpanded;->lastX:F

    .line 602
    iput p4, p0, Ldev/flexy/controlcenter/ConnExpanded;->lastY:F

    .line 603
    iget-boolean v3, p0, Ldev/flexy/controlcenter/ConnExpanded;->closing:Z

    if-eqz v3, :cond_4d

    :goto_26
    iput-object v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->down:Ldev/flexy/controlcenter/ConnExpanded$Item;

    .line 604
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->down:Ldev/flexy/controlcenter/ConnExpanded$Item;

    if-eqz v0, :cond_52

    iget-object v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->down:Ldev/flexy/controlcenter/ConnExpanded$Item;

    invoke-direct {p0, v0, p4}, Ldev/flexy/controlcenter/ConnExpanded;->inMenuZone(Ldev/flexy/controlcenter/ConnExpanded$Item;F)Z

    move-result v0

    if-eqz v0, :cond_52

    move v0, v1

    :goto_35
    iput-boolean v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->downMenu:Z

    .line 605
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->down:Ldev/flexy/controlcenter/ConnExpanded$Item;

    if-eqz v0, :cond_49

    .line 606
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->down:Ldev/flexy/controlcenter/ConnExpanded$Item;

    iget-object v0, v0, Ldev/flexy/controlcenter/ConnExpanded$Item;->press:Ldev/flexy/controlcenter/Glass$Press;

    invoke-virtual {v0, p3, p4}, Ldev/flexy/controlcenter/Glass$Press;->down(FF)V

    .line 607
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->longPress:Ljava/lang/Runnable;

    const-wide/16 v2, 0x15e

    invoke-virtual {p1, v0, v2, v3}, Ldev/flexy/controlcenter/CCView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 609
    :cond_49
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    goto :goto_c

    .line 603
    :cond_4d
    invoke-direct {p0, p3, p4}, Ldev/flexy/controlcenter/ConnExpanded;->itemAt(FF)Ldev/flexy/controlcenter/ConnExpanded$Item;

    move-result-object v0

    goto :goto_26

    :cond_52
    move v0, v2

    .line 604
    goto :goto_35

    .line 612
    :pswitch_54
    iput p3, p0, Ldev/flexy/controlcenter/ConnExpanded;->lastX:F

    .line 613
    iput p4, p0, Ldev/flexy/controlcenter/ConnExpanded;->lastY:F

    .line 614
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->handover:Ldev/flexy/controlcenter/Panel;

    if-eqz v0, :cond_83

    .line 615
    iget-boolean v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->armed:Z

    if-nez v0, :cond_77

    .line 616
    iget v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->lpX:F

    sub-float v0, p3, v0

    float-to-double v2, v0

    iget v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->lpY:F

    sub-float v0, p4, v0

    float-to-double v4, v0

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v2

    iget v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->touchSlop:I

    int-to-double v4, v0

    cmpg-double v0, v2, v4

    if-lez v0, :cond_c

    .line 617
    iput-boolean v1, p0, Ldev/flexy/controlcenter/ConnExpanded;->armed:Z

    .line 619
    :cond_77
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->handover:Ldev/flexy/controlcenter/Panel;

    iget-boolean v0, v0, Ldev/flexy/controlcenter/Panel;->closing:Z

    if-nez v0, :cond_c

    iget-object v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->handover:Ldev/flexy/controlcenter/Panel;

    invoke-virtual {v0, p1, p2, p3, p4}, Ldev/flexy/controlcenter/Panel;->onTouch(Ldev/flexy/controlcenter/CCView;Landroid/view/MotionEvent;FF)V

    goto :goto_c

    .line 622
    :cond_83
    iget-boolean v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->tracking:Z

    if-eqz v0, :cond_c

    .line 623
    iget-boolean v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->moved:Z

    if-nez v0, :cond_aa

    iget v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->downX:F

    sub-float v0, p3, v0

    float-to-double v2, v0

    iget v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->downY:F

    sub-float v0, p4, v0

    float-to-double v4, v0

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v2

    iget v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->touchSlop:I

    int-to-double v4, v0

    cmpl-double v0, v2, v4

    if-lez v0, :cond_aa

    .line 624
    iput-boolean v1, p0, Ldev/flexy/controlcenter/ConnExpanded;->moved:Z

    .line 625
    invoke-direct {p0}, Ldev/flexy/controlcenter/ConnExpanded;->cancelHold()V

    .line 626
    invoke-direct {p0}, Ldev/flexy/controlcenter/ConnExpanded;->release()V

    goto/16 :goto_c

    .line 627
    :cond_aa
    iget-boolean v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->moved:Z

    if-nez v0, :cond_c

    iget-object v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->down:Ldev/flexy/controlcenter/ConnExpanded$Item;

    if-eqz v0, :cond_c

    .line 628
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->down:Ldev/flexy/controlcenter/ConnExpanded$Item;

    iget-object v0, v0, Ldev/flexy/controlcenter/ConnExpanded$Item;->press:Ldev/flexy/controlcenter/Glass$Press;

    invoke-virtual {v0, p3, p4}, Ldev/flexy/controlcenter/Glass$Press;->move(FF)V

    .line 629
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    goto/16 :goto_c

    .line 633
    :pswitch_be
    invoke-direct {p0}, Ldev/flexy/controlcenter/ConnExpanded;->cancelHold()V

    .line 634
    iget-object v1, p0, Ldev/flexy/controlcenter/ConnExpanded;->handover:Ldev/flexy/controlcenter/Panel;

    if-eqz v1, :cond_df

    .line 635
    iget-boolean v1, p0, Ldev/flexy/controlcenter/ConnExpanded;->armed:Z

    if-eqz v1, :cond_d4

    iget-object v1, p0, Ldev/flexy/controlcenter/ConnExpanded;->handover:Ldev/flexy/controlcenter/Panel;

    iget-boolean v1, v1, Ldev/flexy/controlcenter/Panel;->closing:Z

    if-nez v1, :cond_d4

    iget-object v1, p0, Ldev/flexy/controlcenter/ConnExpanded;->handover:Ldev/flexy/controlcenter/Panel;

    invoke-virtual {v1, p1, p2, p3, p4}, Ldev/flexy/controlcenter/Panel;->onTouch(Ldev/flexy/controlcenter/CCView;Landroid/view/MotionEvent;FF)V

    .line 636
    :cond_d4
    iput-object v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->handover:Ldev/flexy/controlcenter/Panel;

    .line 637
    iput-boolean v2, p0, Ldev/flexy/controlcenter/ConnExpanded;->armed:Z

    .line 646
    :cond_d8
    :goto_d8
    invoke-direct {p0}, Ldev/flexy/controlcenter/ConnExpanded;->release()V

    .line 647
    iput-boolean v2, p0, Ldev/flexy/controlcenter/ConnExpanded;->tracking:Z

    goto/16 :goto_c

    .line 638
    :cond_df
    iget-boolean v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->tracking:Z

    if-eqz v0, :cond_d8

    iget-object v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->down:Ldev/flexy/controlcenter/ConnExpanded$Item;

    if-eqz v0, :cond_d8

    iget-boolean v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->moved:Z

    if-nez v0, :cond_d8

    iget-boolean v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->longDone:Z

    if-nez v0, :cond_d8

    iget-boolean v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->closing:Z

    if-nez v0, :cond_d8

    .line 639
    invoke-direct {p0, p3, p4}, Ldev/flexy/controlcenter/ConnExpanded;->itemAt(FF)Ldev/flexy/controlcenter/ConnExpanded$Item;

    move-result-object v0

    iget-object v1, p0, Ldev/flexy/controlcenter/ConnExpanded;->down:Ldev/flexy/controlcenter/ConnExpanded$Item;

    if-ne v0, v1, :cond_d8

    .line 640
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->down:Ldev/flexy/controlcenter/ConnExpanded$Item;

    .line 641
    iget-boolean v1, p0, Ldev/flexy/controlcenter/ConnExpanded;->downMenu:Z

    .line 642
    invoke-direct {p0}, Ldev/flexy/controlcenter/ConnExpanded;->release()V

    .line 643
    if-eqz v1, :cond_108

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/ConnExpanded;->openMenu(Ldev/flexy/controlcenter/ConnExpanded$Item;)V

    goto :goto_d8

    .line 644
    :cond_108
    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/ConnExpanded;->tap(Ldev/flexy/controlcenter/ConnExpanded$Item;)V

    goto :goto_d8

    .line 650
    :pswitch_10c
    invoke-direct {p0}, Ldev/flexy/controlcenter/ConnExpanded;->cancelHold()V

    .line 651
    iget-object v1, p0, Ldev/flexy/controlcenter/ConnExpanded;->handover:Ldev/flexy/controlcenter/Panel;

    if-eqz v1, :cond_122

    iget-boolean v1, p0, Ldev/flexy/controlcenter/ConnExpanded;->armed:Z

    if-eqz v1, :cond_122

    iget-object v1, p0, Ldev/flexy/controlcenter/ConnExpanded;->handover:Ldev/flexy/controlcenter/Panel;

    iget-boolean v1, v1, Ldev/flexy/controlcenter/Panel;->closing:Z

    if-nez v1, :cond_122

    .line 652
    iget-object v1, p0, Ldev/flexy/controlcenter/ConnExpanded;->handover:Ldev/flexy/controlcenter/Panel;

    invoke-virtual {v1, p1, p2, p3, p4}, Ldev/flexy/controlcenter/Panel;->onTouch(Ldev/flexy/controlcenter/CCView;Landroid/view/MotionEvent;FF)V

    .line 654
    :cond_122
    iput-object v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->handover:Ldev/flexy/controlcenter/Panel;

    .line 655
    iput-boolean v2, p0, Ldev/flexy/controlcenter/ConnExpanded;->armed:Z

    .line 656
    invoke-direct {p0}, Ldev/flexy/controlcenter/ConnExpanded;->release()V

    .line 657
    iput-boolean v2, p0, Ldev/flexy/controlcenter/ConnExpanded;->tracking:Z

    goto/16 :goto_c

    .line 591
    nop

    :pswitch_data_12e
    .packed-switch 0x0
        :pswitch_d
        :pswitch_be
        :pswitch_54
        :pswitch_10c
    .end packed-switch
.end method

.method openDamping()F
    .registers 2

    .prologue
    .line 261
    const v0, 0x3f733333    # 0.95f

    return v0
.end method

.method openResponse()F
    .registers 2

    .prologue
    .line 256
    const v0, 0x3e6b851f    # 0.23f

    return v0
.end method

.method restGone()F
    .registers 3

    .prologue
    .line 267
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    iget v0, v0, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    .line 268
    iget-boolean v1, p0, Ldev/flexy/controlcenter/ConnExpanded;->closing:Z

    if-eqz v1, :cond_15

    const v1, 0x3e99999a    # 0.3f

    sub-float/2addr v0, v1

    const v1, 0x3f333333    # 0.7f

    div-float/2addr v0, v1

    invoke-static {v0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v0

    :goto_14
    return v0

    .line 269
    :cond_15
    const v1, 0x3f59999a    # 0.85f

    div-float/2addr v0, v1

    invoke-static {v0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v0

    goto :goto_14
.end method

.method sourceReturn()F
    .registers 2

    .prologue
    .line 274
    const v0, 0x3df5c28f    # 0.12f

    return v0
.end method

.method step(Ldev/flexy/controlcenter/CCView;F)Z
    .registers 14

    .prologue
    .line 371
    iput-object p1, p0, Ldev/flexy/controlcenter/ConnExpanded;->cc:Ldev/flexy/controlcenter/CCView;

    .line 372
    iget-boolean v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->closing:Z

    if-eqz v0, :cond_3c

    iget-boolean v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->fromRest:Z

    if-nez v0, :cond_3c

    .line 375
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->fromRest:Z

    .line 376
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->source:Ldev/flexy/controlcenter/Module;

    .line 377
    iget-boolean v1, p0, Ldev/flexy/controlcenter/ConnExpanded;->platter:Z

    if-eqz v1, :cond_3c

    if-eqz v0, :cond_3c

    iget-boolean v1, v0, Ldev/flexy/controlcenter/Module;->offGrid:Z

    if-nez v1, :cond_3c

    iget-object v1, v0, Ldev/flexy/controlcenter/Module;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3c

    .line 378
    iget-object v1, p0, Ldev/flexy/controlcenter/ConnExpanded;->from:Landroid/graphics/RectF;

    iget-object v2, v0, Ldev/flexy/controlcenter/Module;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v1, v2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 379
    iget-object v1, p0, Ldev/flexy/controlcenter/ConnExpanded;->from:Landroid/graphics/RectF;

    const/4 v2, 0x0

    iget v3, v0, Ldev/flexy/controlcenter/Module;->page:I

    invoke-virtual {p1, v3}, Ldev/flexy/controlcenter/CCView;->pageOffset(I)F

    move-result v3

    invoke-virtual {v1, v2, v3}, Landroid/graphics/RectF;->offset(FF)V

    .line 380
    iget-object v1, p0, Ldev/flexy/controlcenter/ConnExpanded;->from:Landroid/graphics/RectF;

    invoke-virtual {v0, p1, v1}, Ldev/flexy/controlcenter/Module;->radius(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;)F

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->fromRadius:F

    .line 383
    :cond_3c
    invoke-super {p0, p1, p2}, Ldev/flexy/controlcenter/Panel;->step(Ldev/flexy/controlcenter/CCView;F)Z

    move-result v1

    .line 384
    const/4 v0, 0x0

    const v2, 0x3dcccccd    # 0.1f

    invoke-static {p2, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 385
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v6

    .line 386
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnExpanded;->menuOpen:Ldev/flexy/controlcenter/ConnMenu;

    .line 387
    iget-object v2, p0, Ldev/flexy/controlcenter/ConnExpanded;->menuItem:Ldev/flexy/controlcenter/ConnExpanded$Item;

    .line 388
    if-eqz v0, :cond_7b

    if-eqz v2, :cond_7b

    .line 389
    iget-boolean v3, v0, Ldev/flexy/controlcenter/ConnMenu;->closing:Z

    if-eqz v3, :cond_c0

    invoke-static {v0}, Ldev/flexy/controlcenter/TileMenu;->handBack(Ldev/flexy/controlcenter/ConnMenu;)Z

    move-result v3

    if-eqz v3, :cond_c0

    .line 390
    iget v3, v2, Ldev/flexy/controlcenter/ConnExpanded$Item;->back:F

    const/4 v5, 0x0

    cmpg-float v3, v3, v5

    if-gez v3, :cond_66

    invoke-static {}, Ldev/flexy/controlcenter/TileMenu;->backStart()F

    move-result v3

    iput v3, v2, Ldev/flexy/controlcenter/ConnExpanded$Item;->back:F

    .line 393
    :cond_66
    invoke-static {v0}, Ldev/flexy/controlcenter/TileMenu;->tileGlass(Ldev/flexy/controlcenter/ConnMenu;)F

    move-result v0

    iput v0, v2, Ldev/flexy/controlcenter/ConnExpanded$Item;->glassBack:F

    .line 399
    :cond_7b
    :goto_7b
    iget-object v5, p0, Ldev/flexy/controlcenter/ConnExpanded;->items:[Ldev/flexy/controlcenter/ConnExpanded$Item;

    array-length v8, v5

    const/4 v0, 0x0

    move v2, v0

    move v3, v1

    :goto_81
    if-ge v2, v8, :cond_f8

    aget-object v9, v5, v2

    .line 400
    iget-object v0, v9, Ldev/flexy/controlcenter/ConnExpanded$Item;->press:Ldev/flexy/controlcenter/Glass$Press;

    invoke-virtual {v0, v6, v7}, Ldev/flexy/controlcenter/Glass$Press;->step(J)Z

    move-result v0

    or-int/2addr v0, v3

    .line 401
    iget-object v1, v9, Ldev/flexy/controlcenter/ConnExpanded$Item;->wobble:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v1, v4}, Ldev/flexy/controlcenter/Glass$Spring;->step(F)Z

    move-result v1

    or-int/2addr v0, v1

    .line 402
    iget v1, v9, Ldev/flexy/controlcenter/ConnExpanded$Item;->back:F

    const/4 v3, 0x0

    cmpl-float v1, v1, v3

    if-ltz v1, :cond_a8

    .line 403
    iget v1, v9, Ldev/flexy/controlcenter/ConnExpanded$Item;->back:F

    add-float/2addr v1, v4

    iput v1, v9, Ldev/flexy/controlcenter/ConnExpanded$Item;->back:F

    .line 404
    iget v1, v9, Ldev/flexy/controlcenter/ConnExpanded$Item;->back:F

    const/high16 v3, 0x3f000000    # 0.5f

    cmpg-float v1, v1, v3

    if-gez v1, :cond_c8

    const/4 v0, 0x1

    .line 407
    :cond_a8
    :goto_a8
    iget-object v1, v9, Ldev/flexy/controlcenter/ConnExpanded$Item;->id:Ljava/lang/String;

    invoke-static {v1}, Ldev/flexy/controlcenter/ConnectivityModule;->on(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_d1

    const/high16 v1, 0x3f800000    # 1.0f

    .line 408
    :goto_b2
    iget v3, v9, Ldev/flexy/controlcenter/ConnExpanded$Item;->stateT:F

    const/4 v10, 0x0

    cmpg-float v3, v3, v10

    if-gez v3, :cond_d3

    .line 409
    iput v1, v9, Ldev/flexy/controlcenter/ConnExpanded$Item;->stateT:F

    .line 399
    :cond_bb
    :goto_bb
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    move v3, v0

    goto :goto_81

    .line 395
    :cond_c0
    const/high16 v0, -0x40800000    # -1.0f

    iput v0, v2, Ldev/flexy/controlcenter/ConnExpanded$Item;->back:F

    .line 396
    const/4 v0, 0x0

    iput v0, v2, Ldev/flexy/controlcenter/ConnExpanded$Item;->glassBack:F

    goto :goto_7b

    .line 405
    :cond_c8
    iget-boolean v1, v9, Ldev/flexy/controlcenter/ConnExpanded$Item;->hidden:Z

    if-nez v1, :cond_a8

    const/high16 v1, -0x40800000    # -1.0f

    iput v1, v9, Ldev/flexy/controlcenter/ConnExpanded$Item;->back:F

    goto :goto_a8

    .line 407
    :cond_d1
    const/4 v1, 0x0

    goto :goto_b2

    .line 410
    :cond_d3
    iget v3, v9, Ldev/flexy/controlcenter/ConnExpanded$Item;->stateT:F

    cmpl-float v3, v3, v1

    if-eqz v3, :cond_bb

    .line 411
    const v0, 0x3e3851ec    # 0.18f

    div-float v0, p2, v0

    .line 412
    iget v3, v9, Ldev/flexy/controlcenter/ConnExpanded$Item;->stateT:F

    cmpg-float v3, v3, v1

    if-gez v3, :cond_ef

    iget v3, v9, Ldev/flexy/controlcenter/ConnExpanded$Item;->stateT:F

    add-float/2addr v0, v3

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 413
    :goto_eb
    iput v0, v9, Ldev/flexy/controlcenter/ConnExpanded$Item;->stateT:F

    .line 414
    const/4 v0, 0x1

    goto :goto_bb

    .line 413
    :cond_ef
    iget v3, v9, Ldev/flexy/controlcenter/ConnExpanded$Item;->stateT:F

    sub-float v0, v3, v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    goto :goto_eb

    .line 417
    :cond_f8
    return v3
.end method
