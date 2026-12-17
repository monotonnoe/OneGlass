.class final Ldev/flexy/controlcenter/ArtGlow;
.super Ljava/lang/Object;
.source "ArtGlow.java"


# static fields
.field private static final ART:Landroid/graphics/RectF;

.field private static final CLIP:Landroid/graphics/Path;

.field private static final CX:F = 0.25f

.field private static final CY:F = 0.15f

.field private static final EVEN:F = 0.7f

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

    .line 35
    const/16 v0, 0xa

    new-array v0, v0, [F

    fill-array-data v0, :array_36

    sput-object v0, Ldev/flexy/controlcenter/ArtGlow;->STOPS:[F

    .line 39
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Ldev/flexy/controlcenter/ArtGlow;->PAINT:Landroid/graphics/Paint;

    .line 40
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/ArtGlow;->CLIP:Landroid/graphics/Path;

    .line 41
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/ArtGlow;->IN:Landroid/graphics/RectF;

    .line 42
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/ArtGlow;->M:Landroid/graphics/Matrix;

    .line 46
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/ArtGlow;->ART:Landroid/graphics/RectF;

    .line 49
    const/high16 v0, 0x7fc00000    # Float.NaN

    sput v0, Ldev/flexy/controlcenter/ArtGlow;->evenTop:F

    .line 50
    sput v0, Ldev/flexy/controlcenter/ArtGlow;->evenFull:F

    .line 51
    sput v0, Ldev/flexy/controlcenter/ArtGlow;->evenEnd:F

    return-void

    :array_36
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

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    return-void
.end method

.method private static colourOf(Landroid/graphics/Bitmap;)I
    .registers 16

    .line 168
    sget-object v0, Ldev/flexy/controlcenter/ArtGlow;->colourOf:Landroid/graphics/Bitmap;

    if-ne p0, v0, :cond_7

    sget p0, Ldev/flexy/controlcenter/ArtGlow;->colour:I

    return p0

    .line 169
    :cond_7
    nop

    .line 170
    nop

    .line 171
    nop

    .line 172
    nop

    .line 175
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v0

    sget-object v1, Landroid/graphics/Bitmap$Config;->HARDWARE:Landroid/graphics/Bitmap$Config;

    const/4 v2, 0x0

    if-ne v0, v1, :cond_1b

    .line 176
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-virtual {p0, v0, v2}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_1c

    :cond_1b
    move-object v0, p0

    .line 177
    :goto_1c
    if-nez v0, :cond_21

    sget p0, Ldev/flexy/controlcenter/ArtGlow;->colour:I

    return p0

    .line 178
    :cond_21
    const/16 v1, 0x10

    const/4 v3, 0x1

    invoke-static {v0, v1, v1, v3}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 179
    if-eq v0, p0, :cond_2f

    if-eq v0, v3, :cond_2f

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 180
    :cond_2f
    const-wide/16 v4, 0x0

    move v0, v2

    move v10, v0

    move-wide v6, v4

    move-wide v8, v6

    :goto_35
    if-ge v0, v1, :cond_61

    .line 181
    move v11, v2

    :goto_38
    if-ge v11, v1, :cond_5e

    .line 182
    invoke-virtual {v3, v11, v0}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v12

    .line 183
    invoke-static {v12}, Landroid/graphics/Color;->alpha(I)I

    move-result v13

    const/16 v14, 0x80

    if-ge v13, v14, :cond_47

    goto :goto_5b

    .line 184
    :cond_47
    invoke-static {v12}, Landroid/graphics/Color;->red(I)I

    move-result v13

    int-to-long v13, v13

    add-long/2addr v4, v13

    .line 185
    invoke-static {v12}, Landroid/graphics/Color;->green(I)I

    move-result v13

    int-to-long v13, v13

    add-long/2addr v6, v13

    .line 186
    invoke-static {v12}, Landroid/graphics/Color;->blue(I)I

    move-result v12

    int-to-long v12, v12

    add-long/2addr v8, v12

    .line 187
    add-int/lit8 v10, v10, 0x1

    .line 181
    :goto_5b
    add-int/lit8 v11, v11, 0x1

    goto :goto_38

    .line 180
    :cond_5e
    add-int/lit8 v0, v0, 0x1

    goto :goto_35

    .line 190
    :cond_61
    if-eq v3, p0, :cond_66

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    .line 191
    :cond_66
    const/4 v0, 0x0

    if-lez v10, :cond_6d

    long-to-float v1, v4

    int-to-float v2, v10

    div-float/2addr v1, v2

    goto :goto_6e

    :cond_6d
    move v1, v0

    .line 192
    :goto_6e
    if-lez v10, :cond_74

    long-to-float v2, v6

    int-to-float v3, v10

    div-float/2addr v2, v3

    goto :goto_75

    :cond_74
    move v2, v0

    .line 193
    :goto_75
    if-lez v10, :cond_7a

    long-to-float v0, v8

    int-to-float v3, v10

    div-float/2addr v0, v3

    .line 194
    :cond_7a
    const v3, 0x3e991687    # 0.299f

    mul-float/2addr v3, v1

    const v4, 0x3f1645a2    # 0.587f

    mul-float/2addr v4, v2

    add-float/2addr v3, v4

    const v4, 0x3de978d5    # 0.114f

    mul-float/2addr v4, v0

    add-float/2addr v3, v4

    .line 195
    const/high16 v4, 0x430c0000    # 140.0f

    cmpl-float v5, v3, v4

    if-lez v5, :cond_92

    .line 196
    div-float/2addr v4, v3

    .line 197
    mul-float/2addr v1, v4

    .line 198
    mul-float/2addr v2, v4

    .line 199
    mul-float/2addr v0, v4

    .line 201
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

    .line 202
    sput-object p0, Ldev/flexy/controlcenter/ArtGlow;->colourOf:Landroid/graphics/Bitmap;

    .line 203
    sget p0, Ldev/flexy/controlcenter/ArtGlow;->colour:I

    return p0
.end method

.method static draw(Landroid/graphics/Canvas;Landroid/graphics/RectF;FF)V
    .registers 14

    .line 126
    if-eqz p1, :cond_125

    :try_start_2
    invoke-virtual {p1}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_125

    const v0, 0x3a83126f    # 0.001f

    cmpg-float v0, p3, v0

    if-gtz v0, :cond_11

    goto/16 :goto_125

    .line 127
    :cond_11
    invoke-static {}, Ldev/flexy/controlcenter/Media;->art()Landroid/graphics/Bitmap;

    move-result-object v0

    .line 128
    if-eqz v0, :cond_122

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-eqz v1, :cond_1f

    goto/16 :goto_122

    .line 129
    :cond_1f
    invoke-static {v0}, Ldev/flexy/controlcenter/ArtGlow;->colourOf(Landroid/graphics/Bitmap;)I

    move-result v0

    .line 130
    sget-object v1, Ldev/flexy/controlcenter/ArtGlow;->shader:Landroid/graphics/RadialGradient;

    const/4 v2, 0x0

    if-eqz v1, :cond_2c

    sget v1, Ldev/flexy/controlcenter/ArtGlow;->shaderColour:I

    if-eq v1, v0, :cond_9f

    .line 131
    :cond_2c
    sget-object v1, Ldev/flexy/controlcenter/ArtGlow;->STOPS:[F

    array-length v1, v1

    new-array v7, v1, [I

    .line 132
    const/4 v1, 0x0

    move v3, v1

    :goto_33
    sget-object v4, Ldev/flexy/controlcenter/ArtGlow;->STOPS:[F

    array-length v4, v4

    if-ge v3, v4, :cond_6d

    .line 133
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

    .line 134
    sget-object v5, Ldev/flexy/controlcenter/ArtGlow;->STOPS:[F

    array-length v5, v5

    add-int/lit8 v5, v5, -0x1

    if-ne v3, v5, :cond_50

    move v4, v2

    .line 135
    :cond_50
    const v5, 0x4325c000    # 165.75f

    mul-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v0}, Landroid/graphics/Color;->red(I)I

    move-result v5

    .line 136
    invoke-static {v0}, Landroid/graphics/Color;->green(I)I

    move-result v6

    invoke-static {v0}, Landroid/graphics/Color;->blue(I)I

    move-result v8

    .line 135
    invoke-static {v4, v5, v6, v8}, Landroid/graphics/Color;->argb(IIII)I

    move-result v4

    aput v4, v7, v3

    .line 132
    add-int/lit8 v3, v3, 0x1

    goto :goto_33

    .line 138
    :cond_6d
    sget-object v3, Ldev/flexy/controlcenter/ArtGlow;->STOPS:[F

    array-length v3, v3

    new-array v8, v3, [F

    .line 139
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

    .line 140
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

    .line 142
    sput v0, Ldev/flexy/controlcenter/ArtGlow;->shaderColour:I

    .line 144
    :cond_9f
    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result v0

    .line 145
    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result v1

    .line 146
    sget-object v3, Ldev/flexy/controlcenter/ArtGlow;->M:Landroid/graphics/Matrix;

    invoke-virtual {v3}, Landroid/graphics/Matrix;->reset()V

    .line 147
    sget-object v3, Ldev/flexy/controlcenter/ArtGlow;->M:Landroid/graphics/Matrix;

    const v4, 0x3ee66666    # 0.45f

    mul-float/2addr v4, v0

    const v5, 0x3ecccccd    # 0.4f

    mul-float/2addr v5, v1

    invoke-virtual {v3, v4, v5}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 148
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

    .line 149
    sget-object v3, Ldev/flexy/controlcenter/ArtGlow;->shader:Landroid/graphics/RadialGradient;

    sget-object v4, Ldev/flexy/controlcenter/ArtGlow;->M:Landroid/graphics/Matrix;

    invoke-virtual {v3, v4}, Landroid/graphics/RadialGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 150
    sget-object v3, Ldev/flexy/controlcenter/ArtGlow;->PAINT:Landroid/graphics/Paint;

    sget-object v4, Ldev/flexy/controlcenter/ArtGlow;->shader:Landroid/graphics/RadialGradient;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 151
    sget-object v3, Ldev/flexy/controlcenter/ArtGlow;->PAINT:Landroid/graphics/Paint;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v4, p3}, Ljava/lang/Math;->min(FF)F

    move-result p3

    const/high16 v4, 0x437f0000    # 255.0f

    mul-float/2addr p3, v4

    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p3

    invoke-virtual {v3, p3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 152
    invoke-virtual {p0}, Landroid/graphics/Canvas;->save()I

    move-result p3

    .line 153
    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const v1, 0x3b83126f    # 0.004f

    mul-float/2addr v0, v1

    .line 156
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

    .line 157
    sget-object v1, Ldev/flexy/controlcenter/ArtGlow;->CLIP:Landroid/graphics/Path;

    sget-object v3, Ldev/flexy/controlcenter/ArtGlow;->IN:Landroid/graphics/RectF;

    sub-float/2addr p2, v0

    invoke-static {v2, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    invoke-static {v1, v3, p2}, Ldev/flexy/controlcenter/Capsule;->path(Landroid/graphics/Path;Landroid/graphics/RectF;F)Landroid/graphics/Path;

    .line 158
    sget-object p2, Ldev/flexy/controlcenter/ArtGlow;->CLIP:Landroid/graphics/Path;

    invoke-virtual {p0, p2}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 159
    sget-object p2, Ldev/flexy/controlcenter/ArtGlow;->PAINT:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, p2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 160
    invoke-virtual {p0, p3}, Landroid/graphics/Canvas;->restoreToCount(I)V
    :try_end_121
    .catchall {:try_start_2 .. :try_end_121} :catchall_123

    .line 163
    goto :goto_124

    .line 128
    :cond_122
    :goto_122
    return-void

    .line 161
    :catchall_123
    move-exception p0

    .line 164
    :goto_124
    return-void

    .line 126
    :cond_125
    :goto_125
    return-void
.end method

.method static draw(Landroid/graphics/Canvas;Landroid/graphics/RectF;FFLandroid/graphics/RectF;)V
    .registers 25

    .line 75
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p3

    move-object/from16 v3, p4

    if-eqz v3, :cond_158

    if-eqz v1, :cond_158

    invoke-virtual/range {p4 .. p4}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_158

    invoke-virtual/range {p4 .. p4}, Landroid/graphics/RectF;->width()F

    move-result v4

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/RectF;->width()F

    move-result v5

    const/high16 v6, 0x3f000000    # 0.5f

    mul-float/2addr v5, v6

    cmpg-float v4, v4, v5

    if-gez v4, :cond_25

    move/from16 v5, p2

    goto/16 :goto_15a

    .line 80
    :cond_25
    :try_start_25
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_155

    const v4, 0x3a83126f    # 0.001f

    cmpg-float v4, v2, v4

    if-gtz v4, :cond_34

    goto/16 :goto_155

    .line 81
    :cond_34
    invoke-static {}, Ldev/flexy/controlcenter/Media;->art()Landroid/graphics/Bitmap;

    move-result-object v4

    .line 82
    if-eqz v4, :cond_154

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v5

    if-eqz v5, :cond_42

    goto/16 :goto_154

    .line 83
    :cond_42
    invoke-static {v4}, Ldev/flexy/controlcenter/ArtGlow;->colourOf(Landroid/graphics/Bitmap;)I

    move-result v4

    .line 84
    iget v5, v3, Landroid/graphics/RectF;->left:F

    iget v7, v1, Landroid/graphics/RectF;->left:F

    sub-float/2addr v5, v7

    const/4 v7, 0x0

    invoke-static {v7, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 85
    iget v8, v1, Landroid/graphics/RectF;->bottom:F

    iget v9, v3, Landroid/graphics/RectF;->bottom:F

    add-float/2addr v9, v5

    invoke-static {v8, v9}, Ljava/lang/Math;->min(FF)F

    move-result v8

    .line 86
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

    .line 87
    cmpg-float v5, v3, v8

    if-gtz v5, :cond_75

    add-float v3, v8, v10

    .line 88
    :cond_75
    sget-object v5, Ldev/flexy/controlcenter/ArtGlow;->even:Landroid/graphics/LinearGradient;

    if-eqz v5, :cond_91

    sget v5, Ldev/flexy/controlcenter/ArtGlow;->evenColour:I

    if-ne v5, v4, :cond_91

    sget v5, Ldev/flexy/controlcenter/ArtGlow;->evenTop:F

    iget v6, v1, Landroid/graphics/RectF;->top:F

    cmpl-float v5, v5, v6

    if-nez v5, :cond_91

    sget v5, Ldev/flexy/controlcenter/ArtGlow;->evenFull:F

    cmpl-float v5, v5, v8

    if-nez v5, :cond_91

    sget v5, Ldev/flexy/controlcenter/ArtGlow;->evenEnd:F

    cmpl-float v5, v5, v3

    if-eqz v5, :cond_118

    .line 90
    :cond_91
    nop

    .line 91
    const/16 v5, 0xa

    new-array v6, v5, [I

    .line 92
    new-array v5, v5, [F

    .line 93
    iget v9, v1, Landroid/graphics/RectF;->top:F

    sub-float v9, v3, v9

    .line 94
    const v11, 0x43328000    # 178.5f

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

    .line 95
    aput v7, v5, v13

    .line 96
    nop

    :goto_b9
    const/16 v12, 0x8

    if-gt v13, v12, :cond_f9

    .line 97
    int-to-float v14, v13

    int-to-float v15, v12

    div-float/2addr v14, v15

    .line 98
    if-ne v13, v12, :cond_c5

    move/from16 v19, v8

    goto :goto_d1

    :cond_c5
    move/from16 v19, v8

    float-to-double v7, v14

    const-wide/high16 v15, -0x3ff0000000000000L    # -4.0

    mul-double/2addr v15, v7

    mul-double/2addr v15, v7

    invoke-static/range {v15 .. v16}, Ljava/lang/Math;->exp(D)D

    move-result-wide v7

    double-to-float v7, v7

    .line 99
    :goto_d1
    add-int/lit8 v13, v13, 0x1

    mul-float/2addr v7, v11

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-static {v4}, Landroid/graphics/Color;->red(I)I

    move-result v8

    .line 100
    invoke-static {v4}, Landroid/graphics/Color;->green(I)I

    move-result v12

    invoke-static {v4}, Landroid/graphics/Color;->blue(I)I

    move-result v15

    .line 99
    invoke-static {v7, v8, v12, v15}, Landroid/graphics/Color;->argb(IIII)I

    move-result v7

    aput v7, v6, v13

    .line 101
    iget v7, v1, Landroid/graphics/RectF;->top:F

    sub-float v8, v19, v7

    sub-float v7, v3, v19

    mul-float/2addr v14, v7

    add-float/2addr v8, v14

    div-float/2addr v8, v9

    aput v8, v5, v13

    .line 96
    move/from16 v8, v19

    const/4 v7, 0x0

    goto :goto_b9

    .line 103
    :cond_f9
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

    .line 104
    sput v4, Ldev/flexy/controlcenter/ArtGlow;->evenColour:I

    .line 105
    iget v4, v1, Landroid/graphics/RectF;->top:F

    sput v4, Ldev/flexy/controlcenter/ArtGlow;->evenTop:F

    .line 106
    sput v19, Ldev/flexy/controlcenter/ArtGlow;->evenFull:F

    .line 107
    sput v3, Ldev/flexy/controlcenter/ArtGlow;->evenEnd:F

    .line 109
    :cond_118
    sget-object v3, Ldev/flexy/controlcenter/ArtGlow;->PAINT:Landroid/graphics/Paint;

    sget-object v4, Ldev/flexy/controlcenter/ArtGlow;->even:Landroid/graphics/LinearGradient;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 110
    sget-object v3, Ldev/flexy/controlcenter/ArtGlow;->PAINT:Landroid/graphics/Paint;

    invoke-static {v10, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const/high16 v4, 0x437f0000    # 255.0f

    mul-float/2addr v2, v4

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 111
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Canvas;->save()I

    move-result v2

    .line 113
    sget-object v3, Ldev/flexy/controlcenter/ArtGlow;->IN:Landroid/graphics/RectF;

    invoke-virtual {v3, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 114
    sget-object v3, Ldev/flexy/controlcenter/ArtGlow;->CLIP:Landroid/graphics/Path;

    sget-object v4, Ldev/flexy/controlcenter/ArtGlow;->IN:Landroid/graphics/RectF;

    move/from16 v5, p2

    const/4 v6, 0x0

    invoke-static {v6, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    invoke-static {v3, v4, v5}, Ldev/flexy/controlcenter/Capsule;->path(Landroid/graphics/Path;Landroid/graphics/RectF;F)Landroid/graphics/Path;

    .line 115
    sget-object v3, Ldev/flexy/controlcenter/ArtGlow;->CLIP:Landroid/graphics/Path;

    invoke-virtual {v0, v3}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 116
    sget-object v3, Ldev/flexy/controlcenter/ArtGlow;->PAINT:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, v3}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 117
    invoke-virtual {v0, v2}, Landroid/graphics/Canvas;->restoreToCount(I)V
    :try_end_153
    .catchall {:try_start_25 .. :try_end_153} :catchall_156

    .line 120
    goto :goto_157

    .line 82
    :cond_154
    :goto_154
    return-void

    .line 80
    :cond_155
    :goto_155
    return-void

    .line 118
    :catchall_156
    move-exception v0

    .line 121
    :goto_157
    return-void

    .line 75
    :cond_158
    move/from16 v5, p2

    .line 76
    :goto_15a
    invoke-static/range {p0 .. p3}, Ldev/flexy/controlcenter/ArtGlow;->draw(Landroid/graphics/Canvas;Landroid/graphics/RectF;FF)V

    .line 77
    return-void
.end method

.method static drawPanel(Landroid/graphics/Canvas;Landroid/graphics/RectF;Landroid/graphics/RectF;FFLandroid/graphics/RectF;)V
    .registers 11

    .line 62
    if-eqz p1, :cond_47

    if-eqz p2, :cond_47

    if-eqz p5, :cond_47

    :try_start_6
    invoke-virtual {p1}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_47

    .line 63
    :cond_d
    invoke-virtual {p1}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    invoke-virtual {p2}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    sub-float/2addr v0, v1

    .line 64
    iget v1, p1, Landroid/graphics/RectF;->top:F

    iget p2, p2, Landroid/graphics/RectF;->top:F

    sub-float/2addr v1, p2

    .line 65
    sget-object p2, Ldev/flexy/controlcenter/ArtGlow;->ART:Landroid/graphics/RectF;

    iget v2, p5, Landroid/graphics/RectF;->left:F

    add-float/2addr v2, v0

    iget v3, p5, Landroid/graphics/RectF;->top:F

    add-float/2addr v3, v1

    iget v4, p5, Landroid/graphics/RectF;->right:F

    add-float/2addr v4, v0

    iget p5, p5, Landroid/graphics/RectF;->bottom:F

    add-float/2addr p5, v1

    invoke-virtual {p2, v2, v3, v4, p5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 66
    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result p2

    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result p5

    invoke-static {p2, p5}, Ljava/lang/Math;->min(FF)F

    move-result p2

    const/high16 p5, 0x40000000    # 2.0f

    div-float/2addr p2, p5

    invoke-static {p3, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    .line 67
    sget-object p3, Ldev/flexy/controlcenter/ArtGlow;->ART:Landroid/graphics/RectF;

    invoke-static {p0, p1, p2, p4, p3}, Ldev/flexy/controlcenter/ArtGlow;->draw(Landroid/graphics/Canvas;Landroid/graphics/RectF;FFLandroid/graphics/RectF;)V
    :try_end_44
    .catchall {:try_start_6 .. :try_end_44} :catchall_45

    .line 70
    goto :goto_46

    .line 68
    :catchall_45
    move-exception p0

    .line 71
    :goto_46
    return-void

    .line 62
    :cond_47
    :goto_47
    return-void
.end method
