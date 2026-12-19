.class Ldev/flexy/controlcenter/Owegv$9;
.super Ljava/lang/Object;
.source "Owegv.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/Owegv;->chooseStyle(Landroid/app/Activity;Landroid/widget/TextView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$line:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/widget/TextView;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 475
    iput-object p1, p0, Ldev/flexy/controlcenter/Owegv$9;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Ldev/flexy/controlcenter/Owegv$9;->val$line:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 6

    .line 478
    iget-object v0, p0, Ldev/flexy/controlcenter/Owegv$9;->val$a:Landroid/app/Activity;

    const-string v1, "controlcenter"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "owegv_preset"

    invoke-interface {v0, v1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 479
    iget-object p2, p0, Ldev/flexy/controlcenter/Owegv$9;->val$line:Landroid/widget/TextView;

    iget-object v0, p0, Ldev/flexy/controlcenter/Owegv$9;->val$a:Landroid/app/Activity;

    # invokes: Ldev/flexy/controlcenter/Owegv;->styleLine(Landroid/content/Context;)Ljava/lang/String;
    invoke-static {v0}, Ldev/flexy/controlcenter/Owegv;->access$700(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 480
    iget-object p2, p0, Ldev/flexy/controlcenter/Owegv$9;->val$a:Landroid/app/Activity;

    # invokes: Ldev/flexy/controlcenter/Owegv;->notifySystemUi(Landroid/content/Context;)V
    invoke-static {p2}, Ldev/flexy/controlcenter/Owegv;->access$400(Landroid/content/Context;)V

    .line 481
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 482
    return-void
.end method
