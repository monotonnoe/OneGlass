.class Ldev/flexy/controlcenter/Owegv$8$3;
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

    .line 444
    iput-object p1, p0, Ldev/flexy/controlcenter/Owegv$8$3;->this$0:Ldev/flexy/controlcenter/Owegv$8;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 447
    iget-object p1, p0, Ldev/flexy/controlcenter/Owegv$8$3;->this$0:Ldev/flexy/controlcenter/Owegv$8;

    iget-object p1, p1, Ldev/flexy/controlcenter/Owegv$8;->val$a:Landroid/app/Activity;

    # invokes: Ldev/flexy/controlcenter/Owegv;->chooseLicense(Landroid/app/Activity;)V
    invoke-static {p1}, Ldev/flexy/controlcenter/Owegv;->access$600(Landroid/app/Activity;)V

    .line 448
    return-void
.end method
