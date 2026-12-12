.class Ldev/flexy/controlcenter/NotifCenter$5;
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

    .line 692
    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$5;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 2

    .line 708
    return-void
.end method

.method public onLowMemory()V
    .registers 2

    .line 712
    const/16 v0, 0x50

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/NotifCenter$5;->onTrimMemory(I)V

    .line 713
    return-void
.end method

.method public onTrimMemory(I)V
    .registers 3

    .line 695
    const/16 v0, 0xa

    if-ge p1, v0, :cond_5

    return-void

    .line 696
    :cond_5
    # getter for: Ldev/flexy/controlcenter/NotifCenter;->MAIN:Landroid/os/Handler;
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->access$500()Landroid/os/Handler;

    move-result-object p1

    new-instance v0, Ldev/flexy/controlcenter/NotifCenter$5$1;

    invoke-direct {v0, p0}, Ldev/flexy/controlcenter/NotifCenter$5$1;-><init>(Ldev/flexy/controlcenter/NotifCenter$5;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 704
    return-void
.end method
