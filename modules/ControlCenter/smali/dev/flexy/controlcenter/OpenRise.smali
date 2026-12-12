.class final Ldev/flexy/controlcenter/OpenRise;
.super Ljava/lang/Object;
.source "OpenRise.java"


# static fields
.field static final RISE:F = 46.0f

.field static final SCALE:F = 0.05f


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static dx(Ldev/flexy/controlcenter/CCView;FF)F
    .registers 4

    .line 27
    :try_start_0
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gridLeft()F

    move-result v0

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gridRight()F

    move-result p0

    add-float/2addr v0, p0

    const/high16 p0, 0x3f000000    # 0.5f

    mul-float/2addr v0, p0

    .line 28
    sub-float/2addr v0, p2

    invoke-static {p1}, Ldev/flexy/controlcenter/OpenRise;->scale(F)F

    move-result p0
    :try_end_11
    .catchall {:try_start_0 .. :try_end_11} :catchall_16

    const/high16 p1, 0x3f800000    # 1.0f

    sub-float/2addr p1, p0

    mul-float/2addr v0, p1

    return v0

    .line 29
    :catchall_16
    move-exception p0

    .line 30
    const/4 p0, 0x0

    return p0
.end method

.method static dy(Ldev/flexy/controlcenter/CCView;FF)F
    .registers 6

    .line 35
    const/high16 v0, 0x42380000    # 46.0f

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v1

    mul-float/2addr v1, v0

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float v2, v0, p1

    mul-float/2addr v1, v2

    .line 37
    :try_start_c
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gridBottom()F

    move-result v2

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gridTop()F

    move-result p0

    sub-float/2addr v2, p0

    const/high16 p0, 0x3f000000    # 0.5f

    mul-float/2addr v2, p0

    add-float/2addr v2, p2

    .line 38
    sub-float/2addr v2, p2

    invoke-static {p1}, Ldev/flexy/controlcenter/OpenRise;->scale(F)F

    move-result p0
    :try_end_1e
    .catchall {:try_start_c .. :try_end_1e} :catchall_22

    sub-float/2addr v0, p0

    mul-float/2addr v2, v0

    add-float/2addr v1, v2

    return v1

    .line 39
    :catchall_22
    move-exception p0

    .line 40
    return v1
.end method

.method static scale(F)F
    .registers 3

    .line 22
    const v0, 0x3d4ccccd    # 0.05f

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float p0, v1, p0

    mul-float/2addr p0, v0

    add-float/2addr p0, v1

    return p0
.end method
