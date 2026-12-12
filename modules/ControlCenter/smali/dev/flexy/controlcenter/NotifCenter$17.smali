.class Ldev/flexy/controlcenter/NotifCenter$17;
.super Landroid/animation/AnimatorListenerAdapter;
.source "NotifCenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/NotifCenter;->endPage(Landroid/view/MotionEvent;FZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private ended:Z

.field final synthetic this$0:Ldev/flexy/controlcenter/NotifCenter;

.field final synthetic val$jump:Z

.field final synthetic val$jumped:[Z


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/NotifCenter;Z[Z)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 4213
    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$17;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    iput-boolean p2, p0, Ldev/flexy/controlcenter/NotifCenter$17;->val$jump:Z

    iput-object p3, p0, Ldev/flexy/controlcenter/NotifCenter$17;->val$jumped:[Z

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .registers 5

    .line 4218
    iget-boolean p1, p0, Ldev/flexy/controlcenter/NotifCenter$17;->ended:Z

    if-eqz p1, :cond_5

    return-void

    .line 4219
    :cond_5
    const/4 p1, 0x1

    iput-boolean p1, p0, Ldev/flexy/controlcenter/NotifCenter$17;->ended:Z

    .line 4220
    iget-boolean v0, p0, Ldev/flexy/controlcenter/NotifCenter$17;->val$jump:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_29

    .line 4221
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$17;->val$jumped:[Z

    aget-boolean v0, v0, v1

    if-nez v0, :cond_1c

    .line 4222
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$17;->val$jumped:[Z

    aput-boolean p1, v0, v1

    .line 4223
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$17;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # invokes: Ldev/flexy/controlcenter/NotifCenter;->switchToControlCenter()V
    invoke-static {p1}, Ldev/flexy/controlcenter/NotifCenter;->access$4000(Ldev/flexy/controlcenter/NotifCenter;)V

    .line 4225
    :cond_1c
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$17;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    new-instance v0, Ldev/flexy/controlcenter/NotifCenter$17$1;

    invoke-direct {v0, p0}, Ldev/flexy/controlcenter/NotifCenter$17$1;-><init>(Ldev/flexy/controlcenter/NotifCenter$17;)V

    const-wide/16 v1, 0x1c2

    invoke-virtual {p1, v0, v1, v2}, Ldev/flexy/controlcenter/NotifCenter;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_39

    .line 4234
    :cond_29
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$17;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # setter for: Ldev/flexy/controlcenter/NotifCenter;->pageDrag:Z
    invoke-static {p1, v1}, Ldev/flexy/controlcenter/NotifCenter;->access$4102(Ldev/flexy/controlcenter/NotifCenter;Z)Z

    .line 4235
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$17;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # setter for: Ldev/flexy/controlcenter/NotifCenter;->pageBusy:Z
    invoke-static {p1, v1}, Ldev/flexy/controlcenter/NotifCenter;->access$4202(Ldev/flexy/controlcenter/NotifCenter;Z)Z

    .line 4236
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$17;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    const/4 v0, 0x0

    # invokes: Ldev/flexy/controlcenter/NotifCenter;->setPageTx(F)V
    invoke-static {p1, v0}, Ldev/flexy/controlcenter/NotifCenter;->access$3800(Ldev/flexy/controlcenter/NotifCenter;F)V

    .line 4238
    :goto_39
    return-void
.end method
