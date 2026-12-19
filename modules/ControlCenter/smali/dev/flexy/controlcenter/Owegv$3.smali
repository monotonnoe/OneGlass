.class Ldev/flexy/controlcenter/Owegv$3;
.super Ljava/lang/Object;
.source "Owegv.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/Owegv;->mainRow(Landroid/app/Activity;Ldev/flexy/controlcenter/Rows;Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$value:[Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/app/Activity;[Landroid/widget/TextView;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 227
    iput-object p1, p0, Ldev/flexy/controlcenter/Owegv$3;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Ldev/flexy/controlcenter/Owegv$3;->val$value:[Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 230
    iget-object v0, p0, Ldev/flexy/controlcenter/Owegv$3;->val$a:Landroid/app/Activity;

    iget-object v1, p0, Ldev/flexy/controlcenter/Owegv$3;->val$value:[Landroid/widget/TextView;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Owegv;->open(Landroid/app/Activity;Landroid/widget/TextView;)V

    .line 231
    return-void
.end method
