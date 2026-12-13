.class final Ldev/flexy/controlcenter/PanelSpring;
.super Ljava/lang/Object;
.source "PanelSpring.java"

# interfaces
.implements Landroid/view/Choreographer$FrameCallback;


# static fields
.field private static final DAMPING:F = 0.88f

.field private static final RESPONSE:F = 0.42f

.field private static final SHORT_COMMIT_DP:F = 110.0f

.field private static final TS:[J

.field private static final XS:[F

.field private static downTime:J

.field private static downX:F

.field private static running:Ldev/flexy/controlcenter/PanelSpring;

.field private static samples:I


# instance fields
.field private final damping:F

.field private last:J

.field private final overshootSign:F

.field private final response:F

.field private final target:F

.field private v:F

.field private x:F

.field private final y:F


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 19
    const/high16 v0, 0x7fc00000    # Float.NaN

    sput v0, Ldev/flexy/controlcenter/PanelSpring;->downX:F

    .line 20
    const/4 v0, 0x4

    new-array v1, v0, [F

    sput-object v1, Ldev/flexy/controlcenter/PanelSpring;->XS:[F

    .line 21
    new-array v0, v0, [J

    sput-object v0, Ldev/flexy/controlcenter/PanelSpring;->TS:[J

    return-void
.end method

.method private constructor <init>(FFFFFF)V
    .registers 7

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput p5, p0, Ldev/flexy/controlcenter/PanelSpring;->response:F

    .line 36
    iput p6, p0, Ldev/flexy/controlcenter/PanelSpring;->damping:F

    .line 37
    iput p1, p0, Ldev/flexy/controlcenter/PanelSpring;->x:F

    .line 38
    iput p2, p0, Ldev/flexy/controlcenter/PanelSpring;->y:F

    .line 39
    iput p3, p0, Ldev/flexy/controlcenter/PanelSpring;->v:F

    .line 40
    iput p4, p0, Ldev/flexy/controlcenter/PanelSpring;->target:F

    .line 41
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Ldev/flexy/controlcenter/PanelSpring;->last:J

    .line 43
    sget p1, Ldev/flexy/controlcenter/PanelSpring;->downX:F

    cmpl-float p1, p4, p1

    if-eqz p1, :cond_23

    sget p1, Ldev/flexy/controlcenter/PanelSpring;->downX:F

    sub-float/2addr p4, p1

    invoke-static {p4}, Ljava/lang/Math;->signum(F)F

    move-result p1

    goto :goto_24

    :cond_23
    const/4 p1, 0x0

    :goto_24
    iput p1, p0, Ldev/flexy/controlcenter/PanelSpring;->overshootSign:F

    .line 44
    return-void
.end method

.method private static current()Landroid/view/View;
    .registers 5

    .line 283
    const/4 v0, 0x0

    :try_start_1
    const-class v1, Ldev/flexy/controlcenter/ControlCenter;

    const-string v2, "current"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 284
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 285
    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;
    :try_end_18
    .catchall {:try_start_1 .. :try_end_18} :catchall_19

    return-object v1

    .line 286
    :catchall_19
    move-exception v1

    .line 287
    return-object v0
.end method

.method static downX()F
    .registers 1

    .line 126
    sget v0, Ldev/flexy/controlcenter/PanelSpring;->downX:F

    return v0
.end method

.method private static finishNow()V
    .registers 3

    .line 130
    sget-object v0, Ldev/flexy/controlcenter/PanelSpring;->running:Ldev/flexy/controlcenter/PanelSpring;

    .line 131
    if-eqz v0, :cond_15

    .line 132
    const/4 v1, 0x0

    sput-object v1, Ldev/flexy/controlcenter/PanelSpring;->running:Ldev/flexy/controlcenter/PanelSpring;

    .line 133
    iget v1, v0, Ldev/flexy/controlcenter/PanelSpring;->target:F

    iget v2, v0, Ldev/flexy/controlcenter/PanelSpring;->y:F

    invoke-static {v1, v2}, Ldev/flexy/controlcenter/PanelSpring;->move(FF)V

    .line 134
    iget v1, v0, Ldev/flexy/controlcenter/PanelSpring;->target:F

    iget v0, v0, Ldev/flexy/controlcenter/PanelSpring;->y:F

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/PanelSpring;->lift(FF)V

    .line 136
    :cond_15
    return-void
.end method

.method private static lift(FF)V
    .registers 10

    .line 186
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 187
    sget-wide v0, Ldev/flexy/controlcenter/PanelSpring;->downTime:J

    const/4 v4, 0x1

    const/4 v7, 0x0

    move v5, p0

    move v6, p1

    invoke-static/range {v0 .. v7}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object p0

    .line 189
    const/high16 p1, 0x7fc00000    # Float.NaN

    const/4 v0, 0x0

    :try_start_11
    invoke-static {p0, v0, v0}, Ldev/flexy/controlcenter/PanelSwitch;->touch(Landroid/view/MotionEvent;FF)V
    :try_end_14
    .catchall {:try_start_11 .. :try_end_14} :catchall_1b

    .line 191
    invoke-virtual {p0}, Landroid/view/MotionEvent;->recycle()V

    .line 192
    sput p1, Ldev/flexy/controlcenter/PanelSpring;->downX:F

    .line 193
    nop

    .line 194
    return-void

    .line 191
    :catchall_1b
    move-exception v0

    invoke-virtual {p0}, Landroid/view/MotionEvent;->recycle()V

    .line 192
    sput p1, Ldev/flexy/controlcenter/PanelSpring;->downX:F

    .line 193
    throw v0
.end method

.method private static move(FF)V
    .registers 10

    .line 176
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 177
    sget-wide v0, Ldev/flexy/controlcenter/PanelSpring;->downTime:J

    const/4 v4, 0x2

    const/4 v7, 0x0

    move v5, p0

    move v6, p1

    invoke-static/range {v0 .. v7}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object p0

    .line 179
    const/4 p1, 0x0

    :try_start_f
    invoke-static {p0, p1, p1}, Ldev/flexy/controlcenter/PanelSwitch;->touch(Landroid/view/MotionEvent;FF)V
    :try_end_12
    .catchall {:try_start_f .. :try_end_12} :catchall_17

    .line 181
    invoke-virtual {p0}, Landroid/view/MotionEvent;->recycle()V

    .line 182
    nop

    .line 183
    return-void

    .line 181
    :catchall_17
    move-exception p1

    invoke-virtual {p0}, Landroid/view/MotionEvent;->recycle()V

    .line 182
    throw p1
.end method

.method private static navCommit(FFF)Z
    .registers 23

    .line 221
    move/from16 v0, p0

    const/high16 v1, 0x3f800000    # 1.0f

    move/from16 v2, p2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 222
    sget v3, Ldev/flexy/controlcenter/PanelSpring;->samples:I

    const/4 v4, 0x3

    const/high16 v5, 0x3f000000    # 0.5f

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x1

    if-ge v3, v4, :cond_27

    .line 223
    invoke-static {}, Ldev/flexy/controlcenter/PanelSpring;->velocity()F

    move-result v1

    mul-float v1, v1, p1

    .line 224
    cmpl-float v1, v1, v7

    if-eqz v1, :cond_21

    if-lez v1, :cond_26

    goto :goto_25

    :cond_21
    cmpl-float v0, v0, v5

    if-lez v0, :cond_26

    :goto_25
    move v6, v8

    :cond_26
    return v6

    .line 226
    :cond_27
    sget v3, Ldev/flexy/controlcenter/PanelSpring;->samples:I

    .line 227
    nop

    .line 228
    nop

    .line 229
    nop

    .line 230
    nop

    .line 231
    nop

    .line 232
    nop

    .line 233
    nop

    .line 234
    nop

    .line 235
    add-int/lit8 v4, v3, -0x3

    invoke-static {v8, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    const/high16 v9, 0x7fc00000    # Float.NaN

    move v10, v6

    move v12, v10

    move v11, v7

    move v13, v11

    :goto_3d
    if-ge v4, v3, :cond_8e

    .line 236
    sget-object v14, Ldev/flexy/controlcenter/PanelSpring;->TS:[J

    aget-wide v14, v14, v4

    sget-object v16, Ldev/flexy/controlcenter/PanelSpring;->TS:[J

    add-int/lit8 v17, v4, -0x1

    aget-wide v18, v16, v17

    sub-long v14, v14, v18

    .line 237
    const-wide/16 v18, 0x1

    cmp-long v16, v14, v18

    if-gez v16, :cond_52

    .line 238
    goto :goto_8b

    .line 240
    :cond_52
    sget-object v16, Ldev/flexy/controlcenter/PanelSpring;->XS:[F

    aget v16, v16, v4

    sget-object v18, Ldev/flexy/controlcenter/PanelSpring;->XS:[F

    aget v17, v18, v17

    sub-float v16, v16, v17

    mul-float v16, v16, p1

    div-float v16, v16, v2

    long-to-float v14, v14

    const/high16 v15, 0x447a0000    # 1000.0f

    div-float/2addr v14, v15

    div-float v16, v16, v14

    .line 241
    add-float v11, v11, v16

    .line 242
    add-int/lit8 v10, v10, 0x1

    .line 243
    invoke-static {v9}, Ljava/lang/Float;->isNaN(F)Z

    move-result v15

    if-nez v15, :cond_84

    .line 244
    sub-float v9, v16, v9

    div-float/2addr v9, v14

    .line 245
    const v14, 0x439c4000    # 312.5f

    invoke-static {v14, v9}, Ljava/lang/Math;->min(FF)F

    move-result v9

    const v14, -0x3c63c000    # -312.5f

    invoke-static {v14, v9}, Ljava/lang/Math;->max(FF)F

    move-result v9

    add-float/2addr v13, v9

    .line 246
    add-int/lit8 v12, v12, 0x1

    .line 248
    :cond_84
    nop

    .line 249
    sget-object v9, Ldev/flexy/controlcenter/PanelSpring;->TS:[J

    aget-wide v14, v9, v4

    move/from16 v9, v16

    .line 235
    :goto_8b
    add-int/lit8 v4, v4, 0x1

    goto :goto_3d

    .line 251
    :cond_8e
    if-lez v10, :cond_93

    int-to-float v3, v10

    div-float/2addr v11, v3

    goto :goto_94

    :cond_93
    move v11, v7

    .line 252
    :goto_94
    if-lez v12, :cond_99

    int-to-float v3, v12

    div-float/2addr v13, v3

    goto :goto_9a

    :cond_99
    move v13, v7

    .line 253
    :goto_9a
    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v3

    sub-float/2addr v1, v3

    const v3, 0x3eb33333    # 0.35f

    mul-float/2addr v1, v3

    .line 257
    mul-float v3, v1, v11

    .line 258
    mul-float/2addr v5, v1

    mul-float/2addr v5, v1

    mul-float/2addr v5, v13

    .line 259
    cmpl-float v1, v3, v7

    if-lez v1, :cond_b2

    .line 260
    neg-float v1, v3

    invoke-static {v1, v5}, Ljava/lang/Math;->max(FF)F

    move-result v1

    goto :goto_b6

    .line 262
    :cond_b2
    invoke-static {v7, v5}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 264
    :goto_b6
    add-float/2addr v3, v0

    add-float/2addr v3, v1

    .line 265
    invoke-static {}, Ldev/flexy/controlcenter/PanelSpring;->current()Landroid/view/View;

    move-result-object v1

    .line 266
    if-eqz v1, :cond_c9

    invoke-virtual {v1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    goto :goto_cb

    :cond_c9
    const/high16 v1, 0x40400000    # 3.0f

    .line 269
    :goto_cb
    const/high16 v4, 0x42dc0000    # 110.0f

    mul-float/2addr v1, v4

    div-float/2addr v1, v2

    const v4, 0x3e99999a    # 0.3f

    invoke-static {v1, v4}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 271
    invoke-static {}, Ldev/flexy/controlcenter/PanelSpring;->velocity()F

    move-result v4

    mul-float v4, v4, p1

    div-float/2addr v4, v2

    .line 272
    invoke-static {v11, v4}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 273
    cmpl-float v0, v0, v1

    if-lez v0, :cond_ee

    .line 274
    const v0, -0x41666666    # -0.3f

    cmpl-float v0, v2, v0

    if-lez v0, :cond_ed

    move v6, v8

    :cond_ed
    return v6

    .line 276
    :cond_ee
    cmpl-float v0, v3, v1

    if-gtz v0, :cond_f9

    const v0, 0x3ecccccd    # 0.4f

    cmpl-float v0, v2, v0

    if-lez v0, :cond_fa

    :cond_f9
    move v6, v8

    :cond_fa
    return v6
.end method

.method static onBegin(JF)V
    .registers 3

    .line 48
    invoke-static {}, Ldev/flexy/controlcenter/PanelSpring;->finishNow()V

    .line 49
    sput-wide p0, Ldev/flexy/controlcenter/PanelSpring;->downTime:J

    .line 50
    sput p2, Ldev/flexy/controlcenter/PanelSpring;->downX:F

    .line 51
    const/4 p0, 0x0

    sput p0, Ldev/flexy/controlcenter/PanelSpring;->samples:I

    .line 52
    return-void
.end method

.method private static record(FJ)V
    .registers 8

    .line 197
    sget v0, Ldev/flexy/controlcenter/PanelSpring;->samples:I

    sget-object v1, Ldev/flexy/controlcenter/PanelSpring;->XS:[F

    array-length v1, v1

    const/4 v2, 0x1

    if-ne v0, v1, :cond_24

    .line 198
    sget-object v0, Ldev/flexy/controlcenter/PanelSpring;->XS:[F

    sget-object v1, Ldev/flexy/controlcenter/PanelSpring;->XS:[F

    sget-object v3, Ldev/flexy/controlcenter/PanelSpring;->XS:[F

    array-length v3, v3

    sub-int/2addr v3, v2

    const/4 v4, 0x0

    invoke-static {v0, v2, v1, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 199
    sget-object v0, Ldev/flexy/controlcenter/PanelSpring;->TS:[J

    sget-object v1, Ldev/flexy/controlcenter/PanelSpring;->TS:[J

    sget-object v3, Ldev/flexy/controlcenter/PanelSpring;->TS:[J

    array-length v3, v3

    sub-int/2addr v3, v2

    invoke-static {v0, v2, v1, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 200
    sget v0, Ldev/flexy/controlcenter/PanelSpring;->samples:I

    sub-int/2addr v0, v2

    sput v0, Ldev/flexy/controlcenter/PanelSpring;->samples:I

    .line 202
    :cond_24
    sget-object v0, Ldev/flexy/controlcenter/PanelSpring;->XS:[F

    sget v1, Ldev/flexy/controlcenter/PanelSpring;->samples:I

    aput p0, v0, v1

    .line 203
    sget-object p0, Ldev/flexy/controlcenter/PanelSpring;->TS:[J

    sget v0, Ldev/flexy/controlcenter/PanelSpring;->samples:I

    aput-wide p1, p0, v0

    .line 204
    sget p0, Ldev/flexy/controlcenter/PanelSpring;->samples:I

    add-int/2addr p0, v2

    sput p0, Ldev/flexy/controlcenter/PanelSpring;->samples:I

    .line 205
    return-void
.end method

.method static release(FFFF)V
    .registers 5

    .line 73
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, p3, v0}, Ldev/flexy/controlcenter/PanelSpring;->release(FFFFZ)V

    .line 74
    return-void
.end method

.method private static release(FFFFZ)V
    .registers 16

    .line 82
    sget v1, Ldev/flexy/controlcenter/PanelSpring;->downX:F

    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-nez v1, :cond_b2

    invoke-static {p0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-nez v1, :cond_b2

    const/4 v1, 0x0

    cmpl-float v2, p3, v1

    if-gtz v2, :cond_15

    goto/16 :goto_b2

    .line 87
    :cond_15
    invoke-static {p2}, Ljava/lang/Float;->isNaN(F)Z

    move-result v2

    if-nez v2, :cond_24

    invoke-static {p2}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v2

    if-eqz v2, :cond_22

    goto :goto_24

    :cond_22
    move v2, p2

    goto :goto_25

    .line 88
    :cond_24
    :goto_24
    move v2, v1

    .line 91
    :goto_25
    :try_start_25
    sget v3, Ldev/flexy/controlcenter/PanelSpring;->downX:F

    sub-float v3, p0, v3

    .line 92
    cmpl-float v4, v3, v1

    if-eqz v4, :cond_2f

    move v4, v3

    goto :goto_30

    :cond_2f
    move v4, v2

    :goto_30
    invoke-static {v4}, Ljava/lang/Math;->signum(F)F

    move-result v4

    .line 93
    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v5, p3}, Ljava/lang/Math;->max(FF)F

    move-result v6

    div-float/2addr v3, v6

    .line 94
    mul-float v6, v2, v4

    .line 96
    nop

    .line 97
    nop

    .line 98
    sget-boolean v7, Ldev/flexy/controlcenter/Motion;->legacy:Z

    const/4 v8, 0x1

    if-eqz v7, :cond_72

    .line 99
    const/high16 v1, 0x3f000000    # 0.5f

    cmpl-float v1, v3, v1

    if-lez v1, :cond_56

    const v1, -0x41333333    # -0.4f

    mul-float/2addr v1, p3

    cmpl-float v1, v6, v1

    if-gtz v1, :cond_68

    :cond_56
    const v1, 0x3f19999a    # 0.6f

    mul-float/2addr v1, p3

    cmpl-float v1, v6, v1

    if-lez v1, :cond_66

    const v1, 0x3c23d70a    # 0.01f

    cmpl-float v1, v3, v1

    if-lez v1, :cond_66

    goto :goto_68

    :cond_66
    const/4 v1, 0x0

    move v8, v1

    :cond_68
    :goto_68
    const v1, 0x3ed70a3d    # 0.42f

    const v3, 0x3f6147ae    # 0.88f

    move v9, v1

    move v7, v2

    move v10, v3

    goto :goto_89

    .line 100
    :cond_72
    const v6, 0x3e99999a    # 0.3f

    if-eqz p4, :cond_7e

    .line 101
    nop

    .line 102
    nop

    .line 103
    nop

    .line 104
    move v7, v1

    move v10, v5

    move v9, v6

    goto :goto_89

    .line 108
    :cond_7e
    invoke-static {v3, v4, p3}, Ldev/flexy/controlcenter/PanelSpring;->navCommit(FFF)Z

    move-result v8

    .line 109
    nop

    .line 110
    const v1, 0x3f59999a    # 0.85f

    move v10, v1

    move v7, v2

    move v9, v6

    .line 112
    :goto_89
    if-eqz v8, :cond_91

    sget v1, Ldev/flexy/controlcenter/PanelSpring;->downX:F

    mul-float/2addr v4, p3

    add-float/2addr v1, v4

    move v8, v1

    goto :goto_94

    :cond_91
    sget v0, Ldev/flexy/controlcenter/PanelSpring;->downX:F

    move v8, v0

    .line 113
    :goto_94
    new-instance v0, Ldev/flexy/controlcenter/PanelSpring;

    move-object v4, v0

    move v5, p0

    move v6, p1

    invoke-direct/range {v4 .. v10}, Ldev/flexy/controlcenter/PanelSpring;-><init>(FFFFFF)V

    sput-object v0, Ldev/flexy/controlcenter/PanelSpring;->running:Ldev/flexy/controlcenter/PanelSpring;

    .line 114
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    sget-object v1, Ldev/flexy/controlcenter/PanelSpring;->running:Ldev/flexy/controlcenter/PanelSpring;

    invoke-virtual {v0, v1}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V
    :try_end_a7
    .catchall {:try_start_25 .. :try_end_a7} :catchall_a8

    .line 118
    goto :goto_b1

    .line 115
    :catchall_a8
    move-exception v0

    .line 116
    const-string v1, "panel spring"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 117
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/PanelSpring;->lift(FF)V

    .line 119
    :goto_b1
    return-void

    .line 84
    :cond_b2
    :goto_b2
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/PanelSpring;->lift(FF)V

    .line 85
    return-void
.end method

.method static releaseProgrammatic(FFFF)V
    .registers 5

    .line 78
    const/4 v0, 0x1

    invoke-static {p0, p1, p2, p3, v0}, Ldev/flexy/controlcenter/PanelSpring;->release(FFFFZ)V

    .line 79
    return-void
.end method

.method static running()Z
    .registers 1

    .line 122
    sget-object v0, Ldev/flexy/controlcenter/PanelSpring;->running:Ldev/flexy/controlcenter/PanelSpring;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method static touch(Landroid/view/MotionEvent;FF)V
    .registers 6

    .line 56
    invoke-virtual {p0}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 57
    const/4 v1, 0x2

    if-ne v0, v1, :cond_17

    .line 58
    invoke-virtual {p0}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    add-float/2addr v0, p1

    invoke-virtual {p0}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Ldev/flexy/controlcenter/PanelSpring;->record(FJ)V

    .line 59
    invoke-static {p0, p1, p2}, Ldev/flexy/controlcenter/PanelSwitch;->touch(Landroid/view/MotionEvent;FF)V

    .line 60
    return-void

    .line 62
    :cond_17
    const/4 v1, 0x1

    if-ne v0, v1, :cond_3f

    sget v0, Ldev/flexy/controlcenter/PanelSpring;->downX:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_3f

    .line 63
    invoke-virtual {p0}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    add-float/2addr v0, p1

    .line 64
    invoke-virtual {p0}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Ldev/flexy/controlcenter/PanelSpring;->record(FJ)V

    .line 65
    invoke-virtual {p0}, Landroid/view/MotionEvent;->getY()F

    move-result p0

    add-float/2addr p0, p2

    invoke-static {}, Ldev/flexy/controlcenter/PanelSpring;->velocity()F

    move-result p1

    invoke-static {}, Ldev/flexy/controlcenter/PanelSpring;->width()F

    move-result p2

    invoke-static {v0, p0, p1, p2}, Ldev/flexy/controlcenter/PanelSpring;->release(FFFF)V

    .line 66
    return-void

    .line 68
    :cond_3f
    invoke-static {p0, p1, p2}, Ldev/flexy/controlcenter/PanelSwitch;->touch(Landroid/view/MotionEvent;FF)V

    .line 69
    return-void
.end method

.method private static velocity()F
    .registers 9

    .line 208
    sget v0, Ldev/flexy/controlcenter/PanelSpring;->samples:I

    const/4 v1, 0x0

    const/4 v2, 0x2

    if-ge v0, v2, :cond_7

    .line 209
    return v1

    .line 211
    :cond_7
    nop

    .line 212
    sget-object v0, Ldev/flexy/controlcenter/PanelSpring;->TS:[J

    sget v3, Ldev/flexy/controlcenter/PanelSpring;->samples:I

    add-int/lit8 v3, v3, -0x1

    aget-wide v3, v0, v3

    const/4 v0, 0x0

    .line 213
    :goto_11
    sget v5, Ldev/flexy/controlcenter/PanelSpring;->samples:I

    sub-int/2addr v5, v2

    if-ge v0, v5, :cond_25

    sget-object v5, Ldev/flexy/controlcenter/PanelSpring;->TS:[J

    aget-wide v5, v5, v0

    sub-long v5, v3, v5

    const-wide/16 v7, 0x64

    cmp-long v5, v5, v7

    if-lez v5, :cond_25

    .line 214
    add-int/lit8 v0, v0, 0x1

    goto :goto_11

    .line 216
    :cond_25
    sget-object v2, Ldev/flexy/controlcenter/PanelSpring;->TS:[J

    aget-wide v5, v2, v0

    sub-long/2addr v3, v5

    .line 217
    const-wide/16 v5, 0x0

    cmp-long v2, v3, v5

    if-gtz v2, :cond_31

    goto :goto_43

    :cond_31
    sget-object v1, Ldev/flexy/controlcenter/PanelSpring;->XS:[F

    sget v2, Ldev/flexy/controlcenter/PanelSpring;->samples:I

    add-int/lit8 v2, v2, -0x1

    aget v1, v1, v2

    sget-object v2, Ldev/flexy/controlcenter/PanelSpring;->XS:[F

    aget v0, v2, v0

    sub-float/2addr v1, v0

    const/high16 v0, 0x447a0000    # 1000.0f

    mul-float/2addr v1, v0

    long-to-float v0, v3

    div-float/2addr v1, v0

    :goto_43
    return v1
.end method

.method static width()F
    .registers 2

    .line 292
    invoke-static {}, Ldev/flexy/controlcenter/PanelSpring;->current()Landroid/view/View;

    move-result-object v0

    .line 293
    if-eqz v0, :cond_b

    invoke-virtual {v0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v0

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    .line 294
    :goto_c
    if-eqz v0, :cond_1a

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v1

    if-lez v1, :cond_1a

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    goto :goto_1c

    :cond_1a
    const/high16 v0, 0x44870000    # 1080.0f

    :goto_1c
    return v0
.end method


# virtual methods
.method public doFrame(J)V
    .registers 11

    .line 140
    sget-object p1, Ldev/flexy/controlcenter/PanelSpring;->running:Ldev/flexy/controlcenter/PanelSpring;

    if-eq p1, p0, :cond_5

    .line 141
    return-void

    .line 144
    :cond_5
    const/4 p1, 0x0

    :try_start_6
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 145
    iget-wide v2, p0, Ldev/flexy/controlcenter/PanelSpring;->last:J

    sub-long v2, v0, v2

    long-to-float p2, v2

    const/high16 v2, 0x447a0000    # 1000.0f

    div-float/2addr p2, v2

    const v2, 0x3a83126f    # 0.001f

    invoke-static {v2, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    const v2, 0x3d4ccccd    # 0.05f

    invoke-static {v2, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    .line 146
    iput-wide v0, p0, Ldev/flexy/controlcenter/PanelSpring;->last:J

    .line 147
    iget v0, p0, Ldev/flexy/controlcenter/PanelSpring;->response:F

    float-to-double v0, v0

    const-wide v2, 0x401921fb54442d18L    # 6.283185307179586

    div-double/2addr v2, v0

    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    double-to-float v0, v0

    .line 148
    iget v1, p0, Ldev/flexy/controlcenter/PanelSpring;->damping:F

    float-to-double v1, v1

    const-wide v3, 0x402921fb54442d18L    # 12.566370614359172

    mul-double/2addr v1, v3

    iget v3, p0, Ldev/flexy/controlcenter/PanelSpring;->response:F

    float-to-double v3, v3

    div-double/2addr v1, v3

    double-to-float v1, v1

    .line 149
    nop

    .line 150
    const/4 v2, 0x4

    int-to-float v3, v2

    div-float/2addr p2, v3

    .line 151
    const/4 v3, 0x0

    move v4, v3

    :goto_46
    if-ge v4, v2, :cond_64

    .line 152
    neg-float v5, v0

    iget v6, p0, Ldev/flexy/controlcenter/PanelSpring;->x:F

    iget v7, p0, Ldev/flexy/controlcenter/PanelSpring;->target:F

    sub-float/2addr v6, v7

    mul-float/2addr v5, v6

    iget v6, p0, Ldev/flexy/controlcenter/PanelSpring;->v:F

    mul-float/2addr v6, v1

    sub-float/2addr v5, v6

    .line 153
    iget v6, p0, Ldev/flexy/controlcenter/PanelSpring;->v:F

    mul-float/2addr v5, p2

    add-float/2addr v6, v5

    iput v6, p0, Ldev/flexy/controlcenter/PanelSpring;->v:F

    .line 154
    iget v5, p0, Ldev/flexy/controlcenter/PanelSpring;->x:F

    iget v6, p0, Ldev/flexy/controlcenter/PanelSpring;->v:F

    mul-float/2addr v6, p2

    add-float/2addr v5, v6

    iput v5, p0, Ldev/flexy/controlcenter/PanelSpring;->x:F

    .line 151
    add-int/lit8 v4, v4, 0x1

    goto :goto_46

    .line 156
    :cond_64
    iget p2, p0, Ldev/flexy/controlcenter/PanelSpring;->x:F

    iget v0, p0, Ldev/flexy/controlcenter/PanelSpring;->target:F

    sub-float/2addr p2, v0

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    const/high16 v0, 0x3f400000    # 0.75f

    cmpg-float p2, p2, v0

    if-gez p2, :cond_7f

    iget p2, p0, Ldev/flexy/controlcenter/PanelSpring;->v:F

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    const/high16 v0, 0x42200000    # 40.0f

    cmpg-float p2, p2, v0

    if-ltz p2, :cond_92

    :cond_7f
    iget p2, p0, Ldev/flexy/controlcenter/PanelSpring;->overshootSign:F

    const/4 v0, 0x0

    cmpl-float p2, p2, v0

    if-eqz p2, :cond_93

    iget p2, p0, Ldev/flexy/controlcenter/PanelSpring;->x:F

    iget v1, p0, Ldev/flexy/controlcenter/PanelSpring;->target:F

    sub-float/2addr p2, v1

    iget v1, p0, Ldev/flexy/controlcenter/PanelSpring;->overshootSign:F

    mul-float/2addr p2, v1

    cmpl-float p2, p2, v0

    if-ltz p2, :cond_93

    :cond_92
    const/4 v3, 0x1

    .line 158
    :cond_93
    if-eqz v3, :cond_99

    .line 159
    iget p2, p0, Ldev/flexy/controlcenter/PanelSpring;->target:F

    iput p2, p0, Ldev/flexy/controlcenter/PanelSpring;->x:F

    .line 161
    :cond_99
    iget p2, p0, Ldev/flexy/controlcenter/PanelSpring;->x:F

    iget v0, p0, Ldev/flexy/controlcenter/PanelSpring;->y:F

    invoke-static {p2, v0}, Ldev/flexy/controlcenter/PanelSpring;->move(FF)V

    .line 162
    if-eqz v3, :cond_ac

    .line 163
    sput-object p1, Ldev/flexy/controlcenter/PanelSpring;->running:Ldev/flexy/controlcenter/PanelSpring;

    .line 164
    iget p2, p0, Ldev/flexy/controlcenter/PanelSpring;->x:F

    iget v0, p0, Ldev/flexy/controlcenter/PanelSpring;->y:F

    invoke-static {p2, v0}, Ldev/flexy/controlcenter/PanelSpring;->lift(FF)V

    .line 165
    return-void

    .line 167
    :cond_ac
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object p2

    invoke-virtual {p2, p0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V
    :try_end_b3
    .catchall {:try_start_6 .. :try_end_b3} :catchall_b4

    .line 172
    goto :goto_c3

    .line 168
    :catchall_b4
    move-exception p2

    .line 169
    sput-object p1, Ldev/flexy/controlcenter/PanelSpring;->running:Ldev/flexy/controlcenter/PanelSpring;

    .line 170
    const-string p1, "panel spring frame"

    invoke-static {p1, p2}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 171
    iget p1, p0, Ldev/flexy/controlcenter/PanelSpring;->target:F

    iget p2, p0, Ldev/flexy/controlcenter/PanelSpring;->y:F

    invoke-static {p1, p2}, Ldev/flexy/controlcenter/PanelSpring;->lift(FF)V

    .line 173
    :goto_c3
    return-void
.end method
