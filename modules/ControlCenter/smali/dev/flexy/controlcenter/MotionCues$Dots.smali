.class final Ldev/flexy/controlcenter/MotionCues$Dots;
.super Landroid/view/View;
.source "MotionCues.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/flexy/controlcenter/MotionCues;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Dots"
.end annotation


# static fields
.field private static final LEFT:[F

.field private static final RIGHT:[F


# instance fields
.field private final d:F

.field private final fill:Landroid/graphics/Paint;

.field private fx:F

.field private fy:F

.field private ox:F

.field private oy:F

.field private final ring:Landroid/graphics/Paint;

.field private shownAt:J

.field private vx:F

.field private vy:F


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 398
    const/4 v0, 0x7

    new-array v1, v0, [F

    fill-array-data v1, :array_10

    sput-object v1, Ldev/flexy/controlcenter/MotionCues$Dots;->LEFT:[F

    .line 399
    new-array v0, v0, [F

    fill-array-data v0, :array_22

    sput-object v0, Ldev/flexy/controlcenter/MotionCues$Dots;->RIGHT:[F

    return-void

    :array_10
    .array-data 4
        0x3df5c28f    # 0.12f
        0x3e8a3d71    # 0.27f
        0x3ed70a3d    # 0.42f
        0x3f11eb85    # 0.57f
        0x3f3851ec    # 0.72f
        0x3f5eb852    # 0.87f
        0x3f770a3d    # 0.965f
    .end array-data

    :array_22
    .array-data 4
        0x3d3851ec    # 0.045f
        0x3e428f5c    # 0.19f
        0x3eae147b    # 0.34f
        0x3efae148    # 0.49f
        0x3f23d70a    # 0.64f
        0x3f4a3d71    # 0.79f
        0x3f6e147b    # 0.93f
    .end array-data
.end method

.method constructor <init>(Landroid/content/Context;)V
    .registers 4

    .line 412
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 400
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Ldev/flexy/controlcenter/MotionCues$Dots;->fill:Landroid/graphics/Paint;

    .line 401
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Ldev/flexy/controlcenter/MotionCues$Dots;->ring:Landroid/graphics/Paint;

    .line 413
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    iput p1, p0, Ldev/flexy/controlcenter/MotionCues$Dots;->d:F

    .line 414
    iget-object p1, p0, Ldev/flexy/controlcenter/MotionCues$Dots;->fill:Landroid/graphics/Paint;

    const v0, -0xd000001

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 415
    iget-object p1, p0, Ldev/flexy/controlcenter/MotionCues$Dots;->ring:Landroid/graphics/Paint;

    const/high16 v0, 0x40000000    # 2.0f

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 416
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/MotionCues$Dots;->setWillNotDraw(Z)V

    .line 417
    return-void
.end method

.method private static clamp(FF)F
    .registers 4

    .line 443
    neg-float v0, p1

    cmpg-float v1, p0, v0

    if-gez v1, :cond_7

    move p0, v0

    goto :goto_c

    :cond_7
    cmpl-float v0, p0, p1

    if-lez v0, :cond_c

    move p0, p1

    :cond_c
    :goto_c
    return p0
.end method

.method private dot(Landroid/graphics/Canvas;FFF)V
    .registers 7

    .line 468
    const v0, 0x3f666666    # 0.9f

    iget v1, p0, Ldev/flexy/controlcenter/MotionCues$Dots;->d:F

    mul-float/2addr v1, v0

    add-float/2addr v1, p4

    iget-object v0, p0, Ldev/flexy/controlcenter/MotionCues$Dots;->ring:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, v1, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 469
    iget-object v0, p0, Ldev/flexy/controlcenter/MotionCues$Dots;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 470
    return-void
.end method


# virtual methods
.method fadeIn()V
    .registers 3

    .line 420
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Ldev/flexy/controlcenter/MotionCues$Dots;->shownAt:J

    .line 421
    const/4 v0, 0x0

    iput v0, p0, Ldev/flexy/controlcenter/MotionCues$Dots;->vy:F

    iput v0, p0, Ldev/flexy/controlcenter/MotionCues$Dots;->vx:F

    iput v0, p0, Ldev/flexy/controlcenter/MotionCues$Dots;->fy:F

    iput v0, p0, Ldev/flexy/controlcenter/MotionCues$Dots;->fx:F

    iput v0, p0, Ldev/flexy/controlcenter/MotionCues$Dots;->oy:F

    iput v0, p0, Ldev/flexy/controlcenter/MotionCues$Dots;->ox:F

    .line 422
    invoke-virtual {p0}, Ldev/flexy/controlcenter/MotionCues$Dots;->invalidate()V

    .line 423
    return-void
.end method

.method feed(FFF)V
    .registers 8

    .line 428
    const/high16 v0, 0x40e00000    # 7.0f

    mul-float/2addr v0, p3

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 429
    iget v1, p0, Ldev/flexy/controlcenter/MotionCues$Dots;->fx:F

    iget v2, p0, Ldev/flexy/controlcenter/MotionCues$Dots;->fx:F

    sub-float/2addr p1, v2

    mul-float/2addr p1, v0

    add-float/2addr v1, p1

    iput v1, p0, Ldev/flexy/controlcenter/MotionCues$Dots;->fx:F

    .line 430
    iget p1, p0, Ldev/flexy/controlcenter/MotionCues$Dots;->fy:F

    iget v1, p0, Ldev/flexy/controlcenter/MotionCues$Dots;->fy:F

    sub-float/2addr p2, v1

    mul-float/2addr p2, v0

    add-float/2addr p1, p2

    iput p1, p0, Ldev/flexy/controlcenter/MotionCues$Dots;->fy:F

    .line 431
    iget p1, p0, Ldev/flexy/controlcenter/MotionCues$Dots;->fx:F

    neg-float p1, p1

    const/high16 p2, 0x41300000    # 11.0f

    mul-float/2addr p1, p2

    iget v0, p0, Ldev/flexy/controlcenter/MotionCues$Dots;->d:F

    mul-float/2addr p1, v0

    iget v0, p0, Ldev/flexy/controlcenter/MotionCues$Dots;->d:F

    const/high16 v1, 0x42080000    # 34.0f

    mul-float/2addr v0, v1

    invoke-static {p1, v0}, Ldev/flexy/controlcenter/MotionCues$Dots;->clamp(FF)F

    move-result p1

    .line 432
    iget v0, p0, Ldev/flexy/controlcenter/MotionCues$Dots;->fy:F

    mul-float/2addr v0, p2

    iget p2, p0, Ldev/flexy/controlcenter/MotionCues$Dots;->d:F

    mul-float/2addr v0, p2

    iget p2, p0, Ldev/flexy/controlcenter/MotionCues$Dots;->d:F

    mul-float/2addr p2, v1

    invoke-static {v0, p2}, Ldev/flexy/controlcenter/MotionCues$Dots;->clamp(FF)F

    move-result p2

    .line 433
    nop

    .line 434
    nop

    .line 435
    iget v0, p0, Ldev/flexy/controlcenter/MotionCues$Dots;->vx:F

    iget v1, p0, Ldev/flexy/controlcenter/MotionCues$Dots;->ox:F

    sub-float/2addr p1, v1

    const/high16 v1, 0x42b40000    # 90.0f

    mul-float/2addr p1, v1

    iget v2, p0, Ldev/flexy/controlcenter/MotionCues$Dots;->vx:F

    const/high16 v3, 0x41500000    # 13.0f

    mul-float/2addr v2, v3

    sub-float/2addr p1, v2

    mul-float/2addr p1, p3

    add-float/2addr v0, p1

    iput v0, p0, Ldev/flexy/controlcenter/MotionCues$Dots;->vx:F

    .line 436
    iget p1, p0, Ldev/flexy/controlcenter/MotionCues$Dots;->vy:F

    iget v0, p0, Ldev/flexy/controlcenter/MotionCues$Dots;->oy:F

    sub-float/2addr p2, v0

    mul-float/2addr p2, v1

    iget v0, p0, Ldev/flexy/controlcenter/MotionCues$Dots;->vy:F

    mul-float/2addr v0, v3

    sub-float/2addr p2, v0

    mul-float/2addr p2, p3

    add-float/2addr p1, p2

    iput p1, p0, Ldev/flexy/controlcenter/MotionCues$Dots;->vy:F

    .line 437
    iget p1, p0, Ldev/flexy/controlcenter/MotionCues$Dots;->ox:F

    iget p2, p0, Ldev/flexy/controlcenter/MotionCues$Dots;->vx:F

    mul-float/2addr p2, p3

    add-float/2addr p1, p2

    iput p1, p0, Ldev/flexy/controlcenter/MotionCues$Dots;->ox:F

    .line 438
    iget p1, p0, Ldev/flexy/controlcenter/MotionCues$Dots;->oy:F

    iget p2, p0, Ldev/flexy/controlcenter/MotionCues$Dots;->vy:F

    mul-float/2addr p2, p3

    add-float/2addr p1, p2

    iput p1, p0, Ldev/flexy/controlcenter/MotionCues$Dots;->oy:F

    .line 439
    invoke-virtual {p0}, Ldev/flexy/controlcenter/MotionCues$Dots;->postInvalidateOnAnimation()V

    .line 440
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 14

    .line 448
    invoke-virtual {p0}, Ldev/flexy/controlcenter/MotionCues$Dots;->getWidth()I

    move-result v0

    .line 449
    invoke-virtual {p0}, Ldev/flexy/controlcenter/MotionCues$Dots;->getHeight()I

    move-result v1

    .line 450
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iget-wide v4, p0, Ldev/flexy/controlcenter/MotionCues$Dots;->shownAt:J

    sub-long/2addr v2, v4

    long-to-float v2, v2

    const/high16 v3, 0x43af0000    # 350.0f

    div-float/2addr v2, v3

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 451
    iget-object v4, p0, Ldev/flexy/controlcenter/MotionCues$Dots;->fill:Landroid/graphics/Paint;

    const/high16 v5, 0x43720000    # 242.0f

    mul-float/2addr v5, v2

    float-to-int v5, v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 452
    iget-object v4, p0, Ldev/flexy/controlcenter/MotionCues$Dots;->ring:Landroid/graphics/Paint;

    const/high16 v5, 0x42800000    # 64.0f

    mul-float/2addr v5, v2

    float-to-int v5, v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 453
    const v4, 0x40466666    # 3.1f

    iget v5, p0, Ldev/flexy/controlcenter/MotionCues$Dots;->d:F

    mul-float/2addr v5, v4

    .line 454
    iget v4, p0, Ldev/flexy/controlcenter/MotionCues$Dots;->d:F

    const/high16 v6, 0x41500000    # 13.0f

    mul-float/2addr v4, v6

    iget v7, p0, Ldev/flexy/controlcenter/MotionCues$Dots;->ox:F

    add-float/2addr v4, v7

    .line 455
    int-to-float v0, v0

    iget v7, p0, Ldev/flexy/controlcenter/MotionCues$Dots;->d:F

    mul-float/2addr v7, v6

    sub-float/2addr v0, v7

    iget v6, p0, Ldev/flexy/controlcenter/MotionCues$Dots;->ox:F

    add-float/2addr v0, v6

    .line 456
    sget-object v6, Ldev/flexy/controlcenter/MotionCues$Dots;->LEFT:[F

    array-length v7, v6

    const/4 v8, 0x0

    move v9, v8

    :goto_46
    if-ge v9, v7, :cond_55

    aget v10, v6, v9

    .line 457
    int-to-float v11, v1

    mul-float/2addr v11, v10

    iget v10, p0, Ldev/flexy/controlcenter/MotionCues$Dots;->oy:F

    add-float/2addr v11, v10

    invoke-direct {p0, p1, v4, v11, v5}, Ldev/flexy/controlcenter/MotionCues$Dots;->dot(Landroid/graphics/Canvas;FFF)V

    .line 456
    add-int/lit8 v9, v9, 0x1

    goto :goto_46

    .line 459
    :cond_55
    sget-object v4, Ldev/flexy/controlcenter/MotionCues$Dots;->RIGHT:[F

    array-length v6, v4

    :goto_58
    if-ge v8, v6, :cond_67

    aget v7, v4, v8

    .line 460
    int-to-float v9, v1

    mul-float/2addr v9, v7

    iget v7, p0, Ldev/flexy/controlcenter/MotionCues$Dots;->oy:F

    add-float/2addr v9, v7

    invoke-direct {p0, p1, v0, v9, v5}, Ldev/flexy/controlcenter/MotionCues$Dots;->dot(Landroid/graphics/Canvas;FFF)V

    .line 459
    add-int/lit8 v8, v8, 0x1

    goto :goto_58

    .line 462
    :cond_67
    cmpg-float p1, v2, v3

    if-gez p1, :cond_6e

    .line 463
    invoke-virtual {p0}, Ldev/flexy/controlcenter/MotionCues$Dots;->postInvalidateOnAnimation()V

    .line 465
    :cond_6e
    return-void
.end method
