.class final Ldev/flexy/controlcenter/PageFlex;
.super Ljava/lang/Object;
.source "PageFlex.java"


# static fields
.field static final KV:F = 0.1952f

.field static final MAX:F = 0.0812f

.field static final TAU_DOWN:F = 0.0644f

.field static final TAU_UP:F = 0.0462f

.field static final TAU_V:F = 0.025f

.field static final TAU_V_DRAG:F = 0.1f

.field static final V0:F = 0.0478f

.field private static have:Z

.field private static lastNs:J

.field private static lastY:F

.field private static s:F

.field private static vf:F


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static apply(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RenderNode;FF)V
    .registers 15

    .line 50
    const/4 p1, 0x0

    :try_start_1
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getHeight()I

    move-result v1
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_e4

    if-gt v0, v1, :cond_dc

    const/high16 v0, 0x3f800000    # 1.0f

    cmpg-float v1, p3, v0

    if-gez v1, :cond_13

    goto/16 :goto_dc

    .line 58
    :cond_13
    :try_start_13
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Choreographer;->getFrameTimeNanos()J

    move-result-wide v1
    :try_end_1b
    .catchall {:try_start_13 .. :try_end_1b} :catchall_1c

    .line 61
    goto :goto_21

    .line 59
    :catchall_1c
    move-exception v1

    .line 60
    :try_start_1d
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    .line 62
    :goto_21
    sget-boolean v3, Ldev/flexy/controlcenter/PageFlex;->have:Z

    if-eqz v3, :cond_c1

    .line 63
    sget-wide v3, Ldev/flexy/controlcenter/PageFlex;->lastNs:J

    sub-long v3, v1, v3

    long-to-float v3, v3

    const v4, 0x4e6e6b28    # 1.0E9f

    div-float/2addr v3, v4

    .line 64
    const v4, 0x3b03126f    # 0.002f

    cmpg-float v4, v3, v4

    if-gez v4, :cond_36

    return-void

    .line 65
    :cond_36
    nop

    .line 66
    const v4, 0x3dcccccd    # 0.1f

    cmpg-float v5, v3, v4

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    if-gez v5, :cond_6d

    .line 67
    sget v8, Ldev/flexy/controlcenter/PageFlex;->lastY:F

    sub-float v8, p2, v8

    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v8

    div-float/2addr v8, p3

    div-float/2addr v8, v3

    .line 68
    const/high16 p3, 0x41a00000    # 20.0f

    cmpl-float p3, v8, p3

    if-lez p3, :cond_51

    move v8, p1

    .line 69
    :cond_51
    iget-boolean p3, p0, Ldev/flexy/controlcenter/CCView;->paging:Z

    if-eqz p3, :cond_56

    goto :goto_59

    :cond_56
    const v4, 0x3ccccccd    # 0.025f

    .line 70
    :goto_59
    sget p3, Ldev/flexy/controlcenter/PageFlex;->vf:F

    sget v9, Ldev/flexy/controlcenter/PageFlex;->vf:F

    sub-float/2addr v8, v9

    neg-float v9, v3

    div-float/2addr v9, v4

    float-to-double v9, v9

    invoke-static {v9, v10}, Ljava/lang/Math;->exp(D)D

    move-result-wide v9

    sub-double v9, v6, v9

    double-to-float v4, v9

    mul-float/2addr v8, v4

    add-float/2addr p3, v8

    sput p3, Ldev/flexy/controlcenter/PageFlex;->vf:F

    .line 71
    goto :goto_6f

    .line 72
    :cond_6d
    sput p1, Ldev/flexy/controlcenter/PageFlex;->vf:F

    .line 74
    :goto_6f
    sget p3, Ldev/flexy/controlcenter/PageFlex;->vf:F

    const v4, 0x3d43c9ef    # 0.0478f

    sub-float/2addr p3, v4

    invoke-static {p1, p3}, Ljava/lang/Math;->max(FF)F

    move-result p3

    const v4, 0x3e47e282    # 0.1952f

    mul-float/2addr p3, v4

    const v4, 0x3da64c30    # 0.0812f

    invoke-static {v4, p3}, Ljava/lang/Math;->min(FF)F

    move-result p3

    .line 75
    sget v4, Ldev/flexy/controlcenter/PageFlex;->s:F

    cmpl-float v4, p3, v4

    if-lez v4, :cond_8e

    const v4, 0x3d3d3c36    # 0.0462f

    goto :goto_91

    :cond_8e
    const v4, 0x3d83e426    # 0.0644f

    .line 76
    :goto_91
    sget v8, Ldev/flexy/controlcenter/PageFlex;->s:F

    sget v9, Ldev/flexy/controlcenter/PageFlex;->s:F

    sub-float v9, p3, v9

    if-gez v5, :cond_a2

    neg-float v0, v3

    div-float/2addr v0, v4

    float-to-double v3, v0

    invoke-static {v3, v4}, Ljava/lang/Math;->exp(D)D

    move-result-wide v3

    sub-double/2addr v6, v3

    double-to-float v0, v6

    :cond_a2
    mul-float/2addr v9, v0

    add-float/2addr v8, v9

    sput v8, Ldev/flexy/controlcenter/PageFlex;->s:F

    .line 77
    cmpl-float p3, p3, p1

    if-nez p3, :cond_c0

    sget p3, Ldev/flexy/controlcenter/PageFlex;->s:F

    const v0, 0x399d4952    # 3.0E-4f

    cmpg-float p3, p3, v0

    if-gez p3, :cond_c0

    .line 78
    sput p1, Ldev/flexy/controlcenter/PageFlex;->s:F

    .line 79
    sget p3, Ldev/flexy/controlcenter/PageFlex;->vf:F

    const v0, 0x3a83126f    # 0.001f

    cmpg-float p3, p3, v0

    if-gez p3, :cond_c0

    sput p1, Ldev/flexy/controlcenter/PageFlex;->vf:F

    .line 81
    :cond_c0
    goto :goto_c5

    .line 82
    :cond_c1
    sput p1, Ldev/flexy/controlcenter/PageFlex;->s:F

    .line 83
    sput p1, Ldev/flexy/controlcenter/PageFlex;->vf:F

    .line 85
    :goto_c5
    const/4 p3, 0x1

    sput-boolean p3, Ldev/flexy/controlcenter/PageFlex;->have:Z

    .line 86
    sput p2, Ldev/flexy/controlcenter/PageFlex;->lastY:F

    .line 87
    sput-wide v1, Ldev/flexy/controlcenter/PageFlex;->lastNs:J

    .line 88
    sget p2, Ldev/flexy/controlcenter/PageFlex;->s:F

    cmpl-float p2, p2, p1

    if-nez p2, :cond_d8

    sget p2, Ldev/flexy/controlcenter/PageFlex;->vf:F

    cmpl-float p2, p2, p1

    if-eqz p2, :cond_db

    :cond_d8
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->postInvalidateOnAnimation()V

    .line 91
    :cond_db
    goto :goto_e7

    .line 51
    :cond_dc
    :goto_dc
    sput p1, Ldev/flexy/controlcenter/PageFlex;->s:F

    .line 52
    sput p1, Ldev/flexy/controlcenter/PageFlex;->vf:F

    .line 53
    const/4 p0, 0x0

    sput-boolean p0, Ldev/flexy/controlcenter/PageFlex;->have:Z
    :try_end_e3
    .catchall {:try_start_1d .. :try_end_e3} :catchall_e4

    .line 54
    return-void

    .line 89
    :catchall_e4
    move-exception p0

    .line 90
    sput p1, Ldev/flexy/controlcenter/PageFlex;->s:F

    .line 92
    :goto_e7
    return-void
.end method

.method static gx(Ldev/flexy/controlcenter/CCView;FF)F
    .registers 5

    .line 113
    sget v0, Ldev/flexy/controlcenter/PageFlex;->s:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_8

    return p2

    .line 114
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

    .line 119
    sget v0, Ldev/flexy/controlcenter/PageFlex;->s:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_8

    return p2

    .line 120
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

    .line 99
    sget v0, Ldev/flexy/controlcenter/PageFlex;->s:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_8

    return-void

    .line 101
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

    .line 102
    invoke-virtual {p1, v1, v3, v0, p0}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 103
    if-eqz p2, :cond_34

    .line 104
    array-length p1, p2

    const/16 v2, 0x8

    invoke-static {v2, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 105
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

    .line 108
    :cond_34
    goto :goto_36

    .line 107
    :catchall_35
    move-exception p0

    .line 109
    :goto_36
    return-void
.end method

.method private static px(Ldev/flexy/controlcenter/CCView;)F
    .registers 2

    .line 94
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

    .line 95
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

    .line 123
    const/high16 v0, 0x3f800000    # 1.0f

    sget v1, Ldev/flexy/controlcenter/PageFlex;->s:F

    sub-float/2addr v0, v1

    mul-float/2addr p0, v0

    return p0
.end method

.method static sy(F)F
    .registers 3

    .line 124
    const/high16 v0, 0x3f800000    # 1.0f

    sget v1, Ldev/flexy/controlcenter/PageFlex;->s:F

    add-float/2addr v1, v0

    mul-float/2addr p0, v1

    return p0
.end method
