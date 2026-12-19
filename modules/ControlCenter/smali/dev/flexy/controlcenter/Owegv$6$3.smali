.class Ldev/flexy/controlcenter/Owegv$6$3;
.super Ljava/lang/Object;
.source "Owegv.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/Owegv$6;->onShow(Landroid/content/DialogInterface;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/flexy/controlcenter/Owegv$6;


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/Owegv$6;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 356
    iput-object p1, p0, Ldev/flexy/controlcenter/Owegv$6$3;->this$0:Ldev/flexy/controlcenter/Owegv$6;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 359
    iget-object p1, p0, Ldev/flexy/controlcenter/Owegv$6$3;->this$0:Ldev/flexy/controlcenter/Owegv$6;

    iget-object p1, p1, Ldev/flexy/controlcenter/Owegv$6;->val$a:Landroid/app/Activity;

    # invokes: Ldev/flexy/controlcenter/Owegv;->chooseLicense(Landroid/app/Activity;)V
    invoke-static {p1}, Ldev/flexy/controlcenter/Owegv;->access$500(Landroid/app/Activity;)V

    .line 360
    return-void
.end method
