.class Ldev/flexy/controlcenter/NotifCenter$16;
.super Ljava/lang/Object;
.source "NotifCenter.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/NotifCenter;->endPage(Landroid/view/MotionEvent;FZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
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

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 4204
    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$16;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    iput-boolean p2, p0, Ldev/flexy/controlcenter/NotifCenter$16;->val$jump:Z

    iput-object p3, p0, Ldev/flexy/controlcenter/NotifCenter$16;->val$jumped:[Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 5

    .line 4207
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$16;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    # invokes: Ldev/flexy/controlcenter/NotifCenter;->setPageTx(F)V
    invoke-static {v0, p1}, Ldev/flexy/controlcenter/NotifCenter;->access$3800(Ldev/flexy/controlcenter/NotifCenter;F)V

    .line 4209
    iget-boolean p1, p0, Ldev/flexy/controlcenter/NotifCenter$16;->val$jump:Z

    if-eqz p1, :cond_3d

    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$16;->val$jumped:[Z

    const/4 v0, 0x0

    aget-boolean p1, p1, v0

    if-nez p1, :cond_3d

    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$16;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # getter for: Ldev/flexy/controlcenter/NotifCenter;->pageTx:F
    invoke-static {p1}, Ldev/flexy/controlcenter/NotifCenter;->access$3900(Ldev/flexy/controlcenter/NotifCenter;)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter$16;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    invoke-virtual {v1}, Ldev/flexy/controlcenter/NotifCenter;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const v2, 0x3f666666    # 0.9f

    mul-float/2addr v1, v2

    cmpl-float p1, p1, v1

    if-ltz p1, :cond_3d

    .line 4210
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$16;->val$jumped:[Z

    const/4 v1, 0x1

    aput-boolean v1, p1, v0

    .line 4211
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$16;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # invokes: Ldev/flexy/controlcenter/NotifCenter;->switchToControlCenter()V
    invoke-static {p1}, Ldev/flexy/controlcenter/NotifCenter;->access$4000(Ldev/flexy/controlcenter/NotifCenter;)V

    .line 4213
    :cond_3d
    return-void
.end method
