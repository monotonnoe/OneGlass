.class final Ldev/flexy/controlcenter/PageFlex;
.super Ljava/lang/Object;
.source "PageFlex.java"


# static fields
.field static final KV:F = 0.16f

.field static final MAX:F = 0.082f

.field static final TAU_DOWN:F = 0.085f

.field static final TAU_UP:F = 0.066f

.field private static have:Z

.field private static lastNs:J

.field private static lastY:F

.field private static s:F


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static apply(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RenderNode;FF)V
    .registers 15

    .line 34
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getHeight()I

    move-result v2

    if-gt v1, v2, :cond_a5

    const/high16 v1, 0x3f800000    # 1.0f

    cmpg-float v2, p3, v1

    if-gez v2, :cond_13

    goto/16 :goto_a5

    .line 39
    :cond_13
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    .line 40
    sget-boolean v4, Ldev/flexy/controlcenter/PageFlex;->have:Z

    if-eqz v4, :cond_8f

    .line 41
    sget-wide v4, Ldev/flexy/controlcenter/PageFlex;->lastNs:J

    sub-long v4, v2, v4

    long-to-float v4, v4

    const v5, 0x4e6e6b28    # 1.0E9f

    div-float/2addr v4, v5

    .line 42
    const v5, 0x3b03126f    # 0.002f

    cmpg-float v5, v4, v5

    if-gez v5, :cond_35

    .line 43
    sget p2, Ldev/flexy/controlcenter/PageFlex;->s:F

    cmpl-float p2, p2, v0

    if-eqz p2, :cond_34

    invoke-static {p0, p1}, Ldev/flexy/controlcenter/PageFlex;->set(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RenderNode;)V

    .line 44
    :cond_34
    return-void

    .line 46
    :cond_35
    nop

    .line 47
    const v5, 0x3dcccccd    # 0.1f

    cmpg-float v5, v4, v5

    if-gez v5, :cond_4f

    .line 48
    sget v6, Ldev/flexy/controlcenter/PageFlex;->lastY:F

    sub-float v6, p2, v6

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    div-float/2addr v6, p3

    div-float/2addr v6, v4

    .line 49
    const/high16 p3, 0x41a00000    # 20.0f

    cmpl-float p3, v6, p3

    if-lez p3, :cond_50

    move v6, v0

    goto :goto_50

    .line 47
    :cond_4f
    move v6, v0

    .line 51
    :cond_50
    :goto_50
    const p3, 0x3e23d70a    # 0.16f

    mul-float/2addr v6, p3

    const p3, 0x3da7ef9e    # 0.082f

    invoke-static {p3, v6}, Ljava/lang/Math;->min(FF)F

    move-result p3

    .line 52
    sget v6, Ldev/flexy/controlcenter/PageFlex;->s:F

    cmpl-float v6, p3, v6

    if-lez v6, :cond_65

    const v6, 0x3d872b02    # 0.066f

    goto :goto_68

    :cond_65
    const v6, 0x3dae147b    # 0.085f

    .line 53
    :goto_68
    sget v7, Ldev/flexy/controlcenter/PageFlex;->s:F

    sget v8, Ldev/flexy/controlcenter/PageFlex;->s:F

    sub-float v8, p3, v8

    if-gez v5, :cond_7b

    neg-float v1, v4

    div-float/2addr v1, v6

    float-to-double v4, v1

    invoke-static {v4, v5}, Ljava/lang/Math;->exp(D)D

    move-result-wide v4

    const-wide/high16 v9, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v9, v4

    double-to-float v1, v9

    :cond_7b
    mul-float/2addr v8, v1

    add-float/2addr v7, v8

    sput v7, Ldev/flexy/controlcenter/PageFlex;->s:F

    .line 54
    cmpl-float p3, p3, v0

    if-nez p3, :cond_8e

    sget p3, Ldev/flexy/controlcenter/PageFlex;->s:F

    const v1, 0x399d4952    # 3.0E-4f

    cmpg-float p3, p3, v1

    if-gez p3, :cond_8e

    sput v0, Ldev/flexy/controlcenter/PageFlex;->s:F

    .line 55
    :cond_8e
    goto :goto_91

    .line 56
    :cond_8f
    sput v0, Ldev/flexy/controlcenter/PageFlex;->s:F

    .line 58
    :goto_91
    const/4 p3, 0x1

    sput-boolean p3, Ldev/flexy/controlcenter/PageFlex;->have:Z

    .line 59
    sput p2, Ldev/flexy/controlcenter/PageFlex;->lastY:F

    .line 60
    sput-wide v2, Ldev/flexy/controlcenter/PageFlex;->lastNs:J

    .line 61
    sget p2, Ldev/flexy/controlcenter/PageFlex;->s:F

    cmpl-float p2, p2, v0

    if-eqz p2, :cond_a4

    .line 62
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/PageFlex;->set(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RenderNode;)V

    .line 63
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->postInvalidateOnAnimation()V

    .line 67
    :cond_a4
    goto :goto_ae

    .line 35
    :cond_a5
    :goto_a5
    sput v0, Ldev/flexy/controlcenter/PageFlex;->s:F

    .line 36
    const/4 p0, 0x0

    sput-boolean p0, Ldev/flexy/controlcenter/PageFlex;->have:Z
    :try_end_aa
    .catchall {:try_start_1 .. :try_end_aa} :catchall_ab

    .line 37
    return-void

    .line 65
    :catchall_ab
    move-exception p0

    .line 66
    sput v0, Ldev/flexy/controlcenter/PageFlex;->s:F

    .line 68
    :goto_ae
    return-void
.end method

.method private static set(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RenderNode;)V
    .registers 6

    .line 71
    invoke-virtual {p1}, Landroid/graphics/RenderNode;->getScaleX()F

    move-result v0

    .line 72
    invoke-virtual {p1}, Landroid/graphics/RenderNode;->getScaleY()F

    move-result v1

    .line 73
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gridLeft()F

    move-result v2

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gridRight()F

    move-result v3

    add-float/2addr v2, v3

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v2, v3

    invoke-virtual {p1, v2}, Landroid/graphics/RenderNode;->setPivotX(F)Z

    .line 74
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gridTop()F

    move-result v2

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gridBottom()F

    move-result p0

    add-float/2addr v2, p0

    mul-float/2addr v2, v3

    invoke-virtual {p1, v2}, Landroid/graphics/RenderNode;->setPivotY(F)Z

    .line 75
    sget p0, Ldev/flexy/controlcenter/PageFlex;->s:F

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float p0, v2, p0

    mul-float/2addr v0, p0

    invoke-virtual {p1, v0}, Landroid/graphics/RenderNode;->setScaleX(F)Z

    .line 76
    sget p0, Ldev/flexy/controlcenter/PageFlex;->s:F

    add-float/2addr p0, v2

    mul-float/2addr v1, p0

    invoke-virtual {p1, v1}, Landroid/graphics/RenderNode;->setScaleY(F)Z

    .line 77
    return-void
.end method
