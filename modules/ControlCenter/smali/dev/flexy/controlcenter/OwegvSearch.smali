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

.field private static shader:Landroid/graphics/RuntimeShader;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 26
    new-instance v0, Landroid/graphics/RenderNode;

    const-string v1, "owegv-search"

    invoke-direct {v0, v1}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    sput-object v0, Ldev/flexy/controlcenter/OwegvSearch;->NODE:Landroid/graphics/RenderNode;

    .line 27
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/OwegvSearch;->CLIP:Landroid/graphics/Path;

    .line 28
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/OwegvSearch;->LOCAL:Landroid/graphics/RectF;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static capsule(Ldev/flexy/controlcenter/GalleryGlass;Landroid/graphics/Canvas;Landroid/graphics/RectF;FFIIFII)Z
    .registers 26

    .line 36
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p6

    sget-boolean v4, Ldev/flexy/controlcenter/OwegvSearch;->broken:Z

    if-nez v4, :cond_179

    sget v4, Ldev/flexy/controlcenter/Owegv;->preset:I

    if-eqz v4, :cond_179

    invoke-static {}, Ldev/flexy/controlcenter/Owegv;->ready()Z

    move-result v4

    if-nez v4, :cond_19

    const/4 v1, 0x0

    goto/16 :goto_17a

    .line 37
    :cond_19
    iget-object v4, v0, Ldev/flexy/controlcenter/GalleryGlass;->content:Landroid/graphics/RenderNode;

    if-eqz v4, :cond_177

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->width()F

    move-result v4

    const/4 v6, 0x0

    cmpg-float v4, v4, v6

    if-lez v4, :cond_177

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->height()F

    move-result v4

    cmpg-float v4, v4, v6

    if-lez v4, :cond_177

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v4

    if-nez v4, :cond_37

    const/4 v1, 0x0

    goto/16 :goto_178

    .line 38
    :cond_37
    const v4, 0x3a83126f    # 0.001f

    cmpg-float v4, p7, v4

    const/4 v7, 0x1

    if-gtz v4, :cond_40

    return v7

    .line 40
    :cond_40
    :try_start_40
    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->width()F

    move-result v4

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->height()F

    move-result v8

    invoke-static {v4, v8}, Ljava/lang/Math;->min(FF)F

    move-result v4

    const/high16 v8, 0x3f000000    # 0.5f

    mul-float/2addr v4, v8

    move/from16 v8, p3

    invoke-static {v8, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    invoke-static {v6, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 41
    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->width()F

    move-result v8

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->height()F

    move-result v9

    move/from16 v10, p4

    invoke-static {v4, v8, v9, v10}, Ldev/flexy/controlcenter/OwegvSearch;->params(FFFF)Lcom/owegv/glass/GlassParams;

    move-result-object v8

    .line 44
    iget v9, v8, Lcom/owegv/glass/GlassParams;->refraction:F

    iget v10, v8, Lcom/owegv/glass/GlassParams;->blur:F

    const/high16 v11, 0x40000000    # 2.0f

    mul-float/2addr v10, v11

    add-float/2addr v9, v10

    iget v10, v8, Lcom/owegv/glass/GlassParams;->thickness:F

    const/high16 v11, 0x3e800000    # 0.25f

    mul-float/2addr v10, v11

    add-float/2addr v9, v10

    const/high16 v10, 0x40800000    # 4.0f

    add-float/2addr v9, v10

    .line 45
    iget v10, v2, Landroid/graphics/RectF;->left:F

    sub-float/2addr v10, v9

    invoke-static {v6, v10}, Ljava/lang/Math;->max(FF)F

    move-result v10

    float-to-double v10, v10

    invoke-static {v10, v11}, Ljava/lang/Math;->floor(D)D

    move-result-wide v10

    double-to-int v10, v10

    .line 46
    iget v11, v2, Landroid/graphics/RectF;->top:F

    sub-float/2addr v11, v9

    invoke-static {v6, v11}, Ljava/lang/Math;->max(FF)F

    move-result v6

    float-to-double v11, v6

    invoke-static {v11, v12}, Ljava/lang/Math;->floor(D)D

    move-result-wide v11

    double-to-int v6, v11

    .line 47
    move/from16 v11, p8

    invoke-static {v7, v11}, Ljava/lang/Math;->max(II)I

    move-result v11

    int-to-float v11, v11

    iget v12, v2, Landroid/graphics/RectF;->right:F

    add-float/2addr v12, v9

    invoke-static {v11, v12}, Ljava/lang/Math;->min(FF)F

    move-result v11

    float-to-double v11, v11

    invoke-static {v11, v12}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v11

    double-to-int v11, v11

    .line 48
    move/from16 v12, p9

    invoke-static {v7, v12}, Ljava/lang/Math;->max(II)I

    move-result v12

    int-to-float v12, v12

    iget v13, v2, Landroid/graphics/RectF;->bottom:F

    add-float/2addr v13, v9

    invoke-static {v12, v13}, Ljava/lang/Math;->min(FF)F

    move-result v9

    float-to-double v12, v9

    invoke-static {v12, v13}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v12

    double-to-int v9, v12

    .line 49
    sub-int v12, v11, v10

    if-lt v12, v7, :cond_16a

    sub-int v13, v9, v6

    if-ge v13, v7, :cond_c4

    goto/16 :goto_16a

    .line 50
    :cond_c4
    sget-object v14, Ldev/flexy/controlcenter/OwegvSearch;->LOCAL:Landroid/graphics/RectF;

    iget v15, v2, Landroid/graphics/RectF;->left:F

    int-to-float v5, v10

    sub-float/2addr v15, v5

    iget v7, v2, Landroid/graphics/RectF;->top:F

    int-to-float v3, v6

    sub-float/2addr v7, v3

    iget v1, v2, Landroid/graphics/RectF;->right:F

    sub-float/2addr v1, v5

    iget v5, v2, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v5, v3

    invoke-virtual {v14, v15, v7, v1, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 52
    sget-object v1, Ldev/flexy/controlcenter/OwegvSearch;->shader:Landroid/graphics/RuntimeShader;

    if-nez v1, :cond_e4

    sget-object v1, Ldev/flexy/controlcenter/OwegvSearch;->LOCAL:Landroid/graphics/RectF;

    invoke-static {v1, v8}, Lcom/owegv/glass/Glass;->createRuntimeShader(Landroid/graphics/RectF;Lcom/owegv/glass/GlassParams;)Landroid/graphics/RuntimeShader;

    move-result-object v1

    sput-object v1, Ldev/flexy/controlcenter/OwegvSearch;->shader:Landroid/graphics/RuntimeShader;

    goto :goto_eb

    .line 53
    :cond_e4
    sget-object v1, Ldev/flexy/controlcenter/OwegvSearch;->shader:Landroid/graphics/RuntimeShader;

    sget-object v3, Ldev/flexy/controlcenter/OwegvSearch;->LOCAL:Landroid/graphics/RectF;

    invoke-static {v1, v3, v8}, Lcom/owegv/glass/Glass;->updateShader(Landroid/graphics/RuntimeShader;Landroid/graphics/RectF;Lcom/owegv/glass/GlassParams;)V

    .line 55
    :goto_eb
    sget-object v1, Ldev/flexy/controlcenter/OwegvSearch;->NODE:Landroid/graphics/RenderNode;

    invoke-virtual {v1, v10, v6, v11, v9}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    .line 56
    sget-object v1, Ldev/flexy/controlcenter/OwegvSearch;->NODE:Landroid/graphics/RenderNode;

    invoke-virtual {v1, v12, v13}, Landroid/graphics/RenderNode;->beginRecording(II)Landroid/graphics/RecordingCanvas;

    move-result-object v1
    :try_end_f6
    .catchall {:try_start_40 .. :try_end_f6} :catchall_16c

    .line 58
    move/from16 v3, p5

    :try_start_f8
    invoke-virtual {v1, v3}, Landroid/graphics/RecordingCanvas;->drawColor(I)V

    .line 59
    neg-int v3, v10

    int-to-float v3, v3

    neg-int v5, v6

    int-to-float v5, v5

    invoke-virtual {v1, v3, v5}, Landroid/graphics/RecordingCanvas;->translate(FF)V

    .line 60
    iget-object v0, v0, Ldev/flexy/controlcenter/GalleryGlass;->content:Landroid/graphics/RenderNode;

    invoke-virtual {v1, v0}, Landroid/graphics/RecordingCanvas;->drawRenderNode(Landroid/graphics/RenderNode;)V
    :try_end_107
    .catchall {:try_start_f8 .. :try_end_107} :catchall_163

    .line 62
    :try_start_107
    sget-object v0, Ldev/flexy/controlcenter/OwegvSearch;->NODE:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->endRecording()V

    .line 63
    nop

    .line 64
    sget-object v0, Ldev/flexy/controlcenter/OwegvSearch;->NODE:Landroid/graphics/RenderNode;

    sget-object v1, Ldev/flexy/controlcenter/OwegvSearch;->shader:Landroid/graphics/RuntimeShader;

    invoke-static {v1}, Lcom/owegv/glass/Glass;->createEffect(Landroid/graphics/RuntimeShader;)Landroid/graphics/RenderEffect;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/RenderNode;->setRenderEffect(Landroid/graphics/RenderEffect;)Z

    .line 66
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v1
    :try_end_11c
    .catchall {:try_start_107 .. :try_end_11c} :catchall_16c

    .line 68
    :try_start_11c
    sget-object v0, Ldev/flexy/controlcenter/OwegvSearch;->CLIP:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->rewind()V

    .line 69
    sget-object v0, Ldev/flexy/controlcenter/OwegvSearch;->CLIP:Landroid/graphics/Path;

    sget-object v3, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v2, v4, v4, v3}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 70
    sget-object v0, Ldev/flexy/controlcenter/OwegvSearch;->CLIP:Landroid/graphics/Path;
    :try_end_12a
    .catchall {:try_start_11c .. :try_end_12a} :catchall_15c

    move-object/from16 v3, p1

    :try_start_12c
    invoke-virtual {v3, v0}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 71
    const v0, 0x3f7fbe77    # 0.999f

    cmpg-float v0, p7, v0

    if-gez v0, :cond_141

    const/high16 v0, 0x437f0000    # 255.0f

    mul-float v0, v0, p7

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {v3, v2, v0}, Landroid/graphics/Canvas;->saveLayerAlpha(Landroid/graphics/RectF;I)I

    .line 72
    :cond_141
    sget-object v0, Ldev/flexy/controlcenter/OwegvSearch;->NODE:Landroid/graphics/RenderNode;

    invoke-virtual {v3, v0}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    .line 74
    sget v0, Ldev/flexy/controlcenter/Owegv;->preset:I

    const/4 v2, 0x1

    if-ne v0, v2, :cond_154

    move/from16 v0, p6

    ushr-int/lit8 v2, v0, 0x18

    if-eqz v2, :cond_154

    invoke-virtual {v3, v0}, Landroid/graphics/Canvas;->drawColor(I)V
    :try_end_154
    .catchall {:try_start_12c .. :try_end_154} :catchall_15a

    .line 76
    :cond_154
    :try_start_154
    invoke-virtual {v3, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 77
    nop

    .line 78
    const/4 v1, 0x1

    return v1

    .line 76
    :catchall_15a
    move-exception v0

    goto :goto_15f

    :catchall_15c
    move-exception v0

    move-object/from16 v3, p1

    :goto_15f
    invoke-virtual {v3, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 77
    throw v0

    .line 62
    :catchall_163
    move-exception v0

    sget-object v1, Ldev/flexy/controlcenter/OwegvSearch;->NODE:Landroid/graphics/RenderNode;

    invoke-virtual {v1}, Landroid/graphics/RenderNode;->endRecording()V

    .line 63
    throw v0
    :try_end_16a
    .catchall {:try_start_154 .. :try_end_16a} :catchall_16c

    .line 49
    :cond_16a
    :goto_16a
    const/4 v1, 0x0

    return v1

    .line 79
    :catchall_16c
    move-exception v0

    .line 80
    const/4 v1, 0x1

    sput-boolean v1, Ldev/flexy/controlcenter/OwegvSearch;->broken:Z

    .line 81
    const-string v1, "owegv search"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 82
    const/4 v1, 0x0

    return v1

    .line 37
    :cond_177
    const/4 v1, 0x0

    :goto_178
    return v1

    .line 36
    :cond_179
    const/4 v1, 0x0

    :goto_17a
    return v1
.end method

.method private static params(FFFF)Lcom/owegv/glass/GlassParams;
    .registers 7

    .line 87
    invoke-static {p1, p2}, Ljava/lang/Math;->min(FF)F

    move-result p1

    .line 88
    sget p2, Ldev/flexy/controlcenter/Owegv;->preset:I

    const/4 v0, 0x1

    const v1, 0x3e99999a    # 0.3f

    const/4 v2, 0x0

    if-ne p2, v0, :cond_6d

    .line 91
    invoke-static {}, Lcom/owegv/glass/GlassParams;->builder()Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p2

    .line 92
    invoke-virtual {p2, p0}, Lcom/owegv/glass/GlassParams$Builder;->radius(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    mul-float p2, p1, v1

    .line 93
    invoke-virtual {p0, p2}, Lcom/owegv/glass/GlassParams$Builder;->thickness(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    const p2, 0x3e0f5c29    # 0.14f

    mul-float/2addr p1, p2

    .line 94
    invoke-virtual {p0, p1}, Lcom/owegv/glass/GlassParams$Builder;->refraction(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 95
    const p1, 0x3fcccccd    # 1.6f

    invoke-virtual {p0, p1}, Lcom/owegv/glass/GlassParams$Builder;->refractionCurve(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    const/high16 p1, 0x3f000000    # 0.5f

    mul-float/2addr p3, p1

    .line 96
    invoke-static {v2, p3}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-virtual {p0, p1}, Lcom/owegv/glass/GlassParams$Builder;->blur(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 97
    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1}, Lcom/owegv/glass/GlassParams$Builder;->blurMix(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 98
    invoke-virtual {p0, v1}, Lcom/owegv/glass/GlassParams$Builder;->blurEdge(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 99
    const/4 p2, 0x0

    invoke-virtual {p0, p2}, Lcom/owegv/glass/GlassParams$Builder;->tint(I)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 100
    invoke-virtual {p0, v2}, Lcom/owegv/glass/GlassParams$Builder;->tintMix(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 101
    invoke-virtual {p0, p1}, Lcom/owegv/glass/GlassParams$Builder;->saturation(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 102
    invoke-virtual {p0, p1}, Lcom/owegv/glass/GlassParams$Builder;->brightness(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 103
    invoke-virtual {p0, p1}, Lcom/owegv/glass/GlassParams$Builder;->contrast(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 104
    invoke-virtual {p0, p1}, Lcom/owegv/glass/GlassParams$Builder;->opacity(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 105
    invoke-virtual {p0, v2}, Lcom/owegv/glass/GlassParams$Builder;->highlightStrength(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 106
    invoke-virtual {p0, v2}, Lcom/owegv/glass/GlassParams$Builder;->shadowStrength(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 107
    invoke-virtual {p0, v2}, Lcom/owegv/glass/GlassParams$Builder;->borderWidth(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 108
    invoke-virtual {p0, v2}, Lcom/owegv/glass/GlassParams$Builder;->borderStrength(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 109
    invoke-virtual {p0}, Lcom/owegv/glass/GlassParams$Builder;->build()Lcom/owegv/glass/GlassParams;

    move-result-object p0

    .line 91
    return-object p0

    .line 112
    :cond_6d
    sget p2, Ldev/flexy/controlcenter/Owegv;->preset:I

    packed-switch p2, :pswitch_data_be

    .line 123
    invoke-static {p0}, Lcom/owegv/glass/GlassParams;->liquid(F)Lcom/owegv/glass/GlassParams;

    move-result-object p2

    goto :goto_90

    .line 120
    :pswitch_77
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->density:F

    invoke-static {p0, p2}, Lcom/owegv/glass/GlassParams;->dark(FF)Lcom/owegv/glass/GlassParams;

    move-result-object p2

    .line 121
    goto :goto_90

    .line 117
    :pswitch_86
    invoke-static {p0}, Lcom/owegv/glass/GlassParams;->frosted(F)Lcom/owegv/glass/GlassParams;

    move-result-object p2

    .line 118
    goto :goto_90

    .line 114
    :pswitch_8b
    invoke-static {p0}, Lcom/owegv/glass/GlassParams;->clear(F)Lcom/owegv/glass/GlassParams;

    move-result-object p2

    .line 115
    nop

    .line 127
    :goto_90
    invoke-virtual {p2}, Lcom/owegv/glass/GlassParams;->toBuilder()Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p3

    .line 128
    invoke-virtual {p3, p0}, Lcom/owegv/glass/GlassParams$Builder;->radius(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    iget p3, p2, Lcom/owegv/glass/GlassParams;->thickness:F

    mul-float/2addr v1, p1

    .line 129
    invoke-static {p3, v1}, Ljava/lang/Math;->min(FF)F

    move-result p3

    invoke-virtual {p0, p3}, Lcom/owegv/glass/GlassParams$Builder;->thickness(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    iget p2, p2, Lcom/owegv/glass/GlassParams;->refraction:F

    const p3, 0x3e4ccccd    # 0.2f

    mul-float/2addr p1, p3

    .line 130
    invoke-static {p2, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-virtual {p0, p1}, Lcom/owegv/glass/GlassParams$Builder;->refraction(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 131
    invoke-virtual {p0, v2}, Lcom/owegv/glass/GlassParams$Builder;->borderWidth(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 132
    invoke-virtual {p0, v2}, Lcom/owegv/glass/GlassParams$Builder;->borderStrength(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 133
    invoke-virtual {p0}, Lcom/owegv/glass/GlassParams$Builder;->build()Lcom/owegv/glass/GlassParams;

    move-result-object p0

    .line 127
    return-object p0

    :pswitch_data_be
    .packed-switch 0x3
        :pswitch_8b
        :pswitch_86
        :pswitch_77
    .end packed-switch
.end method
