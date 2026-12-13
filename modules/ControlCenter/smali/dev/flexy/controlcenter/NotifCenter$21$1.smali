.class Ldev/flexy/controlcenter/NotifCenter$21$1;
.super Ljava/lang/Object;
.source "NotifCenter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/NotifCenter$21;->onAnimationEnd(Landroid/animation/Animator;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ldev/flexy/controlcenter/NotifCenter$21;


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/NotifCenter$21;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 4844
    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$21$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$21;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 4847
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$21$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$21;

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$21;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    const/4 v1, 0x0

    # setter for: Ldev/flexy/controlcenter/NotifCenter;->pageDrag:Z
    invoke-static {v0, v1}, Ldev/flexy/controlcenter/NotifCenter;->access$4402(Ldev/flexy/controlcenter/NotifCenter;Z)Z

    .line 4848
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$21$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$21;

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$21;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # setter for: Ldev/flexy/controlcenter/NotifCenter;->pageBusy:Z
    invoke-static {v0, v1}, Ldev/flexy/controlcenter/NotifCenter;->access$4502(Ldev/flexy/controlcenter/NotifCenter;Z)Z

    .line 4849
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$21$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$21;

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$21;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    const/4 v1, 0x0

    # invokes: Ldev/flexy/controlcenter/NotifCenter;->setPageTx(F)V
    invoke-static {v0, v1}, Ldev/flexy/controlcenter/NotifCenter;->access$4100(Ldev/flexy/controlcenter/NotifCenter;F)V

    .line 4850
    return-void
.end method
