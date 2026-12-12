.class final Ldev/flexy/controlcenter/CCHost;
.super Ljava/lang/Object;
.source "CCHost.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/flexy/controlcenter/CCHost$CtorBody;
    }
.end annotation


# static fields
.field private static final AGE_MS:J = 0x7530L

.field private static final CLIP:Landroid/graphics/Rect;

.field private static final FORGET:Ljava/lang/Runnable;

.field private static final GUARD:Landroid/view/ViewTreeObserver$OnPreDrawListener;

.field private static final IDS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final KEEP_MS:J = 0x927c0L

.field private static final MAIN:Landroid/os/Handler;

.field private static final NOTHING:Landroid/graphics/Rect;

.field private static final NOTIF_Z:F = -1.0f

.field private static final OPEN_REFRESH:Ljava/lang/Runnable;

.field private static final RECAPTURE:Ljava/lang/Runnable;

.field private static final ROTATED:Ljava/lang/Runnable;

.field private static volatile barState:I

.field private static barStateField:Ljava/lang/reflect/Field;

.field private static cc:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference",
            "<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private static closedAt:J

.field private static container:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference",
            "<",
            "Landroid/view/ViewGroup;",
            ">;"
        }
    .end annotation
.end field

.field private static getState:Ljava/lang/reflect/Method;

.field private static getStateFor:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class",
            "<*>;"
        }
    .end annotation
.end field

.field private static guardLogged:Z

.field private static keyguardMonitor:Ljava/lang/Object;

.field private static volatile kgOccluded:Z

.field private static volatile kgShowing:Z

.field private static lockWasUp:Z

.field private static notif:Z

.field private static occludedField:Ljava/lang/reflect/Field;

.field private static openRefreshWaits:I

.field private static shadeHeader:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference",
            "<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private static shadeState:I

.field private static shown:Z

.field private static statusBarState:Ljava/lang/Object;

.field private static watching:Z

.field private static zShown:F


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .prologue
    const/4 v2, 0x0

    .line 104
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/CCHost;->NOTHING:Landroid/graphics/Rect;

    .line 105
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Ldev/flexy/controlcenter/CCHost;->MAIN:Landroid/os/Handler;

    .line 106
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/CCHost;->container:Ljava/lang/ref/WeakReference;

    .line 107
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/CCHost;->cc:Ljava/lang/ref/WeakReference;

    .line 109
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/CCHost;->shadeHeader:Ljava/lang/ref/WeakReference;

    .line 118
    const/high16 v0, 0x41500000    # 13.0f

    sput v0, Ldev/flexy/controlcenter/CCHost;->zShown:F

    .line 130
    const/4 v0, -0x1

    sput v0, Ldev/flexy/controlcenter/CCHost;->barState:I

    .line 146
    invoke-static {}, Ldev/flexy/controlcenter/CCHost$$Lambda$10;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/CCHost;->FORGET:Ljava/lang/Runnable;

    .line 166
    invoke-static {}, Ldev/flexy/controlcenter/CCHost$$Lambda$11;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/CCHost;->OPEN_REFRESH:Ljava/lang/Runnable;

    .line 185
    invoke-static {}, Ldev/flexy/controlcenter/CCHost$$Lambda$12;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/CCHost;->RECAPTURE:Ljava/lang/Runnable;

    .line 197
    invoke-static {}, Ldev/flexy/controlcenter/CCHost$$Lambda$13;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/CCHost;->ROTATED:Ljava/lang/Runnable;

    .line 463
    invoke-static {}, Ldev/flexy/controlcenter/CCHost$$Lambda$14;->lambdaFactory$()Landroid/view/ViewTreeObserver$OnPreDrawListener;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/CCHost;->GUARD:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    .line 478
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/CCHost;->CLIP:Landroid/graphics/Rect;

    .line 527
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/CCHost;->IDS:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 205
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 206
    return-void
.end method

.method static synthetic access$000()Z
    .registers 1

    .prologue
    .line 103
    sget-boolean v0, Ldev/flexy/controlcenter/CCHost;->shown:Z

    return v0
.end method

.method static synthetic access$100()Ljava/lang/ref/WeakReference;
    .registers 1

    .prologue
    .line 103
    sget-object v0, Ldev/flexy/controlcenter/CCHost;->cc:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method static synthetic access$200()Ljava/lang/Runnable;
    .registers 1

    .prologue
    .line 103
    sget-object v0, Ldev/flexy/controlcenter/CCHost;->RECAPTURE:Ljava/lang/Runnable;

    return-object v0
.end method

.method static synthetic access$300()Landroid/os/Handler;
    .registers 1

    .prologue
    .line 103
    sget-object v0, Ldev/flexy/controlcenter/CCHost;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method private static apply()V
    .registers 6

    .prologue
    const/4 v3, 0x1

    const/4 v4, 0x0

    .line 386
    sget-object v0, Ldev/flexy/controlcenter/CCHost;->cc:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 388
    sget-boolean v1, Ldev/flexy/controlcenter/CCHost;->shown:Z

    if-nez v1, :cond_5c

    instance-of v1, v0, Ldev/flexy/controlcenter/CCView;

    if-eqz v1, :cond_5c

    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->wanted()Z

    move-result v1

    if-eqz v1, :cond_5c

    move v2, v3

    .line 391
    :goto_19
    instance-of v1, v0, Ldev/flexy/controlcenter/CCView;

    if-eqz v1, :cond_23

    move-object v1, v0

    check-cast v1, Ldev/flexy/controlcenter/CCView;

    invoke-virtual {v1, v2}, Ldev/flexy/controlcenter/CCView;->setNotifMode(Z)V

    .line 392
    :cond_23
    sget-boolean v1, Ldev/flexy/controlcenter/CCHost;->notif:Z

    if-eq v2, v1, :cond_2c

    .line 393
    sput-boolean v2, Ldev/flexy/controlcenter/CCHost;->notif:Z

    .line 394
    invoke-static {v2}, Ldev/flexy/controlcenter/PopNotif;->setActive(Z)V

    .line 396
    :cond_2c
    if-eqz v0, :cond_51

    .line 397
    sget-boolean v1, Ldev/flexy/controlcenter/CCHost;->shown:Z

    if-nez v1, :cond_36

    sget-boolean v1, Ldev/flexy/controlcenter/CCHost;->notif:Z

    if-eqz v1, :cond_5e

    :cond_36
    move v1, v4

    .line 398
    :goto_37
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-eq v2, v1, :cond_40

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 399
    :cond_40
    sget-boolean v1, Ldev/flexy/controlcenter/CCHost;->notif:Z

    if-eqz v1, :cond_60

    const/high16 v1, -0x40800000    # -1.0f

    .line 400
    :goto_46
    invoke-virtual {v0}, Landroid/view/View;->getTranslationZ()F

    move-result v2

    cmpl-float v2, v2, v1

    if-eqz v2, :cond_51

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationZ(F)V

    .line 402
    :cond_51
    sget-object v0, Ldev/flexy/controlcenter/CCHost;->container:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 403
    if-nez v0, :cond_63

    .line 424
    :goto_5b
    return-void

    :cond_5c
    move v2, v4

    .line 388
    goto :goto_19

    .line 397
    :cond_5e
    const/4 v1, 0x4

    goto :goto_37

    .line 399
    :cond_60
    sget v1, Ldev/flexy/controlcenter/CCHost;->zShown:F

    goto :goto_46

    .line 404
    :cond_63
    invoke-static {v0}, Ldev/flexy/controlcenter/CCHost;->shadeHeader(Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    sget-boolean v2, Ldev/flexy/controlcenter/CCHost;->shown:Z

    invoke-static {v1, v2}, Ldev/flexy/controlcenter/CCHost;->hide(Landroid/view/View;Z)V

    .line 405
    const-string v1, "keyguard_header"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/CCHost;->child(Landroid/view/ViewGroup;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    sget-boolean v2, Ldev/flexy/controlcenter/CCHost;->shown:Z

    invoke-static {v1, v2}, Ldev/flexy/controlcenter/CCHost;->hide(Landroid/view/View;Z)V

    .line 406
    const-string v1, "qs_gradation_view"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/CCHost;->child(Landroid/view/ViewGroup;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    sget-boolean v2, Ldev/flexy/controlcenter/CCHost;->shown:Z

    invoke-static {v1, v2}, Ldev/flexy/controlcenter/CCHost;->hide(Landroid/view/View;Z)V

    .line 408
    const-string v1, "qs_frame"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/CCHost;->child(Landroid/view/ViewGroup;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 409
    instance-of v1, v2, Landroid/view/ViewGroup;

    if-eqz v1, :cond_98

    move-object v1, v2

    check-cast v1, Landroid/view/ViewGroup;

    invoke-static {v1}, Ldev/flexy/controlcenter/CCHost;->qsHeader(Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    sget-boolean v5, Ldev/flexy/controlcenter/CCHost;->shown:Z

    invoke-static {v1, v5}, Ldev/flexy/controlcenter/CCHost;->hide(Landroid/view/View;Z)V

    .line 412
    :cond_98
    sget-boolean v1, Ldev/flexy/controlcenter/CCHost;->shown:Z

    invoke-static {v2, v1}, Ldev/flexy/controlcenter/CCHost;->hide(Landroid/view/View;Z)V

    .line 413
    const-string v1, "qs_detail"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/CCHost;->child(Landroid/view/ViewGroup;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    sget-boolean v2, Ldev/flexy/controlcenter/CCHost;->shown:Z

    invoke-static {v1, v2}, Ldev/flexy/controlcenter/CCHost;->hide(Landroid/view/View;Z)V

    .line 414
    const-string v1, "qs_detail_compose"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/CCHost;->child(Landroid/view/ViewGroup;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    sget-boolean v2, Ldev/flexy/controlcenter/CCHost;->shown:Z

    invoke-static {v1, v2}, Ldev/flexy/controlcenter/CCHost;->hide(Landroid/view/View;Z)V

    .line 415
    const-string v1, "qs_customizer_main"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/CCHost;->child(Landroid/view/ViewGroup;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    sget-boolean v1, Ldev/flexy/controlcenter/CCHost;->shown:Z

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/CCHost;->hide(Landroid/view/View;Z)V

    .line 422
    sget-boolean v0, Ldev/flexy/controlcenter/CCHost;->shown:Z

    if-nez v0, :cond_d7

    sget-boolean v0, Ldev/flexy/controlcenter/CCHost;->notif:Z

    if-nez v0, :cond_d7

    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->possible()Z

    move-result v0

    if-eqz v0, :cond_d8

    sget v0, Ldev/flexy/controlcenter/ControlCenter;->expansion:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_d8

    sget v0, Ldev/flexy/controlcenter/ControlCenter;->splitState:I

    if-eq v0, v3, :cond_d8

    :cond_d7
    move v4, v3

    :cond_d8
    invoke-static {v4}, Ldev/flexy/controlcenter/PopOver;->apply(Z)V

    goto :goto_5b
.end method

.method static attach(Landroid/view/ViewGroup;Landroid/view/View;)V
    .registers 6

    .prologue
    const/4 v1, -0x1

    .line 241
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eq v0, p0, :cond_35

    .line 242
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_18

    .line 243
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 247
    :cond_18
    new-instance v0, Landroid/view/ViewGroup$MarginLayoutParams;

    invoke-direct {v0, v1, v1}, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(II)V

    invoke-virtual {p0, p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 249
    invoke-static {p1}, Ldev/flexy/controlcenter/CCHost;->constrainToParent(Landroid/view/View;)V

    .line 250
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    sget-object v1, Ldev/flexy/controlcenter/CCHost;->GUARD:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 251
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    sget-object v1, Ldev/flexy/controlcenter/CCHost;->GUARD:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 257
    :cond_35
    const-string v0, "qs_frame"

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/CCHost;->child(Landroid/view/ViewGroup;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 258
    const/high16 v1, 0x41400000    # 12.0f

    .line 259
    const/4 v0, 0x0

    :goto_3e
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v0, v3, :cond_55

    .line 260
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 261
    if-eq v3, p1, :cond_52

    invoke-virtual {v3}, Landroid/view/View;->getZ()F

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 259
    :cond_52
    add-int/lit8 v0, v0, 0x1

    goto :goto_3e

    .line 263
    :cond_55
    const/high16 v0, 0x3f800000    # 1.0f

    add-float/2addr v0, v1

    sput v0, Ldev/flexy/controlcenter/CCHost;->zShown:F

    .line 264
    sget-boolean v0, Ldev/flexy/controlcenter/CCHost;->notif:Z

    if-eqz v0, :cond_99

    const/high16 v0, -0x40800000    # -1.0f

    :goto_60
    invoke-virtual {p1, v0}, Landroid/view/View;->setTranslationZ(F)V

    .line 265
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 266
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/CCHost;->container:Ljava/lang/ref/WeakReference;

    .line 267
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/CCHost;->cc:Ljava/lang/ref/WeakReference;

    .line 268
    if-nez v2, :cond_95

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "host: no qs_frame in "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    .line 269
    :cond_95
    invoke-static {}, Ldev/flexy/controlcenter/CCHost;->apply()V

    .line 270
    invoke-static {p0}, Ldev/flexy/controlcenter/NotifCenter;->attach(Landroid/view/ViewGroup;)V

    return-void

    .line 264
    :cond_99
    sget v0, Ldev/flexy/controlcenter/CCHost;->zShown:F

    goto :goto_60
.end method

.method private static barState(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .prologue
    .line 744
    sget-object v0, Ldev/flexy/controlcenter/CCHost;->barStateField:Ljava/lang/reflect/Field;

    .line 745
    if-nez v0, :cond_22

    .line 746
    iget-object v1, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    :goto_a
    if-eqz v1, :cond_19

    if-nez v0, :cond_19

    .line 749
    :try_start_e
    const-string v2, "mState"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;
    :try_end_13
    .catch Ljava/lang/NoSuchFieldException; {:try_start_e .. :try_end_13} :catch_2e

    move-result-object v0

    .line 747
    :goto_14
    invoke-virtual {v1}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v1

    goto :goto_a

    .line 753
    :cond_19
    if-nez v0, :cond_1c

    .line 759
    :goto_1b
    return-void

    .line 754
    :cond_1c
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 755
    sput-object v0, Ldev/flexy/controlcenter/CCHost;->barStateField:Ljava/lang/reflect/Field;

    .line 757
    :cond_22
    iget-object v1, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v0

    sput v0, Ldev/flexy/controlcenter/CCHost;->barState:I

    .line 758
    invoke-static {}, Ldev/flexy/controlcenter/CCHost;->keyguardChanged()V

    goto :goto_1b

    .line 750
    :catch_2e
    move-exception v2

    goto :goto_14
.end method

.method private static child(Landroid/view/ViewGroup;Ljava/lang/String;)Landroid/view/View;
    .registers 6

    .prologue
    const/4 v1, 0x0

    .line 530
    sget-object v0, Ldev/flexy/controlcenter/CCHost;->IDS:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 532
    if-eqz v0, :cond_14

    .line 533
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    move v2, v0

    .line 538
    :goto_10
    if-nez v2, :cond_31

    move-object v0, v1

    .line 542
    :goto_13
    return-object v0

    .line 535
    :cond_14
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v2, "id"

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, p1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 536
    sget-object v2, Ldev/flexy/controlcenter/CCHost;->IDS:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, p1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move v2, v0

    goto :goto_10

    .line 539
    :cond_31
    const/4 v0, 0x0

    :goto_32
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v0, v3, :cond_4a

    .line 540
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getId()I

    move-result v3

    if-ne v3, v2, :cond_47

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    goto :goto_13

    .line 539
    :cond_47
    add-int/lit8 v0, v0, 0x1

    goto :goto_32

    :cond_4a
    move-object v0, v1

    .line 542
    goto :goto_13
.end method

.method static clipped(Landroid/view/View;)Z
    .registers 2

    .prologue
    .line 482
    sget-object v0, Ldev/flexy/controlcenter/CCHost;->CLIP:Landroid/graphics/Rect;

    invoke-virtual {p0, v0}, Landroid/view/View;->getClipBounds(Landroid/graphics/Rect;)Z

    move-result v0

    if-eqz v0, :cond_12

    sget-object v0, Ldev/flexy/controlcenter/CCHost;->CLIP:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_12

    const/4 v0, 0x1

    :goto_11
    return v0

    :cond_12
    const/4 v0, 0x0

    goto :goto_11
.end method

.method private static constrainToParent(Landroid/view/View;)V
    .registers 8

    .prologue
    const/4 v2, 0x0

    .line 278
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    .line 279
    if-eqz v3, :cond_17

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ConstraintLayout$LayoutParams"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_18

    .line 294
    :cond_17
    :goto_17
    return-void

    .line 283
    :cond_18
    const/4 v0, 0x6

    new-array v4, v0, [Ljava/lang/String;

    const-string v0, "leftToLeft"

    aput-object v0, v4, v2

    const/4 v0, 0x1

    const-string v1, "topToTop"

    aput-object v1, v4, v0

    const/4 v0, 0x2

    const-string v1, "rightToRight"

    aput-object v1, v4, v0

    const/4 v0, 0x3

    const-string v1, "bottomToBottom"

    aput-object v1, v4, v0

    const/4 v0, 0x4

    const-string v1, "startToStart"

    aput-object v1, v4, v0

    const/4 v0, 0x5

    const-string v1, "endToEnd"

    aput-object v1, v4, v0

    array-length v5, v4

    move v1, v2

    move v0, v2

    :goto_3b
    if-ge v1, v5, :cond_50

    aget-object v2, v4, v1

    .line 286
    :try_start_3f
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 287
    const/4 v6, 0x0

    invoke-virtual {v2, v3, v6}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V
    :try_end_4b
    .catch Ljava/lang/Throwable; {:try_start_3f .. :try_end_4b} :catch_56

    .line 288
    add-int/lit8 v0, v0, 0x1

    .line 283
    :goto_4d
    add-int/lit8 v1, v1, 0x1

    goto :goto_3b

    .line 292
    :cond_50
    if-lez v0, :cond_17

    invoke-virtual {p0, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_17

    .line 289
    :catch_56
    move-exception v2

    goto :goto_4d
.end method

.method static container()Landroid/view/ViewGroup;
    .registers 1

    .prologue
    .line 342
    sget-object v0, Ldev/flexy/controlcenter/CCHost;->container:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    return-object v0
.end method

.method static containerOf(Landroid/view/View;)Landroid/view/ViewGroup;
    .registers 5

    .prologue
    .line 226
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    :goto_4
    instance-of v0, v1, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2d

    move-object v0, v1

    .line 227
    check-cast v0, Landroid/view/ViewGroup;

    .line 228
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, ".NotificationsQuickSettingsContainer"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_27

    const-string v2, "notification_container_parent"

    .line 229
    invoke-static {v0}, Ldev/flexy/controlcenter/CCHost;->idName(Landroid/view/View;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_28

    .line 233
    :cond_27
    :goto_27
    return-object v0

    .line 226
    :cond_28
    invoke-interface {v1}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    goto :goto_4

    .line 233
    :cond_2d
    const/4 v0, 0x0

    goto :goto_27
.end method

.method static covering()Z
    .registers 1

    .prologue
    .line 302
    sget-boolean v0, Ldev/flexy/controlcenter/CCHost;->shown:Z

    if-nez v0, :cond_8

    sget-boolean v0, Ldev/flexy/controlcenter/CCHost;->notif:Z

    if-eqz v0, :cond_a

    :cond_8
    const/4 v0, 0x1

    :goto_9
    return v0

    :cond_a
    const/4 v0, 0x0

    goto :goto_9
.end method

.method static forgetLater()V
    .registers 4

    .prologue
    .line 324
    invoke-static {}, Ldev/flexy/controlcenter/Backdrop;->endCycle()V

    .line 325
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Ldev/flexy/controlcenter/CCHost;->closedAt:J

    .line 326
    sget-object v0, Ldev/flexy/controlcenter/CCHost;->MAIN:Landroid/os/Handler;

    sget-object v1, Ldev/flexy/controlcenter/CCHost;->FORGET:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 328
    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->live()Z

    move-result v0

    if-eqz v0, :cond_17

    .line 330
    :goto_16
    return-void

    .line 329
    :cond_17
    sget-object v0, Ldev/flexy/controlcenter/CCHost;->MAIN:Landroid/os/Handler;

    sget-object v1, Ldev/flexy/controlcenter/CCHost;->FORGET:Ljava/lang/Runnable;

    const-wide/16 v2, 0x7530

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_16
.end method

.method static hide(Landroid/view/View;Z)V
    .registers 3

    .prologue
    .line 486
    if-nez p0, :cond_3

    .line 495
    :cond_2
    :goto_2
    return-void

    .line 487
    :cond_3
    invoke-static {p0}, Ldev/flexy/controlcenter/CCHost;->clipped(Landroid/view/View;)Z

    move-result v0

    .line 488
    if-eqz p1, :cond_15

    if-nez v0, :cond_15

    .line 489
    sget-object v0, Ldev/flexy/controlcenter/CCHost;->NOTHING:Landroid/graphics/Rect;

    invoke-virtual {p0, v0}, Landroid/view/View;->setClipBounds(Landroid/graphics/Rect;)V

    .line 490
    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Landroid/view/View;->setImportantForAccessibility(I)V

    goto :goto_2

    .line 491
    :cond_15
    if-nez p1, :cond_2

    if-eqz v0, :cond_2

    .line 492
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setClipBounds(Landroid/graphics/Rect;)V

    .line 493
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setImportantForAccessibility(I)V

    goto :goto_2
.end method

.method private static hookCtor(Ljava/lang/ClassLoader;Ljava/lang/String;Ldev/flexy/controlcenter/CCHost$CtorBody;)V
    .registers 6

    .prologue
    .line 860
    const/4 v0, 0x0

    :try_start_1
    invoke-static {p1, v0, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    invoke-static {p2}, Ldev/flexy/controlcenter/CCHost$$Lambda$9;->lambdaFactory$(Ldev/flexy/controlcenter/CCHost$CtorBody;)Ldev/flexy/controlcenter/SafeHook$Body;

    move-result-object v1

    .line 861
    invoke-static {p1, v1}, Ldev/flexy/controlcenter/SafeHook;->after(Ljava/lang/String;Ldev/flexy/controlcenter/SafeHook$Body;)Lde/robv/android/xposed/XC_MethodHook;

    move-result-object v1

    .line 860
    invoke-static {v0, v1}, Lde/robv/android/xposed/XposedBridge;->hookAllConstructors(Ljava/lang/Class;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;
    :try_end_10
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_10} :catch_11

    .line 865
    :goto_10
    return-void

    .line 862
    :catch_11
    move-exception v0

    .line 863
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "hook "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_10
.end method

.method private static idName(Landroid/view/View;)Ljava/lang/String;
    .registers 4

    .prologue
    const/4 v0, 0x0

    .line 547
    :try_start_1
    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v1

    const/4 v2, -0x1

    if-ne v1, v2, :cond_9

    .line 549
    :goto_8
    return-object v0

    .line 547
    :cond_9
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;
    :try_end_14
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_14} :catch_16

    move-result-object v0

    goto :goto_8

    .line 548
    :catch_16
    move-exception v1

    goto :goto_8
.end method

.method static installHooks(Ljava/lang/ClassLoader;)V
    .registers 5

    .prologue
    .line 644
    const-string v0, "com.android.systemui.statusbar.StatusBarStateControllerImpl"

    invoke-static {}, Ldev/flexy/controlcenter/CCHost$$Lambda$2;->lambdaFactory$()Ldev/flexy/controlcenter/CCHost$CtorBody;

    move-result-object v1

    invoke-static {p0, v0, v1}, Ldev/flexy/controlcenter/CCHost;->hookCtor(Ljava/lang/ClassLoader;Ljava/lang/String;Ldev/flexy/controlcenter/CCHost$CtorBody;)V

    .line 649
    :try_start_9
    const-string v0, "com.android.systemui.statusbar.StatusBarStateControllerImpl"

    const/4 v1, 0x0

    invoke-static {v0, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 651
    const-string v1, "setState"

    const-string v2, "bar state"

    invoke-static {}, Ldev/flexy/controlcenter/CCHost$$Lambda$3;->lambdaFactory$()Ldev/flexy/controlcenter/SafeHook$Body;

    move-result-object v3

    invoke-static {v2, v3}, Ldev/flexy/controlcenter/SafeHook;->after(Ljava/lang/String;Ldev/flexy/controlcenter/SafeHook$Body;)Lde/robv/android/xposed/XC_MethodHook;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;
    :try_end_1f
    .catch Ljava/lang/Throwable; {:try_start_9 .. :try_end_1f} :catch_7a

    .line 663
    :goto_1f
    :try_start_1f
    const-string v0, "com.android.systemui.statusbar.policy.KeyguardStateControllerImpl"

    const/4 v1, 0x0

    invoke-static {v0, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 665
    const-string v1, "notifyKeyguardState"

    const-string v2, "keyguard"

    invoke-static {}, Ldev/flexy/controlcenter/CCHost$$Lambda$4;->lambdaFactory$()Ldev/flexy/controlcenter/SafeHook$Body;

    move-result-object v3

    invoke-static {v2, v3}, Ldev/flexy/controlcenter/SafeHook;->after(Ljava/lang/String;Ldev/flexy/controlcenter/SafeHook$Body;)Lde/robv/android/xposed/XC_MethodHook;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;
    :try_end_35
    .catch Ljava/lang/Throwable; {:try_start_1f .. :try_end_35} :catch_81

    .line 683
    :goto_35
    const-string v0, "com.android.keyguard.KeyguardUpdateMonitor"

    invoke-static {}, Ldev/flexy/controlcenter/CCHost$$Lambda$5;->lambdaFactory$()Ldev/flexy/controlcenter/CCHost$CtorBody;

    move-result-object v1

    invoke-static {p0, v0, v1}, Ldev/flexy/controlcenter/CCHost;->hookCtor(Ljava/lang/ClassLoader;Ljava/lang/String;Ldev/flexy/controlcenter/CCHost$CtorBody;)V

    .line 685
    const-string v0, "com.android.systemui.shade.ShadeHeaderController"

    invoke-static {}, Ldev/flexy/controlcenter/CCHost$$Lambda$6;->lambdaFactory$()Ldev/flexy/controlcenter/CCHost$CtorBody;

    move-result-object v1

    invoke-static {p0, v0, v1}, Ldev/flexy/controlcenter/CCHost;->hookCtor(Ljava/lang/ClassLoader;Ljava/lang/String;Ldev/flexy/controlcenter/CCHost$CtorBody;)V

    .line 692
    :try_start_47
    const-string v0, "com.android.systemui.statusbar.phone.PhoneStatusBarView"

    const/4 v1, 0x0

    invoke-static {v0, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 694
    const-string v1, "onTouchEvent"

    const-string v2, "backdrop touch"

    invoke-static {}, Ldev/flexy/controlcenter/CCHost$$Lambda$7;->lambdaFactory$()Ldev/flexy/controlcenter/SafeHook$Body;

    move-result-object v3

    invoke-static {v2, v3}, Ldev/flexy/controlcenter/SafeHook;->before(Ljava/lang/String;Ldev/flexy/controlcenter/SafeHook$Body;)Lde/robv/android/xposed/XC_MethodHook;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;
    :try_end_5d
    .catch Ljava/lang/Throwable; {:try_start_47 .. :try_end_5d} :catch_88

    .line 712
    :goto_5d
    :try_start_5d
    const-string v0, "com.android.systemui.shade.ShadeExpansionStateManager"

    const/4 v1, 0x0

    invoke-static {v0, v1, p0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 714
    const-string v1, "updateStateInternal"

    const-string v2, "shade state"

    invoke-static {}, Ldev/flexy/controlcenter/CCHost$$Lambda$8;->lambdaFactory$()Ldev/flexy/controlcenter/SafeHook$Body;

    move-result-object v3

    invoke-static {v2, v3}, Ldev/flexy/controlcenter/SafeHook;->after(Ljava/lang/String;Ldev/flexy/controlcenter/SafeHook$Body;)Lde/robv/android/xposed/XC_MethodHook;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;
    :try_end_73
    .catch Ljava/lang/Throwable; {:try_start_5d .. :try_end_73} :catch_8f

    .line 729
    :goto_73
    :try_start_73
    invoke-static {p0}, Ldev/flexy/controlcenter/PopOver;->installHooks(Ljava/lang/ClassLoader;)V
    :try_end_76
    .catch Ljava/lang/Throwable; {:try_start_73 .. :try_end_76} :catch_96

    .line 735
    :goto_76
    :try_start_76
    invoke-static {p0}, Ldev/flexy/controlcenter/PopNotif;->installHooks(Ljava/lang/ClassLoader;)V
    :try_end_79
    .catch Ljava/lang/Throwable; {:try_start_76 .. :try_end_79} :catch_9d

    .line 739
    :goto_79
    return-void

    .line 659
    :catch_7a
    move-exception v0

    .line 660
    const-string v1, "hook bar state"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_1f

    .line 680
    :catch_81
    move-exception v0

    .line 681
    const-string v1, "hook keyguard state"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_35

    .line 704
    :catch_88
    move-exception v0

    .line 705
    const-string v1, "backdrop: status bar hook"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_5d

    .line 724
    :catch_8f
    move-exception v0

    .line 725
    const-string v1, "backdrop: shade state hook"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_73

    .line 730
    :catch_96
    move-exception v0

    .line 731
    const-string v1, "pop-over hooks"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_76

    .line 736
    :catch_9d
    move-exception v0

    .line 737
    const-string v1, "pop-over notification hooks"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_79
.end method

.method static keyguardBackdrop(Landroid/content/Context;)Z
    .registers 8

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 607
    invoke-static {}, Ldev/flexy/controlcenter/CCHost;->lockScreenUp()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 637
    :cond_8
    :goto_8
    return v1

    .line 608
    :cond_9
    invoke-static {}, Ldev/flexy/controlcenter/CCHost;->statusBarState()I

    move-result v0

    .line 609
    if-gez v0, :cond_20

    .line 610
    const-class v0, Landroid/app/KeyguardManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/KeyguardManager;

    .line 611
    if-eqz v0, :cond_46

    invoke-virtual {v0}, Landroid/app/KeyguardManager;->isKeyguardLocked()Z

    move-result v0

    if-eqz v0, :cond_46

    move v0, v1

    .line 615
    :cond_20
    :goto_20
    :try_start_20
    sget-object v5, Ldev/flexy/controlcenter/CCHost;->keyguardMonitor:Ljava/lang/Object;

    .line 616
    if-eqz v5, :cond_67

    .line 617
    sget-object v3, Ldev/flexy/controlcenter/CCHost;->occludedField:Ljava/lang/reflect/Field;

    .line 618
    if-eqz v3, :cond_32

    invoke-virtual {v3}, Ljava/lang/reflect/Field;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_60

    .line 622
    :cond_32
    const/4 v3, 0x0

    .line 623
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    :try_end_36
    .catch Ljava/lang/Throwable; {:try_start_20 .. :try_end_36} :catch_52

    move-result-object v4

    :goto_37
    if-eqz v4, :cond_48

    if-nez v3, :cond_48

    .line 625
    :try_start_3b
    const-string v6, "mKeyguardOccluded"

    invoke-virtual {v4, v6}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;
    :try_end_40
    .catch Ljava/lang/NoSuchFieldException; {:try_start_3b .. :try_end_40} :catch_65
    .catch Ljava/lang/Throwable; {:try_start_3b .. :try_end_40} :catch_52

    move-result-object v3

    .line 623
    :goto_41
    :try_start_41
    invoke-virtual {v4}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v4

    goto :goto_37

    :cond_46
    move v0, v2

    .line 611
    goto :goto_20

    .line 629
    :cond_48
    if-nez v3, :cond_5a

    new-instance v3, Ljava/lang/NoSuchFieldException;

    const-string v4, "mKeyguardOccluded"

    invoke-direct {v3, v4}, Ljava/lang/NoSuchFieldException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 635
    :catch_52
    move-exception v3

    move v3, v2

    .line 637
    :goto_54
    if-eqz v0, :cond_58

    if-eqz v3, :cond_8

    :cond_58
    move v1, v2

    goto :goto_8

    .line 630
    :cond_5a
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 631
    sput-object v3, Ldev/flexy/controlcenter/CCHost;->occludedField:Ljava/lang/reflect/Field;

    .line 633
    :cond_60
    invoke-virtual {v3, v5}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z
    :try_end_63
    .catch Ljava/lang/Throwable; {:try_start_41 .. :try_end_63} :catch_52

    move-result v3

    goto :goto_54

    .line 626
    :catch_65
    move-exception v6

    goto :goto_41

    :cond_67
    move v3, v2

    goto :goto_54
.end method

.method private static keyguardChanged()V
    .registers 2

    .prologue
    .line 567
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq v0, v1, :cond_14

    .line 568
    sget-object v0, Ldev/flexy/controlcenter/CCHost;->MAIN:Landroid/os/Handler;

    invoke-static {}, Ldev/flexy/controlcenter/CCHost$$Lambda$1;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 592
    :cond_13
    :goto_13
    return-void

    .line 572
    :cond_14
    :try_start_14
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->update()V

    invoke-static {}, Ldev/flexy/controlcenter/CCHost;->lockScreenUp()Z

    move-result v0

    .line 573
    sget-boolean v1, Ldev/flexy/controlcenter/CCHost;->lockWasUp:Z

    .line 574
    sput-boolean v0, Ldev/flexy/controlcenter/CCHost;->lockWasUp:Z

    .line 579
    if-eq v0, v1, :cond_21

    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->refresh()V

    .line 580
    :cond_21
    if-eqz v0, :cond_13

    if-nez v1, :cond_13

    .line 581
    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->live()Z

    move-result v0

    if-nez v0, :cond_3a

    .line 582
    const-string v0, "lock screen"

    invoke-static {v0}, Ldev/flexy/controlcenter/Backdrop;->forgetScreen(Ljava/lang/String;)V

    .line 585
    sget-boolean v0, Ldev/flexy/controlcenter/CCHost;->shown:Z

    if-eqz v0, :cond_3a

    const/4 v0, 0x0

    const-string v1, "lock screen"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/CCHost;->requestBackdrop(ZLjava/lang/String;)V

    .line 587
    :cond_3a
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->refreshAll()V
    :try_end_3d
    .catch Ljava/lang/Throwable; {:try_start_14 .. :try_end_3d} :catch_3e

    goto :goto_13

    .line 589
    :catch_3e
    move-exception v0

    .line 590
    const-string v1, "keyguard changed"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_13
.end method

.method static synthetic lambda$hookCtor$13(Ldev/flexy/controlcenter/CCHost$CtorBody;Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .prologue
    .line 861
    invoke-interface {p0, p1}, Ldev/flexy/controlcenter/CCHost$CtorBody;->run(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V

    return-void
.end method

.method static synthetic lambda$installHooks$10(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 4

    .prologue
    const/4 v2, 0x0

    .line 686
    iget-object v0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    array-length v0, v0

    if-lez v0, :cond_1b

    iget-object v0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    aget-object v0, v0, v2

    instance-of v0, v0, Landroid/view/View;

    if-eqz v0, :cond_1b

    .line 687
    new-instance v1, Ljava/lang/ref/WeakReference;

    iget-object v0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    aget-object v0, v0, v2

    check-cast v0, Landroid/view/View;

    invoke-direct {v1, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v1, Ldev/flexy/controlcenter/CCHost;->shadeHeader:Ljava/lang/ref/WeakReference;

    .line 689
    :cond_1b
    return-void
.end method

.method static synthetic lambda$installHooks$11(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .prologue
    .line 695
    iget-object v0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    check-cast v0, Landroid/view/MotionEvent;

    .line 696
    invoke-virtual {v0}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    if-eqz v1, :cond_e

    .line 703
    :goto_d
    return-void

    .line 699
    :cond_e
    :try_start_e
    iget-object v1, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    check-cast v1, Landroid/view/View;

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/CCHost;->statusBarDown(Landroid/view/View;Landroid/view/MotionEvent;)V
    :try_end_15
    .catchall {:try_start_e .. :try_end_15} :catchall_16

    goto :goto_d

    .line 701
    :catchall_16
    move-exception v0

    .line 702
    throw v0
.end method

.method static synthetic lambda$installHooks$12(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    .line 716
    iget-object v0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    array-length v0, v0

    if-eqz v0, :cond_e

    iget-object v0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    aget-object v0, v0, v1

    instance-of v0, v0, Ljava/lang/Integer;

    if-nez v0, :cond_f

    .line 723
    :cond_e
    :goto_e
    return-void

    .line 719
    :cond_f
    :try_start_f
    iget-object v0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {v0}, Ldev/flexy/controlcenter/CCHost;->shadeState(I)V
    :try_end_1d
    .catchall {:try_start_f .. :try_end_1d} :catchall_1e

    goto :goto_e

    .line 721
    :catchall_1e
    move-exception v0

    .line 722
    throw v0
.end method

.method static synthetic lambda$installHooks$6(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 2

    .prologue
    .line 645
    iget-object v0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    sput-object v0, Ldev/flexy/controlcenter/CCHost;->statusBarState:Ljava/lang/Object;

    return-void
.end method

.method static synthetic lambda$installHooks$7(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .prologue
    .line 652
    .line 654
    :try_start_0
    invoke-static {p0}, Ldev/flexy/controlcenter/CCHost;->barState(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    .line 658
    return-void

    .line 656
    :catchall_4
    move-exception v0

    .line 657
    throw v0
.end method

.method static synthetic lambda$installHooks$8(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 667
    iget-object v0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    array-length v0, v0

    const/4 v1, 0x2

    if-lt v0, v1, :cond_18

    iget-object v0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    aget-object v0, v0, v2

    instance-of v0, v0, Ljava/lang/Boolean;

    if-eqz v0, :cond_18

    iget-object v0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    aget-object v0, v0, v3

    instance-of v0, v0, Ljava/lang/Boolean;

    if-nez v0, :cond_19

    .line 679
    :cond_18
    :goto_18
    return-void

    .line 673
    :cond_19
    :try_start_19
    iget-object v0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    sput-boolean v0, Ldev/flexy/controlcenter/CCHost;->kgShowing:Z

    .line 674
    iget-object v0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v1, 0x1

    aget-object v0, v0, v1

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    sput-boolean v0, Ldev/flexy/controlcenter/CCHost;->kgOccluded:Z

    .line 675
    invoke-static {}, Ldev/flexy/controlcenter/CCHost;->keyguardChanged()V
    :try_end_36
    .catchall {:try_start_19 .. :try_end_36} :catchall_37

    goto :goto_18

    .line 677
    :catchall_37
    move-exception v0

    .line 678
    throw v0
.end method

.method static synthetic lambda$installHooks$9(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 2

    .prologue
    .line 684
    iget-object v0, p0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    sput-object v0, Ldev/flexy/controlcenter/CCHost;->keyguardMonitor:Ljava/lang/Object;

    return-void
.end method

.method static synthetic lambda$keyguardChanged$5()V
    .registers 0

    .prologue
    .line 568
    invoke-static {}, Ldev/flexy/controlcenter/CCHost;->keyguardChanged()V

    return-void
.end method

.method static synthetic lambda$static$0()V
    .registers 6

    .prologue
    .line 148
    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sget-wide v2, Ldev/flexy/controlcenter/CCHost;->closedAt:J

    sub-long/2addr v0, v2

    .line 149
    const-wide/32 v2, 0x923d8

    cmp-long v2, v0, v2

    if-ltz v2, :cond_14

    .line 150
    const-string v0, "closed for 10 min"

    invoke-static {v0}, Ldev/flexy/controlcenter/Backdrop;->forget(Ljava/lang/String;)V

    .line 158
    :goto_13
    return-void

    .line 153
    :cond_14
    const-string v2, "closed for 30 s"

    invoke-static {v2}, Ldev/flexy/controlcenter/Backdrop;->age(Ljava/lang/String;)V

    .line 154
    sget-object v2, Ldev/flexy/controlcenter/CCHost;->MAIN:Landroid/os/Handler;

    sget-object v3, Ldev/flexy/controlcenter/CCHost;->FORGET:Ljava/lang/Runnable;

    const-wide/32 v4, 0x927c0

    sub-long v0, v4, v0

    invoke-virtual {v2, v3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_25
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_25} :catch_26

    goto :goto_13

    .line 155
    :catch_26
    move-exception v0

    .line 156
    const-string v1, "backdrop: forget"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_13
.end method

.method static synthetic lambda$static$1()V
    .registers 4

    .prologue
    .line 168
    :try_start_0
    sget-object v0, Ldev/flexy/controlcenter/CCHost;->cc:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 169
    if-eqz v0, :cond_14

    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v1

    if-eqz v1, :cond_14

    sget v1, Ldev/flexy/controlcenter/CCHost;->shadeState:I

    if-nez v1, :cond_15

    .line 179
    :cond_14
    :goto_14
    return-void

    .line 170
    :cond_15
    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->live()Z

    move-result v1

    if-nez v1, :cond_14

    .line 171
    invoke-static {}, Ldev/flexy/controlcenter/CCView;->inMotion()Z

    move-result v1

    if-eqz v1, :cond_3c

    sget v1, Ldev/flexy/controlcenter/CCHost;->openRefreshWaits:I

    add-int/lit8 v2, v1, 0x1

    sput v2, Ldev/flexy/controlcenter/CCHost;->openRefreshWaits:I

    const/16 v2, 0x14

    if-ge v1, v2, :cond_3c

    .line 172
    sget-object v0, Ldev/flexy/controlcenter/CCHost;->MAIN:Landroid/os/Handler;

    sget-object v1, Ldev/flexy/controlcenter/CCHost;->OPEN_REFRESH:Ljava/lang/Runnable;

    const-wide/16 v2, 0x64

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_34
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_34} :catch_35

    goto :goto_14

    .line 176
    :catch_35
    move-exception v0

    .line 177
    const-string v1, "backdrop: open refresh"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_14

    .line 175
    :cond_3c
    :try_start_3c
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Ldev/flexy/controlcenter/CCHost;->keyguardBackdrop(Landroid/content/Context;)Z

    move-result v1

    const/4 v2, 0x1

    const-string v3, "open"

    invoke-static {v0, v1, v2, v3}, Ldev/flexy/controlcenter/Backdrop;->request(Landroid/view/View;ZZLjava/lang/String;)V
    :try_end_4a
    .catch Ljava/lang/Throwable; {:try_start_3c .. :try_end_4a} :catch_35

    goto :goto_14
.end method

.method static synthetic lambda$static$2()V
    .registers 2

    .prologue
    .line 187
    :try_start_0
    sget-boolean v0, Ldev/flexy/controlcenter/CCHost;->shown:Z

    if-eqz v0, :cond_f

    sget v0, Ldev/flexy/controlcenter/ControlCenter;->splitState:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_f

    const/4 v0, 0x1

    const-string v1, "config"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/CCHost;->requestBackdrop(ZLjava/lang/String;)V
    :try_end_f
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_f} :catch_10

    .line 191
    :cond_f
    :goto_f
    return-void

    .line 188
    :catch_10
    move-exception v0

    .line 189
    const-string v1, "backdrop recapture"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_f
.end method

.method static synthetic lambda$static$3()V
    .registers 2

    .prologue
    .line 199
    :try_start_0
    sget-boolean v0, Ldev/flexy/controlcenter/CCHost;->shown:Z

    if-eqz v0, :cond_f

    sget v0, Ldev/flexy/controlcenter/ControlCenter;->splitState:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_f

    const/4 v0, 0x1

    const-string v1, "rotation"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/CCHost;->requestBackdrop(ZLjava/lang/String;)V
    :try_end_f
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_f} :catch_10

    .line 203
    :cond_f
    :goto_f
    return-void

    .line 200
    :catch_10
    move-exception v0

    .line 201
    const-string v1, "backdrop rotation refresh"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_f
.end method

.method static synthetic lambda$static$4()Z
    .registers 3

    .prologue
    const/4 v2, 0x1

    .line 466
    :try_start_1
    sget-boolean v0, Ldev/flexy/controlcenter/CCHost;->shown:Z

    if-nez v0, :cond_9

    sget-boolean v0, Ldev/flexy/controlcenter/CCHost;->notif:Z

    if-eqz v0, :cond_c

    :cond_9
    invoke-static {}, Ldev/flexy/controlcenter/CCHost;->apply()V
    :try_end_c
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_c} :catch_d

    .line 474
    :cond_c
    :goto_c
    return v2

    .line 468
    :catch_d
    move-exception v0

    .line 469
    sget-boolean v1, Ldev/flexy/controlcenter/CCHost;->guardLogged:Z

    if-nez v1, :cond_c

    .line 470
    sput-boolean v2, Ldev/flexy/controlcenter/CCHost;->guardLogged:Z

    .line 471
    const-string v1, "host guard"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_c
.end method

.method static lockScreenUp()Z
    .registers 3

    .prologue
    const/4 v0, 0x1

    .line 561
    sget v1, Ldev/flexy/controlcenter/CCHost;->barState:I

    .line 562
    if-eq v1, v0, :cond_c

    const/4 v2, 0x2

    if-eq v1, v2, :cond_c

    sget-boolean v1, Ldev/flexy/controlcenter/CCHost;->kgShowing:Z

    if-eqz v1, :cond_11

    :cond_c
    sget-boolean v1, Ldev/flexy/controlcenter/CCHost;->kgOccluded:Z

    if-nez v1, :cond_11

    :goto_10
    return v0

    :cond_11
    const/4 v0, 0x0

    goto :goto_10
.end method

.method static notifCheck()V
    .registers 2

    .prologue
    .line 312
    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->wanted()Z

    move-result v0

    sget-boolean v1, Ldev/flexy/controlcenter/CCHost;->notif:Z

    if-eq v0, v1, :cond_b

    invoke-static {}, Ldev/flexy/controlcenter/CCHost;->apply()V

    .line 313
    :cond_b
    return-void
.end method

.method private static qsHeader(Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 5

    .prologue
    .line 515
    const/4 v0, 0x0

    move v1, v0

    :goto_2
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-ge v1, v0, :cond_3d

    .line 516
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 517
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, ".SecQuickStatusBarHeader"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1d

    .line 523
    :cond_1c
    :goto_1c
    return-object v0

    .line 518
    :cond_1d
    instance-of v2, v0, Landroid/view/ViewGroup;

    if-eqz v2, :cond_39

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, ".QSContainerImpl"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_39

    .line 519
    check-cast v0, Landroid/view/ViewGroup;

    invoke-static {v0}, Ldev/flexy/controlcenter/CCHost;->qsHeader(Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 520
    if-nez v0, :cond_1c

    .line 515
    :cond_39
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_2

    .line 523
    :cond_3d
    const/4 v0, 0x0

    goto :goto_1c
.end method

.method private static qsTarget()Z
    .registers 2

    .prologue
    .line 596
    sget v0, Ldev/flexy/controlcenter/ControlCenter;->splitState:I

    .line 597
    const/4 v1, 0x3

    if-eq v0, v1, :cond_10

    sget-boolean v1, Ldev/flexy/controlcenter/CCHost;->shown:Z

    if-nez v1, :cond_e

    if-eqz v0, :cond_e

    const/4 v1, 0x2

    if-ne v0, v1, :cond_10

    :cond_e
    const/4 v0, 0x1

    :goto_f
    return v0

    :cond_10
    const/4 v0, 0x0

    goto :goto_f
.end method

.method static requestBackdrop(ZLjava/lang/String;)V
    .registers 5

    .prologue
    .line 333
    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->live()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 338
    :cond_6
    :goto_6
    return-void

    .line 334
    :cond_7
    sget-object v0, Ldev/flexy/controlcenter/CCHost;->cc:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 335
    if-eqz v0, :cond_6

    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v1

    if-eqz v1, :cond_6

    .line 336
    sget-object v1, Ldev/flexy/controlcenter/CCHost;->MAIN:Landroid/os/Handler;

    sget-object v2, Ldev/flexy/controlcenter/CCHost;->FORGET:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 337
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Ldev/flexy/controlcenter/CCHost;->keyguardBackdrop(Landroid/content/Context;)Z

    move-result v1

    invoke-static {v0, v1, p0, p1}, Ldev/flexy/controlcenter/Backdrop;->request(Landroid/view/View;ZZLjava/lang/String;)V

    goto :goto_6
.end method

.method static rotated()V
    .registers 4

    .prologue
    .line 214
    :try_start_0
    sget-object v0, Ldev/flexy/controlcenter/CCHost;->MAIN:Landroid/os/Handler;

    sget-object v1, Ldev/flexy/controlcenter/CCHost;->ROTATED:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 216
    sget-boolean v0, Ldev/flexy/controlcenter/CCHost;->shown:Z

    if-eqz v0, :cond_1a

    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->live()Z

    move-result v0

    if-nez v0, :cond_1a

    sget-object v0, Ldev/flexy/controlcenter/CCHost;->MAIN:Landroid/os/Handler;

    sget-object v1, Ldev/flexy/controlcenter/CCHost;->ROTATED:Ljava/lang/Runnable;

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_1a
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_1a} :catch_1b

    .line 220
    :cond_1a
    :goto_1a
    return-void

    .line 217
    :catch_1b
    move-exception v0

    .line 218
    const-string v1, "backdrop rotation"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_1a
.end method

.method static setShown(Z)V
    .registers 2

    .prologue
    .line 373
    sget-boolean v0, Ldev/flexy/controlcenter/CCHost;->shown:Z

    if-ne p0, v0, :cond_5

    .line 383
    :cond_4
    :goto_4
    return-void

    .line 374
    :cond_5
    sput-boolean p0, Ldev/flexy/controlcenter/CCHost;->shown:Z

    .line 376
    if-eqz p0, :cond_c

    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->refresh()V

    .line 378
    :cond_c
    if-eqz p0, :cond_11

    invoke-static {}, Ldev/flexy/controlcenter/PopOver;->refresh()V

    .line 379
    :cond_11
    invoke-static {}, Ldev/flexy/controlcenter/CCHost;->apply()V

    .line 380
    invoke-static {p0}, Ldev/flexy/controlcenter/Controls;->setVisible(Z)V

    .line 382
    if-eqz p0, :cond_4

    invoke-static {}, Ldev/flexy/controlcenter/Symbols;->retry()V

    goto :goto_4
.end method

.method private static shadeHeader(Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 6

    .prologue
    .line 499
    sget-object v0, Ldev/flexy/controlcenter/CCHost;->shadeHeader:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 500
    if-eqz v0, :cond_11

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-ne v1, p0, :cond_11

    .line 510
    :goto_10
    return-object v0

    .line 501
    :cond_11
    const/4 v0, 0x0

    :goto_12
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_3f

    .line 502
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 503
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    :goto_20
    if-eqz v2, :cond_3c

    .line 504
    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, ".MotionLayout"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_37

    .line 505
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/CCHost;->shadeHeader:Ljava/lang/ref/WeakReference;

    move-object v0, v1

    .line 506
    goto :goto_10

    .line 503
    :cond_37
    invoke-virtual {v2}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v2

    goto :goto_20

    .line 501
    :cond_3c
    add-int/lit8 v0, v0, 0x1

    goto :goto_12

    .line 510
    :cond_3f
    const/4 v0, 0x0

    goto :goto_10
.end method

.method private static shadeState(I)V
    .registers 7

    .prologue
    const/4 v5, 0x2

    const/4 v4, 0x0

    .line 785
    sget v1, Ldev/flexy/controlcenter/CCHost;->shadeState:I

    .line 786
    sput p0, Ldev/flexy/controlcenter/CCHost;->shadeState:I

    .line 787
    if-nez p0, :cond_13

    .line 788
    sget-object v0, Ldev/flexy/controlcenter/CCHost;->MAIN:Landroid/os/Handler;

    sget-object v1, Ldev/flexy/controlcenter/CCHost;->OPEN_REFRESH:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 789
    invoke-static {}, Ldev/flexy/controlcenter/CCHost;->forgetLater()V

    .line 809
    :cond_12
    :goto_12
    return-void

    .line 792
    :cond_13
    sget-object v0, Ldev/flexy/controlcenter/CCHost;->cc:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 793
    if-eqz v0, :cond_12

    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v2

    if-eqz v2, :cond_12

    .line 794
    sget v2, Ldev/flexy/controlcenter/ControlCenter;->splitState:I

    const/4 v3, 0x3

    if-eq v2, v3, :cond_12

    .line 795
    if-nez v1, :cond_48

    .line 796
    sget-object v1, Ldev/flexy/controlcenter/CCHost;->MAIN:Landroid/os/Handler;

    sget-object v2, Ldev/flexy/controlcenter/CCHost;->FORGET:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 797
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->warm()V

    .line 799
    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->live()Z

    move-result v1

    if-nez v1, :cond_12

    .line 800
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Ldev/flexy/controlcenter/CCHost;->keyguardBackdrop(Landroid/content/Context;)Z

    move-result v1

    const-string v2, "opening"

    invoke-static {v0, v1, v4, v2}, Ldev/flexy/controlcenter/Backdrop;->request(Landroid/view/View;ZZLjava/lang/String;)V

    goto :goto_12

    .line 801
    :cond_48
    if-ne p0, v5, :cond_12

    if-eq v1, v5, :cond_12

    invoke-static {}, Ldev/flexy/controlcenter/CCHost;->qsTarget()Z

    move-result v0

    if-eqz v0, :cond_12

    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->live()Z

    move-result v0

    if-nez v0, :cond_12

    .line 802
    invoke-static {}, Ldev/flexy/controlcenter/Backdrop;->refreshTooSoon()Z

    move-result v0

    if-nez v0, :cond_12

    .line 804
    sget-object v0, Ldev/flexy/controlcenter/CCHost;->MAIN:Landroid/os/Handler;

    sget-object v1, Ldev/flexy/controlcenter/CCHost;->OPEN_REFRESH:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 805
    sput v4, Ldev/flexy/controlcenter/CCHost;->openRefreshWaits:I

    .line 806
    invoke-static {}, Ldev/flexy/controlcenter/CCView;->inMotion()Z

    move-result v0

    if-eqz v0, :cond_77

    sget-object v0, Ldev/flexy/controlcenter/CCHost;->MAIN:Landroid/os/Handler;

    sget-object v1, Ldev/flexy/controlcenter/CCHost;->OPEN_REFRESH:Ljava/lang/Runnable;

    const-wide/16 v2, 0x64

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_12

    .line 807
    :cond_77
    sget-object v0, Ldev/flexy/controlcenter/CCHost;->OPEN_REFRESH:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_12
.end method

.method static shown()Z
    .registers 1

    .prologue
    .line 297
    sget-boolean v0, Ldev/flexy/controlcenter/CCHost;->shown:Z

    return v0
.end method

.method private static statusBarDown(Landroid/view/View;Landroid/view/MotionEvent;)V
    .registers 5

    .prologue
    .line 764
    sget v0, Ldev/flexy/controlcenter/ControlCenter;->splitState:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_6

    .line 781
    :cond_5
    :goto_5
    return-void

    .line 768
    :cond_6
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->warm()V

    .line 771
    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->refresh()V

    .line 772
    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->live()Z

    move-result v0

    if-nez v0, :cond_20

    .line 773
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/CCHost;->keyguardBackdrop(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    const-string v2, "status bar touch"

    invoke-static {p0, v0, v1, v2}, Ldev/flexy/controlcenter/Backdrop;->request(Landroid/view/View;ZZLjava/lang/String;)V

    .line 775
    :cond_20
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/PanelSwitch;->qsSide(FLandroid/content/Context;)I

    move-result v0

    if-ltz v0, :cond_5

    .line 779
    sget-object v0, Ldev/flexy/controlcenter/CCHost;->cc:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 780
    instance-of v1, v0, Ldev/flexy/controlcenter/CCView;

    if-eqz v1, :cond_5

    sget-boolean v1, Ldev/flexy/controlcenter/CCHost;->shown:Z

    if-nez v1, :cond_5

    check-cast v0, Ldev/flexy/controlcenter/CCView;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/CCView;->prepareOpen()V

    goto :goto_5
.end method

.method static statusBarState()I
    .registers 4

    .prologue
    .line 348
    :try_start_0
    sget-object v1, Ldev/flexy/controlcenter/CCHost;->statusBarState:Ljava/lang/Object;

    .line 349
    if-eqz v1, :cond_34

    .line 350
    sget-object v0, Ldev/flexy/controlcenter/CCHost;->getState:Ljava/lang/reflect/Method;

    .line 351
    if-eqz v0, :cond_10

    sget-object v2, Ldev/flexy/controlcenter/CCHost;->getStateFor:Ljava/lang/Class;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_25

    .line 352
    :cond_10
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v2, "getState"

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Class;

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 353
    sput-object v0, Ldev/flexy/controlcenter/CCHost;->getState:Ljava/lang/reflect/Method;

    .line 354
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    sput-object v2, Ldev/flexy/controlcenter/CCHost;->getStateFor:Ljava/lang/Class;

    .line 356
    :cond_25
    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I
    :try_end_31
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_31} :catch_33

    move-result v0

    .line 360
    :goto_32
    return v0

    .line 358
    :catch_33
    move-exception v0

    .line 360
    :cond_34
    const/4 v0, -0x1

    goto :goto_32
.end method

.method static unhost()V
    .registers 3

    .prologue
    .line 433
    :try_start_0
    sget-boolean v1, Ldev/flexy/controlcenter/CCHost;->shown:Z

    .line 434
    const/4 v0, 0x0

    sput-boolean v0, Ldev/flexy/controlcenter/CCHost;->shown:Z

    .line 435
    sget-boolean v0, Ldev/flexy/controlcenter/CCHost;->notif:Z

    if-eqz v0, :cond_22

    .line 436
    const/4 v0, 0x0

    sput-boolean v0, Ldev/flexy/controlcenter/CCHost;->notif:Z

    .line 437
    sget-object v0, Ldev/flexy/controlcenter/CCHost;->cc:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 438
    instance-of v2, v0, Ldev/flexy/controlcenter/CCView;

    if-eqz v2, :cond_1e

    check-cast v0, Ldev/flexy/controlcenter/CCView;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ldev/flexy/controlcenter/CCView;->setNotifMode(Z)V

    .line 439
    :cond_1e
    const/4 v0, 0x0

    invoke-static {v0}, Ldev/flexy/controlcenter/PopNotif;->setActive(Z)V

    .line 441
    :cond_22
    sget-object v0, Ldev/flexy/controlcenter/CCHost;->container:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 442
    if-eqz v0, :cond_40

    .line 443
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    sget-object v2, Ldev/flexy/controlcenter/CCHost;->GUARD:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    invoke-virtual {v0, v2}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 445
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v2, 0x0

    invoke-direct {v0, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/CCHost;->cc:Ljava/lang/ref/WeakReference;

    .line 446
    invoke-static {}, Ldev/flexy/controlcenter/CCHost;->apply()V

    .line 448
    :cond_40
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v2, 0x0

    invoke-direct {v0, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/CCHost;->cc:Ljava/lang/ref/WeakReference;

    .line 449
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v2, 0x0

    invoke-direct {v0, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/CCHost;->container:Ljava/lang/ref/WeakReference;

    .line 450
    if-eqz v1, :cond_56

    const/4 v0, 0x0

    invoke-static {v0}, Ldev/flexy/controlcenter/Controls;->setVisible(Z)V
    :try_end_56
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_56} :catch_57

    .line 454
    :cond_56
    :goto_56
    return-void

    .line 451
    :catch_57
    move-exception v0

    .line 452
    const-string v1, "host: unhost"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_56
.end method

.method static view()Landroid/view/View;
    .registers 1

    .prologue
    .line 307
    sget-object v0, Ldev/flexy/controlcenter/CCHost;->cc:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    return-object v0
.end method

.method static watch(Landroid/content/Context;)V
    .registers 4

    .prologue
    .line 813
    sget-boolean v0, Ldev/flexy/controlcenter/CCHost;->watching:Z

    if-eqz v0, :cond_5

    .line 852
    :goto_4
    return-void

    .line 814
    :cond_5
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/CCHost;->watching:Z

    .line 815
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.SCREEN_OFF"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 816
    const-string v1, "android.intent.action.CONFIGURATION_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 817
    const-string v1, "android.intent.action.USER_SWITCHED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 818
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_23

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 820
    :cond_23
    :try_start_23
    new-instance v1, Ldev/flexy/controlcenter/CCHost$1;

    invoke-direct {v1}, Ldev/flexy/controlcenter/CCHost$1;-><init>()V

    const/4 v2, 0x4

    invoke-virtual {p0, v1, v0, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;
    :try_end_2c
    .catch Ljava/lang/Throwable; {:try_start_23 .. :try_end_2c} :catch_2d

    goto :goto_4

    .line 849
    :catch_2d
    move-exception v0

    .line 850
    const-string v1, "backdrop receiver"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_4
.end method
