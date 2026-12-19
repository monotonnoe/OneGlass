.class Ldev/flexy/controlcenter/Owegv$8$1;
.super Ljava/lang/Object;
.source "Owegv.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/Owegv$8;->onShow(Landroid/content/DialogInterface;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/flexy/controlcenter/Owegv$8;


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/Owegv$8;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 424
    iput-object p1, p0, Ldev/flexy/controlcenter/Owegv$8$1;->this$0:Ldev/flexy/controlcenter/Owegv$8;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 427
    iget-object p1, p0, Ldev/flexy/controlcenter/Owegv$8$1;->this$0:Ldev/flexy/controlcenter/Owegv$8;

    iget-object p1, p1, Ldev/flexy/controlcenter/Owegv$8;->val$code:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 428
    const-string v0, "[a-f0-9]{24}(\\.[A-Za-z0-9_-]{43})?"

    invoke-virtual {p1, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_28

    .line 429
    iget-object p1, p0, Ldev/flexy/controlcenter/Owegv$8$1;->this$0:Ldev/flexy/controlcenter/Owegv$8;

    iget-object p1, p1, Ldev/flexy/controlcenter/Owegv$8;->val$code:Landroid/widget/EditText;

    const-string v0, "\u041d\u0435\u0432\u0435\u0440\u043d\u044b\u0439 \u0444\u043e\u0440\u043c\u0430\u0442 \u043a\u043e\u0434\u0430"

    const-string v1, "Wrong code format"

    # invokes: Ldev/flexy/controlcenter/Owegv;->tr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Owegv;->access$300(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setError(Ljava/lang/CharSequence;)V

    .line 430
    return-void

    .line 432
    :cond_28
    iget-object v0, p0, Ldev/flexy/controlcenter/Owegv$8$1;->this$0:Ldev/flexy/controlcenter/Owegv$8;

    iget-object v0, v0, Ldev/flexy/controlcenter/Owegv$8;->val$sp:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "owegv_code"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "owegv_request_code"

    const-string v1, ""

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 433
    const-string v0, "owegv_request"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "owegv_status"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 434
    const-string v0, "owegv_log"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 435
    iget-object p1, p0, Ldev/flexy/controlcenter/Owegv$8$1;->this$0:Ldev/flexy/controlcenter/Owegv$8;

    iget-object p1, p1, Ldev/flexy/controlcenter/Owegv$8;->val$a:Landroid/app/Activity;

    # invokes: Ldev/flexy/controlcenter/Owegv;->notifySystemUi(Landroid/content/Context;)V
    invoke-static {p1}, Ldev/flexy/controlcenter/Owegv;->access$400(Landroid/content/Context;)V

    .line 436
    return-void
.end method
