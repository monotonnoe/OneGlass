.class final Ldev/flexy/controlcenter/ArtGlow;
.super Ljava/lang/Object;
.source "ArtGlow.java"


# static fields
.field private static final CLIP:Landroid/graphics/Path;

.field private static final CX:F = 0.25f

.field private static final CY:F = 0.15f

.field private static final EVEN:F = 0.6f

.field private static final IN:Landroid/graphics/RectF;

.field private static final M:Landroid/graphics/Matrix;

.field private static final PAINT:Landroid/graphics/Paint;

.field private static final PEAK:F = 0.65f

.field private static final STOPS:[F

.field private static final SX:F = 0.45f

.field private static final SY:F = 0.4f

.field private static colour:I

.field private static colourOf:Landroid/graphics/Bitmap;

.field private static even:Landroid/graphics/LinearGradient;

.field private static evenColour:I

.field private static evenEnd:F

.field private static evenFull:F

.field private static evenTop:F

.field private static shader:Landroid/graphics/RadialGradient;

.field private static shaderColour:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 32
    const/16 v0, 0xa

    new-array v0, v0, [F

    fill-array-data v0, :array_30

    sput-object v0, Ldev/flexy/controlcenter/ArtGlow;->STOPS:[F

    .line 36
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Ldev/flexy/controlcenter/ArtGlow;->PAINT:Landroid/graphics/Paint;

    .line 37
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/ArtGlow;->CLIP:Landroid/graphics/Path;

    .line 38
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/ArtGlow;->IN:Landroid/graphics/RectF;

    .line 39
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/ArtGlow;->M:Landroid/graphics/Matrix;

    .line 45
    const/high16 v0, 0x7fc00000    # Float.NaN

    sput v0, Ldev/flexy/controlcenter/ArtGlow;->evenTop:F

    .line 46
    sput v0, Ldev/flexy/controlcenter/ArtGlow;->evenFull:F

    .line 47
    sput v0, Ldev/flexy/controlcenter/ArtGlow;->evenEnd:F

    return-void

    nop

    :array_30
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

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    return-void
.end method

.method private static colourOf(Landroid/graphics/Bitmap;)I
    .registers 16

    .line 147
    sget-object v0, Ldev/flexy/controlcenter/ArtGlow;->colourOf:Landroid/graphics/Bitmap;

    if-ne p0, v0, :cond_7

    sget p0, Ldev/flexy/controlcenter/ArtGlow;->colour:I

    return p0

    .line 148
    :cond_7
    nop

    .line 149
    nop

    .line 150
    nop

    .line 151
    nop

    .line 154
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v0

    sget-object v1, Landroid/graphics/Bitmap$Config;->HARDWARE:Landroid/graphics/Bitmap$Config;

    const/4 v2, 0x0

    if-ne v0, v1, :cond_1b

    .line 155
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-virtual {p0, v0, v2}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_1c

    :cond_1b
    move-object v0, p0

    .line 156
    :goto_1c
    if-nez v0, :cond_21

    sget p0, Ldev/flexy/controlcenter/ArtGlow;->colour:I

    return p0

    .line 157
    :cond_21
    const/16 v1, 0x10

    const/4 v3, 0x1

    invoke-static {v0, v1, v1, v3}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 158
    if-eq v0, p0, :cond_2f

    if-eq v0, v3, :cond_2f

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 159
    :cond_2f
    const-wide/16 v4, 0x0

    move v0, v2

    move v10, v0

    move-wide v6, v4

    move-wide v8, v6

    :goto_35
    if-ge v0, v1, :cond_61

    .line 160
    move v11, v2

    :goto_38
    if-ge v11, v1, :cond_5e

    .line 161
    invoke-virtual {v3, v11, v0}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v12

    .line 162
    invoke-static {v12}, Landroid/graphics/Color;->alpha(I)I

    move-result v13

    const/16 v14, 0x80

    if-ge v13, v14, :cond_47

    goto :goto_5b

    .line 163
    :cond_47
    invoke-static {v12}, Landroid/graphics/Color;->red(I)I

    move-result v13

    int-to-long v13, v13

    add-long/2addr v4, v13

    .line 164
    invoke-static {v12}, Landroid/graphics/Color;->green(I)I

    move-result v13

    int-to-long v13, v13

    add-long/2addr v6, v13

    .line 165
    invoke-static {v12}, Landroid/graphics/Color;->blue(I)I

    move-result v12

    int-to-long v12, v12

    add-long/2addr v8, v12

    .line 166
    add-int/lit8 v10, v10, 0x1

    .line 160
    :goto_5b
    add-int/lit8 v11, v11, 0x1

    goto :goto_38

    .line 159
    :cond_5e
    add-int/lit8 v0, v0, 0x1

    goto :goto_35

    .line 169
    :cond_61
    if-eq v3, p0, :cond_66

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    .line 170
    :cond_66
    const/4 v0, 0x0

    if-lez v10, :cond_6d

    long-to-float v1, v4

    int-to-float v2, v10

    div-float/2addr v1, v2

    goto :goto_6e

    :cond_6d
    move v1, v0

    .line 171
    :goto_6e
    if-lez v10, :cond_74

    long-to-float v2, v6

    int-to-float v3, v10

    div-float/2addr v2, v3

    goto :goto_75

    :cond_74
    move v2, v0

    .line 172
    :goto_75
    if-lez v10, :cond_7a

    long-to-float v0, v8

    int-to-float v3, v10

    div-float/2addr v0, v3

    .line 173
    :cond_7a
    const v3, 0x3e991687    # 0.299f

    mul-float/2addr v3, v1

    const v4, 0x3f1645a2    # 0.587f

    mul-float/2addr v4, v2

    add-float/2addr v3, v4

    const v4, 0x3de978d5    # 0.114f

    mul-float/2addr v4, v0

    add-float/2addr v3, v4

    .line 174
    const/high16 v4, 0x430c0000    # 140.0f

    cmpl-float v5, v3, v4

    if-lez v5, :cond_92

    .line 175
    div-float/2addr v4, v3

    .line 176
    mul-float/2addr v1, v4

    .line 177
    mul-float/2addr v2, v4

    .line 178
    mul-float/2addr v0, v4

    .line 180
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

    .line 181
    sput-object p0, Ldev/flexy/controlcenter/ArtGlow;->colourOf:Landroid/graphics/Bitmap;

    .line 182
    sget p0, Ldev/flexy/controlcenter/ArtGlow;->colour:I

    return p0
.end method

.method static draw(Landroid/graphics/Canvas;Landroid/graphics/RectF;FF)V
    .registers 14

    .line 105
    if-eqz p1, :cond_125

    :try_start_2
    invoke-virtual {p1}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_125

    const v0, 0x3a83126f    # 0.001f

    cmpg-float v0, p3, v0

    if-gtz v0, :cond_11

    goto/16 :goto_125

    .line 106
    :cond_11
    invoke-static {}, Ldev/flexy/controlcenter/Media;->art()Landroid/graphics/Bitmap;

    move-result-object v0

    .line 107
    if-eqz v0, :cond_122

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-eqz v1, :cond_1f

    goto/16 :goto_122

    .line 108
    :cond_1f
    invoke-static {v0}, Ldev/flexy/controlcenter/ArtGlow;->colourOf(Landroid/graphics/Bitmap;)I

    move-result v0

    .line 109
    sget-object v1, Ldev/flexy/controlcenter/ArtGlow;->shader:Landroid/graphics/RadialGradient;

    const/4 v2, 0x0

    if-eqz v1, :cond_2c

    sget v1, Ldev/flexy/controlcenter/ArtGlow;->shaderColour:I

    if-eq v1, v0, :cond_9f

    .line 110
    :cond_2c
    sget-object v1, Ldev/flexy/controlcenter/ArtGlow;->STOPS:[F

    array-length v1, v1

    new-array v7, v1, [I

    .line 111
    const/4 v1, 0x0

    move v3, v1

    :goto_33
    sget-object v4, Ldev/flexy/controlcenter/ArtGlow;->STOPS:[F

    array-length v4, v4

    if-ge v3, v4, :cond_6d

    .line 112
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

    .line 113
    sget-object v5, Ldev/flexy/controlcenter/ArtGlow;->STOPS:[F

    array-length v5, v5

    add-int/lit8 v5, v5, -0x1

    if-ne v3, v5, :cond_50

    move v4, v2

    .line 114
    :cond_50
    const v5, 0x4325c000    # 165.75f

    mul-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v0}, Landroid/graphics/Color;->red(I)I

    move-result v5

    .line 115
    invoke-static {v0}, Landroid/graphics/Color;->green(I)I

    move-result v6

    invoke-static {v0}, Landroid/graphics/Color;->blue(I)I

    move-result v8

    .line 114
    invoke-static {v4, v5, v6, v8}, Landroid/graphics/Color;->argb(IIII)I

    move-result v4

    aput v4, v7, v3

    .line 111
    add-int/lit8 v3, v3, 0x1

    goto :goto_33

    .line 117
    :cond_6d
    sget-object v3, Ldev/flexy/controlcenter/ArtGlow;->STOPS:[F

    array-length v3, v3

    new-array v8, v3, [F

    .line 118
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

    .line 119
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

    .line 121
    sput v0, Ldev/flexy/controlcenter/ArtGlow;->shaderColour:I

    .line 123
    :cond_9f
    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result v0

    .line 124
    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result v1

    .line 125
    sget-object v3, Ldev/flexy/controlcenter/ArtGlow;->M:Landroid/graphics/Matrix;

    invoke-virtual {v3}, Landroid/graphics/Matrix;->reset()V

    .line 126
    sget-object v3, Ldev/flexy/controlcenter/ArtGlow;->M:Landroid/graphics/Matrix;

    const v4, 0x3ee66666    # 0.45f

    mul-float/2addr v4, v0

    const v5, 0x3ecccccd    # 0.4f

    mul-float/2addr v5, v1

    invoke-virtual {v3, v4, v5}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 127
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

    .line 128
    sget-object v3, Ldev/flexy/controlcenter/ArtGlow;->shader:Landroid/graphics/RadialGradient;

    sget-object v4, Ldev/flexy/controlcenter/ArtGlow;->M:Landroid/graphics/Matrix;

    invoke-virtual {v3, v4}, Landroid/graphics/RadialGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 129
    sget-object v3, Ldev/flexy/controlcenter/ArtGlow;->PAINT:Landroid/graphics/Paint;

    sget-object v4, Ldev/flexy/controlcenter/ArtGlow;->shader:Landroid/graphics/RadialGradient;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 130
    sget-object v3, Ldev/flexy/controlcenter/ArtGlow;->PAINT:Landroid/graphics/Paint;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v4, p3}, Ljava/lang/Math;->min(FF)F

    move-result p3

    const/high16 v4, 0x437f0000    # 255.0f

    mul-float/2addr p3, v4

    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p3

    invoke-virtual {v3, p3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 131
    invoke-virtual {p0}, Landroid/graphics/Canvas;->save()I

    move-result p3

    .line 132
    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const v1, 0x3b83126f    # 0.004f

    mul-float/2addr v0, v1

    .line 135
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

    .line 136
    sget-object v1, Ldev/flexy/controlcenter/ArtGlow;->CLIP:Landroid/graphics/Path;

    sget-object v3, Ldev/flexy/controlcenter/ArtGlow;->IN:Landroid/graphics/RectF;

    sub-float/2addr p2, v0

    invoke-static {v2, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    invoke-static {v1, v3, p2}, Ldev/flexy/controlcenter/Capsule;->path(Landroid/graphics/Path;Landroid/graphics/RectF;F)Landroid/graphics/Path;

    .line 137
    sget-object p2, Ldev/flexy/controlcenter/ArtGlow;->CLIP:Landroid/graphics/Path;

    invoke-virtual {p0, p2}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 138
    sget-object p2, Ldev/flexy/controlcenter/ArtGlow;->PAINT:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, p2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 139
    invoke-virtual {p0, p3}, Landroid/graphics/Canvas;->restoreToCount(I)V
    :try_end_121
    .catchall {:try_start_2 .. :try_end_121} :catchall_123

    .line 142
    goto :goto_124

    .line 107
    :cond_122
    :goto_122
    return-void

    .line 140
    :catchall_123
    move-exception p0

    .line 143
    :goto_124
    return-void

    .line 105
    :cond_125
    :goto_125
    return-void
.end method

.method static draw(Landroid/graphics/Canvas;Landroid/graphics/RectF;FFLandroid/graphics/RectF;)V
    .registers 25

    .line 54
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p3

    move-object/from16 v3, p4

    if-eqz v3, :cond_171

    if-eqz v1, :cond_171

    invoke-virtual/range {p4 .. p4}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_171

    invoke-virtual/range {p4 .. p4}, Landroid/graphics/RectF;->width()F

    move-result v4

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/RectF;->width()F

    move-result v5

    const/high16 v6, 0x3f000000    # 0.5f

    mul-float/2addr v5, v6

    cmpg-float v4, v4, v5

    if-gez v4, :cond_23

    goto/16 :goto_171

    .line 59
    :cond_23
    :try_start_23
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_16e

    const v4, 0x3a83126f    # 0.001f

    cmpg-float v4, v2, v4

    if-gtz v4, :cond_32

    goto/16 :goto_16e

    .line 60
    :cond_32
    invoke-static {}, Ldev/flexy/controlcenter/Media;->art()Landroid/graphics/Bitmap;

    move-result-object v4

    .line 61
    if-eqz v4, :cond_16d

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v5

    if-eqz v5, :cond_40

    goto/16 :goto_16d

    .line 62
    :cond_40
    invoke-static {v4}, Ldev/flexy/controlcenter/ArtGlow;->colourOf(Landroid/graphics/Bitmap;)I

    move-result v4

    .line 63
    iget v5, v3, Landroid/graphics/RectF;->left:F

    iget v7, v1, Landroid/graphics/RectF;->left:F

    sub-float/2addr v5, v7

    const/4 v7, 0x0

    invoke-static {v7, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 64
    iget v8, v1, Landroid/graphics/RectF;->bottom:F

    iget v9, v3, Landroid/graphics/RectF;->bottom:F

    add-float/2addr v9, v5

    invoke-static {v8, v9}, Ljava/lang/Math;->min(FF)F

    move-result v8

    .line 65
    iget v9, v1, Landroid/graphics/RectF;->bottom:F

    const/high16 v10, 0x3f800000    # 1.0f

    add-float/2addr v9, v10

    const/high16 v11, 0x40000000    # 2.0f

    mul-float/2addr v5, v11

    invoke-virtual/range {p4 .. p4}, Landroid/graphics/RectF;->height()F

    move-result v3

    mul-float/2addr v3, v6

    invoke-static {v5, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    add-float/2addr v3, v8

    invoke-static {v9, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    .line 66
    cmpg-float v5, v3, v8

    if-gtz v5, :cond_73

    add-float v3, v8, v10

    .line 67
    :cond_73
    sget-object v5, Ldev/flexy/controlcenter/ArtGlow;->even:Landroid/graphics/LinearGradient;

    if-eqz v5, :cond_8f

    sget v5, Ldev/flexy/controlcenter/ArtGlow;->evenColour:I

    if-ne v5, v4, :cond_8f

    sget v5, Ldev/flexy/controlcenter/ArtGlow;->evenTop:F

    iget v6, v1, Landroid/graphics/RectF;->top:F

    cmpl-float v5, v5, v6

    if-nez v5, :cond_8f

    sget v5, Ldev/flexy/controlcenter/ArtGlow;->evenFull:F

    cmpl-float v5, v5, v8

    if-nez v5, :cond_8f

    sget v5, Ldev/flexy/controlcenter/ArtGlow;->evenEnd:F

    cmpl-float v5, v5, v3

    if-eqz v5, :cond_115

    .line 69
    :cond_8f
    nop

    .line 70
    const/16 v5, 0xa

    new-array v6, v5, [I

    .line 71
    new-array v5, v5, [F

    .line 72
    iget v9, v1, Landroid/graphics/RectF;->top:F

    sub-float v9, v3, v9

    .line 73
    const/high16 v11, 0x43190000    # 153.0f

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v12

    invoke-static {v4}, Landroid/graphics/Color;->red(I)I

    move-result v13

    invoke-static {v4}, Landroid/graphics/Color;->green(I)I

    move-result v14

    invoke-static {v4}, Landroid/graphics/Color;->blue(I)I

    move-result v15

    invoke-static {v12, v13, v14, v15}, Landroid/graphics/Color;->argb(IIII)I

    move-result v12

    const/4 v13, 0x0

    aput v12, v6, v13

    .line 74
    aput v7, v5, v13

    .line 75
    nop

    :goto_b6
    const/16 v12, 0x8

    if-gt v13, v12, :cond_f6

    .line 76
    int-to-float v14, v13

    int-to-float v15, v12

    div-float/2addr v14, v15

    .line 77
    if-ne v13, v12, :cond_c2

    move/from16 v19, v8

    goto :goto_ce

    :cond_c2
    move/from16 v19, v8

    float-to-double v7, v14

    const-wide/high16 v15, -0x3ff0000000000000L    # -4.0

    mul-double/2addr v15, v7

    mul-double/2addr v15, v7

    invoke-static/range {v15 .. v16}, Ljava/lang/Math;->exp(D)D

    move-result-wide v7

    double-to-float v7, v7

    .line 78
    :goto_ce
    add-int/lit8 v13, v13, 0x1

    mul-float/2addr v7, v11

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-static {v4}, Landroid/graphics/Color;->red(I)I

    move-result v8

    .line 79
    invoke-static {v4}, Landroid/graphics/Color;->green(I)I

    move-result v12

    invoke-static {v4}, Landroid/graphics/Color;->blue(I)I

    move-result v15

    .line 78
    invoke-static {v7, v8, v12, v15}, Landroid/graphics/Color;->argb(IIII)I

    move-result v7

    aput v7, v6, v13

    .line 80
    iget v7, v1, Landroid/graphics/RectF;->top:F

    sub-float v8, v19, v7

    sub-float v7, v3, v19

    mul-float/2addr v14, v7

    add-float/2addr v8, v14

    div-float/2addr v8, v9

    aput v8, v5, v13

    .line 75
    move/from16 v8, v19

    const/4 v7, 0x0

    goto :goto_b6

    .line 82
    :cond_f6
    move/from16 v19, v8

    new-instance v7, Landroid/graphics/LinearGradient;

    iget v13, v1, Landroid/graphics/RectF;->top:F

    sget-object v18, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v12, 0x0

    const/4 v14, 0x0

    move-object v11, v7

    move v15, v3

    move-object/from16 v16, v6

    move-object/from16 v17, v5

    invoke-direct/range {v11 .. v18}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    sput-object v7, Ldev/flexy/controlcenter/ArtGlow;->even:Landroid/graphics/LinearGradient;

    .line 83
    sput v4, Ldev/flexy/controlcenter/ArtGlow;->evenColour:I

    .line 84
    iget v4, v1, Landroid/graphics/RectF;->top:F

    sput v4, Ldev/flexy/controlcenter/ArtGlow;->evenTop:F

    .line 85
    sput v19, Ldev/flexy/controlcenter/ArtGlow;->evenFull:F

    .line 86
    sput v3, Ldev/flexy/controlcenter/ArtGlow;->evenEnd:F

    .line 88
    :cond_115
    sget-object v3, Ldev/flexy/controlcenter/ArtGlow;->PAINT:Landroid/graphics/Paint;

    sget-object v4, Ldev/flexy/controlcenter/ArtGlow;->even:Landroid/graphics/LinearGradient;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 89
    sget-object v3, Ldev/flexy/controlcenter/ArtGlow;->PAINT:Landroid/graphics/Paint;

    invoke-static {v10, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const/high16 v4, 0x437f0000    # 255.0f

    mul-float/2addr v2, v4

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 90
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Canvas;->save()I

    move-result v2

    .line 91
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/RectF;->width()F

    move-result v3

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/RectF;->height()F

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    const v4, 0x3b83126f    # 0.004f

    mul-float/2addr v3, v4

    .line 92
    sget-object v4, Ldev/flexy/controlcenter/ArtGlow;->IN:Landroid/graphics/RectF;

    iget v5, v1, Landroid/graphics/RectF;->left:F

    add-float/2addr v5, v3

    iget v6, v1, Landroid/graphics/RectF;->top:F

    add-float/2addr v6, v3

    iget v7, v1, Landroid/graphics/RectF;->right:F

    sub-float/2addr v7, v3

    iget v8, v1, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v8, v3

    invoke-virtual {v4, v5, v6, v7, v8}, Landroid/graphics/RectF;->set(FFFF)V

    .line 93
    sget-object v4, Ldev/flexy/controlcenter/ArtGlow;->CLIP:Landroid/graphics/Path;

    sget-object v5, Ldev/flexy/controlcenter/ArtGlow;->IN:Landroid/graphics/RectF;

    sub-float v3, p2, v3

    const/4 v6, 0x0

    invoke-static {v6, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-static {v4, v5, v3}, Ldev/flexy/controlcenter/Capsule;->path(Landroid/graphics/Path;Landroid/graphics/RectF;F)Landroid/graphics/Path;

    .line 94
    sget-object v3, Ldev/flexy/controlcenter/ArtGlow;->CLIP:Landroid/graphics/Path;

    invoke-virtual {v0, v3}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 95
    sget-object v3, Ldev/flexy/controlcenter/ArtGlow;->PAINT:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, v3}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 96
    invoke-virtual {v0, v2}, Landroid/graphics/Canvas;->restoreToCount(I)V
    :try_end_16c
    .catchall {:try_start_23 .. :try_end_16c} :catchall_16f

    .line 99
    goto :goto_170

    .line 61
    :cond_16d
    :goto_16d
    return-void

    .line 59
    :cond_16e
    :goto_16e
    return-void

    .line 97
    :catchall_16f
    move-exception v0

    .line 100
    :goto_170
    return-void

    .line 55
    :cond_171
    :goto_171
    invoke-static/range {p0 .. p3}, Ldev/flexy/controlcenter/ArtGlow;->draw(Landroid/graphics/Canvas;Landroid/graphics/RectF;FF)V

    .line 56
    return-void
.end method
