.class final Ldev/flexy/controlcenter/PageFlex;
.super Ljava/lang/Object;
.source "PageFlex.java"


# static fields
.field static final KV:F = 0.1952f

.field static final MAX:F = 0.0812f

.field static final TAU_DOWN:F = 0.0644f

.field static final TAU_UP:F = 0.0462f

.field static final TAU_V:F = 0.025f

.field static final V0:F = 0.0478f

.field private static have:Z

.field private static lastNs:J

.field private static lastY:F

.field private static s:F

.field private static vf:F


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static apply(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RenderNode;FF)V
    .registers 14

    .line 47
    const/4 p1, 0x0

    :try_start_1
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getHeight()I

    move-result v1
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_df

    if-gt v0, v1, :cond_d7

    const/high16 v0, 0x3f800000    # 1.0f

    cmpg-float v1, p3, v0

    if-gez v1, :cond_13

    goto/16 :goto_d7

    .line 55
    :cond_13
    :try_start_13
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Choreographer;->getFrameTimeNanos()J

    move-result-wide v1
    :try_end_1b
    .catchall {:try_start_13 .. :try_end_1b} :catchall_1c

    .line 58
    goto :goto_21

    .line 56
    :catchall_1c
    move-exception v1

    .line 57
    :try_start_1d
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    .line 59
    :goto_21
    sget-boolean v3, Ldev/flexy/controlcenter/PageFlex;->have:Z

    if-eqz v3, :cond_bc

    .line 60
    sget-wide v3, Ldev/flexy/controlcenter/PageFlex;->lastNs:J

    sub-long v3, v1, v3

    long-to-float v3, v3

    const v4, 0x4e6e6b28    # 1.0E9f

    div-float/2addr v3, v4

    .line 61
    const v4, 0x3b03126f    # 0.002f

    cmpg-float v4, v3, v4

    if-gez v4, :cond_36

    return-void

    .line 62
    :cond_36
    nop

    .line 63
    const v4, 0x3dcccccd    # 0.1f

    cmpg-float v4, v3, v4

    const-wide/high16 v5, 0x3ff0000000000000L    # 1.0

    if-gez v4, :cond_68

    .line 64
    sget v7, Ldev/flexy/controlcenter/PageFlex;->lastY:F

    sub-float v7, p2, v7

    invoke-static {v7}, Ljava/lang/Math;->abs(F)F

    move-result v7

    div-float/2addr v7, p3

    div-float/2addr v7, v3

    .line 65
    const/high16 p3, 0x41a00000    # 20.0f

    cmpl-float p3, v7, p3

    if-lez p3, :cond_51

    move v7, p1

    .line 66
    :cond_51
    sget p3, Ldev/flexy/controlcenter/PageFlex;->vf:F

    sget v8, Ldev/flexy/controlcenter/PageFlex;->vf:F

    sub-float/2addr v7, v8

    neg-float v8, v3

    const v9, 0x3ccccccd    # 0.025f

    div-float/2addr v8, v9

    float-to-double v8, v8

    invoke-static {v8, v9}, Ljava/lang/Math;->exp(D)D

    move-result-wide v8

    sub-double v8, v5, v8

    double-to-float v8, v8

    mul-float/2addr v7, v8

    add-float/2addr p3, v7

    sput p3, Ldev/flexy/controlcenter/PageFlex;->vf:F

    goto :goto_6a

    .line 68
    :cond_68
    sput p1, Ldev/flexy/controlcenter/PageFlex;->vf:F

    .line 70
    :goto_6a
    sget p3, Ldev/flexy/controlcenter/PageFlex;->vf:F

    const v7, 0x3d43c9ef    # 0.0478f

    sub-float/2addr p3, v7

    invoke-static {p1, p3}, Ljava/lang/Math;->max(FF)F

    move-result p3

    const v7, 0x3e47e282    # 0.1952f

    mul-float/2addr p3, v7

    const v7, 0x3da64c30    # 0.0812f

    invoke-static {v7, p3}, Ljava/lang/Math;->min(FF)F

    move-result p3

    .line 71
    sget v7, Ldev/flexy/controlcenter/PageFlex;->s:F

    cmpl-float v7, p3, v7

    if-lez v7, :cond_89

    const v7, 0x3d3d3c36    # 0.0462f

    goto :goto_8c

    :cond_89
    const v7, 0x3d83e426    # 0.0644f

    .line 72
    :goto_8c
    sget v8, Ldev/flexy/controlcenter/PageFlex;->s:F

    sget v9, Ldev/flexy/controlcenter/PageFlex;->s:F

    sub-float v9, p3, v9

    if-gez v4, :cond_9d

    neg-float v0, v3

    div-float/2addr v0, v7

    float-to-double v3, v0

    invoke-static {v3, v4}, Ljava/lang/Math;->exp(D)D

    move-result-wide v3

    sub-double/2addr v5, v3

    double-to-float v0, v5

    :cond_9d
    mul-float/2addr v9, v0

    add-float/2addr v8, v9

    sput v8, Ldev/flexy/controlcenter/PageFlex;->s:F

    .line 73
    cmpl-float p3, p3, p1

    if-nez p3, :cond_bb

    sget p3, Ldev/flexy/controlcenter/PageFlex;->s:F

    const v0, 0x399d4952    # 3.0E-4f

    cmpg-float p3, p3, v0

    if-gez p3, :cond_bb

    .line 74
    sput p1, Ldev/flexy/controlcenter/PageFlex;->s:F

    .line 75
    sget p3, Ldev/flexy/controlcenter/PageFlex;->vf:F

    const v0, 0x3a83126f    # 0.001f

    cmpg-float p3, p3, v0

    if-gez p3, :cond_bb

    sput p1, Ldev/flexy/controlcenter/PageFlex;->vf:F

    .line 77
    :cond_bb
    goto :goto_c0

    .line 78
    :cond_bc
    sput p1, Ldev/flexy/controlcenter/PageFlex;->s:F

    .line 79
    sput p1, Ldev/flexy/controlcenter/PageFlex;->vf:F

    .line 81
    :goto_c0
    const/4 p3, 0x1

    sput-boolean p3, Ldev/flexy/controlcenter/PageFlex;->have:Z

    .line 82
    sput p2, Ldev/flexy/controlcenter/PageFlex;->lastY:F

    .line 83
    sput-wide v1, Ldev/flexy/controlcenter/PageFlex;->lastNs:J

    .line 84
    sget p2, Ldev/flexy/controlcenter/PageFlex;->s:F

    cmpl-float p2, p2, p1

    if-nez p2, :cond_d3

    sget p2, Ldev/flexy/controlcenter/PageFlex;->vf:F

    cmpl-float p2, p2, p1

    if-eqz p2, :cond_d6

    :cond_d3
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->postInvalidateOnAnimation()V

    .line 87
    :cond_d6
    goto :goto_e2

    .line 48
    :cond_d7
    :goto_d7
    sput p1, Ldev/flexy/controlcenter/PageFlex;->s:F

    .line 49
    sput p1, Ldev/flexy/controlcenter/PageFlex;->vf:F

    .line 50
    const/4 p0, 0x0

    sput-boolean p0, Ldev/flexy/controlcenter/PageFlex;->have:Z
    :try_end_de
    .catchall {:try_start_1d .. :try_end_de} :catchall_df

    .line 51
    return-void

    .line 85
    :catchall_df
    move-exception p0

    .line 86
    sput p1, Ldev/flexy/controlcenter/PageFlex;->s:F

    .line 88
    :goto_e2
    return-void
.end method

.method static gx(Ldev/flexy/controlcenter/CCView;FF)F
    .registers 5

    .line 109
    sget v0, Ldev/flexy/controlcenter/PageFlex;->s:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_8

    return p2

    .line 110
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

    .line 115
    sget v0, Ldev/flexy/controlcenter/PageFlex;->s:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_8

    return p2

    .line 116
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

    .line 95
    sget v0, Ldev/flexy/controlcenter/PageFlex;->s:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_8

    return-void

    .line 97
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

    .line 98
    invoke-virtual {p1, v1, v3, v0, p0}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 99
    if-eqz p2, :cond_34

    .line 100
    array-length p1, p2

    const/16 v2, 0x8

    invoke-static {v2, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 101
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

    .line 104
    :cond_34
    goto :goto_36

    .line 103
    :catchall_35
    move-exception p0

    .line 105
    :goto_36
    return-void
.end method

.method private static px(Ldev/flexy/controlcenter/CCView;)F
    .registers 2

    .line 90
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

    .line 91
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

    .line 119
    const/high16 v0, 0x3f800000    # 1.0f

    sget v1, Ldev/flexy/controlcenter/PageFlex;->s:F

    sub-float/2addr v0, v1

    mul-float/2addr p0, v0

    return p0
.end method

.method static sy(F)F
    .registers 3

    .line 120
    const/high16 v0, 0x3f800000    # 1.0f

    sget v1, Ldev/flexy/controlcenter/PageFlex;->s:F

    add-float/2addr v1, v0

    mul-float/2addr p0, v1

    return p0
.end method
