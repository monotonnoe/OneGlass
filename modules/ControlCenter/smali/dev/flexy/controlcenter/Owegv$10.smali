.class Ldev/flexy/controlcenter/Owegv$10;
.super Ljava/lang/Object;
.source "Owegv.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/Owegv;->chooseLicense(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 568
    iput-object p1, p0, Ldev/flexy/controlcenter/Owegv$10;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 571
    if-nez p2, :cond_8

    iget-object p1, p0, Ldev/flexy/controlcenter/Owegv$10;->val$a:Landroid/app/Activity;

    # invokes: Ldev/flexy/controlcenter/Owegv;->pickFile(Landroid/app/Activity;)V
    invoke-static {p1}, Ldev/flexy/controlcenter/Owegv;->access$800(Landroid/app/Activity;)V

    goto :goto_d

    .line 572
    :cond_8
    iget-object p1, p0, Ldev/flexy/controlcenter/Owegv$10;->val$a:Landroid/app/Activity;

    # invokes: Ldev/flexy/controlcenter/Owegv;->pasteLicense(Landroid/app/Activity;)V
    invoke-static {p1}, Ldev/flexy/controlcenter/Owegv;->access$900(Landroid/app/Activity;)V

    .line 573
    :goto_d
    return-void
.end method
