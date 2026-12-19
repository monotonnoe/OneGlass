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

.field private static shader:Landroid/graphics/RuntimeShader;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 27
    new-instance v0, Landroid/graphics/RenderNode;

    const-string v1, "owegv-search"

    invoke-direct {v0, v1}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    sput-object v0, Ldev/flexy/controlcenter/OwegvSearch;->NODE:Landroid/graphics/RenderNode;

    .line 28
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/OwegvSearch;->CLIP:Landroid/graphics/Path;

    .line 29
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/OwegvSearch;->LOCAL:Landroid/graphics/RectF;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static capsule(Ldev/flexy/controlcenter/GalleryGlass;Landroid/graphics/Canvas;Landroid/graphics/RectF;FFIIFII)Z
    .registers 26

    .line 43
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p5

    move/from16 v4, p7

    const/4 v5, 0x0

    sput-boolean v5, Ldev/flexy/controlcenter/OwegvSearch;->drew:Z

    .line 44
    sget v6, Ldev/flexy/controlcenter/Owegv;->preset:I

    if-nez v6, :cond_12

    return v5

    .line 46
    :cond_12
    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/OwegvGpu;->capsule(Ldev/flexy/controlcenter/GalleryGlass;Landroid/graphics/Canvas;Landroid/graphics/RectF;IF)Z

    move-result v6

    const/4 v7, 0x1

    if-eqz v6, :cond_1c

    .line 47
    sput-boolean v7, Ldev/flexy/controlcenter/OwegvSearch;->drew:Z

    .line 48
    return v7

    .line 50
    :cond_1c
    sget-boolean v6, Ldev/flexy/controlcenter/OwegvSearch;->broken:Z

    if-nez v6, :cond_180

    invoke-static {}, Ldev/flexy/controlcenter/Owegv;->ready()Z

    move-result v6

    if-nez v6, :cond_29

    move v1, v5

    goto/16 :goto_181

    .line 51
    :cond_29
    iget-object v6, v0, Ldev/flexy/controlcenter/GalleryGlass;->content:Landroid/graphics/RenderNode;

    if-eqz v6, :cond_17e

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->width()F

    move-result v6

    const/4 v8, 0x0

    cmpg-float v6, v6, v8

    if-lez v6, :cond_17e

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->height()F

    move-result v6

    cmpg-float v6, v6, v8

    if-lez v6, :cond_17e

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v6

    if-nez v6, :cond_47

    move v1, v5

    goto/16 :goto_17f

    .line 52
    :cond_47
    const v6, 0x3a83126f    # 0.001f

    cmpg-float v6, v4, v6

    if-gtz v6, :cond_4f

    return v7

    .line 54
    :cond_4f
    :try_start_4f
    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->width()F

    move-result v6

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->height()F

    move-result v9

    invoke-static {v6, v9}, Ljava/lang/Math;->min(FF)F

    move-result v6

    const/high16 v9, 0x3f000000    # 0.5f

    mul-float/2addr v6, v9

    move/from16 v9, p3

    invoke-static {v9, v6}, Ljava/lang/Math;->min(FF)F

    move-result v6

    invoke-static {v8, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    .line 55
    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->width()F

    move-result v9

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->height()F

    move-result v10

    move/from16 v11, p4

    move/from16 v12, p6

    invoke-static {v6, v9, v10, v11, v12}, Ldev/flexy/controlcenter/OwegvSearch;->params(FFFFI)Lcom/owegv/glass/GlassParams;

    move-result-object v9

    .line 58
    iget v10, v9, Lcom/owegv/glass/GlassParams;->refraction:F

    iget v11, v9, Lcom/owegv/glass/GlassParams;->blur:F

    const/high16 v12, 0x40000000    # 2.0f

    mul-float/2addr v11, v12

    add-float/2addr v10, v11

    iget v11, v9, Lcom/owegv/glass/GlassParams;->thickness:F

    const/high16 v12, 0x3e800000    # 0.25f

    mul-float/2addr v11, v12

    add-float/2addr v10, v11

    const/high16 v11, 0x40800000    # 4.0f

    add-float/2addr v10, v11

    .line 59
    iget v11, v2, Landroid/graphics/RectF;->left:F

    sub-float/2addr v11, v10

    invoke-static {v8, v11}, Ljava/lang/Math;->max(FF)F

    move-result v11

    float-to-double v11, v11

    invoke-static {v11, v12}, Ljava/lang/Math;->floor(D)D

    move-result-wide v11

    double-to-int v11, v11

    .line 60
    iget v12, v2, Landroid/graphics/RectF;->top:F

    sub-float/2addr v12, v10

    invoke-static {v8, v12}, Ljava/lang/Math;->max(FF)F

    move-result v8

    float-to-double v12, v8

    invoke-static {v12, v13}, Ljava/lang/Math;->floor(D)D

    move-result-wide v12

    double-to-int v8, v12

    .line 61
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

    .line 62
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

    .line 63
    sub-int v13, v12, v11

    if-lt v13, v7, :cond_171

    sub-int v14, v10, v8

    if-ge v14, v7, :cond_d5

    goto/16 :goto_171

    .line 64
    :cond_d5
    sget-object v15, Ldev/flexy/controlcenter/OwegvSearch;->LOCAL:Landroid/graphics/RectF;

    iget v5, v2, Landroid/graphics/RectF;->left:F

    int-to-float v7, v11

    sub-float/2addr v5, v7

    iget v4, v2, Landroid/graphics/RectF;->top:F

    int-to-float v1, v8

    sub-float/2addr v4, v1

    move/from16 p3, v6

    iget v6, v2, Landroid/graphics/RectF;->right:F

    sub-float/2addr v6, v7

    iget v7, v2, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v7, v1

    invoke-virtual {v15, v5, v4, v6, v7}, Landroid/graphics/RectF;->set(FFFF)V

    .line 66
    sget-object v1, Ldev/flexy/controlcenter/OwegvSearch;->shader:Landroid/graphics/RuntimeShader;

    if-nez v1, :cond_f7

    sget-object v1, Ldev/flexy/controlcenter/OwegvSearch;->LOCAL:Landroid/graphics/RectF;

    invoke-static {v1, v9}, Lcom/owegv/glass/Glass;->createRuntimeShader(Landroid/graphics/RectF;Lcom/owegv/glass/GlassParams;)Landroid/graphics/RuntimeShader;

    move-result-object v1

    sput-object v1, Ldev/flexy/controlcenter/OwegvSearch;->shader:Landroid/graphics/RuntimeShader;

    goto :goto_fe

    .line 67
    :cond_f7
    sget-object v1, Ldev/flexy/controlcenter/OwegvSearch;->shader:Landroid/graphics/RuntimeShader;

    sget-object v4, Ldev/flexy/controlcenter/OwegvSearch;->LOCAL:Landroid/graphics/RectF;

    invoke-static {v1, v4, v9}, Lcom/owegv/glass/Glass;->updateShader(Landroid/graphics/RuntimeShader;Landroid/graphics/RectF;Lcom/owegv/glass/GlassParams;)V

    .line 69
    :goto_fe
    sget-object v1, Ldev/flexy/controlcenter/OwegvSearch;->NODE:Landroid/graphics/RenderNode;

    invoke-virtual {v1, v11, v8, v12, v10}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    .line 70
    sget-object v1, Ldev/flexy/controlcenter/OwegvSearch;->NODE:Landroid/graphics/RenderNode;

    invoke-virtual {v1, v13, v14}, Landroid/graphics/RenderNode;->beginRecording(II)Landroid/graphics/RecordingCanvas;

    move-result-object v1
    :try_end_109
    .catchall {:try_start_4f .. :try_end_109} :catchall_173

    .line 72
    :try_start_109
    invoke-virtual {v1, v3}, Landroid/graphics/RecordingCanvas;->drawColor(I)V

    .line 73
    neg-int v3, v11

    int-to-float v3, v3

    neg-int v4, v8

    int-to-float v4, v4

    invoke-virtual {v1, v3, v4}, Landroid/graphics/RecordingCanvas;->translate(FF)V

    .line 74
    iget-object v0, v0, Ldev/flexy/controlcenter/GalleryGlass;->content:Landroid/graphics/RenderNode;

    invoke-virtual {v1, v0}, Landroid/graphics/RecordingCanvas;->drawRenderNode(Landroid/graphics/RenderNode;)V
    :try_end_118
    .catchall {:try_start_109 .. :try_end_118} :catchall_16a

    .line 76
    :try_start_118
    sget-object v0, Ldev/flexy/controlcenter/OwegvSearch;->NODE:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->endRecording()V

    .line 77
    nop

    .line 78
    sget-object v0, Ldev/flexy/controlcenter/OwegvSearch;->shader:Landroid/graphics/RuntimeShader;

    invoke-static {v0}, Lcom/owegv/glass/Glass;->createEffect(Landroid/graphics/RuntimeShader;)Landroid/graphics/RenderEffect;

    move-result-object v0

    .line 79
    sget-object v1, Ldev/flexy/controlcenter/OwegvSearch;->NODE:Landroid/graphics/RenderNode;

    invoke-virtual {v1, v0}, Landroid/graphics/RenderNode;->setRenderEffect(Landroid/graphics/RenderEffect;)Z

    .line 81
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v1
    :try_end_12d
    .catchall {:try_start_118 .. :try_end_12d} :catchall_173

    .line 83
    :try_start_12d
    sget-object v0, Ldev/flexy/controlcenter/OwegvSearch;->CLIP:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->rewind()V

    .line 84
    sget-object v0, Ldev/flexy/controlcenter/OwegvSearch;->CLIP:Landroid/graphics/Path;

    sget-object v3, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    move/from16 v4, p3

    invoke-virtual {v0, v2, v4, v4, v3}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 85
    sget-object v0, Ldev/flexy/controlcenter/OwegvSearch;->CLIP:Landroid/graphics/Path;
    :try_end_13d
    .catchall {:try_start_12d .. :try_end_13d} :catchall_163

    move-object/from16 v3, p1

    :try_start_13f
    invoke-virtual {v3, v0}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 86
    const v0, 0x3f7fbe77    # 0.999f

    cmpg-float v0, p7, v0

    if-gez v0, :cond_154

    const/high16 v0, 0x437f0000    # 255.0f

    mul-float v0, v0, p7

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {v3, v2, v0}, Landroid/graphics/Canvas;->saveLayerAlpha(Landroid/graphics/RectF;I)I

    .line 87
    :cond_154
    sget-object v0, Ldev/flexy/controlcenter/OwegvSearch;->NODE:Landroid/graphics/RenderNode;

    invoke-virtual {v3, v0}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V
    :try_end_159
    .catchall {:try_start_13f .. :try_end_159} :catchall_161

    .line 89
    :try_start_159
    invoke-virtual {v3, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 90
    nop

    .line 91
    const/4 v1, 0x1

    sput-boolean v1, Ldev/flexy/controlcenter/OwegvSearch;->drew:Z

    .line 92
    return v1

    .line 89
    :catchall_161
    move-exception v0

    goto :goto_166

    :catchall_163
    move-exception v0

    move-object/from16 v3, p1

    :goto_166
    invoke-virtual {v3, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 90
    throw v0

    .line 76
    :catchall_16a
    move-exception v0

    sget-object v1, Ldev/flexy/controlcenter/OwegvSearch;->NODE:Landroid/graphics/RenderNode;

    invoke-virtual {v1}, Landroid/graphics/RenderNode;->endRecording()V

    .line 77
    throw v0
    :try_end_171
    .catchall {:try_start_159 .. :try_end_171} :catchall_173

    .line 63
    :cond_171
    :goto_171
    const/4 v1, 0x0

    return v1

    .line 93
    :catchall_173
    move-exception v0

    .line 94
    const/4 v1, 0x1

    sput-boolean v1, Ldev/flexy/controlcenter/OwegvSearch;->broken:Z

    .line 95
    const-string v1, "owegv search"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 96
    const/4 v1, 0x0

    return v1

    .line 51
    :cond_17e
    move v1, v5

    :goto_17f
    return v1

    .line 50
    :cond_180
    move v1, v5

    :goto_181
    return v1
.end method

.method static drew()Z
    .registers 1

    .line 36
    sget-boolean v0, Ldev/flexy/controlcenter/OwegvSearch;->drew:Z

    return v0
.end method

.method private static params(FFFFI)Lcom/owegv/glass/GlassParams;
    .registers 5

    .line 101
    sget p1, Ldev/flexy/controlcenter/Owegv;->preset:I

    const/4 p2, 0x1

    if-ne p1, p2, :cond_ae

    .line 104
    invoke-static {p0}, Lcom/owegv/glass/GlassParams;->liquid(F)Lcom/owegv/glass/GlassParams;

    move-result-object p1

    invoke-virtual {p1}, Lcom/owegv/glass/GlassParams;->toBuilder()Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p1

    .line 105
    invoke-virtual {p1, p0}, Lcom/owegv/glass/GlassParams$Builder;->radius(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 106
    const/high16 p1, 0x42280000    # 42.0f

    invoke-virtual {p0, p1}, Lcom/owegv/glass/GlassParams$Builder;->thickness(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 107
    const/high16 p1, 0x41b00000    # 22.0f

    invoke-virtual {p0, p1}, Lcom/owegv/glass/GlassParams$Builder;->refraction(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 108
    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1}, Lcom/owegv/glass/GlassParams$Builder;->refractionCurve(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 109
    const/high16 p2, 0x41200000    # 10.0f

    invoke-virtual {p0, p2}, Lcom/owegv/glass/GlassParams$Builder;->blur(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 110
    const p2, 0x3f59999a    # 0.85f

    invoke-virtual {p0, p2}, Lcom/owegv/glass/GlassParams$Builder;->blurMix(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 111
    const p2, 0x3f19999a    # 0.6f

    invoke-virtual {p0, p2}, Lcom/owegv/glass/GlassParams$Builder;->blurEdge(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 112
    const p2, 0x331a2130

    invoke-virtual {p0, p2}, Lcom/owegv/glass/GlassParams$Builder;->tint(I)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 113
    const p2, 0x3f0ccccd    # 0.55f

    invoke-virtual {p0, p2}, Lcom/owegv/glass/GlassParams$Builder;->tintMix(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 114
    const p2, 0x3f933333    # 1.15f

    invoke-virtual {p0, p2}, Lcom/owegv/glass/GlassParams$Builder;->saturation(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 115
    const p2, 0x3f866666    # 1.05f

    invoke-virtual {p0, p2}, Lcom/owegv/glass/GlassParams$Builder;->brightness(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 116
    invoke-virtual {p0, p1}, Lcom/owegv/glass/GlassParams$Builder;->contrast(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 117
    const p1, 0x3f733333    # 0.95f

    invoke-virtual {p0, p1}, Lcom/owegv/glass/GlassParams$Builder;->opacity(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 118
    const/high16 p1, 0x43870000    # 270.0f

    invoke-virtual {p0, p1}, Lcom/owegv/glass/GlassParams$Builder;->lightAngle(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 119
    const/high16 p1, 0x41800000    # 16.0f

    invoke-virtual {p0, p1}, Lcom/owegv/glass/GlassParams$Builder;->highlightWidth(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 120
    const p2, 0x3e99999a    # 0.3f

    invoke-virtual {p0, p2}, Lcom/owegv/glass/GlassParams$Builder;->highlightStrength(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 121
    const p2, 0x40266666    # 2.6f

    invoke-virtual {p0, p2}, Lcom/owegv/glass/GlassParams$Builder;->highlightFalloff(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 122
    const/4 p2, -0x1

    invoke-virtual {p0, p2}, Lcom/owegv/glass/GlassParams$Builder;->highlightColor(I)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 123
    invoke-virtual {p0, p1}, Lcom/owegv/glass/GlassParams$Builder;->shadowWidth(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 124
    const p1, 0x3e23d70a    # 0.16f

    invoke-virtual {p0, p1}, Lcom/owegv/glass/GlassParams$Builder;->shadowStrength(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 125
    const p1, 0x400ccccd    # 2.2f

    invoke-virtual {p0, p1}, Lcom/owegv/glass/GlassParams$Builder;->shadowFalloff(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 126
    const/high16 p1, -0x1000000

    invoke-virtual {p0, p1}, Lcom/owegv/glass/GlassParams$Builder;->shadowColor(I)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 127
    const/high16 p1, 0x40000000    # 2.0f

    invoke-virtual {p0, p1}, Lcom/owegv/glass/GlassParams$Builder;->borderWidth(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 128
    const p1, 0x3eb33333    # 0.35f

    invoke-virtual {p0, p1}, Lcom/owegv/glass/GlassParams$Builder;->borderStrength(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 129
    const p1, -0x8c8c8d

    invoke-virtual {p0, p2, p1}, Lcom/owegv/glass/GlassParams$Builder;->borderColors(II)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 130
    invoke-virtual {p0}, Lcom/owegv/glass/GlassParams$Builder;->build()Lcom/owegv/glass/GlassParams;

    move-result-object p0

    .line 104
    return-object p0

    .line 133
    :cond_ae
    sget p1, Ldev/flexy/controlcenter/Owegv;->preset:I

    packed-switch p1, :pswitch_data_d2

    .line 141
    invoke-static {p0}, Lcom/owegv/glass/GlassParams;->liquid(F)Lcom/owegv/glass/GlassParams;

    move-result-object p0

    return-object p0

    .line 139
    :pswitch_b8
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    invoke-static {p0, p1}, Lcom/owegv/glass/GlassParams;->dark(FF)Lcom/owegv/glass/GlassParams;

    move-result-object p0

    return-object p0

    .line 137
    :pswitch_c7
    invoke-static {p0}, Lcom/owegv/glass/GlassParams;->frosted(F)Lcom/owegv/glass/GlassParams;

    move-result-object p0

    return-object p0

    .line 135
    :pswitch_cc
    invoke-static {p0}, Lcom/owegv/glass/GlassParams;->clear(F)Lcom/owegv/glass/GlassParams;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_d2
    .packed-switch 0x3
        :pswitch_cc
        :pswitch_c7
        :pswitch_b8
    .end packed-switch
.end method
