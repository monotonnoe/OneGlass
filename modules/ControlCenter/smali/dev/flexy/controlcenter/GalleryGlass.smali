.class final Ldev/flexy/controlcenter/GalleryGlass;
.super Ljava/lang/Object;
.source "GalleryGlass.java"


# instance fields
.field private blurPx:F

.field private final blurred:Landroid/graphics/RenderNode;

.field private final clip:Landroid/graphics/Path;

.field final content:Landroid/graphics/RenderNode;

.field private recording:Z


# direct methods
.method constructor <init>()V
    .registers 3

    .prologue
    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    new-instance v0, Landroid/graphics/RenderNode;

    const-string v1, "gallery"

    invoke-direct {v0, v1}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Ldev/flexy/controlcenter/GalleryGlass;->content:Landroid/graphics/RenderNode;

    .line 20
    new-instance v0, Landroid/graphics/RenderNode;

    const-string v1, "gallery-blur"

    invoke-direct {v0, v1}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Ldev/flexy/controlcenter/GalleryGlass;->blurred:Landroid/graphics/RenderNode;

    .line 21
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/GalleryGlass;->clip:Landroid/graphics/Path;

    .line 22
    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Ldev/flexy/controlcenter/GalleryGlass;->blurPx:F

    return-void
.end method


# virtual methods
.method abandon()V
    .registers 2

    .prologue
    .line 43
    iget-boolean v0, p0, Ldev/flexy/controlcenter/GalleryGlass;->recording:Z

    if-nez v0, :cond_5

    .line 49
    :goto_4
    return-void

    .line 44
    :cond_5
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/GalleryGlass;->recording:Z

    .line 46
    :try_start_8
    iget-object v0, p0, Ldev/flexy/controlcenter/GalleryGlass;->content:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->endRecording()V
    :try_end_d
    .catch Ljava/lang/Throwable; {:try_start_8 .. :try_end_d} :catch_e

    goto :goto_4

    .line 47
    :catch_e
    move-exception v0

    goto :goto_4
.end method

.method begin(II)Landroid/graphics/Canvas;
    .registers 8

    .prologue
    const/4 v4, 0x0

    const/4 v3, 0x1

    .line 27
    iget-object v0, p0, Ldev/flexy/controlcenter/GalleryGlass;->content:Landroid/graphics/RenderNode;

    invoke-static {v3, p1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {v3, p2}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-virtual {v0, v4, v4, v1, v2}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    .line 28
    iget-object v0, p0, Ldev/flexy/controlcenter/GalleryGlass;->content:Landroid/graphics/RenderNode;

    invoke-static {v3, p1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {v3, p2}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/RenderNode;->beginRecording(II)Landroid/graphics/RecordingCanvas;

    move-result-object v0

    .line 29
    iput-boolean v3, p0, Ldev/flexy/controlcenter/GalleryGlass;->recording:Z

    .line 30
    return-object v0
.end method

.method capsule(Landroid/graphics/Canvas;Landroid/graphics/RectF;FFIIFII)V
    .registers 15

    # 3.73: the search field is Glass by Owegv glass when its licence is loaded
    invoke-static/range {p0 .. p9}, Ldev/flexy/controlcenter/OwegvSearch;->capsule(Ldev/flexy/controlcenter/GalleryGlass;Landroid/graphics/Canvas;Landroid/graphics/RectF;FFIIFII)Z

    move-result v0

    if-eqz v0, :owegv_off

    return-void

    :owegv_off

    .prologue
    const/4 v4, 0x0

    const/4 v3, 0x1

    .line 59
    iget v0, p0, Ldev/flexy/controlcenter/GalleryGlass;->blurPx:F

    cmpl-float v0, p4, v0

    if-eqz v0, :cond_15

    .line 60
    iput p4, p0, Ldev/flexy/controlcenter/GalleryGlass;->blurPx:F

    .line 61
    iget-object v0, p0, Ldev/flexy/controlcenter/GalleryGlass;->blurred:Landroid/graphics/RenderNode;

    sget-object v1, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-static {p4, p4, v1}, Landroid/graphics/RenderEffect;->createBlurEffect(FFLandroid/graphics/Shader$TileMode;)Landroid/graphics/RenderEffect;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/RenderNode;->setRenderEffect(Landroid/graphics/RenderEffect;)Z

    .line 64
    :cond_15
    iget-object v0, p0, Ldev/flexy/controlcenter/GalleryGlass;->blurred:Landroid/graphics/RenderNode;

    invoke-static {v3, p8}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {v3, p9}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-virtual {v0, v4, v4, v1, v2}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    .line 65
    iget-object v0, p0, Ldev/flexy/controlcenter/GalleryGlass;->blurred:Landroid/graphics/RenderNode;

    invoke-static {v3, p8}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {v3, p9}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/RenderNode;->beginRecording(II)Landroid/graphics/RecordingCanvas;

    move-result-object v0

    .line 67
    :try_start_30
    invoke-virtual {v0, p5}, Landroid/graphics/RecordingCanvas;->drawColor(I)V

    .line 68
    iget-object v1, p0, Ldev/flexy/controlcenter/GalleryGlass;->content:Landroid/graphics/RenderNode;

    invoke-virtual {v0, v1}, Landroid/graphics/RecordingCanvas;->drawRenderNode(Landroid/graphics/RenderNode;)V
    :try_end_38
    .catchall {:try_start_30 .. :try_end_38} :catchall_69

    .line 70
    iget-object v0, p0, Ldev/flexy/controlcenter/GalleryGlass;->blurred:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->endRecording()V

    .line 72
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v1

    .line 74
    :try_start_41
    iget-object v0, p0, Ldev/flexy/controlcenter/GalleryGlass;->clip:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->rewind()V

    .line 75
    iget-object v0, p0, Ldev/flexy/controlcenter/GalleryGlass;->clip:Landroid/graphics/Path;

    sget-object v2, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, p2, p3, p3, v2}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 76
    iget-object v0, p0, Ldev/flexy/controlcenter/GalleryGlass;->clip:Landroid/graphics/Path;

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 77
    const v0, 0x3f7fbe77    # 0.999f

    cmpl-float v0, p7, v0

    if-ltz v0, :cond_70

    .line 78
    iget-object v0, p0, Ldev/flexy/controlcenter/GalleryGlass;->blurred:Landroid/graphics/RenderNode;

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    .line 79
    ushr-int/lit8 v0, p6, 0x18

    if-eqz v0, :cond_65

    invoke-virtual {p1, p6}, Landroid/graphics/Canvas;->drawColor(I)V
    :try_end_65
    .catchall {:try_start_41 .. :try_end_65} :catchall_8b

    .line 88
    :cond_65
    :goto_65
    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 90
    return-void

    .line 70
    :catchall_69
    move-exception v0

    iget-object v1, p0, Ldev/flexy/controlcenter/GalleryGlass;->blurred:Landroid/graphics/RenderNode;

    invoke-virtual {v1}, Landroid/graphics/RenderNode;->endRecording()V

    .line 71
    throw v0

    .line 81
    :cond_70
    const/high16 v0, 0x437f0000    # 255.0f

    mul-float/2addr v0, p7

    :try_start_73
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {p1, p2, v0}, Landroid/graphics/Canvas;->saveLayerAlpha(Landroid/graphics/RectF;I)I

    move-result v0

    .line 82
    iget-object v2, p0, Ldev/flexy/controlcenter/GalleryGlass;->blurred:Landroid/graphics/RenderNode;

    invoke-virtual {p1, v2}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    .line 83
    ushr-int/lit8 v2, p6, 0x18

    if-eqz v2, :cond_87

    invoke-virtual {p1, p6}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 84
    :cond_87
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V
    :try_end_8a
    .catchall {:try_start_73 .. :try_end_8a} :catchall_8b

    goto :goto_65

    .line 88
    :catchall_8b
    move-exception v0

    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 89
    throw v0
.end method

.method end(Landroid/graphics/Canvas;)V
    .registers 3

    .prologue
    .line 35
    iget-boolean v0, p0, Ldev/flexy/controlcenter/GalleryGlass;->recording:Z

    if-nez v0, :cond_5

    .line 39
    :goto_4
    return-void

    .line 36
    :cond_5
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/GalleryGlass;->recording:Z

    .line 37
    iget-object v0, p0, Ldev/flexy/controlcenter/GalleryGlass;->content:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->endRecording()V

    .line 38
    iget-object v0, p0, Ldev/flexy/controlcenter/GalleryGlass;->content:Landroid/graphics/RenderNode;

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    goto :goto_4
.end method
