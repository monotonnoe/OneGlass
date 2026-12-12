.class Ldev/flexy/controlcenter/NotifCenter$13;
.super Ljava/lang/Object;
.source "NotifCenter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/NotifCenter;->onTouchEvent(Landroid/view/MotionEvent;)Z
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

    .line 3791
    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$13;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 3794
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$13;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # getter for: Ldev/flexy/controlcenter/NotifCenter;->mode:I
    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->access$2900(Ldev/flexy/controlcenter/NotifCenter;)I

    move-result v0

    if-nez v0, :cond_52

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$13;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # getter for: Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;
    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->access$3000(Ldev/flexy/controlcenter/NotifCenter;)Ldev/flexy/controlcenter/NotifCenter$Row;

    move-result-object v0

    if-eqz v0, :cond_52

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$13;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # getter for: Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;
    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->access$3000(Ldev/flexy/controlcenter/NotifCenter;)Ldev/flexy/controlcenter/NotifCenter$Row;

    move-result-object v0

    iget v0, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->type:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1c

    goto :goto_52

    .line 3795
    :cond_1c
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$13;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # getter for: Ldev/flexy/controlcenter/NotifCenter;->downRow:Ldev/flexy/controlcenter/NotifCenter$Row;
    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->access$3000(Ldev/flexy/controlcenter/NotifCenter;)Ldev/flexy/controlcenter/NotifCenter$Row;

    move-result-object v0

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$Row;->item:Ldev/flexy/controlcenter/NotifCenter$Item;

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$Item;->key:Ljava/lang/String;

    .line 3796
    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter$13;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # getter for: Ldev/flexy/controlcenter/NotifCenter;->expanded:Ljava/util/Set;
    invoke-static {v1}, Ldev/flexy/controlcenter/NotifCenter;->access$3100(Ldev/flexy/controlcenter/NotifCenter;)Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3b

    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter$13;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # getter for: Ldev/flexy/controlcenter/NotifCenter;->expanded:Ljava/util/Set;
    invoke-static {v1}, Ldev/flexy/controlcenter/NotifCenter;->access$3100(Ldev/flexy/controlcenter/NotifCenter;)Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 3797
    :cond_3b
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$13;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    const/4 v1, 0x1

    # setter for: Ldev/flexy/controlcenter/NotifCenter;->longFired:Z
    invoke-static {v0, v1}, Ldev/flexy/controlcenter/NotifCenter;->access$3202(Ldev/flexy/controlcenter/NotifCenter;Z)Z

    .line 3798
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$13;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    const/4 v1, 0x0

    # setter for: Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z
    invoke-static {v0, v1}, Ldev/flexy/controlcenter/NotifCenter;->access$3302(Ldev/flexy/controlcenter/NotifCenter;Z)Z

    .line 3799
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$13;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/NotifCenter;->performHapticFeedback(I)Z

    .line 3800
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$13;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 3801
    return-void

    .line 3794
    :cond_52
    :goto_52
    return-void
.end method
