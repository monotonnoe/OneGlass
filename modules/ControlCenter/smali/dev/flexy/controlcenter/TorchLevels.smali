.class final Ldev/flexy/controlcenter/TorchLevels;
.super Ljava/lang/Object;
.source "TorchLevels.java"


# static fields
.field private static final FILL:I = -0x7000001

.field private static final HW:[I

.field private static final LINE_DARK:F = 0.14f

.field private static final LINE_LIGHT:F = 0.13f

.field private static final OFF_STEP:F = 0.135f

.field private static final SEGMENTS:I = 0x5

.field static final STEPS:I = 0x4


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 27
    const/4 v0, 0x4

    const/4 v1, 0x5

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x2

    filled-new-array {v2, v3, v4, v0, v1}, [I

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/TorchLevels;->HW:[I

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    return-void
.end method

.method static draw(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;FIZF)V
    .registers 28

    .line 76
    move-object/from16 v0, p1

    move-object/from16 v1, p2

    if-nez p5, :cond_c

    .line 77
    const v2, 0x3ecccccd    # 0.4f

    mul-float v2, v2, p3

    goto :goto_e

    .line 76
    :cond_c
    move/from16 v2, p3

    .line 79
    :goto_e
    const v3, 0x3a83126f    # 0.001f

    cmpg-float v4, v2, v3

    if-gtz v4, :cond_16

    .line 80
    return-void

    .line 82
    :cond_16
    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->height()F

    move-result v4

    const/high16 v5, 0x40a00000    # 5.0f

    div-float/2addr v4, v5

    .line 83
    invoke-static/range {p4 .. p4}, Ldev/flexy/controlcenter/TorchLevels;->step(I)I

    move-result v5

    .line 84
    iget v6, v1, Landroid/graphics/RectF;->left:F

    const/high16 v7, 0x3f800000    # 1.0f

    sub-float v9, v6, v7

    iget v6, v1, Landroid/graphics/RectF;->bottom:F

    sub-float v10, v6, v4

    iget v6, v1, Landroid/graphics/RectF;->right:F

    add-float v11, v6, v7

    iget v6, v1, Landroid/graphics/RectF;->bottom:F

    add-float v12, v6, v7

    const v6, 0x3e0a3d71    # 0.135f

    mul-float/2addr v6, v2

    const/4 v14, -0x1

    invoke-static {v14, v6}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v6

    invoke-virtual {v0, v6}, Ldev/flexy/controlcenter/CCView;->flat(I)Landroid/graphics/Paint;

    move-result-object v13

    move-object/from16 v8, p0

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 85
    if-lez v5, :cond_6b

    .line 86
    iget v6, v1, Landroid/graphics/RectF;->left:F

    sub-float v9, v6, v7

    iget v6, v1, Landroid/graphics/RectF;->bottom:F

    add-int/lit8 v8, v5, 0x1

    int-to-float v8, v8

    mul-float/2addr v8, v4

    sub-float v10, v6, v8

    iget v6, v1, Landroid/graphics/RectF;->right:F

    add-float v11, v6, v7

    iget v6, v1, Landroid/graphics/RectF;->bottom:F

    sub-float v12, v6, v4

    const v6, -0x7000001

    invoke-static {v6, v2}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v6

    invoke-virtual {v0, v6}, Ldev/flexy/controlcenter/CCView;->flat(I)Landroid/graphics/Paint;

    move-result-object v13

    move-object/from16 v8, p0

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 88
    :cond_6b
    mul-float v2, v2, p6

    .line 89
    cmpg-float v3, v2, v3

    if-gtz v3, :cond_72

    .line 90
    return-void

    .line 92
    :cond_72
    invoke-virtual/range {p1 .. p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v3

    invoke-static {v7, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v3, v6

    .line 93
    const/4 v6, 0x2

    :goto_7e
    const/4 v8, 0x4

    if-gt v6, v8, :cond_c5

    .line 95
    add-int/lit8 v8, v6, -0x1

    const/4 v9, 0x0

    const/4 v10, 0x1

    if-gt v8, v5, :cond_89

    move v8, v10

    goto :goto_8a

    :cond_89
    move v8, v9

    .line 96
    :goto_8a
    if-gt v6, v5, :cond_8d

    move v9, v10

    .line 98
    :cond_8d
    if-eqz v8, :cond_9c

    if-eqz v9, :cond_9c

    .line 99
    const v8, 0x3e0f5c29    # 0.14f

    mul-float/2addr v8, v2

    const/high16 v9, -0x1000000

    invoke-static {v9, v8}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v8

    goto :goto_a8

    .line 100
    :cond_9c
    if-nez v8, :cond_c2

    if-nez v9, :cond_c2

    .line 101
    const v8, 0x3e051eb8    # 0.13f

    mul-float/2addr v8, v2

    invoke-static {v14, v8}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v8

    .line 105
    :goto_a8
    iget v9, v1, Landroid/graphics/RectF;->bottom:F

    int-to-float v10, v6

    mul-float/2addr v10, v4

    sub-float/2addr v9, v10

    .line 106
    iget v10, v1, Landroid/graphics/RectF;->left:F

    sub-float v16, v10, v7

    sub-float v17, v9, v3

    iget v10, v1, Landroid/graphics/RectF;->right:F

    add-float v18, v10, v7

    add-float v19, v9, v3

    invoke-virtual {v0, v8}, Ldev/flexy/controlcenter/CCView;->flat(I)Landroid/graphics/Paint;

    move-result-object v20

    move-object/from16 v15, p0

    invoke-virtual/range {v15 .. v20}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 93
    :cond_c2
    add-int/lit8 v6, v6, 0x1

    goto :goto_7e

    .line 108
    :cond_c5
    return-void
.end method

.method static fromTap(Landroid/graphics/RectF;F)I
    .registers 4

    .line 64
    invoke-virtual {p0}, Landroid/graphics/RectF;->height()F

    move-result v0

    const/high16 v1, 0x40a00000    # 5.0f

    div-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 65
    iget p0, p0, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr p0, p1

    div-float/2addr p0, v0

    float-to-double p0, p0

    invoke-static {p0, p1}, Ljava/lang/Math;->floor(D)D

    move-result-wide p0

    double-to-int p0, p0

    .line 66
    const/4 p1, 0x4

    invoke-static {p1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 p1, 0x0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-static {p0}, Ldev/flexy/controlcenter/TorchLevels;->level(I)I

    move-result p0

    return p0
.end method

.method static fromValue(F)I
    .registers 2

    .line 59
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const/4 v0, 0x0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    const/high16 v0, 0x40800000    # 4.0f

    mul-float/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-static {p0}, Ldev/flexy/controlcenter/TorchLevels;->level(I)I

    move-result p0

    return p0
.end method

.method static level(I)I
    .registers 3

    .line 49
    sget-object v0, Ldev/flexy/controlcenter/TorchLevels;->HW:[I

    const/4 v1, 0x4

    invoke-static {v1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 v1, 0x0

    invoke-static {v1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    aget p0, v0, p0

    return p0
.end method

.method static snap(Ldev/flexy/controlcenter/Glass$Spring;FFF)V
    .registers 4

    .line 71
    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 72
    return-void
.end method

.method static step(I)I
    .registers 2

    .line 38
    if-gtz p0, :cond_4

    .line 39
    const/4 p0, 0x0

    return p0

    .line 41
    :cond_4
    const/4 v0, 0x2

    if-gt p0, v0, :cond_8

    .line 42
    return p0

    .line 44
    :cond_8
    const/4 v0, 0x5

    if-lt p0, v0, :cond_d

    const/4 p0, 0x4

    goto :goto_e

    :cond_d
    const/4 p0, 0x3

    :goto_e
    return p0
.end method

.method static value(I)F
    .registers 2

    .line 54
    invoke-static {p0}, Ldev/flexy/controlcenter/TorchLevels;->step(I)I

    move-result p0

    int-to-float p0, p0

    const/high16 v0, 0x40800000    # 4.0f

    div-float/2addr p0, v0

    return p0
.end method
