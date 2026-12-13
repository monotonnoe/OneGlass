.class Ldev/flexy/controlcenter/NotifCenter$24;
.super Ljava/lang/Object;
.source "NotifCenter.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/NotifCenter;->slideTab(IF)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/flexy/controlcenter/NotifCenter;

.field final synthetic val$from:F

.field final synthetic val$to:F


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

    .line 5481
    iput p2, p0, Ldev/flexy/controlcenter/NotifCenter$24;->val$from:F

    iput p3, p0, Ldev/flexy/controlcenter/NotifCenter$24;->val$to:F

    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$24;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 6

    .line 5484
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$24;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    iget v1, p0, Ldev/flexy/controlcenter/NotifCenter$24;->val$from:F

    iget v2, p0, Ldev/flexy/controlcenter/NotifCenter$24;->val$to:F

    iget v3, p0, Ldev/flexy/controlcenter/NotifCenter$24;->val$from:F

    sub-float/2addr v2, v3

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    mul-float/2addr v2, p1

    add-float/2addr v1, v2

    # setter for: Ldev/flexy/controlcenter/NotifCenter;->tabPos:F
    invoke-static {v0, v1}, Ldev/flexy/controlcenter/NotifCenter;->access$5202(Ldev/flexy/controlcenter/NotifCenter;F)F

    .line 5485
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$24;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    invoke-virtual {p1}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 5486
    return-void
.end method
