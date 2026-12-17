.class Ldev/flexy/controlcenter/NotifCenter$5$1;
.super Ljava/lang/Object;
.source "NotifCenter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/NotifCenter$5;->onTrimMemory(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ldev/flexy/controlcenter/NotifCenter$5;


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/NotifCenter$5;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 696
    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$5$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 699
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$5$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$5;

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$5;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # getter for: Ldev/flexy/controlcenter/NotifCenter;->shown:Z
    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->access$100(Ldev/flexy/controlcenter/NotifCenter;)Z

    move-result v0

    if-eqz v0, :cond_b

    return-void

    .line 700
    :cond_b
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$5$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$5;

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$5;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # getter for: Ldev/flexy/controlcenter/NotifCenter;->icons:Ljava/util/Map;
    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->access$600(Ldev/flexy/controlcenter/NotifCenter;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 701
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$5$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$5;

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$5;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # getter for: Ldev/flexy/controlcenter/NotifCenter;->litShaders:Ljava/util/Map;
    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->access$700(Ldev/flexy/controlcenter/NotifCenter;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 702
    return-void
.end method
