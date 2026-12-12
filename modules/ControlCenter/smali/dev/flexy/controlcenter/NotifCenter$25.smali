.class Ldev/flexy/controlcenter/NotifCenter$25;
.super Ljava/lang/Object;
.source "NotifCenter.java"

# interfaces
.implements Ljava/lang/Runnable;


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

.field final synthetic val$d:Landroid/app/Dialog;

.field final synthetic val$field:Landroid/widget/EditText;

.field final synthetic val$input:Landroid/app/RemoteInput;

.field final synthetic val$it:Ldev/flexy/controlcenter/NotifCenter$Item;


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/NotifCenter;Landroid/widget/EditText;Ldev/flexy/controlcenter/NotifCenter$Item;Landroid/app/Notification$Action;Landroid/app/RemoteInput;Landroid/app/Dialog;)V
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

    .line 5189
    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$25;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    iput-object p2, p0, Ldev/flexy/controlcenter/NotifCenter$25;->val$field:Landroid/widget/EditText;

    iput-object p3, p0, Ldev/flexy/controlcenter/NotifCenter$25;->val$it:Ldev/flexy/controlcenter/NotifCenter$Item;

    iput-object p4, p0, Ldev/flexy/controlcenter/NotifCenter$25;->val$ac:Landroid/app/Notification$Action;

    iput-object p5, p0, Ldev/flexy/controlcenter/NotifCenter$25;->val$input:Landroid/app/RemoteInput;

    iput-object p6, p0, Ldev/flexy/controlcenter/NotifCenter$25;->val$d:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    .line 5192
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$25;->val$field:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    .line 5193
    if-eqz v0, :cond_31

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_17

    goto :goto_31

    .line 5194
    :cond_17
    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter$25;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    iget-object v3, p0, Ldev/flexy/controlcenter/NotifCenter$25;->val$it:Ldev/flexy/controlcenter/NotifCenter$Item;

    iget-object v4, p0, Ldev/flexy/controlcenter/NotifCenter$25;->val$ac:Landroid/app/Notification$Action;

    iget-object v5, p0, Ldev/flexy/controlcenter/NotifCenter$25;->val$input:Landroid/app/RemoteInput;

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    # invokes: Ldev/flexy/controlcenter/NotifCenter;->sendReply(Ldev/flexy/controlcenter/NotifCenter$Item;Landroid/app/Notification$Action;Landroid/app/RemoteInput;Ljava/lang/CharSequence;Z)V
    invoke-static/range {v2 .. v7}, Ldev/flexy/controlcenter/NotifCenter;->access$5200(Ldev/flexy/controlcenter/NotifCenter;Ldev/flexy/controlcenter/NotifCenter$Item;Landroid/app/Notification$Action;Landroid/app/RemoteInput;Ljava/lang/CharSequence;Z)V

    .line 5195
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$25;->val$d:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 5196
    return-void

    .line 5193
    :cond_31
    :goto_31
    return-void
.end method
