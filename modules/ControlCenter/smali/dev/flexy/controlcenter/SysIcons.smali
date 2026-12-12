.class final Ldev/flexy/controlcenter/SysIcons;
.super Ljava/lang/Object;
.source "SysIcons.java"


# static fields
.field private static final INVERT:Landroid/graphics/ColorMatrix;

.field private static final INVERT_FILTER:Landroid/graphics/ColorMatrixColorFilter;

.field private static final LAYER:Landroid/graphics/Paint;

.field private static final NET:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/view/View;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static clock:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private static cut:[F

.field private static cutFor:Landroid/view/View;

.field private static cutKept:F

.field private static cutSig:I

.field private static icons:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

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

    fill-array-data v1, :array_36

    invoke-direct {v0, v1}, Landroid/graphics/ColorMatrix;-><init>([F)V

    sput-object v0, Ldev/flexy/controlcenter/SysIcons;->INVERT:Landroid/graphics/ColorMatrix;

    .line 28
    new-instance v0, Landroid/graphics/ColorMatrixColorFilter;

    sget-object v1, Ldev/flexy/controlcenter/SysIcons;->INVERT:Landroid/graphics/ColorMatrix;

    invoke-direct {v0, v1}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    sput-object v0, Ldev/flexy/controlcenter/SysIcons;->INVERT_FILTER:Landroid/graphics/ColorMatrixColorFilter;

    .line 33
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/SysIcons;->NET:Ljava/util/WeakHashMap;

    return-void

    nop

    :array_36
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

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    return-void
.end method

.method private static byId(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    .registers 4

    .line 281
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

    .line 282
    return-object p0

    .line 285
    :cond_19
    goto :goto_1b

    .line 284
    :catchall_1a
    move-exception v0

    .line 286
    :goto_1b
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_36

    .line 287
    check-cast p0, Landroid/view/ViewGroup;

    .line 288
    const/4 v0, 0x0

    :goto_22
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_36

    .line 289
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, p1}, Ldev/flexy/controlcenter/SysIcons;->byId(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 290
    if-eqz v1, :cond_33

    .line 291
    return-object v1

    .line 288
    :cond_33
    add-int/lit8 v0, v0, 0x1

    goto :goto_22

    .line 295
    :cond_36
    const/4 p0, 0x0

    return-object p0
.end method

.method private static collect(Landroid/view/ViewGroup;FILjava/util/List;)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/ViewGroup;",
            "FI",
            "Ljava/util/List<",
            "[F>;)V"
        }
    .end annotation

    .line 168
    const/4 v0, 0x0

    move v1, v0

    :goto_2
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_68

    .line 169
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 170
    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v3

    if-nez v3, :cond_65

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v3

    if-lez v3, :cond_65

    invoke-virtual {v2}, Landroid/view/View;->getAlpha()F

    move-result v3

    const/4 v4, 0x0

    cmpg-float v3, v3, v4

    if-gtz v3, :cond_22

    .line 171
    goto :goto_65

    .line 173
    :cond_22
    invoke-virtual {v2}, Landroid/view/View;->getLeft()I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v3, p1

    invoke-virtual {v2}, Landroid/view/View;->getTranslationX()F

    move-result v5

    add-float/2addr v3, v5

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getScrollX()I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v3, v5

    .line 174
    invoke-static {v2}, Ldev/flexy/controlcenter/SysIcons;->isNetwork(Landroid/view/View;)Z

    move-result v5

    .line 175
    const/4 v6, 0x3

    if-nez v5, :cond_4e

    if-ge p2, v6, :cond_4e

    instance-of v7, v2, Landroid/view/ViewGroup;

    if-eqz v7, :cond_4e

    invoke-static {v2}, Ldev/flexy/controlcenter/SysIcons;->isIcon(Landroid/view/View;)Z

    move-result v7

    if-nez v7, :cond_4e

    .line 176
    check-cast v2, Landroid/view/ViewGroup;

    add-int/lit8 v4, p2, 0x1

    invoke-static {v2, v3, v4, p3}, Ldev/flexy/controlcenter/SysIcons;->collect(Landroid/view/ViewGroup;FILjava/util/List;)V

    goto :goto_65

    .line 178
    :cond_4e
    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v2, v3

    if-eqz v5, :cond_58

    const/high16 v4, 0x3f800000    # 1.0f

    :cond_58
    new-array v5, v6, [F

    aput v3, v5, v0

    const/4 v3, 0x1

    aput v2, v5, v3

    const/4 v2, 0x2

    aput v4, v5, v2

    invoke-interface {p3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 168
    :cond_65
    :goto_65
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 181
    :cond_68
    return-void
.end method

.method private static darkIcons()Z
    .registers 5

    .line 249
    sget-object v0, Ldev/flexy/controlcenter/SysIcons;->clock:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 250
    instance-of v1, v0, Landroid/widget/TextView;

    const/4 v2, 0x0

    if-eqz v1, :cond_3b

    .line 251
    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v0

    .line 252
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

    .line 253
    const/high16 v0, 0x3f000000    # 0.5f

    cmpg-float v0, v1, v0

    if-gez v0, :cond_3a

    const/4 v2, 0x1

    :cond_3a
    return v2

    .line 255
    :cond_3b
    return v2
.end method

.method static drawRight(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FFF)F
    .registers 24

    .line 49
    move-object/from16 v0, p0

    const/4 v1, 0x0

    sput-boolean v1, Ldev/flexy/controlcenter/SysIcons;->ok:Z

    .line 51
    :try_start_5
    sget-object v2, Ldev/flexy/controlcenter/SysIcons;->icons:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    .line 52
    if-eqz v2, :cond_18

    invoke-virtual {v2}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v3

    if-nez v3, :cond_16

    goto :goto_18

    :cond_16
    move-object v7, v2

    goto :goto_35

    .line 53
    :cond_18
    :goto_18
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 54
    sget-wide v4, Ldev/flexy/controlcenter/SysIcons;->lookedAt:J

    sub-long v4, v2, v4

    const-wide/16 v6, 0x7d0

    cmp-long v4, v4, v6

    if-gez v4, :cond_27

    .line 55
    return p2

    .line 57
    :cond_27
    sput-wide v2, Ldev/flexy/controlcenter/SysIcons;->lookedAt:J

    .line 58
    invoke-static {}, Ldev/flexy/controlcenter/SysIcons;->find()V

    .line 59
    sget-object v2, Ldev/flexy/controlcenter/SysIcons;->icons:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    move-object v7, v2

    .line 61
    :goto_35
    if-eqz v7, :cond_180

    invoke-virtual {v7}, Landroid/view/View;->getWidth()I

    move-result v2

    if-lez v2, :cond_180

    invoke-virtual {v7}, Landroid/view/View;->getHeight()I

    move-result v2

    if-lez v2, :cond_180

    instance-of v2, v7, Landroid/view/ViewGroup;

    if-nez v2, :cond_49

    goto/16 :goto_180

    .line 64
    :cond_49
    move-object v2, v7

    check-cast v2, Landroid/view/ViewGroup;

    .line 65
    invoke-virtual {v7}, Landroid/view/View;->getWidth()I

    move-result v3

    int-to-float v3, v3

    .line 66
    move v8, v3

    move v3, v1

    :goto_53
    invoke-virtual {v2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v4

    if-ge v3, v4, :cond_7b

    .line 67
    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    .line 68
    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    move-result v5

    if-nez v5, :cond_78

    invoke-virtual {v4}, Landroid/view/View;->getWidth()I

    move-result v5

    if-lez v5, :cond_78

    .line 69
    invoke-virtual {v4}, Landroid/view/View;->getLeft()I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v4}, Landroid/view/View;->getTranslationX()F

    move-result v4

    add-float/2addr v5, v4

    invoke-static {v8, v5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    move v8, v4

    .line 66
    :cond_78
    add-int/lit8 v3, v3, 0x1

    goto :goto_53

    .line 72
    :cond_7b
    invoke-virtual {v7}, Landroid/view/View;->getWidth()I

    move-result v3

    int-to-float v9, v3

    .line 73
    invoke-virtual {v7}, Landroid/view/View;->getHeight()I

    move-result v3

    int-to-float v10, v3

    .line 74
    sub-float v11, p2, v9

    .line 75
    const/high16 v3, 0x40000000    # 2.0f

    div-float v3, v10, v3

    sub-float v12, p3, v3

    .line 76
    sget-object v3, Ldev/flexy/controlcenter/SysIcons;->LAYER:Landroid/graphics/Paint;

    const/high16 v4, 0x3f800000    # 1.0f

    move/from16 v5, p4

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    const/4 v13, 0x0

    invoke-static {v13, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    const/high16 v5, 0x437f0000    # 255.0f

    mul-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 77
    sget-object v3, Ldev/flexy/controlcenter/SysIcons;->LAYER:Landroid/graphics/Paint;

    invoke-static {}, Ldev/flexy/controlcenter/SysIcons;->darkIcons()Z

    move-result v4

    if-eqz v4, :cond_b1

    sget-object v4, Ldev/flexy/controlcenter/SysIcons;->INVERT_FILTER:Landroid/graphics/ColorMatrixColorFilter;

    goto :goto_b2

    :cond_b1
    const/4 v4, 0x0

    :goto_b2
    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 78
    invoke-static {v2, v1}, Ldev/flexy/controlcenter/SysIcons;->sig(Landroid/view/ViewGroup;I)I

    move-result v3

    mul-int/lit8 v3, v3, 0x1f

    invoke-static {v9}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v4

    add-int/2addr v3, v4

    .line 79
    sget-object v4, Ldev/flexy/controlcenter/SysIcons;->cutFor:Landroid/view/View;

    const/4 v14, 0x2

    if-ne v7, v4, :cond_c9

    sget v4, Ldev/flexy/controlcenter/SysIcons;->cutSig:I

    if-eq v3, v4, :cond_10b

    .line 80
    :cond_c9
    invoke-static {v2, v9}, Ldev/flexy/controlcenter/SysIcons;->network(Landroid/view/ViewGroup;F)[F

    move-result-object v4

    sput-object v4, Ldev/flexy/controlcenter/SysIcons;->cut:[F

    .line 81
    sput v9, Ldev/flexy/controlcenter/SysIcons;->cutKept:F

    .line 82
    sget-object v4, Ldev/flexy/controlcenter/SysIcons;->cut:[F

    if-eqz v4, :cond_107

    .line 83
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 84
    invoke-static {v2, v13, v1, v4}, Ldev/flexy/controlcenter/SysIcons;->collect(Landroid/view/ViewGroup;FILjava/util/List;)V

    .line 85
    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_e1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_107

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [F

    .line 86
    aget v5, v4, v14

    cmpl-float v5, v5, v13

    if-nez v5, :cond_106

    .line 87
    sget v5, Ldev/flexy/controlcenter/SysIcons;->cutKept:F

    aget v6, v4, v1

    sget-object v15, Ldev/flexy/controlcenter/SysIcons;->cut:[F

    aget v4, v4, v1

    invoke-static {v15, v4}, Ldev/flexy/controlcenter/SysIcons;->shiftAt([FF)F

    move-result v4

    add-float/2addr v6, v4

    invoke-static {v5, v6}, Ljava/lang/Math;->min(FF)F

    move-result v4

    sput v4, Ldev/flexy/controlcenter/SysIcons;->cutKept:F

    .line 89
    :cond_106
    goto :goto_e1

    .line 91
    :cond_107
    sput-object v7, Ldev/flexy/controlcenter/SysIcons;->cutFor:Landroid/view/View;

    .line 92
    sput v3, Ldev/flexy/controlcenter/SysIcons;->cutSig:I

    .line 94
    :cond_10b
    sget-object v15, Ldev/flexy/controlcenter/SysIcons;->cut:[F

    .line 95
    const v16, 0x3dcccccd    # 0.1f

    mul-float v1, v9, v16

    sub-float v2, v11, v1

    const v17, 0x3e4ccccd    # 0.2f

    mul-float v3, v10, v17

    sub-float v3, v12, v3

    add-float v4, p2, v1

    const v1, 0x3f99999a    # 1.2f

    mul-float v6, v10, v1

    add-float v5, v12, v6

    sget-object v18, Ldev/flexy/controlcenter/SysIcons;->LAYER:Landroid/graphics/Paint;

    move-object/from16 v1, p0

    move v13, v6

    move-object/from16 v6, v18

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->saveLayer(FFFFLandroid/graphics/Paint;)I

    move-result v1

    .line 96
    if-nez v15, :cond_138

    .line 97
    invoke-virtual {v0, v11, v12}, Landroid/graphics/Canvas;->translate(FF)V

    .line 98
    invoke-virtual {v7, v0}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    goto :goto_178

    .line 102
    :cond_138
    nop

    .line 103
    const v2, 0x3f8ccccd    # 1.1f

    mul-float/2addr v2, v9

    .line 104
    array-length v3, v15

    sub-int/2addr v3, v14

    const/4 v4, 0x0

    :goto_140
    const/4 v5, -0x2

    if-lt v3, v5, :cond_176

    .line 105
    if-ltz v3, :cond_14a

    add-int/lit8 v5, v3, 0x1

    aget v5, v15, v5

    goto :goto_14d

    :cond_14a
    neg-float v5, v9

    mul-float v5, v5, v16

    .line 106
    :goto_14d
    cmpl-float v6, v2, v5

    if-lez v6, :cond_166

    .line 107
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Canvas;->save()I

    move-result v6

    .line 108
    add-float v8, v11, v4

    invoke-virtual {v0, v8, v12}, Landroid/graphics/Canvas;->translate(FF)V

    .line 109
    neg-float v8, v10

    mul-float v8, v8, v17

    invoke-virtual {v0, v5, v8, v2, v13}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 110
    invoke-virtual {v7, v0}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    .line 111
    invoke-virtual {v0, v6}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 113
    :cond_166
    if-gez v3, :cond_169

    .line 114
    goto :goto_176

    .line 116
    :cond_169
    add-int/lit8 v2, v3, 0x1

    aget v2, v15, v2

    aget v5, v15, v3

    sub-float/2addr v2, v5

    add-float/2addr v4, v2

    .line 117
    aget v2, v15, v3

    .line 104
    add-int/lit8 v3, v3, -0x2

    goto :goto_140

    .line 119
    :cond_176
    :goto_176
    sget v8, Ldev/flexy/controlcenter/SysIcons;->cutKept:F

    .line 121
    :goto_178
    invoke-virtual {v0, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 122
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/SysIcons;->ok:Z
    :try_end_17e
    .catchall {:try_start_5 .. :try_end_17e} :catchall_181

    .line 123
    add-float/2addr v11, v8

    return v11

    .line 62
    :cond_180
    :goto_180
    return p2

    .line 124
    :catchall_181
    move-exception v0

    .line 125
    const-string v1, "sys icons"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 126
    return p2
.end method

.method private static find()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 259
    const-string v0, "android.view.WindowManagerGlobal"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 260
    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    const-string v3, "getInstance"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const/4 v3, 0x0

    new-array v4, v1, [Ljava/lang/Object;

    invoke-virtual {v2, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 261
    const-string v3, "mRoots"

    invoke-virtual {v0, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 262
    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 263
    invoke-virtual {v0, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 264
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2a
    :goto_2a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 265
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

    .line 266
    if-eqz v2, :cond_2a

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "StatusBarWindowView"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_5b

    .line 267
    goto :goto_2a

    .line 269
    :cond_5b
    const-string v3, "system_icons"

    invoke-static {v2, v3}, Ldev/flexy/controlcenter/SysIcons;->byId(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    .line 270
    if-eqz v3, :cond_7d

    .line 271
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/SysIcons;->icons:Ljava/lang/ref/WeakReference;

    .line 272
    new-instance v0, Ljava/lang/ref/WeakReference;

    const-string v1, "clock"

    invoke-static {v2, v1}, Ldev/flexy/controlcenter/SysIcons;->byId(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/SysIcons;->clock:Ljava/lang/ref/WeakReference;

    .line 273
    const-string v0, "sys icons: the status bar\'s system_icons drawn in the panels\' status rows"

    invoke-static {v0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    .line 274
    return-void

    .line 276
    :cond_7d
    goto :goto_2a

    .line 277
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
    .registers 4

    .line 207
    sget-object v0, Ldev/flexy/controlcenter/SysIcons;->NET:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    .line 208
    if-eqz v0, :cond_f

    .line 209
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0

    .line 211
    :cond_f
    invoke-static {p0}, Ldev/flexy/controlcenter/SysIcons;->isNetworkSlow(Landroid/view/View;)Z

    move-result v0

    .line 212
    sget-object v1, Ldev/flexy/controlcenter/SysIcons;->NET:Ljava/util/WeakHashMap;

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v1, p0, v2}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 213
    return v0
.end method

.method private static isNetworkSlow(Landroid/view/View;)Z
    .registers 6

    .line 217
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 218
    const-string v1, "container"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_18

    .line 219
    return v2

    .line 221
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

    .line 224
    :cond_2a
    invoke-static {p0}, Ldev/flexy/controlcenter/SysIcons;->slot(Landroid/view/View;)Ljava/lang/String;

    move-result-object p0

    .line 225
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

    .line 222
    :cond_3e
    :goto_3e
    return v4
.end method

.method static synthetic lambda$network$0([F[F)I
    .registers 3

    .line 140
    const/4 v0, 0x0

    aget p0, p0, v0

    aget p1, p1, v0

    invoke-static {p0, p1}, Ljava/lang/Float;->compare(FF)I

    move-result p0

    return p0
.end method

.method private static network(Landroid/view/ViewGroup;F)[F
    .registers 12

    .line 135
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 136
    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {p0, v1, v2, v0}, Ldev/flexy/controlcenter/SysIcons;->collect(Landroid/view/ViewGroup;FILjava/util/List;)V

    .line 137
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p0

    const/4 v3, 0x0

    if-eqz p0, :cond_12

    .line 138
    return-object v3

    .line 140
    :cond_12
    new-instance p0, Ldev/flexy/controlcenter/SysIcons$$ExternalSyntheticLambda0;

    invoke-direct {p0}, Ldev/flexy/controlcenter/SysIcons$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 141
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 142
    move v4, v2

    :goto_20
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v4, v5, :cond_9a

    .line 143
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [F

    .line 144
    const/4 v6, 0x2

    aget v6, v5, v6

    cmpl-float v6, v6, v1

    if-nez v6, :cond_34

    .line 145
    goto :goto_97

    .line 147
    :cond_34
    aget v6, v5, v2

    .line 148
    add-int/lit8 v7, v4, 0x1

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/4 v9, 0x1

    if-ge v7, v8, :cond_4e

    aget v5, v5, v9

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [F

    aget v7, v7, v2

    invoke-static {v5, v7}, Ljava/lang/Math;->max(FF)F

    move-result v5

    goto :goto_50

    :cond_4e
    aget v5, v5, v9

    .line 149
    :goto_50
    invoke-virtual {p0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_89

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v7

    sub-int/2addr v7, v9

    invoke-virtual {p0, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Float;

    invoke-virtual {v7}, Ljava/lang/Float;->floatValue()F

    move-result v7

    cmpg-float v7, v6, v7

    if-gtz v7, :cond_89

    .line 150
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v6

    sub-int/2addr v6, v9

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v7

    sub-int/2addr v7, v9

    invoke-virtual {p0, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Float;

    invoke-virtual {v7}, Ljava/lang/Float;->floatValue()F

    move-result v7

    invoke-static {v5, v7}, Ljava/lang/Math;->max(FF)F

    move-result v5

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    invoke-virtual {p0, v6, v5}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_97

    .line 152
    :cond_89
    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    invoke-virtual {p0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 153
    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    invoke-virtual {p0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 142
    :goto_97
    add-int/lit8 v4, v4, 0x1

    goto :goto_20

    .line 156
    :cond_9a
    invoke-virtual {p0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_a1

    .line 157
    return-object v3

    .line 159
    :cond_a1
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v3, v0, [F

    .line 160
    nop

    :goto_a8
    if-ge v2, v0, :cond_c1

    .line 161
    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Float;

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    invoke-static {p1, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    invoke-static {v1, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    aput v4, v3, v2

    .line 160
    add-int/lit8 v2, v2, 0x1

    goto :goto_a8

    .line 163
    :cond_c1
    return-object v3
.end method

.method static ok()Z
    .registers 1

    .line 44
    sget-boolean v0, Ldev/flexy/controlcenter/SysIcons;->ok:Z

    return v0
.end method

.method private static shiftAt([FF)F
    .registers 6

    .line 239
    nop

    .line 240
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_3
    add-int/lit8 v2, v1, 0x1

    array-length v3, p0

    if-ge v2, v3, :cond_17

    .line 241
    aget v3, p0, v1

    cmpl-float v3, v3, p1

    if-ltz v3, :cond_14

    .line 242
    aget v2, p0, v2

    aget v3, p0, v1

    sub-float/2addr v2, v3

    add-float/2addr v0, v2

    .line 240
    :cond_14
    add-int/lit8 v1, v1, 0x2

    goto :goto_3

    .line 245
    :cond_17
    return v0
.end method

.method private static sig(Landroid/view/ViewGroup;I)I
    .registers 8

    .line 190
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    .line 191
    const/4 v1, 0x0

    move v2, v1

    :goto_6
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v2, v3, :cond_5b

    .line 192
    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 193
    mul-int/lit8 v0, v0, 0x1f

    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v4

    add-int/2addr v0, v4

    .line 194
    mul-int/lit8 v0, v0, 0x1f

    invoke-virtual {v3}, Landroid/view/View;->getLeft()I

    move-result v4

    add-int/2addr v0, v4

    .line 195
    mul-int/lit8 v0, v0, 0x1f

    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v4

    add-int/2addr v0, v4

    .line 196
    mul-int/lit8 v0, v0, 0x1f

    invoke-virtual {v3}, Landroid/view/View;->getTranslationX()F

    move-result v4

    invoke-static {v4}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v4

    add-int/2addr v0, v4

    .line 197
    mul-int/lit8 v0, v0, 0x1f

    invoke-virtual {v3}, Landroid/view/View;->getAlpha()F

    move-result v4

    const/4 v5, 0x0

    cmpl-float v4, v4, v5

    if-lez v4, :cond_3d

    const/4 v4, 0x1

    goto :goto_3e

    :cond_3d
    move v4, v1

    :goto_3e
    add-int/2addr v0, v4

    .line 198
    mul-int/lit8 v0, v0, 0x1f

    invoke-static {v3}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v4

    add-int/2addr v0, v4

    .line 199
    const/4 v4, 0x3

    if-ge p1, v4, :cond_58

    instance-of v4, v3, Landroid/view/ViewGroup;

    if-eqz v4, :cond_58

    .line 200
    mul-int/lit8 v0, v0, 0x1f

    check-cast v3, Landroid/view/ViewGroup;

    add-int/lit8 v4, p1, 0x1

    invoke-static {v3, v4}, Ldev/flexy/controlcenter/SysIcons;->sig(Landroid/view/ViewGroup;I)I

    move-result v3

    add-int/2addr v0, v3

    .line 191
    :cond_58
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    .line 203
    :cond_5b
    mul-int/lit8 v0, v0, 0x1f

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getScrollX()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method private static slot(Landroid/view/View;)Ljava/lang/String;
    .registers 6

    .line 230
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

    .line 231
    instance-of v1, p0, Ljava/lang/String;

    if-eqz v1, :cond_1b

    check-cast p0, Ljava/lang/String;
    :try_end_1a
    .catchall {:try_start_1 .. :try_end_1a} :catchall_1c

    move-object v0, p0

    :cond_1b
    return-object v0

    .line 232
    :catchall_1c
    move-exception p0

    .line 233
    return-object v0
.end method
