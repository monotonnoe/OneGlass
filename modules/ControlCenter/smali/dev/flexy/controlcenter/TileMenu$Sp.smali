.class final Ldev/flexy/controlcenter/TileMenu$Sp;
.super Ljava/lang/Object;
.source "TileMenu.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/flexy/controlcenter/TileMenu;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Sp"
.end annotation


# instance fields
.field target:F

.field v:F

.field vel:F


# direct methods
.method constructor <init>(F)V
    .registers 2

    .line 165
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 166
    iput p1, p0, Ldev/flexy/controlcenter/TileMenu$Sp;->v:F

    .line 167
    iput p1, p0, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 168
    return-void
.end method


# virtual methods
.method snap(F)V
    .registers 2

    .line 171
    iput p1, p0, Ldev/flexy/controlcenter/TileMenu$Sp;->v:F

    .line 172
    iput p1, p0, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 173
    const/4 p1, 0x0

    iput p1, p0, Ldev/flexy/controlcenter/TileMenu$Sp;->vel:F

    .line 174
    return-void
.end method

.method step(FFF)Z
    .registers 13

    .line 177
    iget v0, p0, Ldev/flexy/controlcenter/TileMenu$Sp;->v:F

    iget v1, p0, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    cmpl-float v0, v0, v1

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-nez v0, :cond_11

    iget v0, p0, Ldev/flexy/controlcenter/TileMenu$Sp;->vel:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_11

    .line 178
    return v2

    .line 180
    :cond_11
    const-wide v3, 0x401921fb54442d18L    # 6.283185307179586

    float-to-double v5, p2

    div-double/2addr v3, v5

    double-to-float p2, v3

    .line 181
    mul-float v0, p2, p2

    .line 182
    const/high16 v3, 0x40000000    # 2.0f

    mul-float/2addr p3, v3

    mul-float/2addr p3, p2

    .line 183
    const/high16 p2, 0x43f00000    # 480.0f

    mul-float/2addr p2, p1

    float-to-double v3, p2

    invoke-static {v3, v4}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v3

    double-to-int p2, v3

    const/4 v3, 0x1

    invoke-static {v3, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 184
    int-to-float v4, p2

    div-float/2addr p1, v4

    .line 185
    move v4, v2

    :goto_30
    if-ge v4, p2, :cond_4e

    .line 186
    iget v5, p0, Ldev/flexy/controlcenter/TileMenu$Sp;->vel:F

    neg-float v6, v0

    iget v7, p0, Ldev/flexy/controlcenter/TileMenu$Sp;->v:F

    iget v8, p0, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    sub-float/2addr v7, v8

    mul-float/2addr v6, v7

    iget v7, p0, Ldev/flexy/controlcenter/TileMenu$Sp;->vel:F

    mul-float/2addr v7, p3

    sub-float/2addr v6, v7

    mul-float/2addr v6, p1

    add-float/2addr v5, v6

    iput v5, p0, Ldev/flexy/controlcenter/TileMenu$Sp;->vel:F

    .line 187
    iget v5, p0, Ldev/flexy/controlcenter/TileMenu$Sp;->v:F

    iget v6, p0, Ldev/flexy/controlcenter/TileMenu$Sp;->vel:F

    mul-float/2addr v6, p1

    add-float/2addr v5, v6

    iput v5, p0, Ldev/flexy/controlcenter/TileMenu$Sp;->v:F

    .line 185
    add-int/lit8 v4, v4, 0x1

    goto :goto_30

    .line 189
    :cond_4e
    iget p1, p0, Ldev/flexy/controlcenter/TileMenu$Sp;->v:F

    iget p2, p0, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    sub-float/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const p2, 0x3a83126f    # 0.001f

    cmpg-float p1, p1, p2

    if-gez p1, :cond_72

    iget p1, p0, Ldev/flexy/controlcenter/TileMenu$Sp;->vel:F

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const p2, 0x3c23d70a    # 0.01f

    cmpg-float p1, p1, p2

    if-gez p1, :cond_72

    .line 190
    iget p1, p0, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    iput p1, p0, Ldev/flexy/controlcenter/TileMenu$Sp;->v:F

    .line 191
    iput v1, p0, Ldev/flexy/controlcenter/TileMenu$Sp;->vel:F

    .line 192
    return v2

    .line 194
    :cond_72
    return v3
.end method
