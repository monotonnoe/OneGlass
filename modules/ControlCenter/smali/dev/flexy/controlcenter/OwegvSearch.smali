.class final Ldev/flexy/controlcenter/OwegvSearch;
.super Ljava/lang/Object;
.source "OwegvSearch.java"


# static fields
.field static final CLEAR:I = 0x2

.field private static final CLIP:Landroid/graphics/Path;

.field static final DARK:I = 0x4

.field static final FROSTED:I = 0x3

.field static final LIQUID:I = 0x1

.field private static final LOCAL:Landroid/graphics/RectF;

.field private static final NODE:Landroid/graphics/RenderNode;

.field static final OFF:I

.field private static broken:Z

.field private static shader:Landroid/graphics/RuntimeShader;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 25
    new-instance v0, Landroid/graphics/RenderNode;

    const-string v1, "owegv-search"

    invoke-direct {v0, v1}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    sput-object v0, Ldev/flexy/controlcenter/OwegvSearch;->NODE:Landroid/graphics/RenderNode;

    .line 26
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/OwegvSearch;->CLIP:Landroid/graphics/Path;

    .line 27
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/OwegvSearch;->LOCAL:Landroid/graphics/RectF;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static capsule(Ldev/flexy/controlcenter/GalleryGlass;Landroid/graphics/Canvas;Landroid/graphics/RectF;FFIIFII)Z
    .registers 26

    .line 35
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    sget-boolean v3, Ldev/flexy/controlcenter/OwegvSearch;->broken:Z

    if-nez v3, :cond_167

    sget v3, Ldev/flexy/controlcenter/Owegv;->preset:I

    if-eqz v3, :cond_167

    invoke-static {}, Ldev/flexy/controlcenter/Owegv;->ready()Z

    move-result v3

    if-nez v3, :cond_17

    const/4 v1, 0x0

    goto/16 :goto_168

    .line 36
    :cond_17
    iget-object v3, v0, Ldev/flexy/controlcenter/GalleryGlass;->content:Landroid/graphics/RenderNode;

    if-eqz v3, :cond_165

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->width()F

    move-result v3

    const/4 v5, 0x0

    cmpg-float v3, v3, v5

    if-lez v3, :cond_165

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->height()F

    move-result v3

    cmpg-float v3, v3, v5

    if-lez v3, :cond_165

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v3

    if-nez v3, :cond_35

    const/4 v1, 0x0

    goto/16 :goto_166

    .line 37
    :cond_35
    const v3, 0x3a83126f    # 0.001f

    cmpg-float v3, p7, v3

    const/4 v6, 0x1

    if-gtz v3, :cond_3e

    return v6

    .line 39
    :cond_3e
    :try_start_3e
    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->width()F

    move-result v3

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->height()F

    move-result v7

    invoke-static {v3, v7}, Ljava/lang/Math;->min(FF)F

    move-result v3

    const/high16 v7, 0x3f000000    # 0.5f

    mul-float/2addr v3, v7

    move/from16 v7, p3

    invoke-static {v7, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v5, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 40
    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->width()F

    move-result v7

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->height()F

    move-result v8

    invoke-static {v3, v7, v8}, Ldev/flexy/controlcenter/OwegvSearch;->params(FFF)Lcom/owegv/glass/GlassParams;

    move-result-object v7

    .line 43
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

    .line 44
    iget v9, v2, Landroid/graphics/RectF;->left:F

    sub-float/2addr v9, v8

    invoke-static {v5, v9}, Ljava/lang/Math;->max(FF)F

    move-result v9

    float-to-double v9, v9

    invoke-static {v9, v10}, Ljava/lang/Math;->floor(D)D

    move-result-wide v9

    double-to-int v9, v9

    .line 45
    iget v10, v2, Landroid/graphics/RectF;->top:F

    sub-float/2addr v10, v8

    invoke-static {v5, v10}, Ljava/lang/Math;->max(FF)F

    move-result v5

    float-to-double v10, v5

    invoke-static {v10, v11}, Ljava/lang/Math;->floor(D)D

    move-result-wide v10

    double-to-int v5, v10

    .line 46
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

    .line 47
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

    .line 48
    sub-int v11, v10, v9

    if-lt v11, v6, :cond_158

    sub-int v12, v8, v5

    if-ge v12, v6, :cond_c0

    goto/16 :goto_158

    .line 49
    :cond_c0
    sget-object v13, Ldev/flexy/controlcenter/OwegvSearch;->LOCAL:Landroid/graphics/RectF;

    iget v14, v2, Landroid/graphics/RectF;->left:F

    int-to-float v15, v9

    sub-float/2addr v14, v15

    iget v4, v2, Landroid/graphics/RectF;->top:F

    int-to-float v6, v5

    sub-float/2addr v4, v6

    iget v1, v2, Landroid/graphics/RectF;->right:F

    sub-float/2addr v1, v15

    iget v15, v2, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v15, v6

    invoke-virtual {v13, v14, v4, v1, v15}, Landroid/graphics/RectF;->set(FFFF)V

    .line 51
    sget-object v1, Ldev/flexy/controlcenter/OwegvSearch;->shader:Landroid/graphics/RuntimeShader;

    if-nez v1, :cond_e0

    sget-object v1, Ldev/flexy/controlcenter/OwegvSearch;->LOCAL:Landroid/graphics/RectF;

    invoke-static {v1, v7}, Lcom/owegv/glass/Glass;->createRuntimeShader(Landroid/graphics/RectF;Lcom/owegv/glass/GlassParams;)Landroid/graphics/RuntimeShader;

    move-result-object v1

    sput-object v1, Ldev/flexy/controlcenter/OwegvSearch;->shader:Landroid/graphics/RuntimeShader;

    goto :goto_e7

    .line 52
    :cond_e0
    sget-object v1, Ldev/flexy/controlcenter/OwegvSearch;->shader:Landroid/graphics/RuntimeShader;

    sget-object v4, Ldev/flexy/controlcenter/OwegvSearch;->LOCAL:Landroid/graphics/RectF;

    invoke-static {v1, v4, v7}, Lcom/owegv/glass/Glass;->updateShader(Landroid/graphics/RuntimeShader;Landroid/graphics/RectF;Lcom/owegv/glass/GlassParams;)V

    .line 54
    :goto_e7
    sget-object v1, Ldev/flexy/controlcenter/OwegvSearch;->NODE:Landroid/graphics/RenderNode;

    invoke-virtual {v1, v9, v5, v10, v8}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    .line 55
    sget-object v1, Ldev/flexy/controlcenter/OwegvSearch;->NODE:Landroid/graphics/RenderNode;

    invoke-virtual {v1, v11, v12}, Landroid/graphics/RenderNode;->beginRecording(II)Landroid/graphics/RecordingCanvas;

    move-result-object v1
    :try_end_f2
    .catchall {:try_start_3e .. :try_end_f2} :catchall_15a

    .line 57
    move/from16 v4, p5

    :try_start_f4
    invoke-virtual {v1, v4}, Landroid/graphics/RecordingCanvas;->drawColor(I)V

    .line 58
    neg-int v4, v9

    int-to-float v4, v4

    neg-int v5, v5

    int-to-float v5, v5

    invoke-virtual {v1, v4, v5}, Landroid/graphics/RecordingCanvas;->translate(FF)V

    .line 59
    iget-object v0, v0, Ldev/flexy/controlcenter/GalleryGlass;->content:Landroid/graphics/RenderNode;

    invoke-virtual {v1, v0}, Landroid/graphics/RecordingCanvas;->drawRenderNode(Landroid/graphics/RenderNode;)V
    :try_end_103
    .catchall {:try_start_f4 .. :try_end_103} :catchall_151

    .line 61
    :try_start_103
    sget-object v0, Ldev/flexy/controlcenter/OwegvSearch;->NODE:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->endRecording()V

    .line 62
    nop

    .line 63
    sget-object v0, Ldev/flexy/controlcenter/OwegvSearch;->NODE:Landroid/graphics/RenderNode;

    sget-object v1, Ldev/flexy/controlcenter/OwegvSearch;->shader:Landroid/graphics/RuntimeShader;

    invoke-static {v1}, Lcom/owegv/glass/Glass;->createEffect(Landroid/graphics/RuntimeShader;)Landroid/graphics/RenderEffect;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/RenderNode;->setRenderEffect(Landroid/graphics/RenderEffect;)Z

    .line 65
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v1
    :try_end_118
    .catchall {:try_start_103 .. :try_end_118} :catchall_15a

    .line 67
    :try_start_118
    sget-object v0, Ldev/flexy/controlcenter/OwegvSearch;->CLIP:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->rewind()V

    .line 68
    sget-object v0, Ldev/flexy/controlcenter/OwegvSearch;->CLIP:Landroid/graphics/Path;

    sget-object v4, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v2, v3, v3, v4}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 69
    sget-object v0, Ldev/flexy/controlcenter/OwegvSearch;->CLIP:Landroid/graphics/Path;
    :try_end_126
    .catchall {:try_start_118 .. :try_end_126} :catchall_14a

    move-object/from16 v3, p1

    :try_start_128
    invoke-virtual {v3, v0}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 70
    const v0, 0x3f7fbe77    # 0.999f

    cmpg-float v0, p7, v0

    if-gez v0, :cond_13d

    const/high16 v0, 0x437f0000    # 255.0f

    mul-float v0, v0, p7

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {v3, v2, v0}, Landroid/graphics/Canvas;->saveLayerAlpha(Landroid/graphics/RectF;I)I

    .line 71
    :cond_13d
    sget-object v0, Ldev/flexy/controlcenter/OwegvSearch;->NODE:Landroid/graphics/RenderNode;

    invoke-virtual {v3, v0}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V
    :try_end_142
    .catchall {:try_start_128 .. :try_end_142} :catchall_148

    .line 73
    :try_start_142
    invoke-virtual {v3, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 74
    nop

    .line 75
    const/4 v1, 0x1

    return v1

    .line 73
    :catchall_148
    move-exception v0

    goto :goto_14d

    :catchall_14a
    move-exception v0

    move-object/from16 v3, p1

    :goto_14d
    invoke-virtual {v3, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 74
    throw v0

    .line 61
    :catchall_151
    move-exception v0

    sget-object v1, Ldev/flexy/controlcenter/OwegvSearch;->NODE:Landroid/graphics/RenderNode;

    invoke-virtual {v1}, Landroid/graphics/RenderNode;->endRecording()V

    .line 62
    throw v0
    :try_end_158
    .catchall {:try_start_142 .. :try_end_158} :catchall_15a

    .line 48
    :cond_158
    :goto_158
    const/4 v1, 0x0

    return v1

    .line 76
    :catchall_15a
    move-exception v0

    .line 77
    const/4 v1, 0x1

    sput-boolean v1, Ldev/flexy/controlcenter/OwegvSearch;->broken:Z

    .line 78
    const-string v1, "owegv search"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 79
    const/4 v1, 0x0

    return v1

    .line 36
    :cond_165
    const/4 v1, 0x0

    :goto_166
    return v1

    .line 35
    :cond_167
    const/4 v1, 0x0

    :goto_168
    return v1
.end method

.method private static params(FFF)Lcom/owegv/glass/GlassParams;
    .registers 5

    .line 85
    sget v0, Ldev/flexy/controlcenter/Owegv;->preset:I

    packed-switch v0, :pswitch_data_50

    .line 96
    invoke-static {p0}, Lcom/owegv/glass/GlassParams;->liquid(F)Lcom/owegv/glass/GlassParams;

    move-result-object v0

    goto :goto_23

    .line 93
    :pswitch_a
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    invoke-static {p0, v0}, Lcom/owegv/glass/GlassParams;->dark(FF)Lcom/owegv/glass/GlassParams;

    move-result-object v0

    .line 94
    goto :goto_23

    .line 90
    :pswitch_19
    invoke-static {p0}, Lcom/owegv/glass/GlassParams;->frosted(F)Lcom/owegv/glass/GlassParams;

    move-result-object v0

    .line 91
    goto :goto_23

    .line 87
    :pswitch_1e
    invoke-static {p0}, Lcom/owegv/glass/GlassParams;->clear(F)Lcom/owegv/glass/GlassParams;

    move-result-object v0

    .line 88
    nop

    .line 99
    :goto_23
    invoke-static {p1, p2}, Ljava/lang/Math;->min(FF)F

    move-result p1

    .line 100
    invoke-virtual {v0}, Lcom/owegv/glass/GlassParams;->toBuilder()Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p2

    .line 101
    invoke-virtual {p2, p0}, Lcom/owegv/glass/GlassParams$Builder;->radius(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    iget p2, v0, Lcom/owegv/glass/GlassParams;->thickness:F

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v1, p1

    .line 102
    invoke-static {p2, v1}, Ljava/lang/Math;->min(FF)F

    move-result p2

    invoke-virtual {p0, p2}, Lcom/owegv/glass/GlassParams$Builder;->thickness(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    iget p2, v0, Lcom/owegv/glass/GlassParams;->refraction:F

    const v0, 0x3ecccccd    # 0.4f

    mul-float/2addr p1, v0

    .line 103
    invoke-static {p2, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-virtual {p0, p1}, Lcom/owegv/glass/GlassParams$Builder;->refraction(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 104
    invoke-virtual {p0}, Lcom/owegv/glass/GlassParams$Builder;->build()Lcom/owegv/glass/GlassParams;

    move-result-object p0

    .line 100
    return-object p0

    nop

    :pswitch_data_50
    .packed-switch 0x2
        :pswitch_1e
        :pswitch_19
        :pswitch_a
    .end packed-switch
.end method
