.class final Ldev/flexy/controlcenter/ArtGlow;
.super Ljava/lang/Object;
.source "ArtGlow.java"


# static fields
.field private static final CLIP:Landroid/graphics/Path;

.field private static final CX:F = 0.25f

.field private static final CY:F = 0.15f

.field private static final IN:Landroid/graphics/RectF;

.field private static final M:Landroid/graphics/Matrix;

.field private static final PAINT:Landroid/graphics/Paint;

.field private static final PEAK:F = 0.65f

.field private static final STOPS:[F

.field private static final SX:F = 0.45f

.field private static final SY:F = 0.4f

.field private static colour:I

.field private static colourOf:Landroid/graphics/Bitmap;

.field private static shader:Landroid/graphics/RadialGradient;

.field private static shaderColour:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 27
    const/16 v0, 0xa

    new-array v0, v0, [F

    fill-array-data v0, :array_28

    sput-object v0, Ldev/flexy/controlcenter/ArtGlow;->STOPS:[F

    .line 31
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Ldev/flexy/controlcenter/ArtGlow;->PAINT:Landroid/graphics/Paint;

    .line 32
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/ArtGlow;->CLIP:Landroid/graphics/Path;

    .line 33
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/ArtGlow;->IN:Landroid/graphics/RectF;

    .line 34
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/ArtGlow;->M:Landroid/graphics/Matrix;

    return-void

    nop

    :array_28
    .array-data 4
        0x0
        0x3e800000    # 0.25f
        0x3f000000    # 0.5f
        0x3f400000    # 0.75f
        0x3f800000    # 1.0f
        0x3fa00000    # 1.25f
        0x3fc00000    # 1.5f
        0x3fe00000    # 1.75f
        0x40000000    # 2.0f
        0x40200000    # 2.5f
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    return-void
.end method

.method private static colourOf(Landroid/graphics/Bitmap;)I
    .registers 16

    .line 86
    sget-object v0, Ldev/flexy/controlcenter/ArtGlow;->colourOf:Landroid/graphics/Bitmap;

    if-ne p0, v0, :cond_7

    sget p0, Ldev/flexy/controlcenter/ArtGlow;->colour:I

    return p0

    .line 87
    :cond_7
    nop

    .line 88
    nop

    .line 89
    nop

    .line 90
    nop

    .line 93
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v0

    sget-object v1, Landroid/graphics/Bitmap$Config;->HARDWARE:Landroid/graphics/Bitmap$Config;

    const/4 v2, 0x0

    if-ne v0, v1, :cond_1b

    .line 94
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-virtual {p0, v0, v2}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_1c

    :cond_1b
    move-object v0, p0

    .line 95
    :goto_1c
    if-nez v0, :cond_21

    sget p0, Ldev/flexy/controlcenter/ArtGlow;->colour:I

    return p0

    .line 96
    :cond_21
    const/16 v1, 0x10

    const/4 v3, 0x1

    invoke-static {v0, v1, v1, v3}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 97
    if-eq v0, p0, :cond_2f

    if-eq v0, v3, :cond_2f

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 98
    :cond_2f
    const-wide/16 v4, 0x0

    move v0, v2

    move v10, v0

    move-wide v6, v4

    move-wide v8, v6

    :goto_35
    if-ge v0, v1, :cond_61

    .line 99
    move v11, v2

    :goto_38
    if-ge v11, v1, :cond_5e

    .line 100
    invoke-virtual {v3, v11, v0}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v12

    .line 101
    invoke-static {v12}, Landroid/graphics/Color;->alpha(I)I

    move-result v13

    const/16 v14, 0x80

    if-ge v13, v14, :cond_47

    goto :goto_5b

    .line 102
    :cond_47
    invoke-static {v12}, Landroid/graphics/Color;->red(I)I

    move-result v13

    int-to-long v13, v13

    add-long/2addr v4, v13

    .line 103
    invoke-static {v12}, Landroid/graphics/Color;->green(I)I

    move-result v13

    int-to-long v13, v13

    add-long/2addr v6, v13

    .line 104
    invoke-static {v12}, Landroid/graphics/Color;->blue(I)I

    move-result v12

    int-to-long v12, v12

    add-long/2addr v8, v12

    .line 105
    add-int/lit8 v10, v10, 0x1

    .line 99
    :goto_5b
    add-int/lit8 v11, v11, 0x1

    goto :goto_38

    .line 98
    :cond_5e
    add-int/lit8 v0, v0, 0x1

    goto :goto_35

    .line 108
    :cond_61
    if-eq v3, p0, :cond_66

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    .line 109
    :cond_66
    const/4 v0, 0x0

    if-lez v10, :cond_6d

    long-to-float v1, v4

    int-to-float v2, v10

    div-float/2addr v1, v2

    goto :goto_6e

    :cond_6d
    move v1, v0

    .line 110
    :goto_6e
    if-lez v10, :cond_74

    long-to-float v2, v6

    int-to-float v3, v10

    div-float/2addr v2, v3

    goto :goto_75

    :cond_74
    move v2, v0

    .line 111
    :goto_75
    if-lez v10, :cond_7a

    long-to-float v0, v8

    int-to-float v3, v10

    div-float/2addr v0, v3

    .line 112
    :cond_7a
    const v3, 0x3e991687    # 0.299f

    mul-float/2addr v3, v1

    const v4, 0x3f1645a2    # 0.587f

    mul-float/2addr v4, v2

    add-float/2addr v3, v4

    const v4, 0x3de978d5    # 0.114f

    mul-float/2addr v4, v0

    add-float/2addr v3, v4

    .line 113
    const/high16 v4, 0x430c0000    # 140.0f

    cmpl-float v5, v3, v4

    if-lez v5, :cond_92

    .line 114
    div-float/2addr v4, v3

    .line 115
    mul-float/2addr v1, v4

    .line 116
    mul-float/2addr v2, v4

    .line 117
    mul-float/2addr v0, v4

    .line 119
    :cond_92
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v1, v2, v0}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Ldev/flexy/controlcenter/ArtGlow;->colour:I

    .line 120
    sput-object p0, Ldev/flexy/controlcenter/ArtGlow;->colourOf:Landroid/graphics/Bitmap;

    .line 121
    sget p0, Ldev/flexy/controlcenter/ArtGlow;->colour:I

    return p0
.end method

.method static draw(Landroid/graphics/Canvas;Landroid/graphics/RectF;FF)V
    .registers 14

    .line 44
    if-eqz p1, :cond_125

    :try_start_2
    invoke-virtual {p1}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_125

    const v0, 0x3a83126f    # 0.001f

    cmpg-float v0, p3, v0

    if-gtz v0, :cond_11

    goto/16 :goto_125

    .line 45
    :cond_11
    invoke-static {}, Ldev/flexy/controlcenter/Media;->art()Landroid/graphics/Bitmap;

    move-result-object v0

    .line 46
    if-eqz v0, :cond_122

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-eqz v1, :cond_1f

    goto/16 :goto_122

    .line 47
    :cond_1f
    invoke-static {v0}, Ldev/flexy/controlcenter/ArtGlow;->colourOf(Landroid/graphics/Bitmap;)I

    move-result v0

    .line 48
    sget-object v1, Ldev/flexy/controlcenter/ArtGlow;->shader:Landroid/graphics/RadialGradient;

    const/4 v2, 0x0

    if-eqz v1, :cond_2c

    sget v1, Ldev/flexy/controlcenter/ArtGlow;->shaderColour:I

    if-eq v1, v0, :cond_9f

    .line 49
    :cond_2c
    sget-object v1, Ldev/flexy/controlcenter/ArtGlow;->STOPS:[F

    array-length v1, v1

    new-array v7, v1, [I

    .line 50
    const/4 v1, 0x0

    move v3, v1

    :goto_33
    sget-object v4, Ldev/flexy/controlcenter/ArtGlow;->STOPS:[F

    array-length v4, v4

    if-ge v3, v4, :cond_6d

    .line 51
    sget-object v4, Ldev/flexy/controlcenter/ArtGlow;->STOPS:[F

    aget v4, v4, v3

    neg-float v4, v4

    sget-object v5, Ldev/flexy/controlcenter/ArtGlow;->STOPS:[F

    aget v5, v5, v3

    mul-float/2addr v4, v5

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->exp(D)D

    move-result-wide v4

    double-to-float v4, v4

    .line 52
    sget-object v5, Ldev/flexy/controlcenter/ArtGlow;->STOPS:[F

    array-length v5, v5

    add-int/lit8 v5, v5, -0x1

    if-ne v3, v5, :cond_50

    move v4, v2

    .line 53
    :cond_50
    const v5, 0x4325c000    # 165.75f

    mul-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v0}, Landroid/graphics/Color;->red(I)I

    move-result v5

    .line 54
    invoke-static {v0}, Landroid/graphics/Color;->green(I)I

    move-result v6

    invoke-static {v0}, Landroid/graphics/Color;->blue(I)I

    move-result v8

    .line 53
    invoke-static {v4, v5, v6, v8}, Landroid/graphics/Color;->argb(IIII)I

    move-result v4

    aput v4, v7, v3

    .line 50
    add-int/lit8 v3, v3, 0x1

    goto :goto_33

    .line 56
    :cond_6d
    sget-object v3, Ldev/flexy/controlcenter/ArtGlow;->STOPS:[F

    array-length v3, v3

    new-array v8, v3, [F

    .line 57
    nop

    :goto_73
    if-ge v1, v3, :cond_88

    sget-object v4, Ldev/flexy/controlcenter/ArtGlow;->STOPS:[F

    aget v4, v4, v1

    sget-object v5, Ldev/flexy/controlcenter/ArtGlow;->STOPS:[F

    sget-object v6, Ldev/flexy/controlcenter/ArtGlow;->STOPS:[F

    array-length v6, v6

    add-int/lit8 v6, v6, -0x1

    aget v5, v5, v6

    div-float/2addr v4, v5

    aput v4, v8, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_73

    .line 58
    :cond_88
    new-instance v1, Landroid/graphics/RadialGradient;

    sget-object v3, Ldev/flexy/controlcenter/ArtGlow;->STOPS:[F

    sget-object v4, Ldev/flexy/controlcenter/ArtGlow;->STOPS:[F

    array-length v4, v4

    add-int/lit8 v4, v4, -0x1

    aget v6, v3, v4

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v3, v1

    invoke-direct/range {v3 .. v9}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    sput-object v1, Ldev/flexy/controlcenter/ArtGlow;->shader:Landroid/graphics/RadialGradient;

    .line 60
    sput v0, Ldev/flexy/controlcenter/ArtGlow;->shaderColour:I

    .line 62
    :cond_9f
    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result v0

    .line 63
    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result v1

    .line 64
    sget-object v3, Ldev/flexy/controlcenter/ArtGlow;->M:Landroid/graphics/Matrix;

    invoke-virtual {v3}, Landroid/graphics/Matrix;->reset()V

    .line 65
    sget-object v3, Ldev/flexy/controlcenter/ArtGlow;->M:Landroid/graphics/Matrix;

    const v4, 0x3ee66666    # 0.45f

    mul-float/2addr v4, v0

    const v5, 0x3ecccccd    # 0.4f

    mul-float/2addr v5, v1

    invoke-virtual {v3, v4, v5}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 66
    sget-object v3, Ldev/flexy/controlcenter/ArtGlow;->M:Landroid/graphics/Matrix;

    iget v4, p1, Landroid/graphics/RectF;->left:F

    const/high16 v5, 0x3e800000    # 0.25f

    mul-float/2addr v5, v0

    add-float/2addr v4, v5

    iget v5, p1, Landroid/graphics/RectF;->top:F

    const v6, 0x3e19999a    # 0.15f

    mul-float/2addr v6, v1

    add-float/2addr v5, v6

    invoke-virtual {v3, v4, v5}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 67
    sget-object v3, Ldev/flexy/controlcenter/ArtGlow;->shader:Landroid/graphics/RadialGradient;

    sget-object v4, Ldev/flexy/controlcenter/ArtGlow;->M:Landroid/graphics/Matrix;

    invoke-virtual {v3, v4}, Landroid/graphics/RadialGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 68
    sget-object v3, Ldev/flexy/controlcenter/ArtGlow;->PAINT:Landroid/graphics/Paint;

    sget-object v4, Ldev/flexy/controlcenter/ArtGlow;->shader:Landroid/graphics/RadialGradient;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 69
    sget-object v3, Ldev/flexy/controlcenter/ArtGlow;->PAINT:Landroid/graphics/Paint;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v4, p3}, Ljava/lang/Math;->min(FF)F

    move-result p3

    const/high16 v4, 0x437f0000    # 255.0f

    mul-float/2addr p3, v4

    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p3

    invoke-virtual {v3, p3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 70
    invoke-virtual {p0}, Landroid/graphics/Canvas;->save()I

    move-result p3

    .line 71
    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const v1, 0x3b83126f    # 0.004f

    mul-float/2addr v0, v1

    .line 74
    sget-object v1, Ldev/flexy/controlcenter/ArtGlow;->IN:Landroid/graphics/RectF;

    iget v3, p1, Landroid/graphics/RectF;->left:F

    add-float/2addr v3, v0

    iget v4, p1, Landroid/graphics/RectF;->top:F

    add-float/2addr v4, v0

    iget v5, p1, Landroid/graphics/RectF;->right:F

    sub-float/2addr v5, v0

    iget v6, p1, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v6, v0

    invoke-virtual {v1, v3, v4, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 75
    sget-object v1, Ldev/flexy/controlcenter/ArtGlow;->CLIP:Landroid/graphics/Path;

    sget-object v3, Ldev/flexy/controlcenter/ArtGlow;->IN:Landroid/graphics/RectF;

    sub-float/2addr p2, v0

    invoke-static {v2, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    invoke-static {v1, v3, p2}, Ldev/flexy/controlcenter/Capsule;->path(Landroid/graphics/Path;Landroid/graphics/RectF;F)Landroid/graphics/Path;

    .line 76
    sget-object p2, Ldev/flexy/controlcenter/ArtGlow;->CLIP:Landroid/graphics/Path;

    invoke-virtual {p0, p2}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 77
    sget-object p2, Ldev/flexy/controlcenter/ArtGlow;->PAINT:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, p2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 78
    invoke-virtual {p0, p3}, Landroid/graphics/Canvas;->restoreToCount(I)V
    :try_end_121
    .catchall {:try_start_2 .. :try_end_121} :catchall_123

    .line 81
    goto :goto_124

    .line 46
    :cond_122
    :goto_122
    return-void

    .line 79
    :catchall_123
    move-exception p0

    .line 82
    :goto_124
    return-void

    .line 44
    :cond_125
    :goto_125
    return-void
.end method
