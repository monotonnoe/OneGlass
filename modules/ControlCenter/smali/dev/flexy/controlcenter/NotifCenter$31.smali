.class Ldev/flexy/controlcenter/NotifCenter$31;
.super Ljava/lang/Object;
.source "NotifCenter.java"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/NotifCenter;->reply(Ldev/flexy/controlcenter/NotifCenter$Item;Landroid/app/Notification$Action;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/flexy/controlcenter/NotifCenter;

.field final synthetic val$go:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/NotifCenter;Ljava/lang/Runnable;)V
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

    .line 5929
    iput-object p2, p0, Ldev/flexy/controlcenter/NotifCenter$31;->val$go:Ljava/lang/Runnable;

    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$31;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .registers 4

    .line 5933
    const/4 p1, 0x4

    if-ne p2, p1, :cond_a

    .line 5934
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$31;->val$go:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 5935
    const/4 p1, 0x1

    return p1

    .line 5937
    :cond_a
    const/4 p1, 0x0

    return p1
.end method
