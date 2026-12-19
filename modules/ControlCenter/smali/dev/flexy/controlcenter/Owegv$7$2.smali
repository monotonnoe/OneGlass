.class Ldev/flexy/controlcenter/Owegv$7$2;
.super Ljava/lang/Object;
.source "Owegv.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/Owegv$7;->onShow(Landroid/content/DialogInterface;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/flexy/controlcenter/Owegv$7;


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/Owegv$7;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 367
    iput-object p1, p0, Ldev/flexy/controlcenter/Owegv$7$2;->this$0:Ldev/flexy/controlcenter/Owegv$7;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 370
    iget-object p1, p0, Ldev/flexy/controlcenter/Owegv$7$2;->this$0:Ldev/flexy/controlcenter/Owegv$7;

    iget-object p1, p1, Ldev/flexy/controlcenter/Owegv$7;->val$a:Landroid/app/Activity;

    # invokes: Ldev/flexy/controlcenter/Owegv;->send(Landroid/app/Activity;)V
    invoke-static {p1}, Ldev/flexy/controlcenter/Owegv;->access$500(Landroid/app/Activity;)V

    .line 371
    return-void
.end method
