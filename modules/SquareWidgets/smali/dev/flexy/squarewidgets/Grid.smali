.class final Ldev/flexy/squarewidgets/Grid;
.super Ljava/lang/Object;
.source "Grid.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/flexy/squarewidgets/Grid$State;,
        Ldev/flexy/squarewidgets/Grid$WidgetName;,
        Ldev/flexy/squarewidgets/Grid$Tally;,
        Ldev/flexy/squarewidgets/Grid$Relayout;
    }
.end annotation


# static fields
.field private static final CAPS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Object;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private static final COL_PITCH:I = 0x0

.field private static final DEFAULT_MARGIN:F = 0.04f

.field private static final DOCK_PITCH_3:I = 0x4

.field private static final DOCK_PITCH_4:I = 0x5

.field private static final DOCK_Y:I = 0x6

.field private static final FIRST_COL:I = 0x2

.field private static final FIRST_ROW:I = 0x3

.field private static final HOOKED_CLASSES:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Class<",
            "*>;>;"
        }
    .end annotation
.end field

.field private static final HOOKED_METHODS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/reflect/Method;",
            ">;"
        }
    .end annotation
.end field

.field private static final ICON_LARGE:F = 0.1872f

.field private static final KEEP_SIZE:Lde/robv/android/xposed/XC_MethodHook;

.field private static final LABEL_BASELINE:F = 0.0374f

.field private static final LABEL_CAP:F = 0.01912f

.field private static final LABEL_KEY:Ljava/lang/String; = "pref_icon_label_key"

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

.field private static final PENDING:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/view/View;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final RESET_MS:J = 0x7d0L

.field private static final RESET_SAMPLES:I = 0x6

.field private static final RESTYLE:Lde/robv/android/xposed/XC_MethodHook;

.field private static final ROW_PITCH:I = 0x1

.field private static final SCALED:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/view/View;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private static final SETTINGS:Ljava/lang/String; = "datastore/com.sec.android.app.launcher.common.prefs.preferences_pb"

.field private static final SIZE_CHECK_MS:J = 0x3e8L

.field private static final SIZE_KEY:Ljava/lang/String; = "pref_item_size_level_key"

.field private static final SIZE_METHOD:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/reflect/Method;",
            ">;"
        }
    .end annotation
.end field

.field private static final SMALL:[F

.field private static final SMALLER:Ldev/flexy/squarewidgets/Grid$Tally;

.field private static final STATE:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/widget/TextView;",
            "Ldev/flexy/squarewidgets/Grid$State;",
            ">;"
        }
    .end annotation
.end field

.field private static final TALLY:Ldev/flexy/squarewidgets/Grid$Tally;

.field private static final TRANSLATED:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/widget/TextView;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private static final WIDGET_LABEL_BASELINE:F = 0.0383f

.field private static final WIDGET_WIDE:F = 1.0204f

.field private static best:[F

.field private static bestSeenAt:J

.field private static grid:[F

.field private static labelFailed:Z

.field private static labelLogged:Z

.field private static labels:Z

.field private static scaleFailed:Z

.field private static scaleLogged:Z

.field private static sizeCheckedAt:J

.field private static sizeFileLength:J

.field private static sizeFileTime:J

.field private static sizeLevel:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 71
    const/4 v0, 0x7

    new-array v1, v0, [F

    fill-array-data v1, :array_80

    sput-object v1, Ldev/flexy/squarewidgets/Grid;->LARGE:[F

    .line 76
    new-array v0, v0, [F

    fill-array-data v0, :array_92

    sput-object v0, Ldev/flexy/squarewidgets/Grid;->SMALL:[F

    .line 89
    const-wide/16 v0, -0x3e8

    sput-wide v0, Ldev/flexy/squarewidgets/Grid;->sizeCheckedAt:J

    .line 90
    const-wide/16 v0, -0x1

    sput-wide v0, Ldev/flexy/squarewidgets/Grid;->sizeFileTime:J

    .line 91
    sput-wide v0, Ldev/flexy/squarewidgets/Grid;->sizeFileLength:J

    .line 93
    const/4 v0, -0x1

    sput v0, Ldev/flexy/squarewidgets/Grid;->sizeLevel:I

    .line 95
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/squarewidgets/Grid;->labels:Z

    .line 96
    sget-object v0, Ldev/flexy/squarewidgets/Grid;->LARGE:[F

    sput-object v0, Ldev/flexy/squarewidgets/Grid;->grid:[F

    .line 107
    new-instance v0, Ldev/flexy/squarewidgets/Grid$Tally;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ldev/flexy/squarewidgets/Grid$Tally;-><init>(Ldev/flexy/squarewidgets/Grid$1;)V

    sput-object v0, Ldev/flexy/squarewidgets/Grid;->TALLY:Ldev/flexy/squarewidgets/Grid$Tally;

    .line 108
    new-instance v0, Ldev/flexy/squarewidgets/Grid$Tally;

    invoke-direct {v0, v1}, Ldev/flexy/squarewidgets/Grid$Tally;-><init>(Ldev/flexy/squarewidgets/Grid$1;)V

    sput-object v0, Ldev/flexy/squarewidgets/Grid;->SMALLER:Ldev/flexy/squarewidgets/Grid$Tally;

    .line 110
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Ldev/flexy/squarewidgets/Grid;->PAGES:Ljava/util/Map;

    .line 119
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Ldev/flexy/squarewidgets/Grid;->STATE:Ljava/util/Map;

    .line 120
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Ldev/flexy/squarewidgets/Grid;->TRANSLATED:Ljava/util/Map;

    .line 121
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Ldev/flexy/squarewidgets/Grid;->PENDING:Ljava/util/Map;

    .line 124
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Ldev/flexy/squarewidgets/Grid;->SCALED:Ljava/util/Map;

    .line 127
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Ldev/flexy/squarewidgets/Grid;->CAPS:Ljava/util/Map;

    .line 128
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Ldev/flexy/squarewidgets/Grid;->HOOKED_CLASSES:Ljava/util/Set;

    .line 129
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Ldev/flexy/squarewidgets/Grid;->HOOKED_METHODS:Ljava/util/Set;

    .line 130
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Ldev/flexy/squarewidgets/Grid;->SIZE_METHOD:Ljava/util/Map;

    .line 587
    new-instance v0, Ldev/flexy/squarewidgets/Grid$1;

    invoke-direct {v0}, Ldev/flexy/squarewidgets/Grid$1;-><init>()V

    sput-object v0, Ldev/flexy/squarewidgets/Grid;->KEEP_SIZE:Lde/robv/android/xposed/XC_MethodHook;

    .line 600
    new-instance v0, Ldev/flexy/squarewidgets/Grid$2;

    invoke-direct {v0}, Ldev/flexy/squarewidgets/Grid$2;-><init>()V

    sput-object v0, Ldev/flexy/squarewidgets/Grid;->RESTYLE:Lde/robv/android/xposed/XC_MethodHook;

    return-void

    :array_80
    .array-data 4
        0x3e71c433    # 0.2361f
        0x3e715b57    # 0.2357f
        0x3e1559b4    # 0.14585f
        0x3dd0e560    # 0.102f
        0x3e645a1d    # 0.223f
        0x3e645a1d    # 0.223f
        0x3f6c5d64    # 0.9233f
    .end array-data

    :array_92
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

    .line 134
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 135
    return-void
.end method

.method static synthetic access$1000(Landroid/view/View;Landroid/view/View;)F
    .registers 2

    .line 64
    invoke-static {p0, p1}, Ldev/flexy/squarewidgets/Grid;->topIn(Landroid/view/View;Landroid/view/View;)F

    move-result p0

    return p0
.end method

.method static synthetic access$1100()Ljava/util/Map;
    .registers 1

    .line 64
    sget-object v0, Ldev/flexy/squarewidgets/Grid;->TRANSLATED:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$200()Ljava/util/Map;
    .registers 1

    .line 64
    sget-object v0, Ldev/flexy/squarewidgets/Grid;->STATE:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$300()Z
    .registers 1

    .line 64
    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->iosLabels()Z

    move-result v0

    return v0
.end method

.method static synthetic access$400(Landroid/widget/TextView;Ldev/flexy/squarewidgets/Grid$State;)V
    .registers 2

    .line 64
    invoke-static {p0, p1}, Ldev/flexy/squarewidgets/Grid;->keepOneUi(Landroid/widget/TextView;Ldev/flexy/squarewidgets/Grid$State;)V

    return-void
.end method

.method static synthetic access$500(Landroid/widget/TextView;Ldev/flexy/squarewidgets/Grid$State;)V
    .registers 2

    .line 64
    invoke-static {p0, p1}, Ldev/flexy/squarewidgets/Grid;->applyOurs(Landroid/widget/TextView;Ldev/flexy/squarewidgets/Grid$State;)V

    return-void
.end method

.method static synthetic access$600()Z
    .registers 1

    .line 64
    sget-boolean v0, Ldev/flexy/squarewidgets/Grid;->labelFailed:Z

    return v0
.end method

.method static synthetic access$602(Z)Z
    .registers 1

    .line 64
    sput-boolean p0, Ldev/flexy/squarewidgets/Grid;->labelFailed:Z

    return p0
.end method

.method static synthetic access$700()Ljava/util/Map;
    .registers 1

    .line 64
    sget-object v0, Ldev/flexy/squarewidgets/Grid;->PENDING:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$800(Landroid/view/View;)Landroid/widget/TextView;
    .registers 1

    .line 64
    invoke-static {p0}, Ldev/flexy/squarewidgets/Grid;->widgetName(Landroid/view/View;)Landroid/widget/TextView;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$900(Landroid/view/View;I)Landroid/view/View;
    .registers 2

    .line 64
    invoke-static {p0, p1}, Ldev/flexy/squarewidgets/Grid;->widgetIn(Landroid/view/View;I)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method private static applyOurs(Landroid/widget/TextView;Ldev/flexy/squarewidgets/Grid$State;)V
    .registers 6

    .line 527
    iget v0, p1, Ldev/flexy/squarewidgets/Grid$State;->size:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    const/4 v2, 0x0

    if-lez v0, :cond_1e

    invoke-virtual {p0}, Landroid/widget/TextView;->getTextSize()F

    move-result v0

    iget v3, p1, Ldev/flexy/squarewidgets/Grid$State;->size:F

    sub-float/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v3, 0x3f000000    # 0.5f

    cmpl-float v0, v0, v3

    if-ltz v0, :cond_1e

    .line 528
    iget v0, p1, Ldev/flexy/squarewidgets/Grid$State;->size:F

    invoke-virtual {p0, v2, v0}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 530
    :cond_1e
    invoke-virtual {p0}, Landroid/widget/TextView;->getShadowRadius()F

    move-result v0

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_29

    invoke-virtual {p0, v1, v1, v1, v2}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 531
    :cond_29
    invoke-virtual {p0}, Landroid/widget/TextView;->getMaxLines()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_33

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 532
    :cond_33
    invoke-virtual {p0}, Landroid/widget/TextView;->getEllipsize()Landroid/text/TextUtils$TruncateAt;

    move-result-object v0

    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    if-eq v0, v1, :cond_40

    sget-object v0, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 533
    :cond_40
    iget v0, p1, Ldev/flexy/squarewidgets/Grid$State;->pad:I

    const/high16 v1, -0x80000000

    if-eq v0, v1, :cond_53

    invoke-virtual {p0}, Landroid/widget/TextView;->getCompoundDrawablePadding()I

    move-result v0

    iget v1, p1, Ldev/flexy/squarewidgets/Grid$State;->pad:I

    if-eq v0, v1, :cond_53

    .line 534
    iget p1, p1, Ldev/flexy/squarewidgets/Grid$State;->pad:I

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    .line 536
    :cond_53
    return-void
.end method

.method private static capRatio(Landroid/graphics/Paint;)F
    .registers 7

    .line 621
    invoke-virtual {p0}, Landroid/graphics/Paint;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v0

    .line 622
    if-eqz v0, :cond_7

    goto :goto_9

    :cond_7
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    .line 623
    :goto_9
    sget-object v1, Ldev/flexy/squarewidgets/Grid;->CAPS:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    .line 624
    if-eqz v1, :cond_18

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result p0

    return p0

    .line 625
    :cond_18
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, p0}, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V

    .line 626
    const/high16 p0, 0x43480000    # 200.0f

    invoke-virtual {v1, p0}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 627
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    .line 628
    const/4 v3, 0x0

    const/4 v4, 0x1

    const-string v5, "H"

    invoke-virtual {v1, v5, v3, v4, v2}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 629
    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v1

    const v3, 0x3f347ae1    # 0.705f

    if-lez v1, :cond_3e

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, p0

    goto :goto_3f

    :cond_3e
    move v1, v3

    .line 630
    :goto_3f
    const p0, 0x3ecccccd    # 0.4f

    cmpg-float p0, v1, p0

    if-ltz p0, :cond_4f

    const p0, 0x3f733333    # 0.95f

    cmpl-float p0, v1, p0

    if-lez p0, :cond_4e

    goto :goto_4f

    :cond_4e
    move v3, v1

    .line 631
    :cond_4f
    :goto_4f
    sget-object p0, Ldev/flexy/squarewidgets/Grid;->CAPS:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-interface {p0, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 632
    return v3
.end method

.method static child(Landroid/view/View;[F)[F
    .registers 9

    .line 363
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 364
    instance-of v1, v0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_11

    sget-object v1, Ldev/flexy/squarewidgets/Grid;->PAGES:Ljava/util/Map;

    check-cast v0, Landroid/view/ViewGroup;

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 365
    :cond_11
    const/4 v0, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz p1, :cond_33

    array-length v4, p1

    if-lt v4, v0, :cond_33

    aget v4, p1, v3

    cmpl-float v4, v4, v1

    if-lez v4, :cond_33

    .line 366
    invoke-static {p0, v1, v2}, Ldev/flexy/squarewidgets/Grid;->picture(Landroid/view/View;FI)[F

    move-result-object v4

    .line 367
    if-eqz v4, :cond_33

    aget v5, v4, v2

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    aget v4, v4, v3

    aget v6, p1, v2

    invoke-static {v5, v4, v6}, Ldev/flexy/squarewidgets/Grid;->sample(IFF)V

    .line 369
    :cond_33
    sget-object v4, Ldev/flexy/squarewidgets/Grid;->best:[F

    .line 370
    if-eqz v4, :cond_38

    goto :goto_39

    :cond_38
    move-object v4, p1

    .line 372
    :goto_39
    if-eqz p1, :cond_48

    :try_start_3b
    array-length v5, p1

    if-lt v5, v0, :cond_48

    aget p1, p1, v3

    cmpl-float p1, p1, v1

    if-lez p1, :cond_48

    move v2, v3

    goto :goto_48

    .line 373
    :catchall_46
    move-exception p1

    goto :goto_4c

    .line 372
    :cond_48
    :goto_48
    invoke-static {p0, v4, v2}, Ldev/flexy/squarewidgets/Grid;->scaleIcon(Landroid/view/View;[FZ)V
    :try_end_4b
    .catchall {:try_start_3b .. :try_end_4b} :catchall_46

    .line 378
    goto :goto_57

    .line 374
    :goto_4c
    sget-boolean v0, Ldev/flexy/squarewidgets/Grid;->scaleFailed:Z

    if-nez v0, :cond_57

    .line 375
    sput-boolean v3, Ldev/flexy/squarewidgets/Grid;->scaleFailed:Z

    .line 376
    const-string v0, "1.35: icon size"

    invoke-static {v0, p1}, Ldev/flexy/squarewidgets/Entry;->access$100(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 380
    :cond_57
    :goto_57
    :try_start_57
    invoke-static {p0, v4}, Ldev/flexy/squarewidgets/Grid;->label(Landroid/view/View;[F)V
    :try_end_5a
    .catchall {:try_start_57 .. :try_end_5a} :catchall_5b

    .line 386
    goto :goto_67

    .line 381
    :catchall_5b
    move-exception p1

    .line 382
    sget-boolean v0, Ldev/flexy/squarewidgets/Grid;->labelFailed:Z

    if-nez v0, :cond_67

    .line 383
    sput-boolean v3, Ldev/flexy/squarewidgets/Grid;->labelFailed:Z

    .line 384
    const-string v0, "1.33: app name"

    invoke-static {v0, p1}, Ldev/flexy/squarewidgets/Entry;->access$100(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 387
    :cond_67
    :goto_67
    invoke-static {v4, p0}, Ldev/flexy/squarewidgets/Grid;->iosIcon([FLandroid/view/View;)[F

    move-result-object p0

    return-object p0
.end method

.method static colPitch()F
    .registers 2

    .line 138
    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->grid()[F

    move-result-object v0

    const/4 v1, 0x0

    aget v0, v0, v1

    return v0
.end method

.method static dockPitch3()F
    .registers 2

    .line 154
    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->grid()[F

    move-result-object v0

    const/4 v1, 0x4

    aget v0, v0, v1

    return v0
.end method

.method static dockPitch4()F
    .registers 2

    .line 158
    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->grid()[F

    move-result-object v0

    const/4 v1, 0x5

    aget v0, v0, v1

    return v0
.end method

.method static dockY()F
    .registers 2

    .line 162
    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->grid()[F

    move-result-object v0

    const/4 v1, 0x6

    aget v0, v0, v1

    return v0
.end method

.method private static docks(Landroid/view/View;I)V
    .registers 5

    .line 867
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "HotseatCellLayout"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 868
    new-instance p1, Ldev/flexy/squarewidgets/Grid$Relayout;

    invoke-direct {p1, p0}, Ldev/flexy/squarewidgets/Grid$Relayout;-><init>(Landroid/view/View;)V

    invoke-virtual {p0, p1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 869
    return-void

    .line 871
    :cond_19
    const/16 v0, 0xe

    if-ge p1, v0, :cond_38

    instance-of v0, p0, Landroid/view/ViewGroup;

    if-nez v0, :cond_22

    goto :goto_38

    .line 872
    :cond_22
    check-cast p0, Landroid/view/ViewGroup;

    .line 873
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

    .line 874
    :cond_37
    return-void

    .line 871
    :cond_38
    :goto_38
    return-void
.end method

.method private static varargs find(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/reflect/Method;"
        }
    .end annotation

    .line 564
    nop

    :goto_1
    if-eqz p0, :cond_16

    const-class v0, Landroid/widget/TextView;

    if-eq p0, v0, :cond_16

    .line 566
    :try_start_7
    invoke-virtual {p0, p1, p2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 567
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_f
    .catch Ljava/lang/NoSuchMethodException; {:try_start_7 .. :try_end_f} :catch_10

    .line 568
    return-object v0

    .line 569
    :catch_10
    move-exception v0

    .line 564
    invoke-virtual {p0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object p0

    goto :goto_1

    .line 573
    :cond_16
    const/4 p0, 0x0

    return-object p0
.end method

.method static firstCol()F
    .registers 2

    .line 146
    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->grid()[F

    move-result-object v0

    const/4 v1, 0x2

    aget v0, v0, v1

    return v0
.end method

.method static firstRow()F
    .registers 2

    .line 150
    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->grid()[F

    move-result-object v0

    const/4 v1, 0x3

    aget v0, v0, v1

    return v0
.end method

.method private static grid()[F
    .registers 8

    .line 167
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 168
    sget-wide v2, Ldev/flexy/squarewidgets/Grid;->sizeCheckedAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x3e8

    cmp-long v2, v2, v4

    if-gez v2, :cond_11

    sget-object v0, Ldev/flexy/squarewidgets/Grid;->grid:[F

    return-object v0

    .line 169
    :cond_11
    sput-wide v0, Ldev/flexy/squarewidgets/Grid;->sizeCheckedAt:J

    .line 170
    sget v0, Ldev/flexy/squarewidgets/Grid;->sizeLevel:I

    .line 171
    sget-boolean v1, Ldev/flexy/squarewidgets/Grid;->labels:Z

    .line 172
    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->readSize()I

    move-result v2

    sput v2, Ldev/flexy/squarewidgets/Grid;->sizeLevel:I

    .line 173
    sget v2, Ldev/flexy/squarewidgets/Grid;->sizeLevel:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2a

    sget v2, Ldev/flexy/squarewidgets/Grid;->sizeLevel:I

    if-ne v2, v3, :cond_27

    goto :goto_2a

    :cond_27
    sget-object v2, Ldev/flexy/squarewidgets/Grid;->LARGE:[F

    goto :goto_2c

    :cond_2a
    :goto_2a
    sget-object v2, Ldev/flexy/squarewidgets/Grid;->SMALL:[F

    .line 174
    :goto_2c
    sget-boolean v4, Ldev/flexy/squarewidgets/Grid;->labels:Z

    const/4 v5, 0x0

    if-eq v1, v4, :cond_57

    .line 175
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "1.33: One UI\'s app names "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-boolean v4, Ldev/flexy/squarewidgets/Grid;->labels:Z

    if-eqz v4, :cond_43

    const-string v4, "shown"

    goto :goto_45

    :cond_43
    const-string v4, "hidden"

    :goto_45
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v5}, Ldev/flexy/squarewidgets/Entry;->access$100(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 176
    sget-object v1, Ldev/flexy/squarewidgets/Grid;->grid:[F

    if-ne v2, v1, :cond_57

    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->layOutAgain()V

    .line 178
    :cond_57
    sget v1, Ldev/flexy/squarewidgets/Grid;->sizeLevel:I

    if-ne v0, v1, :cond_5f

    sget-object v0, Ldev/flexy/squarewidgets/Grid;->grid:[F

    if-eq v2, v0, :cond_b2

    .line 179
    :cond_5f
    sget-object v0, Ldev/flexy/squarewidgets/Grid;->grid:[F

    if-eq v2, v0, :cond_65

    move v0, v3

    goto :goto_66

    :cond_65
    const/4 v0, 0x0

    .line 180
    :goto_66
    sput-object v2, Ldev/flexy/squarewidgets/Grid;->grid:[F

    .line 181
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "1.32: One UI\'s icons "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v4, Ldev/flexy/squarewidgets/Grid;->sizeLevel:I

    const-string v6, "large"

    const-string v7, "small"

    if-nez v4, :cond_7d

    move-object v3, v7

    goto :goto_8d

    :cond_7d
    sget v4, Ldev/flexy/squarewidgets/Grid;->sizeLevel:I

    if-ne v4, v3, :cond_84

    const-string v3, "medium"

    goto :goto_8d

    .line 182
    :cond_84
    sget v3, Ldev/flexy/squarewidgets/Grid;->sizeLevel:I

    const/4 v4, 0x2

    if-ne v3, v4, :cond_8b

    move-object v3, v6

    goto :goto_8d

    :cond_8b
    const-string v3, "of unknown size"

    :goto_8d
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " -> iOS "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v3, Ldev/flexy/squarewidgets/Grid;->SMALL:[F

    if-ne v2, v3, :cond_9c

    move-object v6, v7

    :cond_9c
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "-icon grid"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 181
    invoke-static {v1, v5}, Ldev/flexy/squarewidgets/Entry;->access$100(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 184
    if-eqz v0, :cond_b2

    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->layOutAgain()V

    .line 186
    :cond_b2
    sget-object v0, Ldev/flexy/squarewidgets/Grid;->grid:[F

    return-object v0
.end method

.method private static hookClass(Ljava/lang/Class;)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .line 546
    sget-object v0, Ldev/flexy/squarewidgets/Grid;->HOOKED_CLASSES:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 547
    :cond_9
    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v0

    const-string v1, "setSizeWithHideOption"

    invoke-static {p0, v1, v0}, Ldev/flexy/squarewidgets/Grid;->find(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 548
    if-eqz v0, :cond_21

    .line 549
    sget-object v1, Ldev/flexy/squarewidgets/Grid;->SIZE_METHOD:Ljava/util/Map;

    invoke-interface {v1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 550
    sget-object v1, Ldev/flexy/squarewidgets/Grid;->KEEP_SIZE:Lde/robv/android/xposed/XC_MethodHook;

    invoke-static {v0, v1}, Ldev/flexy/squarewidgets/Grid;->hookOnce(Ljava/lang/reflect/Method;Lde/robv/android/xposed/XC_MethodHook;)V

    .line 552
    :cond_21
    const-string v0, "setItemStyle"

    const-string v1, "setStyleData"

    const-string v2, "setIconIntoPosition"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :goto_2d
    const/4 v3, 0x3

    if-ge v2, v3, :cond_67

    aget-object v3, v0, v2

    .line 553
    move-object v4, p0

    :goto_33
    if-eqz v4, :cond_64

    const-class v5, Landroid/widget/TextView;

    if-eq v4, v5, :cond_64

    .line 554
    invoke-virtual {v4}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v5

    array-length v6, v5

    move v7, v1

    :goto_3f
    if-ge v7, v6, :cond_5f

    aget-object v8, v5, v7

    .line 555
    invoke-virtual {v8}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5c

    invoke-virtual {v8}, Ljava/lang/reflect/Method;->getModifiers()I

    move-result v9

    invoke-static {v9}, Ljava/lang/reflect/Modifier;->isAbstract(I)Z

    move-result v9

    if-nez v9, :cond_5c

    .line 556
    sget-object v9, Ldev/flexy/squarewidgets/Grid;->RESTYLE:Lde/robv/android/xposed/XC_MethodHook;

    invoke-static {v8, v9}, Ldev/flexy/squarewidgets/Grid;->hookOnce(Ljava/lang/reflect/Method;Lde/robv/android/xposed/XC_MethodHook;)V

    .line 554
    :cond_5c
    add-int/lit8 v7, v7, 0x1

    goto :goto_3f

    .line 553
    :cond_5f
    invoke-virtual {v4}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v4

    goto :goto_33

    .line 552
    :cond_64
    add-int/lit8 v2, v2, 0x1

    goto :goto_2d

    .line 561
    :cond_67
    return-void
.end method

.method private static hookOnce(Ljava/lang/reflect/Method;Lde/robv/android/xposed/XC_MethodHook;)V
    .registers 4

    .line 577
    sget-object v0, Ldev/flexy/squarewidgets/Grid;->HOOKED_METHODS:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 579
    :cond_9
    :try_start_9
    invoke-static {p0, p1}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 580
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "1.33: app names kept in iOS\'s type in "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/reflect/Method;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "#"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 581
    invoke-virtual {p0}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 580
    const/4 v0, 0x0

    invoke-static {p1, v0}, Ldev/flexy/squarewidgets/Entry;->access$100(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_39
    .catchall {:try_start_9 .. :try_end_39} :catchall_3a

    .line 584
    goto :goto_51

    .line 582
    :catchall_3a
    move-exception p1

    .line 583
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "1.33: hook "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1}, Ldev/flexy/squarewidgets/Entry;->access$100(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 585
    :goto_51
    return-void
.end method

.method private static iconView(Landroid/view/View;I)Landroid/widget/TextView;
    .registers 7

    .line 637
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return-object v1

    .line 638
    :cond_8
    instance-of v0, p0, Landroid/widget/TextView;

    const/4 v2, 0x1

    if-eqz v0, :cond_19

    .line 639
    check-cast p0, Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/TextView;->getCompoundDrawables()[Landroid/graphics/drawable/Drawable;

    move-result-object p1

    aget-object p1, p1, v2

    .line 640
    if-eqz p1, :cond_18

    move-object v1, p0

    :cond_18
    return-object v1

    .line 642
    :cond_19
    const/4 v0, 0x3

    if-ge p1, v0, :cond_3b

    instance-of v0, p0, Landroid/view/ViewGroup;

    if-nez v0, :cond_21

    goto :goto_3b

    .line 643
    :cond_21
    check-cast p0, Landroid/view/ViewGroup;

    .line 644
    const/4 v0, 0x0

    :goto_24
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v0, v3, :cond_3a

    .line 645
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    add-int/lit8 v4, p1, 0x1

    invoke-static {v3, v4}, Ldev/flexy/squarewidgets/Grid;->iconView(Landroid/view/View;I)Landroid/widget/TextView;

    move-result-object v3

    .line 646
    if-eqz v3, :cond_37

    return-object v3

    .line 644
    :cond_37
    add-int/lit8 v0, v0, 0x1

    goto :goto_24

    .line 648
    :cond_3a
    return-object v1

    .line 642
    :cond_3b
    :goto_3b
    return-object v1
.end method

.method private static iosIcon([FLandroid/view/View;)[F
    .registers 6

    .line 309
    invoke-static {p0, p1}, Ldev/flexy/squarewidgets/Grid;->iosScale([FLandroid/view/View;)F

    move-result p1

    .line 310
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v0, p1, v0

    if-nez v0, :cond_b

    return-object p0

    .line 311
    :cond_b
    const/4 v0, 0x1

    aget v1, p0, v0

    mul-float/2addr v1, p1

    .line 312
    const/4 p1, 0x0

    aget v2, p0, p1

    aget p0, p0, v0

    sub-float/2addr p0, v1

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr p0, v3

    add-float/2addr v2, p0

    const/4 p0, 0x2

    new-array p0, p0, [F

    aput v2, p0, p1

    aput v1, p0, v0

    return-object p0
.end method

.method private static iosLabels()Z
    .registers 2

    .line 401
    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->grid()[F

    move-result-object v0

    sget-object v1, Ldev/flexy/squarewidgets/Grid;->SMALL:[F

    if-ne v0, v1, :cond_e

    sget-boolean v0, Ldev/flexy/squarewidgets/Grid;->labels:Z

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0
.end method

.method private static iosScale([FLandroid/view/View;)F
    .registers 6

    .line 317
    const/high16 v0, 0x3f800000    # 1.0f

    if-eqz p0, :cond_5f

    array-length v1, p0

    const/4 v2, 0x2

    if-lt v1, v2, :cond_5f

    const/4 v1, 0x1

    aget v2, p0, v1

    const/4 v3, 0x0

    cmpg-float v2, v2, v3

    if-lez v2, :cond_5f

    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->grid()[F

    move-result-object v2

    sget-object v3, Ldev/flexy/squarewidgets/Grid;->LARGE:[F

    if-eq v2, v3, :cond_19

    goto :goto_5f

    .line 318
    :cond_19
    if-eqz p1, :cond_20

    invoke-virtual {p1}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object p1

    goto :goto_21

    :cond_20
    const/4 p1, 0x0

    .line 319
    :goto_21
    if-eqz p1, :cond_5e

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v2

    if-lez v2, :cond_5e

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v2

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v3

    if-gt v2, v3, :cond_34

    goto :goto_5e

    .line 320
    :cond_34
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p1

    int-to-float p1, p1

    const v2, 0x3e3fb15b    # 0.1872f

    mul-float/2addr p1, v2

    aget p0, p0, v1

    div-float/2addr p1, p0

    .line 321
    const p0, 0x3f59999a    # 0.85f

    cmpg-float p0, p1, p0

    if-ltz p0, :cond_5d

    const p0, 0x3f8ccccd    # 1.1f

    cmpl-float p0, p1, p0

    if-gtz p0, :cond_5d

    sub-float p0, p1, v0

    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    const v1, 0x3b83126f    # 0.004f

    cmpg-float p0, p0, v1

    if-gez p0, :cond_5c

    goto :goto_5d

    .line 322
    :cond_5c
    return p1

    .line 321
    :cond_5d
    :goto_5d
    return v0

    .line 319
    :cond_5e
    :goto_5e
    return v0

    .line 317
    :cond_5f
    :goto_5f
    return v0
.end method

.method private static keepOneUi(Landroid/widget/TextView;Ldev/flexy/squarewidgets/Grid$State;)V
    .registers 5

    .line 511
    iget v0, p1, Ldev/flexy/squarewidgets/Grid$State;->size:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1e

    invoke-virtual {p0}, Landroid/widget/TextView;->getTextSize()F

    move-result v0

    iget v2, p1, Ldev/flexy/squarewidgets/Grid$State;->size:F

    sub-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v2, 0x3f000000    # 0.5f

    cmpl-float v0, v0, v2

    if-ltz v0, :cond_1e

    invoke-virtual {p0}, Landroid/widget/TextView;->getTextSize()F

    move-result v0

    iput v0, p1, Ldev/flexy/squarewidgets/Grid$State;->oneUiSize:F

    .line 512
    :cond_1e
    iget v0, p1, Ldev/flexy/squarewidgets/Grid$State;->pad:I

    const/high16 v2, -0x80000000

    if-eq v0, v2, :cond_32

    invoke-virtual {p0}, Landroid/widget/TextView;->getCompoundDrawablePadding()I

    move-result v0

    iget v2, p1, Ldev/flexy/squarewidgets/Grid$State;->pad:I

    if-eq v0, v2, :cond_32

    .line 513
    invoke-virtual {p0}, Landroid/widget/TextView;->getCompoundDrawablePadding()I

    move-result v0

    iput v0, p1, Ldev/flexy/squarewidgets/Grid$State;->oneUiPad:I

    .line 515
    :cond_32
    invoke-virtual {p0}, Landroid/widget/TextView;->getShadowRadius()F

    move-result v0

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_52

    .line 516
    invoke-virtual {p0}, Landroid/widget/TextView;->getShadowRadius()F

    move-result v0

    iput v0, p1, Ldev/flexy/squarewidgets/Grid$State;->shadowRadius:F

    .line 517
    invoke-virtual {p0}, Landroid/widget/TextView;->getShadowDx()F

    move-result v0

    iput v0, p1, Ldev/flexy/squarewidgets/Grid$State;->shadowDx:F

    .line 518
    invoke-virtual {p0}, Landroid/widget/TextView;->getShadowDy()F

    move-result v0

    iput v0, p1, Ldev/flexy/squarewidgets/Grid$State;->shadowDy:F

    .line 519
    invoke-virtual {p0}, Landroid/widget/TextView;->getShadowColor()I

    move-result v0

    iput v0, p1, Ldev/flexy/squarewidgets/Grid$State;->shadowColor:I

    .line 521
    :cond_52
    invoke-virtual {p0}, Landroid/widget/TextView;->getMaxLines()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_5f

    invoke-virtual {p0}, Landroid/widget/TextView;->getMaxLines()I

    move-result v0

    iput v0, p1, Ldev/flexy/squarewidgets/Grid$State;->maxLines:I

    .line 522
    :cond_5f
    invoke-virtual {p0}, Landroid/widget/TextView;->getEllipsize()Landroid/text/TextUtils$TruncateAt;

    move-result-object v0

    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    if-eq v0, v1, :cond_6d

    invoke-virtual {p0}, Landroid/widget/TextView;->getEllipsize()Landroid/text/TextUtils$TruncateAt;

    move-result-object p0

    iput-object p0, p1, Ldev/flexy/squarewidgets/Grid$State;->ellipsize:Landroid/text/TextUtils$TruncateAt;

    .line 523
    :cond_6d
    return-void
.end method

.method private static label(Landroid/view/View;[F)V
    .registers 8

    .line 410
    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v0

    .line 411
    if-eqz v0, :cond_c1

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v1

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v2

    if-gt v1, v2, :cond_12

    goto/16 :goto_c1

    .line 412
    :cond_12
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    .line 413
    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->iosLabels()Z

    move-result v1

    .line 414
    const/4 v2, 0x0

    invoke-static {p0, v2}, Ldev/flexy/squarewidgets/Grid;->widgetIn(Landroid/view/View;I)Landroid/view/View;

    move-result-object v3

    .line 415
    if-eqz v3, :cond_47

    .line 416
    invoke-static {p0}, Ldev/flexy/squarewidgets/Grid;->widgetName(Landroid/view/View;)Landroid/widget/TextView;

    move-result-object p1

    .line 417
    if-eqz p1, :cond_46

    .line 418
    invoke-static {p1, v1, v0}, Ldev/flexy/squarewidgets/Grid;->style(Landroid/widget/TextView;ZI)Z

    .line 419
    if-nez v1, :cond_34

    sget-object v0, Ldev/flexy/squarewidgets/Grid;->TRANSLATED:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_46

    .line 420
    :cond_34
    sget-object p1, Ldev/flexy/squarewidgets/Grid;->PENDING:Ljava/util/Map;

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {p1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_46

    .line 421
    new-instance p1, Ldev/flexy/squarewidgets/Grid$WidgetName;

    invoke-direct {p1, p0}, Ldev/flexy/squarewidgets/Grid$WidgetName;-><init>(Landroid/view/View;)V

    invoke-virtual {p0, p1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 425
    :cond_46
    return-void

    .line 427
    :cond_47
    invoke-static {p0, v2}, Ldev/flexy/squarewidgets/Grid;->iconView(Landroid/view/View;I)Landroid/widget/TextView;

    move-result-object v3

    .line 428
    if-nez v3, :cond_4e

    return-void

    .line 429
    :cond_4e
    invoke-static {v3, v1, v0}, Ldev/flexy/squarewidgets/Grid;->style(Landroid/widget/TextView;ZI)Z

    move-result v1

    if-eqz v1, :cond_c0

    if-eqz p1, :cond_c0

    array-length v1, p1

    const/4 v4, 0x2

    if-ge v1, v4, :cond_5b

    goto :goto_c0

    .line 430
    :cond_5b
    invoke-virtual {v3}, Landroid/widget/TextView;->getCompoundDrawables()[Landroid/graphics/drawable/Drawable;

    move-result-object v1

    const/4 v4, 0x1

    aget-object v1, v1, v4

    .line 431
    if-eqz v1, :cond_bf

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v5

    invoke-virtual {v5}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_6f

    goto :goto_bf

    .line 432
    :cond_6f
    aget v2, p1, v2

    aget p1, p1, v4

    add-float/2addr v2, p1

    invoke-static {v3, p0}, Ldev/flexy/squarewidgets/Grid;->topIn(Landroid/view/View;Landroid/view/View;)F

    move-result p0

    sub-float/2addr v2, p0

    .line 433
    invoke-virtual {v3}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object p0

    invoke-virtual {p0}, Landroid/text/TextPaint;->getFontMetricsInt()Landroid/graphics/Paint$FontMetricsInt;

    move-result-object p0

    .line 434
    invoke-virtual {v3}, Landroid/widget/TextView;->getIncludeFontPadding()Z

    move-result p1

    if-eqz p1, :cond_8a

    iget p0, p0, Landroid/graphics/Paint$FontMetricsInt;->top:I

    goto :goto_8c

    :cond_8a
    iget p0, p0, Landroid/graphics/Paint$FontMetricsInt;->ascent:I

    :goto_8c
    neg-int p0, p0

    .line 435
    const p1, 0x3d1930be    # 0.0374f

    int-to-float v0, v0

    mul-float/2addr v0, p1

    add-float/2addr v2, v0

    invoke-virtual {v3}, Landroid/widget/TextView;->getPaddingTop()I

    move-result p1

    int-to-float p1, p1

    sub-float/2addr v2, p1

    .line 436
    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result p1

    int-to-float p1, p1

    sub-float/2addr v2, p1

    int-to-float p0, p0

    sub-float/2addr v2, p0

    .line 435
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result p0

    .line 437
    sget-object p1, Ldev/flexy/squarewidgets/Grid;->STATE:Ljava/util/Map;

    invoke-interface {p1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldev/flexy/squarewidgets/Grid$State;

    .line 438
    if-eqz p1, :cond_be

    .line 439
    iput p0, p1, Ldev/flexy/squarewidgets/Grid$State;->pad:I

    .line 440
    invoke-virtual {v3}, Landroid/widget/TextView;->getCompoundDrawablePadding()I

    move-result p1

    if-eq p1, p0, :cond_be

    invoke-virtual {v3, p0}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    .line 442
    :cond_be
    return-void

    .line 431
    :cond_bf
    :goto_bf
    return-void

    .line 429
    :cond_c0
    :goto_c0
    return-void

    .line 411
    :cond_c1
    :goto_c1
    return-void
.end method

.method private static layOutAgain()V
    .registers 3

    .line 852
    invoke-static {}, Ldev/flexy/squarewidgets/Entry;->access$700()Ljava/util/Map;

    move-result-object v0

    .line 853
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

    .line 854
    if-eqz v1, :cond_27

    new-instance v2, Ldev/flexy/squarewidgets/Grid$Relayout;

    invoke-direct {v2, v1}, Ldev/flexy/squarewidgets/Grid$Relayout;-><init>(Landroid/view/View;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 855
    :cond_27
    goto :goto_11

    .line 856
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

    .line 857
    if-eqz v1, :cond_57

    .line 858
    new-instance v2, Ldev/flexy/squarewidgets/Grid$Relayout;

    invoke-direct {v2, v1}, Ldev/flexy/squarewidgets/Grid$Relayout;-><init>(Landroid/view/View;)V

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->post(Ljava/lang/Runnable;)Z

    .line 859
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getRootView()Landroid/view/View;

    move-result-object v1

    .line 860
    if-eqz v1, :cond_57

    const/4 v2, 0x0

    invoke-static {v1, v2}, Ldev/flexy/squarewidgets/Grid;->docks(Landroid/view/View;I)V

    .line 862
    :cond_57
    goto :goto_37

    .line 863
    :cond_58
    return-void
.end method

.method static metrics(Landroid/view/ViewGroup;Landroid/view/View;)[F
    .registers 3

    .line 299
    sget-object v0, Ldev/flexy/squarewidgets/Grid;->best:[F

    .line 300
    if-eqz v0, :cond_9

    invoke-static {v0, p1}, Ldev/flexy/squarewidgets/Grid;->iosIcon([FLandroid/view/View;)[F

    move-result-object p0

    goto :goto_d

    :cond_9
    invoke-static {p0, p1}, Ldev/flexy/squarewidgets/Entry;->access$1200(Landroid/view/ViewGroup;Landroid/view/View;)[F

    move-result-object p0

    :goto_d
    return-object p0
.end method

.method private static picture(Landroid/view/View;FI)[F
    .registers 9

    .line 834
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return-object v1

    .line 835
    :cond_8
    instance-of v0, p0, Landroid/widget/TextView;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_3c

    .line 836
    move-object p2, p0

    check-cast p2, Landroid/widget/TextView;

    invoke-virtual {p2}, Landroid/widget/TextView;->getCompoundDrawables()[Landroid/graphics/drawable/Drawable;

    move-result-object p2

    aget-object p2, p2, v3

    .line 837
    if-eqz p2, :cond_3b

    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_24

    goto :goto_3b

    .line 838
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

    .line 837
    :cond_3b
    :goto_3b
    return-object v1

    .line 840
    :cond_3c
    const/4 v0, 0x3

    if-ge p2, v0, :cond_64

    instance-of v0, p0, Landroid/view/ViewGroup;

    if-nez v0, :cond_44

    goto :goto_64

    .line 841
    :cond_44
    check-cast p0, Landroid/view/ViewGroup;

    .line 842
    nop

    :goto_47
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-ge v2, v0, :cond_63

    .line 843
    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 844
    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v4

    int-to-float v4, v4

    add-float/2addr v4, p1

    add-int/lit8 v5, p2, 0x1

    invoke-static {v0, v4, v5}, Ldev/flexy/squarewidgets/Grid;->picture(Landroid/view/View;FI)[F

    move-result-object v0

    .line 845
    if-eqz v0, :cond_60

    return-object v0

    .line 842
    :cond_60
    add-int/lit8 v2, v2, 0x1

    goto :goto_47

    .line 847
    :cond_63
    return-object v1

    .line 840
    :cond_64
    :goto_64
    return-object v1
.end method

.method private static readSize()I
    .registers 12

    .line 191
    const/4 v0, -0x1

    :try_start_1
    const-string v1, "android.app.ActivityThread"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "currentApplication"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    .line 192
    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-virtual {v1, v4, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/Context;

    .line 193
    if-nez v1, :cond_1e

    sget v0, Ldev/flexy/squarewidgets/Grid;->sizeLevel:I

    return v0

    .line 194
    :cond_1e
    new-instance v2, Ljava/io/File;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v4, "datastore/com.sec.android.app.launcher.common.prefs.preferences_pb"

    invoke-direct {v2, v1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 195
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v1

    const/4 v4, 0x1

    if-nez v1, :cond_33

    .line 196
    sput-boolean v4, Ldev/flexy/squarewidgets/Grid;->labels:Z

    .line 197
    return v0

    .line 199
    :cond_33
    invoke-virtual {v2}, Ljava/io/File;->lastModified()J

    move-result-wide v5

    .line 200
    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v7

    .line 201
    sget-wide v9, Ldev/flexy/squarewidgets/Grid;->sizeFileTime:J

    cmp-long v1, v5, v9

    if-nez v1, :cond_4a

    sget-wide v9, Ldev/flexy/squarewidgets/Grid;->sizeFileLength:J

    cmp-long v1, v7, v9

    if-nez v1, :cond_4a

    sget v0, Ldev/flexy/squarewidgets/Grid;->sizeLevel:I

    return v0

    .line 202
    :cond_4a
    const-wide/32 v9, 0x100000

    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v9

    long-to-int v1, v9

    new-array v9, v1, [B

    .line 203
    nop

    .line 204
    new-instance v10, Ljava/io/FileInputStream;

    invoke-direct {v10, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_5a
    .catchall {:try_start_1 .. :try_end_5a} :catchall_9b

    move v2, v3

    .line 206
    :goto_5b
    if-ge v2, v1, :cond_71

    sub-int v11, v1, v2

    :try_start_5f
    invoke-virtual {v10, v9, v2, v11}, Ljava/io/InputStream;->read([BII)I

    move-result v11
    :try_end_63
    .catchall {:try_start_5f .. :try_end_63} :catchall_67

    if-lez v11, :cond_71

    add-int/2addr v2, v11

    goto :goto_5b

    .line 204
    :catchall_67
    move-exception v1

    :try_start_68
    invoke-virtual {v10}, Ljava/io/InputStream;->close()V
    :try_end_6b
    .catchall {:try_start_68 .. :try_end_6b} :catchall_6c

    goto :goto_70

    :catchall_6c
    move-exception v2

    :try_start_6d
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_70
    throw v1

    .line 207
    :cond_71
    invoke-virtual {v10}, Ljava/io/InputStream;->close()V

    .line 208
    sput-wide v5, Ldev/flexy/squarewidgets/Grid;->sizeFileTime:J

    .line 209
    sput-wide v7, Ldev/flexy/squarewidgets/Grid;->sizeFileLength:J

    .line 211
    const-string v1, "pref_icon_label_key"

    invoke-static {v9, v2, v1, v4}, Ldev/flexy/squarewidgets/Grid;->valueIn([BILjava/lang/String;I)J

    move-result-wide v5

    const-wide/16 v7, 0x0

    cmp-long v1, v5, v7

    if-eqz v1, :cond_85

    move v3, v4

    :cond_85
    sput-boolean v3, Ldev/flexy/squarewidgets/Grid;->labels:Z

    .line 212
    const-string v1, "pref_item_size_level_key"

    const/4 v3, 0x3

    invoke-static {v9, v2, v1, v3}, Ldev/flexy/squarewidgets/Grid;->valueIn([BILjava/lang/String;I)J

    move-result-wide v1

    .line 214
    cmp-long v3, v1, v7

    if-gez v3, :cond_93

    goto :goto_9a

    :cond_93
    const-wide/16 v3, 0x2

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0
    :try_end_99
    .catchall {:try_start_6d .. :try_end_99} :catchall_9b

    long-to-int v4, v0

    :goto_9a
    return v4

    .line 215
    :catchall_9b
    move-exception v1

    .line 216
    return v0
.end method

.method static rowPitch()F
    .registers 2

    .line 142
    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->grid()[F

    move-result-object v0

    const/4 v1, 0x1

    aget v0, v0, v1

    return v0
.end method

.method private static sample(IFF)V
    .registers 10

    .line 744
    if-gtz p0, :cond_3

    return-void

    .line 745
    :cond_3
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 746
    sub-float/2addr p2, p1

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    const/4 v2, 0x0

    invoke-static {v2, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 747
    sget-object v3, Ldev/flexy/squarewidgets/Grid;->TALLY:Ldev/flexy/squarewidgets/Grid$Tally;

    iget v3, v3, Ldev/flexy/squarewidgets/Grid$Tally;->tile:I

    const/4 v4, -0x1

    if-le p0, v3, :cond_22

    .line 748
    sget-object v3, Ldev/flexy/squarewidgets/Grid;->TALLY:Ldev/flexy/squarewidgets/Grid$Tally;

    invoke-virtual {v3, p0}, Ldev/flexy/squarewidgets/Grid$Tally;->restart(I)V

    .line 749
    sget-object v3, Ldev/flexy/squarewidgets/Grid;->SMALLER:Ldev/flexy/squarewidgets/Grid$Tally;

    invoke-virtual {v3, v4}, Ldev/flexy/squarewidgets/Grid$Tally;->restart(I)V

    .line 751
    :cond_22
    sget-object v3, Ldev/flexy/squarewidgets/Grid;->TALLY:Ldev/flexy/squarewidgets/Grid$Tally;

    iget v3, v3, Ldev/flexy/squarewidgets/Grid$Tally;->tile:I

    if-ne p0, v3, :cond_35

    .line 752
    sget-object p0, Ldev/flexy/squarewidgets/Grid;->TALLY:Ldev/flexy/squarewidgets/Grid$Tally;

    invoke-virtual {p0, p2, p1}, Ldev/flexy/squarewidgets/Grid$Tally;->add(IF)V

    .line 753
    sput-wide v0, Ldev/flexy/squarewidgets/Grid;->bestSeenAt:J

    .line 754
    sget-object p0, Ldev/flexy/squarewidgets/Grid;->SMALLER:Ldev/flexy/squarewidgets/Grid$Tally;

    invoke-virtual {p0, v4}, Ldev/flexy/squarewidgets/Grid$Tally;->restart(I)V

    goto :goto_6a

    .line 756
    :cond_35
    sget-object v3, Ldev/flexy/squarewidgets/Grid;->SMALLER:Ldev/flexy/squarewidgets/Grid$Tally;

    iget v3, v3, Ldev/flexy/squarewidgets/Grid$Tally;->tile:I

    if-le p0, v3, :cond_40

    sget-object v3, Ldev/flexy/squarewidgets/Grid;->SMALLER:Ldev/flexy/squarewidgets/Grid$Tally;

    invoke-virtual {v3, p0}, Ldev/flexy/squarewidgets/Grid$Tally;->restart(I)V

    .line 757
    :cond_40
    sget-object v3, Ldev/flexy/squarewidgets/Grid;->SMALLER:Ldev/flexy/squarewidgets/Grid$Tally;

    iget v3, v3, Ldev/flexy/squarewidgets/Grid$Tally;->tile:I

    if-ne p0, v3, :cond_4b

    sget-object p0, Ldev/flexy/squarewidgets/Grid;->SMALLER:Ldev/flexy/squarewidgets/Grid$Tally;

    invoke-virtual {p0, p2, p1}, Ldev/flexy/squarewidgets/Grid$Tally;->add(IF)V

    .line 758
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

    .line 759
    sget-object p0, Ldev/flexy/squarewidgets/Grid;->TALLY:Ldev/flexy/squarewidgets/Grid$Tally;

    sget-object p1, Ldev/flexy/squarewidgets/Grid;->SMALLER:Ldev/flexy/squarewidgets/Grid$Tally;

    invoke-virtual {p0, p1}, Ldev/flexy/squarewidgets/Grid$Tally;->copy(Ldev/flexy/squarewidgets/Grid$Tally;)V

    .line 760
    sget-object p0, Ldev/flexy/squarewidgets/Grid;->SMALLER:Ldev/flexy/squarewidgets/Grid$Tally;

    invoke-virtual {p0, v4}, Ldev/flexy/squarewidgets/Grid$Tally;->restart(I)V

    .line 761
    sput-wide v0, Ldev/flexy/squarewidgets/Grid;->bestSeenAt:J

    .line 764
    :cond_6a
    :goto_6a
    sget-object p0, Ldev/flexy/squarewidgets/Grid;->best:[F

    .line 765
    sget-object p1, Ldev/flexy/squarewidgets/Grid;->TALLY:Ldev/flexy/squarewidgets/Grid$Tally;

    invoke-virtual {p1}, Ldev/flexy/squarewidgets/Grid$Tally;->icon()[F

    move-result-object p1

    .line 766
    if-nez p1, :cond_75

    return-void

    .line 767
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

    .line 768
    :cond_94
    sput-object p1, Ldev/flexy/squarewidgets/Grid;->best:[F

    .line 769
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

    .line 770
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

    .line 771
    invoke-virtual {v0}, Ldev/flexy/squarewidgets/Grid$Tally;->margin()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    if-nez p0, :cond_de

    const-string p0, ""

    goto :goto_105

    .line 772
    :cond_de
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "; was top "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget v2, p0, v2

    .line 771
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget p0, p0, p2

    .line 772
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

    .line 769
    const/4 p1, 0x0

    invoke-static {p0, p1}, Ldev/flexy/squarewidgets/Entry;->access$100(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 773
    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->layOutAgain()V

    .line 775
    :cond_11a
    return-void
.end method

.method private static scaleIcon(Landroid/view/View;[FZ)V
    .registers 9

    .line 327
    const/high16 v0, 0x3f800000    # 1.0f

    if-eqz p2, :cond_9

    invoke-static {p1, p0}, Ldev/flexy/squarewidgets/Grid;->iosScale([FLandroid/view/View;)F

    move-result p2

    goto :goto_a

    :cond_9
    move p2, v0

    .line 328
    :goto_a
    sget-object v1, Ldev/flexy/squarewidgets/Grid;->SCALED:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    .line 329
    cmpl-float v2, p2, v0

    const v3, 0x3a83126f    # 0.001f

    if-nez v2, :cond_38

    .line 330
    if-eqz v1, :cond_37

    .line 331
    invoke-virtual {p0}, Landroid/view/View;->getScaleX()F

    move-result p1

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result p2

    sub-float/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    cmpg-float p1, p1, v3

    if-gez p1, :cond_32

    .line 332
    invoke-virtual {p0, v0}, Landroid/view/View;->setScaleX(F)V

    .line 333
    invoke-virtual {p0, v0}, Landroid/view/View;->setScaleY(F)V

    .line 335
    :cond_32
    sget-object p1, Ldev/flexy/squarewidgets/Grid;->SCALED:Ljava/util/Map;

    invoke-interface {p1, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 337
    :cond_37
    return-void

    .line 339
    :cond_38
    if-eqz v1, :cond_59

    invoke-virtual {p0}, Landroid/view/View;->getScaleX()F

    move-result v2

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v4

    sub-float/2addr v2, v4

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpl-float v2, v2, v3

    if-lez v2, :cond_59

    invoke-virtual {p0}, Landroid/view/View;->getScaleX()F

    move-result v2

    sub-float/2addr v2, v0

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpl-float v0, v0, v3

    if-lez v0, :cond_59

    .line 340
    return-void

    .line 342
    :cond_59
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v0, v2

    .line 343
    const/4 v3, 0x0

    aget v3, p1, v3

    const/4 v4, 0x1

    aget v5, p1, v4

    div-float/2addr v5, v2

    add-float/2addr v3, v5

    .line 344
    invoke-virtual {p0}, Landroid/view/View;->getPivotX()F

    move-result v2

    cmpl-float v2, v2, v0

    if-eqz v2, :cond_74

    invoke-virtual {p0, v0}, Landroid/view/View;->setPivotX(F)V

    .line 345
    :cond_74
    invoke-virtual {p0}, Landroid/view/View;->getPivotY()F

    move-result v0

    cmpl-float v0, v0, v3

    if-eqz v0, :cond_7f

    invoke-virtual {p0, v3}, Landroid/view/View;->setPivotY(F)V

    .line 346
    :cond_7f
    invoke-virtual {p0}, Landroid/view/View;->getScaleX()F

    move-result v0

    cmpl-float v0, v0, p2

    if-eqz v0, :cond_8a

    invoke-virtual {p0, p2}, Landroid/view/View;->setScaleX(F)V

    .line 347
    :cond_8a
    invoke-virtual {p0}, Landroid/view/View;->getScaleY()F

    move-result v0

    cmpl-float v0, v0, p2

    if-eqz v0, :cond_95

    invoke-virtual {p0, p2}, Landroid/view/View;->setScaleY(F)V

    .line 348
    :cond_95
    if-eqz v1, :cond_9f

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v0

    cmpl-float v0, v0, p2

    if-eqz v0, :cond_e2

    .line 349
    :cond_9f
    sget-boolean v0, Ldev/flexy/squarewidgets/Grid;->scaleLogged:Z

    if-nez v0, :cond_d9

    .line 350
    sput-boolean v4, Ldev/flexy/squarewidgets/Grid;->scaleLogged:Z

    .line 351
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "1.35: icons "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget v1, p1, v4

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " -> "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget p1, p1, v4

    mul-float/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " px (iOS\'s large icon)"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p1, v0}, Ldev/flexy/squarewidgets/Entry;->access$100(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 354
    :cond_d9
    sget-object p1, Ldev/flexy/squarewidgets/Grid;->SCALED:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    invoke-interface {p1, p0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 356
    :cond_e2
    return-void
.end method

.method private static skip([B[III)Z
    .registers 10

    .line 275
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

    .line 276
    :cond_11
    if-ne p3, v2, :cond_1a

    aget p0, p1, v3

    add-int/lit8 p0, p0, 0x8

    aput p0, p1, v3

    goto :goto_37

    .line 277
    :cond_1a
    const/4 v4, 0x5

    if-ne p3, v4, :cond_24

    aget p0, p1, v3

    add-int/lit8 p0, p0, 0x4

    aput p0, p1, v3

    goto :goto_37

    .line 278
    :cond_24
    const/4 v4, 0x2

    if-ne p3, v4, :cond_3e

    .line 279
    invoke-static {p0, p1, p2}, Ldev/flexy/squarewidgets/Grid;->varint([B[II)J

    move-result-wide v4

    .line 280
    cmp-long p0, v4, v0

    if-gez p0, :cond_30

    return v3

    .line 281
    :cond_30
    aget p0, p1, v3

    long-to-int p3, v4

    add-int/2addr p0, p3

    aput p0, p1, v3

    .line 282
    nop

    .line 283
    :goto_37
    aget p0, p1, v3

    if-gt p0, p2, :cond_3c

    goto :goto_3d

    :cond_3c
    move v2, v3

    :goto_3d
    return v2

    .line 282
    :cond_3e
    return v3
.end method

.method private static style(Landroid/widget/TextView;ZI)Z
    .registers 8

    .line 449
    sget-object v0, Ldev/flexy/squarewidgets/Grid;->STATE:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/squarewidgets/Grid$State;

    .line 450
    const/high16 v1, -0x80000000

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez p1, :cond_98

    .line 451
    if-eqz v0, :cond_97

    .line 453
    sget-object p1, Ldev/flexy/squarewidgets/Grid;->STATE:Ljava/util/Map;

    invoke-interface {p1, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 454
    sget-object p1, Ldev/flexy/squarewidgets/Grid;->SIZE_METHOD:Ljava/util/Map;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/reflect/Method;

    .line 455
    if-eqz p1, :cond_3a

    .line 457
    :try_start_23
    invoke-virtual {p0}, Landroid/widget/TextView;->getHeight()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_32
    .catchall {:try_start_23 .. :try_end_32} :catchall_33

    goto :goto_39

    .line 458
    :catchall_33
    move-exception p1

    .line 459
    iget p1, v0, Ldev/flexy/squarewidgets/Grid$State;->oneUiSize:F

    invoke-virtual {p0, v2, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 460
    :goto_39
    goto :goto_50

    .line 461
    :cond_3a
    invoke-virtual {p0}, Landroid/widget/TextView;->getTextSize()F

    move-result p1

    iget p2, v0, Ldev/flexy/squarewidgets/Grid$State;->size:F

    sub-float/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const/high16 p2, 0x3f000000    # 0.5f

    cmpg-float p1, p1, p2

    if-gez p1, :cond_50

    .line 462
    iget p1, v0, Ldev/flexy/squarewidgets/Grid$State;->oneUiSize:F

    invoke-virtual {p0, v2, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 464
    :cond_50
    :goto_50
    iget p1, v0, Ldev/flexy/squarewidgets/Grid$State;->pad:I

    if-eq p1, v1, :cond_61

    invoke-virtual {p0}, Landroid/widget/TextView;->getCompoundDrawablePadding()I

    move-result p1

    iget p2, v0, Ldev/flexy/squarewidgets/Grid$State;->pad:I

    if-ne p1, p2, :cond_61

    .line 465
    iget p1, v0, Ldev/flexy/squarewidgets/Grid$State;->oneUiPad:I

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    .line 467
    :cond_61
    invoke-virtual {p0}, Landroid/widget/TextView;->getShadowRadius()F

    move-result p1

    const/4 p2, 0x0

    cmpl-float p1, p1, p2

    if-nez p1, :cond_7b

    iget p1, v0, Ldev/flexy/squarewidgets/Grid$State;->shadowRadius:F

    cmpl-float p1, p1, p2

    if-eqz p1, :cond_7b

    .line 468
    iget p1, v0, Ldev/flexy/squarewidgets/Grid$State;->shadowRadius:F

    iget p2, v0, Ldev/flexy/squarewidgets/Grid$State;->shadowDx:F

    iget v1, v0, Ldev/flexy/squarewidgets/Grid$State;->shadowDy:F

    iget v4, v0, Ldev/flexy/squarewidgets/Grid$State;->shadowColor:I

    invoke-virtual {p0, p1, p2, v1, v4}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 470
    :cond_7b
    invoke-virtual {p0}, Landroid/widget/TextView;->getMaxLines()I

    move-result p1

    if-ne p1, v3, :cond_8a

    iget p1, v0, Ldev/flexy/squarewidgets/Grid$State;->maxLines:I

    if-eq p1, v3, :cond_8a

    iget p1, v0, Ldev/flexy/squarewidgets/Grid$State;->maxLines:I

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 471
    :cond_8a
    invoke-virtual {p0}, Landroid/widget/TextView;->getEllipsize()Landroid/text/TextUtils$TruncateAt;

    move-result-object p1

    sget-object p2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    if-ne p1, p2, :cond_97

    iget-object p1, v0, Ldev/flexy/squarewidgets/Grid$State;->ellipsize:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 473
    :cond_97
    return v2

    .line 475
    :cond_98
    invoke-virtual {p0}, Landroid/widget/TextView;->getTextSize()F

    move-result p1

    .line 476
    invoke-virtual {p0}, Landroid/widget/TextView;->getVisibility()I

    move-result v4

    if-nez v4, :cond_16c

    const/high16 v4, 0x3f800000    # 1.0f

    cmpg-float v4, p1, v4

    if-ltz v4, :cond_16c

    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v4

    if-eqz v4, :cond_16c

    .line 477
    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v4

    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v4

    if-nez v4, :cond_ba

    goto/16 :goto_16c

    .line 480
    :cond_ba
    const/4 v2, 0x0

    if-nez v0, :cond_ff

    .line 481
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/squarewidgets/Grid;->hookClass(Ljava/lang/Class;)V

    .line 482
    new-instance v0, Ldev/flexy/squarewidgets/Grid$State;

    invoke-direct {v0, v2}, Ldev/flexy/squarewidgets/Grid$State;-><init>(Ldev/flexy/squarewidgets/Grid$1;)V

    .line 483
    const/high16 v4, -0x40800000    # -1.0f

    iput v4, v0, Ldev/flexy/squarewidgets/Grid$State;->size:F

    .line 484
    iput p1, v0, Ldev/flexy/squarewidgets/Grid$State;->oneUiSize:F

    .line 485
    invoke-virtual {p0}, Landroid/widget/TextView;->getCompoundDrawablePadding()I

    move-result p1

    iput p1, v0, Ldev/flexy/squarewidgets/Grid$State;->oneUiPad:I

    .line 486
    invoke-virtual {p0}, Landroid/widget/TextView;->getShadowRadius()F

    move-result p1

    iput p1, v0, Ldev/flexy/squarewidgets/Grid$State;->shadowRadius:F

    .line 487
    invoke-virtual {p0}, Landroid/widget/TextView;->getShadowDx()F

    move-result p1

    iput p1, v0, Ldev/flexy/squarewidgets/Grid$State;->shadowDx:F

    .line 488
    invoke-virtual {p0}, Landroid/widget/TextView;->getShadowDy()F

    move-result p1

    iput p1, v0, Ldev/flexy/squarewidgets/Grid$State;->shadowDy:F

    .line 489
    invoke-virtual {p0}, Landroid/widget/TextView;->getShadowColor()I

    move-result p1

    iput p1, v0, Ldev/flexy/squarewidgets/Grid$State;->shadowColor:I

    .line 490
    invoke-virtual {p0}, Landroid/widget/TextView;->getMaxLines()I

    move-result p1

    iput p1, v0, Ldev/flexy/squarewidgets/Grid$State;->maxLines:I

    .line 491
    invoke-virtual {p0}, Landroid/widget/TextView;->getEllipsize()Landroid/text/TextUtils$TruncateAt;

    move-result-object p1

    iput-object p1, v0, Ldev/flexy/squarewidgets/Grid$State;->ellipsize:Landroid/text/TextUtils$TruncateAt;

    .line 492
    sget-object p1, Ldev/flexy/squarewidgets/Grid;->STATE:Ljava/util/Map;

    invoke-interface {p1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_102

    .line 494
    :cond_ff
    invoke-static {p0, v0}, Ldev/flexy/squarewidgets/Grid;->keepOneUi(Landroid/widget/TextView;Ldev/flexy/squarewidgets/Grid$State;)V

    .line 496
    :goto_102
    const p1, 0x3c9ca18c    # 0.01912f

    int-to-float p2, p2

    mul-float/2addr p2, p1

    invoke-virtual {p0}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object p1

    invoke-static {p1}, Ldev/flexy/squarewidgets/Grid;->capRatio(Landroid/graphics/Paint;)F

    move-result p1

    div-float/2addr p2, p1

    iput p2, v0, Ldev/flexy/squarewidgets/Grid$State;->size:F

    .line 497
    invoke-virtual {p0}, Landroid/widget/TextView;->getCompoundDrawables()[Landroid/graphics/drawable/Drawable;

    move-result-object p1

    aget-object p1, p1, v3

    if-eqz p1, :cond_124

    iget p1, v0, Ldev/flexy/squarewidgets/Grid$State;->pad:I

    if-ne p1, v1, :cond_124

    .line 498
    invoke-virtual {p0}, Landroid/widget/TextView;->getCompoundDrawablePadding()I

    move-result p1

    iput p1, v0, Ldev/flexy/squarewidgets/Grid$State;->pad:I

    .line 500
    :cond_124
    invoke-static {p0, v0}, Ldev/flexy/squarewidgets/Grid;->applyOurs(Landroid/widget/TextView;Ldev/flexy/squarewidgets/Grid$State;)V

    .line 501
    sget-boolean p1, Ldev/flexy/squarewidgets/Grid;->labelLogged:Z

    if-nez p1, :cond_16b

    .line 502
    sput-boolean v3, Ldev/flexy/squarewidgets/Grid;->labelLogged:Z

    .line 503
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "1.33: app names as iOS\'s: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p2, v0, Ldev/flexy/squarewidgets/Grid$State;->size:F

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " px (One UI "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p2, v0, Ldev/flexy/squarewidgets/Grid$State;->oneUiSize:F

    .line 504
    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " px), "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 503
    invoke-static {p0, v2}, Ldev/flexy/squarewidgets/Entry;->access$100(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 506
    :cond_16b
    return v3

    .line 478
    :cond_16c
    :goto_16c
    return v2
.end method

.method private static topIn(Landroid/view/View;Landroid/view/View;)F
    .registers 4

    .line 675
    const/4 v0, 0x0

    .line 676
    :goto_1
    if-eqz p0, :cond_18

    if-eq p0, p1, :cond_18

    .line 677
    invoke-virtual {p0}, Landroid/view/View;->getTop()I

    move-result v1

    int-to-float v1, v1

    add-float/2addr v0, v1

    .line 678
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    .line 679
    instance-of v1, p0, Landroid/view/View;

    if-eqz v1, :cond_16

    check-cast p0, Landroid/view/View;

    goto :goto_17

    :cond_16
    const/4 p0, 0x0

    .line 680
    :goto_17
    goto :goto_1

    .line 681
    :cond_18
    return v0
.end method

.method private static valueIn([BILjava/lang/String;I)J
    .registers 32

    .line 225
    move-object/from16 v0, p0

    move/from16 v1, p1

    const/4 v2, 0x1

    new-array v3, v2, [I

    const/4 v4, 0x0

    aput v4, v3, v4

    .line 226
    :cond_a
    :goto_a
    aget v5, v3, v4

    const-wide/16 v6, -0x1

    if-ge v5, v1, :cond_14e

    .line 227
    invoke-static {v0, v3, v1}, Ldev/flexy/squarewidgets/Grid;->varint([B[II)J

    move-result-wide v8

    .line 228
    const-wide/16 v10, 0x0

    cmp-long v5, v8, v10

    if-gez v5, :cond_1b

    return-wide v6

    .line 229
    :cond_1b
    const-wide/16 v12, 0x7

    and-long v14, v8, v12

    const-wide/16 v16, 0x2

    cmp-long v5, v14, v16

    if-eqz v5, :cond_2d

    .line 230
    long-to-int v5, v14

    invoke-static {v0, v3, v1, v5}, Ldev/flexy/squarewidgets/Grid;->skip([B[III)Z

    move-result v5

    if-nez v5, :cond_a

    return-wide v6

    .line 233
    :cond_2d
    invoke-static {v0, v3, v1}, Ldev/flexy/squarewidgets/Grid;->varint([B[II)J

    move-result-wide v14

    .line 234
    cmp-long v5, v14, v10

    if-ltz v5, :cond_14b

    aget v5, v3, v4

    int-to-long v6, v5

    add-long/2addr v6, v14

    int-to-long v12, v1

    cmp-long v5, v6, v12

    if-lez v5, :cond_40

    goto/16 :goto_14b

    .line 235
    :cond_40
    aget v5, v3, v4

    int-to-long v5, v5

    add-long/2addr v5, v14

    long-to-int v5, v5

    .line 236
    const/4 v6, 0x3

    ushr-long v7, v8, v6

    const-wide/16 v12, 0x1

    cmp-long v7, v7, v12

    if-nez v7, :cond_13e

    .line 237
    nop

    .line 238
    nop

    .line 239
    new-array v7, v2, [I

    aget v8, v3, v4

    aput v8, v7, v4

    move v8, v4

    const-wide/16 v18, -0x1

    .line 240
    :goto_59
    aget v9, v7, v4

    if-ge v9, v5, :cond_12f

    .line 241
    invoke-static {v0, v7, v5}, Ldev/flexy/squarewidgets/Grid;->varint([B[II)J

    move-result-wide v14

    .line 242
    cmp-long v9, v14, v10

    if-gez v9, :cond_6d

    move-object/from16 v14, p2

    move/from16 v15, p3

    move-object/from16 v22, v3

    goto/16 :goto_135

    .line 243
    :cond_6d
    move-object/from16 v22, v3

    const-wide/16 v20, 0x7

    and-long v2, v14, v20

    cmp-long v23, v2, v16

    if-nez v23, :cond_117

    .line 244
    invoke-static {v0, v7, v5}, Ldev/flexy/squarewidgets/Grid;->varint([B[II)J

    move-result-wide v2

    .line 245
    cmp-long v23, v2, v10

    if-ltz v23, :cond_112

    aget v9, v7, v4

    int-to-long v10, v9

    add-long/2addr v10, v2

    int-to-long v12, v5

    cmp-long v9, v10, v12

    if-lez v9, :cond_8e

    move-object/from16 v14, p2

    move/from16 v15, p3

    goto/16 :goto_135

    .line 246
    :cond_8e
    aget v9, v7, v4

    int-to-long v9, v9

    add-long/2addr v9, v2

    long-to-int v9, v9

    .line 247
    ushr-long v10, v14, v6

    const-wide/16 v12, 0x1

    cmp-long v14, v10, v12

    if-nez v14, :cond_c1

    .line 248
    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->length()I

    move-result v8

    int-to-long v10, v8

    cmp-long v8, v2, v10

    if-nez v8, :cond_b8

    new-instance v8, Ljava/lang/String;

    aget v10, v7, v4

    long-to-int v2, v2

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v8, v0, v10, v2, v3}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 249
    move-object/from16 v14, p2

    invoke-virtual {v14, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_ba

    const/4 v2, 0x1

    goto :goto_bb

    .line 248
    :cond_b8
    move-object/from16 v14, p2

    .line 249
    :cond_ba
    move v2, v4

    :goto_bb
    move/from16 v15, p3

    move v8, v2

    const-wide/16 v12, 0x7

    goto :goto_10f

    .line 250
    :cond_c1
    move-object/from16 v14, p2

    cmp-long v2, v10, v16

    if-nez v2, :cond_10b

    .line 251
    aget v2, v7, v4

    filled-new-array {v2}, [I

    move-result-object v2

    .line 252
    :goto_cd
    aget v3, v2, v4

    if-ge v3, v9, :cond_106

    .line 253
    invoke-static {v0, v2, v9}, Ldev/flexy/squarewidgets/Grid;->varint([B[II)J

    move-result-wide v10

    .line 254
    const-wide/16 v24, 0x0

    cmp-long v3, v10, v24

    if-gez v3, :cond_e0

    move/from16 v15, p3

    const-wide/16 v12, 0x7

    goto :goto_10f

    .line 255
    :cond_e0
    ushr-long v26, v10, v6

    move/from16 v15, p3

    int-to-long v12, v15

    cmp-long v3, v26, v12

    if-nez v3, :cond_f8

    const-wide/16 v12, 0x7

    and-long v26, v10, v12

    cmp-long v3, v26, v24

    if-nez v3, :cond_f8

    .line 256
    invoke-static {v0, v2, v9}, Ldev/flexy/squarewidgets/Grid;->varint([B[II)J

    move-result-wide v18

    .line 257
    const-wide/16 v12, 0x7

    goto :goto_10f

    .line 259
    :cond_f8
    const-wide/16 v12, 0x7

    and-long/2addr v10, v12

    long-to-int v3, v10

    invoke-static {v0, v2, v9, v3}, Ldev/flexy/squarewidgets/Grid;->skip([B[III)Z

    move-result v3

    if-nez v3, :cond_103

    goto :goto_10f

    .line 260
    :cond_103
    const-wide/16 v12, 0x1

    goto :goto_cd

    .line 252
    :cond_106
    move/from16 v15, p3

    const-wide/16 v12, 0x7

    goto :goto_10f

    .line 250
    :cond_10b
    move/from16 v15, p3

    const-wide/16 v12, 0x7

    .line 262
    :goto_10f
    aput v9, v7, v4

    goto :goto_125

    .line 245
    :cond_112
    move-object/from16 v14, p2

    move/from16 v15, p3

    goto :goto_135

    .line 263
    :cond_117
    move-object/from16 v14, p2

    move/from16 v15, p3

    const-wide/16 v12, 0x7

    long-to-int v2, v2

    invoke-static {v0, v7, v5, v2}, Ldev/flexy/squarewidgets/Grid;->skip([B[III)Z

    move-result v2

    if-nez v2, :cond_125

    .line 264
    goto :goto_135

    .line 263
    :cond_125
    :goto_125
    nop

    .line 266
    move-object/from16 v3, v22

    const/4 v2, 0x1

    const-wide/16 v10, 0x0

    const-wide/16 v12, 0x1

    goto/16 :goto_59

    .line 240
    :cond_12f
    move-object/from16 v14, p2

    move/from16 v15, p3

    move-object/from16 v22, v3

    .line 267
    :goto_135
    if-eqz v8, :cond_144

    const-wide/16 v2, 0x0

    cmp-long v2, v18, v2

    if-ltz v2, :cond_144

    return-wide v18

    .line 236
    :cond_13e
    move-object/from16 v14, p2

    move/from16 v15, p3

    move-object/from16 v22, v3

    .line 269
    :cond_144
    aput v5, v22, v4

    .line 270
    move-object/from16 v3, v22

    const/4 v2, 0x1

    goto/16 :goto_a

    .line 234
    :cond_14b
    :goto_14b
    const-wide/16 v0, -0x1

    return-wide v0

    .line 271
    :cond_14e
    move-wide v0, v6

    return-wide v0
.end method

.method private static varint([B[II)J
    .registers 10

    .line 287
    nop

    .line 288
    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    move v3, v2

    :goto_5
    const/16 v4, 0x40

    const-wide/16 v5, -0x1

    if-ge v3, v4, :cond_27

    .line 289
    aget v4, p1, v2

    if-lt v4, p2, :cond_10

    return-wide v5

    .line 290
    :cond_10
    aget v4, p1, v2

    add-int/lit8 v5, v4, 0x1

    aput v5, p1, v2

    aget-byte v4, p0, v4

    and-int/lit16 v4, v4, 0xff

    .line 291
    and-int/lit8 v5, v4, 0x7f

    int-to-long v5, v5

    shl-long/2addr v5, v3

    or-long/2addr v0, v5

    .line 292
    and-int/lit16 v4, v4, 0x80

    if-nez v4, :cond_24

    return-wide v0

    .line 288
    :cond_24
    add-int/lit8 v3, v3, 0x7

    goto :goto_5

    .line 294
    :cond_27
    return-wide v5
.end method

.method static wide(I[I)I
    .registers 4

    .line 395
    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->grid()[F

    move-result-object v0

    sget-object v1, Ldev/flexy/squarewidgets/Grid;->SMALL:[F

    if-ne v0, v1, :cond_1f

    if-eqz p1, :cond_1f

    array-length v0, p1

    const/4 v1, 0x1

    if-lt v0, v1, :cond_1f

    const/4 v0, 0x0

    aget p1, p1, v0

    const/4 v0, 0x2

    if-ge p1, v0, :cond_15

    goto :goto_1f

    .line 396
    :cond_15
    int-to-float p0, p0

    const p1, 0x3f829c78    # 1.0204f

    mul-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0

    .line 395
    :cond_1f
    :goto_1f
    return p0
.end method

.method private static widgetIn(Landroid/view/View;I)Landroid/view/View;
    .registers 6

    .line 652
    instance-of v0, p0, Landroid/appwidget/AppWidgetHostView;

    if-eqz v0, :cond_5

    return-object p0

    .line 653
    :cond_5
    const/4 v0, 0x3

    const/4 v1, 0x0

    if-ge p1, v0, :cond_28

    instance-of v0, p0, Landroid/view/ViewGroup;

    if-nez v0, :cond_e

    goto :goto_28

    .line 654
    :cond_e
    check-cast p0, Landroid/view/ViewGroup;

    .line 655
    const/4 v0, 0x0

    :goto_11
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v0, v2, :cond_27

    .line 656
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    add-int/lit8 v3, p1, 0x1

    invoke-static {v2, v3}, Ldev/flexy/squarewidgets/Grid;->widgetIn(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    .line 657
    if-eqz v2, :cond_24

    return-object v2

    .line 655
    :cond_24
    add-int/lit8 v0, v0, 0x1

    goto :goto_11

    .line 659
    :cond_27
    return-object v1

    .line 653
    :cond_28
    :goto_28
    return-object v1
.end method

.method private static widgetName(Landroid/view/View;)Landroid/widget/TextView;
    .registers 6

    .line 664
    instance-of v0, p0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return-object v1

    .line 665
    :cond_6
    check-cast p0, Landroid/view/ViewGroup;

    .line 666
    const/4 v0, 0x0

    :goto_9
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v0, v2, :cond_2d

    .line 667
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 668
    instance-of v3, v2, Landroid/widget/TextView;

    if-eqz v3, :cond_2a

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "LabelView"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2a

    check-cast v2, Landroid/widget/TextView;

    return-object v2

    .line 666
    :cond_2a
    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    .line 670
    :cond_2d
    return-object v1
.end method
