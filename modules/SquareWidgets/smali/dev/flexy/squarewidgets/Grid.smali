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

.field private static sizeCheckedAt:J

.field private static sizeFileLength:J

.field private static sizeFileTime:J

.field private static sizeLevel:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 68
    const/4 v0, 0x7

    new-array v1, v0, [F

    fill-array-data v1, :array_7a

    sput-object v1, Ldev/flexy/squarewidgets/Grid;->LARGE:[F

    .line 73
    new-array v0, v0, [F

    fill-array-data v0, :array_8c

    sput-object v0, Ldev/flexy/squarewidgets/Grid;->SMALL:[F

    .line 86
    const-wide/16 v0, -0x3e8

    sput-wide v0, Ldev/flexy/squarewidgets/Grid;->sizeCheckedAt:J

    .line 87
    const-wide/16 v0, -0x1

    sput-wide v0, Ldev/flexy/squarewidgets/Grid;->sizeFileTime:J

    .line 88
    sput-wide v0, Ldev/flexy/squarewidgets/Grid;->sizeFileLength:J

    .line 90
    const/4 v0, -0x1

    sput v0, Ldev/flexy/squarewidgets/Grid;->sizeLevel:I

    .line 92
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/squarewidgets/Grid;->labels:Z

    .line 93
    sget-object v0, Ldev/flexy/squarewidgets/Grid;->LARGE:[F

    sput-object v0, Ldev/flexy/squarewidgets/Grid;->grid:[F

    .line 104
    new-instance v0, Ldev/flexy/squarewidgets/Grid$Tally;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ldev/flexy/squarewidgets/Grid$Tally;-><init>(Ldev/flexy/squarewidgets/Grid$1;)V

    sput-object v0, Ldev/flexy/squarewidgets/Grid;->TALLY:Ldev/flexy/squarewidgets/Grid$Tally;

    .line 105
    new-instance v0, Ldev/flexy/squarewidgets/Grid$Tally;

    invoke-direct {v0, v1}, Ldev/flexy/squarewidgets/Grid$Tally;-><init>(Ldev/flexy/squarewidgets/Grid$1;)V

    sput-object v0, Ldev/flexy/squarewidgets/Grid;->SMALLER:Ldev/flexy/squarewidgets/Grid$Tally;

    .line 107
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Ldev/flexy/squarewidgets/Grid;->PAGES:Ljava/util/Map;

    .line 116
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Ldev/flexy/squarewidgets/Grid;->STATE:Ljava/util/Map;

    .line 117
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Ldev/flexy/squarewidgets/Grid;->TRANSLATED:Ljava/util/Map;

    .line 118
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Ldev/flexy/squarewidgets/Grid;->PENDING:Ljava/util/Map;

    .line 119
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Ldev/flexy/squarewidgets/Grid;->CAPS:Ljava/util/Map;

    .line 120
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Ldev/flexy/squarewidgets/Grid;->HOOKED_CLASSES:Ljava/util/Set;

    .line 121
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Ldev/flexy/squarewidgets/Grid;->HOOKED_METHODS:Ljava/util/Set;

    .line 122
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Ldev/flexy/squarewidgets/Grid;->SIZE_METHOD:Ljava/util/Map;

    .line 516
    new-instance v0, Ldev/flexy/squarewidgets/Grid$1;

    invoke-direct {v0}, Ldev/flexy/squarewidgets/Grid$1;-><init>()V

    sput-object v0, Ldev/flexy/squarewidgets/Grid;->KEEP_SIZE:Lde/robv/android/xposed/XC_MethodHook;

    .line 529
    new-instance v0, Ldev/flexy/squarewidgets/Grid$2;

    invoke-direct {v0}, Ldev/flexy/squarewidgets/Grid$2;-><init>()V

    sput-object v0, Ldev/flexy/squarewidgets/Grid;->RESTYLE:Lde/robv/android/xposed/XC_MethodHook;

    return-void

    nop

    :array_7a
    .array-data 4
        0x3e71c433    # 0.2361f
        0x3e715b57    # 0.2357f
        0x3e1559b4    # 0.14585f
        0x3dd0e560    # 0.102f
        0x3e645a1d    # 0.223f
        0x3e645a1d    # 0.223f
        0x3f6c5d64    # 0.9233f
    .end array-data

    :array_8c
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

    .line 126
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 127
    return-void
.end method

.method static synthetic access$1000(Landroid/view/View;Landroid/view/View;)F
    .registers 2

    .line 61
    invoke-static {p0, p1}, Ldev/flexy/squarewidgets/Grid;->topIn(Landroid/view/View;Landroid/view/View;)F

    move-result p0

    return p0
.end method

.method static synthetic access$1100()Ljava/util/Map;
    .registers 1

    .line 61
    sget-object v0, Ldev/flexy/squarewidgets/Grid;->TRANSLATED:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$200()Ljava/util/Map;
    .registers 1

    .line 61
    sget-object v0, Ldev/flexy/squarewidgets/Grid;->STATE:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$300()Z
    .registers 1

    .line 61
    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->iosLabels()Z

    move-result v0

    return v0
.end method

.method static synthetic access$400(Landroid/widget/TextView;Ldev/flexy/squarewidgets/Grid$State;)V
    .registers 2

    .line 61
    invoke-static {p0, p1}, Ldev/flexy/squarewidgets/Grid;->keepOneUi(Landroid/widget/TextView;Ldev/flexy/squarewidgets/Grid$State;)V

    return-void
.end method

.method static synthetic access$500(Landroid/widget/TextView;Ldev/flexy/squarewidgets/Grid$State;)V
    .registers 2

    .line 61
    invoke-static {p0, p1}, Ldev/flexy/squarewidgets/Grid;->applyOurs(Landroid/widget/TextView;Ldev/flexy/squarewidgets/Grid$State;)V

    return-void
.end method

.method static synthetic access$600()Z
    .registers 1

    .line 61
    sget-boolean v0, Ldev/flexy/squarewidgets/Grid;->labelFailed:Z

    return v0
.end method

.method static synthetic access$602(Z)Z
    .registers 1

    .line 61
    sput-boolean p0, Ldev/flexy/squarewidgets/Grid;->labelFailed:Z

    return p0
.end method

.method static synthetic access$700()Ljava/util/Map;
    .registers 1

    .line 61
    sget-object v0, Ldev/flexy/squarewidgets/Grid;->PENDING:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$800(Landroid/view/View;)Landroid/widget/TextView;
    .registers 1

    .line 61
    invoke-static {p0}, Ldev/flexy/squarewidgets/Grid;->widgetName(Landroid/view/View;)Landroid/widget/TextView;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$900(Landroid/view/View;I)Landroid/view/View;
    .registers 2

    .line 61
    invoke-static {p0, p1}, Ldev/flexy/squarewidgets/Grid;->widgetIn(Landroid/view/View;I)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method private static applyOurs(Landroid/widget/TextView;Ldev/flexy/squarewidgets/Grid$State;)V
    .registers 6

    .line 456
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

    .line 457
    iget v0, p1, Ldev/flexy/squarewidgets/Grid$State;->size:F

    invoke-virtual {p0, v2, v0}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 459
    :cond_1e
    invoke-virtual {p0}, Landroid/widget/TextView;->getShadowRadius()F

    move-result v0

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_29

    invoke-virtual {p0, v1, v1, v1, v2}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 460
    :cond_29
    invoke-virtual {p0}, Landroid/widget/TextView;->getMaxLines()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_33

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 461
    :cond_33
    invoke-virtual {p0}, Landroid/widget/TextView;->getEllipsize()Landroid/text/TextUtils$TruncateAt;

    move-result-object v0

    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    if-eq v0, v1, :cond_40

    sget-object v0, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 462
    :cond_40
    iget v0, p1, Ldev/flexy/squarewidgets/Grid$State;->pad:I

    const/high16 v1, -0x80000000

    if-eq v0, v1, :cond_53

    invoke-virtual {p0}, Landroid/widget/TextView;->getCompoundDrawablePadding()I

    move-result v0

    iget v1, p1, Ldev/flexy/squarewidgets/Grid$State;->pad:I

    if-eq v0, v1, :cond_53

    .line 463
    iget p1, p1, Ldev/flexy/squarewidgets/Grid$State;->pad:I

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    .line 465
    :cond_53
    return-void
.end method

.method private static capRatio(Landroid/graphics/Paint;)F
    .registers 7

    .line 550
    invoke-virtual {p0}, Landroid/graphics/Paint;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v0

    .line 551
    if-eqz v0, :cond_7

    goto :goto_9

    :cond_7
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    .line 552
    :goto_9
    sget-object v1, Ldev/flexy/squarewidgets/Grid;->CAPS:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    .line 553
    if-eqz v1, :cond_18

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result p0

    return p0

    .line 554
    :cond_18
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, p0}, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V

    .line 555
    const/high16 p0, 0x43480000    # 200.0f

    invoke-virtual {v1, p0}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 556
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    .line 557
    const/4 v3, 0x0

    const/4 v4, 0x1

    const-string v5, "H"

    invoke-virtual {v1, v5, v3, v4, v2}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 558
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

    .line 559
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

    .line 560
    :cond_4f
    :goto_4f
    sget-object p0, Ldev/flexy/squarewidgets/Grid;->CAPS:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-interface {p0, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 561
    return v3
.end method

.method static child(Landroid/view/View;[F)[F
    .registers 6

    .line 300
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 301
    instance-of v1, v0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_11

    sget-object v1, Ldev/flexy/squarewidgets/Grid;->PAGES:Ljava/util/Map;

    check-cast v0, Landroid/view/ViewGroup;

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 302
    :cond_11
    const/4 v0, 0x1

    if-eqz p1, :cond_33

    array-length v1, p1

    const/4 v2, 0x2

    if-lt v1, v2, :cond_33

    aget v1, p1, v0

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-lez v1, :cond_33

    .line 303
    const/4 v1, 0x0

    invoke-static {p0, v2, v1}, Ldev/flexy/squarewidgets/Grid;->picture(Landroid/view/View;FI)[F

    move-result-object v2

    .line 304
    if-eqz v2, :cond_33

    aget v3, v2, v1

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    aget v2, v2, v0

    aget v1, p1, v1

    invoke-static {v3, v2, v1}, Ldev/flexy/squarewidgets/Grid;->sample(IFF)V

    .line 306
    :cond_33
    sget-object v1, Ldev/flexy/squarewidgets/Grid;->best:[F

    .line 307
    if-eqz v1, :cond_38

    move-object p1, v1

    .line 309
    :cond_38
    :try_start_38
    invoke-static {p0, p1}, Ldev/flexy/squarewidgets/Grid;->label(Landroid/view/View;[F)V
    :try_end_3b
    .catchall {:try_start_38 .. :try_end_3b} :catchall_3c

    .line 315
    goto :goto_48

    .line 310
    :catchall_3c
    move-exception p0

    .line 311
    sget-boolean v1, Ldev/flexy/squarewidgets/Grid;->labelFailed:Z

    if-nez v1, :cond_48

    .line 312
    sput-boolean v0, Ldev/flexy/squarewidgets/Grid;->labelFailed:Z

    .line 313
    const-string v0, "1.33: app name"

    invoke-static {v0, p0}, Ldev/flexy/squarewidgets/Entry;->access$100(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 316
    :cond_48
    :goto_48
    return-object p1
.end method

.method static colPitch()F
    .registers 2

    .line 130
    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->grid()[F

    move-result-object v0

    const/4 v1, 0x0

    aget v0, v0, v1

    return v0
.end method

.method static dockPitch3()F
    .registers 2

    .line 146
    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->grid()[F

    move-result-object v0

    const/4 v1, 0x4

    aget v0, v0, v1

    return v0
.end method

.method static dockPitch4()F
    .registers 2

    .line 150
    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->grid()[F

    move-result-object v0

    const/4 v1, 0x5

    aget v0, v0, v1

    return v0
.end method

.method static dockY()F
    .registers 2

    .line 154
    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->grid()[F

    move-result-object v0

    const/4 v1, 0x6

    aget v0, v0, v1

    return v0
.end method

.method private static docks(Landroid/view/View;I)V
    .registers 5

    .line 796
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "HotseatCellLayout"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 797
    new-instance p1, Ldev/flexy/squarewidgets/Grid$Relayout;

    invoke-direct {p1, p0}, Ldev/flexy/squarewidgets/Grid$Relayout;-><init>(Landroid/view/View;)V

    invoke-virtual {p0, p1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 798
    return-void

    .line 800
    :cond_19
    const/16 v0, 0xe

    if-ge p1, v0, :cond_38

    instance-of v0, p0, Landroid/view/ViewGroup;

    if-nez v0, :cond_22

    goto :goto_38

    .line 801
    :cond_22
    check-cast p0, Landroid/view/ViewGroup;

    .line 802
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

    .line 803
    :cond_37
    return-void

    .line 800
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

    .line 493
    nop

    :goto_1
    if-eqz p0, :cond_16

    const-class v0, Landroid/widget/TextView;

    if-eq p0, v0, :cond_16

    .line 495
    :try_start_7
    invoke-virtual {p0, p1, p2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 496
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_f
    .catch Ljava/lang/NoSuchMethodException; {:try_start_7 .. :try_end_f} :catch_10

    .line 497
    return-object v0

    .line 498
    :catch_10
    move-exception v0

    .line 493
    invoke-virtual {p0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object p0

    goto :goto_1

    .line 502
    :cond_16
    const/4 p0, 0x0

    return-object p0
.end method

.method static firstCol()F
    .registers 2

    .line 138
    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->grid()[F

    move-result-object v0

    const/4 v1, 0x2

    aget v0, v0, v1

    return v0
.end method

.method static firstRow()F
    .registers 2

    .line 142
    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->grid()[F

    move-result-object v0

    const/4 v1, 0x3

    aget v0, v0, v1

    return v0
.end method

.method private static grid()[F
    .registers 8

    .line 159
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 160
    sget-wide v2, Ldev/flexy/squarewidgets/Grid;->sizeCheckedAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x3e8

    cmp-long v2, v2, v4

    if-gez v2, :cond_11

    sget-object v0, Ldev/flexy/squarewidgets/Grid;->grid:[F

    return-object v0

    .line 161
    :cond_11
    sput-wide v0, Ldev/flexy/squarewidgets/Grid;->sizeCheckedAt:J

    .line 162
    sget v0, Ldev/flexy/squarewidgets/Grid;->sizeLevel:I

    .line 163
    sget-boolean v1, Ldev/flexy/squarewidgets/Grid;->labels:Z

    .line 164
    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->readSize()I

    move-result v2

    sput v2, Ldev/flexy/squarewidgets/Grid;->sizeLevel:I

    .line 165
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

    .line 166
    :goto_2c
    sget-boolean v4, Ldev/flexy/squarewidgets/Grid;->labels:Z

    const/4 v5, 0x0

    if-eq v1, v4, :cond_57

    .line 167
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

    .line 168
    sget-object v1, Ldev/flexy/squarewidgets/Grid;->grid:[F

    if-ne v2, v1, :cond_57

    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->layOutAgain()V

    .line 170
    :cond_57
    sget v1, Ldev/flexy/squarewidgets/Grid;->sizeLevel:I

    if-ne v0, v1, :cond_5f

    sget-object v0, Ldev/flexy/squarewidgets/Grid;->grid:[F

    if-eq v2, v0, :cond_b2

    .line 171
    :cond_5f
    sget-object v0, Ldev/flexy/squarewidgets/Grid;->grid:[F

    if-eq v2, v0, :cond_65

    move v0, v3

    goto :goto_66

    :cond_65
    const/4 v0, 0x0

    .line 172
    :goto_66
    sput-object v2, Ldev/flexy/squarewidgets/Grid;->grid:[F

    .line 173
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

    .line 174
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

    .line 173
    invoke-static {v1, v5}, Ldev/flexy/squarewidgets/Entry;->access$100(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 176
    if-eqz v0, :cond_b2

    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->layOutAgain()V

    .line 178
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

    .line 475
    sget-object v0, Ldev/flexy/squarewidgets/Grid;->HOOKED_CLASSES:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 476
    :cond_9
    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v0

    const-string v1, "setSizeWithHideOption"

    invoke-static {p0, v1, v0}, Ldev/flexy/squarewidgets/Grid;->find(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 477
    if-eqz v0, :cond_21

    .line 478
    sget-object v1, Ldev/flexy/squarewidgets/Grid;->SIZE_METHOD:Ljava/util/Map;

    invoke-interface {v1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 479
    sget-object v1, Ldev/flexy/squarewidgets/Grid;->KEEP_SIZE:Lde/robv/android/xposed/XC_MethodHook;

    invoke-static {v0, v1}, Ldev/flexy/squarewidgets/Grid;->hookOnce(Ljava/lang/reflect/Method;Lde/robv/android/xposed/XC_MethodHook;)V

    .line 481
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

    .line 482
    move-object v4, p0

    :goto_33
    if-eqz v4, :cond_64

    const-class v5, Landroid/widget/TextView;

    if-eq v4, v5, :cond_64

    .line 483
    invoke-virtual {v4}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v5

    array-length v6, v5

    move v7, v1

    :goto_3f
    if-ge v7, v6, :cond_5f

    aget-object v8, v5, v7

    .line 484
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

    .line 485
    sget-object v9, Ldev/flexy/squarewidgets/Grid;->RESTYLE:Lde/robv/android/xposed/XC_MethodHook;

    invoke-static {v8, v9}, Ldev/flexy/squarewidgets/Grid;->hookOnce(Ljava/lang/reflect/Method;Lde/robv/android/xposed/XC_MethodHook;)V

    .line 483
    :cond_5c
    add-int/lit8 v7, v7, 0x1

    goto :goto_3f

    .line 482
    :cond_5f
    invoke-virtual {v4}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v4

    goto :goto_33

    .line 481
    :cond_64
    add-int/lit8 v2, v2, 0x1

    goto :goto_2d

    .line 490
    :cond_67
    return-void
.end method

.method private static hookOnce(Ljava/lang/reflect/Method;Lde/robv/android/xposed/XC_MethodHook;)V
    .registers 4

    .line 506
    sget-object v0, Ldev/flexy/squarewidgets/Grid;->HOOKED_METHODS:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 508
    :cond_9
    :try_start_9
    invoke-static {p0, p1}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 509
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

    .line 510
    invoke-virtual {p0}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 509
    const/4 v0, 0x0

    invoke-static {p1, v0}, Ldev/flexy/squarewidgets/Entry;->access$100(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_39
    .catchall {:try_start_9 .. :try_end_39} :catchall_3a

    .line 513
    goto :goto_51

    .line 511
    :catchall_3a
    move-exception p1

    .line 512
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

    .line 514
    :goto_51
    return-void
.end method

.method private static iconView(Landroid/view/View;I)Landroid/widget/TextView;
    .registers 7

    .line 566
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return-object v1

    .line 567
    :cond_8
    instance-of v0, p0, Landroid/widget/TextView;

    const/4 v2, 0x1

    if-eqz v0, :cond_19

    .line 568
    check-cast p0, Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/TextView;->getCompoundDrawables()[Landroid/graphics/drawable/Drawable;

    move-result-object p1

    aget-object p1, p1, v2

    .line 569
    if-eqz p1, :cond_18

    move-object v1, p0

    :cond_18
    return-object v1

    .line 571
    :cond_19
    const/4 v0, 0x3

    if-ge p1, v0, :cond_3b

    instance-of v0, p0, Landroid/view/ViewGroup;

    if-nez v0, :cond_21

    goto :goto_3b

    .line 572
    :cond_21
    check-cast p0, Landroid/view/ViewGroup;

    .line 573
    const/4 v0, 0x0

    :goto_24
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v0, v3, :cond_3a

    .line 574
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    add-int/lit8 v4, p1, 0x1

    invoke-static {v3, v4}, Ldev/flexy/squarewidgets/Grid;->iconView(Landroid/view/View;I)Landroid/widget/TextView;

    move-result-object v3

    .line 575
    if-eqz v3, :cond_37

    return-object v3

    .line 573
    :cond_37
    add-int/lit8 v0, v0, 0x1

    goto :goto_24

    .line 577
    :cond_3a
    return-object v1

    .line 571
    :cond_3b
    :goto_3b
    return-object v1
.end method

.method private static iosLabels()Z
    .registers 2

    .line 330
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

.method private static keepOneUi(Landroid/widget/TextView;Ldev/flexy/squarewidgets/Grid$State;)V
    .registers 5

    .line 440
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

    .line 441
    :cond_1e
    iget v0, p1, Ldev/flexy/squarewidgets/Grid$State;->pad:I

    const/high16 v2, -0x80000000

    if-eq v0, v2, :cond_32

    invoke-virtual {p0}, Landroid/widget/TextView;->getCompoundDrawablePadding()I

    move-result v0

    iget v2, p1, Ldev/flexy/squarewidgets/Grid$State;->pad:I

    if-eq v0, v2, :cond_32

    .line 442
    invoke-virtual {p0}, Landroid/widget/TextView;->getCompoundDrawablePadding()I

    move-result v0

    iput v0, p1, Ldev/flexy/squarewidgets/Grid$State;->oneUiPad:I

    .line 444
    :cond_32
    invoke-virtual {p0}, Landroid/widget/TextView;->getShadowRadius()F

    move-result v0

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_52

    .line 445
    invoke-virtual {p0}, Landroid/widget/TextView;->getShadowRadius()F

    move-result v0

    iput v0, p1, Ldev/flexy/squarewidgets/Grid$State;->shadowRadius:F

    .line 446
    invoke-virtual {p0}, Landroid/widget/TextView;->getShadowDx()F

    move-result v0

    iput v0, p1, Ldev/flexy/squarewidgets/Grid$State;->shadowDx:F

    .line 447
    invoke-virtual {p0}, Landroid/widget/TextView;->getShadowDy()F

    move-result v0

    iput v0, p1, Ldev/flexy/squarewidgets/Grid$State;->shadowDy:F

    .line 448
    invoke-virtual {p0}, Landroid/widget/TextView;->getShadowColor()I

    move-result v0

    iput v0, p1, Ldev/flexy/squarewidgets/Grid$State;->shadowColor:I

    .line 450
    :cond_52
    invoke-virtual {p0}, Landroid/widget/TextView;->getMaxLines()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_5f

    invoke-virtual {p0}, Landroid/widget/TextView;->getMaxLines()I

    move-result v0

    iput v0, p1, Ldev/flexy/squarewidgets/Grid$State;->maxLines:I

    .line 451
    :cond_5f
    invoke-virtual {p0}, Landroid/widget/TextView;->getEllipsize()Landroid/text/TextUtils$TruncateAt;

    move-result-object v0

    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    if-eq v0, v1, :cond_6d

    invoke-virtual {p0}, Landroid/widget/TextView;->getEllipsize()Landroid/text/TextUtils$TruncateAt;

    move-result-object p0

    iput-object p0, p1, Ldev/flexy/squarewidgets/Grid$State;->ellipsize:Landroid/text/TextUtils$TruncateAt;

    .line 452
    :cond_6d
    return-void
.end method

.method private static label(Landroid/view/View;[F)V
    .registers 8

    .line 339
    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v0

    .line 340
    if-eqz v0, :cond_c1

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v1

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v2

    if-gt v1, v2, :cond_12

    goto/16 :goto_c1

    .line 341
    :cond_12
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    .line 342
    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->iosLabels()Z

    move-result v1

    .line 343
    const/4 v2, 0x0

    invoke-static {p0, v2}, Ldev/flexy/squarewidgets/Grid;->widgetIn(Landroid/view/View;I)Landroid/view/View;

    move-result-object v3

    .line 344
    if-eqz v3, :cond_47

    .line 345
    invoke-static {p0}, Ldev/flexy/squarewidgets/Grid;->widgetName(Landroid/view/View;)Landroid/widget/TextView;

    move-result-object p1

    .line 346
    if-eqz p1, :cond_46

    .line 347
    invoke-static {p1, v1, v0}, Ldev/flexy/squarewidgets/Grid;->style(Landroid/widget/TextView;ZI)Z

    .line 348
    if-nez v1, :cond_34

    sget-object v0, Ldev/flexy/squarewidgets/Grid;->TRANSLATED:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_46

    .line 349
    :cond_34
    sget-object p1, Ldev/flexy/squarewidgets/Grid;->PENDING:Ljava/util/Map;

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {p1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_46

    .line 350
    new-instance p1, Ldev/flexy/squarewidgets/Grid$WidgetName;

    invoke-direct {p1, p0}, Ldev/flexy/squarewidgets/Grid$WidgetName;-><init>(Landroid/view/View;)V

    invoke-virtual {p0, p1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 354
    :cond_46
    return-void

    .line 356
    :cond_47
    invoke-static {p0, v2}, Ldev/flexy/squarewidgets/Grid;->iconView(Landroid/view/View;I)Landroid/widget/TextView;

    move-result-object v3

    .line 357
    if-nez v3, :cond_4e

    return-void

    .line 358
    :cond_4e
    invoke-static {v3, v1, v0}, Ldev/flexy/squarewidgets/Grid;->style(Landroid/widget/TextView;ZI)Z

    move-result v1

    if-eqz v1, :cond_c0

    if-eqz p1, :cond_c0

    array-length v1, p1

    const/4 v4, 0x2

    if-ge v1, v4, :cond_5b

    goto :goto_c0

    .line 359
    :cond_5b
    invoke-virtual {v3}, Landroid/widget/TextView;->getCompoundDrawables()[Landroid/graphics/drawable/Drawable;

    move-result-object v1

    const/4 v4, 0x1

    aget-object v1, v1, v4

    .line 360
    if-eqz v1, :cond_bf

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v5

    invoke-virtual {v5}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_6f

    goto :goto_bf

    .line 361
    :cond_6f
    aget v2, p1, v2

    aget p1, p1, v4

    add-float/2addr v2, p1

    invoke-static {v3, p0}, Ldev/flexy/squarewidgets/Grid;->topIn(Landroid/view/View;Landroid/view/View;)F

    move-result p0

    sub-float/2addr v2, p0

    .line 362
    invoke-virtual {v3}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object p0

    invoke-virtual {p0}, Landroid/text/TextPaint;->getFontMetricsInt()Landroid/graphics/Paint$FontMetricsInt;

    move-result-object p0

    .line 363
    invoke-virtual {v3}, Landroid/widget/TextView;->getIncludeFontPadding()Z

    move-result p1

    if-eqz p1, :cond_8a

    iget p0, p0, Landroid/graphics/Paint$FontMetricsInt;->top:I

    goto :goto_8c

    :cond_8a
    iget p0, p0, Landroid/graphics/Paint$FontMetricsInt;->ascent:I

    :goto_8c
    neg-int p0, p0

    .line 364
    const p1, 0x3d1930be    # 0.0374f

    int-to-float v0, v0

    mul-float/2addr v0, p1

    add-float/2addr v2, v0

    invoke-virtual {v3}, Landroid/widget/TextView;->getPaddingTop()I

    move-result p1

    int-to-float p1, p1

    sub-float/2addr v2, p1

    .line 365
    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result p1

    int-to-float p1, p1

    sub-float/2addr v2, p1

    int-to-float p0, p0

    sub-float/2addr v2, p0

    .line 364
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result p0

    .line 366
    sget-object p1, Ldev/flexy/squarewidgets/Grid;->STATE:Ljava/util/Map;

    invoke-interface {p1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldev/flexy/squarewidgets/Grid$State;

    .line 367
    if-eqz p1, :cond_be

    .line 368
    iput p0, p1, Ldev/flexy/squarewidgets/Grid$State;->pad:I

    .line 369
    invoke-virtual {v3}, Landroid/widget/TextView;->getCompoundDrawablePadding()I

    move-result p1

    if-eq p1, p0, :cond_be

    invoke-virtual {v3, p0}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    .line 371
    :cond_be
    return-void

    .line 360
    :cond_bf
    :goto_bf
    return-void

    .line 358
    :cond_c0
    :goto_c0
    return-void

    .line 340
    :cond_c1
    :goto_c1
    return-void
.end method

.method private static layOutAgain()V
    .registers 3

    .line 781
    invoke-static {}, Ldev/flexy/squarewidgets/Entry;->access$700()Ljava/util/Map;

    move-result-object v0

    .line 782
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

    .line 783
    if-eqz v1, :cond_27

    new-instance v2, Ldev/flexy/squarewidgets/Grid$Relayout;

    invoke-direct {v2, v1}, Ldev/flexy/squarewidgets/Grid$Relayout;-><init>(Landroid/view/View;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 784
    :cond_27
    goto :goto_11

    .line 785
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

    .line 786
    if-eqz v1, :cond_57

    .line 787
    new-instance v2, Ldev/flexy/squarewidgets/Grid$Relayout;

    invoke-direct {v2, v1}, Ldev/flexy/squarewidgets/Grid$Relayout;-><init>(Landroid/view/View;)V

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->post(Ljava/lang/Runnable;)Z

    .line 788
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getRootView()Landroid/view/View;

    move-result-object v1

    .line 789
    if-eqz v1, :cond_57

    const/4 v2, 0x0

    invoke-static {v1, v2}, Ldev/flexy/squarewidgets/Grid;->docks(Landroid/view/View;I)V

    .line 791
    :cond_57
    goto :goto_37

    .line 792
    :cond_58
    return-void
.end method

.method static metrics(Landroid/view/ViewGroup;Landroid/view/View;)[F
    .registers 3

    .line 291
    sget-object v0, Ldev/flexy/squarewidgets/Grid;->best:[F

    .line 292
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

    .line 763
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return-object v1

    .line 764
    :cond_8
    instance-of v0, p0, Landroid/widget/TextView;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_3c

    .line 765
    move-object p2, p0

    check-cast p2, Landroid/widget/TextView;

    invoke-virtual {p2}, Landroid/widget/TextView;->getCompoundDrawables()[Landroid/graphics/drawable/Drawable;

    move-result-object p2

    aget-object p2, p2, v3

    .line 766
    if-eqz p2, :cond_3b

    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_24

    goto :goto_3b

    .line 767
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

    .line 766
    :cond_3b
    :goto_3b
    return-object v1

    .line 769
    :cond_3c
    const/4 v0, 0x3

    if-ge p2, v0, :cond_64

    instance-of v0, p0, Landroid/view/ViewGroup;

    if-nez v0, :cond_44

    goto :goto_64

    .line 770
    :cond_44
    check-cast p0, Landroid/view/ViewGroup;

    .line 771
    nop

    :goto_47
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-ge v2, v0, :cond_63

    .line 772
    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 773
    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v4

    int-to-float v4, v4

    add-float/2addr v4, p1

    add-int/lit8 v5, p2, 0x1

    invoke-static {v0, v4, v5}, Ldev/flexy/squarewidgets/Grid;->picture(Landroid/view/View;FI)[F

    move-result-object v0

    .line 774
    if-eqz v0, :cond_60

    return-object v0

    .line 771
    :cond_60
    add-int/lit8 v2, v2, 0x1

    goto :goto_47

    .line 776
    :cond_63
    return-object v1

    .line 769
    :cond_64
    :goto_64
    return-object v1
.end method

.method private static readSize()I
    .registers 12

    .line 183
    const/4 v0, -0x1

    :try_start_1
    const-string v1, "android.app.ActivityThread"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "currentApplication"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    .line 184
    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-virtual {v1, v4, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/Context;

    .line 185
    if-nez v1, :cond_1e

    sget v0, Ldev/flexy/squarewidgets/Grid;->sizeLevel:I

    return v0

    .line 186
    :cond_1e
    new-instance v2, Ljava/io/File;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v4, "datastore/com.sec.android.app.launcher.common.prefs.preferences_pb"

    invoke-direct {v2, v1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 187
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v1

    const/4 v4, 0x1

    if-nez v1, :cond_33

    .line 188
    sput-boolean v4, Ldev/flexy/squarewidgets/Grid;->labels:Z

    .line 189
    return v0

    .line 191
    :cond_33
    invoke-virtual {v2}, Ljava/io/File;->lastModified()J

    move-result-wide v5

    .line 192
    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v7

    .line 193
    sget-wide v9, Ldev/flexy/squarewidgets/Grid;->sizeFileTime:J

    cmp-long v1, v5, v9

    if-nez v1, :cond_4a

    sget-wide v9, Ldev/flexy/squarewidgets/Grid;->sizeFileLength:J

    cmp-long v1, v7, v9

    if-nez v1, :cond_4a

    sget v0, Ldev/flexy/squarewidgets/Grid;->sizeLevel:I

    return v0

    .line 194
    :cond_4a
    const-wide/32 v9, 0x100000

    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v9

    long-to-int v1, v9

    new-array v9, v1, [B

    .line 195
    nop

    .line 196
    new-instance v10, Ljava/io/FileInputStream;

    invoke-direct {v10, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_5a
    .catchall {:try_start_1 .. :try_end_5a} :catchall_9b

    move v2, v3

    .line 198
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

    .line 196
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

    .line 199
    :cond_71
    invoke-virtual {v10}, Ljava/io/InputStream;->close()V

    .line 200
    sput-wide v5, Ldev/flexy/squarewidgets/Grid;->sizeFileTime:J

    .line 201
    sput-wide v7, Ldev/flexy/squarewidgets/Grid;->sizeFileLength:J

    .line 203
    const-string v1, "pref_icon_label_key"

    invoke-static {v9, v2, v1, v4}, Ldev/flexy/squarewidgets/Grid;->valueIn([BILjava/lang/String;I)J

    move-result-wide v5

    const-wide/16 v7, 0x0

    cmp-long v1, v5, v7

    if-eqz v1, :cond_85

    move v3, v4

    :cond_85
    sput-boolean v3, Ldev/flexy/squarewidgets/Grid;->labels:Z

    .line 204
    const-string v1, "pref_item_size_level_key"

    const/4 v3, 0x3

    invoke-static {v9, v2, v1, v3}, Ldev/flexy/squarewidgets/Grid;->valueIn([BILjava/lang/String;I)J

    move-result-wide v1

    .line 206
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

    .line 207
    :catchall_9b
    move-exception v1

    .line 208
    return v0
.end method

.method static rowPitch()F
    .registers 2

    .line 134
    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->grid()[F

    move-result-object v0

    const/4 v1, 0x1

    aget v0, v0, v1

    return v0
.end method

.method private static sample(IFF)V
    .registers 10

    .line 673
    if-gtz p0, :cond_3

    return-void

    .line 674
    :cond_3
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 675
    sub-float/2addr p2, p1

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    const/4 v2, 0x0

    invoke-static {v2, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 676
    sget-object v3, Ldev/flexy/squarewidgets/Grid;->TALLY:Ldev/flexy/squarewidgets/Grid$Tally;

    iget v3, v3, Ldev/flexy/squarewidgets/Grid$Tally;->tile:I

    const/4 v4, -0x1

    if-le p0, v3, :cond_22

    .line 677
    sget-object v3, Ldev/flexy/squarewidgets/Grid;->TALLY:Ldev/flexy/squarewidgets/Grid$Tally;

    invoke-virtual {v3, p0}, Ldev/flexy/squarewidgets/Grid$Tally;->restart(I)V

    .line 678
    sget-object v3, Ldev/flexy/squarewidgets/Grid;->SMALLER:Ldev/flexy/squarewidgets/Grid$Tally;

    invoke-virtual {v3, v4}, Ldev/flexy/squarewidgets/Grid$Tally;->restart(I)V

    .line 680
    :cond_22
    sget-object v3, Ldev/flexy/squarewidgets/Grid;->TALLY:Ldev/flexy/squarewidgets/Grid$Tally;

    iget v3, v3, Ldev/flexy/squarewidgets/Grid$Tally;->tile:I

    if-ne p0, v3, :cond_35

    .line 681
    sget-object p0, Ldev/flexy/squarewidgets/Grid;->TALLY:Ldev/flexy/squarewidgets/Grid$Tally;

    invoke-virtual {p0, p2, p1}, Ldev/flexy/squarewidgets/Grid$Tally;->add(IF)V

    .line 682
    sput-wide v0, Ldev/flexy/squarewidgets/Grid;->bestSeenAt:J

    .line 683
    sget-object p0, Ldev/flexy/squarewidgets/Grid;->SMALLER:Ldev/flexy/squarewidgets/Grid$Tally;

    invoke-virtual {p0, v4}, Ldev/flexy/squarewidgets/Grid$Tally;->restart(I)V

    goto :goto_6a

    .line 685
    :cond_35
    sget-object v3, Ldev/flexy/squarewidgets/Grid;->SMALLER:Ldev/flexy/squarewidgets/Grid$Tally;

    iget v3, v3, Ldev/flexy/squarewidgets/Grid$Tally;->tile:I

    if-le p0, v3, :cond_40

    sget-object v3, Ldev/flexy/squarewidgets/Grid;->SMALLER:Ldev/flexy/squarewidgets/Grid$Tally;

    invoke-virtual {v3, p0}, Ldev/flexy/squarewidgets/Grid$Tally;->restart(I)V

    .line 686
    :cond_40
    sget-object v3, Ldev/flexy/squarewidgets/Grid;->SMALLER:Ldev/flexy/squarewidgets/Grid$Tally;

    iget v3, v3, Ldev/flexy/squarewidgets/Grid$Tally;->tile:I

    if-ne p0, v3, :cond_4b

    sget-object p0, Ldev/flexy/squarewidgets/Grid;->SMALLER:Ldev/flexy/squarewidgets/Grid$Tally;

    invoke-virtual {p0, p2, p1}, Ldev/flexy/squarewidgets/Grid$Tally;->add(IF)V

    .line 687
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

    .line 688
    sget-object p0, Ldev/flexy/squarewidgets/Grid;->TALLY:Ldev/flexy/squarewidgets/Grid$Tally;

    sget-object p1, Ldev/flexy/squarewidgets/Grid;->SMALLER:Ldev/flexy/squarewidgets/Grid$Tally;

    invoke-virtual {p0, p1}, Ldev/flexy/squarewidgets/Grid$Tally;->copy(Ldev/flexy/squarewidgets/Grid$Tally;)V

    .line 689
    sget-object p0, Ldev/flexy/squarewidgets/Grid;->SMALLER:Ldev/flexy/squarewidgets/Grid$Tally;

    invoke-virtual {p0, v4}, Ldev/flexy/squarewidgets/Grid$Tally;->restart(I)V

    .line 690
    sput-wide v0, Ldev/flexy/squarewidgets/Grid;->bestSeenAt:J

    .line 693
    :cond_6a
    :goto_6a
    sget-object p0, Ldev/flexy/squarewidgets/Grid;->best:[F

    .line 694
    sget-object p1, Ldev/flexy/squarewidgets/Grid;->TALLY:Ldev/flexy/squarewidgets/Grid$Tally;

    invoke-virtual {p1}, Ldev/flexy/squarewidgets/Grid$Tally;->icon()[F

    move-result-object p1

    .line 695
    if-nez p1, :cond_75

    return-void

    .line 696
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

    .line 697
    :cond_94
    sput-object p1, Ldev/flexy/squarewidgets/Grid;->best:[F

    .line 698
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

    .line 699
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

    .line 700
    invoke-virtual {v0}, Ldev/flexy/squarewidgets/Grid$Tally;->margin()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    if-nez p0, :cond_de

    const-string p0, ""

    goto :goto_105

    .line 701
    :cond_de
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "; was top "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget v2, p0, v2

    .line 700
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget p0, p0, p2

    .line 701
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

    .line 698
    const/4 p1, 0x0

    invoke-static {p0, p1}, Ldev/flexy/squarewidgets/Entry;->access$100(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 702
    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->layOutAgain()V

    .line 704
    :cond_11a
    return-void
.end method

.method private static skip([B[III)Z
    .registers 10

    .line 267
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

    .line 268
    :cond_11
    if-ne p3, v2, :cond_1a

    aget p0, p1, v3

    add-int/lit8 p0, p0, 0x8

    aput p0, p1, v3

    goto :goto_37

    .line 269
    :cond_1a
    const/4 v4, 0x5

    if-ne p3, v4, :cond_24

    aget p0, p1, v3

    add-int/lit8 p0, p0, 0x4

    aput p0, p1, v3

    goto :goto_37

    .line 270
    :cond_24
    const/4 v4, 0x2

    if-ne p3, v4, :cond_3e

    .line 271
    invoke-static {p0, p1, p2}, Ldev/flexy/squarewidgets/Grid;->varint([B[II)J

    move-result-wide v4

    .line 272
    cmp-long p0, v4, v0

    if-gez p0, :cond_30

    return v3

    .line 273
    :cond_30
    aget p0, p1, v3

    long-to-int p3, v4

    add-int/2addr p0, p3

    aput p0, p1, v3

    .line 274
    nop

    .line 275
    :goto_37
    aget p0, p1, v3

    if-gt p0, p2, :cond_3c

    goto :goto_3d

    :cond_3c
    move v2, v3

    :goto_3d
    return v2

    .line 274
    :cond_3e
    return v3
.end method

.method private static style(Landroid/widget/TextView;ZI)Z
    .registers 8

    .line 378
    sget-object v0, Ldev/flexy/squarewidgets/Grid;->STATE:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/squarewidgets/Grid$State;

    .line 379
    const/high16 v1, -0x80000000

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez p1, :cond_98

    .line 380
    if-eqz v0, :cond_97

    .line 382
    sget-object p1, Ldev/flexy/squarewidgets/Grid;->STATE:Ljava/util/Map;

    invoke-interface {p1, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 383
    sget-object p1, Ldev/flexy/squarewidgets/Grid;->SIZE_METHOD:Ljava/util/Map;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/reflect/Method;

    .line 384
    if-eqz p1, :cond_3a

    .line 386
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

    .line 387
    :catchall_33
    move-exception p1

    .line 388
    iget p1, v0, Ldev/flexy/squarewidgets/Grid$State;->oneUiSize:F

    invoke-virtual {p0, v2, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 389
    :goto_39
    goto :goto_50

    .line 390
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

    .line 391
    iget p1, v0, Ldev/flexy/squarewidgets/Grid$State;->oneUiSize:F

    invoke-virtual {p0, v2, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 393
    :cond_50
    :goto_50
    iget p1, v0, Ldev/flexy/squarewidgets/Grid$State;->pad:I

    if-eq p1, v1, :cond_61

    invoke-virtual {p0}, Landroid/widget/TextView;->getCompoundDrawablePadding()I

    move-result p1

    iget p2, v0, Ldev/flexy/squarewidgets/Grid$State;->pad:I

    if-ne p1, p2, :cond_61

    .line 394
    iget p1, v0, Ldev/flexy/squarewidgets/Grid$State;->oneUiPad:I

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    .line 396
    :cond_61
    invoke-virtual {p0}, Landroid/widget/TextView;->getShadowRadius()F

    move-result p1

    const/4 p2, 0x0

    cmpl-float p1, p1, p2

    if-nez p1, :cond_7b

    iget p1, v0, Ldev/flexy/squarewidgets/Grid$State;->shadowRadius:F

    cmpl-float p1, p1, p2

    if-eqz p1, :cond_7b

    .line 397
    iget p1, v0, Ldev/flexy/squarewidgets/Grid$State;->shadowRadius:F

    iget p2, v0, Ldev/flexy/squarewidgets/Grid$State;->shadowDx:F

    iget v1, v0, Ldev/flexy/squarewidgets/Grid$State;->shadowDy:F

    iget v4, v0, Ldev/flexy/squarewidgets/Grid$State;->shadowColor:I

    invoke-virtual {p0, p1, p2, v1, v4}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 399
    :cond_7b
    invoke-virtual {p0}, Landroid/widget/TextView;->getMaxLines()I

    move-result p1

    if-ne p1, v3, :cond_8a

    iget p1, v0, Ldev/flexy/squarewidgets/Grid$State;->maxLines:I

    if-eq p1, v3, :cond_8a

    iget p1, v0, Ldev/flexy/squarewidgets/Grid$State;->maxLines:I

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 400
    :cond_8a
    invoke-virtual {p0}, Landroid/widget/TextView;->getEllipsize()Landroid/text/TextUtils$TruncateAt;

    move-result-object p1

    sget-object p2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    if-ne p1, p2, :cond_97

    iget-object p1, v0, Ldev/flexy/squarewidgets/Grid$State;->ellipsize:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 402
    :cond_97
    return v2

    .line 404
    :cond_98
    invoke-virtual {p0}, Landroid/widget/TextView;->getTextSize()F

    move-result p1

    .line 405
    invoke-virtual {p0}, Landroid/widget/TextView;->getVisibility()I

    move-result v4

    if-nez v4, :cond_16c

    const/high16 v4, 0x3f800000    # 1.0f

    cmpg-float v4, p1, v4

    if-ltz v4, :cond_16c

    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v4

    if-eqz v4, :cond_16c

    .line 406
    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v4

    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v4

    if-nez v4, :cond_ba

    goto/16 :goto_16c

    .line 409
    :cond_ba
    const/4 v2, 0x0

    if-nez v0, :cond_ff

    .line 410
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/squarewidgets/Grid;->hookClass(Ljava/lang/Class;)V

    .line 411
    new-instance v0, Ldev/flexy/squarewidgets/Grid$State;

    invoke-direct {v0, v2}, Ldev/flexy/squarewidgets/Grid$State;-><init>(Ldev/flexy/squarewidgets/Grid$1;)V

    .line 412
    const/high16 v4, -0x40800000    # -1.0f

    iput v4, v0, Ldev/flexy/squarewidgets/Grid$State;->size:F

    .line 413
    iput p1, v0, Ldev/flexy/squarewidgets/Grid$State;->oneUiSize:F

    .line 414
    invoke-virtual {p0}, Landroid/widget/TextView;->getCompoundDrawablePadding()I

    move-result p1

    iput p1, v0, Ldev/flexy/squarewidgets/Grid$State;->oneUiPad:I

    .line 415
    invoke-virtual {p0}, Landroid/widget/TextView;->getShadowRadius()F

    move-result p1

    iput p1, v0, Ldev/flexy/squarewidgets/Grid$State;->shadowRadius:F

    .line 416
    invoke-virtual {p0}, Landroid/widget/TextView;->getShadowDx()F

    move-result p1

    iput p1, v0, Ldev/flexy/squarewidgets/Grid$State;->shadowDx:F

    .line 417
    invoke-virtual {p0}, Landroid/widget/TextView;->getShadowDy()F

    move-result p1

    iput p1, v0, Ldev/flexy/squarewidgets/Grid$State;->shadowDy:F

    .line 418
    invoke-virtual {p0}, Landroid/widget/TextView;->getShadowColor()I

    move-result p1

    iput p1, v0, Ldev/flexy/squarewidgets/Grid$State;->shadowColor:I

    .line 419
    invoke-virtual {p0}, Landroid/widget/TextView;->getMaxLines()I

    move-result p1

    iput p1, v0, Ldev/flexy/squarewidgets/Grid$State;->maxLines:I

    .line 420
    invoke-virtual {p0}, Landroid/widget/TextView;->getEllipsize()Landroid/text/TextUtils$TruncateAt;

    move-result-object p1

    iput-object p1, v0, Ldev/flexy/squarewidgets/Grid$State;->ellipsize:Landroid/text/TextUtils$TruncateAt;

    .line 421
    sget-object p1, Ldev/flexy/squarewidgets/Grid;->STATE:Ljava/util/Map;

    invoke-interface {p1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_102

    .line 423
    :cond_ff
    invoke-static {p0, v0}, Ldev/flexy/squarewidgets/Grid;->keepOneUi(Landroid/widget/TextView;Ldev/flexy/squarewidgets/Grid$State;)V

    .line 425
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

    .line 426
    invoke-virtual {p0}, Landroid/widget/TextView;->getCompoundDrawables()[Landroid/graphics/drawable/Drawable;

    move-result-object p1

    aget-object p1, p1, v3

    if-eqz p1, :cond_124

    iget p1, v0, Ldev/flexy/squarewidgets/Grid$State;->pad:I

    if-ne p1, v1, :cond_124

    .line 427
    invoke-virtual {p0}, Landroid/widget/TextView;->getCompoundDrawablePadding()I

    move-result p1

    iput p1, v0, Ldev/flexy/squarewidgets/Grid$State;->pad:I

    .line 429
    :cond_124
    invoke-static {p0, v0}, Ldev/flexy/squarewidgets/Grid;->applyOurs(Landroid/widget/TextView;Ldev/flexy/squarewidgets/Grid$State;)V

    .line 430
    sget-boolean p1, Ldev/flexy/squarewidgets/Grid;->labelLogged:Z

    if-nez p1, :cond_16b

    .line 431
    sput-boolean v3, Ldev/flexy/squarewidgets/Grid;->labelLogged:Z

    .line 432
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

    .line 433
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

    .line 432
    invoke-static {p0, v2}, Ldev/flexy/squarewidgets/Entry;->access$100(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 435
    :cond_16b
    return v3

    .line 407
    :cond_16c
    :goto_16c
    return v2
.end method

.method private static topIn(Landroid/view/View;Landroid/view/View;)F
    .registers 4

    .line 604
    const/4 v0, 0x0

    .line 605
    :goto_1
    if-eqz p0, :cond_18

    if-eq p0, p1, :cond_18

    .line 606
    invoke-virtual {p0}, Landroid/view/View;->getTop()I

    move-result v1

    int-to-float v1, v1

    add-float/2addr v0, v1

    .line 607
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    .line 608
    instance-of v1, p0, Landroid/view/View;

    if-eqz v1, :cond_16

    check-cast p0, Landroid/view/View;

    goto :goto_17

    :cond_16
    const/4 p0, 0x0

    .line 609
    :goto_17
    goto :goto_1

    .line 610
    :cond_18
    return v0
.end method

.method private static valueIn([BILjava/lang/String;I)J
    .registers 32

    .line 217
    move-object/from16 v0, p0

    move/from16 v1, p1

    const/4 v2, 0x1

    new-array v3, v2, [I

    const/4 v4, 0x0

    aput v4, v3, v4

    .line 218
    :cond_a
    :goto_a
    aget v5, v3, v4

    const-wide/16 v6, -0x1

    if-ge v5, v1, :cond_14e

    .line 219
    invoke-static {v0, v3, v1}, Ldev/flexy/squarewidgets/Grid;->varint([B[II)J

    move-result-wide v8

    .line 220
    const-wide/16 v10, 0x0

    cmp-long v5, v8, v10

    if-gez v5, :cond_1b

    return-wide v6

    .line 221
    :cond_1b
    const-wide/16 v12, 0x7

    and-long v14, v8, v12

    const-wide/16 v16, 0x2

    cmp-long v5, v14, v16

    if-eqz v5, :cond_2d

    .line 222
    long-to-int v5, v14

    invoke-static {v0, v3, v1, v5}, Ldev/flexy/squarewidgets/Grid;->skip([B[III)Z

    move-result v5

    if-nez v5, :cond_a

    return-wide v6

    .line 225
    :cond_2d
    invoke-static {v0, v3, v1}, Ldev/flexy/squarewidgets/Grid;->varint([B[II)J

    move-result-wide v14

    .line 226
    cmp-long v5, v14, v10

    if-ltz v5, :cond_14b

    aget v5, v3, v4

    int-to-long v6, v5

    add-long/2addr v6, v14

    int-to-long v12, v1

    cmp-long v5, v6, v12

    if-lez v5, :cond_40

    goto/16 :goto_14b

    .line 227
    :cond_40
    aget v5, v3, v4

    int-to-long v5, v5

    add-long/2addr v5, v14

    long-to-int v5, v5

    .line 228
    const/4 v6, 0x3

    ushr-long v7, v8, v6

    const-wide/16 v12, 0x1

    cmp-long v7, v7, v12

    if-nez v7, :cond_13e

    .line 229
    nop

    .line 230
    nop

    .line 231
    new-array v7, v2, [I

    aget v8, v3, v4

    aput v8, v7, v4

    move v8, v4

    const-wide/16 v18, -0x1

    .line 232
    :goto_59
    aget v9, v7, v4

    if-ge v9, v5, :cond_12f

    .line 233
    invoke-static {v0, v7, v5}, Ldev/flexy/squarewidgets/Grid;->varint([B[II)J

    move-result-wide v14

    .line 234
    cmp-long v9, v14, v10

    if-gez v9, :cond_6d

    move-object/from16 v14, p2

    move/from16 v15, p3

    move-object/from16 v22, v3

    goto/16 :goto_135

    .line 235
    :cond_6d
    move-object/from16 v22, v3

    const-wide/16 v20, 0x7

    and-long v2, v14, v20

    cmp-long v23, v2, v16

    if-nez v23, :cond_117

    .line 236
    invoke-static {v0, v7, v5}, Ldev/flexy/squarewidgets/Grid;->varint([B[II)J

    move-result-wide v2

    .line 237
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

    .line 238
    :cond_8e
    aget v9, v7, v4

    int-to-long v9, v9

    add-long/2addr v9, v2

    long-to-int v9, v9

    .line 239
    ushr-long v10, v14, v6

    const-wide/16 v12, 0x1

    cmp-long v14, v10, v12

    if-nez v14, :cond_c1

    .line 240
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

    .line 241
    move-object/from16 v14, p2

    invoke-virtual {v14, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_ba

    const/4 v2, 0x1

    goto :goto_bb

    .line 240
    :cond_b8
    move-object/from16 v14, p2

    .line 241
    :cond_ba
    move v2, v4

    :goto_bb
    move/from16 v15, p3

    move v8, v2

    const-wide/16 v12, 0x7

    goto :goto_10f

    .line 242
    :cond_c1
    move-object/from16 v14, p2

    cmp-long v2, v10, v16

    if-nez v2, :cond_10b

    .line 243
    aget v2, v7, v4

    filled-new-array {v2}, [I

    move-result-object v2

    .line 244
    :goto_cd
    aget v3, v2, v4

    if-ge v3, v9, :cond_106

    .line 245
    invoke-static {v0, v2, v9}, Ldev/flexy/squarewidgets/Grid;->varint([B[II)J

    move-result-wide v10

    .line 246
    const-wide/16 v24, 0x0

    cmp-long v3, v10, v24

    if-gez v3, :cond_e0

    move/from16 v15, p3

    const-wide/16 v12, 0x7

    goto :goto_10f

    .line 247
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

    .line 248
    invoke-static {v0, v2, v9}, Ldev/flexy/squarewidgets/Grid;->varint([B[II)J

    move-result-wide v18

    .line 249
    const-wide/16 v12, 0x7

    goto :goto_10f

    .line 251
    :cond_f8
    const-wide/16 v12, 0x7

    and-long/2addr v10, v12

    long-to-int v3, v10

    invoke-static {v0, v2, v9, v3}, Ldev/flexy/squarewidgets/Grid;->skip([B[III)Z

    move-result v3

    if-nez v3, :cond_103

    goto :goto_10f

    .line 252
    :cond_103
    const-wide/16 v12, 0x1

    goto :goto_cd

    .line 244
    :cond_106
    move/from16 v15, p3

    const-wide/16 v12, 0x7

    goto :goto_10f

    .line 242
    :cond_10b
    move/from16 v15, p3

    const-wide/16 v12, 0x7

    .line 254
    :goto_10f
    aput v9, v7, v4

    goto :goto_125

    .line 237
    :cond_112
    move-object/from16 v14, p2

    move/from16 v15, p3

    goto :goto_135

    .line 255
    :cond_117
    move-object/from16 v14, p2

    move/from16 v15, p3

    const-wide/16 v12, 0x7

    long-to-int v2, v2

    invoke-static {v0, v7, v5, v2}, Ldev/flexy/squarewidgets/Grid;->skip([B[III)Z

    move-result v2

    if-nez v2, :cond_125

    .line 256
    goto :goto_135

    .line 255
    :cond_125
    :goto_125
    nop

    .line 258
    move-object/from16 v3, v22

    const/4 v2, 0x1

    const-wide/16 v10, 0x0

    const-wide/16 v12, 0x1

    goto/16 :goto_59

    .line 232
    :cond_12f
    move-object/from16 v14, p2

    move/from16 v15, p3

    move-object/from16 v22, v3

    .line 259
    :goto_135
    if-eqz v8, :cond_144

    const-wide/16 v2, 0x0

    cmp-long v2, v18, v2

    if-ltz v2, :cond_144

    return-wide v18

    .line 228
    :cond_13e
    move-object/from16 v14, p2

    move/from16 v15, p3

    move-object/from16 v22, v3

    .line 261
    :cond_144
    aput v5, v22, v4

    .line 262
    move-object/from16 v3, v22

    const/4 v2, 0x1

    goto/16 :goto_a

    .line 226
    :cond_14b
    :goto_14b
    const-wide/16 v0, -0x1

    return-wide v0

    .line 263
    :cond_14e
    move-wide v0, v6

    return-wide v0
.end method

.method private static varint([B[II)J
    .registers 10

    .line 279
    nop

    .line 280
    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    move v3, v2

    :goto_5
    const/16 v4, 0x40

    const-wide/16 v5, -0x1

    if-ge v3, v4, :cond_27

    .line 281
    aget v4, p1, v2

    if-lt v4, p2, :cond_10

    return-wide v5

    .line 282
    :cond_10
    aget v4, p1, v2

    add-int/lit8 v5, v4, 0x1

    aput v5, p1, v2

    aget-byte v4, p0, v4

    and-int/lit16 v4, v4, 0xff

    .line 283
    and-int/lit8 v5, v4, 0x7f

    int-to-long v5, v5

    shl-long/2addr v5, v3

    or-long/2addr v0, v5

    .line 284
    and-int/lit16 v4, v4, 0x80

    if-nez v4, :cond_24

    return-wide v0

    .line 280
    :cond_24
    add-int/lit8 v3, v3, 0x7

    goto :goto_5

    .line 286
    :cond_27
    return-wide v5
.end method

.method static wide(I[I)I
    .registers 4

    .line 324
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

    .line 325
    :cond_15
    int-to-float p0, p0

    const p1, 0x3f829c78    # 1.0204f

    mul-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0

    .line 324
    :cond_1f
    :goto_1f
    return p0
.end method

.method private static widgetIn(Landroid/view/View;I)Landroid/view/View;
    .registers 6

    .line 581
    instance-of v0, p0, Landroid/appwidget/AppWidgetHostView;

    if-eqz v0, :cond_5

    return-object p0

    .line 582
    :cond_5
    const/4 v0, 0x3

    const/4 v1, 0x0

    if-ge p1, v0, :cond_28

    instance-of v0, p0, Landroid/view/ViewGroup;

    if-nez v0, :cond_e

    goto :goto_28

    .line 583
    :cond_e
    check-cast p0, Landroid/view/ViewGroup;

    .line 584
    const/4 v0, 0x0

    :goto_11
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v0, v2, :cond_27

    .line 585
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    add-int/lit8 v3, p1, 0x1

    invoke-static {v2, v3}, Ldev/flexy/squarewidgets/Grid;->widgetIn(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    .line 586
    if-eqz v2, :cond_24

    return-object v2

    .line 584
    :cond_24
    add-int/lit8 v0, v0, 0x1

    goto :goto_11

    .line 588
    :cond_27
    return-object v1

    .line 582
    :cond_28
    :goto_28
    return-object v1
.end method

.method private static widgetName(Landroid/view/View;)Landroid/widget/TextView;
    .registers 6

    .line 593
    instance-of v0, p0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return-object v1

    .line 594
    :cond_6
    check-cast p0, Landroid/view/ViewGroup;

    .line 595
    const/4 v0, 0x0

    :goto_9
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v0, v2, :cond_2d

    .line 596
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 597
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

    .line 595
    :cond_2a
    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    .line 599
    :cond_2d
    return-object v1
.end method
