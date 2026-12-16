.class final Ldev/flexy/controlcenter/StatusBattery;
.super Ljava/lang/Object;
.source "StatusBattery.java"


# static fields
.field private static final BOLT:[F

.field private static final BOLT_PATH:Landroid/graphics/Path;

.field private static final CLEAR:Landroid/graphics/Paint;

.field private static final CUT:F = 0.072f

.field private static final EMPTY:I = -0x7f000001

.field private static final EMPTY_CHARGING:I = 0x4dffffff

.field private static final FILL:Landroid/graphics/Paint;

.field private static final GREEN:I = -0xcb38a7

.field private static final LAYER:Landroid/graphics/RectF;

.field private static final NUB:Landroid/graphics/RectF;

.field private static final NUB_GAP:F = 0.0714f

.field private static final NUB_HALF_H:F = 0.173f

.field private static final NUB_W:F = 0.143f

.field private static final R:F = 0.321f

.field private static final RED:I = -0xc4d0

.field private static final YELLOW:I = -0x3400

.field private static boltFor:F


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 33
    const/16 v0, 0xc

    new-array v0, v0, [F

    fill-array-data v0, :array_4c

    sput-object v0, Ldev/flexy/controlcenter/StatusBattery;->BOLT:[F

    .line 42
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Ldev/flexy/controlcenter/StatusBattery;->FILL:Landroid/graphics/Paint;

    .line 43
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Ldev/flexy/controlcenter/StatusBattery;->CLEAR:Landroid/graphics/Paint;

    .line 44
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/StatusBattery;->BOLT_PATH:Landroid/graphics/Path;

    .line 45
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/StatusBattery;->NUB:Landroid/graphics/RectF;

    .line 46
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/StatusBattery;->LAYER:Landroid/graphics/RectF;

    .line 47
    const/high16 v0, -0x40800000    # -1.0f

    sput v0, Ldev/flexy/controlcenter/StatusBattery;->boltFor:F

    .line 50
    sget-object v0, Ldev/flexy/controlcenter/StatusBattery;->CLEAR:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/PorterDuffXfermode;

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 51
    sget-object v0, Ldev/flexy/controlcenter/StatusBattery;->CLEAR:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL_AND_STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 52
    sget-object v0, Ldev/flexy/controlcenter/StatusBattery;->CLEAR:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 53
    return-void

    :array_4c
    .array-data 4
        0x3e374bc7    # 0.179f
        -0x40fe353f    # -0.507f
        0x3dbe76c9    # 0.093f
        -0x42666666    # -0.075f
        0x3eb6c8b4    # 0.357f
        -0x42666666    # -0.075f
        -0x41df3b64    # -0.157f
        0x3f01cac1    # 0.507f
        -0x42b33333    # -0.05f
        0x3d99999a    # 0.075f
        -0x414ccccd    # -0.35f
        0x3d99999a    # 0.075f
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    return-void
.end method

.method private static bolt(FFF)Landroid/graphics/Path;
    .registers 7

    .line 106
    sget v0, Ldev/flexy/controlcenter/StatusBattery;->boltFor:F

    cmpl-float v0, p2, v0

    if-eqz v0, :cond_1c

    .line 107
    sput p2, Ldev/flexy/controlcenter/StatusBattery;->boltFor:F

    .line 108
    sget-object v0, Ldev/flexy/controlcenter/StatusBattery;->CLEAR:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/CornerPathEffect;

    const v2, 0x3cf5c28f    # 0.03f

    mul-float/2addr v2, p2

    invoke-direct {v1, v2}, Landroid/graphics/CornerPathEffect;-><init>(F)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 109
    sget-object v0, Ldev/flexy/controlcenter/StatusBattery;->FILL:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 111
    :cond_1c
    sget-object v0, Ldev/flexy/controlcenter/StatusBattery;->BOLT_PATH:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->rewind()V

    .line 112
    const/4 v0, 0x0

    :goto_22
    sget-object v1, Ldev/flexy/controlcenter/StatusBattery;->BOLT:[F

    array-length v1, v1

    if-ge v0, v1, :cond_45

    .line 113
    sget-object v1, Ldev/flexy/controlcenter/StatusBattery;->BOLT:[F

    aget v1, v1, v0

    mul-float/2addr v1, p2

    add-float/2addr v1, p0

    .line 114
    sget-object v2, Ldev/flexy/controlcenter/StatusBattery;->BOLT:[F

    add-int/lit8 v3, v0, 0x1

    aget v2, v2, v3

    mul-float/2addr v2, p2

    add-float/2addr v2, p1

    .line 115
    if-nez v0, :cond_3d

    .line 116
    sget-object v3, Ldev/flexy/controlcenter/StatusBattery;->BOLT_PATH:Landroid/graphics/Path;

    invoke-virtual {v3, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_42

    .line 118
    :cond_3d
    sget-object v3, Ldev/flexy/controlcenter/StatusBattery;->BOLT_PATH:Landroid/graphics/Path;

    invoke-virtual {v3, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 112
    :goto_42
    add-int/lit8 v0, v0, 0x2

    goto :goto_22

    .line 121
    :cond_45
    sget-object p0, Ldev/flexy/controlcenter/StatusBattery;->BOLT_PATH:Landroid/graphics/Path;

    invoke-virtual {p0}, Landroid/graphics/Path;->close()V

    .line 122
    sget-object p0, Ldev/flexy/controlcenter/StatusBattery;->BOLT_PATH:Landroid/graphics/Path;

    return-object p0
.end method

.method static draw(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;Ldev/flexy/controlcenter/Controls$State;F)V
    .registers 21

    .line 59
    move-object/from16 v6, p0

    move-object/from16 v7, p2

    move-object/from16 v0, p3

    move/from16 v8, p4

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->height()F

    move-result v9

    .line 60
    iget v1, v0, Ldev/flexy/controlcenter/Controls$State;->battery:I

    const/16 v2, 0x64

    if-gez v1, :cond_14

    move v1, v2

    goto :goto_16

    :cond_14
    iget v1, v0, Ldev/flexy/controlcenter/Controls$State;->battery:I

    :goto_16
    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/4 v2, 0x0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 61
    iget-boolean v10, v0, Ldev/flexy/controlcenter/Controls$State;->charging:Z

    .line 62
    const/4 v11, -0x1

    if-eqz v10, :cond_28

    const v0, -0xcb38a7

    goto :goto_38

    :cond_28
    iget-boolean v0, v0, Ldev/flexy/controlcenter/Controls$State;->powerSave:Z

    if-eqz v0, :cond_2f

    const/16 v0, -0x3400

    goto :goto_38

    :cond_2f
    const/16 v0, 0x14

    if-gt v1, v0, :cond_37

    const v0, -0xc4d0

    goto :goto_38

    :cond_37
    move v0, v11

    .line 63
    :goto_38
    if-eqz v10, :cond_3e

    const v2, 0x4dffffff    # 5.3687088E8f

    goto :goto_41

    :cond_3e
    const v2, -0x7f000001

    .line 64
    :goto_41
    const v3, 0x3ea45a1d    # 0.321f

    mul-float/2addr v3, v9

    .line 65
    iget v4, v7, Landroid/graphics/RectF;->left:F

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->width()F

    move-result v5

    int-to-float v1, v1

    mul-float/2addr v5, v1

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr v5, v1

    add-float/2addr v4, v5

    .line 66
    iget v1, v7, Landroid/graphics/RectF;->right:F

    const v5, 0x3d923a2a    # 0.0714f

    mul-float/2addr v5, v9

    add-float/2addr v1, v5

    .line 67
    const v5, 0x3e126e98    # 0.143f

    mul-float/2addr v5, v9

    .line 68
    const v12, 0x3e3126e9    # 0.173f

    mul-float/2addr v12, v9

    .line 69
    sget-object v13, Ldev/flexy/controlcenter/StatusBattery;->NUB:Landroid/graphics/RectF;

    sub-float v14, v1, v5

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->centerY()F

    move-result v15

    sub-float/2addr v15, v12

    add-float/2addr v1, v5

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->centerY()F

    move-result v5

    add-float/2addr v5, v12

    invoke-virtual {v13, v14, v15, v1, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 71
    nop

    .line 72
    if-eqz v10, :cond_95

    .line 73
    const v1, 0x3f19999a    # 0.6f

    mul-float/2addr v1, v9

    .line 74
    sget-object v5, Ldev/flexy/controlcenter/StatusBattery;->LAYER:Landroid/graphics/RectF;

    iget v12, v7, Landroid/graphics/RectF;->left:F

    sub-float/2addr v12, v1

    iget v13, v7, Landroid/graphics/RectF;->top:F

    sub-float/2addr v13, v1

    sget-object v14, Ldev/flexy/controlcenter/StatusBattery;->NUB:Landroid/graphics/RectF;

    iget v14, v14, Landroid/graphics/RectF;->right:F

    add-float/2addr v14, v1

    iget v15, v7, Landroid/graphics/RectF;->bottom:F

    add-float/2addr v15, v1

    invoke-virtual {v5, v12, v13, v14, v15}, Landroid/graphics/RectF;->set(FFFF)V

    .line 75
    sget-object v1, Ldev/flexy/controlcenter/StatusBattery;->LAYER:Landroid/graphics/RectF;

    const/4 v5, 0x0

    invoke-virtual {v6, v1, v5}, Landroid/graphics/Canvas;->saveLayer(Landroid/graphics/RectF;Landroid/graphics/Paint;)I

    move-result v1

    move v12, v1

    goto :goto_96

    .line 72
    :cond_95
    move v12, v11

    .line 77
    :goto_96
    iget v1, v7, Landroid/graphics/RectF;->right:F

    cmpg-float v1, v4, v1

    if-gez v1, :cond_b7

    .line 78
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Canvas;->save()I

    move-result v1

    .line 79
    iget v5, v7, Landroid/graphics/RectF;->top:F

    iget v13, v7, Landroid/graphics/RectF;->right:F

    iget v14, v7, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {v6, v4, v5, v13, v14}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 80
    invoke-static {v2, v8}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v5

    invoke-static {v5}, Ldev/flexy/controlcenter/StatusBattery;->paint(I)Landroid/graphics/Paint;

    move-result-object v5

    invoke-virtual {v6, v7, v3, v3, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 81
    invoke-virtual {v6, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 83
    :cond_b7
    iget v1, v7, Landroid/graphics/RectF;->left:F

    cmpl-float v1, v4, v1

    if-lez v1, :cond_d8

    .line 84
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Canvas;->save()I

    move-result v1

    .line 85
    iget v5, v7, Landroid/graphics/RectF;->left:F

    iget v13, v7, Landroid/graphics/RectF;->top:F

    iget v14, v7, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {v6, v5, v13, v4, v14}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 86
    invoke-static {v0, v8}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v0

    invoke-static {v0}, Ldev/flexy/controlcenter/StatusBattery;->paint(I)Landroid/graphics/Paint;

    move-result-object v0

    invoke-virtual {v6, v7, v3, v3, v0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 87
    invoke-virtual {v6, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 89
    :cond_d8
    sget-object v1, Ldev/flexy/controlcenter/StatusBattery;->NUB:Landroid/graphics/RectF;

    invoke-static {v2, v8}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v0

    invoke-static {v0}, Ldev/flexy/controlcenter/StatusBattery;->paint(I)Landroid/graphics/Paint;

    move-result-object v5

    const/high16 v2, -0x3d4c0000    # -90.0f

    const/high16 v3, 0x43340000    # 180.0f

    const/4 v4, 0x1

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 90
    if-eqz v10, :cond_116

    .line 91
    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    invoke-static {v0, v1, v9}, Ldev/flexy/controlcenter/StatusBattery;->bolt(FFF)Landroid/graphics/Path;

    move-result-object v0

    .line 92
    sget-object v1, Ldev/flexy/controlcenter/StatusBattery;->CLEAR:Landroid/graphics/Paint;

    const v2, 0x3e1374bc    # 0.144f

    mul-float/2addr v9, v2

    invoke-virtual {v1, v9}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 93
    sget-object v1, Ldev/flexy/controlcenter/StatusBattery;->CLEAR:Landroid/graphics/Paint;

    invoke-virtual {v6, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 94
    invoke-virtual {v6, v12}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 95
    invoke-static {v11, v8}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v1

    invoke-static {v1}, Ldev/flexy/controlcenter/StatusBattery;->paint(I)Landroid/graphics/Paint;

    move-result-object v1

    invoke-virtual {v6, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 97
    :cond_116
    return-void
.end method

.method private static paint(I)Landroid/graphics/Paint;
    .registers 3

    .line 100
    sget-object v0, Ldev/flexy/controlcenter/StatusBattery;->FILL:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 101
    sget-object v0, Ldev/flexy/controlcenter/StatusBattery;->FILL:Landroid/graphics/Paint;

    invoke-virtual {v0, p0}, Landroid/graphics/Paint;->setColor(I)V

    .line 102
    sget-object p0, Ldev/flexy/controlcenter/StatusBattery;->FILL:Landroid/graphics/Paint;

    return-object p0
.end method
