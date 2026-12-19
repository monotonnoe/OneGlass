.class final Ldev/flexy/controlcenter/OwegvSearch;
.super Ljava/lang/Object;
.source "OwegvSearch.java"


# static fields
.field static final CLEAR:I = 0x3

.field private static final CLIP:Landroid/graphics/Path;

.field static final DARK:I = 0x5

.field static final FROSTED:I = 0x4

.field static final IOS:I = 0x1

.field static final LIQUID:I = 0x2

.field private static final LOCAL:Landroid/graphics/RectF;

.field private static final NODE:Landroid/graphics/RenderNode;

.field static final OFF:I

.field private static broken:Z

.field private static drew:Z

.field private static frost:Landroid/graphics/RenderEffect;

.field private static frostPx:F

.field private static shader:Landroid/graphics/RuntimeShader;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 28
    new-instance v0, Landroid/graphics/RenderNode;

    const-string v1, "owegv-search"

    invoke-direct {v0, v1}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    sput-object v0, Ldev/flexy/controlcenter/OwegvSearch;->NODE:Landroid/graphics/RenderNode;

    .line 29
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/OwegvSearch;->CLIP:Landroid/graphics/Path;

    .line 30
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/OwegvSearch;->LOCAL:Landroid/graphics/RectF;

    .line 35
    const/high16 v0, -0x40800000    # -1.0f

    sput v0, Ldev/flexy/controlcenter/OwegvSearch;->frostPx:F

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static capsule(Ldev/flexy/controlcenter/GalleryGlass;Landroid/graphics/Canvas;Landroid/graphics/RectF;FFIIFII)Z
    .registers 26

    .line 46
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p4

    const/4 v4, 0x0

    sput-boolean v4, Ldev/flexy/controlcenter/OwegvSearch;->drew:Z

    .line 47
    sget-boolean v5, Ldev/flexy/controlcenter/OwegvSearch;->broken:Z

    if-nez v5, :cond_1a7

    sget v5, Ldev/flexy/controlcenter/Owegv;->preset:I

    if-eqz v5, :cond_1a7

    invoke-static {}, Ldev/flexy/controlcenter/Owegv;->ready()Z

    move-result v5

    if-nez v5, :cond_1c

    move v1, v4

    goto/16 :goto_1a8

    .line 48
    :cond_1c
    iget-object v5, v0, Ldev/flexy/controlcenter/GalleryGlass;->content:Landroid/graphics/RenderNode;

    if-eqz v5, :cond_1a5

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->width()F

    move-result v5

    const/4 v6, 0x0

    cmpg-float v5, v5, v6

    if-lez v5, :cond_1a5

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->height()F

    move-result v5

    cmpg-float v5, v5, v6

    if-lez v5, :cond_1a5

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v5

    if-nez v5, :cond_3a

    move v1, v4

    goto/16 :goto_1a6

    .line 49
    :cond_3a
    const v5, 0x3a83126f    # 0.001f

    cmpg-float v5, p7, v5

    const/4 v7, 0x1

    if-gtz v5, :cond_43

    return v7

    .line 51
    :cond_43
    :try_start_43
    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->width()F

    move-result v5

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->height()F

    move-result v8

    invoke-static {v5, v8}, Ljava/lang/Math;->min(FF)F

    move-result v5

    const/high16 v8, 0x3f000000    # 0.5f

    mul-float/2addr v5, v8

    move/from16 v8, p3

    invoke-static {v8, v5}, Ljava/lang/Math;->min(FF)F

    move-result v5

    invoke-static {v6, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 52
    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->width()F

    move-result v8

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->height()F

    move-result v9

    move/from16 v10, p6

    invoke-static {v5, v8, v9, v3, v10}, Ldev/flexy/controlcenter/OwegvSearch;->params(FFFFI)Lcom/owegv/glass/GlassParams;

    move-result-object v8

    .line 55
    sget v9, Ldev/flexy/controlcenter/Owegv;->preset:I

    if-ne v9, v7, :cond_74

    cmpl-float v9, v3, v6

    if-lez v9, :cond_74

    move v9, v7

    goto :goto_75

    :cond_74
    move v9, v4

    .line 56
    :goto_75
    iget v10, v8, Lcom/owegv/glass/GlassParams;->refraction:F

    iget v11, v8, Lcom/owegv/glass/GlassParams;->blur:F

    const/high16 v12, 0x40000000    # 2.0f

    mul-float/2addr v11, v12

    add-float/2addr v10, v11

    iget v11, v8, Lcom/owegv/glass/GlassParams;->thickness:F

    const/high16 v13, 0x3e800000    # 0.25f

    mul-float/2addr v11, v13

    add-float/2addr v10, v11

    const/high16 v11, 0x40800000    # 4.0f

    add-float/2addr v10, v11

    if-eqz v9, :cond_8b

    mul-float v11, v3, v12

    goto :goto_8c

    :cond_8b
    move v11, v6

    :goto_8c
    add-float/2addr v10, v11

    .line 57
    iget v11, v2, Landroid/graphics/RectF;->left:F

    sub-float/2addr v11, v10

    invoke-static {v6, v11}, Ljava/lang/Math;->max(FF)F

    move-result v11

    float-to-double v11, v11

    invoke-static {v11, v12}, Ljava/lang/Math;->floor(D)D

    move-result-wide v11

    double-to-int v11, v11

    .line 58
    iget v12, v2, Landroid/graphics/RectF;->top:F

    sub-float/2addr v12, v10

    invoke-static {v6, v12}, Ljava/lang/Math;->max(FF)F

    move-result v6

    float-to-double v12, v6

    invoke-static {v12, v13}, Ljava/lang/Math;->floor(D)D

    move-result-wide v12

    double-to-int v6, v12

    .line 59
    move/from16 v12, p8

    invoke-static {v7, v12}, Ljava/lang/Math;->max(II)I

    move-result v12

    int-to-float v12, v12

    iget v13, v2, Landroid/graphics/RectF;->right:F

    add-float/2addr v13, v10

    invoke-static {v12, v13}, Ljava/lang/Math;->min(FF)F

    move-result v12

    float-to-double v12, v12

    invoke-static {v12, v13}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v12

    double-to-int v12, v12

    .line 60
    move/from16 v13, p9

    invoke-static {v7, v13}, Ljava/lang/Math;->max(II)I

    move-result v13

    int-to-float v13, v13

    iget v14, v2, Landroid/graphics/RectF;->bottom:F

    add-float/2addr v14, v10

    invoke-static {v13, v14}, Ljava/lang/Math;->min(FF)F

    move-result v10

    float-to-double v13, v10

    invoke-static {v13, v14}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v13

    double-to-int v10, v13

    .line 61
    sub-int v13, v12, v11

    if-lt v13, v7, :cond_198

    sub-int v14, v10, v6

    if-ge v14, v7, :cond_d9

    goto/16 :goto_198

    .line 62
    :cond_d9
    sget-object v15, Ldev/flexy/controlcenter/OwegvSearch;->LOCAL:Landroid/graphics/RectF;

    iget v4, v2, Landroid/graphics/RectF;->left:F

    int-to-float v7, v11

    sub-float/2addr v4, v7

    iget v1, v2, Landroid/graphics/RectF;->top:F

    move/from16 p3, v5

    int-to-float v5, v6

    sub-float/2addr v1, v5

    iget v3, v2, Landroid/graphics/RectF;->right:F

    sub-float/2addr v3, v7

    iget v7, v2, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v7, v5

    invoke-virtual {v15, v4, v1, v3, v7}, Landroid/graphics/RectF;->set(FFFF)V

    .line 64
    sget-object v1, Ldev/flexy/controlcenter/OwegvSearch;->shader:Landroid/graphics/RuntimeShader;

    if-nez v1, :cond_fb

    sget-object v1, Ldev/flexy/controlcenter/OwegvSearch;->LOCAL:Landroid/graphics/RectF;

    invoke-static {v1, v8}, Lcom/owegv/glass/Glass;->createRuntimeShader(Landroid/graphics/RectF;Lcom/owegv/glass/GlassParams;)Landroid/graphics/RuntimeShader;

    move-result-object v1

    sput-object v1, Ldev/flexy/controlcenter/OwegvSearch;->shader:Landroid/graphics/RuntimeShader;

    goto :goto_102

    .line 65
    :cond_fb
    sget-object v1, Ldev/flexy/controlcenter/OwegvSearch;->shader:Landroid/graphics/RuntimeShader;

    sget-object v3, Ldev/flexy/controlcenter/OwegvSearch;->LOCAL:Landroid/graphics/RectF;

    invoke-static {v1, v3, v8}, Lcom/owegv/glass/Glass;->updateShader(Landroid/graphics/RuntimeShader;Landroid/graphics/RectF;Lcom/owegv/glass/GlassParams;)V

    .line 67
    :goto_102
    sget-object v1, Ldev/flexy/controlcenter/OwegvSearch;->NODE:Landroid/graphics/RenderNode;

    invoke-virtual {v1, v11, v6, v12, v10}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    .line 68
    sget-object v1, Ldev/flexy/controlcenter/OwegvSearch;->NODE:Landroid/graphics/RenderNode;

    invoke-virtual {v1, v13, v14}, Landroid/graphics/RenderNode;->beginRecording(II)Landroid/graphics/RecordingCanvas;

    move-result-object v1
    :try_end_10d
    .catchall {:try_start_43 .. :try_end_10d} :catchall_19a

    .line 70
    move/from16 v3, p5

    :try_start_10f
    invoke-virtual {v1, v3}, Landroid/graphics/RecordingCanvas;->drawColor(I)V

    .line 71
    neg-int v3, v11

    int-to-float v3, v3

    neg-int v4, v6

    int-to-float v4, v4

    invoke-virtual {v1, v3, v4}, Landroid/graphics/RecordingCanvas;->translate(FF)V

    .line 72
    iget-object v0, v0, Ldev/flexy/controlcenter/GalleryGlass;->content:Landroid/graphics/RenderNode;

    invoke-virtual {v1, v0}, Landroid/graphics/RecordingCanvas;->drawRenderNode(Landroid/graphics/RenderNode;)V
    :try_end_11e
    .catchall {:try_start_10f .. :try_end_11e} :catchall_191

    .line 74
    :try_start_11e
    sget-object v0, Ldev/flexy/controlcenter/OwegvSearch;->NODE:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->endRecording()V

    .line 75
    nop

    .line 76
    sget-object v0, Ldev/flexy/controlcenter/OwegvSearch;->shader:Landroid/graphics/RuntimeShader;

    invoke-static {v0}, Lcom/owegv/glass/Glass;->createEffect(Landroid/graphics/RuntimeShader;)Landroid/graphics/RenderEffect;

    move-result-object v0

    .line 77
    if-eqz v9, :cond_14b

    .line 80
    sget-object v1, Ldev/flexy/controlcenter/OwegvSearch;->frost:Landroid/graphics/RenderEffect;

    if-eqz v1, :cond_139

    sget v1, Ldev/flexy/controlcenter/OwegvSearch;->frostPx:F

    move/from16 v3, p4

    cmpl-float v1, v1, v3

    if-eqz v1, :cond_145

    goto :goto_13b

    :cond_139
    move/from16 v3, p4

    .line 81
    :goto_13b
    sget-object v1, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-static {v3, v3, v1}, Landroid/graphics/RenderEffect;->createBlurEffect(FFLandroid/graphics/Shader$TileMode;)Landroid/graphics/RenderEffect;

    move-result-object v1

    sput-object v1, Ldev/flexy/controlcenter/OwegvSearch;->frost:Landroid/graphics/RenderEffect;

    .line 82
    sput v3, Ldev/flexy/controlcenter/OwegvSearch;->frostPx:F

    .line 84
    :cond_145
    sget-object v1, Ldev/flexy/controlcenter/OwegvSearch;->frost:Landroid/graphics/RenderEffect;

    invoke-static {v0, v1}, Landroid/graphics/RenderEffect;->createChainEffect(Landroid/graphics/RenderEffect;Landroid/graphics/RenderEffect;)Landroid/graphics/RenderEffect;

    move-result-object v0

    .line 86
    :cond_14b
    sget-object v1, Ldev/flexy/controlcenter/OwegvSearch;->NODE:Landroid/graphics/RenderNode;

    invoke-virtual {v1, v0}, Landroid/graphics/RenderNode;->setRenderEffect(Landroid/graphics/RenderEffect;)Z

    .line 88
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v1
    :try_end_154
    .catchall {:try_start_11e .. :try_end_154} :catchall_19a

    .line 90
    :try_start_154
    sget-object v0, Ldev/flexy/controlcenter/OwegvSearch;->CLIP:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->rewind()V

    .line 91
    sget-object v0, Ldev/flexy/controlcenter/OwegvSearch;->CLIP:Landroid/graphics/Path;

    sget-object v3, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    move/from16 v4, p3

    invoke-virtual {v0, v2, v4, v4, v3}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 92
    sget-object v0, Ldev/flexy/controlcenter/OwegvSearch;->CLIP:Landroid/graphics/Path;
    :try_end_164
    .catchall {:try_start_154 .. :try_end_164} :catchall_18a

    move-object/from16 v3, p1

    :try_start_166
    invoke-virtual {v3, v0}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 93
    const v0, 0x3f7fbe77    # 0.999f

    cmpg-float v0, p7, v0

    if-gez v0, :cond_17b

    const/high16 v0, 0x437f0000    # 255.0f

    mul-float v0, v0, p7

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {v3, v2, v0}, Landroid/graphics/Canvas;->saveLayerAlpha(Landroid/graphics/RectF;I)I

    .line 94
    :cond_17b
    sget-object v0, Ldev/flexy/controlcenter/OwegvSearch;->NODE:Landroid/graphics/RenderNode;

    invoke-virtual {v3, v0}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V
    :try_end_180
    .catchall {:try_start_166 .. :try_end_180} :catchall_188

    .line 96
    :try_start_180
    invoke-virtual {v3, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 97
    nop

    .line 98
    const/4 v1, 0x1

    sput-boolean v1, Ldev/flexy/controlcenter/OwegvSearch;->drew:Z

    .line 99
    return v1

    .line 96
    :catchall_188
    move-exception v0

    goto :goto_18d

    :catchall_18a
    move-exception v0

    move-object/from16 v3, p1

    :goto_18d
    invoke-virtual {v3, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 97
    throw v0

    .line 74
    :catchall_191
    move-exception v0

    sget-object v1, Ldev/flexy/controlcenter/OwegvSearch;->NODE:Landroid/graphics/RenderNode;

    invoke-virtual {v1}, Landroid/graphics/RenderNode;->endRecording()V

    .line 75
    throw v0
    :try_end_198
    .catchall {:try_start_180 .. :try_end_198} :catchall_19a

    .line 61
    :cond_198
    :goto_198
    const/4 v1, 0x0

    return v1

    .line 100
    :catchall_19a
    move-exception v0

    .line 101
    const/4 v1, 0x1

    sput-boolean v1, Ldev/flexy/controlcenter/OwegvSearch;->broken:Z

    .line 102
    const-string v1, "owegv search"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 103
    const/4 v1, 0x0

    return v1

    .line 48
    :cond_1a5
    move v1, v4

    :goto_1a6
    return v1

    .line 47
    :cond_1a7
    move v1, v4

    :goto_1a8
    return v1
.end method

.method static drew()Z
    .registers 1

    .line 39
    sget-boolean v0, Ldev/flexy/controlcenter/OwegvSearch;->drew:Z

    return v0
.end method

.method private static params(FFFFI)Lcom/owegv/glass/GlassParams;
    .registers 7

    .line 108
    invoke-static {p1, p2}, Ljava/lang/Math;->min(FF)F

    move-result p1

    .line 109
    const/high16 p2, 0x41880000    # 17.0f

    div-float/2addr p3, p2

    .line 110
    sget p2, Ldev/flexy/controlcenter/Owegv;->preset:I

    const/4 v0, 0x1

    const v1, 0x3e99999a    # 0.3f

    if-ne p2, v0, :cond_bc

    .line 114
    invoke-static {}, Lcom/owegv/glass/GlassParams;->builder()Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p2

    .line 115
    invoke-virtual {p2, p0}, Lcom/owegv/glass/GlassParams$Builder;->radius(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    mul-float p2, p1, v1

    .line 116
    invoke-virtual {p0, p2}, Lcom/owegv/glass/GlassParams$Builder;->thickness(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    const p2, 0x3e0f5c29    # 0.14f

    mul-float/2addr p1, p2

    .line 117
    invoke-virtual {p0, p1}, Lcom/owegv/glass/GlassParams$Builder;->refraction(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 118
    const p1, 0x3fcccccd    # 1.6f

    invoke-virtual {p0, p1}, Lcom/owegv/glass/GlassParams$Builder;->refractionCurve(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 119
    const/high16 p1, 0x40000000    # 2.0f

    invoke-virtual {p0, p1}, Lcom/owegv/glass/GlassParams$Builder;->blur(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 120
    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1}, Lcom/owegv/glass/GlassParams$Builder;->blurMix(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 121
    invoke-virtual {p0, v1}, Lcom/owegv/glass/GlassParams$Builder;->blurEdge(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 122
    if-eqz p4, :cond_3f

    goto :goto_42

    :cond_3f
    const p4, 0x66616161

    :goto_42
    invoke-virtual {p0, p4}, Lcom/owegv/glass/GlassParams$Builder;->tint(I)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 123
    const p2, 0x3f19999a    # 0.6f

    invoke-virtual {p0, p2}, Lcom/owegv/glass/GlassParams$Builder;->tintMix(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 124
    invoke-virtual {p0, p1}, Lcom/owegv/glass/GlassParams$Builder;->saturation(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 125
    invoke-virtual {p0, p1}, Lcom/owegv/glass/GlassParams$Builder;->brightness(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 126
    invoke-virtual {p0, p1}, Lcom/owegv/glass/GlassParams$Builder;->contrast(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 127
    invoke-virtual {p0, p1}, Lcom/owegv/glass/GlassParams$Builder;->opacity(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 128
    const/high16 p2, 0x43870000    # 270.0f

    invoke-virtual {p0, p2}, Lcom/owegv/glass/GlassParams$Builder;->lightAngle(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    const/high16 p2, 0x40400000    # 3.0f

    mul-float/2addr p2, p3

    .line 129
    invoke-static {p1, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    invoke-virtual {p0, p2}, Lcom/owegv/glass/GlassParams$Builder;->highlightWidth(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 130
    invoke-virtual {p0, v1}, Lcom/owegv/glass/GlassParams$Builder;->highlightStrength(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 131
    const p2, 0x40266666    # 2.6f

    invoke-virtual {p0, p2}, Lcom/owegv/glass/GlassParams$Builder;->highlightFalloff(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 132
    const/4 p2, -0x1

    invoke-virtual {p0, p2}, Lcom/owegv/glass/GlassParams$Builder;->highlightColor(I)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    const/high16 p4, 0x40c00000    # 6.0f

    mul-float/2addr p4, p3

    .line 133
    invoke-static {p1, p4}, Ljava/lang/Math;->max(FF)F

    move-result p4

    invoke-virtual {p0, p4}, Lcom/owegv/glass/GlassParams$Builder;->shadowWidth(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 134
    const p4, 0x3e23d70a    # 0.16f

    invoke-virtual {p0, p4}, Lcom/owegv/glass/GlassParams$Builder;->shadowStrength(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 135
    const p4, 0x400ccccd    # 2.2f

    invoke-virtual {p0, p4}, Lcom/owegv/glass/GlassParams$Builder;->shadowFalloff(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 136
    const/high16 p4, -0x1000000

    invoke-virtual {p0, p4}, Lcom/owegv/glass/GlassParams$Builder;->shadowColor(I)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    const p4, 0x3f2e147b    # 0.68f

    mul-float/2addr p3, p4

    .line 137
    invoke-static {p1, p3}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-virtual {p0, p1}, Lcom/owegv/glass/GlassParams$Builder;->borderWidth(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 138
    const p1, 0x3eb33333    # 0.35f

    invoke-virtual {p0, p1}, Lcom/owegv/glass/GlassParams$Builder;->borderStrength(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 139
    const p1, -0x8c8c8d

    invoke-virtual {p0, p2, p1}, Lcom/owegv/glass/GlassParams$Builder;->borderColors(II)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 140
    invoke-virtual {p0}, Lcom/owegv/glass/GlassParams$Builder;->build()Lcom/owegv/glass/GlassParams;

    move-result-object p0

    .line 114
    return-object p0

    .line 143
    :cond_bc
    sget p2, Ldev/flexy/controlcenter/Owegv;->preset:I

    packed-switch p2, :pswitch_data_106

    .line 154
    invoke-static {p0}, Lcom/owegv/glass/GlassParams;->liquid(F)Lcom/owegv/glass/GlassParams;

    move-result-object p2

    goto :goto_df

    .line 151
    :pswitch_c6
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->density:F

    invoke-static {p0, p2}, Lcom/owegv/glass/GlassParams;->dark(FF)Lcom/owegv/glass/GlassParams;

    move-result-object p2

    .line 152
    goto :goto_df

    .line 148
    :pswitch_d5
    invoke-static {p0}, Lcom/owegv/glass/GlassParams;->frosted(F)Lcom/owegv/glass/GlassParams;

    move-result-object p2

    .line 149
    goto :goto_df

    .line 145
    :pswitch_da
    invoke-static {p0}, Lcom/owegv/glass/GlassParams;->clear(F)Lcom/owegv/glass/GlassParams;

    move-result-object p2

    .line 146
    nop

    .line 157
    :goto_df
    invoke-virtual {p2}, Lcom/owegv/glass/GlassParams;->toBuilder()Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p3

    .line 158
    invoke-virtual {p3, p0}, Lcom/owegv/glass/GlassParams$Builder;->radius(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    iget p3, p2, Lcom/owegv/glass/GlassParams;->thickness:F

    mul-float/2addr v1, p1

    .line 159
    invoke-static {p3, v1}, Ljava/lang/Math;->min(FF)F

    move-result p3

    invoke-virtual {p0, p3}, Lcom/owegv/glass/GlassParams$Builder;->thickness(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    iget p2, p2, Lcom/owegv/glass/GlassParams;->refraction:F

    const p3, 0x3e4ccccd    # 0.2f

    mul-float/2addr p1, p3

    .line 160
    invoke-static {p2, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-virtual {p0, p1}, Lcom/owegv/glass/GlassParams$Builder;->refraction(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 161
    invoke-virtual {p0}, Lcom/owegv/glass/GlassParams$Builder;->build()Lcom/owegv/glass/GlassParams;

    move-result-object p0

    .line 157
    return-object p0

    nop

    :pswitch_data_106
    .packed-switch 0x3
        :pswitch_da
        :pswitch_d5
        :pswitch_c6
    .end packed-switch
.end method
