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

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static capsule(Ldev/flexy/controlcenter/GalleryGlass;Landroid/graphics/Canvas;Landroid/graphics/RectF;FFIIFII)Z
    .registers 26

    .line 42
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    const/4 v3, 0x0

    sput-boolean v3, Ldev/flexy/controlcenter/OwegvSearch;->drew:Z

    .line 43
    sget-boolean v4, Ldev/flexy/controlcenter/OwegvSearch;->broken:Z

    if-nez v4, :cond_170

    sget v4, Ldev/flexy/controlcenter/Owegv;->preset:I

    if-eqz v4, :cond_170

    invoke-static {}, Ldev/flexy/controlcenter/Owegv;->ready()Z

    move-result v4

    if-nez v4, :cond_1a

    move v1, v3

    goto/16 :goto_171

    .line 44
    :cond_1a
    iget-object v4, v0, Ldev/flexy/controlcenter/GalleryGlass;->content:Landroid/graphics/RenderNode;

    if-eqz v4, :cond_16e

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->width()F

    move-result v4

    const/4 v5, 0x0

    cmpg-float v4, v4, v5

    if-lez v4, :cond_16e

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->height()F

    move-result v4

    cmpg-float v4, v4, v5

    if-lez v4, :cond_16e

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v4

    if-nez v4, :cond_38

    move v1, v3

    goto/16 :goto_16f

    .line 45
    :cond_38
    const v4, 0x3a83126f    # 0.001f

    cmpg-float v4, p7, v4

    const/4 v6, 0x1

    if-gtz v4, :cond_41

    return v6

    .line 47
    :cond_41
    :try_start_41
    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->width()F

    move-result v4

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->height()F

    move-result v7

    invoke-static {v4, v7}, Ljava/lang/Math;->min(FF)F

    move-result v4

    const/high16 v7, 0x3f000000    # 0.5f

    mul-float/2addr v4, v7

    move/from16 v7, p3

    invoke-static {v7, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    invoke-static {v5, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 48
    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->width()F

    move-result v7

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->height()F

    move-result v8

    move/from16 v9, p4

    move/from16 v10, p6

    invoke-static {v4, v7, v8, v9, v10}, Ldev/flexy/controlcenter/OwegvSearch;->params(FFFFI)Lcom/owegv/glass/GlassParams;

    move-result-object v7

    .line 51
    iget v8, v7, Lcom/owegv/glass/GlassParams;->refraction:F

    iget v9, v7, Lcom/owegv/glass/GlassParams;->blur:F

    const/high16 v10, 0x40000000    # 2.0f

    mul-float/2addr v9, v10

    add-float/2addr v8, v9

    iget v9, v7, Lcom/owegv/glass/GlassParams;->thickness:F

    const/high16 v10, 0x3e800000    # 0.25f

    mul-float/2addr v9, v10

    add-float/2addr v8, v9

    const/high16 v9, 0x40800000    # 4.0f

    add-float/2addr v8, v9

    .line 52
    iget v9, v2, Landroid/graphics/RectF;->left:F

    sub-float/2addr v9, v8

    invoke-static {v5, v9}, Ljava/lang/Math;->max(FF)F

    move-result v9

    float-to-double v9, v9

    invoke-static {v9, v10}, Ljava/lang/Math;->floor(D)D

    move-result-wide v9

    double-to-int v9, v9

    .line 53
    iget v10, v2, Landroid/graphics/RectF;->top:F

    sub-float/2addr v10, v8

    invoke-static {v5, v10}, Ljava/lang/Math;->max(FF)F

    move-result v5

    float-to-double v10, v5

    invoke-static {v10, v11}, Ljava/lang/Math;->floor(D)D

    move-result-wide v10

    double-to-int v5, v10

    .line 54
    move/from16 v10, p8

    invoke-static {v6, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    int-to-float v10, v10

    iget v11, v2, Landroid/graphics/RectF;->right:F

    add-float/2addr v11, v8

    invoke-static {v10, v11}, Ljava/lang/Math;->min(FF)F

    move-result v10

    float-to-double v10, v10

    invoke-static {v10, v11}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v10

    double-to-int v10, v10

    .line 55
    move/from16 v11, p9

    invoke-static {v6, v11}, Ljava/lang/Math;->max(II)I

    move-result v11

    int-to-float v11, v11

    iget v12, v2, Landroid/graphics/RectF;->bottom:F

    add-float/2addr v12, v8

    invoke-static {v11, v12}, Ljava/lang/Math;->min(FF)F

    move-result v8

    float-to-double v11, v8

    invoke-static {v11, v12}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v11

    double-to-int v8, v11

    .line 56
    sub-int v11, v10, v9

    if-lt v11, v6, :cond_161

    sub-int v12, v8, v5

    if-ge v12, v6, :cond_c7

    goto/16 :goto_161

    .line 57
    :cond_c7
    sget-object v13, Ldev/flexy/controlcenter/OwegvSearch;->LOCAL:Landroid/graphics/RectF;

    iget v14, v2, Landroid/graphics/RectF;->left:F

    int-to-float v15, v9

    sub-float/2addr v14, v15

    iget v3, v2, Landroid/graphics/RectF;->top:F

    int-to-float v6, v5

    sub-float/2addr v3, v6

    iget v1, v2, Landroid/graphics/RectF;->right:F

    sub-float/2addr v1, v15

    iget v15, v2, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v15, v6

    invoke-virtual {v13, v14, v3, v1, v15}, Landroid/graphics/RectF;->set(FFFF)V

    .line 59
    sget-object v1, Ldev/flexy/controlcenter/OwegvSearch;->shader:Landroid/graphics/RuntimeShader;

    if-nez v1, :cond_e7

    sget-object v1, Ldev/flexy/controlcenter/OwegvSearch;->LOCAL:Landroid/graphics/RectF;

    invoke-static {v1, v7}, Lcom/owegv/glass/Glass;->createRuntimeShader(Landroid/graphics/RectF;Lcom/owegv/glass/GlassParams;)Landroid/graphics/RuntimeShader;

    move-result-object v1

    sput-object v1, Ldev/flexy/controlcenter/OwegvSearch;->shader:Landroid/graphics/RuntimeShader;

    goto :goto_ee

    .line 60
    :cond_e7
    sget-object v1, Ldev/flexy/controlcenter/OwegvSearch;->shader:Landroid/graphics/RuntimeShader;

    sget-object v3, Ldev/flexy/controlcenter/OwegvSearch;->LOCAL:Landroid/graphics/RectF;

    invoke-static {v1, v3, v7}, Lcom/owegv/glass/Glass;->updateShader(Landroid/graphics/RuntimeShader;Landroid/graphics/RectF;Lcom/owegv/glass/GlassParams;)V

    .line 62
    :goto_ee
    sget-object v1, Ldev/flexy/controlcenter/OwegvSearch;->NODE:Landroid/graphics/RenderNode;

    invoke-virtual {v1, v9, v5, v10, v8}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    .line 63
    sget-object v1, Ldev/flexy/controlcenter/OwegvSearch;->NODE:Landroid/graphics/RenderNode;

    invoke-virtual {v1, v11, v12}, Landroid/graphics/RenderNode;->beginRecording(II)Landroid/graphics/RecordingCanvas;

    move-result-object v1
    :try_end_f9
    .catchall {:try_start_41 .. :try_end_f9} :catchall_163

    .line 65
    move/from16 v3, p5

    :try_start_fb
    invoke-virtual {v1, v3}, Landroid/graphics/RecordingCanvas;->drawColor(I)V

    .line 66
    neg-int v3, v9

    int-to-float v3, v3

    neg-int v5, v5

    int-to-float v5, v5

    invoke-virtual {v1, v3, v5}, Landroid/graphics/RecordingCanvas;->translate(FF)V

    .line 67
    iget-object v0, v0, Ldev/flexy/controlcenter/GalleryGlass;->content:Landroid/graphics/RenderNode;

    invoke-virtual {v1, v0}, Landroid/graphics/RecordingCanvas;->drawRenderNode(Landroid/graphics/RenderNode;)V
    :try_end_10a
    .catchall {:try_start_fb .. :try_end_10a} :catchall_15a

    .line 69
    :try_start_10a
    sget-object v0, Ldev/flexy/controlcenter/OwegvSearch;->NODE:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->endRecording()V

    .line 70
    nop

    .line 71
    sget-object v0, Ldev/flexy/controlcenter/OwegvSearch;->NODE:Landroid/graphics/RenderNode;

    sget-object v1, Ldev/flexy/controlcenter/OwegvSearch;->shader:Landroid/graphics/RuntimeShader;

    invoke-static {v1}, Lcom/owegv/glass/Glass;->createEffect(Landroid/graphics/RuntimeShader;)Landroid/graphics/RenderEffect;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/RenderNode;->setRenderEffect(Landroid/graphics/RenderEffect;)Z

    .line 73
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v1
    :try_end_11f
    .catchall {:try_start_10a .. :try_end_11f} :catchall_163

    .line 75
    :try_start_11f
    sget-object v0, Ldev/flexy/controlcenter/OwegvSearch;->CLIP:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->rewind()V

    .line 76
    sget-object v0, Ldev/flexy/controlcenter/OwegvSearch;->CLIP:Landroid/graphics/Path;

    sget-object v3, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v2, v4, v4, v3}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 77
    sget-object v0, Ldev/flexy/controlcenter/OwegvSearch;->CLIP:Landroid/graphics/Path;
    :try_end_12d
    .catchall {:try_start_11f .. :try_end_12d} :catchall_153

    move-object/from16 v3, p1

    :try_start_12f
    invoke-virtual {v3, v0}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 78
    const v0, 0x3f7fbe77    # 0.999f

    cmpg-float v0, p7, v0

    if-gez v0, :cond_144

    const/high16 v0, 0x437f0000    # 255.0f

    mul-float v0, v0, p7

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {v3, v2, v0}, Landroid/graphics/Canvas;->saveLayerAlpha(Landroid/graphics/RectF;I)I

    .line 79
    :cond_144
    sget-object v0, Ldev/flexy/controlcenter/OwegvSearch;->NODE:Landroid/graphics/RenderNode;

    invoke-virtual {v3, v0}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V
    :try_end_149
    .catchall {:try_start_12f .. :try_end_149} :catchall_151

    .line 81
    :try_start_149
    invoke-virtual {v3, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 82
    nop

    .line 83
    const/4 v1, 0x1

    sput-boolean v1, Ldev/flexy/controlcenter/OwegvSearch;->drew:Z

    .line 84
    return v1

    .line 81
    :catchall_151
    move-exception v0

    goto :goto_156

    :catchall_153
    move-exception v0

    move-object/from16 v3, p1

    :goto_156
    invoke-virtual {v3, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 82
    throw v0

    .line 69
    :catchall_15a
    move-exception v0

    sget-object v1, Ldev/flexy/controlcenter/OwegvSearch;->NODE:Landroid/graphics/RenderNode;

    invoke-virtual {v1}, Landroid/graphics/RenderNode;->endRecording()V

    .line 70
    throw v0
    :try_end_161
    .catchall {:try_start_149 .. :try_end_161} :catchall_163

    .line 56
    :cond_161
    :goto_161
    const/4 v1, 0x0

    return v1

    .line 85
    :catchall_163
    move-exception v0

    .line 86
    const/4 v1, 0x1

    sput-boolean v1, Ldev/flexy/controlcenter/OwegvSearch;->broken:Z

    .line 87
    const-string v1, "owegv search"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 88
    const/4 v1, 0x0

    return v1

    .line 44
    :cond_16e
    move v1, v3

    :goto_16f
    return v1

    .line 43
    :cond_170
    move v1, v3

    :goto_171
    return v1
.end method

.method static drew()Z
    .registers 1

    .line 35
    sget-boolean v0, Ldev/flexy/controlcenter/OwegvSearch;->drew:Z

    return v0
.end method

.method private static params(FFFFI)Lcom/owegv/glass/GlassParams;
    .registers 8

    .line 93
    invoke-static {p1, p2}, Ljava/lang/Math;->min(FF)F

    move-result p1

    .line 94
    const/high16 p2, 0x41880000    # 17.0f

    div-float p2, p3, p2

    .line 95
    sget v0, Ldev/flexy/controlcenter/Owegv;->preset:I

    const/4 v1, 0x1

    const v2, 0x3e99999a    # 0.3f

    if-ne v0, v1, :cond_c3

    .line 99
    invoke-static {}, Lcom/owegv/glass/GlassParams;->builder()Lcom/owegv/glass/GlassParams$Builder;

    move-result-object v0

    .line 100
    invoke-virtual {v0, p0}, Lcom/owegv/glass/GlassParams$Builder;->radius(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    mul-float v0, p1, v2

    .line 101
    invoke-virtual {p0, v0}, Lcom/owegv/glass/GlassParams$Builder;->thickness(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    const v0, 0x3e0f5c29    # 0.14f

    mul-float/2addr p1, v0

    .line 102
    invoke-virtual {p0, p1}, Lcom/owegv/glass/GlassParams$Builder;->refraction(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 103
    const p1, 0x3fcccccd    # 1.6f

    invoke-virtual {p0, p1}, Lcom/owegv/glass/GlassParams$Builder;->refractionCurve(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    const/high16 p1, 0x3f000000    # 0.5f

    mul-float/2addr p3, p1

    .line 104
    const/4 p1, 0x0

    invoke-static {p1, p3}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-virtual {p0, p1}, Lcom/owegv/glass/GlassParams$Builder;->blur(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 105
    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1}, Lcom/owegv/glass/GlassParams$Builder;->blurMix(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 106
    invoke-virtual {p0, v2}, Lcom/owegv/glass/GlassParams$Builder;->blurEdge(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 107
    if-eqz p4, :cond_46

    goto :goto_49

    :cond_46
    const p4, 0x66616161

    :goto_49
    invoke-virtual {p0, p4}, Lcom/owegv/glass/GlassParams$Builder;->tint(I)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 108
    const p3, 0x3f19999a    # 0.6f

    invoke-virtual {p0, p3}, Lcom/owegv/glass/GlassParams$Builder;->tintMix(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 109
    invoke-virtual {p0, p1}, Lcom/owegv/glass/GlassParams$Builder;->saturation(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 110
    invoke-virtual {p0, p1}, Lcom/owegv/glass/GlassParams$Builder;->brightness(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 111
    invoke-virtual {p0, p1}, Lcom/owegv/glass/GlassParams$Builder;->contrast(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 112
    invoke-virtual {p0, p1}, Lcom/owegv/glass/GlassParams$Builder;->opacity(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 113
    const/high16 p3, 0x43870000    # 270.0f

    invoke-virtual {p0, p3}, Lcom/owegv/glass/GlassParams$Builder;->lightAngle(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    const/high16 p3, 0x40400000    # 3.0f

    mul-float/2addr p3, p2

    .line 114
    invoke-static {p1, p3}, Ljava/lang/Math;->max(FF)F

    move-result p3

    invoke-virtual {p0, p3}, Lcom/owegv/glass/GlassParams$Builder;->highlightWidth(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 115
    invoke-virtual {p0, v2}, Lcom/owegv/glass/GlassParams$Builder;->highlightStrength(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 116
    const p3, 0x40266666    # 2.6f

    invoke-virtual {p0, p3}, Lcom/owegv/glass/GlassParams$Builder;->highlightFalloff(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 117
    const/4 p3, -0x1

    invoke-virtual {p0, p3}, Lcom/owegv/glass/GlassParams$Builder;->highlightColor(I)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    const/high16 p4, 0x40c00000    # 6.0f

    mul-float/2addr p4, p2

    .line 118
    invoke-static {p1, p4}, Ljava/lang/Math;->max(FF)F

    move-result p4

    invoke-virtual {p0, p4}, Lcom/owegv/glass/GlassParams$Builder;->shadowWidth(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 119
    const p4, 0x3e23d70a    # 0.16f

    invoke-virtual {p0, p4}, Lcom/owegv/glass/GlassParams$Builder;->shadowStrength(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 120
    const p4, 0x400ccccd    # 2.2f

    invoke-virtual {p0, p4}, Lcom/owegv/glass/GlassParams$Builder;->shadowFalloff(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 121
    const/high16 p4, -0x1000000

    invoke-virtual {p0, p4}, Lcom/owegv/glass/GlassParams$Builder;->shadowColor(I)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    const p4, 0x3f2e147b    # 0.68f

    mul-float/2addr p2, p4

    .line 122
    invoke-static {p1, p2}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-virtual {p0, p1}, Lcom/owegv/glass/GlassParams$Builder;->borderWidth(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 123
    const p1, 0x3eb33333    # 0.35f

    invoke-virtual {p0, p1}, Lcom/owegv/glass/GlassParams$Builder;->borderStrength(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 124
    const p1, -0x8c8c8d

    invoke-virtual {p0, p3, p1}, Lcom/owegv/glass/GlassParams$Builder;->borderColors(II)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 125
    invoke-virtual {p0}, Lcom/owegv/glass/GlassParams$Builder;->build()Lcom/owegv/glass/GlassParams;

    move-result-object p0

    .line 99
    return-object p0

    .line 128
    :cond_c3
    sget p2, Ldev/flexy/controlcenter/Owegv;->preset:I

    packed-switch p2, :pswitch_data_10c

    .line 139
    invoke-static {p0}, Lcom/owegv/glass/GlassParams;->liquid(F)Lcom/owegv/glass/GlassParams;

    move-result-object p2

    goto :goto_e6

    .line 136
    :pswitch_cd
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->density:F

    invoke-static {p0, p2}, Lcom/owegv/glass/GlassParams;->dark(FF)Lcom/owegv/glass/GlassParams;

    move-result-object p2

    .line 137
    goto :goto_e6

    .line 133
    :pswitch_dc
    invoke-static {p0}, Lcom/owegv/glass/GlassParams;->frosted(F)Lcom/owegv/glass/GlassParams;

    move-result-object p2

    .line 134
    goto :goto_e6

    .line 130
    :pswitch_e1
    invoke-static {p0}, Lcom/owegv/glass/GlassParams;->clear(F)Lcom/owegv/glass/GlassParams;

    move-result-object p2

    .line 131
    nop

    .line 142
    :goto_e6
    invoke-virtual {p2}, Lcom/owegv/glass/GlassParams;->toBuilder()Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p3

    .line 143
    invoke-virtual {p3, p0}, Lcom/owegv/glass/GlassParams$Builder;->radius(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    iget p3, p2, Lcom/owegv/glass/GlassParams;->thickness:F

    mul-float/2addr v2, p1

    .line 144
    invoke-static {p3, v2}, Ljava/lang/Math;->min(FF)F

    move-result p3

    invoke-virtual {p0, p3}, Lcom/owegv/glass/GlassParams$Builder;->thickness(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    iget p2, p2, Lcom/owegv/glass/GlassParams;->refraction:F

    const p3, 0x3e4ccccd    # 0.2f

    mul-float/2addr p1, p3

    .line 145
    invoke-static {p2, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-virtual {p0, p1}, Lcom/owegv/glass/GlassParams$Builder;->refraction(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 146
    invoke-virtual {p0}, Lcom/owegv/glass/GlassParams$Builder;->build()Lcom/owegv/glass/GlassParams;

    move-result-object p0

    .line 142
    return-object p0

    :pswitch_data_10c
    .packed-switch 0x3
        :pswitch_e1
        :pswitch_dc
        :pswitch_cd
    .end packed-switch
.end method
