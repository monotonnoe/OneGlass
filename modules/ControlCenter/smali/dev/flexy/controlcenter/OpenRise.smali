.class final Ldev/flexy/controlcenter/OpenRise;
.super Ljava/lang/Object;
.source "OpenRise.java"


# static fields
.field static final DROP:F = 46.0f

.field static final V0:F = 2368.0f

.field static final X0:F = -120.0f

.field static final ZETA:F = 0.68f


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static bounce(FF)F
    .registers 16

    .line 42
    const/4 v0, 0x0

    cmpg-float v1, p0, v0

    if-gtz v1, :cond_8

    const/high16 p0, -0x3d100000    # -120.0f

    return p0

    .line 43
    :cond_8
    const v1, 0x3f666666    # 0.9f

    cmpl-float v1, p0, v1

    if-ltz v1, :cond_10

    return v0

    .line 44
    :cond_10
    const-wide v0, 0x401921fb54442d18L    # 6.283185307179586

    float-to-double v2, p1

    div-double/2addr v0, v2

    .line 45
    const-wide v2, 0x3fe5c28f60000000L    # 0.6800000071525574

    mul-double/2addr v2, v0

    .line 46
    const-wide v4, 0x3fe13404e0000000L    # 0.5375999808311462

    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    mul-double/2addr v0, v4

    .line 47
    neg-double v4, v2

    float-to-double v6, p0

    mul-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->exp(D)D

    move-result-wide v4

    mul-double/2addr v6, v0

    .line 48
    invoke-static {v6, v7}, Ljava/lang/Math;->cos(D)D

    move-result-wide v8

    const-wide/high16 v10, -0x3fa2000000000000L    # -120.0

    mul-double/2addr v8, v10

    const-wide v12, 0x40a2800000000000L    # 2368.0

    mul-double/2addr v2, v10

    add-double/2addr v2, v12

    div-double/2addr v2, v0

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    mul-double/2addr v2, v0

    add-double/2addr v8, v2

    mul-double/2addr v4, v8

    .line 49
    const p1, 0x3f19999a    # 0.6f

    cmpl-float v0, p0, p1

    if-lez v0, :cond_5a

    sub-float/2addr p0, p1

    const p1, 0x3e99999a    # 0.3f

    div-float/2addr p0, p1

    invoke-static {p0}, Ldev/flexy/controlcenter/OpenRise;->smooth(F)F

    move-result p0

    const/high16 p1, 0x3f800000    # 1.0f

    sub-float/2addr p1, p0

    float-to-double p0, p1

    mul-double/2addr v4, p0

    .line 50
    :cond_5a
    double-to-float p0, v4

    return p0
.end method

.method static dx(Ldev/flexy/controlcenter/CCView;FF)F
    .registers 3

    .line 31
    const/4 p0, 0x0

    return p0
.end method

.method static dy(Ldev/flexy/controlcenter/CCView;FFII)F
    .registers 7

    .line 54
    const v0, 0x3eb33333    # 0.35f

    sub-float v0, p2, v0

    const v1, 0x3e99999a    # 0.3f

    div-float/2addr v0, v1

    invoke-static {v0}, Ldev/flexy/controlcenter/OpenRise;->smooth(F)F

    move-result v0

    .line 55
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result p0

    invoke-static {p3, p4}, Ldev/flexy/controlcenter/OpenRise;->response(II)F

    move-result p3

    invoke-static {p2, p3}, Ldev/flexy/controlcenter/OpenRise;->bounce(FF)F

    move-result p2

    const/high16 p3, 0x3f800000    # 1.0f

    sub-float/2addr p3, p1

    const/high16 p1, 0x42380000    # 46.0f

    mul-float/2addr p3, p1

    mul-float/2addr p3, v0

    sub-float/2addr p2, p3

    mul-float/2addr p0, p2

    return p0
.end method

.method static response(II)F
    .registers 3

    .line 35
    if-gez p0, :cond_6

    const p0, 0x3efae148    # 0.49f

    return p0

    .line 36
    :cond_6
    const/4 v0, 0x1

    if-le p1, v0, :cond_12

    sub-int/2addr p1, v0

    invoke-static {p0, p1}, Ljava/lang/Math;->min(II)I

    move-result p0

    int-to-float p0, p0

    int-to-float p1, p1

    div-float/2addr p0, p1

    goto :goto_13

    :cond_12
    const/4 p0, 0x0

    .line 37
    :goto_13
    const p1, 0x3dcccccd    # 0.1f

    mul-float/2addr p0, p1

    const p1, 0x3f11eb85    # 0.57f

    add-float/2addr p0, p1

    return p0
.end method

.method static scale(F)F
    .registers 1

    .line 27
    const/high16 p0, 0x3f800000    # 1.0f

    return p0
.end method

.method private static smooth(F)F
    .registers 3

    .line 59
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const/4 v0, 0x0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    .line 60
    mul-float v0, p0, p0

    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr p0, v1

    const/high16 v1, 0x40400000    # 3.0f

    sub-float/2addr v1, p0

    mul-float/2addr v0, v1

    return v0
.end method
