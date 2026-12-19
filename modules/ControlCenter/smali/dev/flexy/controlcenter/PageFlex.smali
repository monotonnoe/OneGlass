.class final Ldev/flexy/controlcenter/PageFlex;
.super Ljava/lang/Object;
.source "PageFlex.java"


# static fields
.field static final KV:F = 0.3844f

.field static final MAX:F = 0.0825f

.field static final TAU_DOWN:F = 0.0808f

.field static final TAU_UP:F = 0.0504f

.field static final V0:F = 0.0774f

.field private static have:Z

.field private static lastNs:J

.field private static lastY:F

.field private static s:F


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static apply(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RenderNode;FF)V
    .registers 14

    .line 42
    const/4 p1, 0x0

    :try_start_1
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getHeight()I

    move-result v1

    if-gt v0, v1, :cond_a1

    const/high16 v0, 0x3f800000    # 1.0f

    cmpg-float v1, p3, v0

    if-gez v1, :cond_13

    goto/16 :goto_a1

    .line 47
    :cond_13
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    .line 48
    sget-boolean v3, Ldev/flexy/controlcenter/PageFlex;->have:Z

    if-eqz v3, :cond_8e

    .line 49
    sget-wide v3, Ldev/flexy/controlcenter/PageFlex;->lastNs:J

    sub-long v3, v1, v3

    long-to-float v3, v3

    const v4, 0x4e6e6b28    # 1.0E9f

    div-float/2addr v3, v4

    .line 50
    const v4, 0x3b03126f    # 0.002f

    cmpg-float v4, v3, v4

    if-gez v4, :cond_2c

    return-void

    .line 51
    :cond_2c
    nop

    .line 52
    const v4, 0x3dcccccd    # 0.1f

    cmpg-float v4, v3, v4

    if-gez v4, :cond_46

    .line 53
    sget v5, Ldev/flexy/controlcenter/PageFlex;->lastY:F

    sub-float v5, p2, v5

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    div-float/2addr v5, p3

    div-float/2addr v5, v3

    .line 54
    const/high16 p3, 0x41a00000    # 20.0f

    cmpl-float p3, v5, p3

    if-lez p3, :cond_47

    move v5, p1

    goto :goto_47

    .line 52
    :cond_46
    move v5, p1

    .line 56
    :cond_47
    :goto_47
    const p3, 0x3d9e83e4    # 0.0774f

    sub-float/2addr v5, p3

    invoke-static {p1, v5}, Ljava/lang/Math;->max(FF)F

    move-result p3

    const v5, 0x3ec4d014    # 0.3844f

    mul-float/2addr p3, v5

    const v5, 0x3da8f5c3    # 0.0825f

    invoke-static {v5, p3}, Ljava/lang/Math;->min(FF)F

    move-result p3

    .line 57
    sget v5, Ldev/flexy/controlcenter/PageFlex;->s:F

    cmpl-float v5, p3, v5

    if-lez v5, :cond_64

    const v5, 0x3d4e703b    # 0.0504f

    goto :goto_67

    :cond_64
    const v5, 0x3da57a78    # 0.0808f

    .line 58
    :goto_67
    sget v6, Ldev/flexy/controlcenter/PageFlex;->s:F

    sget v7, Ldev/flexy/controlcenter/PageFlex;->s:F

    sub-float v7, p3, v7

    if-gez v4, :cond_7a

    neg-float v0, v3

    div-float/2addr v0, v5

    float-to-double v3, v0

    invoke-static {v3, v4}, Ljava/lang/Math;->exp(D)D

    move-result-wide v3

    const-wide/high16 v8, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v8, v3

    double-to-float v0, v8

    :cond_7a
    mul-float/2addr v7, v0

    add-float/2addr v6, v7

    sput v6, Ldev/flexy/controlcenter/PageFlex;->s:F

    .line 59
    cmpl-float p3, p3, p1

    if-nez p3, :cond_8d

    sget p3, Ldev/flexy/controlcenter/PageFlex;->s:F

    const v0, 0x399d4952    # 3.0E-4f

    cmpg-float p3, p3, v0

    if-gez p3, :cond_8d

    sput p1, Ldev/flexy/controlcenter/PageFlex;->s:F

    .line 60
    :cond_8d
    goto :goto_90

    .line 61
    :cond_8e
    sput p1, Ldev/flexy/controlcenter/PageFlex;->s:F

    .line 63
    :goto_90
    const/4 p3, 0x1

    sput-boolean p3, Ldev/flexy/controlcenter/PageFlex;->have:Z

    .line 64
    sput p2, Ldev/flexy/controlcenter/PageFlex;->lastY:F

    .line 65
    sput-wide v1, Ldev/flexy/controlcenter/PageFlex;->lastNs:J

    .line 66
    sget p2, Ldev/flexy/controlcenter/PageFlex;->s:F

    cmpl-float p2, p2, p1

    if-eqz p2, :cond_a0

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->postInvalidateOnAnimation()V

    .line 69
    :cond_a0
    goto :goto_aa

    .line 43
    :cond_a1
    :goto_a1
    sput p1, Ldev/flexy/controlcenter/PageFlex;->s:F

    .line 44
    const/4 p0, 0x0

    sput-boolean p0, Ldev/flexy/controlcenter/PageFlex;->have:Z
    :try_end_a6
    .catchall {:try_start_1 .. :try_end_a6} :catchall_a7

    .line 45
    return-void

    .line 67
    :catchall_a7
    move-exception p0

    .line 68
    sput p1, Ldev/flexy/controlcenter/PageFlex;->s:F

    .line 70
    :goto_aa
    return-void
.end method

.method static gx(Ldev/flexy/controlcenter/CCView;FF)F
    .registers 5

    .line 91
    sget v0, Ldev/flexy/controlcenter/PageFlex;->s:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_8

    return p2

    .line 92
    :cond_8
    :try_start_8
    invoke-static {p0}, Ldev/flexy/controlcenter/PageFlex;->px(Ldev/flexy/controlcenter/CCView;)F

    move-result p0

    mul-float/2addr p1, p0

    sget p0, Ldev/flexy/controlcenter/PageFlex;->s:F
    :try_end_f
    .catchall {:try_start_8 .. :try_end_f} :catchall_12

    mul-float/2addr p1, p0

    add-float/2addr p2, p1

    return p2

    :catchall_12
    move-exception p0

    return p2
.end method

.method static gy(Ldev/flexy/controlcenter/CCView;FF)F
    .registers 5

    .line 97
    sget v0, Ldev/flexy/controlcenter/PageFlex;->s:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_8

    return p2

    .line 98
    :cond_8
    :try_start_8
    invoke-static {p0}, Ldev/flexy/controlcenter/PageFlex;->py(Ldev/flexy/controlcenter/CCView;)F

    move-result p0

    mul-float/2addr p1, p0

    sget p0, Ldev/flexy/controlcenter/PageFlex;->s:F
    :try_end_f
    .catchall {:try_start_8 .. :try_end_f} :catchall_12

    mul-float/2addr p1, p0

    sub-float/2addr p2, p1

    return p2

    :catchall_12
    move-exception p0

    return p2
.end method

.method static page(Ldev/flexy/controlcenter/CCView;Landroid/graphics/Canvas;[Landroid/graphics/Canvas;)V
    .registers 8

    .line 77
    sget v0, Ldev/flexy/controlcenter/PageFlex;->s:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_8

    return-void

    .line 79
    :cond_8
    :try_start_8
    invoke-static {p0}, Ldev/flexy/controlcenter/PageFlex;->px(Ldev/flexy/controlcenter/CCView;)F

    move-result v0

    invoke-static {p0}, Ldev/flexy/controlcenter/PageFlex;->py(Ldev/flexy/controlcenter/CCView;)F

    move-result p0

    sget v1, Ldev/flexy/controlcenter/PageFlex;->s:F

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float v1, v2, v1

    sget v3, Ldev/flexy/controlcenter/PageFlex;->s:F

    add-float/2addr v3, v2

    .line 80
    invoke-virtual {p1, v1, v3, v0, p0}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 81
    if-eqz p2, :cond_34

    .line 82
    array-length p1, p2

    const/16 v2, 0x8

    invoke-static {v2, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 83
    const/4 v2, 0x0

    :goto_26
    if-ge v2, p1, :cond_34

    aget-object v4, p2, v2

    if-eqz v4, :cond_31

    aget-object v4, p2, v2

    invoke-virtual {v4, v1, v3, v0, p0}, Landroid/graphics/Canvas;->scale(FFFF)V
    :try_end_31
    .catchall {:try_start_8 .. :try_end_31} :catchall_35

    :cond_31
    add-int/lit8 v2, v2, 0x1

    goto :goto_26

    .line 86
    :cond_34
    goto :goto_36

    .line 85
    :catchall_35
    move-exception p0

    .line 87
    :goto_36
    return-void
.end method

.method private static px(Ldev/flexy/controlcenter/CCView;)F
    .registers 2

    .line 72
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gridLeft()F

    move-result v0

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gridRight()F

    move-result p0

    add-float/2addr v0, p0

    const/high16 p0, 0x3f000000    # 0.5f

    mul-float/2addr v0, p0

    return v0
.end method

.method private static py(Ldev/flexy/controlcenter/CCView;)F
    .registers 2

    .line 73
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gridTop()F

    move-result v0

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gridBottom()F

    move-result p0

    add-float/2addr v0, p0

    const/high16 p0, 0x3f000000    # 0.5f

    mul-float/2addr v0, p0

    return v0
.end method

.method static sx(F)F
    .registers 3

    .line 101
    const/high16 v0, 0x3f800000    # 1.0f

    sget v1, Ldev/flexy/controlcenter/PageFlex;->s:F

    sub-float/2addr v0, v1

    mul-float/2addr p0, v0

    return p0
.end method

.method static sy(F)F
    .registers 3

    .line 102
    const/high16 v0, 0x3f800000    # 1.0f

    sget v1, Ldev/flexy/controlcenter/PageFlex;->s:F

    add-float/2addr v1, v0

    mul-float/2addr p0, v1

    return p0
.end method
