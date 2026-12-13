.class final Ldev/flexy/controlcenter/SysIcons;
.super Ljava/lang/Object;
.source "SysIcons.java"


# static fields
.field private static final INVERT:Landroid/graphics/ColorMatrix;

.field private static final INVERT_FILTER:Landroid/graphics/ColorMatrixColorFilter;

.field private static final LAYER:Landroid/graphics/Paint;

.field private static clock:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private static icons:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private static leafCount:I

.field private static leafNet:[Z

.field private static leafView:[Landroid/view/View;

.field private static leafX:[F

.field private static leafY:[F

.field private static lookedAt:J

.field private static ok:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 20
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/SysIcons;->icons:Ljava/lang/ref/WeakReference;

    .line 21
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/SysIcons;->clock:Ljava/lang/ref/WeakReference;

    .line 24
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/SysIcons;->LAYER:Landroid/graphics/Paint;

    .line 25
    new-instance v0, Landroid/graphics/ColorMatrix;

    const/16 v1, 0x14

    new-array v1, v1, [F

    fill-array-data v1, :array_40

    invoke-direct {v0, v1}, Landroid/graphics/ColorMatrix;-><init>([F)V

    sput-object v0, Ldev/flexy/controlcenter/SysIcons;->INVERT:Landroid/graphics/ColorMatrix;

    .line 28
    new-instance v0, Landroid/graphics/ColorMatrixColorFilter;

    sget-object v1, Ldev/flexy/controlcenter/SysIcons;->INVERT:Landroid/graphics/ColorMatrix;

    invoke-direct {v0, v1}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    sput-object v0, Ldev/flexy/controlcenter/SysIcons;->INVERT_FILTER:Landroid/graphics/ColorMatrixColorFilter;

    .line 108
    const/16 v0, 0x10

    new-array v1, v0, [Landroid/view/View;

    sput-object v1, Ldev/flexy/controlcenter/SysIcons;->leafView:[Landroid/view/View;

    .line 109
    new-array v1, v0, [F

    sput-object v1, Ldev/flexy/controlcenter/SysIcons;->leafX:[F

    .line 110
    new-array v1, v0, [F

    sput-object v1, Ldev/flexy/controlcenter/SysIcons;->leafY:[F

    .line 111
    new-array v0, v0, [Z

    sput-object v0, Ldev/flexy/controlcenter/SysIcons;->leafNet:[Z

    return-void

    :array_40
    .array-data 4
        -0x40800000    # -1.0f
        0x0
        0x0
        0x0
        0x437f0000    # 255.0f
        0x0
        -0x40800000    # -1.0f
        0x0
        0x0
        0x437f0000    # 255.0f
        0x0
        0x0
        -0x40800000    # -1.0f
        0x0
        0x437f0000    # 255.0f
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    return-void
.end method

.method private static byId(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    .registers 4

    .line 253
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v0

    if-lez v0, :cond_19

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_16
    .catchall {:try_start_0 .. :try_end_16} :catchall_1a

    if-eqz v0, :cond_19

    .line 254
    return-object p0

    .line 257
    :cond_19
    goto :goto_1b

    .line 256
    :catchall_1a
    move-exception v0

    .line 258
    :goto_1b
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_36

    .line 259
    check-cast p0, Landroid/view/ViewGroup;

    .line 260
    const/4 v0, 0x0

    :goto_22
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_36

    .line 261
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, p1}, Ldev/flexy/controlcenter/SysIcons;->byId(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 262
    if-eqz v1, :cond_33

    .line 263
    return-object v1

    .line 260
    :cond_33
    add-int/lit8 v0, v0, 0x1

    goto :goto_22

    .line 267
    :cond_36
    const/4 p0, 0x0

    return-object p0
.end method

.method private static cuts(F)[F
    .registers 13

    .line 148
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 149
    const/4 v1, 0x0

    move v2, v1

    :goto_7
    sget v3, Ldev/flexy/controlcenter/SysIcons;->leafCount:I

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-ge v2, v3, :cond_3c

    .line 150
    sget-object v3, Ldev/flexy/controlcenter/SysIcons;->leafX:[F

    aget v3, v3, v2

    sget-object v7, Ldev/flexy/controlcenter/SysIcons;->leafView:[Landroid/view/View;

    aget-object v7, v7, v2

    invoke-virtual {v7}, Landroid/view/View;->getTranslationX()F

    move-result v7

    add-float/2addr v3, v7

    .line 151
    sget-object v7, Ldev/flexy/controlcenter/SysIcons;->leafView:[Landroid/view/View;

    aget-object v7, v7, v2

    invoke-virtual {v7}, Landroid/view/View;->getWidth()I

    move-result v7

    int-to-float v7, v7

    add-float/2addr v7, v3

    sget-object v8, Ldev/flexy/controlcenter/SysIcons;->leafNet:[Z

    aget-boolean v8, v8, v2

    if-eqz v8, :cond_2d

    const/high16 v5, 0x3f800000    # 1.0f

    :cond_2d
    const/4 v8, 0x3

    new-array v8, v8, [F

    aput v3, v8, v1

    aput v7, v8, v6

    aput v5, v8, v4

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 149
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    .line 153
    :cond_3c
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_44

    .line 154
    return-object v3

    .line 156
    :cond_44
    new-instance v2, Ldev/flexy/controlcenter/SysIcons$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Ldev/flexy/controlcenter/SysIcons$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 157
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 158
    move v7, v1

    :goto_52
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v8

    if-ge v7, v8, :cond_ca

    .line 159
    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [F

    .line 160
    aget v9, v8, v4

    cmpl-float v9, v9, v5

    if-nez v9, :cond_65

    .line 161
    goto :goto_c7

    .line 163
    :cond_65
    aget v9, v8, v1

    .line 164
    add-int/lit8 v10, v7, 0x1

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v11

    if-ge v10, v11, :cond_7e

    aget v8, v8, v6

    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, [F

    aget v10, v10, v1

    invoke-static {v8, v10}, Ljava/lang/Math;->max(FF)F

    move-result v8

    goto :goto_80

    :cond_7e
    aget v8, v8, v6

    .line 165
    :goto_80
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_b9

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v10

    sub-int/2addr v10, v6

    invoke-virtual {v2, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Float;

    invoke-virtual {v10}, Ljava/lang/Float;->floatValue()F

    move-result v10

    cmpg-float v10, v9, v10

    if-gtz v10, :cond_b9

    .line 166
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v9

    sub-int/2addr v9, v6

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v10

    sub-int/2addr v10, v6

    invoke-virtual {v2, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Float;

    invoke-virtual {v10}, Ljava/lang/Float;->floatValue()F

    move-result v10

    invoke-static {v8, v10}, Ljava/lang/Math;->max(FF)F

    move-result v8

    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    invoke-virtual {v2, v9, v8}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_c7

    .line 168
    :cond_b9
    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    invoke-virtual {v2, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 169
    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    invoke-virtual {v2, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 158
    :goto_c7
    add-int/lit8 v7, v7, 0x1

    goto :goto_52

    .line 172
    :cond_ca
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d1

    .line 173
    return-object v3

    .line 175
    :cond_d1
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v3, v0, [F

    .line 176
    nop

    :goto_d8
    if-ge v1, v0, :cond_f1

    .line 177
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Float;

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    invoke-static {p0, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    invoke-static {v5, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    aput v4, v3, v1

    .line 176
    add-int/lit8 v1, v1, 0x1

    goto :goto_d8

    .line 179
    :cond_f1
    return-object v3
.end method

.method private static darkIcons()Z
    .registers 5

    .line 221
    sget-object v0, Ldev/flexy/controlcenter/SysIcons;->clock:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 222
    instance-of v1, v0, Landroid/widget/TextView;

    const/4 v2, 0x0

    if-eqz v1, :cond_3b

    .line 223
    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v0

    .line 224
    invoke-static {v0}, Landroid/graphics/Color;->red(I)I

    move-result v1

    int-to-float v1, v1

    const v3, 0x3e991687    # 0.299f

    mul-float/2addr v1, v3

    invoke-static {v0}, Landroid/graphics/Color;->green(I)I

    move-result v3

    int-to-float v3, v3

    const v4, 0x3f1645a2    # 0.587f

    mul-float/2addr v3, v4

    add-float/2addr v1, v3

    invoke-static {v0}, Landroid/graphics/Color;->blue(I)I

    move-result v0

    int-to-float v0, v0

    const v3, 0x3de978d5    # 0.114f

    mul-float/2addr v0, v3

    add-float/2addr v1, v0

    const/high16 v0, 0x437f0000    # 255.0f

    div-float/2addr v1, v0

    .line 225
    const/high16 v0, 0x3f000000    # 0.5f

    cmpg-float v0, v1, v0

    if-gez v0, :cond_3a

    const/4 v2, 0x1

    :cond_3a
    return v2

    .line 227
    :cond_3b
    return v2
.end method

.method static drawRight(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FFF)F
    .registers 20

    .line 38
    move-object v7, p0

    const/4 v8, 0x0

    sput-boolean v8, Ldev/flexy/controlcenter/SysIcons;->ok:Z

    .line 40
    :try_start_4
    sget-object v0, Ldev/flexy/controlcenter/SysIcons;->icons:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 41
    if-eqz v0, :cond_14

    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v1

    if-nez v1, :cond_30

    .line 42
    :cond_14
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 43
    sget-wide v2, Ldev/flexy/controlcenter/SysIcons;->lookedAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x7d0

    cmp-long v2, v2, v4

    if-gez v2, :cond_23

    .line 44
    return p2

    .line 46
    :cond_23
    sput-wide v0, Ldev/flexy/controlcenter/SysIcons;->lookedAt:J

    .line 47
    invoke-static {}, Ldev/flexy/controlcenter/SysIcons;->find()V

    .line 48
    sget-object v0, Ldev/flexy/controlcenter/SysIcons;->icons:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 50
    :cond_30
    if-eqz v0, :cond_11c

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v1

    if-lez v1, :cond_11c

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v1

    if-lez v1, :cond_11c

    instance-of v1, v0, Landroid/view/ViewGroup;

    if-nez v1, :cond_44

    goto/16 :goto_11c

    .line 53
    :cond_44
    move-object v1, v0

    check-cast v1, Landroid/view/ViewGroup;

    .line 54
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v2

    int-to-float v9, v2

    .line 55
    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    int-to-float v0, v0

    .line 56
    sub-float v10, p2, v9

    .line 57
    const/high16 v2, 0x40000000    # 2.0f

    div-float v2, v0, v2

    sub-float v11, p3, v2

    .line 58
    sget-object v2, Ldev/flexy/controlcenter/SysIcons;->LAYER:Landroid/graphics/Paint;

    const/high16 v3, 0x3f800000    # 1.0f

    move/from16 v4, p4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    const/4 v12, 0x0

    invoke-static {v12, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    const/high16 v4, 0x437f0000    # 255.0f

    mul-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 59
    sget-object v2, Ldev/flexy/controlcenter/SysIcons;->LAYER:Landroid/graphics/Paint;

    invoke-static {}, Ldev/flexy/controlcenter/SysIcons;->darkIcons()Z

    move-result v3

    const/4 v13, 0x0

    if-eqz v3, :cond_7e

    sget-object v3, Ldev/flexy/controlcenter/SysIcons;->INVERT_FILTER:Landroid/graphics/ColorMatrixColorFilter;

    goto :goto_7f

    :cond_7e
    move-object v3, v13

    :goto_7f
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 66
    sput v8, Ldev/flexy/controlcenter/SysIcons;->leafCount:I

    .line 67
    invoke-static {v1, v12, v12, v8}, Ldev/flexy/controlcenter/SysIcons;->leaves(Landroid/view/ViewGroup;FFI)V

    .line 68
    invoke-static {v9}, Ldev/flexy/controlcenter/SysIcons;->cuts(F)[F

    move-result-object v14

    .line 69
    nop

    .line 70
    const v1, 0x3dcccccd    # 0.1f

    mul-float/2addr v1, v9

    sub-float v2, v10, v1

    const v3, 0x3e4ccccd    # 0.2f

    mul-float/2addr v3, v0

    sub-float v3, v11, v3

    add-float v4, p2, v1

    const v1, 0x3f99999a    # 1.2f

    mul-float/2addr v0, v1

    add-float v5, v11, v0

    sget-object v6, Ldev/flexy/controlcenter/SysIcons;->LAYER:Landroid/graphics/Paint;

    move-object v1, p0

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->saveLayer(FFFFLandroid/graphics/Paint;)I

    move-result v1
    :try_end_a7
    .catchall {:try_start_4 .. :try_end_a7} :catchall_11d

    .line 72
    move v0, v8

    :goto_a8
    :try_start_a8
    sget v2, Ldev/flexy/controlcenter/SysIcons;->leafCount:I

    if-ge v0, v2, :cond_f6

    .line 73
    sget-object v2, Ldev/flexy/controlcenter/SysIcons;->leafNet:[Z

    aget-boolean v2, v2, v0

    if-eqz v2, :cond_b3

    .line 74
    goto :goto_f3

    .line 76
    :cond_b3
    sget-object v2, Ldev/flexy/controlcenter/SysIcons;->leafView:[Landroid/view/View;

    aget-object v2, v2, v0

    .line 77
    sget-object v3, Ldev/flexy/controlcenter/SysIcons;->leafX:[F

    aget v3, v3, v0

    invoke-virtual {v2}, Landroid/view/View;->getTranslationX()F

    move-result v4

    add-float/2addr v3, v4

    .line 78
    if-nez v14, :cond_c4

    move v4, v12

    goto :goto_c8

    :cond_c4
    invoke-static {v14, v3}, Ldev/flexy/controlcenter/SysIcons;->shiftAt([FF)F

    move-result v4

    .line 79
    :goto_c8
    add-float/2addr v3, v4

    invoke-static {v9, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    .line 80
    invoke-virtual {p0}, Landroid/graphics/Canvas;->save()I

    move-result v5

    .line 81
    sget-object v6, Ldev/flexy/controlcenter/SysIcons;->leafX:[F

    aget v6, v6, v0

    add-float/2addr v6, v10

    add-float/2addr v6, v4

    sget-object v4, Ldev/flexy/controlcenter/SysIcons;->leafY:[F

    aget v4, v4, v0

    add-float/2addr v4, v11

    invoke-virtual {p0, v6, v4}, Landroid/graphics/Canvas;->translate(FF)V

    .line 82
    invoke-virtual {v2}, Landroid/view/View;->getMatrix()Landroid/graphics/Matrix;

    move-result-object v4

    .line 83
    invoke-virtual {v4}, Landroid/graphics/Matrix;->isIdentity()Z

    move-result v6

    if-nez v6, :cond_ec

    .line 84
    invoke-virtual {p0, v4}, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V

    .line 86
    :cond_ec
    invoke-virtual {v2, p0}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    .line 87
    invoke-virtual {p0, v5}, Landroid/graphics/Canvas;->restoreToCount(I)V
    :try_end_f2
    .catchall {:try_start_a8 .. :try_end_f2} :catchall_10b

    move v9, v3

    .line 72
    :goto_f3
    add-int/lit8 v0, v0, 0x1

    goto :goto_a8

    .line 91
    :cond_f6
    :try_start_f6
    invoke-virtual {p0, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 92
    nop

    :goto_fa
    sget v0, Ldev/flexy/controlcenter/SysIcons;->leafCount:I

    if-ge v8, v0, :cond_105

    .line 93
    sget-object v0, Ldev/flexy/controlcenter/SysIcons;->leafView:[Landroid/view/View;

    aput-object v13, v0, v8

    .line 92
    add-int/lit8 v8, v8, 0x1

    goto :goto_fa

    .line 95
    :cond_105
    nop

    .line 96
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/SysIcons;->ok:Z

    .line 97
    add-float/2addr v10, v9

    return v10

    .line 91
    :catchall_10b
    move-exception v0

    invoke-virtual {p0, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 92
    nop

    :goto_110
    sget v1, Ldev/flexy/controlcenter/SysIcons;->leafCount:I

    if-ge v8, v1, :cond_11b

    .line 93
    sget-object v1, Ldev/flexy/controlcenter/SysIcons;->leafView:[Landroid/view/View;

    aput-object v13, v1, v8

    .line 92
    add-int/lit8 v8, v8, 0x1

    goto :goto_110

    .line 95
    :cond_11b
    throw v0
    :try_end_11c
    .catchall {:try_start_f6 .. :try_end_11c} :catchall_11d

    .line 51
    :cond_11c
    :goto_11c
    return p2

    .line 98
    :catchall_11d
    move-exception v0

    .line 99
    const-string v1, "sys icons"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 100
    return p2
.end method

.method private static find()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 231
    const-string v0, "android.view.WindowManagerGlobal"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 232
    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    const-string v3, "getInstance"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const/4 v3, 0x0

    new-array v4, v1, [Ljava/lang/Object;

    invoke-virtual {v2, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 233
    const-string v3, "mRoots"

    invoke-virtual {v0, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 234
    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 235
    invoke-virtual {v0, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 236
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2a
    :goto_2a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 237
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "getView"

    new-array v5, v1, [Ljava/lang/Class;

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v4, v1, [Ljava/lang/Object;

    invoke-virtual {v3, v2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    .line 238
    if-eqz v2, :cond_2a

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "StatusBarWindowView"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_5b

    .line 239
    goto :goto_2a

    .line 241
    :cond_5b
    const-string v3, "system_icons"

    invoke-static {v2, v3}, Ldev/flexy/controlcenter/SysIcons;->byId(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    .line 242
    if-eqz v3, :cond_7d

    .line 243
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/SysIcons;->icons:Ljava/lang/ref/WeakReference;

    .line 244
    new-instance v0, Ljava/lang/ref/WeakReference;

    const-string v1, "clock"

    invoke-static {v2, v1}, Ldev/flexy/controlcenter/SysIcons;->byId(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/SysIcons;->clock:Ljava/lang/ref/WeakReference;

    .line 245
    const-string v0, "sys icons: the status bar\'s system_icons drawn in the panels\' status rows"

    invoke-static {v0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    .line 246
    return-void

    .line 248
    :cond_7d
    goto :goto_2a

    .line 249
    :cond_7e
    return-void
.end method

.method private static isIcon(Landroid/view/View;)Z
    .registers 2

    .line 184
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 185
    const-string v0, "icon"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1e

    const-string v0, "container"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_26

    :cond_1e
    const-string v0, "battery"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_28

    :cond_26
    const/4 p0, 0x1

    goto :goto_29

    :cond_28
    const/4 p0, 0x0

    :goto_29
    return p0
.end method

.method private static isNetwork(Landroid/view/View;)Z
    .registers 6

    .line 189
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 190
    const-string v1, "container"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_18

    .line 191
    return v2

    .line 193
    :cond_18
    const-string v1, "wifi"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    const/4 v4, 0x1

    if-nez v3, :cond_3e

    const-string v3, "mobile"

    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2a

    goto :goto_3e

    .line 196
    :cond_2a
    invoke-static {p0}, Ldev/flexy/controlcenter/SysIcons;->slot(Landroid/view/View;)Ljava/lang/String;

    move-result-object p0

    .line 197
    if-eqz p0, :cond_3d

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3c

    invoke-virtual {p0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_3d

    :cond_3c
    move v2, v4

    :cond_3d
    return v2

    .line 194
    :cond_3e
    :goto_3e
    return v4
.end method

.method static synthetic lambda$cuts$0([F[F)I
    .registers 3

    .line 156
    const/4 v0, 0x0

    aget p0, p0, v0

    aget p1, p1, v0

    invoke-static {p0, p1}, Ljava/lang/Float;->compare(FF)I

    move-result p0

    return p0
.end method

.method private static leaves(Landroid/view/ViewGroup;FFI)V
    .registers 11

    .line 116
    const/4 v0, 0x0

    :goto_1
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_9b

    .line 117
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 118
    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-nez v2, :cond_97

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v2

    if-gtz v2, :cond_19

    .line 119
    goto/16 :goto_97

    .line 121
    :cond_19
    invoke-virtual {v1}, Landroid/view/View;->getLeft()I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v2, p1

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getScrollX()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v2, v3

    .line 122
    invoke-virtual {v1}, Landroid/view/View;->getTop()I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v3, p2

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getScrollY()I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v3, v4

    .line 123
    invoke-static {v1}, Ldev/flexy/controlcenter/SysIcons;->isNetwork(Landroid/view/View;)Z

    move-result v4

    .line 124
    if-nez v4, :cond_4c

    const/4 v5, 0x3

    if-ge p3, v5, :cond_4c

    instance-of v5, v1, Landroid/view/ViewGroup;

    if-eqz v5, :cond_4c

    invoke-static {v1}, Ldev/flexy/controlcenter/SysIcons;->isIcon(Landroid/view/View;)Z

    move-result v5

    if-nez v5, :cond_4c

    .line 125
    check-cast v1, Landroid/view/ViewGroup;

    add-int/lit8 v4, p3, 0x1

    invoke-static {v1, v2, v3, v4}, Ldev/flexy/controlcenter/SysIcons;->leaves(Landroid/view/ViewGroup;FFI)V

    .line 126
    goto :goto_97

    .line 128
    :cond_4c
    sget v5, Ldev/flexy/controlcenter/SysIcons;->leafCount:I

    sget-object v6, Ldev/flexy/controlcenter/SysIcons;->leafView:[Landroid/view/View;

    array-length v6, v6

    if-ne v5, v6, :cond_79

    .line 129
    sget v5, Ldev/flexy/controlcenter/SysIcons;->leafCount:I

    mul-int/lit8 v5, v5, 0x2

    .line 130
    sget-object v6, Ldev/flexy/controlcenter/SysIcons;->leafView:[Landroid/view/View;

    invoke-static {v6, v5}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [Landroid/view/View;

    sput-object v6, Ldev/flexy/controlcenter/SysIcons;->leafView:[Landroid/view/View;

    .line 131
    sget-object v6, Ldev/flexy/controlcenter/SysIcons;->leafX:[F

    invoke-static {v6, v5}, Ljava/util/Arrays;->copyOf([FI)[F

    move-result-object v6

    sput-object v6, Ldev/flexy/controlcenter/SysIcons;->leafX:[F

    .line 132
    sget-object v6, Ldev/flexy/controlcenter/SysIcons;->leafY:[F

    invoke-static {v6, v5}, Ljava/util/Arrays;->copyOf([FI)[F

    move-result-object v6

    sput-object v6, Ldev/flexy/controlcenter/SysIcons;->leafY:[F

    .line 133
    sget-object v6, Ldev/flexy/controlcenter/SysIcons;->leafNet:[Z

    invoke-static {v6, v5}, Ljava/util/Arrays;->copyOf([ZI)[Z

    move-result-object v5

    sput-object v5, Ldev/flexy/controlcenter/SysIcons;->leafNet:[Z

    .line 135
    :cond_79
    sget-object v5, Ldev/flexy/controlcenter/SysIcons;->leafView:[Landroid/view/View;

    sget v6, Ldev/flexy/controlcenter/SysIcons;->leafCount:I

    aput-object v1, v5, v6

    .line 136
    sget-object v1, Ldev/flexy/controlcenter/SysIcons;->leafX:[F

    sget v5, Ldev/flexy/controlcenter/SysIcons;->leafCount:I

    aput v2, v1, v5

    .line 137
    sget-object v1, Ldev/flexy/controlcenter/SysIcons;->leafY:[F

    sget v2, Ldev/flexy/controlcenter/SysIcons;->leafCount:I

    aput v3, v1, v2

    .line 138
    sget-object v1, Ldev/flexy/controlcenter/SysIcons;->leafNet:[Z

    sget v2, Ldev/flexy/controlcenter/SysIcons;->leafCount:I

    aput-boolean v4, v1, v2

    .line 139
    sget v1, Ldev/flexy/controlcenter/SysIcons;->leafCount:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Ldev/flexy/controlcenter/SysIcons;->leafCount:I

    .line 116
    :cond_97
    :goto_97
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_1

    .line 141
    :cond_9b
    return-void
.end method

.method static ok()Z
    .registers 1

    .line 33
    sget-boolean v0, Ldev/flexy/controlcenter/SysIcons;->ok:Z

    return v0
.end method

.method private static shiftAt([FF)F
    .registers 6

    .line 211
    nop

    .line 212
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_3
    add-int/lit8 v2, v1, 0x1

    array-length v3, p0

    if-ge v2, v3, :cond_17

    .line 213
    aget v3, p0, v1

    cmpl-float v3, v3, p1

    if-ltz v3, :cond_14

    .line 214
    aget v2, p0, v2

    aget v3, p0, v1

    sub-float/2addr v2, v3

    add-float/2addr v0, v2

    .line 212
    :cond_14
    add-int/lit8 v1, v1, 0x2

    goto :goto_3

    .line 217
    :cond_17
    return v0
.end method

.method private static slot(Landroid/view/View;)Ljava/lang/String;
    .registers 6

    .line 202
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getSlot"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 203
    instance-of v1, p0, Ljava/lang/String;

    if-eqz v1, :cond_1b

    check-cast p0, Ljava/lang/String;
    :try_end_1a
    .catchall {:try_start_1 .. :try_end_1a} :catchall_1c

    move-object v0, p0

    :cond_1b
    return-object v0

    .line 204
    :catchall_1c
    move-exception p0

    .line 205
    return-object v0
.end method
