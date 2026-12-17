.class Ldev/flexy/controlcenter/BudsNoise$3;
.super Ljava/lang/Object;
.source "BudsNoise.java"

# interfaces
.implements Ldev/flexy/controlcenter/Fn$Bool;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/BudsNoise;->addButton(Ldev/flexy/controlcenter/DSSliderPanel;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public get()Z
    .registers 3

    .line 83
    invoke-static {}, Ldev/flexy/controlcenter/BudsNoise;->shown()I

    move-result v0

    .line 84
    if-eqz v0, :cond_b

    const/4 v1, -0x1

    if-eq v0, v1, :cond_b

    const/4 v0, 0x1

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    :goto_c
    return v0
.end method
