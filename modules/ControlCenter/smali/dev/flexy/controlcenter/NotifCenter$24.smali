.class Ldev/flexy/controlcenter/NotifCenter$24;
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

.field final synthetic val$ac:Landroid/app/Notification$Action;

.field final synthetic val$ch:Ljava/lang/CharSequence;

.field final synthetic val$d:Landroid/app/Dialog;

.field final synthetic val$input:Landroid/app/RemoteInput;

.field final synthetic val$it:Ldev/flexy/controlcenter/NotifCenter$Item;


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/NotifCenter;Ldev/flexy/controlcenter/NotifCenter$Item;Landroid/app/Notification$Action;Landroid/app/RemoteInput;Ljava/lang/CharSequence;Landroid/app/Dialog;)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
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
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 5107
    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$24;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    iput-object p2, p0, Ldev/flexy/controlcenter/NotifCenter$24;->val$it:Ldev/flexy/controlcenter/NotifCenter$Item;

    iput-object p3, p0, Ldev/flexy/controlcenter/NotifCenter$24;->val$ac:Landroid/app/Notification$Action;

    iput-object p4, p0, Ldev/flexy/controlcenter/NotifCenter$24;->val$input:Landroid/app/RemoteInput;

    iput-object p5, p0, Ldev/flexy/controlcenter/NotifCenter$24;->val$ch:Ljava/lang/CharSequence;

    iput-object p6, p0, Ldev/flexy/controlcenter/NotifCenter$24;->val$d:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 8

    .line 5110
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$24;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter$24;->val$it:Ldev/flexy/controlcenter/NotifCenter$Item;

    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter$24;->val$ac:Landroid/app/Notification$Action;

    iget-object v3, p0, Ldev/flexy/controlcenter/NotifCenter$24;->val$input:Landroid/app/RemoteInput;

    iget-object v4, p0, Ldev/flexy/controlcenter/NotifCenter$24;->val$ch:Ljava/lang/CharSequence;

    const/4 v5, 0x1

    # invokes: Ldev/flexy/controlcenter/NotifCenter;->sendReply(Ldev/flexy/controlcenter/NotifCenter$Item;Landroid/app/Notification$Action;Landroid/app/RemoteInput;Ljava/lang/CharSequence;Z)V
    invoke-static/range {v0 .. v5}, Ldev/flexy/controlcenter/NotifCenter;->access$5200(Ldev/flexy/controlcenter/NotifCenter;Ldev/flexy/controlcenter/NotifCenter$Item;Landroid/app/Notification$Action;Landroid/app/RemoteInput;Ljava/lang/CharSequence;Z)V

    .line 5111
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$24;->val$d:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 5112
    return-void
.end method
