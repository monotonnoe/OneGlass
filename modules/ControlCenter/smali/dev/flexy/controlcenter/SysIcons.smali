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

    fill-array-data v1, :array_2e

    invoke-direct {v0, v1}, Landroid/graphics/ColorMatrix;-><init>([F)V

    sput-object v0, Ldev/flexy/controlcenter/SysIcons;->INVERT:Landroid/graphics/ColorMatrix;

    .line 28
    new-instance v0, Landroid/graphics/ColorMatrixColorFilter;

    sget-object v1, Ldev/flexy/controlcenter/SysIcons;->INVERT:Landroid/graphics/ColorMatrix;

    invoke-direct {v0, v1}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    sput-object v0, Ldev/flexy/controlcenter/SysIcons;->INVERT_FILTER:Landroid/graphics/ColorMatrixColorFilter;

    return-void

    :array_2e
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

    .line 236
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

    .line 237
    return-object p0

    .line 240
    :cond_19
    goto :goto_1b

    .line 239
    :catchall_1a
    move-exception v0

    .line 241
    :goto_1b
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_36

    .line 242
    check-cast p0, Landroid/view/ViewGroup;

    .line 243
    const/4 v0, 0x0

    :goto_22
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_36

    .line 244
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, p1}, Ldev/flexy/controlcenter/SysIcons;->byId(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 245
    if-eqz v1, :cond_33

    .line 246
    return-object v1

    .line 243
    :cond_33
    add-int/lit8 v0, v0, 0x1

    goto :goto_22

    .line 250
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

    .line 151
    const/4 v0, 0x0

    move v1, v0

    :goto_2
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_68

    .line 152
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 153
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

    .line 154
    goto :goto_65

    .line 156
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

    .line 157
    invoke-static {v2}, Ldev/flexy/controlcenter/SysIcons;->isNetwork(Landroid/view/View;)Z

    move-result v5

    .line 158
    const/4 v6, 0x3

    if-nez v5, :cond_4e

    if-ge p2, v6, :cond_4e

    instance-of v7, v2, Landroid/view/ViewGroup;

    if-eqz v7, :cond_4e

    invoke-static {v2}, Ldev/flexy/controlcenter/SysIcons;->isIcon(Landroid/view/View;)Z

    move-result v7

    if-nez v7, :cond_4e

    .line 159
    check-cast v2, Landroid/view/ViewGroup;

    add-int/lit8 v4, p2, 0x1

    invoke-static {v2, v3, v4, p3}, Ldev/flexy/controlcenter/SysIcons;->collect(Landroid/view/ViewGroup;FILjava/util/List;)V

    goto :goto_65

    .line 161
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

    .line 151
    :cond_65
    :goto_65
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 164
    :cond_68
    return-void
.end method

.method private static darkIcons()Z
    .registers 5

    .line 204
    sget-object v0, Ldev/flexy/controlcenter/SysIcons;->clock:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 205
    instance-of v1, v0, Landroid/widget/TextView;

    const/4 v2, 0x0

    if-eqz v1, :cond_3b

    .line 206
    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v0

    .line 207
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

    .line 208
    const/high16 v0, 0x3f000000    # 0.5f

    cmpg-float v0, v1, v0

    if-gez v0, :cond_3a

    const/4 v2, 0x1

    :cond_3a
    return v2

    .line 210
    :cond_3b
    return v2
.end method

.method static drawRight(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FFF)F
    .registers 25

    .line 38
    move-object/from16 v0, p0

    const/4 v7, 0x0

    sput-boolean v7, Ldev/flexy/controlcenter/SysIcons;->ok:Z

    .line 40
    :try_start_5
    sget-object v1, Ldev/flexy/controlcenter/SysIcons;->icons:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 41
    if-eqz v1, :cond_18

    invoke-virtual {v1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v2

    if-nez v2, :cond_16

    goto :goto_18

    :cond_16
    move-object v8, v1

    goto :goto_35

    .line 42
    :cond_18
    :goto_18
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 43
    sget-wide v3, Ldev/flexy/controlcenter/SysIcons;->lookedAt:J

    sub-long v3, v1, v3

    const-wide/16 v5, 0x7d0

    cmp-long v3, v3, v5

    if-gez v3, :cond_27

    .line 44
    return p2

    .line 46
    :cond_27
    sput-wide v1, Ldev/flexy/controlcenter/SysIcons;->lookedAt:J

    .line 47
    invoke-static {}, Ldev/flexy/controlcenter/SysIcons;->find()V

    .line 48
    sget-object v1, Ldev/flexy/controlcenter/SysIcons;->icons:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    move-object v8, v1

    .line 50
    :goto_35
    if-eqz v8, :cond_168

    invoke-virtual {v8}, Landroid/view/View;->getWidth()I

    move-result v1

    if-lez v1, :cond_168

    invoke-virtual {v8}, Landroid/view/View;->getHeight()I

    move-result v1

    if-lez v1, :cond_168

    instance-of v1, v8, Landroid/view/ViewGroup;

    if-nez v1, :cond_49

    goto/16 :goto_168

    .line 53
    :cond_49
    move-object v9, v8

    check-cast v9, Landroid/view/ViewGroup;

    .line 54
    invoke-virtual {v8}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v1, v1

    .line 55
    move v10, v1

    move v1, v7

    :goto_53
    invoke-virtual {v9}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_7b

    .line 56
    invoke-virtual {v9, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 57
    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v3

    if-nez v3, :cond_78

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v3

    if-lez v3, :cond_78

    .line 58
    invoke-virtual {v2}, Landroid/view/View;->getLeft()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2}, Landroid/view/View;->getTranslationX()F

    move-result v2

    add-float/2addr v3, v2

    invoke-static {v10, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    move v10, v2

    .line 55
    :cond_78
    add-int/lit8 v1, v1, 0x1

    goto :goto_53

    .line 61
    :cond_7b
    invoke-virtual {v8}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v11, v1

    .line 62
    invoke-virtual {v8}, Landroid/view/View;->getHeight()I

    move-result v1

    int-to-float v12, v1

    .line 63
    sub-float v13, p2, v11

    .line 64
    const/high16 v1, 0x40000000    # 2.0f

    div-float v1, v12, v1

    sub-float v14, p3, v1

    .line 65
    sget-object v1, Ldev/flexy/controlcenter/SysIcons;->LAYER:Landroid/graphics/Paint;

    const/high16 v2, 0x3f800000    # 1.0f

    move/from16 v3, p4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const/4 v15, 0x0

    invoke-static {v15, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    const/high16 v3, 0x437f0000    # 255.0f

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 66
    sget-object v1, Ldev/flexy/controlcenter/SysIcons;->LAYER:Landroid/graphics/Paint;

    invoke-static {}, Ldev/flexy/controlcenter/SysIcons;->darkIcons()Z

    move-result v2

    if-eqz v2, :cond_b1

    sget-object v2, Ldev/flexy/controlcenter/SysIcons;->INVERT_FILTER:Landroid/graphics/ColorMatrixColorFilter;

    goto :goto_b2

    :cond_b1
    const/4 v2, 0x0

    :goto_b2
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 69
    invoke-static {v9, v11}, Ldev/flexy/controlcenter/SysIcons;->network(Landroid/view/ViewGroup;F)[F

    move-result-object v6

    .line 70
    const v16, 0x3dcccccd    # 0.1f

    mul-float v1, v11, v16

    sub-float v2, v13, v1

    const v17, 0x3e4ccccd    # 0.2f

    mul-float v3, v12, v17

    sub-float v3, v14, v3

    add-float v4, p2, v1

    const v1, 0x3f99999a    # 1.2f

    mul-float v5, v12, v1

    add-float v18, v14, v5

    sget-object v19, Ldev/flexy/controlcenter/SysIcons;->LAYER:Landroid/graphics/Paint;

    move-object/from16 v1, p0

    move v7, v5

    move/from16 v5, v18

    move-object v15, v6

    move-object/from16 v6, v19

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->saveLayer(FFFFLandroid/graphics/Paint;)I

    move-result v1

    .line 71
    if-nez v15, :cond_e8

    .line 72
    invoke-virtual {v0, v13, v14}, Landroid/graphics/Canvas;->translate(FF)V

    .line 73
    invoke-virtual {v8, v0}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    goto/16 :goto_160

    .line 77
    :cond_e8
    nop

    .line 78
    const v2, 0x3f8ccccd    # 1.1f

    mul-float/2addr v2, v11

    .line 79
    array-length v3, v15

    const/4 v4, 0x2

    sub-int/2addr v3, v4

    move v5, v3

    move v3, v2

    const/4 v2, 0x0

    :goto_f3
    const/4 v6, -0x2

    if-lt v5, v6, :cond_12a

    .line 80
    if-ltz v5, :cond_fd

    add-int/lit8 v6, v5, 0x1

    aget v6, v15, v6

    goto :goto_100

    :cond_fd
    neg-float v6, v11

    mul-float v6, v6, v16

    .line 81
    :goto_100
    cmpl-float v10, v3, v6

    if-lez v10, :cond_119

    .line 82
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Canvas;->save()I

    move-result v10

    .line 83
    add-float v4, v13, v2

    invoke-virtual {v0, v4, v14}, Landroid/graphics/Canvas;->translate(FF)V

    .line 84
    neg-float v4, v12

    mul-float v4, v4, v17

    invoke-virtual {v0, v6, v4, v3, v7}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 85
    invoke-virtual {v8, v0}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    .line 86
    invoke-virtual {v0, v10}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 88
    :cond_119
    if-gez v5, :cond_11c

    .line 89
    goto :goto_12a

    .line 91
    :cond_11c
    add-int/lit8 v3, v5, 0x1

    aget v3, v15, v3

    aget v4, v15, v5

    sub-float/2addr v3, v4

    add-float/2addr v2, v3

    .line 92
    aget v3, v15, v5

    .line 79
    add-int/lit8 v5, v5, -0x2

    const/4 v4, 0x2

    goto :goto_f3

    .line 94
    :cond_12a
    :goto_12a
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 95
    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static {v9, v3, v4, v2}, Ldev/flexy/controlcenter/SysIcons;->collect(Landroid/view/ViewGroup;FILjava/util/List;)V

    .line 96
    nop

    .line 97
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v10, v11

    :goto_13a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_15f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [F

    .line 98
    const/4 v4, 0x2

    aget v5, v3, v4

    const/4 v6, 0x0

    cmpl-float v5, v5, v6

    if-nez v5, :cond_15d

    .line 99
    const/4 v5, 0x0

    aget v7, v3, v5

    aget v3, v3, v5

    invoke-static {v15, v3}, Ldev/flexy/controlcenter/SysIcons;->shiftAt([FF)F

    move-result v3

    add-float/2addr v7, v3

    invoke-static {v10, v7}, Ljava/lang/Math;->min(FF)F

    move-result v10

    goto :goto_15e

    .line 98
    :cond_15d
    const/4 v5, 0x0

    .line 101
    :goto_15e
    goto :goto_13a

    .line 102
    :cond_15f
    nop

    .line 104
    :goto_160
    invoke-virtual {v0, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 105
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/SysIcons;->ok:Z
    :try_end_166
    .catchall {:try_start_5 .. :try_end_166} :catchall_169

    .line 106
    add-float/2addr v13, v10

    return v13

    .line 51
    :cond_168
    :goto_168
    return p2

    .line 107
    :catchall_169
    move-exception v0

    .line 108
    const-string v1, "sys icons"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 109
    return p2
.end method

.method private static find()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 214
    const-string v0, "android.view.WindowManagerGlobal"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 215
    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    const-string v3, "getInstance"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const/4 v3, 0x0

    new-array v4, v1, [Ljava/lang/Object;

    invoke-virtual {v2, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 216
    const-string v3, "mRoots"

    invoke-virtual {v0, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 217
    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 218
    invoke-virtual {v0, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 219
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2a
    :goto_2a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 220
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

    .line 221
    if-eqz v2, :cond_2a

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "StatusBarWindowView"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_5b

    .line 222
    goto :goto_2a

    .line 224
    :cond_5b
    const-string v3, "system_icons"

    invoke-static {v2, v3}, Ldev/flexy/controlcenter/SysIcons;->byId(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    .line 225
    if-eqz v3, :cond_7d

    .line 226
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/SysIcons;->icons:Ljava/lang/ref/WeakReference;

    .line 227
    new-instance v0, Ljava/lang/ref/WeakReference;

    const-string v1, "clock"

    invoke-static {v2, v1}, Ldev/flexy/controlcenter/SysIcons;->byId(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/SysIcons;->clock:Ljava/lang/ref/WeakReference;

    .line 228
    const-string v0, "sys icons: the status bar\'s system_icons drawn in the panels\' status rows"

    invoke-static {v0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    .line 229
    return-void

    .line 231
    :cond_7d
    goto :goto_2a

    .line 232
    :cond_7e
    return-void
.end method

.method private static isIcon(Landroid/view/View;)Z
    .registers 2

    .line 167
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 168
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

    .line 172
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 173
    const-string v1, "container"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_18

    .line 174
    return v2

    .line 176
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

    .line 179
    :cond_2a
    invoke-static {p0}, Ldev/flexy/controlcenter/SysIcons;->slot(Landroid/view/View;)Ljava/lang/String;

    move-result-object p0

    .line 180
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

    .line 177
    :cond_3e
    :goto_3e
    return v4
.end method

.method static synthetic lambda$network$0([F[F)I
    .registers 3

    .line 123
    const/4 v0, 0x0

    aget p0, p0, v0

    aget p1, p1, v0

    invoke-static {p0, p1}, Ljava/lang/Float;->compare(FF)I

    move-result p0

    return p0
.end method

.method private static network(Landroid/view/ViewGroup;F)[F
    .registers 12

    .line 118
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 119
    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {p0, v1, v2, v0}, Ldev/flexy/controlcenter/SysIcons;->collect(Landroid/view/ViewGroup;FILjava/util/List;)V

    .line 120
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p0

    const/4 v3, 0x0

    if-eqz p0, :cond_12

    .line 121
    return-object v3

    .line 123
    :cond_12
    new-instance p0, Ldev/flexy/controlcenter/SysIcons$$ExternalSyntheticLambda0;

    invoke-direct {p0}, Ldev/flexy/controlcenter/SysIcons$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 124
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 125
    move v4, v2

    :goto_20
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v4, v5, :cond_9a

    .line 126
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [F

    .line 127
    const/4 v6, 0x2

    aget v6, v5, v6

    cmpl-float v6, v6, v1

    if-nez v6, :cond_34

    .line 128
    goto :goto_97

    .line 130
    :cond_34
    aget v6, v5, v2

    .line 131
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

    .line 132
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

    .line 133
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

    .line 135
    :cond_89
    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    invoke-virtual {p0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 136
    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    invoke-virtual {p0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 125
    :goto_97
    add-int/lit8 v4, v4, 0x1

    goto :goto_20

    .line 139
    :cond_9a
    invoke-virtual {p0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_a1

    .line 140
    return-object v3

    .line 142
    :cond_a1
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v3, v0, [F

    .line 143
    nop

    :goto_a8
    if-ge v2, v0, :cond_c1

    .line 144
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

    .line 143
    add-int/lit8 v2, v2, 0x1

    goto :goto_a8

    .line 146
    :cond_c1
    return-object v3
.end method

.method static ok()Z
    .registers 1

    .line 33
    sget-boolean v0, Ldev/flexy/controlcenter/SysIcons;->ok:Z

    return v0
.end method

.method private static shiftAt([FF)F
    .registers 6

    .line 194
    nop

    .line 195
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_3
    add-int/lit8 v2, v1, 0x1

    array-length v3, p0

    if-ge v2, v3, :cond_17

    .line 196
    aget v3, p0, v1

    cmpl-float v3, v3, p1

    if-ltz v3, :cond_14

    .line 197
    aget v2, p0, v2

    aget v3, p0, v1

    sub-float/2addr v2, v3

    add-float/2addr v0, v2

    .line 195
    :cond_14
    add-int/lit8 v1, v1, 0x2

    goto :goto_3

    .line 200
    :cond_17
    return v0
.end method

.method private static slot(Landroid/view/View;)Ljava/lang/String;
    .registers 6

    .line 185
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

    .line 186
    instance-of v1, p0, Ljava/lang/String;

    if-eqz v1, :cond_1b

    check-cast p0, Ljava/lang/String;
    :try_end_1a
    .catchall {:try_start_1 .. :try_end_1a} :catchall_1c

    move-object v0, p0

    :cond_1b
    return-object v0

    .line 187
    :catchall_1c
    move-exception p0

    .line 188
    return-object v0
.end method
