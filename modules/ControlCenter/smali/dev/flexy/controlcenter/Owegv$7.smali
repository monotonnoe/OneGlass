.class Ldev/flexy/controlcenter/Owegv$7;
.super Ljava/lang/Object;
.source "Owegv.java"

# interfaces
.implements Landroid/content/DialogInterface$OnShowListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/Owegv;->open(Landroid/app/Activity;Landroid/widget/TextView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$code:Landroid/widget/EditText;

.field final synthetic val$d:Landroid/app/AlertDialog;

.field final synthetic val$sp:Landroid/content/SharedPreferences;


# direct methods
.method constructor <init>(Landroid/app/AlertDialog;Landroid/widget/EditText;Landroid/content/SharedPreferences;Landroid/app/Activity;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 350
    iput-object p1, p0, Ldev/flexy/controlcenter/Owegv$7;->val$d:Landroid/app/AlertDialog;

    iput-object p2, p0, Ldev/flexy/controlcenter/Owegv$7;->val$code:Landroid/widget/EditText;

    iput-object p3, p0, Ldev/flexy/controlcenter/Owegv$7;->val$sp:Landroid/content/SharedPreferences;

    iput-object p4, p0, Ldev/flexy/controlcenter/Owegv$7;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onShow(Landroid/content/DialogInterface;)V
    .registers 3

    .line 353
    iget-object p1, p0, Ldev/flexy/controlcenter/Owegv$7;->val$d:Landroid/app/AlertDialog;

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p1

    new-instance v0, Ldev/flexy/controlcenter/Owegv$7$1;

    invoke-direct {v0, p0}, Ldev/flexy/controlcenter/Owegv$7$1;-><init>(Ldev/flexy/controlcenter/Owegv$7;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 367
    iget-object p1, p0, Ldev/flexy/controlcenter/Owegv$7;->val$d:Landroid/app/AlertDialog;

    const/4 v0, -0x3

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p1

    new-instance v0, Ldev/flexy/controlcenter/Owegv$7$2;

    invoke-direct {v0, p0}, Ldev/flexy/controlcenter/Owegv$7$2;-><init>(Ldev/flexy/controlcenter/Owegv$7;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 373
    iget-object p1, p0, Ldev/flexy/controlcenter/Owegv$7;->val$d:Landroid/app/AlertDialog;

    const/4 v0, -0x2

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p1

    new-instance v0, Ldev/flexy/controlcenter/Owegv$7$3;

    invoke-direct {v0, p0}, Ldev/flexy/controlcenter/Owegv$7$3;-><init>(Ldev/flexy/controlcenter/Owegv$7;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 379
    return-void
.end method
