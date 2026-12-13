.class final Ldev/flexy/controlcenter/PanelPlace;
.super Ljava/lang/Object;
.source "PanelPlace.java"


# static fields
.field static final REACH:F = 0.12f


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static f(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;)F
    .registers 6

    .line 24
    const/high16 v0, -0x40800000    # -1.0f

    if-eqz p1, :cond_2f

    invoke-virtual {p1}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_b

    goto :goto_2f

    .line 25
    :cond_b
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gridRestTop()F

    move-result v1

    .line 26
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gridBottom()F

    move-result v2

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gridTop()F

    move-result p0

    sub-float/2addr v2, p0

    .line 27
    const/high16 p0, 0x3f800000    # 1.0f

    cmpl-float v3, v2, p0

    if-gtz v3, :cond_1f

    return v0

    .line 28
    :cond_1f
    invoke-virtual {p1}, Landroid/graphics/RectF;->centerY()F

    move-result p1

    sub-float/2addr p1, v1

    div-float/2addr p1, v2

    .line 29
    const/4 v0, 0x0

    invoke-static {p0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0

    .line 24
    :cond_2f
    :goto_2f
    return v0
.end method

.method static shiftPt(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;FF)F
    .registers 9

    .line 46
    :try_start_0
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/PanelPlace;->f(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;)F

    move-result p1

    .line 47
    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    if-gez v0, :cond_a

    return p2

    .line 48
    :cond_a
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v0

    .line 49
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->screenHeight()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v0

    .line 50
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->statusInset()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v0

    const/high16 v3, 0x41800000    # 16.0f

    add-float/2addr v2, v3

    .line 51
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->screenHeight()I

    move-result v4

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->navBottom()I

    move-result p0

    sub-int/2addr v4, p0

    int-to-float p0, v4

    div-float/2addr p0, v0

    sub-float/2addr p0, v3

    sub-float/2addr p0, p3

    .line 52
    const/high16 p3, 0x3f000000    # 0.5f

    sub-float/2addr p1, p3

    const/high16 p3, 0x40000000    # 2.0f

    mul-float/2addr p1, p3

    const p3, 0x3df5c28f    # 0.12f

    mul-float/2addr p1, p3

    mul-float/2addr p1, v1

    add-float/2addr p1, p2

    .line 53
    invoke-static {p0, p2}, Ljava/lang/Math;->max(FF)F

    move-result p0

    invoke-static {p1, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    .line 54
    invoke-static {v2, p2}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {p0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p0
    :try_end_46
    .catchall {:try_start_0 .. :try_end_46} :catchall_47

    .line 55
    return p0

    .line 56
    :catchall_47
    move-exception p0

    .line 57
    return p2
.end method

.method static shiftPx(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;FF)F
    .registers 7

    .line 64
    :try_start_0
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v0

    .line 65
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v1

    .line 66
    sub-float v2, p2, v1

    div-float/2addr v2, v0

    div-float/2addr p3, v0

    invoke-static {p0, p1, v2, p3}, Ldev/flexy/controlcenter/PanelPlace;->shiftPt(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;FF)F

    move-result p0
    :try_end_11
    .catchall {:try_start_0 .. :try_end_11} :catchall_14

    mul-float/2addr v0, p0

    add-float/2addr v1, v0

    return v1

    .line 67
    :catchall_14
    move-exception p0

    .line 68
    return p2
.end method

.method static shiftRect(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;Landroid/graphics/RectF;)V
    .registers 5

    .line 73
    if-eqz p2, :cond_1b

    invoke-virtual {p2}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_1b

    .line 74
    :cond_9
    iget v0, p2, Landroid/graphics/RectF;->top:F

    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result v1

    invoke-static {p0, p1, v0, v1}, Ldev/flexy/controlcenter/PanelPlace;->shiftPx(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;FF)F

    move-result p0

    iget p1, p2, Landroid/graphics/RectF;->top:F

    sub-float/2addr p0, p1

    const/4 p1, 0x0

    invoke-virtual {p2, p1, p0}, Landroid/graphics/RectF;->offset(FF)V

    .line 75
    return-void

    .line 73
    :cond_1b
    :goto_1b
    return-void
.end method

.method static top(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;FF)F
    .registers 5

    .line 34
    cmpl-float v0, p3, p2

    if-gtz v0, :cond_5

    return p2

    .line 35
    :cond_5
    :try_start_5
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/PanelPlace;->f(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;)F

    move-result p0
    :try_end_9
    .catchall {:try_start_5 .. :try_end_9} :catchall_13

    .line 36
    const/4 p1, 0x0

    cmpg-float p1, p0, p1

    if-gez p1, :cond_f

    return p2

    .line 37
    :cond_f
    sub-float/2addr p3, p2

    mul-float/2addr p3, p0

    add-float/2addr p2, p3

    return p2

    .line 38
    :catchall_13
    move-exception p0

    .line 39
    return p2
.end method
