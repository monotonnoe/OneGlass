.class Ldev/flexy/controlcenter/NotifCenter$18;
.super Ljava/lang/Object;
.source "NotifCenter.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/NotifCenter;->bandBack(F)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/flexy/controlcenter/NotifCenter;

.field final synthetic val$end:F

.field final synthetic val$from:F


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/NotifCenter;FF)V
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

    .line 4314
    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$18;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    iput p2, p0, Ldev/flexy/controlcenter/NotifCenter$18;->val$from:F

    iput p3, p0, Ldev/flexy/controlcenter/NotifCenter$18;->val$end:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 6

    .line 4317
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$18;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter$18;->val$from:F

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter$18;->val$end:F

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter$18;->val$from:F

    sub-float/2addr v2, v3

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    mul-float/2addr v2, p1

    add-float/2addr v1, v2

    # setter for: Ldev/flexy/controlcenter/NotifCenter;->scrollY:F
    invoke-static {v0, v1}, Ldev/flexy/controlcenter/NotifCenter;->access$4302(Ldev/flexy/controlcenter/NotifCenter;F)F

    .line 4318
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$18;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    invoke-virtual {p1}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 4319
    return-void
.end method
