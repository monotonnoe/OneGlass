.class final Ldev/flexy/controlcenter/LaunchPowerOff$Sp;
.super Ljava/lang/Object;
.source "LaunchPowerOff.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/flexy/controlcenter/LaunchPowerOff;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Sp"
.end annotation


# instance fields
.field damping:F

.field response:F

.field target:F

.field v:F

.field vel:F


# direct methods
.method constructor <init>(F)V
    .registers 3

    .line 142
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 139
    const v0, 0x3e99999a    # 0.3f

    iput v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->response:F

    .line 140
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->damping:F

    .line 143
    iput p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->v:F

    .line 144
    iput p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->target:F

    .line 145
    return-void
.end method


# virtual methods
.method snap(F)V
    .registers 2

    .line 148
    iput p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->v:F

    .line 149
    iput p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->target:F

    .line 150
    const/4 p1, 0x0

    iput p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->vel:F

    .line 151
    return-void
.end method

.method step(F)Z
    .registers 13

    .line 160
    iget v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->v:F

    iget v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->target:F

    cmpl-float v0, v0, v1

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-nez v0, :cond_11

    iget v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->vel:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_11

    .line 161
    return v2

    .line 163
    :cond_11
    iget v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->response:F

    float-to-double v3, v0

    const-wide v5, 0x401921fb54442d18L    # 6.283185307179586

    div-double/2addr v5, v3

    double-to-float v0, v5

    .line 164
    mul-float v3, v0, v0

    .line 165
    const/high16 v4, 0x40000000    # 2.0f

    iget v5, p0, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->damping:F

    mul-float/2addr v5, v4

    mul-float/2addr v5, v0

    .line 166
    const/high16 v0, 0x43f00000    # 480.0f

    mul-float/2addr v0, p1

    float-to-double v6, v0

    invoke-static {v6, v7}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v6

    double-to-int v0, v6

    const/4 v4, 0x1

    invoke-static {v4, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 167
    int-to-float v6, v0

    div-float/2addr p1, v6

    .line 168
    move v6, v2

    :goto_34
    if-ge v6, v0, :cond_52

    .line 169
    iget v7, p0, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->vel:F

    neg-float v8, v3

    iget v9, p0, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->v:F

    iget v10, p0, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->target:F

    sub-float/2addr v9, v10

    mul-float/2addr v8, v9

    iget v9, p0, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->vel:F

    mul-float/2addr v9, v5

    sub-float/2addr v8, v9

    mul-float/2addr v8, p1

    add-float/2addr v7, v8

    iput v7, p0, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->vel:F

    .line 170
    iget v7, p0, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->v:F

    iget v8, p0, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->vel:F

    mul-float/2addr v8, p1

    add-float/2addr v7, v8

    iput v7, p0, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->v:F

    .line 168
    add-int/lit8 v6, v6, 0x1

    goto :goto_34

    .line 172
    :cond_52
    iget p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->v:F

    iget v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->target:F

    sub-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const v0, 0x3a03126f    # 5.0E-4f

    cmpg-float p1, p1, v0

    if-gez p1, :cond_76

    iget p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->vel:F

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const v0, 0x3ba3d70a    # 0.005f

    cmpg-float p1, p1, v0

    if-gez p1, :cond_76

    .line 173
    iget p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->target:F

    iput p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->v:F

    .line 174
    iput v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->vel:F

    .line 175
    return v2

    .line 177
    :cond_76
    return v4
.end method

.method to(FFF)V
    .registers 4

    .line 154
    iput p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->target:F

    .line 155
    iput p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->response:F

    .line 156
    iput p3, p0, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->damping:F

    .line 157
    return-void
.end method
