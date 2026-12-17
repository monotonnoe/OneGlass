.class final Ldev/flexy/controlcenter/LaunchPowerOff$PowerOff;
.super Ljava/lang/Object;
.source "LaunchPowerOff.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/flexy/controlcenter/LaunchPowerOff;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PowerOff"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 177
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Ldev/flexy/controlcenter/LaunchPowerOff$1;)V
    .registers 2

    .line 177
    invoke-direct {p0}, Ldev/flexy/controlcenter/LaunchPowerOff$PowerOff;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 180
    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/LaunchActions;->power(ZLjava/lang/Runnable;)V

    .line 181
    return-void
.end method
