.class final Ldev/flexy/controlcenter/SliderEase;
.super Ljava/lang/Object;
.source "SliderEase.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/flexy/controlcenter/SliderEase$Ease;
    }
.end annotation


# static fields
.field private static final SHOWN:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Ljava/lang/Object;",
            "Ldev/flexy/controlcenter/SliderEase$Ease;",
            ">;"
        }
    .end annotation
.end field

.field private static final W:F = 19.634954f


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 18
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/SliderEase;->SHOWN:Ljava/util/WeakHashMap;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    return-void
.end method

.method private static open()Z
    .registers 3

    .line 27
    const/4 v0, 0x0

    :try_start_1
    invoke-static {}, Ldev/flexy/controlcenter/CCHost;->shown()Z

    move-result v1

    if-eqz v1, :cond_11

    sget v1, Ldev/flexy/controlcenter/ControlCenter;->expansion:F
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_12

    const v2, 0x3f666666    # 0.9f

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_11

    const/4 v0, 0x1

    :cond_11
    return v0

    .line 28
    :catchall_12
    move-exception v1

    .line 29
    return v0
.end method

.method static shown(Ljava/lang/Object;F)F
    .registers 3

    .line 35
    sget-object v0, Ldev/flexy/controlcenter/SliderEase;->SHOWN:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ldev/flexy/controlcenter/SliderEase$Ease;

    .line 36
    if-eqz p0, :cond_14

    invoke-static {}, Ldev/flexy/controlcenter/SliderEase;->open()Z

    move-result v0

    if-nez v0, :cond_11

    goto :goto_14

    .line 43
    :cond_11
    iget p0, p0, Ldev/flexy/controlcenter/SliderEase$Ease;->x:F

    return p0

    .line 37
    :cond_14
    :goto_14
    if-eqz p0, :cond_1b

    .line 38
    iput p1, p0, Ldev/flexy/controlcenter/SliderEase$Ease;->x:F

    .line 39
    const/4 v0, 0x0

    iput v0, p0, Ldev/flexy/controlcenter/SliderEase$Ease;->v:F

    .line 41
    :cond_1b
    return p1
.end method

.method static step(Ljava/lang/Object;FFF)Z
    .registers 8

    .line 48
    sget-object v0, Ldev/flexy/controlcenter/SliderEase;->SHOWN:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/SliderEase$Ease;

    .line 49
    const/4 v1, 0x0

    const/4 v2, 0x0

    if-nez v0, :cond_20

    .line 50
    new-instance p3, Ldev/flexy/controlcenter/SliderEase$Ease;

    const/4 v0, 0x0

    invoke-direct {p3, v0}, Ldev/flexy/controlcenter/SliderEase$Ease;-><init>(Ldev/flexy/controlcenter/SliderEase$1;)V

    .line 51
    cmpl-float v0, p1, v2

    if-ltz v0, :cond_17

    goto :goto_18

    :cond_17
    move p1, p2

    :goto_18
    iput p1, p3, Ldev/flexy/controlcenter/SliderEase$Ease;->x:F

    .line 52
    sget-object p1, Ldev/flexy/controlcenter/SliderEase;->SHOWN:Ljava/util/WeakHashMap;

    invoke-virtual {p1, p0, p3}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 53
    return v1

    .line 55
    :cond_20
    cmpl-float p0, p1, v2

    if-gez p0, :cond_86

    invoke-static {}, Ldev/flexy/controlcenter/SliderEase;->open()Z

    move-result v3

    if-eqz v3, :cond_86

    invoke-static {p2}, Ljava/lang/Float;->isNaN(F)Z

    move-result v3

    if-eqz v3, :cond_31

    goto :goto_86

    .line 60
    :cond_31
    iget p0, v0, Ldev/flexy/controlcenter/SliderEase$Ease;->x:F

    sub-float p0, p2, p0

    .line 61
    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    const p1, 0x3a03126f    # 5.0E-4f

    cmpg-float p0, p0, p1

    if-gez p0, :cond_52

    iget p0, v0, Ldev/flexy/controlcenter/SliderEase$Ease;->v:F

    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    const p1, 0x3c23d70a    # 0.01f

    cmpg-float p0, p0, p1

    if-gez p0, :cond_52

    .line 62
    iput p2, v0, Ldev/flexy/controlcenter/SliderEase$Ease;->x:F

    .line 63
    iput v2, v0, Ldev/flexy/controlcenter/SliderEase$Ease;->v:F

    .line 64
    return v1

    .line 66
    :cond_52
    const p0, 0x3d088889

    invoke-static {p3, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    invoke-static {v2, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    .line 67
    nop

    .line 68
    const/4 p1, 0x4

    int-to-float p3, p1

    div-float/2addr p0, p3

    .line 69
    nop

    :goto_62
    if-ge v1, p1, :cond_84

    .line 70
    iget p3, v0, Ldev/flexy/controlcenter/SliderEase$Ease;->x:F

    sub-float p3, p2, p3

    const v2, 0x43c0c406

    mul-float/2addr p3, v2

    const v2, 0x421d1463

    iget v3, v0, Ldev/flexy/controlcenter/SliderEase$Ease;->v:F

    mul-float/2addr v3, v2

    sub-float/2addr p3, v3

    .line 71
    iget v2, v0, Ldev/flexy/controlcenter/SliderEase$Ease;->v:F

    mul-float/2addr p3, p0

    add-float/2addr v2, p3

    iput v2, v0, Ldev/flexy/controlcenter/SliderEase$Ease;->v:F

    .line 72
    iget p3, v0, Ldev/flexy/controlcenter/SliderEase$Ease;->x:F

    iget v2, v0, Ldev/flexy/controlcenter/SliderEase$Ease;->v:F

    mul-float/2addr v2, p0

    add-float/2addr p3, v2

    iput p3, v0, Ldev/flexy/controlcenter/SliderEase$Ease;->x:F

    .line 69
    add-int/lit8 v1, v1, 0x1

    goto :goto_62

    .line 74
    :cond_84
    const/4 p0, 0x1

    return p0

    .line 56
    :cond_86
    :goto_86
    if-ltz p0, :cond_89

    goto :goto_8a

    :cond_89
    move p1, p2

    :goto_8a
    iput p1, v0, Ldev/flexy/controlcenter/SliderEase$Ease;->x:F

    .line 57
    iput v2, v0, Ldev/flexy/controlcenter/SliderEase$Ease;->v:F

    .line 58
    return v1
.end method
