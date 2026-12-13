.class final Ldev/flexy/squarewidgets/Grid;
.super Ljava/lang/Object;
.source "Grid.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/flexy/squarewidgets/Grid$Tally;,
        Ldev/flexy/squarewidgets/Grid$Relayout;
    }
.end annotation


# static fields
.field private static final COL_PITCH:I = 0x0

.field private static final DEFAULT_MARGIN:F = 0.04f

.field private static final DOCK_PITCH_3:I = 0x4

.field private static final DOCK_PITCH_4:I = 0x5

.field private static final DOCK_Y:I = 0x6

.field private static final FIRST_COL:I = 0x2

.field private static final FIRST_ROW:I = 0x3

.field private static final LARGE:[F

.field private static final MAX_DEPTH:I = 0x3

.field private static final PAGES:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/view/ViewGroup;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final RESET_MS:J = 0x7d0L

.field private static final RESET_SAMPLES:I = 0x6

.field private static final ROW_PITCH:I = 0x1

.field private static final SETTINGS:Ljava/lang/String; = "datastore/com.sec.android.app.launcher.common.prefs.preferences_pb"

.field private static final SIZE_CHECK_MS:J = 0x3e8L

.field private static final SIZE_KEY:Ljava/lang/String; = "pref_item_size_level_key"

.field private static final SMALL:[F

.field private static final SMALLER:Ldev/flexy/squarewidgets/Grid$Tally;

.field private static final TALLY:Ldev/flexy/squarewidgets/Grid$Tally;

.field private static best:[F

.field private static bestSeenAt:J

.field private static grid:[F

.field private static sizeCheckedAt:J

.field private static sizeFileLength:J

.field private static sizeFileTime:J

.field private static sizeLevel:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 46
    const/4 v0, 0x7

    new-array v1, v0, [F

    fill-array-data v1, :array_38

    sput-object v1, Ldev/flexy/squarewidgets/Grid;->LARGE:[F

    .line 51
    new-array v0, v0, [F

    fill-array-data v0, :array_4a

    sput-object v0, Ldev/flexy/squarewidgets/Grid;->SMALL:[F

    .line 63
    const-wide/16 v0, -0x3e8

    sput-wide v0, Ldev/flexy/squarewidgets/Grid;->sizeCheckedAt:J

    .line 64
    const-wide/16 v0, -0x1

    sput-wide v0, Ldev/flexy/squarewidgets/Grid;->sizeFileTime:J

    .line 65
    sput-wide v0, Ldev/flexy/squarewidgets/Grid;->sizeFileLength:J

    .line 67
    const/4 v0, -0x1

    sput v0, Ldev/flexy/squarewidgets/Grid;->sizeLevel:I

    .line 68
    sget-object v0, Ldev/flexy/squarewidgets/Grid;->LARGE:[F

    sput-object v0, Ldev/flexy/squarewidgets/Grid;->grid:[F

    .line 79
    new-instance v0, Ldev/flexy/squarewidgets/Grid$Tally;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ldev/flexy/squarewidgets/Grid$Tally;-><init>(Ldev/flexy/squarewidgets/Grid$1;)V

    sput-object v0, Ldev/flexy/squarewidgets/Grid;->TALLY:Ldev/flexy/squarewidgets/Grid$Tally;

    .line 80
    new-instance v0, Ldev/flexy/squarewidgets/Grid$Tally;

    invoke-direct {v0, v1}, Ldev/flexy/squarewidgets/Grid$Tally;-><init>(Ldev/flexy/squarewidgets/Grid$1;)V

    sput-object v0, Ldev/flexy/squarewidgets/Grid;->SMALLER:Ldev/flexy/squarewidgets/Grid$Tally;

    .line 82
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Ldev/flexy/squarewidgets/Grid;->PAGES:Ljava/util/Map;

    return-void

    nop

    :array_38
    .array-data 4
        0x3e72ca58    # 0.2371f
        0x3e70d5a6    # 0.23519f
        0x3e172474    # 0.1476f
        0x3da1ea36    # 0.07906f
        0x3e65460b    # 0.2239f
        0x3e621965    # 0.2208f
        0x3f6c0831    # 0.922f
    .end array-data

    :array_4a
    .array-data 4
        0x3e69fbe7    # 0.2285f
        0x3e7c84b6    # 0.2466f
        0x3e2147ae    # 0.1575f
        0x3dcaf4f1    # 0.0991f
        0x3e631f8a    # 0.2218f
        0x3e5ff2e5    # 0.2187f
        0x3f6bc01a    # 0.9209f
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .line 84
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 85
    return-void
.end method

.method static child(Landroid/view/View;[F)[F
    .registers 5

    .line 245
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 246
    instance-of v1, v0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_11

    sget-object v1, Ldev/flexy/squarewidgets/Grid;->PAGES:Ljava/util/Map;

    check-cast v0, Landroid/view/ViewGroup;

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 247
    :cond_11
    if-eqz p1, :cond_33

    array-length v0, p1

    const/4 v1, 0x2

    if-lt v0, v1, :cond_33

    const/4 v0, 0x1

    aget v1, p1, v0

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-lez v1, :cond_33

    .line 248
    const/4 v1, 0x0

    invoke-static {p0, v2, v1}, Ldev/flexy/squarewidgets/Grid;->picture(Landroid/view/View;FI)[F

    move-result-object p0

    .line 249
    if-eqz p0, :cond_33

    aget v2, p0, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    aget p0, p0, v0

    aget v0, p1, v1

    invoke-static {v2, p0, v0}, Ldev/flexy/squarewidgets/Grid;->sample(IFF)V

    .line 251
    :cond_33
    sget-object p0, Ldev/flexy/squarewidgets/Grid;->best:[F

    .line 252
    if-eqz p0, :cond_38

    move-object p1, p0

    :cond_38
    return-object p1
.end method

.method static colPitch()F
    .registers 2

    .line 88
    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->grid()[F

    move-result-object v0

    const/4 v1, 0x0

    aget v0, v0, v1

    return v0
.end method

.method static dockPitch3()F
    .registers 2

    .line 104
    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->grid()[F

    move-result-object v0

    const/4 v1, 0x4

    aget v0, v0, v1

    return v0
.end method

.method static dockPitch4()F
    .registers 2

    .line 108
    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->grid()[F

    move-result-object v0

    const/4 v1, 0x5

    aget v0, v0, v1

    return v0
.end method

.method static dockY()F
    .registers 2

    .line 112
    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->grid()[F

    move-result-object v0

    const/4 v1, 0x6

    aget v0, v0, v1

    return v0
.end method

.method private static docks(Landroid/view/View;I)V
    .registers 5

    .line 380
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "HotseatCellLayout"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 381
    new-instance p1, Ldev/flexy/squarewidgets/Grid$Relayout;

    invoke-direct {p1, p0}, Ldev/flexy/squarewidgets/Grid$Relayout;-><init>(Landroid/view/View;)V

    invoke-virtual {p0, p1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 382
    return-void

    .line 384
    :cond_19
    const/16 v0, 0xe

    if-ge p1, v0, :cond_38

    instance-of v0, p0, Landroid/view/ViewGroup;

    if-nez v0, :cond_22

    goto :goto_38

    .line 385
    :cond_22
    check-cast p0, Landroid/view/ViewGroup;

    .line 386
    const/4 v0, 0x0

    :goto_25
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_37

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    add-int/lit8 v2, p1, 0x1

    invoke-static {v1, v2}, Ldev/flexy/squarewidgets/Grid;->docks(Landroid/view/View;I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_25

    .line 387
    :cond_37
    return-void

    .line 384
    :cond_38
    :goto_38
    return-void
.end method

.method static firstCol()F
    .registers 2

    .line 96
    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->grid()[F

    move-result-object v0

    const/4 v1, 0x2

    aget v0, v0, v1

    return v0
.end method

.method static firstRow()F
    .registers 2

    .line 100
    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->grid()[F

    move-result-object v0

    const/4 v1, 0x3

    aget v0, v0, v1

    return v0
.end method

.method private static grid()[F
    .registers 7

    .line 117
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 118
    sget-wide v2, Ldev/flexy/squarewidgets/Grid;->sizeCheckedAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x3e8

    cmp-long v2, v2, v4

    if-gez v2, :cond_11

    sget-object v0, Ldev/flexy/squarewidgets/Grid;->grid:[F

    return-object v0

    .line 119
    :cond_11
    sput-wide v0, Ldev/flexy/squarewidgets/Grid;->sizeCheckedAt:J

    .line 120
    sget v0, Ldev/flexy/squarewidgets/Grid;->sizeLevel:I

    .line 121
    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->readSize()I

    move-result v1

    sput v1, Ldev/flexy/squarewidgets/Grid;->sizeLevel:I

    .line 122
    sget v1, Ldev/flexy/squarewidgets/Grid;->sizeLevel:I

    const/4 v2, 0x1

    if-eqz v1, :cond_28

    sget v1, Ldev/flexy/squarewidgets/Grid;->sizeLevel:I

    if-ne v1, v2, :cond_25

    goto :goto_28

    :cond_25
    sget-object v1, Ldev/flexy/squarewidgets/Grid;->LARGE:[F

    goto :goto_2a

    :cond_28
    :goto_28
    sget-object v1, Ldev/flexy/squarewidgets/Grid;->SMALL:[F

    .line 123
    :goto_2a
    sget v3, Ldev/flexy/squarewidgets/Grid;->sizeLevel:I

    if-ne v0, v3, :cond_32

    sget-object v0, Ldev/flexy/squarewidgets/Grid;->grid:[F

    if-eq v1, v0, :cond_86

    .line 124
    :cond_32
    sget-object v0, Ldev/flexy/squarewidgets/Grid;->grid:[F

    if-eq v1, v0, :cond_38

    move v0, v2

    goto :goto_39

    :cond_38
    const/4 v0, 0x0

    .line 125
    :goto_39
    sput-object v1, Ldev/flexy/squarewidgets/Grid;->grid:[F

    .line 126
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "1.32: One UI\'s icons "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget v4, Ldev/flexy/squarewidgets/Grid;->sizeLevel:I

    const-string v5, "large"

    const-string v6, "small"

    if-nez v4, :cond_50

    move-object v2, v6

    goto :goto_60

    :cond_50
    sget v4, Ldev/flexy/squarewidgets/Grid;->sizeLevel:I

    if-ne v4, v2, :cond_57

    const-string v2, "medium"

    goto :goto_60

    .line 127
    :cond_57
    sget v2, Ldev/flexy/squarewidgets/Grid;->sizeLevel:I

    const/4 v4, 0x2

    if-ne v2, v4, :cond_5e

    move-object v2, v5

    goto :goto_60

    :cond_5e
    const-string v2, "of unknown size"

    :goto_60
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " -> iOS "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Ldev/flexy/squarewidgets/Grid;->SMALL:[F

    if-ne v1, v3, :cond_6f

    move-object v5, v6

    :cond_6f
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "-icon grid"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 126
    const/4 v2, 0x0

    invoke-static {v1, v2}, Ldev/flexy/squarewidgets/Entry;->access$100(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 129
    if-eqz v0, :cond_86

    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->layOutAgain()V

    .line 131
    :cond_86
    sget-object v0, Ldev/flexy/squarewidgets/Grid;->grid:[F

    return-object v0
.end method

.method private static layOutAgain()V
    .registers 3

    .line 365
    invoke-static {}, Ldev/flexy/squarewidgets/Entry;->access$700()Ljava/util/Map;

    move-result-object v0

    .line 366
    new-instance v1, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_11
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_28

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 367
    if-eqz v1, :cond_27

    new-instance v2, Ldev/flexy/squarewidgets/Grid$Relayout;

    invoke-direct {v2, v1}, Ldev/flexy/squarewidgets/Grid$Relayout;-><init>(Landroid/view/View;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 368
    :cond_27
    goto :goto_11

    .line 369
    :cond_28
    new-instance v0, Ljava/util/ArrayList;

    sget-object v1, Ldev/flexy/squarewidgets/Grid;->PAGES:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_37
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_58

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    .line 370
    if-eqz v1, :cond_57

    .line 371
    new-instance v2, Ldev/flexy/squarewidgets/Grid$Relayout;

    invoke-direct {v2, v1}, Ldev/flexy/squarewidgets/Grid$Relayout;-><init>(Landroid/view/View;)V

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->post(Ljava/lang/Runnable;)Z

    .line 372
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getRootView()Landroid/view/View;

    move-result-object v1

    .line 373
    if-eqz v1, :cond_57

    const/4 v2, 0x0

    invoke-static {v1, v2}, Ldev/flexy/squarewidgets/Grid;->docks(Landroid/view/View;I)V

    .line 375
    :cond_57
    goto :goto_37

    .line 376
    :cond_58
    return-void
.end method

.method static metrics(Landroid/view/ViewGroup;Landroid/view/View;)[F
    .registers 3

    .line 236
    sget-object v0, Ldev/flexy/squarewidgets/Grid;->best:[F

    .line 237
    if-eqz v0, :cond_5

    goto :goto_9

    :cond_5
    invoke-static {p0, p1}, Ldev/flexy/squarewidgets/Entry;->access$1200(Landroid/view/ViewGroup;Landroid/view/View;)[F

    move-result-object v0

    :goto_9
    return-object v0
.end method

.method private static picture(Landroid/view/View;FI)[F
    .registers 9

    .line 347
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return-object v1

    .line 348
    :cond_8
    instance-of v0, p0, Landroid/widget/TextView;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_3c

    .line 349
    move-object p2, p0

    check-cast p2, Landroid/widget/TextView;

    invoke-virtual {p2}, Landroid/widget/TextView;->getCompoundDrawables()[Landroid/graphics/drawable/Drawable;

    move-result-object p2

    aget-object p2, p2, v3

    .line 350
    if-eqz p2, :cond_3b

    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_24

    goto :goto_3b

    .line 351
    :cond_24
    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object p2

    invoke-virtual {p2}, Landroid/graphics/Rect;->height()I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result p0

    int-to-float p0, p0

    add-float/2addr p0, p1

    const/4 p1, 0x2

    new-array p1, p1, [F

    aput p2, p1, v2

    aput p0, p1, v3

    return-object p1

    .line 350
    :cond_3b
    :goto_3b
    return-object v1

    .line 353
    :cond_3c
    const/4 v0, 0x3

    if-ge p2, v0, :cond_64

    instance-of v0, p0, Landroid/view/ViewGroup;

    if-nez v0, :cond_44

    goto :goto_64

    .line 354
    :cond_44
    check-cast p0, Landroid/view/ViewGroup;

    .line 355
    nop

    :goto_47
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-ge v2, v0, :cond_63

    .line 356
    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 357
    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v4

    int-to-float v4, v4

    add-float/2addr v4, p1

    add-int/lit8 v5, p2, 0x1

    invoke-static {v0, v4, v5}, Ldev/flexy/squarewidgets/Grid;->picture(Landroid/view/View;FI)[F

    move-result-object v0

    .line 358
    if-eqz v0, :cond_60

    return-object v0

    .line 355
    :cond_60
    add-int/lit8 v2, v2, 0x1

    goto :goto_47

    .line 360
    :cond_63
    return-object v1

    .line 353
    :cond_64
    :goto_64
    return-object v1
.end method

.method private static readSize()I
    .registers 10

    .line 136
    const/4 v0, -0x1

    :try_start_1
    const-string v1, "android.app.ActivityThread"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "currentApplication"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    .line 137
    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-virtual {v1, v4, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/Context;

    .line 138
    if-nez v1, :cond_1e

    sget v0, Ldev/flexy/squarewidgets/Grid;->sizeLevel:I

    return v0

    .line 139
    :cond_1e
    new-instance v2, Ljava/io/File;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v4, "datastore/com.sec.android.app.launcher.common.prefs.preferences_pb"

    invoke-direct {v2, v1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 140
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_30

    return v0

    .line 141
    :cond_30
    invoke-virtual {v2}, Ljava/io/File;->lastModified()J

    move-result-wide v4

    .line 142
    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v6

    .line 143
    sget-wide v8, Ldev/flexy/squarewidgets/Grid;->sizeFileTime:J

    cmp-long v1, v4, v8

    if-nez v1, :cond_47

    sget-wide v8, Ldev/flexy/squarewidgets/Grid;->sizeFileLength:J

    cmp-long v1, v6, v8

    if-nez v1, :cond_47

    sget v0, Ldev/flexy/squarewidgets/Grid;->sizeLevel:I

    return v0

    .line 144
    :cond_47
    const-wide/32 v8, 0x100000

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v8

    long-to-int v1, v8

    new-array v8, v1, [B

    .line 145
    nop

    .line 146
    new-instance v9, Ljava/io/FileInputStream;

    invoke-direct {v9, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_57
    .catchall {:try_start_1 .. :try_end_57} :catchall_82

    .line 148
    :goto_57
    if-ge v3, v1, :cond_6d

    sub-int v2, v1, v3

    :try_start_5b
    invoke-virtual {v9, v8, v3, v2}, Ljava/io/InputStream;->read([BII)I

    move-result v2
    :try_end_5f
    .catchall {:try_start_5b .. :try_end_5f} :catchall_63

    if-lez v2, :cond_6d

    add-int/2addr v3, v2

    goto :goto_57

    .line 146
    :catchall_63
    move-exception v1

    :try_start_64
    invoke-virtual {v9}, Ljava/io/InputStream;->close()V
    :try_end_67
    .catchall {:try_start_64 .. :try_end_67} :catchall_68

    goto :goto_6c

    :catchall_68
    move-exception v2

    :try_start_69
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_6c
    throw v1

    .line 149
    :cond_6d
    invoke-virtual {v9}, Ljava/io/InputStream;->close()V

    .line 150
    sput-wide v4, Ldev/flexy/squarewidgets/Grid;->sizeFileTime:J

    .line 151
    sput-wide v6, Ldev/flexy/squarewidgets/Grid;->sizeFileLength:J

    .line 152
    invoke-static {v8, v3}, Ldev/flexy/squarewidgets/Grid;->sizeIn([BI)I

    move-result v1

    .line 154
    if-gez v1, :cond_7c

    const/4 v0, 0x1

    goto :goto_81

    :cond_7c
    const/4 v2, 0x2

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v0
    :try_end_81
    .catchall {:try_start_69 .. :try_end_81} :catchall_82

    :goto_81
    return v0

    .line 155
    :catchall_82
    move-exception v1

    .line 156
    return v0
.end method

.method static rowPitch()F
    .registers 2

    .line 92
    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->grid()[F

    move-result-object v0

    const/4 v1, 0x1

    aget v0, v0, v1

    return v0
.end method

.method private static sample(IFF)V
    .registers 10

    .line 257
    if-gtz p0, :cond_3

    return-void

    .line 258
    :cond_3
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 259
    sub-float/2addr p2, p1

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    const/4 v2, 0x0

    invoke-static {v2, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 260
    sget-object v3, Ldev/flexy/squarewidgets/Grid;->TALLY:Ldev/flexy/squarewidgets/Grid$Tally;

    iget v3, v3, Ldev/flexy/squarewidgets/Grid$Tally;->tile:I

    const/4 v4, -0x1

    if-le p0, v3, :cond_22

    .line 261
    sget-object v3, Ldev/flexy/squarewidgets/Grid;->TALLY:Ldev/flexy/squarewidgets/Grid$Tally;

    invoke-virtual {v3, p0}, Ldev/flexy/squarewidgets/Grid$Tally;->restart(I)V

    .line 262
    sget-object v3, Ldev/flexy/squarewidgets/Grid;->SMALLER:Ldev/flexy/squarewidgets/Grid$Tally;

    invoke-virtual {v3, v4}, Ldev/flexy/squarewidgets/Grid$Tally;->restart(I)V

    .line 264
    :cond_22
    sget-object v3, Ldev/flexy/squarewidgets/Grid;->TALLY:Ldev/flexy/squarewidgets/Grid$Tally;

    iget v3, v3, Ldev/flexy/squarewidgets/Grid$Tally;->tile:I

    if-ne p0, v3, :cond_35

    .line 265
    sget-object p0, Ldev/flexy/squarewidgets/Grid;->TALLY:Ldev/flexy/squarewidgets/Grid$Tally;

    invoke-virtual {p0, p2, p1}, Ldev/flexy/squarewidgets/Grid$Tally;->add(IF)V

    .line 266
    sput-wide v0, Ldev/flexy/squarewidgets/Grid;->bestSeenAt:J

    .line 267
    sget-object p0, Ldev/flexy/squarewidgets/Grid;->SMALLER:Ldev/flexy/squarewidgets/Grid$Tally;

    invoke-virtual {p0, v4}, Ldev/flexy/squarewidgets/Grid$Tally;->restart(I)V

    goto :goto_6a

    .line 269
    :cond_35
    sget-object v3, Ldev/flexy/squarewidgets/Grid;->SMALLER:Ldev/flexy/squarewidgets/Grid$Tally;

    iget v3, v3, Ldev/flexy/squarewidgets/Grid$Tally;->tile:I

    if-le p0, v3, :cond_40

    sget-object v3, Ldev/flexy/squarewidgets/Grid;->SMALLER:Ldev/flexy/squarewidgets/Grid$Tally;

    invoke-virtual {v3, p0}, Ldev/flexy/squarewidgets/Grid$Tally;->restart(I)V

    .line 270
    :cond_40
    sget-object v3, Ldev/flexy/squarewidgets/Grid;->SMALLER:Ldev/flexy/squarewidgets/Grid$Tally;

    iget v3, v3, Ldev/flexy/squarewidgets/Grid$Tally;->tile:I

    if-ne p0, v3, :cond_4b

    sget-object p0, Ldev/flexy/squarewidgets/Grid;->SMALLER:Ldev/flexy/squarewidgets/Grid$Tally;

    invoke-virtual {p0, p2, p1}, Ldev/flexy/squarewidgets/Grid$Tally;->add(IF)V

    .line 271
    :cond_4b
    sget-object p0, Ldev/flexy/squarewidgets/Grid;->SMALLER:Ldev/flexy/squarewidgets/Grid$Tally;

    iget p0, p0, Ldev/flexy/squarewidgets/Grid$Tally;->count:I

    const/4 p1, 0x6

    if-lt p0, p1, :cond_6a

    sget-wide p0, Ldev/flexy/squarewidgets/Grid;->bestSeenAt:J

    sub-long p0, v0, p0

    const-wide/16 v5, 0x7d0

    cmp-long p0, p0, v5

    if-lez p0, :cond_6a

    .line 272
    sget-object p0, Ldev/flexy/squarewidgets/Grid;->TALLY:Ldev/flexy/squarewidgets/Grid$Tally;

    sget-object p1, Ldev/flexy/squarewidgets/Grid;->SMALLER:Ldev/flexy/squarewidgets/Grid$Tally;

    invoke-virtual {p0, p1}, Ldev/flexy/squarewidgets/Grid$Tally;->copy(Ldev/flexy/squarewidgets/Grid$Tally;)V

    .line 273
    sget-object p0, Ldev/flexy/squarewidgets/Grid;->SMALLER:Ldev/flexy/squarewidgets/Grid$Tally;

    invoke-virtual {p0, v4}, Ldev/flexy/squarewidgets/Grid$Tally;->restart(I)V

    .line 274
    sput-wide v0, Ldev/flexy/squarewidgets/Grid;->bestSeenAt:J

    .line 277
    :cond_6a
    :goto_6a
    sget-object p0, Ldev/flexy/squarewidgets/Grid;->best:[F

    .line 278
    sget-object p1, Ldev/flexy/squarewidgets/Grid;->TALLY:Ldev/flexy/squarewidgets/Grid$Tally;

    invoke-virtual {p1}, Ldev/flexy/squarewidgets/Grid$Tally;->icon()[F

    move-result-object p1

    .line 279
    if-nez p1, :cond_75

    return-void

    .line 280
    :cond_75
    const/4 p2, 0x1

    if-eqz p0, :cond_94

    aget v0, p0, v2

    aget v1, p1, v2

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v1, 0x3f000000    # 0.5f

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_94

    aget v0, p0, p2

    aget v3, p1, p2

    sub-float/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_11a

    .line 281
    :cond_94
    sput-object p1, Ldev/flexy/squarewidgets/Grid;->best:[F

    .line 282
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "1.31: icon for every page: top "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget v1, p1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", size "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget p1, p1, p2

    .line 283
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " (picture "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    sget-object v0, Ldev/flexy/squarewidgets/Grid;->TALLY:Ldev/flexy/squarewidgets/Grid$Tally;

    iget v0, v0, Ldev/flexy/squarewidgets/Grid$Tally;->tile:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " px, margin "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    sget-object v0, Ldev/flexy/squarewidgets/Grid;->TALLY:Ldev/flexy/squarewidgets/Grid$Tally;

    .line 284
    invoke-virtual {v0}, Ldev/flexy/squarewidgets/Grid$Tally;->margin()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    if-nez p0, :cond_de

    const-string p0, ""

    goto :goto_105

    .line 285
    :cond_de
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "; was top "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget v2, p0, v2

    .line 284
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget p0, p0, p2

    .line 285
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_105
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ")"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 282
    const/4 p1, 0x0

    invoke-static {p0, p1}, Ldev/flexy/squarewidgets/Entry;->access$100(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 286
    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->layOutAgain()V

    .line 288
    :cond_11a
    return-void
.end method

.method private static sizeIn([BI)I
    .registers 29

    .line 162
    move-object/from16 v0, p0

    move/from16 v1, p1

    const/4 v2, 0x1

    new-array v3, v2, [I

    const/4 v4, 0x0

    aput v4, v3, v4

    .line 163
    :cond_a
    :goto_a
    aget v5, v3, v4

    const/4 v6, -0x1

    if-ge v5, v1, :cond_128

    .line 164
    invoke-static {v0, v3, v1}, Ldev/flexy/squarewidgets/Grid;->varint([B[II)J

    move-result-wide v7

    .line 165
    const-wide/16 v9, 0x0

    cmp-long v5, v7, v9

    if-gez v5, :cond_1a

    return v6

    .line 166
    :cond_1a
    const-wide/16 v11, 0x7

    and-long v13, v7, v11

    const-wide/16 v15, 0x2

    cmp-long v5, v13, v15

    if-eqz v5, :cond_2c

    .line 167
    long-to-int v5, v13

    invoke-static {v0, v3, v1, v5}, Ldev/flexy/squarewidgets/Grid;->skip([B[III)Z

    move-result v5

    if-nez v5, :cond_a

    return v6

    .line 170
    :cond_2c
    invoke-static {v0, v3, v1}, Ldev/flexy/squarewidgets/Grid;->varint([B[II)J

    move-result-wide v13

    .line 171
    cmp-long v5, v13, v9

    if-ltz v5, :cond_127

    aget v5, v3, v4

    int-to-long v11, v5

    add-long/2addr v11, v13

    int-to-long v9, v1

    cmp-long v5, v11, v9

    if-lez v5, :cond_3f

    goto/16 :goto_127

    .line 172
    :cond_3f
    aget v5, v3, v4

    int-to-long v9, v5

    add-long/2addr v9, v13

    long-to-int v5, v9

    .line 173
    const/4 v9, 0x3

    ushr-long/2addr v7, v9

    const-wide/16 v10, 0x1

    cmp-long v7, v7, v10

    if-nez v7, :cond_11e

    .line 174
    nop

    .line 175
    nop

    .line 176
    new-array v7, v2, [I

    aget v8, v3, v4

    aput v8, v7, v4

    move v8, v4

    .line 177
    :goto_55
    aget v12, v7, v4

    if-ge v12, v5, :cond_117

    .line 178
    invoke-static {v0, v7, v5}, Ldev/flexy/squarewidgets/Grid;->varint([B[II)J

    move-result-wide v12

    .line 179
    const-wide/16 v19, 0x0

    cmp-long v14, v12, v19

    if-gez v14, :cond_67

    move-object/from16 v21, v3

    goto/16 :goto_119

    .line 180
    :cond_67
    move-object/from16 v21, v3

    const-wide/16 v17, 0x7

    and-long v2, v12, v17

    cmp-long v22, v2, v15

    if-nez v22, :cond_105

    .line 181
    invoke-static {v0, v7, v5}, Ldev/flexy/squarewidgets/Grid;->varint([B[II)J

    move-result-wide v2

    .line 182
    cmp-long v22, v2, v19

    if-ltz v22, :cond_119

    aget v14, v7, v4

    int-to-long v10, v14

    add-long/2addr v10, v2

    int-to-long v14, v5

    cmp-long v10, v10, v14

    if-lez v10, :cond_84

    goto/16 :goto_119

    .line 183
    :cond_84
    aget v10, v7, v4

    int-to-long v10, v10

    add-long/2addr v10, v2

    long-to-int v10, v10

    .line 184
    ushr-long v11, v12, v9

    const-wide/16 v13, 0x1

    cmp-long v15, v11, v13

    if-nez v15, :cond_b7

    .line 185
    const-string v8, "pref_item_size_level_key"

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v11

    int-to-long v11, v11

    cmp-long v11, v2, v11

    if-nez v11, :cond_ae

    new-instance v11, Ljava/lang/String;

    aget v12, v7, v4

    long-to-int v2, v2

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v11, v0, v12, v2, v3}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 186
    invoke-virtual {v8, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_ae

    const/4 v2, 0x1

    goto :goto_af

    :cond_ae
    move v2, v4

    :goto_af
    move v8, v2

    const-wide/16 v15, 0x2

    const-wide/16 v17, 0x7

    const-wide/16 v19, 0x0

    goto :goto_102

    .line 187
    :cond_b7
    const-wide/16 v15, 0x2

    cmp-long v2, v11, v15

    if-nez v2, :cond_fe

    .line 188
    aget v2, v7, v4

    filled-new-array {v2}, [I

    move-result-object v2

    .line 189
    :goto_c3
    aget v3, v2, v4

    if-ge v3, v10, :cond_f9

    .line 190
    invoke-static {v0, v2, v10}, Ldev/flexy/squarewidgets/Grid;->varint([B[II)J

    move-result-wide v11

    .line 191
    const-wide/16 v19, 0x0

    cmp-long v3, v11, v19

    if-gez v3, :cond_d4

    const-wide/16 v17, 0x7

    goto :goto_102

    .line 192
    :cond_d4
    ushr-long v23, v11, v9

    const-wide/16 v25, 0x3

    cmp-long v3, v23, v25

    if-nez v3, :cond_ec

    const-wide/16 v17, 0x7

    and-long v23, v11, v17

    cmp-long v3, v23, v19

    if-nez v3, :cond_ec

    .line 193
    invoke-static {v0, v2, v10}, Ldev/flexy/squarewidgets/Grid;->varint([B[II)J

    move-result-wide v2

    long-to-int v6, v2

    .line 194
    const-wide/16 v17, 0x7

    goto :goto_102

    .line 196
    :cond_ec
    const-wide/16 v17, 0x7

    and-long v11, v11, v17

    long-to-int v3, v11

    invoke-static {v0, v2, v10, v3}, Ldev/flexy/squarewidgets/Grid;->skip([B[III)Z

    move-result v3

    if-nez v3, :cond_f8

    goto :goto_102

    .line 197
    :cond_f8
    goto :goto_c3

    .line 189
    :cond_f9
    const-wide/16 v17, 0x7

    const-wide/16 v19, 0x0

    goto :goto_102

    .line 187
    :cond_fe
    const-wide/16 v17, 0x7

    const-wide/16 v19, 0x0

    .line 199
    :goto_102
    aput v10, v7, v4

    goto :goto_110

    .line 200
    :cond_105
    move-wide v13, v10

    const-wide/16 v17, 0x7

    long-to-int v2, v2

    invoke-static {v0, v7, v5, v2}, Ldev/flexy/squarewidgets/Grid;->skip([B[III)Z

    move-result v2

    if-nez v2, :cond_110

    .line 201
    goto :goto_119

    .line 200
    :cond_110
    :goto_110
    nop

    .line 203
    move-wide v10, v13

    move-object/from16 v3, v21

    const/4 v2, 0x1

    goto/16 :goto_55

    .line 177
    :cond_117
    move-object/from16 v21, v3

    .line 204
    :cond_119
    :goto_119
    if-eqz v8, :cond_120

    if-ltz v6, :cond_120

    return v6

    .line 173
    :cond_11e
    move-object/from16 v21, v3

    .line 206
    :cond_120
    aput v5, v21, v4

    .line 207
    move-object/from16 v3, v21

    const/4 v2, 0x1

    goto/16 :goto_a

    .line 171
    :cond_127
    :goto_127
    return v6

    .line 208
    :cond_128
    return v6
.end method

.method private static skip([B[III)Z
    .registers 10

    .line 212
    const-wide/16 v0, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez p3, :cond_11

    invoke-static {p0, p1, p2}, Ldev/flexy/squarewidgets/Grid;->varint([B[II)J

    move-result-wide p0

    cmp-long p0, p0, v0

    if-ltz p0, :cond_f

    goto :goto_10

    :cond_f
    move v2, v3

    :goto_10
    return v2

    .line 213
    :cond_11
    if-ne p3, v2, :cond_1a

    aget p0, p1, v3

    add-int/lit8 p0, p0, 0x8

    aput p0, p1, v3

    goto :goto_37

    .line 214
    :cond_1a
    const/4 v4, 0x5

    if-ne p3, v4, :cond_24

    aget p0, p1, v3

    add-int/lit8 p0, p0, 0x4

    aput p0, p1, v3

    goto :goto_37

    .line 215
    :cond_24
    const/4 v4, 0x2

    if-ne p3, v4, :cond_3e

    .line 216
    invoke-static {p0, p1, p2}, Ldev/flexy/squarewidgets/Grid;->varint([B[II)J

    move-result-wide v4

    .line 217
    cmp-long p0, v4, v0

    if-gez p0, :cond_30

    return v3

    .line 218
    :cond_30
    aget p0, p1, v3

    long-to-int p3, v4

    add-int/2addr p0, p3

    aput p0, p1, v3

    .line 219
    nop

    .line 220
    :goto_37
    aget p0, p1, v3

    if-gt p0, p2, :cond_3c

    goto :goto_3d

    :cond_3c
    move v2, v3

    :goto_3d
    return v2

    .line 219
    :cond_3e
    return v3
.end method

.method private static varint([B[II)J
    .registers 10

    .line 224
    nop

    .line 225
    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    move v3, v2

    :goto_5
    const/16 v4, 0x40

    const-wide/16 v5, -0x1

    if-ge v3, v4, :cond_27

    .line 226
    aget v4, p1, v2

    if-lt v4, p2, :cond_10

    return-wide v5

    .line 227
    :cond_10
    aget v4, p1, v2

    add-int/lit8 v5, v4, 0x1

    aput v5, p1, v2

    aget-byte v4, p0, v4

    and-int/lit16 v4, v4, 0xff

    .line 228
    and-int/lit8 v5, v4, 0x7f

    int-to-long v5, v5

    shl-long/2addr v5, v3

    or-long/2addr v0, v5

    .line 229
    and-int/lit16 v4, v4, 0x80

    if-nez v4, :cond_24

    return-wide v0

    .line 225
    :cond_24
    add-int/lit8 v3, v3, 0x7

    goto :goto_5

    .line 231
    :cond_27
    return-wide v5
.end method
