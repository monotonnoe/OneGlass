.class Ldev/flexy/controlcenter/Owegv$5$1;
.super Ljava/lang/Object;
.source "Owegv.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/Owegv$5;->onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/flexy/controlcenter/Owegv$5;


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/Owegv$5;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 333
    iput-object p1, p0, Ldev/flexy/controlcenter/Owegv$5$1;->this$0:Ldev/flexy/controlcenter/Owegv$5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 336
    iget-object v0, p0, Ldev/flexy/controlcenter/Owegv$5$1;->this$0:Ldev/flexy/controlcenter/Owegv$5;

    iget-object v0, v0, Ldev/flexy/controlcenter/Owegv$5;->val$status:Landroid/widget/TextView;

    iget-object v1, p0, Ldev/flexy/controlcenter/Owegv$5$1;->this$0:Ldev/flexy/controlcenter/Owegv$5;

    iget-object v1, v1, Ldev/flexy/controlcenter/Owegv$5;->val$a:Landroid/app/Activity;

    # invokes: Ldev/flexy/controlcenter/Owegv;->longStatus(Landroid/content/Context;)Ljava/lang/String;
    invoke-static {v1}, Ldev/flexy/controlcenter/Owegv;->access$100(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 337
    iget-object v0, p0, Ldev/flexy/controlcenter/Owegv$5$1;->this$0:Ldev/flexy/controlcenter/Owegv$5;

    iget-object v0, v0, Ldev/flexy/controlcenter/Owegv$5;->val$rowValue:Landroid/widget/TextView;

    if-eqz v0, :cond_24

    iget-object v0, p0, Ldev/flexy/controlcenter/Owegv$5$1;->this$0:Ldev/flexy/controlcenter/Owegv$5;

    iget-object v0, v0, Ldev/flexy/controlcenter/Owegv$5;->val$rowValue:Landroid/widget/TextView;

    iget-object v1, p0, Ldev/flexy/controlcenter/Owegv$5$1;->this$0:Ldev/flexy/controlcenter/Owegv$5;

    iget-object v1, v1, Ldev/flexy/controlcenter/Owegv$5;->val$a:Landroid/app/Activity;

    # invokes: Ldev/flexy/controlcenter/Owegv;->shortStatus(Landroid/content/Context;)Ljava/lang/String;
    invoke-static {v1}, Ldev/flexy/controlcenter/Owegv;->access$200(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 338
    :cond_24
    return-void
.end method
