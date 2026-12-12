.class Ldev/flexy/controlcenter/NotifCenter$26;
.super Ljava/lang/Object;
.source "NotifCenter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 5198
    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$26;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    iput-object p2, p0, Ldev/flexy/controlcenter/NotifCenter$26;->val$go:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 5201
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$26;->val$go:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 5202
    return-void
.end method
