.class public final Ldev/flexy/squarewidgets/Entry;
.super Ljava/lang/Object;
.source "Entry.java"

# interfaces
.implements Lde/robv/android/xposed/IXposedHookLoadPackage;


# static fields
.field private static final CELL_SIZE:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/Class",
            "<*>;[",
            "Ljava/lang/reflect/Method;",
            ">;"
        }
    .end annotation
.end field

.field private static final COL_PITCH_W:F = 0.2371f

.field private static final DESCRIBED:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Landroid/view/View;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final DOCK_PITCH_3:F = 0.2239f

.field private static final DOCK_PITCH_4:F = 0.2208f

.field private static final DOCK_Y:F = 0.922f

.field private static final FIRST_COL:F = 0.1476f

.field private static final FIRST_ROW:F = 0.07906f

.field private static final FRAME:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Landroid/view/View;",
            "[I>;"
        }
    .end annotation
.end field

.field private static final HOME_GRID:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/Class",
            "<*>;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final HOME_GRID_CLASS:Ljava/lang/String; = "com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceCellLayout"

.field private static final HOOKED:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set",
            "<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static final ICON_CACHE:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Landroid/view/ViewGroup;",
            "[",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static final ICON_CACHE_MS:J = 0x32L

.field private static final INNER:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/Class",
            "<*>;",
            "Ljava/lang/reflect/Field;",
            ">;"
        }
    .end annotation
.end field

.field private static final LAUNCHER:Ljava/lang/String; = "com.sec.android.app.launcher"

.field private static final LP_FIELDS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/reflect/Field;",
            ">;"
        }
    .end annotation
.end field

.field private static final MAX_DESCRIBED:I = 0xc

.field private static final MAX_UP:I = 0x6

.field private static final NOTES:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Landroid/view/View;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private static final OPAQUE:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Landroid/graphics/Bitmap;",
            "[F>;"
        }
    .end annotation
.end field

.field static final OPTION_HEIGHT:Ljava/lang/String; = "dev.flexy.squarewidgets.height"

.field static final OPTION_WIDTH:Ljava/lang/String; = "dev.flexy.squarewidgets.width"

.field private static final REPORTED:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Landroid/view/View;",
            "[I>;"
        }
    .end annotation
.end field

.field private static final RETRIES:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Landroid/view/View;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final ROW_PITCH_W:F = 0.23519f

.field private static final SOURCE_NAMES:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/Class",
            "<*>;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final SPAN_FIELDS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/Class",
            "<*>;[",
            "Ljava/lang/reflect/Field;",
            ">;"
        }
    .end annotation
.end field

.field private static final TAG:Ljava/lang/String; = "SquareWidgets"

.field private static final UNITS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/Long;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private static cleanupHooked:Z

.field private static described:I

.field private static lastIconTop:F

.field private static layoutHooked:Z

.field private static loader:Ljava/lang/ClassLoader;

.field private static spanSource:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 43
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Ldev/flexy/squarewidgets/Entry;->FRAME:Ljava/util/Map;

    .line 45
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Ldev/flexy/squarewidgets/Entry;->RETRIES:Ljava/util/Map;

    .line 47
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Ldev/flexy/squarewidgets/Entry;->SPAN_FIELDS:Ljava/util/Map;

    .line 48
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Ldev/flexy/squarewidgets/Entry;->CELL_SIZE:Ljava/util/Map;

    .line 50
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Ldev/flexy/squarewidgets/Entry;->DESCRIBED:Ljava/util/Map;

    .line 85
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Ldev/flexy/squarewidgets/Entry;->REPORTED:Ljava/util/Map;

    .line 134
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Ldev/flexy/squarewidgets/Entry;->HOOKED:Ljava/util/Set;

    .line 305
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Ldev/flexy/squarewidgets/Entry;->UNITS:Ljava/util/Map;

    .line 448
    const/high16 v0, -0x40800000    # -1.0f

    sput v0, Ldev/flexy/squarewidgets/Entry;->lastIconTop:F

    .line 592
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Ldev/flexy/squarewidgets/Entry;->HOME_GRID:Ljava/util/Map;

    .line 610
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Ldev/flexy/squarewidgets/Entry;->LP_FIELDS:Ljava/util/Map;

    .line 654
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Ldev/flexy/squarewidgets/Entry;->ICON_CACHE:Ljava/util/Map;

    .line 700
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Ldev/flexy/squarewidgets/Entry;->OPAQUE:Ljava/util/Map;

    .line 738
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Ldev/flexy/squarewidgets/Entry;->INNER:Ljava/util/Map;

    .line 790
    const-string v0, ""

    sput-object v0, Ldev/flexy/squarewidgets/Entry;->spanSource:Ljava/lang/String;

    .line 791
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Ldev/flexy/squarewidgets/Entry;->SOURCE_NAMES:Ljava/util/Map;

    .line 881
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Ldev/flexy/squarewidgets/Entry;->NOTES:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .prologue
    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/Class;)V
    .registers 1

    .prologue
    .line 33
    invoke-static {p0}, Ldev/flexy/squarewidgets/Entry;->hookHostClass(Ljava/lang/Class;)V

    return-void
.end method

.method static synthetic access$100(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 2

    .prologue
    .line 33
    invoke-static {p0, p1}, Ldev/flexy/squarewidgets/Entry;->log(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method static synthetic access$1000(Landroid/view/View;I)I
    .registers 3

    .prologue
    .line 33
    invoke-static {p0, p1}, Ldev/flexy/squarewidgets/Entry;->evenRows(Landroid/view/View;I)I

    move-result v0

    return v0
.end method

.method static synthetic access$1100(Landroid/view/View;II)I
    .registers 4

    .prologue
    .line 33
    invoke-static {p0, p1, p2}, Ldev/flexy/squarewidgets/Entry;->evenCols(Landroid/view/View;II)I

    move-result v0

    return v0
.end method

.method static synthetic access$1200(Landroid/view/ViewGroup;Landroid/view/View;)[F
    .registers 3

    invoke-static {p0, p1}, Ldev/flexy/squarewidgets/Entry;->iconMetrics(Landroid/view/ViewGroup;Landroid/view/View;)[F

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$200(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 1

    .prologue
    .line 33
    invoke-static {p0}, Ldev/flexy/squarewidgets/Entry;->square(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V

    return-void
.end method

.method static synthetic access$300()Ljava/util/Map;
    .registers 1

    .prologue
    .line 33
    sget-object v0, Ldev/flexy/squarewidgets/Entry;->DESCRIBED:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$400()I
    .registers 1

    .prologue
    .line 33
    sget v0, Ldev/flexy/squarewidgets/Entry;->described:I

    return v0
.end method

.method static synthetic access$408()I
    .registers 2

    .prologue
    .line 33
    sget v0, Ldev/flexy/squarewidgets/Entry;->described:I

    add-int/lit8 v1, v0, 0x1

    sput v1, Ldev/flexy/squarewidgets/Entry;->described:I

    return v0
.end method

.method static synthetic access$500(Landroid/view/View;)Landroid/view/ViewGroup;
    .registers 2

    .prologue
    .line 33
    invoke-static {p0}, Ldev/flexy/squarewidgets/Entry;->cellLayout(Landroid/view/View;)Landroid/view/ViewGroup;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$600(Landroid/view/View;)Ljava/lang/String;
    .registers 2

    .prologue
    .line 33
    invoke-static {p0}, Ldev/flexy/squarewidgets/Entry;->describe(Landroid/view/View;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$700()Ljava/util/Map;
    .registers 1

    .prologue
    .line 33
    sget-object v0, Ldev/flexy/squarewidgets/Entry;->FRAME:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$800(Landroid/view/View;Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)[I
    .registers 3

    .prologue
    .line 33
    invoke-static {p0, p1}, Ldev/flexy/squarewidgets/Entry;->dockPlace(Landroid/view/View;Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)[I

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$900(Ljava/lang/Class;)Z
    .registers 2

    .prologue
    .line 33
    invoke-static {p0}, Ldev/flexy/squarewidgets/Entry;->isHomeGrid(Ljava/lang/Class;)Z

    move-result v0

    return v0
.end method

.method private static cellChild(Landroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 6

    .prologue
    const/4 v1, 0x0

    .line 639
    .line 640
    const/4 v0, 0x0

    move v3, v0

    move-object v2, p0

    :goto_4
    const/4 v0, 0x6

    if-ge v3, v0, :cond_10

    if-eqz v2, :cond_10

    .line 641
    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 642
    if-ne v0, p1, :cond_11

    move-object v1, v2

    .line 645
    :cond_10
    return-object v1

    .line 643
    :cond_11
    instance-of v2, v0, Landroid/view/View;

    if-eqz v2, :cond_1b

    check-cast v0, Landroid/view/View;

    .line 640
    :goto_17
    add-int/lit8 v3, v3, 0x1

    move-object v2, v0

    goto :goto_4

    :cond_1b
    move-object v0, v1

    .line 643
    goto :goto_17
.end method

.method private static cellLayout(Landroid/view/View;)Landroid/view/ViewGroup;
    .registers 5

    .prologue
    .line 778
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 779
    const/4 v1, 0x0

    :goto_5
    const/4 v2, 0x6

    if-ge v1, v2, :cond_2e

    instance-of v2, v0, Landroid/view/ViewGroup;

    if-eqz v2, :cond_2e

    .line 780
    invoke-interface {v0}, Landroid/view/ViewParent;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    .line 781
    const-string v3, "CellLayout"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_27

    const-string v3, "Folder"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_27

    check-cast v0, Landroid/view/ViewGroup;

    .line 783
    :goto_26
    return-object v0

    .line 779
    :cond_27
    add-int/lit8 v1, v1, 0x1

    invoke-interface {v0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    goto :goto_5

    .line 783
    :cond_2e
    const/4 v0, 0x0

    goto :goto_26
.end method

.method private static cellSize(Landroid/view/ViewGroup;)[F
    .registers 10

    .prologue
    const/4 v3, 0x2

    const/4 v8, 0x0

    const/4 v2, 0x0

    const/4 v7, 0x1

    const/4 v6, 0x0

    .line 858
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    .line 859
    sget-object v0, Ldev/flexy/squarewidgets/Entry;->CELL_SIZE:Ljava/util/Map;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/reflect/Method;

    .line 860
    if-nez v0, :cond_32

    .line 861
    new-array v0, v3, [Ljava/lang/reflect/Method;

    .line 863
    const/4 v3, 0x0

    :try_start_16
    const-string v4, "getCellWidth"

    const/4 v5, 0x0

    new-array v5, v5, [Ljava/lang/Class;

    invoke-virtual {v1, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    aput-object v4, v0, v3

    .line 864
    const/4 v3, 0x1

    const-string v4, "getCellHeight"

    const/4 v5, 0x0

    new-array v5, v5, [Ljava/lang/Class;

    invoke-virtual {v1, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    aput-object v4, v0, v3
    :try_end_2d
    .catch Ljava/lang/Throwable; {:try_start_16 .. :try_end_2d} :catch_3c

    .line 868
    :goto_2d
    sget-object v3, Ldev/flexy/squarewidgets/Entry;->CELL_SIZE:Ljava/util/Map;

    invoke-interface {v3, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_32
    move-object v1, v0

    .line 870
    aget-object v0, v1, v6

    if-eqz v0, :cond_3b

    aget-object v0, v1, v7

    if-nez v0, :cond_40

    .line 876
    :cond_3b
    :goto_3b
    return-object v2

    .line 865
    :catch_3c
    move-exception v3

    .line 866
    aput-object v2, v0, v6

    goto :goto_2d

    .line 872
    :cond_40
    const/4 v0, 0x0

    :try_start_41
    aget-object v0, v1, v0

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v3

    .line 873
    const/4 v0, 0x1

    aget-object v0, v1, v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v1

    .line 874
    cmpl-float v0, v3, v8

    if-lez v0, :cond_73

    cmpl-float v0, v1, v8

    if-lez v0, :cond_73

    const/4 v0, 0x2

    new-array v0, v0, [F

    const/4 v4, 0x0

    aput v3, v0, v4

    const/4 v3, 0x1

    aput v1, v0, v3
    :try_end_71
    .catch Ljava/lang/Throwable; {:try_start_41 .. :try_end_71} :catch_75

    :goto_71
    move-object v2, v0

    goto :goto_3b

    :cond_73
    move-object v0, v2

    goto :goto_71

    .line 875
    :catch_75
    move-exception v0

    goto :goto_3b
.end method

.method private static colPitch(FLandroid/view/View;)F
    .registers 4

    .prologue
    .line 458
    invoke-virtual {p1}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v0

    .line 459
    invoke-static {p1}, Ldev/flexy/squarewidgets/Entry;->portrait(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_14

    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->colPitch()F

    move-result v1

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    mul-float p0, v1, v0

    :cond_14
    return p0
.end method

.method private static declares(Ljava/lang/Class;Ljava/lang/String;)Z
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class",
            "<*>;",
            "Ljava/lang/String;",
            ")Z"
        }
    .end annotation

    .prologue
    const/4 v0, 0x0

    .line 595
    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v2

    array-length v3, v2

    move v1, v0

    :goto_7
    if-ge v1, v3, :cond_16

    aget-object v4, v2, v1

    .line 596
    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_17

    const/4 v0, 0x1

    .line 598
    :cond_16
    return v0

    .line 595
    :cond_17
    add-int/lit8 v1, v1, 0x1

    goto :goto_7
.end method

.method private static describe(Landroid/view/View;)Ljava/lang/String;
    .registers 9

    .prologue
    const/16 v7, 0x20

    const/4 v1, 0x0

    const/16 v6, 0x78

    const/16 v5, 0x2c

    .line 886
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "widget "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 887
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    :goto_22
    if-eqz v0, :cond_3a

    const-class v3, Landroid/view/View;

    if-eq v0, v3, :cond_3a

    .line 889
    const-string v3, " < "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 888
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    goto :goto_22

    .line 891
    :cond_3a
    const-string v0, "\n  measured "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 892
    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", padding "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 893
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 894
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 895
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_c2

    move-object v0, p0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-lez v0, :cond_c2

    move-object v0, p0

    .line 896
    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 897
    const-string v3, ", child "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 898
    invoke-virtual {v0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 901
    :cond_c2
    :goto_c2
    const/4 v0, 0x6

    if-gt v1, v0, :cond_14d

    if-eqz p0, :cond_14d

    .line 902
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    .line 903
    const-string v0, "\n  "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    if-nez v1, :cond_137

    const-string v0, "self"

    :goto_d5
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ": "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 904
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 905
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 906
    if-eqz v3, :cond_129

    .line 907
    const-string v0, ", lp "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " {"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 908
    invoke-static {v3}, Ldev/flexy/squarewidgets/Entry;->intFields(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v3, 0x7d

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 910
    :cond_129
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 911
    instance-of v3, v0, Landroid/view/View;

    if-eqz v3, :cond_14b

    check-cast v0, Landroid/view/View;

    .line 901
    :goto_133
    add-int/lit8 v1, v1, 0x1

    move-object p0, v0

    goto :goto_c2

    .line 903
    :cond_137
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "parent "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_d5

    .line 911
    :cond_14b
    const/4 v0, 0x0

    goto :goto_133

    .line 913
    :cond_14d
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static dockPlace(Landroid/view/View;Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)[I
    .registers 16

    .prologue
    const/4 v13, 0x2

    const/4 v5, 0x0

    const/4 v12, 0x1

    const/high16 v11, 0x40000000    # 2.0f

    const/4 v2, 0x0

    .line 495
    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v6

    .line 496
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 497
    if-eqz v6, :cond_1c

    invoke-virtual {v6}, Landroid/view/View;->getHeight()I

    move-result v1

    invoke-virtual {v6}, Landroid/view/View;->getWidth()I

    move-result v3

    if-gt v1, v3, :cond_1e

    :cond_1c
    move-object v0, v5

    .line 520
    :goto_1d
    return-object v0

    .line 500
    :cond_1e
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    const-string v3, "cellX"

    invoke-static {v1, v3}, Ldev/flexy/squarewidgets/Entry;->lpInt(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v7

    move v1, v2

    move v3, v2

    move v4, v2

    .line 501
    :goto_2b
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v8

    if-ge v1, v8, :cond_5b

    .line 502
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    .line 503
    invoke-virtual {v8}, Landroid/view/View;->getVisibility()I

    move-result v9

    const/16 v10, 0x8

    if-ne v9, v10, :cond_40

    .line 501
    :cond_3d
    :goto_3d
    add-int/lit8 v1, v1, 0x1

    goto :goto_2b

    .line 504
    :cond_40
    add-int/lit8 v4, v4, 0x1

    .line 505
    invoke-virtual {v8}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    const-string v10, "cellX"

    invoke-static {v9, v10}, Ldev/flexy/squarewidgets/Entry;->lpInt(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v9

    .line 506
    if-eq v8, p0, :cond_3d

    if-lt v9, v7, :cond_58

    if-ne v9, v7, :cond_3d

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v8

    if-ge v1, v8, :cond_3d

    :cond_58
    add-int/lit8 v3, v3, 0x1

    goto :goto_3d

    .line 508
    :cond_5b
    if-nez v4, :cond_5f

    move-object v0, v5

    goto :goto_1d

    .line 509
    :cond_5f
    const/4 v1, 0x0

    invoke-static {p0, v1, v2}, Ldev/flexy/squarewidgets/Entry;->findIcon(Landroid/view/View;FI)[F

    move-result-object v7

    .line 510
    if-nez v7, :cond_68

    move-object v0, v5

    goto :goto_1d

    .line 511
    :cond_68
    invoke-virtual {v6}, Landroid/view/View;->getWidth()I

    move-result v5

    .line 512
    const/4 v1, 0x4

    if-lt v4, v1, :cond_cf

    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->dockPitch4()F

    move-result v1

    :goto_72
    int-to-float v8, v5

    mul-float/2addr v1, v8

    .line 513
    int-to-float v5, v5

    div-float/2addr v5, v11

    int-to-float v3, v3

    add-int/lit8 v4, v4, -0x1

    int-to-float v4, v4

    div-float/2addr v4, v11

    sub-float/2addr v3, v4

    mul-float/2addr v1, v3

    add-float v3, v5, v1

    .line 514
    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->dockY()F

    move-result v1

    invoke-virtual {v6}, Landroid/view/View;->getHeight()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v1

    .line 515
    iget-object v1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    aget-object v1, v1, v2

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 516
    iget-object v1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    aget-object v1, v1, v13

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v6

    .line 517
    iget-object v1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    aget-object v1, v1, v12

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 518
    invoke-static {v0}, Ldev/flexy/squarewidgets/Entry;->leftInWindow(Landroid/view/View;)I

    move-result v8

    int-to-float v8, v8

    add-int/2addr v5, v6

    int-to-float v5, v5

    div-float/2addr v5, v11

    add-float/2addr v5, v8

    .line 519
    invoke-static {v0}, Ldev/flexy/squarewidgets/Entry;->topInWindow(Landroid/view/View;)I

    move-result v0

    add-int/2addr v0, v1

    int-to-float v0, v0

    aget v1, v7, v2

    add-float/2addr v0, v1

    aget v1, v7, v12

    div-float/2addr v1, v11

    add-float/2addr v1, v0

    .line 520
    new-array v0, v13, [I

    sub-float v3, v5, v3

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    aput v3, v0, v2

    sub-float/2addr v1, v4

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    aput v1, v0, v12

    goto/16 :goto_1d

    .line 512
    :cond_cf
    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->dockPitch3()F

    move-result v1

    goto :goto_72
.end method

.method private static evenCols(Landroid/view/View;II)I
    .registers 12

    .prologue
    const/4 v1, 0x0

    const/high16 v8, 0x40000000    # 2.0f

    .line 468
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    .line 469
    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v3

    .line 470
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 471
    if-eqz v2, :cond_21

    if-eqz v3, :cond_21

    invoke-virtual {v3}, Landroid/view/View;->getHeight()I

    move-result v4

    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v5

    if-le v4, v5, :cond_21

    instance-of v4, v0, Landroid/view/View;

    if-nez v4, :cond_23

    :cond_21
    move v0, v1

    .line 481
    :goto_22
    return v0

    .line 475
    :cond_23
    const-string v4, "cellX"

    invoke-static {v2, v4}, Ldev/flexy/squarewidgets/Entry;->lpInt(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v4

    .line 476
    invoke-static {v2}, Ldev/flexy/squarewidgets/Entry;->layoutSpans(Ljava/lang/Object;)[I

    move-result-object v2

    .line 477
    if-ltz v4, :cond_31

    if-nez v2, :cond_33

    :cond_31
    move v0, v1

    goto :goto_22

    .line 478
    :cond_33
    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->colPitch()F

    move-result v5

    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v5, v6

    .line 479
    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->firstCol()F

    move-result v6

    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v7

    int-to-float v7, v7

    mul-float/2addr v6, v7

    int-to-float v4, v4

    aget v1, v2, v1

    add-int/lit8 v1, v1, -0x1

    int-to-float v1, v1

    div-float/2addr v1, v8

    add-float/2addr v1, v4

    mul-float/2addr v1, v5

    add-float/2addr v1, v6

    .line 480
    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v2

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    sub-int v0, v2, v0

    int-to-float v0, v0

    div-float/2addr v0, v8

    sub-float v0, v1, v0

    .line 481
    add-int v1, p1, p2

    int-to-float v1, v1

    div-float/2addr v1, v8

    sub-float v0, v1, v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    goto :goto_22
.end method

.method private static evenRows(Landroid/view/View;I)I
    .registers 11

    .prologue
    const/4 v8, 0x0

    const/4 v2, 0x0

    .line 562
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 563
    if-nez v0, :cond_a

    move v0, v2

    .line 589
    :goto_9
    return v0

    .line 564
    :cond_a
    const-string v1, "cellY"

    invoke-static {v0, v1}, Ldev/flexy/squarewidgets/Entry;->lpInt(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v3

    .line 565
    invoke-static {v0}, Ldev/flexy/squarewidgets/Entry;->layoutSpans(Ljava/lang/Object;)[I

    move-result-object v1

    .line 566
    if-ltz v3, :cond_20

    if-eqz v1, :cond_20

    iget v4, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-lez v4, :cond_20

    iget v4, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-gtz v4, :cond_22

    :cond_20
    move v0, v2

    goto :goto_9

    .line 567
    :cond_22
    iget v4, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    int-to-float v4, v4

    aget v5, v1, v2

    int-to-float v5, v5

    div-float/2addr v4, v5

    .line 568
    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    int-to-float v0, v0

    const/4 v5, 0x1

    aget v1, v1, v5

    int-to-float v1, v1

    div-float v5, v0, v1

    .line 569
    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v6

    .line 570
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 571
    if-eqz v6, :cond_8f

    invoke-virtual {v6}, Landroid/view/View;->getHeight()I

    move-result v1

    invoke-virtual {v6}, Landroid/view/View;->getWidth()I

    move-result v7

    if-le v1, v7, :cond_8f

    instance-of v1, v0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_8f

    .line 572
    check-cast v0, Landroid/view/ViewGroup;

    .line 573
    invoke-static {p0, v8, v2}, Ldev/flexy/squarewidgets/Entry;->findIcon(Landroid/view/View;FI)[F

    move-result-object v7

    invoke-static {p0, v7}, Ldev/flexy/squarewidgets/Grid;->child(Landroid/view/View;[F)[F

    move-result-object v7

    .line 575
    if-eqz v7, :cond_83

    .line 576
    aget v1, v7, v2

    .line 581
    :goto_54
    cmpl-float v8, v1, v8

    if-ltz v8, :cond_8f

    .line 582
    if-eqz v7, :cond_5e

    aget v2, v7, v2

    sput v2, Ldev/flexy/squarewidgets/Entry;->lastIconTop:F

    .line 583
    :cond_5e
    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->firstRow()F

    move-result v2

    invoke-virtual {v6}, Landroid/view/View;->getHeight()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v2, v4

    int-to-float v3, v3

    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->rowPitch()F

    move-result v4

    mul-float/2addr v3, v4

    invoke-virtual {v6}, Landroid/view/View;->getWidth()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    .line 584
    invoke-static {v0}, Ldev/flexy/squarewidgets/Entry;->topInWindow(Landroid/view/View;)I

    move-result v0

    int-to-float v0, v0

    sub-float v0, v2, v0

    sub-float/2addr v0, v1

    .line 585
    int-to-float v1, p1

    sub-float v0, v1, v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    goto :goto_9

    .line 578
    :cond_83
    invoke-static {v0, p0}, Ldev/flexy/squarewidgets/Entry;->iconMetrics(Landroid/view/ViewGroup;Landroid/view/View;)[F

    move-result-object v1

    .line 579
    if-eqz v1, :cond_8c

    aget v1, v1, v2

    goto :goto_54

    :cond_8c
    sget v1, Ldev/flexy/squarewidgets/Entry;->lastIconTop:F

    goto :goto_54

    .line 588
    :cond_8f
    if-lez v3, :cond_95

    cmpg-float v0, v5, v4

    if-gtz v0, :cond_98

    :cond_95
    move v0, v2

    goto/16 :goto_9

    .line 589
    :cond_98
    int-to-float v0, v3

    sub-float v1, v5, v4

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    goto/16 :goto_9
.end method

.method private static findIcon(Landroid/view/View;FI)[F
    .registers 10

    .prologue
    const/4 v1, 0x0

    const/4 v6, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 674
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_c

    move-object v0, v3

    .line 696
    :goto_b
    return-object v0

    .line 675
    :cond_c
    instance-of v0, p0, Landroid/widget/TextView;

    if-eqz v0, :cond_58

    move-object v0, p0

    .line 676
    check-cast v0, Landroid/widget/TextView;

    .line 677
    invoke-virtual {v0}, Landroid/widget/TextView;->getCompoundDrawables()[Landroid/graphics/drawable/Drawable;

    move-result-object v0

    aget-object v0, v0, v6

    .line 678
    if-eqz v0, :cond_56

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v4

    invoke-virtual {v4}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_56

    .line 681
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v3

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v4

    .line 682
    invoke-static {v0}, Ldev/flexy/squarewidgets/Entry;->opaqueRows(Landroid/graphics/drawable/Drawable;)[F

    move-result-object v5

    .line 683
    if-eqz v5, :cond_52

    aget v0, v5, v2

    int-to-float v3, v4

    mul-float/2addr v0, v3

    move v3, v0

    .line 684
    :goto_38
    if-eqz v5, :cond_54

    aget v0, v5, v6

    int-to-float v1, v4

    mul-float/2addr v0, v1

    .line 685
    :goto_3e
    const/4 v1, 0x2

    new-array v1, v1, [F

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v5

    int-to-float v5, v5

    add-float/2addr v5, p1

    add-float/2addr v5, v3

    aput v5, v1, v2

    int-to-float v2, v4

    sub-float/2addr v2, v3

    sub-float v0, v2, v0

    aput v0, v1, v6

    move-object v0, v1

    goto :goto_b

    :cond_52
    move v3, v1

    .line 683
    goto :goto_38

    :cond_54
    move v0, v1

    .line 684
    goto :goto_3e

    :cond_56
    move-object v0, v3

    .line 687
    goto :goto_b

    .line 689
    :cond_58
    const/4 v0, 0x3

    if-ge p2, v0, :cond_5f

    instance-of v0, p0, Landroid/view/ViewGroup;

    if-nez v0, :cond_61

    :cond_5f
    move-object v0, v3

    goto :goto_b

    .line 690
    :cond_61
    check-cast p0, Landroid/view/ViewGroup;

    move v0, v2

    .line 691
    :goto_64
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_81

    .line 692
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 693
    invoke-virtual {v1}, Landroid/view/View;->getTop()I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v2, p1

    add-int/lit8 v4, p2, 0x1

    invoke-static {v1, v2, v4}, Ldev/flexy/squarewidgets/Entry;->findIcon(Landroid/view/View;FI)[F

    move-result-object v1

    .line 694
    if-eqz v1, :cond_7e

    move-object v0, v1

    goto :goto_b

    .line 691
    :cond_7e
    add-int/lit8 v0, v0, 0x1

    goto :goto_64

    :cond_81
    move-object v0, v3

    .line 696
    goto :goto_b
.end method

.method private static declared-synchronized hookAnimationCleanup()V
    .registers 7

    .prologue
    const/4 v0, 0x0

    .line 262
    const-class v1, Ldev/flexy/squarewidgets/Entry;

    monitor-enter v1

    :try_start_4
    sget-boolean v2, Ldev/flexy/squarewidgets/Entry;->cleanupHooked:Z
    :try_end_6
    .catchall {:try_start_4 .. :try_end_6} :catchall_33

    if-eqz v2, :cond_a

    .line 288
    :goto_8
    monitor-exit v1

    return-void

    .line 263
    :cond_a
    const/4 v2, 0x1

    :try_start_b
    sput-boolean v2, Ldev/flexy/squarewidgets/Entry;->cleanupHooked:Z

    .line 264
    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "removeView"

    aput-object v4, v2, v3

    const/4 v3, 0x1

    const-string v4, "removeViewInLayout"

    aput-object v4, v2, v3

    array-length v3, v2

    :goto_1b
    if-ge v0, v3, :cond_2c

    aget-object v4, v2, v0

    .line 265
    const-class v5, Landroid/view/ViewGroup;

    new-instance v6, Ldev/flexy/squarewidgets/Entry$5;

    invoke-direct {v6}, Ldev/flexy/squarewidgets/Entry$5;-><init>()V

    invoke-static {v5, v4, v6}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 264
    add-int/lit8 v0, v0, 0x1

    goto :goto_1b

    .line 287
    :cond_2c
    const-string v0, "window redrawn after the launch animation\'s copies go"

    const/4 v2, 0x0

    invoke-static {v0, v2}, Ldev/flexy/squarewidgets/Entry;->log(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_32
    .catchall {:try_start_b .. :try_end_32} :catchall_33

    goto :goto_8

    .line 262
    :catchall_33
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method private static declared-synchronized hookGridClass(Ljava/lang/Class;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class",
            "<*>;)V"
        }
    .end annotation

    .prologue
    .line 190
    const-class v1, Ldev/flexy/squarewidgets/Entry;

    monitor-enter v1

    :try_start_3
    sget-boolean v0, Ldev/flexy/squarewidgets/Entry;->layoutHooked:Z
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_3d

    if-eqz v0, :cond_9

    .line 250
    :goto_7
    monitor-exit v1

    return-void

    .line 191
    :cond_9
    const/4 v0, 0x1

    :try_start_a
    sput-boolean v0, Ldev/flexy/squarewidgets/Entry;->layoutHooked:Z

    .line 192
    const-class v0, Landroid/view/View;

    const-string v2, "layout"

    new-instance v3, Ldev/flexy/squarewidgets/Entry$4;

    invoke-direct {v3}, Ldev/flexy/squarewidgets/Entry$4;-><init>()V

    invoke-static {v0, v2, v3}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 248
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "widget layouts rewritten in View#layout (grid "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ")"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    invoke-static {v0, v2}, Ldev/flexy/squarewidgets/Entry;->log(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 249
    invoke-static {}, Ldev/flexy/squarewidgets/Entry;->hookAnimationCleanup()V
    :try_end_3c
    .catchall {:try_start_a .. :try_end_3c} :catchall_3d

    goto :goto_7

    .line 190
    :catchall_3d
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method private static declared-synchronized hookHostClass(Ljava/lang/Class;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class",
            "<*>;)V"
        }
    .end annotation

    .prologue
    .line 138
    const-class v2, Ldev/flexy/squarewidgets/Entry;

    monitor-enter v2

    :try_start_3
    sget-object v0, Ldev/flexy/squarewidgets/Entry;->HOOKED:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_8
    .catchall {:try_start_3 .. :try_end_8} :catchall_54

    move-result v0

    if-nez v0, :cond_d

    .line 177
    :cond_b
    :goto_b
    monitor-exit v2

    return-void

    .line 139
    :cond_d
    :try_start_d
    const-class v1, Landroid/widget/FrameLayout;

    move-object v0, p0

    .line 140
    :goto_10
    if-eqz v0, :cond_5c

    const-class v3, Landroid/widget/FrameLayout;

    if-eq v0, v3, :cond_5c

    .line 142
    const-string v3, "onMeasure"

    invoke-static {v0, v3}, Ldev/flexy/squarewidgets/Entry;->declares(Ljava/lang/Class;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_57

    .line 147
    :goto_1e
    if-eq v0, p0, :cond_28

    sget-object v1, Ldev/flexy/squarewidgets/Entry;->HOOKED:Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 148
    :cond_28
    const-string v1, "onMeasure"

    new-instance v3, Ldev/flexy/squarewidgets/Entry$3;

    invoke-direct {v3}, Ldev/flexy/squarewidgets/Entry$3;-><init>()V

    invoke-static {v0, v1, v3}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 176
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "widgets measured in "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "#onMeasure"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ldev/flexy/squarewidgets/Entry;->log(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_53
    .catchall {:try_start_d .. :try_end_53} :catchall_54

    goto :goto_b

    .line 138
    :catchall_54
    move-exception v0

    monitor-exit v2

    throw v0

    .line 141
    :cond_57
    :try_start_57
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;
    :try_end_5a
    .catchall {:try_start_57 .. :try_end_5a} :catchall_54

    move-result-object v0

    goto :goto_10

    :cond_5c
    move-object v0, v1

    goto :goto_1e
.end method

.method private static iconMetrics(Landroid/view/ViewGroup;Landroid/view/View;)[F
    .registers 13

    .prologue
    const/4 v10, 0x1

    const/4 v2, 0x0

    .line 658
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    .line 659
    sget-object v0, Ldev/flexy/squarewidgets/Entry;->ICON_CACHE:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/Object;

    .line 660
    if-eqz v0, :cond_25

    aget-object v1, v0, v2

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    sub-long v6, v4, v6

    const-wide/16 v8, 0x32

    cmp-long v1, v6, v8

    if-gez v1, :cond_25

    aget-object v0, v0, v10

    check-cast v0, [F

    .line 670
    :goto_24
    return-object v0

    :cond_25
    move v0, v2

    .line 661
    :goto_26
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_5a

    .line 662
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 663
    if-eq v1, p1, :cond_3e

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v3

    if-nez v3, :cond_3e

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v3

    if-gtz v3, :cond_41

    .line 661
    :cond_3e
    add-int/lit8 v0, v0, 0x1

    goto :goto_26

    .line 664
    :cond_41
    const/4 v3, 0x0

    invoke-static {v1, v3, v2}, Ldev/flexy/squarewidgets/Entry;->findIcon(Landroid/view/View;FI)[F

    move-result-object v1

    .line 665
    if-eqz v1, :cond_3e

    .line 666
    sget-object v0, Ldev/flexy/squarewidgets/Entry;->ICON_CACHE:Ljava/util/Map;

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    aput-object v4, v3, v2

    aput-object v1, v3, v10

    invoke-interface {v0, p0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, v1

    .line 667
    goto :goto_24

    .line 670
    :cond_5a
    const/4 v0, 0x0

    goto :goto_24
.end method

.method private static innerOf(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    .registers 6

    .prologue
    const/4 v1, 0x0

    .line 742
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    .line 744
    sget-object v0, Ldev/flexy/squarewidgets/Entry;->INNER:Ljava/util/Map;

    invoke-interface {v0, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 745
    sget-object v0, Ldev/flexy/squarewidgets/Entry;->INNER:Ljava/util/Map;

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/reflect/Field;

    .line 761
    :goto_15
    if-eqz v0, :cond_40

    :try_start_17
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/Drawable;
    :try_end_1d
    .catch Ljava/lang/Throwable; {:try_start_17 .. :try_end_1d} :catch_42

    :goto_1d
    move-object v1, v0

    .line 763
    :goto_1e
    return-object v1

    .line 749
    :cond_1f
    :try_start_1f
    const-string v0, "inner"

    invoke-virtual {v2, v0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 750
    const-class v3, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z
    :try_end_2e
    .catch Ljava/lang/Throwable; {:try_start_1f .. :try_end_2e} :catch_3d

    move-result v3

    if-nez v3, :cond_38

    move-object v0, v1

    .line 758
    :goto_32
    sget-object v3, Ldev/flexy/squarewidgets/Entry;->INNER:Ljava/util/Map;

    invoke-interface {v3, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_15

    .line 753
    :cond_38
    const/4 v3, 0x1

    :try_start_39
    invoke-virtual {v0, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V
    :try_end_3c
    .catch Ljava/lang/Throwable; {:try_start_39 .. :try_end_3c} :catch_3d

    goto :goto_32

    .line 755
    :catch_3d
    move-exception v0

    move-object v0, v1

    .line 756
    goto :goto_32

    :cond_40
    move-object v0, v1

    .line 761
    goto :goto_1d

    .line 762
    :catch_42
    move-exception v0

    goto :goto_1e
.end method

.method private static intFields(Ljava/lang/Object;)Ljava/lang/String;
    .registers 9

    .prologue
    .line 917
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 918
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    move-object v1, v0

    :goto_a
    if-eqz v1, :cond_5f

    const-class v0, Ljava/lang/Object;

    if-eq v1, v0, :cond_5f

    .line 919
    invoke-virtual {v1}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v3

    array-length v4, v3

    const/4 v0, 0x0

    :goto_16
    if-ge v0, v4, :cond_59

    aget-object v5, v3, v0

    .line 920
    invoke-virtual {v5}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v6

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-eq v6, v7, :cond_2d

    invoke-virtual {v5}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v6

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-eq v6, v7, :cond_2d

    .line 919
    :cond_2a
    :goto_2a
    add-int/lit8 v0, v0, 0x1

    goto :goto_16

    .line 921
    :cond_2d
    invoke-virtual {v5}, Ljava/lang/reflect/Field;->getModifiers()I

    move-result v6

    invoke-static {v6}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v6

    if-nez v6, :cond_2a

    .line 923
    const/4 v6, 0x1

    :try_start_38
    invoke-virtual {v5, v6}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 924
    invoke-virtual {v5}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const/16 v7, 0x3d

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v5, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    const/16 v6, 0x20

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_56
    .catch Ljava/lang/Throwable; {:try_start_38 .. :try_end_56} :catch_57

    goto :goto_2a

    .line 925
    :catch_57
    move-exception v5

    goto :goto_2a

    .line 918
    :cond_59
    invoke-virtual {v1}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    move-object v1, v0

    goto :goto_a

    .line 930
    :cond_5f
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static isHomeGrid(Ljava/lang/Class;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class",
            "<*>;)Z"
        }
    .end annotation

    .prologue
    .line 602
    sget-object v0, Ldev/flexy/squarewidgets/Entry;->HOME_GRID:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    .line 603
    if-nez v0, :cond_1d

    .line 604
    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, ".WorkspaceCellLayout"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 605
    sget-object v1, Ldev/flexy/squarewidgets/Entry;->HOME_GRID:Ljava/util/Map;

    invoke-interface {v1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 607
    :cond_1d
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method private static layoutSpans(Ljava/lang/Object;)[I
    .registers 13

    .prologue
    const/4 v2, 0x2

    const/4 v1, 0x0

    const/4 v4, 0x0

    const/4 v3, 0x1

    .line 825
    if-nez p0, :cond_7

    .line 852
    :cond_6
    :goto_6
    return-object v1

    .line 826
    :cond_7
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    .line 827
    sget-object v0, Ldev/flexy/squarewidgets/Entry;->SPAN_FIELDS:Ljava/util/Map;

    invoke-interface {v0, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/reflect/Field;

    .line 828
    if-nez v0, :cond_84

    .line 829
    new-array v0, v2, [Ljava/lang/reflect/Field;

    move-object v6, v7

    .line 830
    :goto_18
    if-eqz v6, :cond_7f

    const-class v2, Ljava/lang/Object;

    if-eq v6, v2, :cond_7f

    .line 831
    invoke-virtual {v6}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v8

    array-length v9, v8

    move v5, v4

    :goto_24
    if-ge v5, v9, :cond_79

    aget-object v10, v8, v5

    .line 832
    invoke-virtual {v10}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v2

    sget-object v11, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v2, v11, :cond_3a

    invoke-virtual {v10}, Ljava/lang/reflect/Field;->getModifiers()I

    move-result v2

    invoke-static {v2}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v2

    if-eqz v2, :cond_3e

    .line 831
    :cond_3a
    :goto_3a
    add-int/lit8 v2, v5, 0x1

    move v5, v2

    goto :goto_24

    .line 835
    :cond_3e
    invoke-virtual {v10}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v2

    sget-object v11, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v11}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    .line 836
    const-string v11, "hspan"

    invoke-virtual {v2, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_58

    const-string v11, "spanx"

    invoke-virtual {v2, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_65

    :cond_58
    move v2, v4

    .line 838
    :goto_59
    if-ltz v2, :cond_3a

    aget-object v11, v0, v2

    if-nez v11, :cond_3a

    .line 839
    invoke-virtual {v10, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 840
    aput-object v10, v0, v2

    goto :goto_3a

    .line 837
    :cond_65
    const-string v11, "vspan"

    invoke-virtual {v2, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_75

    const-string v11, "spany"

    invoke-virtual {v2, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_77

    :cond_75
    move v2, v3

    goto :goto_59

    :cond_77
    const/4 v2, -0x1

    goto :goto_59

    .line 830
    :cond_79
    invoke-virtual {v6}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v2

    move-object v6, v2

    goto :goto_18

    .line 844
    :cond_7f
    sget-object v2, Ldev/flexy/squarewidgets/Entry;->SPAN_FIELDS:Ljava/util/Map;

    invoke-interface {v2, v7, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 846
    :cond_84
    aget-object v2, v0, v4

    if-eqz v2, :cond_6

    aget-object v2, v0, v3

    if-eqz v2, :cond_6

    .line 848
    const/4 v2, 0x0

    :try_start_8d
    aget-object v2, v0, v2

    invoke-virtual {v2, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v2

    .line 849
    const/4 v4, 0x1

    aget-object v0, v0, v4

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v4

    .line 850
    if-lt v2, v3, :cond_aa

    if-lt v4, v3, :cond_aa

    const/4 v0, 0x2

    new-array v0, v0, [I

    const/4 v3, 0x0

    aput v2, v0, v3

    const/4 v2, 0x1

    aput v4, v0, v2
    :try_end_a7
    .catch Ljava/lang/Throwable; {:try_start_8d .. :try_end_a7} :catch_ac

    :goto_a7
    move-object v1, v0

    goto/16 :goto_6

    :cond_aa
    move-object v0, v1

    goto :goto_a7

    .line 851
    :catch_ac
    move-exception v0

    goto/16 :goto_6
.end method

.method private static leftInWindow(Landroid/view/View;)I
    .registers 4

    .prologue
    .line 524
    const/4 v0, 0x0

    .line 526
    :goto_1
    if-eqz p0, :cond_12

    .line 527
    invoke-virtual {p0}, Landroid/view/View;->getLeft()I

    move-result v1

    add-int v2, v0, v1

    .line 528
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    .line 529
    instance-of v0, v1, Landroid/view/View;

    if-nez v0, :cond_13

    move v0, v2

    .line 533
    :cond_12
    return v0

    :cond_13
    move-object v0, v1

    .line 530
    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getScrollX()I

    move-result v0

    sub-int v0, v2, v0

    .line 531
    check-cast v1, Landroid/view/View;

    move-object p0, v1

    .line 532
    goto :goto_1
.end method

.method private static log(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 4

    .prologue
    .line 934
    if-nez p1, :cond_1e

    .line 935
    :goto_2
    const-string v0, "SquareWidgets"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 937
    :try_start_7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SquareWidgets: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_1d
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_1d} :catch_3a

    .line 941
    :goto_1d
    return-void

    .line 934
    :cond_1e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_2

    .line 938
    :catch_3a
    move-exception v0

    goto :goto_1d
.end method

.method private static lpInt(Ljava/lang/Object;Ljava/lang/String;)I
    .registers 7

    .prologue
    const/4 v1, -0x1

    .line 614
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "#"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 616
    sget-object v0, Ldev/flexy/squarewidgets/Entry;->LP_FIELDS:Ljava/util/Map;

    invoke-interface {v0, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_38

    .line 617
    sget-object v0, Ldev/flexy/squarewidgets/Entry;->LP_FIELDS:Ljava/util/Map;

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/reflect/Field;

    .line 631
    :goto_30
    if-eqz v0, :cond_54

    :try_start_32
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I
    :try_end_35
    .catch Ljava/lang/Throwable; {:try_start_32 .. :try_end_35} :catch_56

    move-result v0

    :goto_36
    move v1, v0

    .line 633
    :goto_37
    return v1

    .line 619
    :cond_38
    const/4 v0, 0x0

    .line 620
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    :goto_3d
    if-eqz v2, :cond_4e

    if-nez v0, :cond_4e

    .line 622
    :try_start_41
    invoke-virtual {v2, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 623
    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Ljava/lang/reflect/Field;->setAccessible(Z)V
    :try_end_49
    .catch Ljava/lang/NoSuchFieldException; {:try_start_41 .. :try_end_49} :catch_58

    .line 620
    :goto_49
    invoke-virtual {v2}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v2

    goto :goto_3d

    .line 628
    :cond_4e
    sget-object v2, Ldev/flexy/squarewidgets/Entry;->LP_FIELDS:Ljava/util/Map;

    invoke-interface {v2, v3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_30

    :cond_54
    move v0, v1

    .line 631
    goto :goto_36

    .line 632
    :catch_56
    move-exception v0

    goto :goto_37

    .line 624
    :catch_58
    move-exception v4

    goto :goto_49
.end method

.method private static opaque(Landroid/graphics/Bitmap;[II)Z
    .registers 11

    .prologue
    const/4 v7, 0x1

    const/4 v2, 0x0

    .line 769
    array-length v3, p1

    array-length v6, p1

    move-object v0, p0

    move-object v1, p1

    move v4, v2

    move v5, p2

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 770
    array-length v1, p1

    move v0, v2

    :goto_d
    if-ge v0, v1, :cond_1b

    aget v3, p1, v0

    .line 771
    ushr-int/lit8 v3, v3, 0x18

    const/16 v4, 0x40

    if-le v3, v4, :cond_18

    .line 773
    :goto_17
    return v7

    .line 770
    :cond_18
    add-int/lit8 v0, v0, 0x1

    goto :goto_d

    :cond_1b
    move v7, v2

    .line 773
    goto :goto_17
.end method

.method private static opaqueRows(Landroid/graphics/drawable/Drawable;)[F
    .registers 10

    .prologue
    const/4 v4, -0x1

    const/4 v3, 0x0

    const/4 v1, 0x0

    .line 704
    move v2, v1

    move-object v0, p0

    .line 705
    :goto_5
    const/4 v5, 0x3

    if-ge v2, v5, :cond_15

    if-eqz v0, :cond_15

    instance-of v5, v0, Landroid/graphics/drawable/BitmapDrawable;

    if-nez v5, :cond_15

    .line 706
    invoke-static {v0}, Ldev/flexy/squarewidgets/Entry;->innerOf(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 705
    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    .line 708
    :cond_15
    instance-of v2, v0, Landroid/graphics/drawable/BitmapDrawable;

    if-nez v2, :cond_1b

    move-object v0, v3

    .line 735
    :goto_1a
    return-object v0

    .line 709
    :cond_1b
    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v6

    .line 710
    if-eqz v6, :cond_2b

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    const/16 v2, 0x8

    if-ge v0, v2, :cond_2d

    :cond_2b
    move-object v0, v3

    goto :goto_1a

    .line 711
    :cond_2d
    sget-object v0, Ldev/flexy/squarewidgets/Entry;->OPAQUE:Ljava/util/Map;

    invoke-interface {v0, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3e

    sget-object v0, Ldev/flexy/squarewidgets/Entry;->OPAQUE:Ljava/util/Map;

    invoke-interface {v0, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    goto :goto_1a

    .line 714
    :cond_3e
    :try_start_3e
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v0

    sget-object v2, Landroid/graphics/Bitmap$Config;->HARDWARE:Landroid/graphics/Bitmap$Config;

    if-ne v0, v2, :cond_67

    .line 715
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/4 v2, 0x0

    invoke-virtual {v6, v0, v2}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    move-object v5, v0

    .line 716
    :goto_4e
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    .line 717
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    .line 718
    new-array v8, v0, [I

    move v0, v4

    .line 721
    :goto_59
    if-ge v1, v7, :cond_69

    if-gez v0, :cond_69

    .line 722
    invoke-static {v5, v8, v1}, Ldev/flexy/squarewidgets/Entry;->opaque(Landroid/graphics/Bitmap;[II)Z

    move-result v2

    if-eqz v2, :cond_64

    move v0, v1

    .line 721
    :cond_64
    add-int/lit8 v1, v1, 0x1

    goto :goto_59

    :cond_67
    move-object v5, v6

    .line 715
    goto :goto_4e

    .line 724
    :cond_69
    add-int/lit8 v2, v7, -0x1

    move v1, v4

    :goto_6c
    if-ltz v2, :cond_7a

    if-gez v1, :cond_7a

    .line 725
    invoke-static {v5, v8, v2}, Ldev/flexy/squarewidgets/Entry;->opaque(Landroid/graphics/Bitmap;[II)Z

    move-result v4

    if-eqz v4, :cond_77

    move v1, v2

    .line 724
    :cond_77
    add-int/lit8 v2, v2, -0x1

    goto :goto_6c

    .line 727
    :cond_7a
    if-ltz v0, :cond_a8

    if-le v1, v0, :cond_a8

    .line 728
    const/4 v2, 0x2

    new-array v2, v2, [F

    const/4 v4, 0x0

    int-to-float v0, v0

    int-to-float v8, v7

    div-float/2addr v0, v8

    aput v0, v2, v4

    const/4 v0, 0x1

    add-int/lit8 v4, v7, -0x1

    sub-int v1, v4, v1

    int-to-float v1, v1

    int-to-float v4, v7

    div-float/2addr v1, v4

    aput v1, v2, v0
    :try_end_91
    .catch Ljava/lang/Throwable; {:try_start_3e .. :try_end_91} :catch_9e

    move-object v0, v2

    .line 730
    :goto_92
    if-eq v5, v6, :cond_97

    :try_start_94
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_97
    .catch Ljava/lang/Throwable; {:try_start_94 .. :try_end_97} :catch_a6

    .line 734
    :cond_97
    :goto_97
    sget-object v1, Ldev/flexy/squarewidgets/Entry;->OPAQUE:Ljava/util/Map;

    invoke-interface {v1, v6, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_1a

    .line 731
    :catch_9e
    move-exception v1

    move-object v0, v3

    .line 732
    :goto_a0
    const-string v2, "icon picture"

    invoke-static {v2, v1}, Ldev/flexy/squarewidgets/Entry;->log(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_97

    .line 731
    :catch_a6
    move-exception v1

    goto :goto_a0

    :cond_a8
    move-object v0, v3

    goto :goto_92
.end method

.method private static portrait(Landroid/view/View;)Z
    .registers 3

    .prologue
    .line 537
    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v0

    .line 538
    if-eqz v0, :cond_12

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v1

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    if-le v1, v0, :cond_12

    const/4 v0, 0x1

    :goto_11
    return v0

    :cond_12
    const/4 v0, 0x0

    goto :goto_11
.end method

.method private static report(Landroid/view/View;)V
    .registers 6

    .prologue
    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 110
    invoke-static {p0}, Ldev/flexy/squarewidgets/Entry;->squareDp(Landroid/view/View;)[I

    move-result-object v1

    .line 111
    if-eqz v1, :cond_c

    instance-of v0, p0, Landroid/appwidget/AppWidgetHostView;

    if-nez v0, :cond_d

    .line 130
    :cond_c
    :goto_c
    return-void

    .line 112
    :cond_d
    sget-object v0, Ldev/flexy/squarewidgets/Entry;->REPORTED:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    .line 113
    if-eqz v0, :cond_23

    aget v2, v0, v3

    aget v3, v1, v3

    if-ne v2, v3, :cond_23

    aget v0, v0, v4

    aget v2, v1, v4

    if-eq v0, v2, :cond_c

    .line 114
    :cond_23
    sget-object v0, Ldev/flexy/squarewidgets/Entry;->REPORTED:Ljava/util/Map;

    invoke-interface {v0, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 115
    new-instance v0, Ldev/flexy/squarewidgets/Entry$2;

    invoke-direct {v0, p0, v1}, Ldev/flexy/squarewidgets/Entry$2;-><init>(Landroid/view/View;[I)V

    invoke-virtual {p0, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    goto :goto_c
.end method

.method private static rowPitch(FLandroid/view/View;)F
    .registers 4

    .prologue
    .line 452
    invoke-virtual {p1}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v0

    .line 453
    invoke-static {p1}, Ldev/flexy/squarewidgets/Entry;->portrait(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_14

    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->rowPitch()F

    move-result v1

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    mul-float p0, v1, v0

    :cond_14
    return p0
.end method

.method private static sharedUnit([IF)F
    .registers 7

    .prologue
    .line 308
    const/4 v0, 0x0

    aget v0, p0, v0

    int-to-long v0, v0

    const/16 v2, 0x20

    shl-long/2addr v0, v2

    const/4 v2, 0x1

    aget v2, p0, v2

    int-to-long v2, v2

    or-long/2addr v2, v0

    .line 309
    sget-object v0, Ldev/flexy/squarewidgets/Entry;->UNITS:Ljava/util/Map;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    .line 310
    if-eqz v0, :cond_26

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    const v4, 0x3c23d70a    # 0.01f

    sub-float/2addr v1, v4

    cmpg-float v1, p1, v1

    if-gez v1, :cond_5d

    .line 311
    :cond_26
    sget-object v1, Ldev/flexy/squarewidgets/Entry;->UNITS:Ljava/util/Map;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 312
    if-eqz v0, :cond_61

    .line 314
    new-instance v0, Ljava/util/ArrayList;

    sget-object v1, Ldev/flexy/squarewidgets/Entry;->FRAME:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_44
    :goto_44
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_61

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 315
    if-eqz v0, :cond_44

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v0}, Ldev/flexy/squarewidgets/Entry$$Lambda$1;->lambdaFactory$(Landroid/view/View;)Ljava/lang/Runnable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    goto :goto_44

    .line 320
    :cond_5d
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result p1

    :cond_61
    return p1
.end method

.method private static sourceName(Ljava/lang/Class;)Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class",
            "<*>;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .prologue
    .line 794
    sget-object v0, Ldev/flexy/squarewidgets/Entry;->SOURCE_NAMES:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 795
    if-nez v0, :cond_26

    .line 796
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "layout params of "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 797
    sget-object v1, Ldev/flexy/squarewidgets/Entry;->SOURCE_NAMES:Ljava/util/Map;

    invoke-interface {v1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 799
    :cond_26
    return-object v0
.end method

.method private static spans(Landroid/view/View;Landroid/view/ViewGroup;II)[I
    .registers 10

    .prologue
    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x2

    const/4 v5, 0x0

    const/4 v4, 0x1

    .line 803
    :goto_5
    if-eqz p0, :cond_2c

    if-eq p0, p1, :cond_2c

    .line 804
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/squarewidgets/Entry;->layoutSpans(Ljava/lang/Object;)[I

    move-result-object v0

    .line 805
    if-eqz v0, :cond_1e

    .line 806
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-static {v1}, Ldev/flexy/squarewidgets/Entry;->sourceName(Ljava/lang/Class;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Ldev/flexy/squarewidgets/Entry;->spanSource:Ljava/lang/String;

    .line 820
    :goto_1d
    return-object v0

    .line 809
    :cond_1e
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 810
    instance-of v1, v0, Landroid/view/View;

    if-eqz v1, :cond_2a

    check-cast v0, Landroid/view/View;

    :goto_28
    move-object p0, v0

    .line 811
    goto :goto_5

    .line 810
    :cond_2a
    const/4 v0, 0x0

    goto :goto_28

    .line 812
    :cond_2c
    invoke-static {p1}, Ldev/flexy/squarewidgets/Entry;->cellSize(Landroid/view/ViewGroup;)[F

    move-result-object v1

    .line 813
    if-eqz v1, :cond_7d

    .line 814
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "cell size "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget v2, v1, v5

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "x"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget v2, v1, v4

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/flexy/squarewidgets/Entry;->spanSource:Ljava/lang/String;

    .line 815
    new-array v0, v3, [I

    int-to-float v2, p2

    aget v3, v1, v5

    div-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v4, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    aput v2, v0, v5

    int-to-float v2, p3

    aget v1, v1, v4

    div-float v1, v2, v1

    .line 816
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v4, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    aput v1, v0, v4

    goto :goto_1d

    .line 818
    :cond_7d
    int-to-float v0, p2

    int-to-float v1, p3

    div-float v1, v0, v1

    .line 819
    const-string v0, "guessed from the shape"

    sput-object v0, Ldev/flexy/squarewidgets/Entry;->spanSource:Ljava/lang/String;

    .line 820
    cmpl-float v0, v1, v2

    if-ltz v0, :cond_98

    new-array v0, v3, [I

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v4, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    aput v1, v0, v5

    aput v4, v0, v4

    goto :goto_1d

    .line 821
    :cond_98
    new-array v0, v3, [I

    aput v4, v0, v5

    div-float v1, v2, v1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v4, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    aput v1, v0, v4

    goto/16 :goto_1d
.end method

.method private static square(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 20

    .prologue
    .line 324
    move-object/from16 v0, p0

    iget-object v2, v0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    check-cast v2, Landroid/view/View;

    .line 325
    move-object/from16 v0, p0

    iget-object v3, v0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v4, 0x0

    aget-object v3, v3, v4

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 326
    move-object/from16 v0, p0

    iget-object v3, v0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v5, 0x1

    aget-object v3, v3, v5

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 327
    invoke-static {v4}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v5

    const/high16 v6, 0x40000000    # 2.0f

    if-ne v5, v6, :cond_30

    .line 328
    invoke-static {v3}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v5

    const/high16 v6, 0x40000000    # 2.0f

    if-eq v5, v6, :cond_36

    .line 329
    :cond_30
    sget-object v3, Ldev/flexy/squarewidgets/Entry;->FRAME:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 432
    :cond_35
    :goto_35
    return-void

    .line 332
    :cond_36
    invoke-static {v2}, Ldev/flexy/squarewidgets/Entry;->cellLayout(Landroid/view/View;)Landroid/view/ViewGroup;

    move-result-object v5

    .line 333
    if-nez v5, :cond_42

    .line 334
    sget-object v3, Ldev/flexy/squarewidgets/Entry;->FRAME:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_35

    .line 337
    :cond_42
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-static {v6}, Ldev/flexy/squarewidgets/Entry;->isHomeGrid(Ljava/lang/Class;)Z

    move-result v6

    if-eqz v6, :cond_53

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-static {v6}, Ldev/flexy/squarewidgets/Entry;->hookGridClass(Ljava/lang/Class;)V

    .line 338
    :cond_53
    invoke-static {v4}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v11

    .line 339
    invoke-static {v3}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v12

    .line 340
    if-lez v11, :cond_35

    if-lez v12, :cond_35

    .line 341
    invoke-static {v2, v5, v11, v12}, Ldev/flexy/squarewidgets/Entry;->spans(Landroid/view/View;Landroid/view/ViewGroup;II)[I

    move-result-object v13

    .line 342
    invoke-static {v2, v5}, Ldev/flexy/squarewidgets/Entry;->cellChild(Landroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v10

    .line 343
    if-eqz v10, :cond_10a

    invoke-static {v5, v10}, Ldev/flexy/squarewidgets/Grid;->metrics(Landroid/view/ViewGroup;Landroid/view/View;)[F

    move-result-object v3

    move-object v9, v3

    .line 346
    :goto_6e
    const/4 v8, 0x0

    .line 347
    const/4 v7, 0x0

    .line 348
    const/high16 v6, 0x3f800000    # 1.0f

    .line 349
    if-eqz v9, :cond_33d

    invoke-virtual {v10}, Landroid/view/View;->getHeight()I

    move-result v3

    if-lez v3, :cond_33d

    invoke-virtual {v10}, Landroid/view/View;->getWidth()I

    move-result v3

    if-lez v3, :cond_33d

    .line 351
    invoke-virtual {v10}, Landroid/view/View;->getWidth()I

    move-result v3

    int-to-float v3, v3

    const/4 v4, 0x0

    aget v4, v13, v4

    int-to-float v4, v4

    div-float/2addr v3, v4

    invoke-static {v3, v2}, Ldev/flexy/squarewidgets/Entry;->colPitch(FLandroid/view/View;)F

    move-result v3

    .line 352
    invoke-virtual {v10}, Landroid/view/View;->getHeight()I

    move-result v4

    int-to-float v4, v4

    const/4 v5, 0x1

    aget v5, v13, v5

    int-to-float v5, v5

    div-float/2addr v4, v5

    invoke-static {v3, v2}, Ldev/flexy/squarewidgets/Entry;->rowPitch(FLandroid/view/View;)F

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    .line 353
    const/4 v5, 0x1

    aget v8, v9, v5

    .line 354
    const/4 v5, 0x0

    sub-float v6, v4, v8

    invoke-static {v5, v6}, Ljava/lang/Math;->max(FF)F

    .line 357
    const/4 v5, 0x1

    aget v5, v13, v5

    add-int/lit8 v5, v5, -0x1

    int-to-float v5, v5

    mul-float/2addr v4, v5

    add-float/2addr v4, v8

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    .line 358
    const/4 v5, 0x0

    aget v5, v13, v5

    add-int/lit8 v5, v5, -0x1

    int-to-float v5, v5

    mul-float/2addr v3, v5

    add-float/2addr v3, v8

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v3, v13}, Ldev/flexy/squarewidgets/Grid;->wide(I[I)I

    move-result v3

    .line 361
    const/4 v5, 0x0

    aget v5, v13, v5

    const/4 v6, 0x1

    aget v6, v13, v6

    if-ne v5, v6, :cond_ca

    move v3, v4

    .line 362
    :cond_ca
    invoke-virtual {v10}, Landroid/view/View;->getWidth()I

    move-result v5

    invoke-static {v3, v5}, Ljava/lang/Math;->min(II)I

    move-result v14

    .line 363
    invoke-virtual {v10}, Landroid/view/View;->getHeight()I

    move-result v3

    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 364
    const/4 v4, 0x0

    aget v4, v13, v4

    const/4 v5, 0x1

    aget v5, v13, v5

    if-ne v4, v5, :cond_3d3

    invoke-static {v3, v14}, Ljava/lang/Math;->min(II)I

    move-result v3

    move v5, v3

    .line 367
    :goto_e7
    const/4 v7, 0x0

    .line 368
    const/4 v3, 0x0

    .line 369
    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    move v6, v3

    :goto_ee
    instance-of v3, v4, Landroid/view/View;

    if-eqz v3, :cond_10e

    if-eq v4, v10, :cond_10e

    move-object v3, v4

    .line 371
    check-cast v3, Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getLeft()I

    move-result v3

    add-int/2addr v7, v3

    move-object v3, v4

    .line 372
    check-cast v3, Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getTop()I

    move-result v3

    add-int/2addr v3, v6

    .line 370
    invoke-interface {v4}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    move v6, v3

    goto :goto_ee

    .line 343
    :cond_10a
    const/4 v3, 0x0

    move-object v9, v3

    goto/16 :goto_6e

    .line 374
    :cond_10e
    invoke-virtual {v10}, Landroid/view/View;->getWidth()I

    move-result v3

    sub-int/2addr v3, v14

    int-to-float v3, v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    sub-int/2addr v3, v7

    int-to-float v10, v3

    .line 375
    const/4 v3, 0x0

    aget v3, v9, v3

    sub-int v4, v5, v5

    int-to-float v4, v4

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v4, v7

    add-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    sub-int/2addr v3, v6

    int-to-float v15, v3

    .line 379
    invoke-virtual {v2}, Landroid/view/View;->getScaleX()F

    move-result v3

    const/4 v4, 0x0

    cmpl-float v3, v3, v4

    if-lez v3, :cond_327

    invoke-virtual {v2}, Landroid/view/View;->getScaleX()F

    move-result v3

    .line 380
    :goto_13a
    invoke-virtual {v2}, Landroid/view/View;->getScaleY()F

    move-result v4

    const/4 v6, 0x0

    cmpl-float v4, v4, v6

    if-lez v4, :cond_32b

    invoke-virtual {v2}, Landroid/view/View;->getScaleY()F

    move-result v4

    .line 381
    :goto_147
    int-to-float v6, v14

    div-float/2addr v6, v3

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v14

    .line 382
    int-to-float v5, v5

    div-float/2addr v5, v4

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v16

    .line 383
    invoke-virtual {v2}, Landroid/view/View;->isPivotSet()Z

    move-result v5

    if-eqz v5, :cond_32f

    invoke-virtual {v2}, Landroid/view/View;->getPivotX()F

    move-result v5

    .line 384
    :goto_15d
    invoke-virtual {v2}, Landroid/view/View;->isPivotSet()Z

    move-result v6

    if-eqz v6, :cond_335

    invoke-virtual {v2}, Landroid/view/View;->getPivotY()F

    move-result v6

    .line 387
    :goto_167
    const/4 v7, 0x7

    new-array v7, v7, [I

    const/16 v17, 0x0

    const/high16 v18, 0x3f800000    # 1.0f

    sub-float v18, v18, v3

    mul-float v5, v5, v18

    sub-float v5, v10, v5

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    aput v5, v7, v17

    const/4 v5, 0x1

    const/high16 v17, 0x3f800000    # 1.0f

    sub-float v4, v17, v4

    mul-float/2addr v4, v6

    sub-float v4, v15, v4

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    aput v4, v7, v5

    const/4 v4, 0x2

    aput v14, v7, v4

    const/4 v4, 0x3

    aput v16, v7, v4

    const/4 v4, 0x4

    const/4 v5, 0x1

    aput v5, v7, v4

    const/4 v4, 0x5

    .line 388
    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v5

    aput v5, v7, v4

    const/4 v4, 0x6

    invoke-static {v15}, Ljava/lang/Math;->round(F)I

    move-result v5

    aput v5, v7, v4

    .line 389
    const/4 v4, 0x0

    aget v6, v9, v4

    .line 392
    sget-object v4, Ldev/flexy/squarewidgets/Entry;->RETRIES:Ljava/util/Map;

    invoke-interface {v4, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move v4, v3

    move v5, v8

    move v9, v6

    move-object v10, v7

    .line 410
    :goto_1ac
    sget-object v3, Ldev/flexy/squarewidgets/Entry;->FRAME:Ljava/util/Map;

    invoke-interface {v3, v2, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 411
    invoke-static {v2}, Ldev/flexy/squarewidgets/Entry;->report(Landroid/view/View;)V

    .line 412
    move-object/from16 v0, p0

    iget-object v3, v0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v6, 0x0

    const/4 v7, 0x2

    aget v7, v10, v7

    const/high16 v8, 0x40000000    # 2.0f

    invoke-static {v7, v8}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v3, v6

    .line 413
    move-object/from16 v0, p0

    iget-object v3, v0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v6, 0x1

    const/4 v7, 0x3

    aget v7, v10, v7

    const/high16 v8, 0x40000000    # 2.0f

    invoke-static {v7, v8}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v3, v6

    .line 417
    const/4 v3, 0x0

    aget v3, v13, v3

    int-to-long v6, v3

    const/16 v3, 0x38

    shl-long/2addr v6, v3

    const/4 v3, 0x1

    aget v3, v13, v3

    int-to-long v14, v3

    const/16 v3, 0x30

    shl-long/2addr v14, v3

    or-long/2addr v6, v14

    const v3, 0xffff

    and-int/2addr v3, v11

    int-to-long v14, v3

    const/16 v3, 0x20

    shl-long/2addr v14, v3

    or-long/2addr v6, v14

    const v3, 0xffff

    and-int/2addr v3, v12

    int-to-long v14, v3

    const/16 v3, 0x10

    shl-long/2addr v14, v3

    or-long/2addr v6, v14

    const/4 v3, 0x2

    aget v3, v10, v3

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x8

    const/4 v8, 0x3

    aget v8, v10, v8

    and-int/lit16 v8, v8, 0xff

    or-int/2addr v3, v8

    int-to-long v14, v3

    const/4 v3, 0x2

    aget v3, v10, v3

    int-to-long v0, v3

    move-wide/from16 v16, v0

    const/16 v3, 0x28

    shl-long v16, v16, v3

    xor-long v14, v14, v16

    const/4 v3, 0x3

    aget v3, v10, v3

    int-to-long v0, v3

    move-wide/from16 v16, v0

    const/16 v3, 0x18

    shl-long v16, v16, v3

    xor-long v14, v14, v16

    const/4 v3, 0x4

    aget v3, v10, v3

    int-to-long v0, v3

    move-wide/from16 v16, v0

    xor-long v14, v14, v16

    or-long/2addr v6, v14

    .line 420
    sget-object v3, Ldev/flexy/squarewidgets/Entry;->NOTES:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    .line 421
    if-eqz v3, :cond_23e

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v14

    cmp-long v3, v14, v6

    if-eqz v3, :cond_35

    .line 422
    :cond_23e
    sget-object v3, Ldev/flexy/squarewidgets/Entry;->NOTES:Ljava/util/Map;

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v3, v2, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 423
    const/4 v3, 0x4

    aget v3, v10, v3

    const/4 v6, 0x1

    if-ne v3, v6, :cond_3cf

    .line 425
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "lined up with the icons (icon top "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 424
    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, ", scale "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", size "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 425
    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ")"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 427
    :goto_282
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "@"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 428
    invoke-static {v2}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v2

    .line 427
    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ": "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/4 v4, 0x0

    aget v4, v13, v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "x"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/4 v4, 0x1

    aget v4, v13, v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " cells ("

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v4, Ldev/flexy/squarewidgets/Entry;->spanSource:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "), "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "x"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " px -> "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/4 v4, 0x2

    aget v4, v10, v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "x"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/4 v4, 0x3

    aget v4, v10, v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " px at "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/4 v4, 0x0

    aget v4, v10, v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ","

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/4 v4, 0x1

    aget v4, v10, v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ", "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v2, v3}, Ldev/flexy/squarewidgets/Entry;->log(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto/16 :goto_35

    .line 379
    :cond_327
    const/high16 v3, 0x3f800000    # 1.0f

    goto/16 :goto_13a

    .line 380
    :cond_32b
    const/high16 v4, 0x3f800000    # 1.0f

    goto/16 :goto_147

    .line 383
    :cond_32f
    int-to-float v5, v14

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    goto/16 :goto_15d

    .line 384
    :cond_335
    move/from16 v0, v16

    int-to-float v6, v0

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v6, v7

    goto/16 :goto_167

    .line 394
    :cond_33d
    invoke-virtual {v2}, Landroid/view/View;->getScaleX()F

    move-result v3

    const/4 v4, 0x0

    cmpl-float v3, v3, v4

    if-lez v3, :cond_3c2

    invoke-virtual {v2}, Landroid/view/View;->getScaleX()F

    move-result v3

    .line 395
    :goto_34a
    int-to-float v4, v11

    const/4 v5, 0x0

    aget v5, v13, v5

    int-to-float v5, v5

    div-float/2addr v4, v5

    int-to-float v5, v12

    const/4 v9, 0x1

    aget v9, v13, v9

    int-to-float v9, v9

    div-float/2addr v5, v9

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    mul-float/2addr v4, v3

    invoke-static {v13, v4}, Ldev/flexy/squarewidgets/Entry;->sharedUnit([IF)F

    move-result v4

    div-float v3, v4, v3

    .line 397
    const/4 v4, 0x0

    aget v4, v13, v4

    int-to-float v4, v4

    mul-float/2addr v4, v3

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v11, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 398
    const/4 v5, 0x1

    aget v5, v13, v5

    int-to-float v5, v5

    mul-float/2addr v3, v5

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v12, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 399
    const/4 v5, 0x5

    new-array v10, v5, [I

    const/4 v5, 0x0

    sub-int v9, v11, v4

    div-int/lit8 v9, v9, 0x2

    aput v9, v10, v5

    const/4 v5, 0x1

    sub-int v9, v12, v3

    div-int/lit8 v9, v9, 0x2

    aput v9, v10, v5

    const/4 v5, 0x2

    aput v4, v10, v5

    const/4 v4, 0x3

    aput v3, v10, v4

    const/4 v3, 0x4

    const/4 v4, 0x0

    aput v4, v10, v3

    .line 403
    sget-object v3, Ldev/flexy/squarewidgets/Entry;->RETRIES:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    .line 404
    if-nez v3, :cond_3c5

    const/4 v3, 0x0

    .line 405
    :goto_3a1
    const/4 v4, 0x6

    if-ge v3, v4, :cond_3bd

    .line 406
    sget-object v4, Ldev/flexy/squarewidgets/Entry;->RETRIES:Ljava/util/Map;

    add-int/lit8 v5, v3, 0x1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v2, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 407
    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v2}, Ldev/flexy/squarewidgets/Entry$$Lambda$4;->lambdaFactory$(Landroid/view/View;)Ljava/lang/Runnable;

    move-result-object v9

    if-nez v3, :cond_3ca

    const-wide/16 v4, 0x0

    :goto_3ba
    invoke-virtual {v2, v9, v4, v5}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_3bd
    move v4, v6

    move v5, v7

    move v9, v8

    goto/16 :goto_1ac

    .line 394
    :cond_3c2
    const/high16 v3, 0x3f800000    # 1.0f

    goto :goto_34a

    .line 404
    :cond_3c5
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    goto :goto_3a1

    .line 407
    :cond_3ca
    const-wide/16 v4, 0x50

    int-to-long v14, v3

    mul-long/2addr v4, v14

    goto :goto_3ba

    .line 426
    :cond_3cf
    const-string v3, "no icon on this page to line up with, centred"

    goto/16 :goto_282

    :cond_3d3
    move v5, v3

    goto/16 :goto_e7
.end method

.method private static squareDp(Landroid/view/View;)[I
    .registers 8

    .prologue
    const/4 v6, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x1

    .line 97
    sget-object v0, Ldev/flexy/squarewidgets/Entry;->FRAME:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    .line 98
    if-eqz v0, :cond_15

    aget v1, v0, v4

    if-lez v1, :cond_15

    aget v1, v0, v6

    if-gtz v1, :cond_17

    :cond_15
    const/4 v0, 0x0

    .line 100
    :goto_16
    return-object v0

    .line 99
    :cond_17
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v2, v1, Landroid/util/DisplayMetrics;->density:F

    .line 100
    new-array v1, v4, [I

    const/4 v3, 0x0

    aget v4, v0, v4

    int-to-float v4, v4

    div-float/2addr v4, v2

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    aput v4, v1, v3

    aget v0, v0, v6

    int-to-float v0, v0

    div-float/2addr v0, v2

    .line 101
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v5, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    aput v0, v1, v5

    move-object v0, v1

    .line 100
    goto :goto_16
.end method

.method private static topInWindow(Landroid/view/View;)I
    .registers 4

    .prologue
    .line 543
    const/4 v0, 0x0

    .line 545
    :goto_1
    if-eqz p0, :cond_12

    .line 546
    invoke-virtual {p0}, Landroid/view/View;->getTop()I

    move-result v1

    add-int v2, v0, v1

    .line 547
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    .line 548
    instance-of v0, v1, Landroid/view/View;

    if-nez v0, :cond_13

    move v0, v2

    .line 552
    :cond_12
    return v0

    :cond_13
    move-object v0, v1

    .line 549
    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getScrollY()I

    move-result v0

    sub-int v0, v2, v0

    .line 550
    check-cast v1, Landroid/view/View;

    move-object p0, v1

    .line 551
    goto :goto_1
.end method


# virtual methods
.method public handleLoadPackage(Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;)V
    .registers 6

    .prologue
    const/4 v3, 0x0

    .line 63
    const-string v0, "com.sec.android.app.launcher"

    iget-object v1, p1, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c

    .line 82
    :goto_b
    return-void

    .line 64
    :cond_c
    iget-object v0, p1, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->classLoader:Ljava/lang/ClassLoader;

    sput-object v0, Ldev/flexy/squarewidgets/Entry;->loader:Ljava/lang/ClassLoader;

    .line 66
    const-class v0, Landroid/appwidget/AppWidgetHostView;

    new-instance v1, Ldev/flexy/squarewidgets/Entry$1;

    invoke-direct {v1, p0}, Ldev/flexy/squarewidgets/Entry$1;-><init>(Ldev/flexy/squarewidgets/Entry;)V

    invoke-static {v0, v1}, Lde/robv/android/xposed/XposedBridge;->hookAllConstructors(Ljava/lang/Class;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 77
    :try_start_1a
    const-string v0, "com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceCellLayout"

    const/4 v1, 0x0

    sget-object v2, Ldev/flexy/squarewidgets/Entry;->loader:Ljava/lang/ClassLoader;

    invoke-static {v0, v1, v2}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/squarewidgets/Entry;->hookGridClass(Ljava/lang/Class;)V
    :try_end_26
    .catch Ljava/lang/Throwable; {:try_start_1a .. :try_end_26} :catch_3f

    .line 81
    :goto_26
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "installed in "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p1, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->processName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v3}, Ldev/flexy/squarewidgets/Entry;->log(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_b

    .line 78
    :catch_3f
    move-exception v0

    .line 79
    const-string v0, "no com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceCellLayout yet, hooked with the first widget"

    invoke-static {v0, v3}, Ldev/flexy/squarewidgets/Entry;->log(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_26
.end method
