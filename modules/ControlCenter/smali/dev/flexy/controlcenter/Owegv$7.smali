.class Ldev/flexy/controlcenter/Owegv$7;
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

    .line 448
    iput-object p1, p0, Ldev/flexy/controlcenter/Owegv$7;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 451
    if-nez p2, :cond_8

    iget-object p1, p0, Ldev/flexy/controlcenter/Owegv$7;->val$a:Landroid/app/Activity;

    # invokes: Ldev/flexy/controlcenter/Owegv;->pickFile(Landroid/app/Activity;)V
    invoke-static {p1}, Ldev/flexy/controlcenter/Owegv;->access$600(Landroid/app/Activity;)V

    goto :goto_d

    .line 452
    :cond_8
    iget-object p1, p0, Ldev/flexy/controlcenter/Owegv$7;->val$a:Landroid/app/Activity;

    # invokes: Ldev/flexy/controlcenter/Owegv;->pasteLicense(Landroid/app/Activity;)V
    invoke-static {p1}, Ldev/flexy/controlcenter/Owegv;->access$700(Landroid/app/Activity;)V

    .line 453
    :goto_d
    return-void
.end method
