.class final Ldev/flexy/controlcenter/StatusRow;
.super Ljava/lang/Object;
.source "StatusRow.java"


# static fields
.field static final ALARM:Ljava/lang/String; = "status.alarm"

.field private static final ALARM_DY:F = -0.72f

.field private static final BADGE:F = 12.0f

.field private static final BADGE_DIGIT:F = 7.9f

.field private static final BADGE_DIGIT_DY:F = 2.77f

.field private static final BADGE_R:F = 2.3f

.field private static final BADGE_STROKE:F = 1.0f

.field private static final BADGE_TEXT_GAP:F = 4.3f

.field private static final BARS_BADGE_GAP:F = 3.9f

.field private static final BARS_BOTTOM:F = 6.3f

.field private static final BARS_INK_W:F = 20.179998f

.field private static final BARS_TEXT_GAP:F = 4.5f

.field private static final BAR_H:[F

.field private static final BAR_PITCH:F = 5.54f

.field private static final BAR_W:F = 3.56f

.field private static final BATTERY_EMPTY:I = 0x5effffff

.field private static final BATTERY_H:F = 13.4f

.field private static final BATTERY_NUB_GAP:F = 1.3f

.field private static final BATTERY_NUB_H:F = 4.64f

.field private static final BATTERY_NUB_W:F = 1.96f

.field private static final BATTERY_R:F = 4.2f

.field private static final BATTERY_W:F = 26.7f

.field private static final CARRIER_MAX:F = 120.0f

.field private static final CARRIER_MIN:F = 24.0f

.field private static final DIGITS:[Ljava/lang/String;

.field private static final DIM:F = 0.25f

.field private static final EXTRA_GAP:F = 6.52f

.field private static final EXTRA_INSET:F = 1.54f

.field private static final HEADPHONES_DY:F = -0.24f

.field private static final ICON_GAP:F = 5.5f

.field private static final INK_ALARM:[F

.field private static final INK_HEADPHONES:[F

.field private static final LEFT_RIGHT_GAP:F = 10.0f

.field private static final NO_SIM_DOT:F = 3.3f

.field private static final NO_SIM_PITCH:F = 5.5f

.field private static final PCT_GAP:F = 5.1f

.field static final PITCH:F = 21.5f

.field private static final SIM_GROUP_GAP:F = 11.0f

.field private static final STATUS_AIRPLANE:F = 16.0f

.field private static final STATUS_BELL:F = 16.0f

.field private static final STATUS_INK_AIRPLANE:[F

.field private static final STATUS_INK_BELL:[F

.field private static final STATUS_INK_FOCUS:[F

.field private static final STATUS_INK_ROTATION:[F

.field private static final STATUS_INK_WIFI:[F

.field private static final STATUS_MOON:F = 15.0f

.field private static final STATUS_ROTATION:F = 16.0f

.field static final TEXT:F = 14.66f

.field private static final TEXT_AFTER:F = 4.7f

.field private static final TEXT_DY:F = 5.0f

.field private static final TYPE_GAP:F = 4.3f

.field static final VPN:Ljava/lang/String; = "VPN"

.field private static final VPN_H:F = 13.0f

.field private static final VPN_R:F = 3.4f

.field private static final VPN_STROKE:F = 1.3f

.field private static final VPN_TEXT:F = 9.0f

.field private static final VPN_TEXT_DY:F = 3.2f

.field private static final VPN_W:F = 28.2f

.field private static registered:Z


# instance fields
.field private final box:Landroid/graphics/RectF;

.field private final ink:Landroid/graphics/RectF;

.field private inkFace:Landroid/graphics/Typeface;

.field private inkOf:Ljava/lang/String;

.field private final inkPath:Landroid/graphics/Path;

.field private inkSize:F

.field private final nub:Landroid/graphics/RectF;

.field private pctOf:I

.field private pctText:Ljava/lang/String;

.field private routeHeadphones:Z

.field private routeOf:Ljava/lang/String;

.field private final stroke:Landroid/graphics/Paint;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .prologue
    const/4 v1, 0x4

    const/4 v3, 0x2

    .line 67
    new-array v0, v1, [F

    fill-array-data v0, :array_52

    sput-object v0, Ldev/flexy/controlcenter/StatusRow;->BAR_H:[F

    .line 101
    new-array v0, v3, [F

    fill-array-data v0, :array_5e

    sput-object v0, Ldev/flexy/controlcenter/StatusRow;->INK_HEADPHONES:[F

    .line 102
    new-array v0, v3, [F

    fill-array-data v0, :array_66

    sput-object v0, Ldev/flexy/controlcenter/StatusRow;->INK_ALARM:[F

    .line 109
    new-array v0, v1, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "1"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "2"

    aput-object v2, v0, v1

    const-string v1, "3"

    aput-object v1, v0, v3

    const/4 v1, 0x3

    const-string v2, "4"

    aput-object v2, v0, v1

    sput-object v0, Ldev/flexy/controlcenter/StatusRow;->DIGITS:[Ljava/lang/String;

    .line 121
    new-array v0, v3, [F

    fill-array-data v0, :array_6e

    sput-object v0, Ldev/flexy/controlcenter/StatusRow;->STATUS_INK_WIFI:[F

    .line 122
    new-array v0, v3, [F

    fill-array-data v0, :array_76

    sput-object v0, Ldev/flexy/controlcenter/StatusRow;->STATUS_INK_ROTATION:[F

    .line 123
    new-array v0, v3, [F

    fill-array-data v0, :array_7e

    sput-object v0, Ldev/flexy/controlcenter/StatusRow;->STATUS_INK_AIRPLANE:[F

    .line 124
    new-array v0, v3, [F

    fill-array-data v0, :array_86

    sput-object v0, Ldev/flexy/controlcenter/StatusRow;->STATUS_INK_BELL:[F

    .line 125
    new-array v0, v3, [F

    fill-array-data v0, :array_8e

    sput-object v0, Ldev/flexy/controlcenter/StatusRow;->STATUS_INK_FOCUS:[F

    return-void

    .line 67
    :array_52
    .array-data 4
        0x409c7ae1    # 4.89f
        0x40dae148    # 6.84f
        0x411c7ae1    # 9.78f
        0x414b5c29    # 12.71f
    .end array-data

    .line 101
    :array_5e
    .array-data 4
        0x413bae14    # 11.73f
        0x414147ae    # 12.08f
    .end array-data

    .line 102
    :array_66
    .array-data 4
        0x412d999a    # 10.85f
        0x413e6666    # 11.9f
    .end array-data

    .line 121
    :array_6e
    .array-data 4
        0x4182cccd    # 16.35f
        0x4145999a    # 12.35f
    .end array-data

    .line 122
    :array_76
    .array-data 4
        0x41466666    # 12.4f
        0x413b3333    # 11.7f
    .end array-data

    .line 123
    :array_7e
    .array-data 4
        0x4149999a    # 12.6f
        0x41333333    # 11.2f
    .end array-data

    .line 124
    :array_86
    .array-data 4
        0x412e6666    # 10.9f
        0x4139999a    # 11.6f
    .end array-data

    .line 125
    :array_8e
    .array-data 4
        0x412b3333    # 10.7f
        0x412b3333    # 10.7f
    .end array-data
.end method

.method constructor <init>()V
    .registers 3

    .prologue
    .line 164
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 149
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/StatusRow;->box:Landroid/graphics/RectF;

    .line 150
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/StatusRow;->nub:Landroid/graphics/RectF;

    .line 151
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Ldev/flexy/controlcenter/StatusRow;->stroke:Landroid/graphics/Paint;

    .line 152
    const/high16 v0, -0x80000000

    iput v0, p0, Ldev/flexy/controlcenter/StatusRow;->pctOf:I

    .line 155
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/StatusRow;->inkPath:Landroid/graphics/Path;

    .line 156
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/StatusRow;->ink:Landroid/graphics/RectF;

    .line 165
    iget-object v0, p0, Ldev/flexy/controlcenter/StatusRow;->stroke:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 166
    invoke-static {}, Ldev/flexy/controlcenter/StatusRow;->register()V

    .line 167
    return-void
.end method

.method private drawBadge(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FFFFFFLjava/lang/String;FFI)F
    .registers 23

    .prologue
    .line 409
    invoke-virtual {p2}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v1

    .line 410
    mul-float v9, p5, v1

    .line 411
    mul-float v2, p6, v1

    .line 412
    mul-float v3, p7, v1

    .line 413
    iget-object v4, p0, Ldev/flexy/controlcenter/StatusRow;->box:Landroid/graphics/RectF;

    const/high16 v5, 0x40000000    # 2.0f

    div-float v5, v3, v5

    add-float/2addr v5, p3

    const/high16 v6, 0x40000000    # 2.0f

    div-float v6, v2, v6

    sub-float v6, p4, v6

    const/high16 v7, 0x40000000    # 2.0f

    div-float v7, v3, v7

    add-float/2addr v6, v7

    add-float v7, p3, v9

    const/high16 v8, 0x40000000    # 2.0f

    div-float v8, v3, v8

    sub-float/2addr v7, v8

    const/high16 v8, 0x40000000    # 2.0f

    div-float/2addr v2, v8

    add-float/2addr v2, p4

    const/high16 v8, 0x40000000    # 2.0f

    div-float v8, v3, v8

    sub-float/2addr v2, v8

    invoke-virtual {v4, v5, v6, v7, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 414
    iget-object v2, p0, Ldev/flexy/controlcenter/StatusRow;->stroke:Landroid/graphics/Paint;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 415
    iget-object v2, p0, Ldev/flexy/controlcenter/StatusRow;->stroke:Landroid/graphics/Paint;

    move/from16 v0, p12

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 416
    const/4 v2, 0x0

    mul-float v4, p8, v1

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v3, v5

    sub-float v3, v4, v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 417
    iget-object v3, p0, Ldev/flexy/controlcenter/StatusRow;->box:Landroid/graphics/RectF;

    iget-object v4, p0, Ldev/flexy/controlcenter/StatusRow;->stroke:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v2, v2, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 418
    const/high16 v2, 0x40000000    # 2.0f

    div-float v2, v9, v2

    add-float v4, p3, v2

    mul-float v1, v1, p11

    add-float v5, p4, v1

    const/16 v7, 0x2bc

    move-object v1, p2

    move-object v2, p1

    move-object/from16 v3, p9

    move/from16 v6, p10

    move/from16 v8, p12

    invoke-virtual/range {v1 .. v8}, Ldev/flexy/controlcenter/CCView;->drawTextCentered(Landroid/graphics/Canvas;Ljava/lang/CharSequence;FFFII)V

    .line 419
    add-float v1, p3, v9

    return v1
.end method

.method private drawBars(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FFIF)V
    .registers 16

    .prologue
    .line 311
    invoke-virtual {p2}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v2

    .line 312
    const v0, 0x4063d70a    # 3.56f

    mul-float v3, v0, v2

    .line 313
    const v0, 0x40c9999a    # 6.3f

    mul-float/2addr v0, v2

    add-float v4, p4, v0

    .line 314
    const/4 v0, 0x0

    move v1, v0

    :goto_11
    const/4 v0, 0x4

    if-ge v1, v0, :cond_4b

    .line 315
    int-to-float v0, v1

    const v5, 0x40b147ae    # 5.54f

    mul-float/2addr v0, v5

    mul-float/2addr v0, v2

    add-float/2addr v0, p3

    .line 316
    iget-object v5, p0, Ldev/flexy/controlcenter/StatusRow;->box:Landroid/graphics/RectF;

    sget-object v6, Ldev/flexy/controlcenter/StatusRow;->BAR_H:[F

    aget v6, v6, v1

    mul-float/2addr v6, v2

    sub-float v6, v4, v6

    add-float v7, v0, v3

    invoke-virtual {v5, v0, v6, v7, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 317
    iget-object v5, p0, Ldev/flexy/controlcenter/StatusRow;->box:Landroid/graphics/RectF;

    const/high16 v0, 0x40000000    # 2.0f

    div-float v6, v3, v0

    const/high16 v0, 0x40000000    # 2.0f

    div-float v7, v3, v0

    const/4 v8, -0x1

    .line 318
    if-ge v1, p5, :cond_48

    const/high16 v0, 0x3f800000    # 1.0f

    :goto_38
    mul-float/2addr v0, p6

    invoke-static {v8, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v0

    invoke-virtual {p2, v0}, Ldev/flexy/controlcenter/CCView;->flat(I)Landroid/graphics/Paint;

    move-result-object v0

    .line 317
    invoke-virtual {p1, v5, v6, v7, v0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 314
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_11

    .line 318
    :cond_48
    const/high16 v0, 0x3e800000    # 0.25f

    goto :goto_38

    .line 320
    :cond_4b
    return-void
.end method

.method private drawBattery(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;Ldev/flexy/controlcenter/Controls$State;F)V
    .registers 15

    .prologue
    .line 538
    invoke-virtual {p2}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v1

    .line 539
    const v0, 0x40866666    # 4.2f

    mul-float v2, v0, v1

    .line 540
    const/4 v3, 0x0

    const/16 v4, 0x64

    iget v0, p4, Ldev/flexy/controlcenter/Controls$State;->battery:I

    if-gez v0, :cond_d3

    const/16 v0, 0x64

    :goto_12
    invoke-static {v4, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 541
    iget-boolean v0, p4, Ldev/flexy/controlcenter/Controls$State;->charging:Z

    if-eqz v0, :cond_d7

    const v0, -0xcb38a7

    .line 543
    :goto_21
    iget v3, p3, Landroid/graphics/RectF;->left:F

    invoke-virtual {p3}, Landroid/graphics/RectF;->width()F

    move-result v4

    int-to-float v5, v6

    mul-float/2addr v4, v5

    const/high16 v5, 0x42c80000    # 100.0f

    div-float/2addr v4, v5

    add-float/2addr v3, v4

    .line 545
    iget v4, p3, Landroid/graphics/RectF;->right:F

    cmpg-float v4, v3, v4

    if-gez v4, :cond_51

    .line 546
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v4

    .line 547
    iget v5, p3, Landroid/graphics/RectF;->top:F

    iget v7, p3, Landroid/graphics/RectF;->right:F

    iget v8, p3, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {p1, v3, v5, v7, v8}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 548
    const v5, 0x5effffff

    invoke-static {v5, p5}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v5

    invoke-virtual {p2, v5}, Ldev/flexy/controlcenter/CCView;->flat(I)Landroid/graphics/Paint;

    move-result-object v5

    invoke-virtual {p1, p3, v2, v2, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 549
    invoke-virtual {p1, v4}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 551
    :cond_51
    iget v4, p3, Landroid/graphics/RectF;->left:F

    cmpl-float v4, v3, v4

    if-lez v4, :cond_72

    .line 552
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v4

    .line 553
    iget v5, p3, Landroid/graphics/RectF;->left:F

    iget v7, p3, Landroid/graphics/RectF;->top:F

    iget v8, p3, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {p1, v5, v7, v3, v8}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 554
    invoke-static {v0, p5}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v0

    invoke-virtual {p2, v0}, Ldev/flexy/controlcenter/CCView;->flat(I)Landroid/graphics/Paint;

    move-result-object v0

    invoke-virtual {p1, p3, v2, v2, v0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 555
    invoke-virtual {p1, v4}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 557
    :cond_72
    const v0, 0x3ffae148    # 1.96f

    mul-float/2addr v0, v1

    .line 558
    const v2, 0x40947ae1    # 4.64f

    mul-float/2addr v2, v1

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    .line 559
    iget v3, p3, Landroid/graphics/RectF;->right:F

    const v4, 0x3fa66666    # 1.3f

    mul-float/2addr v1, v4

    add-float/2addr v1, v3

    .line 560
    iget-object v3, p0, Ldev/flexy/controlcenter/StatusRow;->nub:Landroid/graphics/RectF;

    sub-float v4, v1, v0

    invoke-virtual {p3}, Landroid/graphics/RectF;->centerY()F

    move-result v5

    sub-float/2addr v5, v2

    add-float/2addr v0, v1

    invoke-virtual {p3}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    add-float/2addr v1, v2

    invoke-virtual {v3, v4, v5, v0, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 561
    iget-object v1, p0, Ldev/flexy/controlcenter/StatusRow;->nub:Landroid/graphics/RectF;

    const/high16 v2, -0x3d4c0000    # -90.0f

    const/high16 v3, 0x43340000    # 180.0f

    const/4 v4, 0x1

    const v0, 0x5effffff

    invoke-static {v0, p5}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v0

    invoke-virtual {p2, v0}, Ldev/flexy/controlcenter/CCView;->flat(I)Landroid/graphics/Paint;

    move-result-object v5

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 562
    iget-boolean v0, p4, Ldev/flexy/controlcenter/Controls$State;->charging:Z

    if-eqz v0, :cond_d2

    .line 563
    const-string v2, "bolt"

    invoke-virtual {p3}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    invoke-virtual {p3}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    invoke-virtual {p3}, Landroid/graphics/RectF;->height()F

    move-result v0

    const v1, 0x3f933333    # 1.15f

    mul-float v5, v0, v1

    .line 564
    const/16 v0, 0x2d

    if-le v6, v0, :cond_eb

    const/high16 v0, -0x1000000

    :goto_c9
    invoke-static {v0, p5}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v6

    move-object v0, p2

    move-object v1, p1

    .line 563
    invoke-virtual/range {v0 .. v6}, Ldev/flexy/controlcenter/CCView;->glyphPx(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 566
    :cond_d2
    return-void

    .line 540
    :cond_d3
    iget v0, p4, Ldev/flexy/controlcenter/Controls$State;->battery:I

    goto/16 :goto_12

    .line 541
    :cond_d7
    iget-boolean v0, p4, Ldev/flexy/controlcenter/Controls$State;->powerSave:Z

    if-eqz v0, :cond_df

    const/16 v0, -0x3400

    goto/16 :goto_21

    .line 542
    :cond_df
    const/16 v0, 0x14

    if-gt v6, v0, :cond_e8

    const v0, -0xc7c4

    goto/16 :goto_21

    :cond_e8
    const/4 v0, -0x1

    goto/16 :goto_21

    .line 564
    :cond_eb
    const/4 v0, -0x1

    goto :goto_c9
.end method

.method private drawExtras(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FFZZI)F
    .registers 17

    .prologue
    .line 514
    invoke-virtual {p2}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v8

    .line 516
    if-eqz p6, :cond_62

    .line 517
    sget-object v0, Ldev/flexy/controlcenter/StatusRow;->INK_ALARM:[F

    const/4 v1, 0x0

    aget v0, v0, v1

    mul-float v4, v0, v8

    .line 518
    const-string v1, "status.alarm"

    const/high16 v0, 0x40000000    # 2.0f

    div-float v0, v4, v0

    sub-float v2, p3, v0

    const v0, -0x40c7ae14    # -0.72f

    mul-float/2addr v0, v8

    add-float v3, p4, v0

    sget-object v0, Ldev/flexy/controlcenter/StatusRow;->INK_ALARM:[F

    const/4 v5, 0x1

    aget v0, v0, v5

    mul-float v5, v0, v8

    move-object v0, p1

    move/from16 v6, p7

    invoke-static/range {v0 .. v6}, Ldev/flexy/controlcenter/Glyphs;->drawInkFit(Landroid/graphics/Canvas;Ljava/lang/String;FFFFI)V

    .line 520
    const v0, 0x40d0a3d7    # 6.52f

    mul-float/2addr v0, v8

    add-float/2addr v0, v4

    sub-float v7, p3, v0

    .line 522
    :goto_2f
    if-eqz p5, :cond_60

    .line 523
    sget-object v0, Ldev/flexy/controlcenter/StatusRow;->INK_HEADPHONES:[F

    const/4 v1, 0x0

    aget v0, v0, v1

    mul-float v4, v0, v8

    .line 524
    const-string v1, "route.headphones"

    const/high16 v0, 0x40000000    # 2.0f

    div-float v0, v4, v0

    sub-float v2, v7, v0

    const v0, -0x418a3d71    # -0.24f

    mul-float/2addr v0, v8

    add-float v3, p4, v0

    sget-object v0, Ldev/flexy/controlcenter/StatusRow;->INK_HEADPHONES:[F

    const/4 v5, 0x1

    aget v0, v0, v5

    mul-float v5, v0, v8

    move-object v0, p1

    move/from16 v6, p7

    invoke-static/range {v0 .. v6}, Ldev/flexy/controlcenter/Glyphs;->drawInkFit(Landroid/graphics/Canvas;Ljava/lang/String;FFFFI)V

    .line 526
    const v0, 0x40d0a3d7    # 6.52f

    mul-float/2addr v0, v8

    add-float/2addr v0, v4

    sub-float v0, v7, v0

    .line 528
    :goto_5a
    const v1, 0x40d0a3d7    # 6.52f

    mul-float/2addr v1, v8

    add-float/2addr v0, v1

    return v0

    :cond_60
    move v0, v7

    goto :goto_5a

    :cond_62
    move v7, p3

    goto :goto_2f
.end method

.method private drawRight(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Controls$State;FFFI)F
    .registers 18

    .prologue
    .line 429
    invoke-virtual {p2}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v9

    .line 430
    const v1, 0x4050a3d7    # 3.26f

    mul-float/2addr v1, v9

    sub-float v1, p4, v1

    .line 431
    const v2, 0x41d5999a    # 26.7f

    mul-float/2addr v2, v9

    .line 432
    const v3, 0x41566666    # 13.4f

    mul-float/2addr v3, v9

    .line 433
    iget-object v4, p0, Ldev/flexy/controlcenter/StatusRow;->box:Landroid/graphics/RectF;

    sub-float v2, v1, v2

    const/high16 v5, 0x40000000    # 2.0f

    div-float v5, v3, v5

    sub-float v5, p5, v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v3, v6

    add-float/2addr v3, p5

    invoke-virtual {v4, v2, v5, v1, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 434
    iget-object v4, p0, Ldev/flexy/controlcenter/StatusRow;->box:Landroid/graphics/RectF;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v5, p3

    move/from16 v6, p6

    invoke-direct/range {v1 .. v6}, Ldev/flexy/controlcenter/StatusRow;->drawBattery(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;Ldev/flexy/controlcenter/Controls$State;F)V

    .line 436
    iget-object v1, p0, Ldev/flexy/controlcenter/StatusRow;->box:Landroid/graphics/RectF;

    iget v3, v1, Landroid/graphics/RectF;->left:F

    .line 437
    const v1, 0x40a33333    # 5.1f

    mul-float v2, v1, v9

    .line 438
    iget v1, p3, Ldev/flexy/controlcenter/Controls$State;->battery:I

    if-ltz v1, :cond_14d

    .line 439
    iget v1, p3, Ldev/flexy/controlcenter/Controls$State;->battery:I

    iget v4, p0, Ldev/flexy/controlcenter/StatusRow;->pctOf:I

    if-ne v1, v4, :cond_45

    iget-object v1, p0, Ldev/flexy/controlcenter/StatusRow;->pctText:Ljava/lang/String;

    if-nez v1, :cond_6a

    .line 440
    :cond_45
    iget v1, p3, Ldev/flexy/controlcenter/Controls$State;->battery:I

    iput v1, p0, Ldev/flexy/controlcenter/StatusRow;->pctOf:I

    .line 443
    invoke-static {}, Ldev/flexy/controlcenter/Lang;->lang()I

    move-result v1

    .line 444
    const/4 v4, 0x1

    if-eq v1, v4, :cond_53

    const/4 v4, 0x3

    if-ne v1, v4, :cond_11e

    :cond_53
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v4, p3, Ldev/flexy/controlcenter/Controls$State;->battery:I

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "\u00a0%"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 445
    :goto_68
    iput-object v1, p0, Ldev/flexy/controlcenter/StatusRow;->pctText:Ljava/lang/String;

    .line 447
    :cond_6a
    iget-object v1, p0, Ldev/flexy/controlcenter/StatusRow;->pctText:Ljava/lang/String;

    .line 448
    const v4, 0x416a8f5c    # 14.66f

    const/16 v5, 0x1f4

    move/from16 v0, p7

    invoke-virtual {p2, v4, v5, v0}, Ldev/flexy/controlcenter/CCView;->text(FII)Landroid/text/TextPaint;

    move-result-object v4

    .line 449
    invoke-direct {p0, v4, v1}, Ldev/flexy/controlcenter/StatusRow;->measureInk(Landroid/text/TextPaint;Ljava/lang/String;)V

    .line 450
    sub-float v2, v3, v2

    iget-object v3, p0, Ldev/flexy/controlcenter/StatusRow;->ink:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    sub-float/2addr v2, v3

    .line 451
    const/high16 v3, 0x40a00000    # 5.0f

    mul-float/2addr v3, v9

    add-float/2addr v3, p5

    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 452
    iget-object v1, p0, Ldev/flexy/controlcenter/StatusRow;->ink:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    add-float/2addr v2, v1

    .line 453
    const/high16 v1, 0x40b00000    # 5.5f

    mul-float/2addr v1, v9

    move v3, v2

    .line 455
    :goto_91
    invoke-static {}, Ldev/flexy/controlcenter/FocusModule;->focusActive()Z

    move-result v2

    if-eqz v2, :cond_c2

    .line 460
    sget-object v2, Ldev/flexy/controlcenter/StatusRow;->STATUS_INK_FOCUS:[F

    const/4 v4, 0x0

    aget v2, v2, v4

    mul-float v5, v2, v9

    .line 461
    sub-float v1, v3, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float v2, v5, v2

    sub-float v3, v1, v2

    .line 462
    invoke-static {}, Ldev/flexy/controlcenter/FocusModule;->pillMask()Landroid/graphics/Bitmap;

    move-result-object v2

    .line 463
    if-eqz v2, :cond_135

    .line 464
    sget-object v1, Ldev/flexy/controlcenter/StatusRow;->STATUS_INK_FOCUS:[F

    const/4 v4, 0x1

    aget v1, v1, v4

    mul-float v6, v1, v9

    move-object v1, p1

    move v4, p5

    move/from16 v7, p7

    invoke-static/range {v1 .. v7}, Ldev/flexy/controlcenter/FocusModule;->drawMask(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFFI)V

    .line 469
    :goto_ba
    const/high16 v1, 0x40000000    # 2.0f

    div-float v1, v5, v1

    sub-float/2addr v3, v1

    .line 470
    const/high16 v1, 0x40b00000    # 5.5f

    mul-float/2addr v1, v9

    .line 472
    :cond_c2
    iget-boolean v2, p3, Ldev/flexy/controlcenter/Controls$State;->rotationLocked:Z

    if-eqz v2, :cond_f1

    .line 473
    sget-object v2, Ldev/flexy/controlcenter/StatusRow;->STATUS_INK_ROTATION:[F

    const/4 v4, 0x0

    aget v2, v2, v4

    mul-float v5, v2, v9

    .line 474
    sub-float v1, v3, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float v2, v5, v2

    sub-float v3, v1, v2

    .line 475
    const-string v2, "rotation.locked"

    sget-object v1, Ldev/flexy/controlcenter/StatusRow;->STATUS_INK_ROTATION:[F

    const/4 v4, 0x1

    aget v1, v1, v4

    mul-float v6, v1, v9

    const/high16 v1, 0x41800000    # 16.0f

    mul-float v7, v1, v9

    move-object v1, p1

    move v4, p5

    move/from16 v8, p7

    invoke-static/range {v1 .. v8}, Ldev/flexy/controlcenter/Glyphs;->drawInk(Landroid/graphics/Canvas;Ljava/lang/String;FFFFFI)V

    .line 477
    const/high16 v1, 0x40000000    # 2.0f

    div-float v1, v5, v1

    sub-float/2addr v3, v1

    .line 478
    const/high16 v1, 0x40b00000    # 5.5f

    mul-float/2addr v1, v9

    .line 480
    :cond_f1
    iget-boolean v2, p3, Ldev/flexy/controlcenter/Controls$State;->silent:Z

    if-eqz v2, :cond_11d

    .line 481
    sget-object v2, Ldev/flexy/controlcenter/StatusRow;->STATUS_INK_BELL:[F

    const/4 v4, 0x0

    aget v2, v2, v4

    mul-float v5, v2, v9

    .line 482
    sub-float v1, v3, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float v2, v5, v2

    sub-float v3, v1, v2

    .line 483
    const-string v2, "bell.slash"

    sget-object v1, Ldev/flexy/controlcenter/StatusRow;->STATUS_INK_BELL:[F

    const/4 v4, 0x1

    aget v1, v1, v4

    mul-float v6, v1, v9

    const/high16 v1, 0x41800000    # 16.0f

    mul-float v7, v1, v9

    move-object v1, p1

    move v4, p5

    move/from16 v8, p7

    invoke-static/range {v1 .. v8}, Ldev/flexy/controlcenter/Glyphs;->drawInk(Landroid/graphics/Canvas;Ljava/lang/String;FFFFFI)V

    .line 485
    const/high16 v1, 0x40000000    # 2.0f

    div-float v1, v5, v1

    sub-float/2addr v3, v1

    .line 487
    :cond_11d
    return v3

    .line 445
    :cond_11e
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v4, p3, Ldev/flexy/controlcenter/Controls$State;->battery:I

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "%"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_68

    .line 466
    :cond_135
    invoke-static {}, Ldev/flexy/controlcenter/FocusModule;->pillGlyph()Ljava/lang/String;

    move-result-object v2

    sget-object v1, Ldev/flexy/controlcenter/StatusRow;->STATUS_INK_FOCUS:[F

    const/4 v4, 0x1

    aget v1, v1, v4

    mul-float v6, v1, v9

    const/high16 v1, 0x41700000    # 15.0f

    mul-float v7, v1, v9

    move-object v1, p1

    move v4, p5

    move/from16 v8, p7

    invoke-static/range {v1 .. v8}, Ldev/flexy/controlcenter/Glyphs;->drawInk(Landroid/graphics/Canvas;Ljava/lang/String;FFFFFI)V

    goto/16 :goto_ba

    :cond_14d
    move v1, v2

    goto/16 :goto_91
.end method

.method private drawSim(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Controls$State;FFIIIZLjava/lang/String;IZFIF)F
    .registers 32

    .prologue
    .line 329
    invoke-virtual/range {p2 .. p2}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v15

    .line 330
    if-eqz p9, :cond_80

    const/4 v2, 0x0

    const/4 v3, 0x4

    move/from16 v0, p8

    invoke-static {v3, v0}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v7

    :goto_12
    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v8, p15

    invoke-direct/range {v2 .. v8}, Ldev/flexy/controlcenter/StatusRow;->drawBars(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FFIF)V

    .line 331
    const v2, 0x41c0a3d6    # 24.079998f

    mul-float/2addr v2, v15

    add-float v5, p4, v2

    .line 332
    sget-object v2, Ldev/flexy/controlcenter/StatusRow;->DIGITS:[Ljava/lang/String;

    if-ltz p6, :cond_82

    sget-object v3, Ldev/flexy/controlcenter/StatusRow;->DIGITS:[Ljava/lang/String;

    array-length v3, v3

    move/from16 v0, p6

    if-ge v0, v3, :cond_82

    :goto_32
    aget-object v11, v2, p6

    .line 333
    const/high16 v7, 0x41400000    # 12.0f

    const/high16 v8, 0x41400000    # 12.0f

    const/high16 v9, 0x3f800000    # 1.0f

    const v10, 0x40133333    # 2.3f

    const v12, 0x40fccccd    # 7.9f

    const v13, 0x403147ae    # 2.77f

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move/from16 v6, p5

    move/from16 v14, p14

    invoke-direct/range {v2 .. v14}, Ldev/flexy/controlcenter/StatusRow;->drawBadge(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FFFFFFLjava/lang/String;FFI)F

    move-result v2

    const v3, 0x4089999a    # 4.3f

    mul-float/2addr v3, v15

    add-float v6, v2, v3

    .line 335
    move-object/from16 v0, p3

    iget v2, v0, Ldev/flexy/controlcenter/Controls$State;->dataSub:I

    move/from16 v0, p11

    if-ne v0, v2, :cond_85

    move-object/from16 v0, p3

    move/from16 v1, p9

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/StatusRow;->type(Ldev/flexy/controlcenter/Controls$State;Z)Ljava/lang/String;

    move-result-object v9

    :goto_67
    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move/from16 v7, p5

    move-object/from16 v8, p10

    move/from16 v10, p12

    move/from16 v11, p13

    move/from16 v12, p14

    move/from16 v13, p15

    .line 336
    invoke-direct/range {v2 .. v13}, Ldev/flexy/controlcenter/StatusRow;->drawText(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Controls$State;FFLjava/lang/String;Ljava/lang/String;ZFIF)F

    move-result v2

    return v2

    .line 330
    :cond_80
    const/4 v7, 0x0

    goto :goto_12

    :cond_82
    move/from16 p6, p7

    .line 332
    goto :goto_32

    .line 335
    :cond_85
    const/4 v9, 0x0

    goto :goto_67
.end method

.method private drawTail(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Controls$State;FFIF)F
    .registers 23

    .prologue
    .line 384
    invoke-virtual/range {p2 .. p2}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v14

    .line 385
    move-object/from16 v0, p3

    iget-boolean v1, v0, Ldev/flexy/controlcenter/Controls$State;->wifi:Z

    if-eqz v1, :cond_ba

    move-object/from16 v0, p3

    iget-boolean v1, v0, Ldev/flexy/controlcenter/Controls$State;->wifiConnected:Z

    if-eqz v1, :cond_ba

    .line 386
    sget-object v1, Ldev/flexy/controlcenter/StatusRow;->STATUS_INK_WIFI:[F

    const/4 v2, 0x0

    aget v1, v1, v2

    mul-float/2addr v1, v14

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    add-float v3, p4, v1

    .line 387
    move-object/from16 v0, p3

    iget v1, v0, Ldev/flexy/controlcenter/Controls$State;->wifiLevel:I

    const/4 v2, 0x3

    if-lt v1, v2, :cond_79

    .line 388
    const-string v2, "wifi"

    sget-object v1, Ldev/flexy/controlcenter/StatusRow;->STATUS_INK_WIFI:[F

    const/4 v4, 0x0

    aget v1, v1, v4

    mul-float v5, v1, v14

    sget-object v1, Ldev/flexy/controlcenter/StatusRow;->STATUS_INK_WIFI:[F

    const/4 v4, 0x1

    aget v1, v1, v4

    mul-float v6, v1, v14

    const/high16 v1, 0x41840000    # 16.5f

    mul-float v7, v1, v14

    move-object/from16 v1, p1

    move/from16 v4, p5

    move/from16 v8, p6

    invoke-static/range {v1 .. v8}, Ldev/flexy/controlcenter/Glyphs;->drawInk(Landroid/graphics/Canvas;Ljava/lang/String;FFFFFI)V

    .line 396
    :goto_3f
    sget-object v1, Ldev/flexy/controlcenter/StatusRow;->STATUS_INK_WIFI:[F

    const/4 v2, 0x0

    aget v1, v1, v2

    const v2, 0x40966666    # 4.7f

    add-float/2addr v1, v2

    mul-float/2addr v1, v14

    add-float p4, p4, v1

    move/from16 v4, p4

    .line 398
    :goto_4d
    move-object/from16 v0, p3

    iget-boolean v1, v0, Ldev/flexy/controlcenter/Controls$State;->vpn:Z

    if-eqz v1, :cond_78

    .line 399
    const v6, 0x41e1999a    # 28.2f

    const/high16 v7, 0x41500000    # 13.0f

    const v8, 0x3fa66666    # 1.3f

    const v9, 0x4059999a    # 3.4f

    const-string v10, "VPN"

    const/high16 v11, 0x41100000    # 9.0f

    const v12, 0x404ccccd    # 3.2f

    move-object v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move/from16 v5, p5

    move/from16 v13, p6

    invoke-direct/range {v1 .. v13}, Ldev/flexy/controlcenter/StatusRow;->drawBadge(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FFFFFFLjava/lang/String;FFI)F

    move-result v1

    const v2, 0x40966666    # 4.7f

    mul-float/2addr v2, v14

    add-float v4, v1, v2

    .line 402
    :cond_78
    return v4

    .line 392
    :cond_79
    const-string v2, "wifi"

    sget-object v1, Ldev/flexy/controlcenter/StatusRow;->STATUS_INK_WIFI:[F

    const/4 v4, 0x0

    aget v1, v1, v4

    mul-float v5, v1, v14

    sget-object v1, Ldev/flexy/controlcenter/StatusRow;->STATUS_INK_WIFI:[F

    const/4 v4, 0x1

    aget v1, v1, v4

    mul-float v6, v1, v14

    const/high16 v1, 0x41840000    # 16.5f

    mul-float v7, v1, v14

    const/4 v1, -0x1

    const/high16 v4, 0x3e800000    # 0.25f

    mul-float v4, v4, p7

    .line 393
    invoke-static {v1, v4}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v8

    move-object/from16 v1, p1

    move/from16 v4, p5

    .line 392
    invoke-static/range {v1 .. v8}, Ldev/flexy/controlcenter/Glyphs;->drawInk(Landroid/graphics/Canvas;Ljava/lang/String;FFFFFI)V

    .line 394
    move-object/from16 v0, p3

    iget v1, v0, Ldev/flexy/controlcenter/Controls$State;->wifiLevel:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_b7

    const-string v6, "wifi.2"

    :goto_a6
    const/high16 v1, 0x41840000    # 16.5f

    mul-float v9, v1, v14

    move-object/from16 v4, p2

    move-object/from16 v5, p1

    move v7, v3

    move/from16 v8, p5

    move/from16 v10, p6

    invoke-virtual/range {v4 .. v10}, Ldev/flexy/controlcenter/CCView;->glyphPx(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    goto :goto_3f

    :cond_b7
    const-string v6, "wifi.1"

    goto :goto_a6

    :cond_ba
    move/from16 v4, p4

    goto :goto_4d
.end method

.method private drawText(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Controls$State;FFLjava/lang/String;Ljava/lang/String;ZFIF)F
    .registers 25

    .prologue
    .line 346
    invoke-virtual {p2}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v12

    .line 347
    const/high16 v1, 0x40a00000    # 5.0f

    mul-float/2addr v1, v12

    add-float v5, p5, v1

    .line 348
    const/4 v1, 0x0

    .line 349
    if-eqz p7, :cond_a0

    .line 350
    const v1, 0x416a8f5c    # 14.66f

    const/16 v2, 0x1f4

    move/from16 v0, p10

    invoke-virtual {p2, v1, v2, v0}, Ldev/flexy/controlcenter/CCView;->text(FII)Landroid/text/TextPaint;

    move-result-object v1

    .line 351
    move-object/from16 v0, p7

    invoke-virtual {v1, v0}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v1

    move v11, v1

    .line 353
    :goto_1e
    if-eqz p7, :cond_95

    const v1, 0x4089999a    # 4.3f

    mul-float/2addr v1, v12

    add-float/2addr v1, v11

    move v2, v1

    .line 354
    :goto_26
    if-eqz p8, :cond_98

    move-object/from16 v0, p3

    invoke-static {v0, v12}, Ldev/flexy/controlcenter/StatusRow;->tailWidth(Ldev/flexy/controlcenter/Controls$State;F)F

    move-result v1

    :goto_2e
    add-float/2addr v1, v2

    .line 355
    const/high16 v2, 0x42f00000    # 120.0f

    mul-float/2addr v2, v12

    const/high16 v3, 0x41c00000    # 24.0f

    mul-float/2addr v3, v12

    sub-float v4, p9, p4

    sub-float v1, v4, v1

    invoke-static {v3, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->min(FF)F

    move-result v9

    .line 356
    const/4 v2, 0x0

    .line 357
    if-eqz p6, :cond_9d

    invoke-virtual/range {p6 .. p6}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_9d

    .line 358
    const v6, 0x416a8f5c    # 14.66f

    const/16 v7, 0x1f4

    const/4 v10, 0x1

    move-object v1, p2

    move-object v2, p1

    move-object/from16 v3, p6

    move/from16 v4, p4

    move/from16 v8, p10

    invoke-virtual/range {v1 .. v10}, Ldev/flexy/controlcenter/CCView;->drawText(Landroid/graphics/Canvas;Ljava/lang/CharSequence;FFFIIFZ)F

    move-result v1

    add-float v1, v1, p4

    .line 359
    if-eqz p7, :cond_65

    const v2, 0x4089999a    # 4.3f

    mul-float/2addr v2, v12

    add-float/2addr v1, v2

    .line 360
    :cond_65
    const/4 v2, 0x1

    move v3, v1

    .line 362
    :goto_67
    if-eqz p7, :cond_9a

    .line 363
    const v1, 0x416a8f5c    # 14.66f

    const/16 v2, 0x1f4

    move/from16 v0, p10

    invoke-virtual {p2, v1, v2, v0}, Ldev/flexy/controlcenter/CCView;->text(FII)Landroid/text/TextPaint;

    move-result-object v1

    .line 364
    move-object/from16 v0, p7

    invoke-virtual {p1, v0, v3, v5, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 365
    add-float v5, v3, v11

    .line 366
    const/4 v1, 0x1

    .line 368
    :goto_7c
    if-eqz v1, :cond_83

    const v1, 0x40966666    # 4.7f

    mul-float/2addr v1, v12

    add-float/2addr v5, v1

    .line 369
    :cond_83
    if-eqz p8, :cond_94

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object/from16 v4, p3

    move/from16 v6, p5

    move/from16 v7, p10

    move/from16 v8, p11

    invoke-direct/range {v1 .. v8}, Ldev/flexy/controlcenter/StatusRow;->drawTail(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Controls$State;FFIF)F

    move-result v5

    .line 370
    :cond_94
    return v5

    .line 353
    :cond_95
    const/4 v1, 0x0

    move v2, v1

    goto :goto_26

    .line 354
    :cond_98
    const/4 v1, 0x0

    goto :goto_2e

    :cond_9a
    move v1, v2

    move v5, v3

    goto :goto_7c

    :cond_9d
    move/from16 v3, p4

    goto :goto_67

    :cond_a0
    move v11, v1

    goto/16 :goto_1e
.end method

.method private headphones()Z
    .registers 3

    .prologue
    .line 287
    :try_start_0
    invoke-static {}, Ldev/flexy/controlcenter/MediaRoute;->glyph()Ljava/lang/String;
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3} :catch_32

    move-result-object v0

    .line 291
    :goto_4
    iget-object v1, p0, Ldev/flexy/controlcenter/StatusRow;->routeOf:Ljava/lang/String;

    if-eq v0, v1, :cond_2f

    .line 292
    iput-object v0, p0, Ldev/flexy/controlcenter/StatusRow;->routeOf:Ljava/lang/String;

    .line 293
    if-eqz v0, :cond_35

    const-string v1, "headphones"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2c

    const-string v1, "media.earbuds"

    .line 294
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2c

    const-string v1, "media.airpods"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2c

    const-string v1, "media.beats"

    .line 295
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_35

    :cond_2c
    const/4 v0, 0x1

    :goto_2d
    iput-boolean v0, p0, Ldev/flexy/controlcenter/StatusRow;->routeHeadphones:Z

    .line 297
    :cond_2f
    iget-boolean v0, p0, Ldev/flexy/controlcenter/StatusRow;->routeHeadphones:Z

    return v0

    .line 288
    :catch_32
    move-exception v0

    .line 289
    const/4 v0, 0x0

    goto :goto_4

    .line 295
    :cond_35
    const/4 v0, 0x0

    goto :goto_2d
.end method

.method private measureInk(Landroid/text/TextPaint;Ljava/lang/String;)V
    .registers 11

    .prologue
    const/4 v7, 0x0

    .line 495
    iget-object v0, p0, Ldev/flexy/controlcenter/StatusRow;->inkOf:Ljava/lang/String;

    if-ne p2, v0, :cond_18

    invoke-virtual {p1}, Landroid/text/TextPaint;->getTextSize()F

    move-result v0

    iget v1, p0, Ldev/flexy/controlcenter/StatusRow;->inkSize:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_18

    invoke-virtual {p1}, Landroid/text/TextPaint;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v0

    iget-object v1, p0, Ldev/flexy/controlcenter/StatusRow;->inkFace:Landroid/graphics/Typeface;

    if-ne v0, v1, :cond_18

    .line 506
    :cond_17
    :goto_17
    return-void

    .line 496
    :cond_18
    iput-object p2, p0, Ldev/flexy/controlcenter/StatusRow;->inkOf:Ljava/lang/String;

    .line 497
    invoke-virtual {p1}, Landroid/text/TextPaint;->getTextSize()F

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/StatusRow;->inkSize:F

    .line 498
    invoke-virtual {p1}, Landroid/text/TextPaint;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Ldev/flexy/controlcenter/StatusRow;->inkFace:Landroid/graphics/Typeface;

    .line 500
    const/4 v2, 0x0

    :try_start_27
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    iget-object v6, p0, Ldev/flexy/controlcenter/StatusRow;->inkPath:Landroid/graphics/Path;

    move-object v0, p1

    move-object v1, p2

    invoke-virtual/range {v0 .. v6}, Landroid/text/TextPaint;->getTextPath(Ljava/lang/String;IIFFLandroid/graphics/Path;)V

    .line 501
    iget-object v0, p0, Ldev/flexy/controlcenter/StatusRow;->inkPath:Landroid/graphics/Path;

    iget-object v1, p0, Ldev/flexy/controlcenter/StatusRow;->ink:Landroid/graphics/RectF;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->computeBounds(Landroid/graphics/RectF;Z)V
    :try_end_3c
    .catch Ljava/lang/Throwable; {:try_start_27 .. :try_end_3c} :catch_4e

    .line 505
    :goto_3c
    iget-object v0, p0, Ldev/flexy/controlcenter/StatusRow;->ink:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_17

    iget-object v0, p0, Ldev/flexy/controlcenter/StatusRow;->ink:Landroid/graphics/RectF;

    invoke-virtual {p1, p2}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v1

    invoke-virtual {v0, v7, v7, v1, v7}, Landroid/graphics/RectF;->set(FFFF)V

    goto :goto_17

    .line 502
    :catch_4e
    move-exception v0

    .line 503
    iget-object v0, p0, Ldev/flexy/controlcenter/StatusRow;->ink:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->setEmpty()V

    goto :goto_3c
.end method

.method private static register()V
    .registers 5

    .prologue
    const/4 v1, 0x1

    .line 185
    sget-boolean v0, Ldev/flexy/controlcenter/StatusRow;->registered:Z

    if-eqz v0, :cond_6

    .line 193
    :goto_5
    return-void

    .line 186
    :cond_6
    sput-boolean v1, Ldev/flexy/controlcenter/StatusRow;->registered:Z

    .line 188
    :try_start_8
    const-string v0, "status.alarm"

    const/4 v1, 0x1

    const-string v2, "M524.52-457.13v-138.35q0-18.69-12.91-31.61Q498.7-640 480-640t-31.61 12.91q-12.91 12.92-12.91 31.61v153.91q0 10.83 3.85 20.31 3.84 9.48 11.54 17.17l105.22 105.22q12.69 12.7 31.67 12.41 18.98-.28 31.67-12.97 12.7-12.7 12.7-31.68t-12.7-31.67l-94.91-94.35ZM480-60.78q-78.39 0-147.57-29.91-69.17-29.92-120.5-81.24-51.32-51.33-81.24-120.5-29.91-69.18-29.91-147.57 0-78.39 29.91-147.57 29.92-69.17 81.24-120.5 51.33-51.32 120.5-81.24 69.18-29.91 147.57-29.91 78.39 0 147.57 29.91 69.17 29.92 120.5 81.24 51.32 51.33 81.24 120.5 29.91 69.18 29.91 147.57 0 78.39-29.91 147.57-29.92 69.17-81.24 120.5-51.33 51.32-120.5 81.24Q558.39-60.78 480-60.78ZM61.09-673.09q-12.7-12.69-12.42-31.39.29-18.69 12.98-31.39L184.7-858.91q12.69-12.7 31.1-12.7 18.42 0 31.11 12.7 12.7 12.69 12.7 31.39 0 18.69-12.7 31.39L123.87-673.09q-12.7 12.7-31.39 12.7-18.7 0-31.39-12.7Zm837.82 0q-12.69 12.7-31.39 12.7-18.69 0-31.39-12.7L713.09-796.13q-12.7-12.7-12.7-31.39 0-18.7 12.7-31.39 12.69-12.7 31.39-12.42 18.69.29 31.39 12.98L898.91-735.3q12.7 12.69 12.7 31.1 0 18.42-12.7 31.11Z"

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/GlyphData;->add(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;F)V

    .line 189
    const-string v0, "status.alarm"

    const-string v1, "alarm.fill"

    const v2, 0x10042e

    invoke-static {v0, v1, v2}, Ldev/flexy/controlcenter/Symbols;->add(Ljava/lang/String;Ljava/lang/String;I)V
    :try_end_1c
    .catch Ljava/lang/Throwable; {:try_start_8 .. :try_end_1c} :catch_1d

    goto :goto_5

    .line 190
    :catch_1d
    move-exception v0

    .line 191
    const-string v1, "status glyphs"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_5
.end method

.method private static tailWidth(Ldev/flexy/controlcenter/Controls$State;F)F
    .registers 5

    .prologue
    .line 375
    const/4 v0, 0x0

    .line 376
    iget-boolean v1, p0, Ldev/flexy/controlcenter/Controls$State;->wifi:Z

    if-eqz v1, :cond_14

    iget-boolean v1, p0, Ldev/flexy/controlcenter/Controls$State;->wifiConnected:Z

    if-eqz v1, :cond_14

    sget-object v1, Ldev/flexy/controlcenter/StatusRow;->STATUS_INK_WIFI:[F

    const/4 v2, 0x0

    aget v1, v1, v2

    const v2, 0x40966666    # 4.7f

    add-float/2addr v1, v2

    mul-float/2addr v1, p1

    add-float/2addr v0, v1

    .line 377
    :cond_14
    iget-boolean v1, p0, Ldev/flexy/controlcenter/Controls$State;->vpn:Z

    if-eqz v1, :cond_1d

    const v1, 0x41e1999a    # 28.2f

    mul-float/2addr v1, p1

    add-float/2addr v0, v1

    .line 378
    :cond_1d
    return v0
.end method

.method static twoLines(Ldev/flexy/controlcenter/Controls$State;)Z
    .registers 2

    .prologue
    .line 175
    if-eqz p0, :cond_12

    iget-boolean v0, p0, Ldev/flexy/controlcenter/Controls$State;->hasSim:Z

    if-eqz v0, :cond_12

    iget-boolean v0, p0, Ldev/flexy/controlcenter/Controls$State;->airplane:Z

    if-nez v0, :cond_12

    invoke-virtual {p0}, Ldev/flexy/controlcenter/Controls$State;->dual()Z

    move-result v0

    if-eqz v0, :cond_12

    const/4 v0, 0x1

    :goto_11
    return v0

    :cond_12
    const/4 v0, 0x0

    goto :goto_11
.end method

.method private static type(Ldev/flexy/controlcenter/Controls$State;Z)Ljava/lang/String;
    .registers 3

    .prologue
    .line 302
    iget-boolean v0, p0, Ldev/flexy/controlcenter/Controls$State;->data:Z

    if-eqz v0, :cond_e

    iget-boolean v0, p0, Ldev/flexy/controlcenter/Controls$State;->airplane:Z

    if-nez v0, :cond_e

    iget-boolean v0, p0, Ldev/flexy/controlcenter/Controls$State;->wifiConnected:Z

    if-nez v0, :cond_e

    if-nez p1, :cond_10

    :cond_e
    const/4 v0, 0x0

    .line 303
    :goto_f
    return-object v0

    :cond_10
    invoke-static {}, Ldev/flexy/controlcenter/ConnTelephony;->label()Ljava/lang/String;

    move-result-object v0

    goto :goto_f
.end method


# virtual methods
.method draw(Landroid/graphics/Canvas;Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    .registers 42

    .prologue
    .line 212
    sget-object v4, Ldev/flexy/controlcenter/Controls;->now:Ldev/flexy/controlcenter/Controls$State;

    .line 213
    invoke-virtual/range {p3 .. p3}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v36

    .line 214
    invoke-virtual/range {p3 .. p3}, Ldev/flexy/controlcenter/CCView;->landscape()Z

    move-result v23

    .line 215
    const/4 v1, -0x1

    move/from16 v0, p4

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v8

    .line 216
    invoke-static {v4}, Ldev/flexy/controlcenter/StatusRow;->twoLines(Ldev/flexy/controlcenter/Controls$State;)Z

    move-result v24

    .line 217
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/StatusRow;->headphones()Z

    move-result v14

    .line 218
    if-nez v14, :cond_1f

    iget-boolean v1, v4, Ldev/flexy/controlcenter/Controls$State;->alarm:Z

    if-eqz v1, :cond_cc

    :cond_1f
    const/4 v1, 0x1

    move v9, v1

    .line 220
    :goto_21
    if-eqz v24, :cond_d0

    invoke-virtual/range {p3 .. p3}, Ldev/flexy/controlcenter/CCView;->statusTwoLines()Z

    move-result v1

    if-eqz v1, :cond_d0

    const/4 v1, 0x1

    move/from16 v35, v1

    .line 221
    :goto_2c
    invoke-virtual/range {p3 .. p3}, Ldev/flexy/controlcenter/CCView;->statusRowY()F

    move-result v6

    .line 222
    const/high16 v1, 0x41ac0000    # 21.5f

    mul-float v1, v1, v36

    add-float v13, v6, v1

    .line 225
    if-eqz v23, :cond_d5

    invoke-virtual/range {p3 .. p3}, Ldev/flexy/controlcenter/CCView;->gridRight()F

    move-result v1

    const v2, 0x40933333    # 4.6f

    mul-float v2, v2, v36

    sub-float v5, v1, v2

    :goto_43
    move-object/from16 v1, p0

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move/from16 v7, p4

    .line 227
    invoke-direct/range {v1 .. v8}, Ldev/flexy/controlcenter/StatusRow;->drawRight(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Controls$State;FFFI)F

    move-result v1

    .line 229
    if-eqz v9, :cond_68

    .line 230
    if-eqz v35, :cond_e0

    .line 231
    const v2, 0x3fc51eb8    # 1.54f

    mul-float v2, v2, v36

    sub-float v12, v5, v2

    iget-boolean v15, v4, Ldev/flexy/controlcenter/Controls$State;->alarm:Z

    move-object/from16 v9, p0

    move-object/from16 v10, p2

    move-object/from16 v11, p3

    move/from16 v16, v8

    invoke-direct/range {v9 .. v16}, Ldev/flexy/controlcenter/StatusRow;->drawExtras(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FFZZI)F

    move-result v5

    .line 238
    :cond_68
    :goto_68
    const/high16 v2, 0x41200000    # 10.0f

    mul-float v2, v2, v36

    sub-float v18, v1, v2

    .line 239
    if-eqz v35, :cond_fc

    const/high16 v1, 0x41200000    # 10.0f

    mul-float v1, v1, v36

    sub-float v1, v5, v1

    move v2, v1

    .line 242
    :goto_77
    if-eqz v23, :cond_100

    invoke-virtual/range {p3 .. p3}, Ldev/flexy/controlcenter/CCView;->gridLeft()F

    move-result v1

    const v3, 0x40b9999a    # 5.8f

    mul-float v3, v3, v36

    add-float v23, v1, v3

    .line 243
    :goto_84
    iget-boolean v1, v4, Ldev/flexy/controlcenter/Controls$State;->airplane:Z

    if-eqz v1, :cond_10b

    .line 244
    const-string v10, "airplane"

    sget-object v1, Ldev/flexy/controlcenter/StatusRow;->STATUS_INK_AIRPLANE:[F

    const/4 v2, 0x0

    aget v1, v1, v2

    mul-float v1, v1, v36

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    add-float v11, v23, v1

    sget-object v1, Ldev/flexy/controlcenter/StatusRow;->STATUS_INK_AIRPLANE:[F

    const/4 v2, 0x0

    aget v1, v1, v2

    mul-float v13, v1, v36

    sget-object v1, Ldev/flexy/controlcenter/StatusRow;->STATUS_INK_AIRPLANE:[F

    const/4 v2, 0x1

    aget v1, v1, v2

    mul-float v14, v1, v36

    const/high16 v1, 0x41800000    # 16.0f

    mul-float v15, v1, v36

    move-object/from16 v9, p1

    move v12, v6

    move/from16 v16, v8

    invoke-static/range {v9 .. v16}, Ldev/flexy/controlcenter/Glyphs;->drawInk(Landroid/graphics/Canvas;Ljava/lang/String;FFFFFI)V

    .line 247
    sget-object v1, Ldev/flexy/controlcenter/StatusRow;->STATUS_INK_AIRPLANE:[F

    const/4 v2, 0x0

    aget v1, v1, v2

    const v2, 0x40966666    # 4.7f

    add-float/2addr v1, v2

    mul-float v1, v1, v36

    add-float v13, v23, v1

    move-object/from16 v9, p0

    move-object/from16 v10, p1

    move-object/from16 v11, p3

    move-object v12, v4

    move v14, v6

    move v15, v8

    move/from16 v16, p4

    invoke-direct/range {v9 .. v16}, Ldev/flexy/controlcenter/StatusRow;->drawTail(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Controls$State;FFIF)F

    .line 281
    :goto_cb
    return-void

    .line 218
    :cond_cc
    const/4 v1, 0x0

    move v9, v1

    goto/16 :goto_21

    .line 220
    :cond_d0
    const/4 v1, 0x0

    move/from16 v35, v1

    goto/16 :goto_2c

    .line 226
    :cond_d5
    const v1, 0x43af91ec

    move-object/from16 v0, p3

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/CCView;->sx(F)F

    move-result v5

    goto/16 :goto_43

    .line 234
    :cond_e0
    const/high16 v2, 0x40b00000    # 5.5f

    mul-float v2, v2, v36

    sub-float v18, v1, v2

    iget-boolean v0, v4, Ldev/flexy/controlcenter/Controls$State;->alarm:Z

    move/from16 v21, v0

    move-object/from16 v15, p0

    move-object/from16 v16, p2

    move-object/from16 v17, p3

    move/from16 v19, v6

    move/from16 v20, v14

    move/from16 v22, v8

    invoke-direct/range {v15 .. v22}, Ldev/flexy/controlcenter/StatusRow;->drawExtras(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FFZZI)F

    move-result v1

    goto/16 :goto_68

    :cond_fc
    move/from16 v2, v18

    .line 239
    goto/16 :goto_77

    .line 242
    :cond_100
    const v1, 0x422b7ae1    # 42.87f

    move-object/from16 v0, p3

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/CCView;->sx(F)F

    move-result v23

    goto/16 :goto_84

    .line 248
    :cond_10b
    iget-boolean v1, v4, Ldev/flexy/controlcenter/Controls$State;->hasSim:Z

    if-nez v1, :cond_17f

    .line 251
    const v1, 0x40533333    # 3.3f

    mul-float v2, v1, v36

    .line 252
    const/4 v1, -0x1

    const v3, 0x3e8f5c29    # 0.28f

    mul-float v3, v3, p4

    invoke-static {v1, v3}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v14

    .line 253
    const/4 v1, 0x0

    :goto_11f
    const/4 v3, 0x4

    if-ge v1, v3, :cond_144

    .line 254
    const/high16 v3, 0x40000000    # 2.0f

    div-float v3, v2, v3

    add-float v3, v3, v23

    int-to-float v5, v1

    const/high16 v7, 0x40b00000    # 5.5f

    mul-float/2addr v5, v7

    mul-float v5, v5, v36

    add-float v11, v3, v5

    const/high16 v3, 0x40600000    # 3.5f

    mul-float v3, v3, v36

    add-float v12, v6, v3

    const/high16 v3, 0x40000000    # 2.0f

    div-float v13, v2, v3

    move-object/from16 v9, p3

    move-object/from16 v10, p1

    invoke-virtual/range {v9 .. v14}, Ldev/flexy/controlcenter/CCView;->fillCircle(Landroid/graphics/Canvas;FFFI)V

    .line 253
    add-int/lit8 v1, v1, 0x1

    goto :goto_11f

    .line 257
    :cond_144
    const/high16 v1, 0x41cc0000    # 25.5f

    mul-float v1, v1, v36

    add-float v12, v23, v1

    .line 258
    sget-object v11, Ldev/flexy/controlcenter/Text;->NO_SIM_SHORT:Ljava/lang/String;

    const/high16 v1, 0x40a00000    # 5.0f

    mul-float v1, v1, v36

    add-float v13, v6, v1

    const v14, 0x416a8f5c    # 14.66f

    const/16 v15, 0x1f4

    const/high16 v1, 0x42f00000    # 120.0f

    mul-float v17, v1, v36

    const/16 v18, 0x1

    move-object/from16 v9, p3

    move-object/from16 v10, p1

    move/from16 v16, v8

    invoke-virtual/range {v9 .. v18}, Ldev/flexy/controlcenter/CCView;->drawText(Landroid/graphics/Canvas;Ljava/lang/CharSequence;FFFIIFZ)F

    move-result v1

    const v2, 0x40966666    # 4.7f

    mul-float v2, v2, v36

    add-float/2addr v1, v2

    add-float v13, v12, v1

    move-object/from16 v9, p0

    move-object/from16 v10, p1

    move-object/from16 v11, p3

    move-object v12, v4

    move v14, v6

    move v15, v8

    move/from16 v16, p4

    .line 260
    invoke-direct/range {v9 .. v16}, Ldev/flexy/controlcenter/StatusRow;->drawTail(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Controls$State;FFIF)F

    goto/16 :goto_cb

    .line 261
    :cond_17f
    if-nez v24, :cond_1c3

    .line 262
    iget-boolean v1, v4, Ldev/flexy/controlcenter/Controls$State;->inService:Z

    if-eqz v1, :cond_1c1

    const/4 v1, 0x0

    const/4 v2, 0x4

    iget v3, v4, Ldev/flexy/controlcenter/Controls$State;->cellLevel:I

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v14

    :goto_191
    move-object/from16 v9, p0

    move-object/from16 v10, p1

    move-object/from16 v11, p3

    move/from16 v12, v23

    move v13, v6

    move/from16 v15, p4

    .line 263
    invoke-direct/range {v9 .. v15}, Ldev/flexy/controlcenter/StatusRow;->drawBars(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FFIF)V

    .line 264
    const v1, 0x41c570a3    # 24.679998f

    mul-float v1, v1, v36

    add-float v13, v23, v1

    .line 265
    iget-object v15, v4, Ldev/flexy/controlcenter/Controls$State;->carrier:Ljava/lang/String;

    iget-boolean v1, v4, Ldev/flexy/controlcenter/Controls$State;->inService:Z

    invoke-static {v4, v1}, Ldev/flexy/controlcenter/StatusRow;->type(Ldev/flexy/controlcenter/Controls$State;Z)Ljava/lang/String;

    move-result-object v16

    const/16 v17, 0x1

    move-object/from16 v9, p0

    move-object/from16 v10, p1

    move-object/from16 v11, p3

    move-object v12, v4

    move v14, v6

    move/from16 v19, v8

    move/from16 v20, p4

    invoke-direct/range {v9 .. v20}, Ldev/flexy/controlcenter/StatusRow;->drawText(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Controls$State;FFLjava/lang/String;Ljava/lang/String;ZFIF)F

    goto/16 :goto_cb

    .line 262
    :cond_1c1
    const/4 v14, 0x0

    goto :goto_191

    .line 268
    :cond_1c3
    iget v1, v4, Ldev/flexy/controlcenter/Controls$State;->dataSub:I

    iget v3, v4, Ldev/flexy/controlcenter/Controls$State;->subB:I

    if-ne v1, v3, :cond_229

    const/4 v1, 0x1

    .line 270
    :goto_1ca
    iget v0, v4, Ldev/flexy/controlcenter/Controls$State;->slotA:I

    move/from16 v25, v0

    const/16 v26, 0x0

    iget v0, v4, Ldev/flexy/controlcenter/Controls$State;->levelA:I

    move/from16 v27, v0

    iget-boolean v0, v4, Ldev/flexy/controlcenter/Controls$State;->serviceA:Z

    move/from16 v28, v0

    iget-object v0, v4, Ldev/flexy/controlcenter/Controls$State;->carrierA:Ljava/lang/String;

    move-object/from16 v29, v0

    iget v0, v4, Ldev/flexy/controlcenter/Controls$State;->subA:I

    move/from16 v30, v0

    .line 271
    if-eqz v35, :cond_22e

    if-nez v1, :cond_22b

    const/16 v31, 0x1

    :goto_1e6
    move-object/from16 v19, p0

    move-object/from16 v20, p1

    move-object/from16 v21, p3

    move-object/from16 v22, v4

    move/from16 v24, v6

    move/from16 v32, v18

    move/from16 v33, v8

    move/from16 v34, p4

    .line 270
    invoke-direct/range {v19 .. v34}, Ldev/flexy/controlcenter/StatusRow;->drawSim(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Controls$State;FFIIIZLjava/lang/String;IZFIF)F

    move-result v3

    .line 272
    if-eqz v35, :cond_231

    .line 273
    iget v0, v4, Ldev/flexy/controlcenter/Controls$State;->slotB:I

    move/from16 v25, v0

    const/16 v26, 0x1

    iget v0, v4, Ldev/flexy/controlcenter/Controls$State;->levelB:I

    move/from16 v27, v0

    iget-boolean v0, v4, Ldev/flexy/controlcenter/Controls$State;->serviceB:Z

    move/from16 v28, v0

    iget-object v0, v4, Ldev/flexy/controlcenter/Controls$State;->carrierB:Ljava/lang/String;

    move-object/from16 v29, v0

    iget v0, v4, Ldev/flexy/controlcenter/Controls$State;->subB:I

    move/from16 v30, v0

    move-object/from16 v19, p0

    move-object/from16 v20, p1

    move-object/from16 v21, p3

    move-object/from16 v22, v4

    move/from16 v24, v13

    move/from16 v31, v1

    move/from16 v32, v2

    move/from16 v33, v8

    move/from16 v34, p4

    invoke-direct/range {v19 .. v34}, Ldev/flexy/controlcenter/StatusRow;->drawSim(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Controls$State;FFIIIZLjava/lang/String;IZFIF)F

    goto/16 :goto_cb

    .line 268
    :cond_229
    const/4 v1, 0x0

    goto :goto_1ca

    .line 271
    :cond_22b
    const/16 v31, 0x0

    goto :goto_1e6

    :cond_22e
    const/16 v31, 0x0

    goto :goto_1e6

    .line 276
    :cond_231
    const v1, 0x40c9999a    # 6.3f

    mul-float v1, v1, v36

    add-float v23, v3, v1

    iget v0, v4, Ldev/flexy/controlcenter/Controls$State;->slotB:I

    move/from16 v25, v0

    const/16 v26, 0x1

    iget v0, v4, Ldev/flexy/controlcenter/Controls$State;->levelB:I

    move/from16 v27, v0

    iget-boolean v0, v4, Ldev/flexy/controlcenter/Controls$State;->serviceB:Z

    move/from16 v28, v0

    iget-object v0, v4, Ldev/flexy/controlcenter/Controls$State;->carrierB:Ljava/lang/String;

    move-object/from16 v29, v0

    iget v0, v4, Ldev/flexy/controlcenter/Controls$State;->subB:I

    move/from16 v30, v0

    const/16 v31, 0x0

    move-object/from16 v19, p0

    move-object/from16 v20, p1

    move-object/from16 v21, p3

    move-object/from16 v22, v4

    move/from16 v24, v6

    move/from16 v32, v18

    move/from16 v33, v8

    move/from16 v34, p4

    invoke-direct/range {v19 .. v34}, Ldev/flexy/controlcenter/StatusRow;->drawSim(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Controls$State;FFIIIZLjava/lang/String;IZFIF)F

    move-result v13

    move-object/from16 v9, p0

    move-object/from16 v10, p1

    move-object/from16 v11, p3

    move-object v12, v4

    move v14, v6

    move v15, v8

    move/from16 v16, p4

    .line 278
    invoke-direct/range {v9 .. v16}, Ldev/flexy/controlcenter/StatusRow;->drawTail(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Controls$State;FFIF)F

    goto/16 :goto_cb
.end method

.method draw(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    .registers 4

    .prologue
    .line 201
    invoke-virtual {p0, p1, p1, p2, p3}, Ldev/flexy/controlcenter/StatusRow;->draw(Landroid/graphics/Canvas;Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V

    .line 202
    return-void
.end method

.method languageChanged()V
    .registers 2

    .prologue
    .line 197
    const/4 v0, 0x0

    iput-object v0, p0, Ldev/flexy/controlcenter/StatusRow;->pctText:Ljava/lang/String;

    .line 198
    return-void
.end method
