.class final Ldev/flexy/controlcenter/OpenRise;
.super Ljava/lang/Object;
.source "OpenRise.java"


# static fields
.field static final DROP:F = 46.0f


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static dx(Ldev/flexy/controlcenter/CCView;FF)F
    .registers 3

    .line 23
    const/4 p0, 0x0

    return p0
.end method

.method static dy(Ldev/flexy/controlcenter/CCView;FF)F
    .registers 3

    .line 27
    const/high16 p2, -0x3dc80000    # -46.0f

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result p0

    mul-float/2addr p0, p2

    const/high16 p2, 0x3f800000    # 1.0f

    sub-float/2addr p2, p1

    mul-float/2addr p0, p2

    return p0
.end method

.method static scale(F)F
    .registers 1

    .line 19
    const/high16 p0, 0x3f800000    # 1.0f

    return p0
.end method
