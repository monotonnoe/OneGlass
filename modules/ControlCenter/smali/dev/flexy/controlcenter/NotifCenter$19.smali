.class Ldev/flexy/controlcenter/NotifCenter$19;
.super Ljava/lang/Object;
.source "NotifCenter.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/NotifCenter;->settle(Ljava/lang/String;FZF)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/flexy/controlcenter/NotifCenter;

.field final synthetic val$dismiss:Z

.field final synthetic val$from:F

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$to:F


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/NotifCenter;Ljava/lang/String;FFZ)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 4519
    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$19;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    iput-object p2, p0, Ldev/flexy/controlcenter/NotifCenter$19;->val$key:Ljava/lang/String;

    iput p3, p0, Ldev/flexy/controlcenter/NotifCenter$19;->val$from:F

    iput p4, p0, Ldev/flexy/controlcenter/NotifCenter$19;->val$to:F

    iput-boolean p5, p0, Ldev/flexy/controlcenter/NotifCenter$19;->val$dismiss:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 8

    .line 4522
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    .line 4523
    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter$19;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # getter for: Ldev/flexy/controlcenter/NotifCenter;->swipe:Ljava/util/Map;
    invoke-static {v1}, Ldev/flexy/controlcenter/NotifCenter;->access$4400(Ldev/flexy/controlcenter/NotifCenter;)Ljava/util/Map;

    move-result-object v1

    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter$19;->val$key:Ljava/lang/String;

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter$19;->val$from:F

    iget v4, p0, Ldev/flexy/controlcenter/NotifCenter$19;->val$to:F

    iget v5, p0, Ldev/flexy/controlcenter/NotifCenter$19;->val$from:F

    sub-float/2addr v4, v5

    mul-float/2addr v4, v0

    add-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4524
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$19;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 4525
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p1

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float p1, p1, v0

    if-ltz p1, :cond_9f

    .line 4526
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$19;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # getter for: Ldev/flexy/controlcenter/NotifCenter;->settling:Ljava/util/Map;
    invoke-static {p1}, Ldev/flexy/controlcenter/NotifCenter;->access$4500(Ldev/flexy/controlcenter/NotifCenter;)Ljava/util/Map;

    move-result-object p1

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$19;->val$key:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4527
    iget-boolean p1, p0, Ldev/flexy/controlcenter/NotifCenter$19;->val$dismiss:Z

    if-eqz p1, :cond_8f

    .line 4528
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$19;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # getter for: Ldev/flexy/controlcenter/NotifCenter;->gone:Ljava/util/Set;
    invoke-static {p1}, Ldev/flexy/controlcenter/NotifCenter;->access$4600(Ldev/flexy/controlcenter/NotifCenter;)Ljava/util/Set;

    move-result-object p1

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$19;->val$key:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 4529
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$19;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # getter for: Ldev/flexy/controlcenter/NotifCenter;->swipe:Ljava/util/Map;
    invoke-static {p1}, Ldev/flexy/controlcenter/NotifCenter;->access$4400(Ldev/flexy/controlcenter/NotifCenter;)Ljava/util/Map;

    move-result-object p1

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$19;->val$key:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4530
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$19;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    const/4 v0, 0x0

    # setter for: Ldev/flexy/controlcenter/NotifCenter;->laidOut:Z
    invoke-static {p1, v0}, Ldev/flexy/controlcenter/NotifCenter;->access$3302(Ldev/flexy/controlcenter/NotifCenter;Z)Z

    .line 4531
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$19;->val$key:Ljava/lang/String;

    # invokes: Ldev/flexy/controlcenter/NotifCenter;->cancel(Ljava/lang/String;)V
    invoke-static {p1}, Ldev/flexy/controlcenter/NotifCenter;->access$4700(Ljava/lang/String;)V

    .line 4532
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$19;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # getter for: Ldev/flexy/controlcenter/NotifCenter;->alsoGone:Ljava/util/Map;
    invoke-static {p1}, Ldev/flexy/controlcenter/NotifCenter;->access$4800(Ldev/flexy/controlcenter/NotifCenter;)Ljava/util/Map;

    move-result-object p1

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$19;->val$key:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 4533
    if-eqz p1, :cond_8e

    .line 4534
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_75
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 4535
    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter$19;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # getter for: Ldev/flexy/controlcenter/NotifCenter;->gone:Ljava/util/Set;
    invoke-static {v1}, Ldev/flexy/controlcenter/NotifCenter;->access$4600(Ldev/flexy/controlcenter/NotifCenter;)Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 4536
    # invokes: Ldev/flexy/controlcenter/NotifCenter;->cancel(Ljava/lang/String;)V
    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->access$4700(Ljava/lang/String;)V

    .line 4537
    goto :goto_75

    .line 4539
    :cond_8e
    goto :goto_9a

    .line 4540
    :cond_8f
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$19;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # getter for: Ldev/flexy/controlcenter/NotifCenter;->swipe:Ljava/util/Map;
    invoke-static {p1}, Ldev/flexy/controlcenter/NotifCenter;->access$4400(Ldev/flexy/controlcenter/NotifCenter;)Ljava/util/Map;

    move-result-object p1

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$19;->val$key:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4542
    :goto_9a
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$19;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    invoke-virtual {p1}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 4544
    :cond_9f
    return-void
.end method
