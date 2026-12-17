.class final Ldev/flexy/controlcenter/StatusBattery;
.super Ljava/lang/Object;
.source "StatusBattery.java"


# static fields
.field private static final ALARM_DY:F = -0.72f

.field private static final BOLT:[F

.field private static final BOLT_PATH:Landroid/graphics/Path;

.field private static final CLEAR:Landroid/graphics/Paint;

.field private static final CUT:F = 0.072f

.field private static final EMPTY:I = -0x7f000001

.field private static final EMPTY_CHARGING:I = 0x4dffffff

.field private static final EXTRA_GAP:F = 6.52f

.field private static final FILL:Landroid/graphics/Paint;

.field private static final GREEN:I = -0xcb38a7

.field private static final HEADPHONES_DY:F = -0.24f

.field private static final INK_ALARM:[F

.field private static final INK_HEADPHONES:[F

.field private static final LAYER:Landroid/graphics/RectF;

.field private static final LINE:Landroid/graphics/Paint;

.field private static final MINI:Landroid/graphics/RectF;

.field private static final MINI_BODY_H:F = 8.62f

.field private static final MINI_CAP_H:F = 0.62f

.field private static final MINI_CAP_W:F = 1.91f

.field private static final MINI_DY:F = -0.48f

.field private static final MINI_GAP:F = 1.91f

.field private static final MINI_INSET:F = 0.96f

.field private static final MINI_R:F = 0.72f

.field private static final MINI_STROKE:F = 0.48f

.field private static final MINI_W:F = 3.83f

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
    .registers 4

    .line 37
    const/16 v0, 0xc

    new-array v0, v0, [F

    fill-array-data v0, :array_70

    sput-object v0, Ldev/flexy/controlcenter/StatusBattery;->BOLT:[F

    .line 46
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Ldev/flexy/controlcenter/StatusBattery;->FILL:Landroid/graphics/Paint;

    .line 47
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Ldev/flexy/controlcenter/StatusBattery;->CLEAR:Landroid/graphics/Paint;

    .line 48
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/StatusBattery;->BOLT_PATH:Landroid/graphics/Path;

    .line 49
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/StatusBattery;->NUB:Landroid/graphics/RectF;

    .line 50
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/StatusBattery;->LAYER:Landroid/graphics/RectF;

    .line 51
    const/high16 v0, -0x40800000    # -1.0f

    sput v0, Ldev/flexy/controlcenter/StatusBattery;->boltFor:F

    .line 54
    sget-object v0, Ldev/flexy/controlcenter/StatusBattery;->CLEAR:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/PorterDuffXfermode;

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v2, v3}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 55
    sget-object v0, Ldev/flexy/controlcenter/StatusBattery;->CLEAR:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL_AND_STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 56
    sget-object v0, Ldev/flexy/controlcenter/StatusBattery;->CLEAR:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 71
    const/4 v0, 0x2

    new-array v2, v0, [F

    fill-array-data v2, :array_8c

    sput-object v2, Ldev/flexy/controlcenter/StatusBattery;->INK_ALARM:[F

    .line 73
    new-array v0, v0, [F

    fill-array-data v0, :array_94

    sput-object v0, Ldev/flexy/controlcenter/StatusBattery;->INK_HEADPHONES:[F

    .line 76
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Ldev/flexy/controlcenter/StatusBattery;->LINE:Landroid/graphics/Paint;

    .line 77
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/StatusBattery;->MINI:Landroid/graphics/RectF;

    .line 80
    sget-object v0, Ldev/flexy/controlcenter/StatusBattery;->LINE:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 81
    return-void

    :array_70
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

    :array_8c
    .array-data 4
        0x412d999a    # 10.85f
        0x413e6666    # 11.9f
    .end array-data

    :array_94
    .array-data 4
        0x413bae14    # 11.73f
        0x414147ae    # 12.08f
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .line 83
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 84
    return-void
.end method

.method private static bolt(FFF)Landroid/graphics/Path;
    .registers 7

    .line 193
    sget v0, Ldev/flexy/controlcenter/StatusBattery;->boltFor:F

    cmpl-float v0, p2, v0

    if-eqz v0, :cond_1c

    .line 194
    sput p2, Ldev/flexy/controlcenter/StatusBattery;->boltFor:F

    .line 195
    sget-object v0, Ldev/flexy/controlcenter/StatusBattery;->CLEAR:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/CornerPathEffect;

    const v2, 0x3cf5c28f    # 0.03f

    mul-float/2addr v2, p2

    invoke-direct {v1, v2}, Landroid/graphics/CornerPathEffect;-><init>(F)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 196
    sget-object v0, Ldev/flexy/controlcenter/StatusBattery;->FILL:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 198
    :cond_1c
    sget-object v0, Ldev/flexy/controlcenter/StatusBattery;->BOLT_PATH:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->rewind()V

    .line 199
    const/4 v0, 0x0

    :goto_22
    sget-object v1, Ldev/flexy/controlcenter/StatusBattery;->BOLT:[F

    array-length v1, v1

    if-ge v0, v1, :cond_45

    .line 200
    sget-object v1, Ldev/flexy/controlcenter/StatusBattery;->BOLT:[F

    aget v1, v1, v0

    mul-float/2addr v1, p2

    add-float/2addr v1, p0

    .line 201
    sget-object v2, Ldev/flexy/controlcenter/StatusBattery;->BOLT:[F

    add-int/lit8 v3, v0, 0x1

    aget v2, v2, v3

    mul-float/2addr v2, p2

    add-float/2addr v2, p1

    .line 202
    if-nez v0, :cond_3d

    .line 203
    sget-object v3, Ldev/flexy/controlcenter/StatusBattery;->BOLT_PATH:Landroid/graphics/Path;

    invoke-virtual {v3, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_42

    .line 205
    :cond_3d
    sget-object v3, Ldev/flexy/controlcenter/StatusBattery;->BOLT_PATH:Landroid/graphics/Path;

    invoke-virtual {v3, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 199
    :goto_42
    add-int/lit8 v0, v0, 0x2

    goto :goto_22

    .line 208
    :cond_45
    sget-object p0, Ldev/flexy/controlcenter/StatusBattery;->BOLT_PATH:Landroid/graphics/Path;

    invoke-virtual {p0}, Landroid/graphics/Path;->close()V

    .line 209
    sget-object p0, Ldev/flexy/controlcenter/StatusBattery;->BOLT_PATH:Landroid/graphics/Path;

    return-object p0
.end method

.method static draw(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;Ldev/flexy/controlcenter/Controls$State;F)V
    .registers 21

    .line 146
    move-object/from16 v6, p0

    move-object/from16 v7, p2

    move-object/from16 v0, p3

    move/from16 v8, p4

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->height()F

    move-result v9

    .line 147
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

    .line 148
    iget-boolean v10, v0, Ldev/flexy/controlcenter/Controls$State;->charging:Z

    .line 149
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

    .line 150
    :goto_38
    if-eqz v10, :cond_3e

    const v2, 0x4dffffff    # 5.3687088E8f

    goto :goto_41

    :cond_3e
    const v2, -0x7f000001

    .line 151
    :goto_41
    const v3, 0x3ea45a1d    # 0.321f

    mul-float/2addr v3, v9

    .line 152
    iget v4, v7, Landroid/graphics/RectF;->left:F

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->width()F

    move-result v5

    int-to-float v1, v1

    mul-float/2addr v5, v1

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr v5, v1

    add-float/2addr v4, v5

    .line 153
    iget v1, v7, Landroid/graphics/RectF;->right:F

    const v5, 0x3d923a2a    # 0.0714f

    mul-float/2addr v5, v9

    add-float/2addr v1, v5

    .line 154
    const v5, 0x3e126e98    # 0.143f

    mul-float/2addr v5, v9

    .line 155
    const v12, 0x3e3126e9    # 0.173f

    mul-float/2addr v12, v9

    .line 156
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

    .line 158
    nop

    .line 159
    if-eqz v10, :cond_95

    .line 160
    const v1, 0x3f19999a    # 0.6f

    mul-float/2addr v1, v9

    .line 161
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

    .line 162
    sget-object v1, Ldev/flexy/controlcenter/StatusBattery;->LAYER:Landroid/graphics/RectF;

    const/4 v5, 0x0

    invoke-virtual {v6, v1, v5}, Landroid/graphics/Canvas;->saveLayer(Landroid/graphics/RectF;Landroid/graphics/Paint;)I

    move-result v1

    move v12, v1

    goto :goto_96

    .line 159
    :cond_95
    move v12, v11

    .line 164
    :goto_96
    iget v1, v7, Landroid/graphics/RectF;->right:F

    cmpg-float v1, v4, v1

    if-gez v1, :cond_b7

    .line 165
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Canvas;->save()I

    move-result v1

    .line 166
    iget v5, v7, Landroid/graphics/RectF;->top:F

    iget v13, v7, Landroid/graphics/RectF;->right:F

    iget v14, v7, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {v6, v4, v5, v13, v14}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 167
    invoke-static {v2, v8}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v5

    invoke-static {v5}, Ldev/flexy/controlcenter/StatusBattery;->paint(I)Landroid/graphics/Paint;

    move-result-object v5

    invoke-virtual {v6, v7, v3, v3, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 168
    invoke-virtual {v6, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 170
    :cond_b7
    iget v1, v7, Landroid/graphics/RectF;->left:F

    cmpl-float v1, v4, v1

    if-lez v1, :cond_d8

    .line 171
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Canvas;->save()I

    move-result v1

    .line 172
    iget v5, v7, Landroid/graphics/RectF;->left:F

    iget v13, v7, Landroid/graphics/RectF;->top:F

    iget v14, v7, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {v6, v5, v13, v4, v14}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 173
    invoke-static {v0, v8}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v0

    invoke-static {v0}, Ldev/flexy/controlcenter/StatusBattery;->paint(I)Landroid/graphics/Paint;

    move-result-object v0

    invoke-virtual {v6, v7, v3, v3, v0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 174
    invoke-virtual {v6, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 176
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

    .line 177
    if-eqz v10, :cond_116

    .line 178
    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    invoke-static {v0, v1, v9}, Ldev/flexy/controlcenter/StatusBattery;->bolt(FFF)Landroid/graphics/Path;

    move-result-object v0

    .line 179
    sget-object v1, Ldev/flexy/controlcenter/StatusBattery;->CLEAR:Landroid/graphics/Paint;

    const v2, 0x3e1374bc    # 0.144f

    mul-float/2addr v9, v2

    invoke-virtual {v1, v9}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 180
    sget-object v1, Ldev/flexy/controlcenter/StatusBattery;->CLEAR:Landroid/graphics/Paint;

    invoke-virtual {v6, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 181
    invoke-virtual {v6, v12}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 182
    invoke-static {v11, v8}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v1

    invoke-static {v1}, Ldev/flexy/controlcenter/StatusBattery;->paint(I)Landroid/graphics/Paint;

    move-result-object v1

    invoke-virtual {v6, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 184
    :cond_116
    return-void
.end method

.method static extras(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FFZZI)F
    .registers 26

    .line 88
    invoke-virtual/range {p1 .. p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v7

    .line 89
    nop

    .line 90
    nop

    .line 91
    const/4 v8, 0x1

    const/high16 v9, 0x40000000    # 2.0f

    const/4 v10, 0x0

    if-eqz p5, :cond_35

    .line 92
    sget-object v0, Ldev/flexy/controlcenter/StatusBattery;->INK_ALARM:[F

    aget v0, v0, v10

    mul-float/2addr v0, v7

    .line 93
    div-float v1, v0, v9

    sub-float v13, p2, v1

    const v1, -0x40c7ae14    # -0.72f

    mul-float/2addr v1, v7

    add-float v14, p3, v1

    sget-object v1, Ldev/flexy/controlcenter/StatusBattery;->INK_ALARM:[F

    aget v1, v1, v8

    mul-float v16, v1, v7

    const-string v12, "status.alarm"

    move-object/from16 v11, p0

    move v15, v0

    move/from16 v17, p6

    invoke-static/range {v11 .. v17}, Ldev/flexy/controlcenter/Glyphs;->drawInkFit(Landroid/graphics/Canvas;Ljava/lang/String;FFFFI)V

    .line 94
    sub-float v0, p2, v0

    .line 95
    const v1, 0x40d0a3d7    # 6.52f

    mul-float/2addr v1, v7

    sub-float v1, v0, v1

    move v11, v1

    goto :goto_38

    .line 91
    :cond_35
    move/from16 v0, p2

    move v11, v0

    .line 97
    :goto_38
    if-eqz p4, :cond_82

    .line 98
    nop

    .line 100
    :try_start_3b
    invoke-static/range {p1 .. p1}, Ldev/flexy/controlcenter/HeadsetBattery;->level(Ldev/flexy/controlcenter/CCView;)I

    move-result v0
    :try_end_3f
    .catchall {:try_start_3b .. :try_end_3f} :catchall_41

    .line 103
    move v5, v0

    goto :goto_4a

    .line 101
    :catchall_41
    move-exception v0

    move-object v1, v0

    .line 102
    const-string v0, "headset battery"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 v0, -0x1

    move v5, v0

    .line 104
    :goto_4a
    if-ltz v5, :cond_60

    .line 105
    const v0, -0x410a3d71    # -0.48f

    mul-float/2addr v0, v7

    add-float v4, p3, v0

    move-object/from16 v1, p0

    move v2, v7

    move v3, v11

    move/from16 v6, p6

    invoke-static/range {v1 .. v6}, Ldev/flexy/controlcenter/StatusBattery;->mini(Landroid/graphics/Canvas;FFFII)V

    .line 106
    const v0, 0x40b7ae14    # 5.74f

    mul-float/2addr v0, v7

    sub-float/2addr v11, v0

    .line 108
    :cond_60
    sget-object v0, Ldev/flexy/controlcenter/StatusBattery;->INK_HEADPHONES:[F

    aget v0, v0, v10

    mul-float/2addr v0, v7

    .line 109
    div-float v1, v0, v9

    sub-float v14, v11, v1

    const v1, -0x418a3d71    # -0.24f

    mul-float/2addr v1, v7

    add-float v15, p3, v1

    sget-object v1, Ldev/flexy/controlcenter/StatusBattery;->INK_HEADPHONES:[F

    aget v1, v1, v8

    mul-float v17, v1, v7

    const-string v13, "route.headphones"

    move-object/from16 v12, p0

    move/from16 v16, v0

    move/from16 v18, p6

    invoke-static/range {v12 .. v18}, Ldev/flexy/controlcenter/Glyphs;->drawInkFit(Landroid/graphics/Canvas;Ljava/lang/String;FFFFI)V

    .line 111
    sub-float v0, v11, v0

    .line 113
    :cond_82
    return v0
.end method

.method private static mini(Landroid/graphics/Canvas;FFFII)V
    .registers 16

    .line 118
    const v0, 0x40751eb8    # 3.83f

    mul-float/2addr v0, p1

    .line 119
    const v1, 0x4109eb85    # 8.62f

    mul-float/2addr v1, p1

    .line 120
    const v2, 0x3f1eb852    # 0.62f

    mul-float/2addr v2, p1

    .line 121
    add-float v3, v1, v2

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    sub-float/2addr p3, v3

    add-float/2addr p3, v2

    .line 122
    sub-float v3, p2, v0

    .line 123
    const v5, 0x3ef5c28f    # 0.48f

    mul-float/2addr v5, p1

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v6, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 124
    sget-object v6, Ldev/flexy/controlcenter/StatusBattery;->LINE:Landroid/graphics/Paint;

    invoke-virtual {v6, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 125
    sget-object v6, Ldev/flexy/controlcenter/StatusBattery;->LINE:Landroid/graphics/Paint;

    invoke-virtual {v6, p5}, Landroid/graphics/Paint;->setColor(I)V

    .line 126
    sget-object v6, Ldev/flexy/controlcenter/StatusBattery;->MINI:Landroid/graphics/RectF;

    div-float/2addr v5, v4

    add-float v7, v3, v5

    add-float v8, p3, v5

    sub-float v9, p2, v5

    add-float/2addr v1, p3

    sub-float v5, v1, v5

    invoke-virtual {v6, v7, v8, v9, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 127
    const v5, 0x3f3851ec    # 0.72f

    mul-float/2addr v5, p1

    .line 128
    sget-object v6, Ldev/flexy/controlcenter/StatusBattery;->MINI:Landroid/graphics/RectF;

    sget-object v7, Ldev/flexy/controlcenter/StatusBattery;->LINE:Landroid/graphics/Paint;

    invoke-virtual {p0, v6, v5, v5, v7}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 129
    const v5, 0x3ff47ae1    # 1.91f

    mul-float/2addr v5, p1

    .line 130
    div-float/2addr v0, v4

    add-float/2addr v0, v3

    .line 131
    sget-object v6, Ldev/flexy/controlcenter/StatusBattery;->MINI:Landroid/graphics/RectF;

    div-float/2addr v5, v4

    sub-float v4, v0, v5

    sub-float v7, p3, v2

    add-float/2addr v0, v5

    invoke-virtual {v6, v4, v7, v0, v8}, Landroid/graphics/RectF;->set(FFFF)V

    .line 132
    const v0, 0x3f19999a    # 0.6f

    mul-float/2addr v2, v0

    .line 133
    sget-object v0, Ldev/flexy/controlcenter/StatusBattery;->MINI:Landroid/graphics/RectF;

    invoke-static {p5}, Ldev/flexy/controlcenter/StatusBattery;->paint(I)Landroid/graphics/Paint;

    move-result-object v4

    invoke-virtual {p0, v0, v2, v2, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 134
    const v0, 0x3f75c28f    # 0.96f

    mul-float/2addr p1, v0

    .line 135
    add-float/2addr p3, p1

    .line 136
    sub-float/2addr v1, p1

    .line 137
    const/16 v0, 0x64

    invoke-static {v0, p4}, Ljava/lang/Math;->min(II)I

    move-result p4

    const/4 v0, 0x0

    invoke-static {v0, p4}, Ljava/lang/Math;->max(II)I

    move-result p4

    int-to-float p4, p4

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p4, v0

    .line 138
    const/4 v0, 0x0

    cmpl-float v0, p4, v0

    if-lez v0, :cond_97

    .line 139
    sub-float p3, v1, p3

    const v0, 0x3da3d70a    # 0.08f

    invoke-static {p4, v0}, Ljava/lang/Math;->max(FF)F

    move-result p4

    mul-float/2addr p3, p4

    sub-float p3, v1, p3

    .line 140
    sget-object p4, Ldev/flexy/controlcenter/StatusBattery;->MINI:Landroid/graphics/RectF;

    add-float/2addr v3, p1

    sub-float/2addr p2, p1

    invoke-virtual {p4, v3, p3, p2, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 141
    sget-object p1, Ldev/flexy/controlcenter/StatusBattery;->MINI:Landroid/graphics/RectF;

    invoke-static {p5}, Ldev/flexy/controlcenter/StatusBattery;->paint(I)Landroid/graphics/Paint;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 143
    :cond_97
    return-void
.end method

.method private static paint(I)Landroid/graphics/Paint;
    .registers 3

    .line 187
    sget-object v0, Ldev/flexy/controlcenter/StatusBattery;->FILL:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 188
    sget-object v0, Ldev/flexy/controlcenter/StatusBattery;->FILL:Landroid/graphics/Paint;

    invoke-virtual {v0, p0}, Landroid/graphics/Paint;->setColor(I)V

    .line 189
    sget-object p0, Ldev/flexy/controlcenter/StatusBattery;->FILL:Landroid/graphics/Paint;

    return-object p0
.end method
