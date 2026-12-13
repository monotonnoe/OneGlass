.class Ldev/flexy/controlcenter/NotifCenter$4;
.super Ljava/lang/Object;
.source "NotifCenter.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/NotifCenter;->stepOpen()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/flexy/controlcenter/NotifCenter;

.field final synthetic val$from:F


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/NotifCenter;F)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 705
    iput p2, p0, Ldev/flexy/controlcenter/NotifCenter$4;->val$from:F

    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$4;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 5

    .line 708
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$4;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter$4;->val$from:F

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float/2addr v2, p1

    mul-float/2addr v1, v2

    # setter for: Ldev/flexy/controlcenter/NotifCenter;->openL:F
    invoke-static {v0, v1}, Ldev/flexy/controlcenter/NotifCenter;->access$502(Ldev/flexy/controlcenter/NotifCenter;F)F

    .line 709
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$4;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    invoke-virtual {p1}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 710
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$4;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    invoke-static {p1}, Ldev/flexy/controlcenter/HiFps;->on(Landroid/view/View;)V

    .line 711
    return-void
.end method
