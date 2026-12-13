.class Ldev/flexy/controlcenter/NotifCenter$7;
.super Ljava/lang/Object;
.source "NotifCenter.java"

# interfaces
.implements Landroid/content/ComponentCallbacks2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/NotifCenter;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/flexy/controlcenter/NotifCenter;


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/NotifCenter;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1079
    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$7;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 2

    .line 1095
    return-void
.end method

.method public onLowMemory()V
    .registers 2

    .line 1099
    const/16 v0, 0x50

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/NotifCenter$7;->onTrimMemory(I)V

    .line 1100
    return-void
.end method

.method public onTrimMemory(I)V
    .registers 3

    .line 1082
    const/16 v0, 0xa

    if-ge p1, v0, :cond_5

    return-void

    .line 1083
    :cond_5
    # getter for: Ldev/flexy/controlcenter/NotifCenter;->MAIN:Landroid/os/Handler;
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->access$700()Landroid/os/Handler;

    move-result-object p1

    new-instance v0, Ldev/flexy/controlcenter/NotifCenter$7$1;

    invoke-direct {v0, p0}, Ldev/flexy/controlcenter/NotifCenter$7$1;-><init>(Ldev/flexy/controlcenter/NotifCenter$7;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1091
    return-void
.end method
