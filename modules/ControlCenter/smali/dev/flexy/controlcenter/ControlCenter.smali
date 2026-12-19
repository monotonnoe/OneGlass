.class final Ldev/flexy/controlcenter/ControlCenter;
.super Ljava/lang/Object;
.source "ControlCenter.java"


# static fields
.field private static final NOTHING:Landroid/graphics/Rect;

.field private static final VIEWS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/ref/WeakReference",
            "<",
            "Ldev/flexy/controlcenter/CCView;",
            ">;>;"
        }
    .end annotation
.end field

.field static expansion:F

.field private static hosted:Z

.field static legacy:Z

.field private static logged:Z

.field private static noHostLogged:Z

.field private static ready:Z

.field private static rootRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference",
            "<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field static slide:F

.field static slideFallback:Z

.field static splitState:I

.field static tracking:Z


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .prologue
    const/4 v2, 0x1

    .line 41
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/ControlCenter;->VIEWS:Ljava/util/List;

    .line 42
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/ControlCenter;->NOTHING:Landroid/graphics/Rect;

    .line 43
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/ControlCenter;->rootRef:Ljava/lang/ref/WeakReference;

    .line 48
    const/high16 v0, 0x3f800000    # 1.0f

    sput v0, Ldev/flexy/controlcenter/ControlCenter;->expansion:F

    .line 49
    const/4 v0, 0x0

    sput v0, Ldev/flexy/controlcenter/ControlCenter;->slide:F

    .line 51
    sput-boolean v2, Ldev/flexy/controlcenter/ControlCenter;->tracking:Z

    .line 53
    sput v2, Ldev/flexy/controlcenter/ControlCenter;->splitState:I

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    return-void
.end method

.method static synthetic access$000()Z
    .registers 1

    .prologue
    .line 40
    sget-boolean v0, Ldev/flexy/controlcenter/ControlCenter;->hosted:Z

    return v0
.end method

.method private static applySplitState(Landroid/view/ViewGroup;)V
    .registers 7

    .prologue
    const/4 v1, 0x0

    .line 207
    sget-boolean v0, Ldev/flexy/controlcenter/ControlCenter;->legacy:Z

    if-eqz v0, :cond_6

    .line 215
    :cond_5
    return-void

    .line 208
    :cond_6
    sget v0, Ldev/flexy/controlcenter/ControlCenter;->splitState:I

    const/4 v2, 0x3

    if-eq v0, v2, :cond_28

    const/4 v0, 0x1

    :goto_c
    move v2, v1

    .line 209
    :goto_d
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v2, v3, :cond_5

    .line 210
    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    .line 211
    instance-of v3, v4, Ldev/flexy/controlcenter/CCView;

    .line 212
    if-ne v3, v0, :cond_2a

    move v3, v1

    .line 213
    :goto_1c
    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    move-result v5

    if-eq v5, v3, :cond_25

    invoke-virtual {v4, v3}, Landroid/view/View;->setVisibility(I)V

    .line 209
    :cond_25
    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    :cond_28
    move v0, v1

    .line 208
    goto :goto_c

    .line 212
    :cond_2a
    if-eqz v3, :cond_2e

    const/4 v3, 0x4

    goto :goto_1c

    :cond_2e
    const/16 v3, 0x8

    goto :goto_1c
.end method

.method static backdropModeChanged(II)V
    .registers 4

    .prologue
    const/4 v0, 0x2

    .line 327
    if-eq p1, v0, :cond_2e

    .line 328
    if-ne p0, v0, :cond_a

    :try_start_5
    const-string v0, "live backdrop"

    invoke-static {v0}, Ldev/flexy/controlcenter/Backdrop;->forgetScreen(Ljava/lang/String;)V
    :try_end_a
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_a} :catch_3b

    .line 335
    :cond_a
    :goto_a
    sget-object v0, Ldev/flexy/controlcenter/ControlCenter;->VIEWS:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v1, v0

    :goto_13
    if-ltz v1, :cond_46

    .line 336
    sget-object v0, Ldev/flexy/controlcenter/ControlCenter;->VIEWS:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/CCView;

    .line 337
    if-nez v0, :cond_42

    sget-object v0, Ldev/flexy/controlcenter/ControlCenter;->VIEWS:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 335
    :goto_2a
    add-int/lit8 v0, v1, -0x1

    move v1, v0

    goto :goto_13

    .line 329
    :cond_2e
    :try_start_2e
    invoke-static {}, Ldev/flexy/controlcenter/CCHost;->shown()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 330
    const/4 v0, 0x1

    const-string v1, "screen capture mode"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/CCHost;->requestBackdrop(ZLjava/lang/String;)V
    :try_end_3a
    .catch Ljava/lang/Throwable; {:try_start_2e .. :try_end_3a} :catch_3b

    goto :goto_a

    .line 332
    :catch_3b
    move-exception v0

    .line 333
    const-string v1, "backdrop mode"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_a

    .line 338
    :cond_42
    invoke-virtual {v0}, Ldev/flexy/controlcenter/CCView;->backdropModeChanged()V

    goto :goto_2a

    .line 340
    :cond_46
    return-void
.end method

.method static current()Ldev/flexy/controlcenter/CCView;
    .registers 4

    .prologue
    .line 372
    const/4 v1, 0x0

    .line 373
    sget-object v0, Ldev/flexy/controlcenter/ControlCenter;->VIEWS:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v2, v0

    :goto_a
    if-ltz v2, :cond_37

    .line 374
    sget-object v0, Ldev/flexy/controlcenter/ControlCenter;->VIEWS:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/CCView;

    .line 375
    if-nez v0, :cond_26

    .line 376
    sget-object v0, Ldev/flexy/controlcenter/ControlCenter;->VIEWS:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-object v0, v1

    .line 373
    :cond_22
    :goto_22
    add-int/lit8 v2, v2, -0x1

    move-object v1, v0

    goto :goto_a

    .line 379
    :cond_26
    invoke-virtual {v0}, Ldev/flexy/controlcenter/CCView;->shown()Z

    move-result v3

    if-eqz v3, :cond_2d

    .line 382
    :goto_2c
    return-object v0

    .line 380
    :cond_2d
    if-nez v1, :cond_35

    invoke-virtual {v0}, Ldev/flexy/controlcenter/CCView;->isAttachedToWindow()Z

    move-result v3

    if-nez v3, :cond_22

    :cond_35
    move-object v0, v1

    goto :goto_22

    :cond_37
    move-object v0, v1

    .line 382
    goto :goto_2c
.end method

.method private static find(Landroid/content/Context;)Ldev/flexy/controlcenter/CCView;
    .registers 4

    .prologue
    .line 172
    sget-object v0, Ldev/flexy/controlcenter/ControlCenter;->VIEWS:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v1, v0

    :goto_9
    if-ltz v1, :cond_2b

    .line 173
    sget-object v0, Ldev/flexy/controlcenter/ControlCenter;->VIEWS:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/CCView;

    .line 174
    if-nez v0, :cond_24

    sget-object v0, Ldev/flexy/controlcenter/ControlCenter;->VIEWS:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 172
    :cond_20
    add-int/lit8 v0, v1, -0x1

    move v1, v0

    goto :goto_9

    .line 175
    :cond_24
    invoke-virtual {v0}, Ldev/flexy/controlcenter/CCView;->getContext()Landroid/content/Context;

    move-result-object v2

    if-ne v2, p0, :cond_20

    .line 177
    :goto_2a
    return-object v0

    :cond_2b
    const/4 v0, 0x0

    goto :goto_2a
.end method

.method static header(Landroid/view/View;)Landroid/view/View;
    .registers 7

    .prologue
    const/4 v2, 0x0

    .line 250
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 251
    instance-of v1, v0, Landroid/view/ViewGroup;

    if-nez v1, :cond_b

    move-object v0, v2

    .line 257
    :goto_a
    return-object v0

    .line 252
    :cond_b
    check-cast v0, Landroid/view/ViewGroup;

    .line 253
    const/4 v1, 0x0

    :goto_e
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v1, v3, :cond_2d

    .line 254
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 255
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, ".SecQuickStatusBarHeader"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2a

    move-object v0, v3

    goto :goto_a

    .line 253
    :cond_2a
    add-int/lit8 v1, v1, 0x1

    goto :goto_e

    :cond_2d
    move-object v0, v2

    .line 257
    goto :goto_a
.end method

.method static headerHidden(Landroid/view/View;)Z
    .registers 2

    .prologue
    .line 219
    invoke-static {p0}, Ldev/flexy/controlcenter/CCHost;->clipped(Landroid/view/View;)Z

    move-result v0

    return v0
.end method

.method static hosted()Z
    .registers 1

    .prologue
    .line 314
    sget-boolean v0, Ldev/flexy/controlcenter/ControlCenter;->hosted:Z

    return v0
.end method

.method static install(Landroid/view/ViewGroup;)V
    .registers 7

    .prologue
    const/4 v2, 0x0

    const/4 v5, -0x1

    const/4 v3, 0x1

    .line 71
    sget-boolean v0, Ldev/flexy/controlcenter/ControlCenter;->legacy:Z

    if-eqz v0, :cond_40

    .line 76
    :try_start_7
    invoke-static {p0}, Ldev/flexy/controlcenter/CCHost;->containerOf(Landroid/view/View;)Landroid/view/ViewGroup;
    :try_end_a
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_a} :catch_38

    move-result-object v0

    .line 80
    :goto_b
    if-nez v0, :cond_40

    .line 81
    sget-boolean v0, Ldev/flexy/controlcenter/ControlCenter;->noHostLogged:Z

    if-nez v0, :cond_37

    .line 82
    sput-boolean v3, Ldev/flexy/controlcenter/ControlCenter;->noHostLogged:Z

    .line 83
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "no NotificationsQuickSettingsContainer above One UI 8.0\'s quick settings ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 84
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "), nothing replaced"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 83
    invoke-static {v0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    .line 168
    :cond_37
    :goto_37
    return-void

    .line 77
    :catch_38
    move-exception v0

    .line 78
    const-string v1, "host"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    move-object v0, v2

    goto :goto_b

    .line 89
    :cond_40
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 90
    invoke-static {v1}, Ldev/flexy/controlcenter/Controls;->install(Landroid/content/Context;)V

    .line 91
    invoke-static {v1}, Ldev/flexy/controlcenter/Media;->install(Landroid/content/Context;)V

    .line 92
    invoke-static {v1}, Ldev/flexy/controlcenter/Symbols;->install(Landroid/content/Context;)V

    # 3.69: Glass by Owegv activation (request / licence in System UI)
    invoke-static {v1}, Ldev/flexy/controlcenter/Owegv;->install(Landroid/content/Context;)V

    .line 93
    sget-boolean v0, Ldev/flexy/controlcenter/ControlCenter;->ready:Z

    if-nez v0, :cond_59

    .line 94
    sput-boolean v3, Ldev/flexy/controlcenter/ControlCenter;->ready:Z

    .line 96
    :try_start_53
    invoke-static {v1}, Ldev/flexy/controlcenter/Backdrop;->init(Landroid/content/Context;)V

    .line 97
    invoke-static {v1}, Ldev/flexy/controlcenter/CCHost;->watch(Landroid/content/Context;)V
    :try_end_59
    .catch Ljava/lang/Throwable; {:try_start_53 .. :try_end_59} :catch_aa

    .line 102
    :cond_59
    :goto_59
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/ControlCenter;->rootRef:Ljava/lang/ref/WeakReference;

    .line 103
    invoke-static {v1}, Ldev/flexy/controlcenter/ControlCenter;->find(Landroid/content/Context;)Ldev/flexy/controlcenter/CCView;

    move-result-object v0

    .line 104
    if-nez v0, :cond_17a

    .line 105
    new-instance v0, Ldev/flexy/controlcenter/CCView;

    invoke-direct {v0, v1}, Ldev/flexy/controlcenter/CCView;-><init>(Landroid/content/Context;)V

    .line 106
    sget-object v1, Ldev/flexy/controlcenter/ControlCenter;->VIEWS:Ljava/util/List;

    new-instance v4, Ljava/lang/ref/WeakReference;

    invoke-direct {v4, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object v1, v0

    .line 110
    :goto_76
    :try_start_76
    invoke-static {p0}, Ldev/flexy/controlcenter/CCHost;->containerOf(Landroid/view/View;)Landroid/view/ViewGroup;
    :try_end_79
    .catch Ljava/lang/Throwable; {:try_start_76 .. :try_end_79} :catch_b1

    move-result-object v0

    move-object v2, v0

    .line 114
    :goto_7b
    sget-boolean v4, Ldev/flexy/controlcenter/ControlCenter;->hosted:Z

    .line 115
    if-eqz v2, :cond_b8

    move v0, v3

    :goto_80
    sput-boolean v0, Ldev/flexy/controlcenter/ControlCenter;->hosted:Z

    .line 118
    if-eqz v4, :cond_8b

    sget-boolean v0, Ldev/flexy/controlcenter/ControlCenter;->hosted:Z

    if-nez v0, :cond_8b

    invoke-static {}, Ldev/flexy/controlcenter/CCHost;->unhost()V

    .line 120
    :cond_8b
    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->refresh()V

    .line 121
    sget-boolean v0, Ldev/flexy/controlcenter/ControlCenter;->hosted:Z

    if-eqz v0, :cond_13a

    .line 123
    invoke-virtual {v2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_98
    if-ltz v0, :cond_ba

    .line 124
    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    .line 125
    instance-of v5, v4, Ldev/flexy/controlcenter/CCView;

    if-eqz v5, :cond_a7

    if-eq v4, v1, :cond_a7

    invoke-virtual {v2, v4}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 123
    :cond_a7
    add-int/lit8 v0, v0, -0x1

    goto :goto_98

    .line 98
    :catch_aa
    move-exception v0

    .line 99
    const-string v4, "backdrop init"

    invoke-static {v4, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_59

    .line 111
    :catch_b1
    move-exception v0

    .line 112
    const-string v4, "host"

    invoke-static {v4, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_7b

    .line 115
    :cond_b8
    const/4 v0, 0x0

    goto :goto_80

    .line 127
    :cond_ba
    invoke-static {v2, v1}, Ldev/flexy/controlcenter/CCHost;->attach(Landroid/view/ViewGroup;Landroid/view/View;)V

    .line 135
    :cond_bd
    :goto_bd
    sget-boolean v0, Ldev/flexy/controlcenter/ControlCenter;->legacy:Z

    if-nez v0, :cond_c9

    new-instance v0, Ldev/flexy/controlcenter/ControlCenter$1;

    invoke-direct {v0}, Ldev/flexy/controlcenter/ControlCenter$1;-><init>()V

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->setOnHierarchyChangeListener(Landroid/view/ViewGroup$OnHierarchyChangeListener;)V

    .line 157
    :cond_c9
    invoke-static {p0}, Ldev/flexy/controlcenter/ControlCenter;->applySplitState(Landroid/view/ViewGroup;)V

    .line 158
    sget-boolean v0, Ldev/flexy/controlcenter/ControlCenter;->hosted:Z

    if-nez v0, :cond_d3

    invoke-virtual {v1}, Ldev/flexy/controlcenter/CCView;->bringToFront()V

    .line 159
    :cond_d3
    sget v0, Ldev/flexy/controlcenter/ControlCenter;->expansion:F

    sget v4, Ldev/flexy/controlcenter/ControlCenter;->slide:F

    sget-boolean v5, Ldev/flexy/controlcenter/ControlCenter;->tracking:Z

    invoke-virtual {v1, v0, v4, v5}, Ldev/flexy/controlcenter/CCView;->setExpansion(FFZ)V

    .line 160
    invoke-static {p0}, Ldev/flexy/controlcenter/ControlCenter;->onRootVisibility(Landroid/view/View;)V

    .line 161
    sget-boolean v0, Ldev/flexy/controlcenter/ControlCenter;->logged:Z

    if-nez v0, :cond_37

    .line 162
    sput-boolean v3, Ldev/flexy/controlcenter/ControlCenter;->logged:Z

    .line 163
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    .line 164
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "installed "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-boolean v0, Ldev/flexy/controlcenter/ControlCenter;->hosted:Z

    if-eqz v0, :cond_15b

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "full screen in "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 165
    :goto_113
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " (root\'s parent "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 166
    if-eqz v1, :cond_177

    invoke-interface {v1}, Landroid/view/ViewParent;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    :goto_127
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 164
    invoke-static {v0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    goto/16 :goto_37

    .line 128
    :cond_13a
    invoke-virtual {v1}, Ldev/flexy/controlcenter/CCView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eq v0, p0, :cond_bd

    .line 130
    invoke-virtual {v1}, Ldev/flexy/controlcenter/CCView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_151

    invoke-virtual {v1}, Ldev/flexy/controlcenter/CCView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 131
    :cond_151
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto/16 :goto_bd

    .line 165
    :cond_15b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "in "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_113

    .line 166
    :cond_177
    const-string v0, "none"

    goto :goto_127

    :cond_17a
    move-object v1, v0

    goto/16 :goto_76
.end method

.method static languageChanged()V
    .registers 2

    .prologue
    .line 363
    sget-object v0, Ldev/flexy/controlcenter/ControlCenter;->VIEWS:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v1, v0

    :goto_9
    if-ltz v1, :cond_28

    .line 364
    sget-object v0, Ldev/flexy/controlcenter/ControlCenter;->VIEWS:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/CCView;

    .line 365
    if-nez v0, :cond_24

    sget-object v0, Ldev/flexy/controlcenter/ControlCenter;->VIEWS:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 363
    :goto_20
    add-int/lit8 v0, v1, -0x1

    move v1, v0

    goto :goto_9

    .line 366
    :cond_24
    invoke-virtual {v0}, Ldev/flexy/controlcenter/CCView;->languageChanged()V

    goto :goto_20

    .line 368
    :cond_28
    return-void
.end method

.method static onBack()Z
    .registers 2

    .prologue
    .line 387
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->current()Ldev/flexy/controlcenter/CCView;

    move-result-object v0

    .line 388
    if-eqz v0, :cond_14

    invoke-virtual {v0}, Ldev/flexy/controlcenter/CCView;->shown()Z

    move-result v1

    if-eqz v1, :cond_14

    invoke-virtual {v0}, Ldev/flexy/controlcenter/CCView;->onBack()Z

    move-result v0

    if-eqz v0, :cond_14

    const/4 v0, 0x1

    :goto_13
    return v0

    :cond_14
    const/4 v0, 0x0

    goto :goto_13
.end method

.method static onExpansion(FZ)V
    .registers 8

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v5, 0x0

    .line 261
    sget v3, Ldev/flexy/controlcenter/ControlCenter;->expansion:F

    .line 262
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v5, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    sput v0, Ldev/flexy/controlcenter/ControlCenter;->expansion:F

    .line 263
    sput-boolean p1, Ldev/flexy/controlcenter/ControlCenter;->tracking:Z

    .line 265
    sget v0, Ldev/flexy/controlcenter/ControlCenter;->expansion:F

    cmpg-float v0, v0, v5

    if-gtz v0, :cond_27

    sget v0, Ldev/flexy/controlcenter/ControlCenter;->slide:F

    cmpl-float v0, v0, v5

    if-nez v0, :cond_23

    sget-boolean v0, Ldev/flexy/controlcenter/ControlCenter;->slideFallback:Z

    if-eqz v0, :cond_27

    .line 266
    :cond_23
    sput v5, Ldev/flexy/controlcenter/ControlCenter;->slide:F

    .line 267
    sput-boolean v2, Ldev/flexy/controlcenter/ControlCenter;->slideFallback:Z

    .line 271
    :cond_27
    cmpg-float v0, v3, v5

    if-gtz v0, :cond_34

    sget v0, Ldev/flexy/controlcenter/ControlCenter;->expansion:F

    cmpl-float v0, v0, v5

    if-lez v0, :cond_34

    invoke-static {}, Ldev/flexy/controlcenter/PopOver;->refresh()V

    .line 272
    :cond_34
    sget-boolean v0, Ldev/flexy/controlcenter/ControlCenter;->hosted:Z

    if-eqz v0, :cond_53

    sget v0, Ldev/flexy/controlcenter/ControlCenter;->splitState:I

    const/4 v4, 0x3

    if-eq v0, v4, :cond_53

    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->live()Z

    move-result v0

    if-nez v0, :cond_53

    .line 276
    cmpg-float v0, v3, v5

    if-gtz v0, :cond_79

    :try_start_47
    sget v0, Ldev/flexy/controlcenter/ControlCenter;->expansion:F

    cmpl-float v0, v0, v5

    if-lez v0, :cond_79

    const/4 v0, 0x0

    const-string v4, "pull"

    invoke-static {v0, v4}, Ldev/flexy/controlcenter/CCHost;->requestBackdrop(ZLjava/lang/String;)V
    :try_end_53
    .catch Ljava/lang/Throwable; {:try_start_47 .. :try_end_53} :catch_87

    .line 282
    :cond_53
    :goto_53
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->update()V

    .line 283
    sget v0, Ldev/flexy/controlcenter/ControlCenter;->expansion:F

    invoke-static {v0}, Ldev/flexy/controlcenter/ShotGate;->onExpansion(F)V

    .line 284
    cmpl-float v0, v3, v5

    if-lez v0, :cond_8e

    move v0, v1

    :goto_60
    sget v3, Ldev/flexy/controlcenter/ControlCenter;->expansion:F

    cmpl-float v3, v3, v5

    if-lez v3, :cond_90

    :goto_66
    if-eq v0, v1, :cond_75

    .line 285
    sget-object v0, Ldev/flexy/controlcenter/ControlCenter;->rootRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 286
    if-eqz v0, :cond_75

    invoke-static {v0}, Ldev/flexy/controlcenter/ControlCenter;->onRootVisibility(Landroid/view/View;)V

    .line 289
    :cond_75
    invoke-static {v2}, Ldev/flexy/controlcenter/SystemBlur;->update(Z)V

    .line 290
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->update()V

    return-void

    .line 277
    :cond_79
    cmpl-float v0, v3, v5

    if-lez v0, :cond_53

    :try_start_7d
    sget v0, Ldev/flexy/controlcenter/ControlCenter;->expansion:F

    cmpg-float v0, v0, v5

    if-gtz v0, :cond_53

    invoke-static {}, Ldev/flexy/controlcenter/CCHost;->forgetLater()V
    :try_end_86
    .catch Ljava/lang/Throwable; {:try_start_7d .. :try_end_86} :catch_87

    goto :goto_53

    .line 278
    :catch_87
    move-exception v0

    .line 279
    const-string v4, "backdrop request"

    invoke-static {v4, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_53

    :cond_8e
    move v0, v2

    .line 284
    goto :goto_60

    :cond_90
    move v1, v2

    goto :goto_66
.end method

.method static onRootVisibility(Landroid/view/View;)V
    .registers 6

    .prologue
    const/4 v4, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 225
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_29

    sget v0, Ldev/flexy/controlcenter/ControlCenter;->splitState:I

    const/4 v3, 0x3

    if-eq v0, v3, :cond_29

    sget v0, Ldev/flexy/controlcenter/ControlCenter;->splitState:I

    if-eq v0, v1, :cond_29

    move v0, v1

    .line 226
    :goto_13
    sget-boolean v3, Ldev/flexy/controlcenter/ControlCenter;->hosted:Z

    if-eqz v3, :cond_2d

    .line 227
    if-eqz v0, :cond_2b

    sget v0, Ldev/flexy/controlcenter/ControlCenter;->expansion:F

    cmpl-float v0, v0, v4

    if-lez v0, :cond_2b

    :goto_1f
    invoke-static {v1}, Ldev/flexy/controlcenter/CCHost;->setShown(Z)V

    .line 229
    invoke-static {}, Ldev/flexy/controlcenter/CCHost;->notifCheck()V

    .line 230
    invoke-static {v2}, Ldev/flexy/controlcenter/SystemBlur;->update(Z)V

    .line 246
    :cond_28
    :goto_28
    return-void

    :cond_29
    move v0, v2

    .line 225
    goto :goto_13

    :cond_2b
    move v1, v2

    .line 227
    goto :goto_1f

    .line 233
    :cond_2d
    if-eqz v0, :cond_50

    sget v3, Ldev/flexy/controlcenter/ControlCenter;->expansion:F

    cmpl-float v3, v3, v4

    if-lez v3, :cond_50

    :goto_35
    invoke-static {v1}, Ldev/flexy/controlcenter/Controls;->setVisible(Z)V

    .line 234
    invoke-static {p0}, Ldev/flexy/controlcenter/ControlCenter;->header(Landroid/view/View;)Landroid/view/View;

    move-result-object v1

    .line 235
    if-eqz v1, :cond_28

    .line 236
    invoke-static {v1}, Ldev/flexy/controlcenter/CCHost;->clipped(Landroid/view/View;)Z

    move-result v3

    .line 237
    if-eqz v0, :cond_52

    if-nez v3, :cond_52

    .line 238
    sget-object v0, Ldev/flexy/controlcenter/ControlCenter;->NOTHING:Landroid/graphics/Rect;

    invoke-virtual {v1, v0}, Landroid/view/View;->setClipBounds(Landroid/graphics/Rect;)V

    .line 239
    const/4 v0, 0x4

    invoke-virtual {v1, v0}, Landroid/view/View;->setImportantForAccessibility(I)V

    goto :goto_28

    :cond_50
    move v1, v2

    .line 233
    goto :goto_35

    .line 241
    :cond_52
    if-nez v0, :cond_28

    if-eqz v3, :cond_28

    .line 242
    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Landroid/view/View;->setClipBounds(Landroid/graphics/Rect;)V

    .line 243
    invoke-virtual {v1, v2}, Landroid/view/View;->setImportantForAccessibility(I)V

    goto :goto_28
.end method

.method static onSlide(F)V
    .registers 2

    .prologue
    .line 293
    const/4 v0, 0x0

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/ControlCenter;->onSlide(FZ)V

    .line 294
    return-void
.end method

.method static onSlide(FZ)V
    .registers 4

    .prologue
    .line 306
    sput-boolean p1, Ldev/flexy/controlcenter/ControlCenter;->slideFallback:Z

    .line 307
    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, p0}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    sput v0, Ldev/flexy/controlcenter/ControlCenter;->slide:F

    .line 308
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->update()V

    .line 309
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->update()V

    const/4 v0, 0x0

    invoke-static {v0}, Ldev/flexy/controlcenter/SystemBlur;->update(Z)V

    .line 310
    return-void
.end method

.method static onSplitState(Landroid/view/View;I)V
    .registers 6

    .prologue
    const/4 v3, 0x0

    const/4 v2, 0x0

    .line 181
    sget v1, Ldev/flexy/controlcenter/ControlCenter;->splitState:I

    .line 182
    sput p1, Ldev/flexy/controlcenter/ControlCenter;->splitState:I

    .line 186
    if-nez p1, :cond_19

    sget v0, Ldev/flexy/controlcenter/ControlCenter;->slide:F

    cmpl-float v0, v0, v2

    if-nez v0, :cond_12

    sget-boolean v0, Ldev/flexy/controlcenter/ControlCenter;->slideFallback:Z

    if-eqz v0, :cond_19

    .line 187
    :cond_12
    sput v2, Ldev/flexy/controlcenter/ControlCenter;->slide:F

    .line 188
    sput-boolean v3, Ldev/flexy/controlcenter/ControlCenter;->slideFallback:Z

    .line 189
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->update()V

    .line 191
    :cond_19
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_23

    move-object v0, p0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-static {v0}, Ldev/flexy/controlcenter/ControlCenter;->applySplitState(Landroid/view/ViewGroup;)V

    .line 192
    :cond_23
    if-eqz p0, :cond_31

    invoke-static {p0}, Ldev/flexy/controlcenter/ControlCenter;->onRootVisibility(Landroid/view/View;)V

    .line 194
    :cond_28
    :goto_28
    invoke-static {v3}, Ldev/flexy/controlcenter/SystemBlur;->update(Z)V

    .line 196
    if-eq v1, p1, :cond_30

    invoke-static {v1, p1}, Ldev/flexy/controlcenter/PopNotif;->onSplitState(II)V

    .line 197
    :cond_30
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->update()V

    return-void

    .line 193
    :cond_31
    sget-boolean v0, Ldev/flexy/controlcenter/ControlCenter;->hosted:Z

    if-eqz v0, :cond_28

    invoke-static {}, Ldev/flexy/controlcenter/CCHost;->notifCheck()V

    goto :goto_28
.end method

.method static refreshAll()V
    .registers 2

    .prologue
    .line 353
    sget-object v0, Ldev/flexy/controlcenter/ControlCenter;->VIEWS:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v1, v0

    :goto_9
    if-ltz v1, :cond_28

    .line 354
    sget-object v0, Ldev/flexy/controlcenter/ControlCenter;->VIEWS:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/CCView;

    .line 355
    if-nez v0, :cond_24

    sget-object v0, Ldev/flexy/controlcenter/ControlCenter;->VIEWS:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 353
    :goto_20
    add-int/lit8 v0, v1, -0x1

    move v1, v0

    goto :goto_9

    .line 356
    :cond_24
    invoke-virtual {v0}, Ldev/flexy/controlcenter/CCView;->refresh()V

    goto :goto_20

    .line 359
    :cond_28
    return-void
.end method

.method static root()Landroid/view/View;
    .registers 1

    .prologue
    .line 67
    sget-object v0, Ldev/flexy/controlcenter/ControlCenter;->rootRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    return-object v0
.end method

.method private static update()V
    .registers 5

    .prologue
    .line 343
    sget-object v0, Ldev/flexy/controlcenter/ControlCenter;->VIEWS:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v1, v0

    :goto_9
    if-ltz v1, :cond_2e

    .line 344
    sget-object v0, Ldev/flexy/controlcenter/ControlCenter;->VIEWS:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/CCView;

    .line 345
    if-nez v0, :cond_24

    sget-object v0, Ldev/flexy/controlcenter/ControlCenter;->VIEWS:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 343
    :goto_20
    add-int/lit8 v0, v1, -0x1

    move v1, v0

    goto :goto_9

    .line 346
    :cond_24
    sget v2, Ldev/flexy/controlcenter/ControlCenter;->expansion:F

    sget v3, Ldev/flexy/controlcenter/ControlCenter;->slide:F

    sget-boolean v4, Ldev/flexy/controlcenter/ControlCenter;->tracking:Z

    invoke-virtual {v0, v2, v3, v4}, Ldev/flexy/controlcenter/CCView;->setExpansion(FFZ)V

    goto :goto_20

    .line 348
    :cond_2e
    return-void
.end method
