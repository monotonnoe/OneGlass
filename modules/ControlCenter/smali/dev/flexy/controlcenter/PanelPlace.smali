.class final Ldev/flexy/controlcenter/PanelPlace;
.super Ljava/lang/Object;
.source "PanelPlace.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static top(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;FF)F
    .registers 7

    .line 18
    cmpl-float v0, p3, p2

    if-lez v0, :cond_36

    if-eqz p1, :cond_36

    :try_start_6
    invoke-virtual {p1}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_36

    .line 19
    :cond_d
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gridRestTop()F

    move-result v0

    .line 20
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gridBottom()F

    move-result v1

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gridTop()F

    move-result p0

    sub-float/2addr v1, p0

    .line 21
    const/high16 p0, 0x3f800000    # 1.0f

    cmpl-float v2, v1, p0

    if-gtz v2, :cond_21

    return p2

    .line 22
    :cond_21
    invoke-virtual {p1}, Landroid/graphics/RectF;->centerY()F

    move-result p1

    sub-float/2addr p1, v0

    div-float/2addr p1, v1

    .line 23
    invoke-static {p0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const/4 p1, 0x0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0
    :try_end_30
    .catchall {:try_start_6 .. :try_end_30} :catchall_34

    .line 24
    sub-float/2addr p3, p2

    mul-float/2addr p3, p0

    add-float/2addr p2, p3

    return p2

    .line 25
    :catchall_34
    move-exception p0

    .line 26
    return p2

    .line 18
    :cond_36
    :goto_36
    return p2
.end method
