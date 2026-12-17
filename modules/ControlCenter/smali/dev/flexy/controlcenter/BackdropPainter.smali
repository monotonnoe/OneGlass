.class final Ldev/flexy/controlcenter/BackdropPainter;
.super Ljava/lang/Object;
.source "BackdropPainter.java"

# interfaces
.implements Ldev/flexy/controlcenter/Backdrop$Listener;


# static fields
.field static final DIM:I

.field private static final FADE_MS:J = 0xb4L

.field static final FEATHER_STEPS:I = 0xc

.field static final OUTSIDE_DIM:F = 0.45f


# instance fields
.field private appearAt:J

.field private blurShader:Landroid/graphics/BitmapShader;

.field private changedAt:J

.field private final dim:Landroid/graphics/Paint;

.field private final loc:[I

.field private final matrix:Landroid/graphics/Matrix;

.field private final onArrived:Ljava/lang/Runnable;

.field private final onDropped:Ljava/lang/Runnable;

.field private final paint:Landroid/graphics/Paint;

.field private prev:Ldev/flexy/controlcenter/Backdrop$Snapshot;

.field private shaderFor:Ldev/flexy/controlcenter/Backdrop$Snapshot;

.field private sharpShader:Landroid/graphics/BitmapShader;

.field private snap:Ldev/flexy/controlcenter/Backdrop$Snapshot;

.field private final view:Landroid/view/View;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .prologue
    const/4 v1, 0x0

    .line 34
    const/16 v0, 0x8c

    invoke-static {v0, v1, v1, v1}, Landroid/graphics/Color;->argb(IIII)I

    move-result v0

    sput v0, Ldev/flexy/controlcenter/BackdropPainter;->DIM:I

    return-void
.end method

.method constructor <init>(Landroid/view/View;Ljava/lang/Runnable;Ljava/lang/Runnable;)V
    .registers 6

    .prologue
    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x6

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Ldev/flexy/controlcenter/BackdropPainter;->paint:Landroid/graphics/Paint;

    .line 55
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/BackdropPainter;->dim:Landroid/graphics/Paint;

    .line 56
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/BackdropPainter;->matrix:Landroid/graphics/Matrix;

    .line 57
    const/4 v0, 0x2

    new-array v0, v0, [I

    iput-object v0, p0, Ldev/flexy/controlcenter/BackdropPainter;->loc:[I

    .line 67
    iput-object p1, p0, Ldev/flexy/controlcenter/BackdropPainter;->view:Landroid/view/View;

    .line 68
    iput-object p2, p0, Ldev/flexy/controlcenter/BackdropPainter;->onDropped:Ljava/lang/Runnable;

    .line 69
    iput-object p3, p0, Ldev/flexy/controlcenter/BackdropPainter;->onArrived:Ljava/lang/Runnable;

    .line 70
    iget-object v0, p0, Ldev/flexy/controlcenter/BackdropPainter;->dim:Landroid/graphics/Paint;

    sget v1, Ldev/flexy/controlcenter/BackdropPainter;->DIM:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 71
    return-void
.end method

.method private band(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Backdrop$Snapshot;FFFFZFZII)V
    .registers 21

    .prologue
    .line 261
    iget-object v1, p0, Ldev/flexy/controlcenter/BackdropPainter;->matrix:Landroid/graphics/Matrix;

    const/high16 v2, 0x3f800000    # 1.0f

    iget v3, p2, Ldev/flexy/controlcenter/Backdrop$Snapshot;->scale:F

    div-float/2addr v2, v3

    const/high16 v3, 0x3f800000    # 1.0f

    iget v4, p2, Ldev/flexy/controlcenter/Backdrop$Snapshot;->scale:F

    div-float/2addr v3, v4

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 262
    iget-object v1, p0, Ldev/flexy/controlcenter/BackdropPainter;->matrix:Landroid/graphics/Matrix;

    iget-object v2, p0, Ldev/flexy/controlcenter/BackdropPainter;->loc:[I

    const/4 v3, 0x0

    aget v2, v2, v3

    neg-int v2, v2

    int-to-float v2, v2

    iget-object v3, p0, Ldev/flexy/controlcenter/BackdropPainter;->loc:[I

    const/4 v4, 0x1

    aget v3, v3, v4

    neg-int v3, v3

    int-to-float v3, v3

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 263
    if-eqz p9, :cond_b8

    iget-boolean v1, p2, Ldev/flexy/controlcenter/Backdrop$Snapshot;->wallpaper:Z

    if-nez v1, :cond_b8

    const/4 v1, 0x1

    move v2, v1

    .line 264
    :goto_2a
    if-nez v2, :cond_52

    const v1, 0x3b03126f    # 0.002f

    cmpl-float v1, p3, v1

    if-lez v1, :cond_52

    .line 266
    iget-object v1, p0, Ldev/flexy/controlcenter/BackdropPainter;->paint:Landroid/graphics/Paint;

    const/high16 v3, 0x437f0000    # 255.0f

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v4, p3}, Ljava/lang/Math;->min(FF)F

    move-result v4

    mul-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 267
    iget-object v1, p2, Ldev/flexy/controlcenter/Backdrop$Snapshot;->soft:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_bc

    iget-object v1, p2, Ldev/flexy/controlcenter/Backdrop$Snapshot;->soft:Landroid/graphics/Bitmap;

    :goto_4b
    iget-object v3, p0, Ldev/flexy/controlcenter/BackdropPainter;->matrix:Landroid/graphics/Matrix;

    iget-object v4, p0, Ldev/flexy/controlcenter/BackdropPainter;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v3, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 269
    :cond_52
    if-eqz v2, :cond_bf

    .line 270
    :goto_54
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v1

    .line 271
    const/4 v2, 0x0

    move/from16 v0, p11

    int-to-float v3, v0

    invoke-virtual {p1, p5, v2, p6, v3}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 272
    invoke-direct {p0, p1, p2, p3, p4}, Ldev/flexy/controlcenter/BackdropPainter;->drawWith(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Backdrop$Snapshot;FF)V

    .line 273
    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 274
    const/high16 v1, 0x41400000    # 12.0f

    div-float v2, p8, v1

    .line 275
    const/4 v1, 0x0

    :goto_6a
    const/16 v3, 0xc

    if-ge v1, v3, :cond_c1

    .line 276
    int-to-float v3, v1

    const/high16 v4, 0x3f000000    # 0.5f

    add-float/2addr v3, v4

    const/high16 v4, 0x41400000    # 12.0f

    div-float/2addr v3, v4

    .line 277
    const/4 v4, 0x0

    cmpl-float v4, p5, v4

    if-lez v4, :cond_96

    .line 278
    sub-float v4, p5, p8

    int-to-float v5, v1

    mul-float/2addr v5, v2

    add-float/2addr v4, v5

    .line 279
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v5

    .line 280
    const/4 v6, 0x0

    add-float v7, v4, v2

    move/from16 v0, p11

    int-to-float v8, v0

    invoke-virtual {p1, v4, v6, v7, v8}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 281
    mul-float v4, p3, v3

    mul-float v6, p4, v3

    invoke-direct {p0, p1, p2, v4, v6}, Ldev/flexy/controlcenter/BackdropPainter;->drawWith(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Backdrop$Snapshot;FF)V

    .line 282
    invoke-virtual {p1, v5}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 284
    :cond_96
    if-eqz p7, :cond_b5

    .line 285
    add-float v4, p6, p8

    add-int/lit8 v5, v1, 0x1

    int-to-float v5, v5

    mul-float/2addr v5, v2

    sub-float/2addr v4, v5

    .line 286
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v5

    .line 287
    const/4 v6, 0x0

    add-float v7, v4, v2

    move/from16 v0, p11

    int-to-float v8, v0

    invoke-virtual {p1, v4, v6, v7, v8}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 288
    mul-float v4, p3, v3

    mul-float/2addr v3, p4

    invoke-direct {p0, p1, p2, v4, v3}, Ldev/flexy/controlcenter/BackdropPainter;->drawWith(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Backdrop$Snapshot;FF)V

    .line 289
    invoke-virtual {p1, v5}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 275
    :cond_b5
    add-int/lit8 v1, v1, 0x1

    goto :goto_6a

    .line 263
    :cond_b8
    const/4 v1, 0x0

    move v2, v1

    goto/16 :goto_2a

    .line 267
    :cond_bc
    iget-object v1, p2, Ldev/flexy/controlcenter/Backdrop$Snapshot;->blurred:Landroid/graphics/Bitmap;

    goto :goto_4b

    .line 269
    :cond_bf
    const/4 p3, 0x0

    goto :goto_54

    .line 292
    :cond_c1
    return-void
.end method

.method private draw(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Backdrop$Snapshot;FF)V
    .registers 9

    .prologue
    const/high16 v3, 0x3f800000    # 1.0f

    .line 317
    iget-object v0, p0, Ldev/flexy/controlcenter/BackdropPainter;->view:Landroid/view/View;

    iget-object v1, p0, Ldev/flexy/controlcenter/BackdropPainter;->loc:[I

    invoke-virtual {v0, v1}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 318
    iget-object v0, p0, Ldev/flexy/controlcenter/BackdropPainter;->matrix:Landroid/graphics/Matrix;

    iget v1, p2, Ldev/flexy/controlcenter/Backdrop$Snapshot;->scale:F

    div-float v1, v3, v1

    iget v2, p2, Ldev/flexy/controlcenter/Backdrop$Snapshot;->scale:F

    div-float v2, v3, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 319
    iget-object v0, p0, Ldev/flexy/controlcenter/BackdropPainter;->matrix:Landroid/graphics/Matrix;

    iget-object v1, p0, Ldev/flexy/controlcenter/BackdropPainter;->loc:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    neg-int v1, v1

    int-to-float v1, v1

    iget-object v2, p0, Ldev/flexy/controlcenter/BackdropPainter;->loc:[I

    const/4 v3, 0x1

    aget v2, v2, v3

    neg-int v2, v2

    int-to-float v2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 320
    invoke-direct {p0, p1, p2, p3, p4}, Ldev/flexy/controlcenter/BackdropPainter;->drawWith(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Backdrop$Snapshot;FF)V

    .line 321
    return-void
.end method

.method private drawWith(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Backdrop$Snapshot;FF)V
    .registers 11

    .prologue
    const/high16 v5, 0x437f0000    # 255.0f

    const/high16 v4, 0x3f800000    # 1.0f

    const v3, 0x3b03126f    # 0.002f

    .line 325
    iget-object v0, p2, Ldev/flexy/controlcenter/Backdrop$Snapshot;->soft:Landroid/graphics/Bitmap;

    if-nez v0, :cond_2b

    .line 326
    invoke-static {p4, p3}, Ljava/lang/Math;->max(FF)F

    move-result p4

    .line 331
    :cond_f
    :goto_f
    cmpl-float v0, p4, v3

    if-lez v0, :cond_2a

    .line 332
    iget-object v0, p0, Ldev/flexy/controlcenter/BackdropPainter;->paint:Landroid/graphics/Paint;

    invoke-static {v4, p4}, Ljava/lang/Math;->min(FF)F

    move-result v1

    mul-float/2addr v1, v5

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 333
    iget-object v0, p2, Ldev/flexy/controlcenter/Backdrop$Snapshot;->blurred:Landroid/graphics/Bitmap;

    iget-object v1, p0, Ldev/flexy/controlcenter/BackdropPainter;->matrix:Landroid/graphics/Matrix;

    iget-object v2, p0, Ldev/flexy/controlcenter/BackdropPainter;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 335
    :cond_2a
    return-void

    .line 327
    :cond_2b
    cmpl-float v0, p3, v3

    if-lez v0, :cond_f

    const v0, 0x3f7f7cee    # 0.998f

    cmpg-float v0, p4, v0

    if-gez v0, :cond_f

    .line 328
    iget-object v0, p0, Ldev/flexy/controlcenter/BackdropPainter;->paint:Landroid/graphics/Paint;

    invoke-static {v4, p3}, Ljava/lang/Math;->min(FF)F

    move-result v1

    mul-float/2addr v1, v5

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 329
    iget-object v0, p2, Ldev/flexy/controlcenter/Backdrop$Snapshot;->soft:Landroid/graphics/Bitmap;

    iget-object v1, p0, Ldev/flexy/controlcenter/BackdropPainter;->matrix:Landroid/graphics/Matrix;

    iget-object v2, p0, Ldev/flexy/controlcenter/BackdropPainter;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    goto :goto_f
.end method

.method private onBackdropTimed(Ldev/flexy/controlcenter/Backdrop$Snapshot;)V
    .registers 6

    .prologue
    const/4 v3, 0x0

    .line 96
    if-nez p1, :cond_23

    .line 98
    iput-object v3, p0, Ldev/flexy/controlcenter/BackdropPainter;->snap:Ldev/flexy/controlcenter/Backdrop$Snapshot;

    .line 99
    iput-object v3, p0, Ldev/flexy/controlcenter/BackdropPainter;->prev:Ldev/flexy/controlcenter/Backdrop$Snapshot;

    .line 100
    iput-object v3, p0, Ldev/flexy/controlcenter/BackdropPainter;->shaderFor:Ldev/flexy/controlcenter/Backdrop$Snapshot;

    .line 101
    iput-object v3, p0, Ldev/flexy/controlcenter/BackdropPainter;->sharpShader:Landroid/graphics/BitmapShader;

    .line 102
    iput-object v3, p0, Ldev/flexy/controlcenter/BackdropPainter;->blurShader:Landroid/graphics/BitmapShader;

    .line 103
    iget-object v0, p0, Ldev/flexy/controlcenter/BackdropPainter;->onDropped:Ljava/lang/Runnable;

    if-eqz v0, :cond_16

    .line 105
    :try_start_11
    iget-object v0, p0, Ldev/flexy/controlcenter/BackdropPainter;->onDropped:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_16
    .catch Ljava/lang/Throwable; {:try_start_11 .. :try_end_16} :catch_1c

    .line 110
    :cond_16
    :goto_16
    iget-object v0, p0, Ldev/flexy/controlcenter/BackdropPainter;->view:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->postInvalidateOnAnimation()V

    .line 140
    :cond_1b
    :goto_1b
    return-void

    .line 106
    :catch_1c
    move-exception v0

    .line 107
    const-string v1, "backdrop dropped"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_16

    .line 118
    :cond_23
    iget-object v0, p0, Ldev/flexy/controlcenter/BackdropPainter;->view:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->isShown()Z

    move-result v0

    if-nez v0, :cond_66

    const/4 v0, 0x1

    .line 119
    :goto_2c
    if-nez v0, :cond_68

    iget-object v1, p0, Ldev/flexy/controlcenter/BackdropPainter;->snap:Ldev/flexy/controlcenter/Backdrop$Snapshot;

    if-eqz v1, :cond_68

    iget-object v1, p0, Ldev/flexy/controlcenter/BackdropPainter;->snap:Ldev/flexy/controlcenter/Backdrop$Snapshot;

    iget v1, v1, Ldev/flexy/controlcenter/Backdrop$Snapshot;->rotation:I

    iget v2, p1, Ldev/flexy/controlcenter/Backdrop$Snapshot;->rotation:I

    if-ne v1, v2, :cond_68

    iget-object v1, p0, Ldev/flexy/controlcenter/BackdropPainter;->snap:Ldev/flexy/controlcenter/Backdrop$Snapshot;

    iget-boolean v1, v1, Ldev/flexy/controlcenter/Backdrop$Snapshot;->wallpaper:Z

    if-nez v1, :cond_44

    iget-boolean v1, p1, Ldev/flexy/controlcenter/Backdrop$Snapshot;->wallpaper:Z

    if-nez v1, :cond_68

    .line 121
    :cond_44
    iget-object v0, p0, Ldev/flexy/controlcenter/BackdropPainter;->snap:Ldev/flexy/controlcenter/Backdrop$Snapshot;

    iput-object v0, p0, Ldev/flexy/controlcenter/BackdropPainter;->prev:Ldev/flexy/controlcenter/Backdrop$Snapshot;

    .line 122
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Ldev/flexy/controlcenter/BackdropPainter;->changedAt:J

    .line 131
    :cond_4e
    :goto_4e
    iput-object p1, p0, Ldev/flexy/controlcenter/BackdropPainter;->snap:Ldev/flexy/controlcenter/Backdrop$Snapshot;

    .line 132
    iget-object v0, p0, Ldev/flexy/controlcenter/BackdropPainter;->view:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->postInvalidateOnAnimation()V

    .line 133
    iget-object v0, p0, Ldev/flexy/controlcenter/BackdropPainter;->onArrived:Ljava/lang/Runnable;

    if-eqz v0, :cond_1b

    .line 135
    :try_start_59
    iget-object v0, p0, Ldev/flexy/controlcenter/BackdropPainter;->onArrived:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_5e
    .catch Ljava/lang/Throwable; {:try_start_59 .. :try_end_5e} :catch_5f

    goto :goto_1b

    .line 136
    :catch_5f
    move-exception v0

    .line 137
    const-string v1, "backdrop arrived"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_1b

    .line 118
    :cond_66
    const/4 v0, 0x0

    goto :goto_2c

    .line 124
    :cond_68
    iput-object v3, p0, Ldev/flexy/controlcenter/BackdropPainter;->prev:Ldev/flexy/controlcenter/Backdrop$Snapshot;

    .line 127
    iget-object v1, p0, Ldev/flexy/controlcenter/BackdropPainter;->snap:Ldev/flexy/controlcenter/Backdrop$Snapshot;

    invoke-direct {p0, v1}, Ldev/flexy/controlcenter/BackdropPainter;->valid(Ldev/flexy/controlcenter/Backdrop$Snapshot;)Ldev/flexy/controlcenter/Backdrop$Snapshot;

    move-result-object v1

    if-nez v1, :cond_4e

    .line 128
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    if-eqz v0, :cond_7f

    const-wide/16 v0, 0xb4

    :goto_7a
    sub-long v0, v2, v0

    iput-wide v0, p0, Ldev/flexy/controlcenter/BackdropPainter;->appearAt:J

    goto :goto_4e

    :cond_7f
    const-wide/16 v0, 0x0

    goto :goto_7a
.end method

.method private valid(Ldev/flexy/controlcenter/Backdrop$Snapshot;)Ldev/flexy/controlcenter/Backdrop$Snapshot;
    .registers 6

    .prologue
    const/4 v0, 0x0

    .line 365
    if-eqz p1, :cond_b

    iget-object v1, p0, Ldev/flexy/controlcenter/BackdropPainter;->view:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getDisplay()Landroid/view/Display;

    move-result-object v1

    if-nez v1, :cond_c

    .line 375
    :cond_b
    :goto_b
    return-object v0

    .line 366
    :cond_c
    iget-boolean v1, p1, Ldev/flexy/controlcenter/Backdrop$Snapshot;->wallpaper:Z

    if-nez v1, :cond_16

    invoke-static {}, Ldev/flexy/controlcenter/CCHost;->lockScreenUp()Z

    move-result v1

    if-nez v1, :cond_b

    .line 369
    :cond_16
    iget-object v1, p0, Ldev/flexy/controlcenter/BackdropPainter;->view:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v1

    .line 370
    if-eqz v1, :cond_4a

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v2

    if-lez v2, :cond_4a

    iget v2, p1, Ldev/flexy/controlcenter/Backdrop$Snapshot;->screenW:I

    .line 371
    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v3

    sub-int/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v3

    div-int/lit8 v3, v3, 0x4

    if-gt v2, v3, :cond_b

    iget v2, p1, Ldev/flexy/controlcenter/Backdrop$Snapshot;->screenH:I

    .line 372
    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v3

    sub-int/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x4

    if-gt v2, v1, :cond_b

    .line 375
    :cond_4a
    iget v1, p1, Ldev/flexy/controlcenter/Backdrop$Snapshot;->rotation:I

    iget-object v2, p0, Ldev/flexy/controlcenter/BackdropPainter;->view:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getDisplay()Landroid/view/Display;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Display;->getRotation()I

    move-result v2

    if-ne v1, v2, :cond_5a

    :goto_58
    move-object v0, p1

    goto :goto_b

    :cond_5a
    move-object p1, v0

    goto :goto_58
.end method


# virtual methods
.method appear0()F
    .registers 8

    .prologue
    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v0, 0x0

    .line 147
    iget-object v1, p0, Ldev/flexy/controlcenter/BackdropPainter;->snap:Ldev/flexy/controlcenter/Backdrop$Snapshot;

    invoke-direct {p0, v1}, Ldev/flexy/controlcenter/BackdropPainter;->valid(Ldev/flexy/controlcenter/Backdrop$Snapshot;)Ldev/flexy/controlcenter/Backdrop$Snapshot;

    move-result-object v1

    if-nez v1, :cond_c

    .line 150
    :goto_b
    return v0

    .line 148
    :cond_c
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iget-wide v4, p0, Ldev/flexy/controlcenter/BackdropPainter;->appearAt:J

    sub-long/2addr v2, v4

    long-to-float v1, v2

    const/high16 v2, 0x43340000    # 180.0f

    div-float/2addr v1, v2

    invoke-static {v6, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 149
    cmpg-float v2, v1, v6

    if-gez v2, :cond_24

    iget-object v2, p0, Ldev/flexy/controlcenter/BackdropPainter;->view:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->postInvalidateOnAnimation()V

    .line 150
    :cond_24
    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    goto :goto_b
.end method

.method attach()V
    .registers 1

    .prologue
    .line 74
    invoke-static {p0}, Ldev/flexy/controlcenter/Backdrop;->listen(Ldev/flexy/controlcenter/Backdrop$Listener;)V

    .line 75
    return-void
.end method

.method bind(Landroid/graphics/RuntimeShader;Ljava/lang/String;Z)Z
    .registers 9

    .prologue
    .line 343
    iget-object v0, p0, Ldev/flexy/controlcenter/BackdropPainter;->snap:Ldev/flexy/controlcenter/Backdrop$Snapshot;

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/BackdropPainter;->valid(Ldev/flexy/controlcenter/Backdrop$Snapshot;)Ldev/flexy/controlcenter/Backdrop$Snapshot;

    move-result-object v1

    .line 344
    if-nez v1, :cond_a

    const/4 v0, 0x0

    .line 356
    :goto_9
    return v0

    .line 345
    :cond_a
    iget-object v0, p0, Ldev/flexy/controlcenter/BackdropPainter;->shaderFor:Ldev/flexy/controlcenter/Backdrop$Snapshot;

    if-eq v0, v1, :cond_2e

    .line 347
    new-instance v2, Landroid/graphics/BitmapShader;

    iget-object v0, v1, Ldev/flexy/controlcenter/Backdrop$Snapshot;->sharp:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_42

    iget-object v0, v1, Ldev/flexy/controlcenter/Backdrop$Snapshot;->sharp:Landroid/graphics/Bitmap;

    :goto_16
    sget-object v3, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    sget-object v4, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {v2, v0, v3, v4}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    iput-object v2, p0, Ldev/flexy/controlcenter/BackdropPainter;->sharpShader:Landroid/graphics/BitmapShader;

    .line 349
    new-instance v0, Landroid/graphics/BitmapShader;

    iget-object v2, v1, Ldev/flexy/controlcenter/Backdrop$Snapshot;->blurred:Landroid/graphics/Bitmap;

    sget-object v3, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    sget-object v4, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {v0, v2, v3, v4}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    iput-object v0, p0, Ldev/flexy/controlcenter/BackdropPainter;->blurShader:Landroid/graphics/BitmapShader;

    .line 350
    iput-object v1, p0, Ldev/flexy/controlcenter/BackdropPainter;->shaderFor:Ldev/flexy/controlcenter/Backdrop$Snapshot;

    .line 352
    :cond_2e
    if-eqz p3, :cond_45

    iget-object v0, p0, Ldev/flexy/controlcenter/BackdropPainter;->blurShader:Landroid/graphics/BitmapShader;

    .line 353
    :goto_32
    iget-object v2, p0, Ldev/flexy/controlcenter/BackdropPainter;->view:Landroid/view/View;

    iget-object v3, p0, Ldev/flexy/controlcenter/BackdropPainter;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v1, v2, v3}, Ldev/flexy/controlcenter/Backdrop$Snapshot;->toView(Landroid/view/View;Landroid/graphics/Matrix;)Landroid/graphics/Matrix;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/BitmapShader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 355
    invoke-virtual {p1, p2, v0}, Landroid/graphics/RuntimeShader;->setInputShader(Ljava/lang/String;Landroid/graphics/Shader;)V

    .line 356
    const/4 v0, 0x1

    goto :goto_9

    .line 347
    :cond_42
    iget-object v0, v1, Ldev/flexy/controlcenter/Backdrop$Snapshot;->blurred:Landroid/graphics/Bitmap;

    goto :goto_16

    .line 352
    :cond_45
    iget-object v0, p0, Ldev/flexy/controlcenter/BackdropPainter;->sharpShader:Landroid/graphics/BitmapShader;

    goto :goto_32
.end method

.method detach()V
    .registers 1

    .prologue
    .line 78
    invoke-static {p0}, Ldev/flexy/controlcenter/Backdrop;->unlisten(Ldev/flexy/controlcenter/Backdrop$Listener;)V

    .line 79
    return-void
.end method

.method drawBackground(Landroid/graphics/Canvas;FFF)Z
    .registers 15

    .prologue
    # 3.41: no lighter "soft" stage under One UI's own (heavier) shade blur: blur only grows while opening
    invoke-static/range {p2 .. p3}, Ljava/lang/Math;->max(FF)F

    move-result p3

    const/16 p2, 0x0

    .line 160
    iget-object v0, p0, Ldev/flexy/controlcenter/BackdropPainter;->snap:Ldev/flexy/controlcenter/Backdrop$Snapshot;

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/BackdropPainter;->valid(Ldev/flexy/controlcenter/Backdrop$Snapshot;)Ldev/flexy/controlcenter/Backdrop$Snapshot;

    move-result-object v1

    .line 161
    if-nez v1, :cond_a

    const/4 v0, 0x0

    .line 183
    :goto_9
    return v0

    .line 162
    :cond_a
    invoke-virtual {p0}, Ldev/flexy/controlcenter/BackdropPainter;->appear()F

    move-result v0

    .line 163
    mul-float v2, p2, v0

    .line 164
    mul-float v3, p3, v0

    .line 165
    mul-float v4, p4, v0

    .line 166
    const/4 v0, 0x0

    cmpg-float v0, v2, v0

    if-gtz v0, :cond_25

    const/4 v0, 0x0

    cmpg-float v0, v3, v0

    if-gtz v0, :cond_25

    const/4 v0, 0x0

    cmpg-float v0, v4, v0

    if-gtz v0, :cond_25

    const/4 v0, 0x1

    goto :goto_9

    .line 167
    :cond_25
    const/high16 v0, 0x3f800000    # 1.0f

    .line 168
    iget-object v5, p0, Ldev/flexy/controlcenter/BackdropPainter;->prev:Ldev/flexy/controlcenter/Backdrop$Snapshot;

    invoke-direct {p0, v5}, Ldev/flexy/controlcenter/BackdropPainter;->valid(Ldev/flexy/controlcenter/Backdrop$Snapshot;)Ldev/flexy/controlcenter/Backdrop$Snapshot;

    move-result-object v5

    .line 169
    if-eqz v5, :cond_4e

    .line 170
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    iget-wide v8, p0, Ldev/flexy/controlcenter/BackdropPainter;->changedAt:J

    sub-long/2addr v6, v8

    long-to-float v6, v6

    const/high16 v7, 0x43340000    # 180.0f

    div-float/2addr v6, v7

    invoke-static {v0, v6}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 171
    const/high16 v6, 0x3f800000    # 1.0f

    cmpg-float v6, v0, v6

    if-gez v6, :cond_87

    .line 172
    invoke-direct {p0, p1, v5, v2, v3}, Ldev/flexy/controlcenter/BackdropPainter;->draw(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Backdrop$Snapshot;FF)V

    .line 173
    iget-object v5, p0, Ldev/flexy/controlcenter/BackdropPainter;->view:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->postInvalidateOnAnimation()V

    .line 178
    :cond_4e
    :goto_4e
    mul-float/2addr v2, v0

    mul-float/2addr v0, v3

    invoke-direct {p0, p1, v1, v2, v0}, Ldev/flexy/controlcenter/BackdropPainter;->draw(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Backdrop$Snapshot;FF)V

    .line 179
    const/4 v0, 0x0

    cmpl-float v0, v4, v0

    if-lez v0, :cond_85

    .line 180
    iget-object v0, p0, Ldev/flexy/controlcenter/BackdropPainter;->dim:Landroid/graphics/Paint;

    sget v1, Ldev/flexy/controlcenter/BackdropPainter;->DIM:I

    invoke-static {v1}, Landroid/graphics/Color;->alpha(I)I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, v4}, Ljava/lang/Math;->min(FF)F

    move-result v2

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 181
    const/4 v1, 0x0

    const/4 v2, 0x0

    iget-object v0, p0, Ldev/flexy/controlcenter/BackdropPainter;->view:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v3, v0

    iget-object v0, p0, Ldev/flexy/controlcenter/BackdropPainter;->view:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    int-to-float v4, v0

    iget-object v5, p0, Ldev/flexy/controlcenter/BackdropPainter;->dim:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 183
    :cond_85
    const/4 v0, 0x1

    goto :goto_9

    .line 175
    :cond_87
    const/4 v5, 0x0

    iput-object v5, p0, Ldev/flexy/controlcenter/BackdropPainter;->prev:Ldev/flexy/controlcenter/Backdrop$Snapshot;

    goto :goto_4e
.end method

.method drawBand(Landroid/graphics/Canvas;FFFFFFZ)Z
    .registers 29

    .prologue
    # 3.41: no lighter "soft" stage under One UI's own (heavier) shade blur: blur only grows while opening
    invoke-static/range {p2 .. p3}, Ljava/lang/Math;->max(FF)F

    move-result p3

    const/16 p2, 0x0

    .line 210
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/BackdropPainter;->snap:Ldev/flexy/controlcenter/Backdrop$Snapshot;

    move-object/from16 v0, p0

    invoke-direct {v0, v2}, Ldev/flexy/controlcenter/BackdropPainter;->valid(Ldev/flexy/controlcenter/Backdrop$Snapshot;)Ldev/flexy/controlcenter/Backdrop$Snapshot;

    move-result-object v15

    .line 211
    if-nez v15, :cond_e

    const/4 v2, 0x0

    .line 255
    :goto_d
    return v2

    .line 212
    :cond_e
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/BackdropPainter;->appear()F

    move-result v2

    .line 213
    mul-float v5, p2, v2

    .line 214
    mul-float v6, p3, v2

    .line 215
    mul-float v16, p4, v2

    .line 216
    const/4 v2, 0x0

    cmpg-float v2, v5, v2

    if-gtz v2, :cond_29

    const/4 v2, 0x0

    cmpg-float v2, v6, v2

    if-gtz v2, :cond_29

    const/4 v2, 0x0

    cmpg-float v2, v16, v2

    if-gtz v2, :cond_29

    const/4 v2, 0x1

    goto :goto_d

    .line 217
    :cond_29
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/BackdropPainter;->view:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v12

    .line 218
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/BackdropPainter;->view:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v13

    .line 219
    int-to-float v2, v12

    move/from16 v0, p6

    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v8

    .line 220
    int-to-float v2, v12

    cmpg-float v2, p6, v2

    if-gez v2, :cond_136

    const/4 v9, 0x1

    .line 221
    :goto_46
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/BackdropPainter;->view:Landroid/view/View;

    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/BackdropPainter;->loc:[I

    invoke-virtual {v2, v3}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 222
    const/high16 v2, 0x3f800000    # 1.0f

    .line 223
    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/BackdropPainter;->prev:Ldev/flexy/controlcenter/Backdrop$Snapshot;

    move-object/from16 v0, p0

    invoke-direct {v0, v3}, Ldev/flexy/controlcenter/BackdropPainter;->valid(Ldev/flexy/controlcenter/Backdrop$Snapshot;)Ldev/flexy/controlcenter/Backdrop$Snapshot;

    move-result-object v4

    .line 224
    if-eqz v4, :cond_90

    .line 225
    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v10

    move-object/from16 v0, p0

    iget-wide v0, v0, Ldev/flexy/controlcenter/BackdropPainter;->changedAt:J

    move-wide/from16 v18, v0

    sub-long v10, v10, v18

    long-to-float v3, v10

    const/high16 v7, 0x43340000    # 180.0f

    div-float/2addr v3, v7

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v14

    .line 226
    const/high16 v2, 0x3f800000    # 1.0f

    cmpg-float v2, v14, v2

    if-gez v2, :cond_139

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move/from16 v7, p5

    move/from16 v10, p7

    move/from16 v11, p8

    .line 227
    invoke-direct/range {v2 .. v13}, Ldev/flexy/controlcenter/BackdropPainter;->band(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Backdrop$Snapshot;FFFFZFZII)V

    .line 228
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/BackdropPainter;->view:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->postInvalidateOnAnimation()V

    move v2, v14

    .line 233
    :cond_90
    :goto_90
    mul-float/2addr v5, v2

    mul-float/2addr v6, v2

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object v4, v15

    move/from16 v7, p5

    move/from16 v10, p7

    move/from16 v11, p8

    invoke-direct/range {v2 .. v13}, Ldev/flexy/controlcenter/BackdropPainter;->band(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Backdrop$Snapshot;FFFFZFZII)V

    .line 234
    const/4 v2, 0x0

    cmpl-float v2, v16, v2

    if-lez v2, :cond_15d

    .line 235
    const/high16 v2, 0x3f800000    # 1.0f

    move/from16 v0, v16

    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v11

    .line 236
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/BackdropPainter;->dim:Landroid/graphics/Paint;

    const v3, 0x42e58000    # 114.75f

    mul-float/2addr v3, v11

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 237
    const/4 v3, 0x0

    const/4 v4, 0x0

    int-to-float v5, v12

    int-to-float v6, v13

    move-object/from16 v0, p0

    iget-object v7, v0, Ldev/flexy/controlcenter/BackdropPainter;->dim:Landroid/graphics/Paint;

    move-object/from16 v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 239
    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v3, 0x3f800000    # 1.0f

    sget v4, Ldev/flexy/controlcenter/BackdropPainter;->DIM:I

    invoke-static {v4}, Landroid/graphics/Color;->alpha(I)I

    move-result v4

    int-to-float v4, v4

    const/high16 v5, 0x437f0000    # 255.0f

    div-float/2addr v4, v5

    sub-float/2addr v3, v4

    const v4, 0x3f0ccccd    # 0.55f

    div-float/2addr v3, v4

    sub-float v12, v2, v3

    .line 240
    const/4 v2, 0x0

    cmpl-float v2, v12, v2

    if-lez v2, :cond_15d

    .line 241
    const/high16 v2, 0x41400000    # 12.0f

    div-float v14, p7, v2

    .line 242
    const/4 v2, 0x0

    move v10, v2

    :goto_e9
    const/16 v2, 0xc

    if-ge v10, v2, :cond_141

    .line 243
    sub-float v2, p5, p7

    int-to-float v3, v10

    mul-float/2addr v3, v14

    add-float/2addr v3, v2

    .line 244
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/BackdropPainter;->dim:Landroid/graphics/Paint;

    const/high16 v4, 0x437f0000    # 255.0f

    mul-float/2addr v4, v12

    mul-float/2addr v4, v11

    int-to-float v5, v10

    const/high16 v6, 0x3f000000    # 0.5f

    add-float/2addr v5, v6

    mul-float/2addr v4, v5

    const/high16 v5, 0x41400000    # 12.0f

    div-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 245
    const/4 v2, 0x0

    cmpl-float v2, p5, v2

    if-lez v2, :cond_11b

    const/4 v4, 0x0

    add-float v5, v3, v14

    int-to-float v6, v13

    move-object/from16 v0, p0

    iget-object v7, v0, Ldev/flexy/controlcenter/BackdropPainter;->dim:Landroid/graphics/Paint;

    move-object/from16 v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 246
    :cond_11b
    if-eqz v9, :cond_132

    .line 247
    add-float v2, v8, p7

    add-int/lit8 v3, v10, 0x1

    int-to-float v3, v3

    mul-float/2addr v3, v14

    sub-float v3, v2, v3

    .line 248
    const/4 v4, 0x0

    add-float v5, v3, v14

    int-to-float v6, v13

    move-object/from16 v0, p0

    iget-object v7, v0, Ldev/flexy/controlcenter/BackdropPainter;->dim:Landroid/graphics/Paint;

    move-object/from16 v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 242
    :cond_132
    add-int/lit8 v2, v10, 0x1

    move v10, v2

    goto :goto_e9

    .line 220
    :cond_136
    const/4 v9, 0x0

    goto/16 :goto_46

    .line 230
    :cond_139
    const/4 v2, 0x0

    move-object/from16 v0, p0

    iput-object v2, v0, Ldev/flexy/controlcenter/BackdropPainter;->prev:Ldev/flexy/controlcenter/Backdrop$Snapshot;

    move v2, v14

    goto/16 :goto_90

    .line 251
    :cond_141
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/BackdropPainter;->dim:Landroid/graphics/Paint;

    const/high16 v3, 0x437f0000    # 255.0f

    mul-float/2addr v3, v12

    mul-float/2addr v3, v11

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 252
    const/4 v7, 0x0

    int-to-float v9, v13

    move-object/from16 v0, p0

    iget-object v10, v0, Ldev/flexy/controlcenter/BackdropPainter;->dim:Landroid/graphics/Paint;

    move-object/from16 v5, p1

    move/from16 v6, p5

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 255
    :cond_15d
    const/4 v2, 0x1

    goto/16 :goto_d
.end method

.method drawBand(Landroid/graphics/Canvas;FFFFFZ)Z
    .registers 17

    .prologue
    .line 199
    const/high16 v6, 0x7f800000    # Float.POSITIVE_INFINITY

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v7, p6

    move/from16 v8, p7

    invoke-virtual/range {v0 .. v8}, Ldev/flexy/controlcenter/BackdropPainter;->drawBand(Landroid/graphics/Canvas;FFFFFFZ)Z

    move-result v0

    return v0
.end method

.method fade()F
    .registers 7

    .prologue
    const/high16 v0, 0x3f800000    # 1.0f

    .line 306
    iget-object v1, p0, Ldev/flexy/controlcenter/BackdropPainter;->prev:Ldev/flexy/controlcenter/Backdrop$Snapshot;

    if-nez v1, :cond_7

    .line 307
    :goto_6
    return v0

    :cond_7
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iget-wide v4, p0, Ldev/flexy/controlcenter/BackdropPainter;->changedAt:J

    sub-long/2addr v2, v4

    long-to-float v1, v2

    const/high16 v2, 0x43340000    # 180.0f

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    goto :goto_6
.end method

.method fadingFrom()Ldev/flexy/controlcenter/Backdrop$Snapshot;
    .registers 2

    .prologue
    .line 301
    iget-object v0, p0, Ldev/flexy/controlcenter/BackdropPainter;->prev:Ldev/flexy/controlcenter/Backdrop$Snapshot;

    if-eqz v0, :cond_b

    iget-object v0, p0, Ldev/flexy/controlcenter/BackdropPainter;->prev:Ldev/flexy/controlcenter/Backdrop$Snapshot;

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/BackdropPainter;->valid(Ldev/flexy/controlcenter/Backdrop$Snapshot;)Ldev/flexy/controlcenter/Backdrop$Snapshot;

    move-result-object v0

    :goto_a
    return-object v0

    :cond_b
    const/4 v0, 0x0

    goto :goto_a
.end method

.method public onBackdrop(Ldev/flexy/controlcenter/Backdrop$Snapshot;)V
    .registers 3

    .prologue
    .line 87
    .line 89
    :try_start_0
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/BackdropPainter;->onBackdropTimed(Ldev/flexy/controlcenter/Backdrop$Snapshot;)V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    .line 93
    return-void

    .line 91
    :catchall_4
    move-exception v0

    .line 92
    throw v0
.end method

.method onScreen()[I
    .registers 3

    .prologue
    .line 380
    iget-object v0, p0, Ldev/flexy/controlcenter/BackdropPainter;->view:Landroid/view/View;

    iget-object v1, p0, Ldev/flexy/controlcenter/BackdropPainter;->loc:[I

    invoke-virtual {v0, v1}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 381
    iget-object v0, p0, Ldev/flexy/controlcenter/BackdropPainter;->loc:[I

    return-object v0
.end method

.method snapshot()Ldev/flexy/controlcenter/Backdrop$Snapshot;
    .registers 2

    .prologue
    .line 82
    iget-object v0, p0, Ldev/flexy/controlcenter/BackdropPainter;->snap:Ldev/flexy/controlcenter/Backdrop$Snapshot;

    return-object v0
.end method

.method usable()Ldev/flexy/controlcenter/Backdrop$Snapshot;
    .registers 2

    .prologue
    .line 296
    iget-object v0, p0, Ldev/flexy/controlcenter/BackdropPainter;->snap:Ldev/flexy/controlcenter/Backdrop$Snapshot;

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/BackdropPainter;->valid(Ldev/flexy/controlcenter/Backdrop$Snapshot;)Ldev/flexy/controlcenter/Backdrop$Snapshot;

    move-result-object v0

    return-object v0
.end method

# 3.09: closing Control Center by the finger, its screen capture backdrop (blur and dim) melts with it
.method appear()F
    .registers 3

    invoke-virtual {p0}, Ldev/flexy/controlcenter/BackdropPainter;->appear0()F
    move-result v0
    invoke-static {}, Ldev/flexy/controlcenter/CcClose;->fade()F
    move-result v1
    mul-float/2addr v0, v1
    return v0
.end method
