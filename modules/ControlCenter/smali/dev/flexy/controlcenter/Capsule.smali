.class final Ldev/flexy/controlcenter/Capsule;
.super Ljava/lang/Object;
.source "Capsule.java"


# static fields
.field static final LONG:F = 1.1f

.field static final N:F = 2.15f

.field private static final STEPS:I = 0x18

.field static exact:Z


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    return-void
.end method

.method private static capsule(FFF)Z
    .registers 5

    .line 38
    const/high16 v0, 0x3f000000    # 0.5f

    invoke-static {p0, p1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    mul-float/2addr v1, v0

    .line 39
    const v0, 0x3f7ae148    # 0.98f

    mul-float/2addr v0, v1

    cmpl-float p2, p2, v0

    if-ltz p2, :cond_21

    sub-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    const/high16 p1, 0x3f800000    # 1.0f

    cmpl-float p0, p0, p1

    if-lez p0, :cond_21

    const/4 p0, 0x0

    cmpl-float p0, v1, p0

    if-lez p0, :cond_21

    const/4 p0, 0x1

    goto :goto_22

    :cond_21
    const/4 p0, 0x0

    :goto_22
    return p0
.end method

.method static corner(FFFZ[F)V
    .registers 11

    .line 44
    invoke-static {p0, p1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v0, v1

    .line 45
    invoke-static {p2, v0}, Ljava/lang/Math;->min(FF)F

    move-result p2

    const/4 v2, 0x0

    invoke-static {v2, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    .line 46
    nop

    .line 47
    nop

    .line 48
    sget-boolean v3, Ldev/flexy/controlcenter/Capsule;->exact:Z

    const/high16 v4, 0x40000000    # 2.0f

    if-eqz v3, :cond_38

    if-eqz p3, :cond_38

    cmpl-float v3, p2, v2

    if-lez v3, :cond_38

    invoke-static {p0, p1, p2}, Ldev/flexy/controlcenter/Capsule;->capsule(FFF)Z

    move-result v3

    if-nez v3, :cond_2a

    mul-float v3, p2, v4

    cmpl-float v3, v0, v3

    if-ltz v3, :cond_38

    .line 49
    :cond_2a
    invoke-static {p0, p1, p2}, Ldev/flexy/controlcenter/Capsule;->capsule(FFF)Z

    move-result p0

    if-eqz p0, :cond_33

    const/high16 p0, -0x40800000    # -1.0f

    goto :goto_35

    :cond_33
    const/high16 p0, -0x40000000    # -2.0f

    :goto_35
    move v4, p0

    move p0, p2

    goto :goto_83

    .line 50
    :cond_38
    if-eqz p3, :cond_82

    cmpl-float p3, p2, v2

    if-lez p3, :cond_82

    .line 51
    invoke-static {p0, p1, p2}, Ldev/flexy/controlcenter/Capsule;->capsule(FFF)Z

    move-result p3

    if-eqz p3, :cond_55

    .line 52
    const p3, 0x3f8ccccd    # 1.1f

    mul-float/2addr p3, p2

    invoke-static {p0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p0

    mul-float/2addr p0, v1

    invoke-static {p3, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    .line 53
    const v4, 0x4009999a    # 2.15f

    goto :goto_83

    .line 55
    :cond_55
    sub-float/2addr v0, p2

    div-float/2addr v0, p2

    const/high16 p0, 0x3f800000    # 1.0f

    invoke-static {p0, v0}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {v2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 56
    const p3, 0x3f2aaaab

    mul-float/2addr p1, p3

    add-float/2addr p1, p0

    mul-float p0, p2, p1

    .line 57
    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    invoke-static {v0, v1}, Ljava/lang/Math;->log(D)D

    move-result-wide v0

    const-wide v2, 0x3fd2beb5b2d4d402L    # 0.29289

    float-to-double v4, p2

    mul-double/2addr v4, v2

    float-to-double v2, p0

    div-double/2addr v4, v2

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->log(D)D

    move-result-wide v2

    neg-double v2, v2

    div-double/2addr v0, v2

    double-to-float v4, v0

    goto :goto_83

    .line 60
    :cond_82
    move p0, p2

    :goto_83
    const/4 p1, 0x0

    aput p2, p4, p1

    .line 61
    const/4 p1, 0x1

    aput p0, p4, p1

    .line 62
    const/4 p0, 0x2

    aput v4, p4, p0

    .line 63
    return-void
.end method

.method static path(Landroid/graphics/Path;Landroid/graphics/RectF;F)Landroid/graphics/Path;
    .registers 23

    .line 67
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    sget-boolean v2, Ldev/flexy/controlcenter/Capsule;->exact:Z

    if-eqz v2, :cond_d

    .line 68
    invoke-static/range {p0 .. p2}, Ldev/flexy/controlcenter/ContinuousCorners;->path(Landroid/graphics/Path;Landroid/graphics/RectF;F)Landroid/graphics/Path;

    move-result-object v0

    return-object v0

    .line 70
    :cond_d
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/RectF;->width()F

    move-result v2

    .line 71
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/RectF;->height()F

    move-result v3

    .line 72
    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v4

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float/2addr v4, v5

    move/from16 v6, p2

    invoke-static {v6, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    invoke-static {v2, v3, v4}, Ldev/flexy/controlcenter/Capsule;->capsule(FFF)Z

    move-result v4

    if-nez v4, :cond_2d

    .line 73
    invoke-static/range {p0 .. p2}, Ldev/flexy/controlcenter/ContinuousCorners;->path(Landroid/graphics/Path;Landroid/graphics/RectF;F)Landroid/graphics/Path;

    move-result-object v0

    return-object v0

    .line 75
    :cond_2d
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Path;->rewind()V

    .line 76
    cmpl-float v4, v3, v2

    const/4 v7, 0x1

    if-lez v4, :cond_37

    move v4, v7

    goto :goto_38

    :cond_37
    const/4 v4, 0x0

    .line 77
    :goto_38
    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v8

    mul-float/2addr v8, v5

    .line 78
    nop

    .line 79
    const v9, 0x3f8ccccd    # 1.1f

    mul-float/2addr v9, v8

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    mul-float/2addr v2, v5

    invoke-static {v9, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 80
    nop

    .line 82
    if-eqz v4, :cond_53

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    goto :goto_57

    :cond_53
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    .line 83
    :goto_57
    if-eqz v4, :cond_5c

    iget v5, v1, Landroid/graphics/RectF;->top:F

    goto :goto_5e

    :cond_5c
    iget v5, v1, Landroid/graphics/RectF;->left:F

    .line 84
    :goto_5e
    if-eqz v4, :cond_63

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    goto :goto_65

    :cond_63
    iget v1, v1, Landroid/graphics/RectF;->right:F

    .line 85
    :goto_65
    nop

    .line 87
    const/4 v9, 0x0

    :goto_67
    const-wide/high16 v10, 0x4048000000000000L    # 48.0

    const-wide v12, 0x400921fb54442d18L    # Math.PI

    const/16 v14, 0x30

    const v15, 0x3f6e23b8

    if-gt v9, v14, :cond_aa

    .line 88
    move/from16 p1, v7

    int-to-double v6, v9

    mul-double/2addr v6, v12

    div-double/2addr v6, v10

    .line 89
    invoke-static {v6, v7}, Ljava/lang/Math;->cos(D)D

    move-result-wide v10

    .line 90
    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    .line 91
    invoke-static {v10, v11}, Ljava/lang/Math;->signum(D)D

    move-result-wide v12

    neg-double v12, v12

    invoke-static {v10, v11}, Ljava/lang/Math;->abs(D)D

    move-result-wide v10

    float-to-double v14, v15

    invoke-static {v10, v11, v14, v15}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v10

    mul-double/2addr v12, v10

    double-to-float v10, v12

    mul-float/2addr v10, v8

    .line 92
    add-float v11, v5, v2

    invoke-static {v6, v7}, Ljava/lang/Math;->abs(D)D

    move-result-wide v6

    invoke-static {v6, v7, v14, v15}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v6

    double-to-float v6, v6

    mul-float/2addr v6, v2

    sub-float/2addr v11, v6

    .line 93
    add-float/2addr v10, v3

    move/from16 v7, p1

    invoke-static {v0, v4, v10, v11, v7}, Ldev/flexy/controlcenter/Capsule;->put(Landroid/graphics/Path;ZFFZ)Z

    move-result v7

    .line 87
    add-int/lit8 v9, v9, 0x1

    goto :goto_67

    .line 96
    :cond_aa
    const/4 v6, 0x0

    :goto_ab
    if-gt v6, v14, :cond_eb

    .line 97
    int-to-double v14, v6

    mul-double/2addr v14, v12

    div-double/2addr v14, v10

    .line 98
    invoke-static {v14, v15}, Ljava/lang/Math;->cos(D)D

    move-result-wide v16

    .line 99
    invoke-static {v14, v15}, Ljava/lang/Math;->sin(D)D

    move-result-wide v14

    .line 100
    invoke-static/range {v16 .. v17}, Ljava/lang/Math;->signum(D)D

    move-result-wide v18

    invoke-static/range {v16 .. v17}, Ljava/lang/Math;->abs(D)D

    move-result-wide v10

    const v5, 0x3f6e23b8

    float-to-double v12, v5

    invoke-static {v10, v11, v12, v13}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v9

    mul-double v9, v9, v18

    double-to-float v9, v9

    mul-float/2addr v9, v8

    .line 101
    sub-float v10, v1, v2

    invoke-static {v14, v15}, Ljava/lang/Math;->abs(D)D

    move-result-wide v14

    invoke-static {v14, v15, v12, v13}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v11

    double-to-float v11, v11

    mul-float/2addr v11, v2

    add-float/2addr v10, v11

    .line 102
    add-float/2addr v9, v3

    invoke-static {v0, v4, v9, v10, v7}, Ldev/flexy/controlcenter/Capsule;->put(Landroid/graphics/Path;ZFFZ)Z

    move-result v7

    .line 96
    add-int/lit8 v6, v6, 0x1

    move v15, v5

    const-wide/high16 v10, 0x4048000000000000L    # 48.0

    const-wide v12, 0x400921fb54442d18L    # Math.PI

    const/16 v14, 0x30

    goto :goto_ab

    .line 104
    :cond_eb
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Path;->close()V

    .line 105
    return-object v0
.end method

.method private static put(Landroid/graphics/Path;ZFFZ)Z
    .registers 6

    .line 109
    if-eqz p1, :cond_4

    move v0, p2

    goto :goto_5

    :cond_4
    move v0, p3

    .line 110
    :goto_5
    if-eqz p1, :cond_8

    move p2, p3

    .line 111
    :cond_8
    if-eqz p4, :cond_e

    .line 112
    invoke-virtual {p0, v0, p2}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_11

    .line 114
    :cond_e
    invoke-virtual {p0, v0, p2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 116
    :goto_11
    const/4 p0, 0x0

    return p0
.end method
