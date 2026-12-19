.class Ldev/flexy/controlcenter/Owegv$5;
.super Ljava/lang/Object;
.source "Owegv.java"

# interfaces
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;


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

.field final synthetic val$rowValue:Landroid/widget/TextView;

.field final synthetic val$status:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/widget/TextView;Landroid/app/Activity;Landroid/widget/TextView;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 330
    iput-object p1, p0, Ldev/flexy/controlcenter/Owegv$5;->val$status:Landroid/widget/TextView;

    iput-object p2, p0, Ldev/flexy/controlcenter/Owegv$5;->val$a:Landroid/app/Activity;

    iput-object p3, p0, Ldev/flexy/controlcenter/Owegv$5;->val$rowValue:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .registers 3

    .line 333
    if-eqz p2, :cond_16

    const-string p1, "owegv_"

    invoke-virtual {p2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_b

    goto :goto_16

    .line 334
    :cond_b
    iget-object p1, p0, Ldev/flexy/controlcenter/Owegv$5;->val$status:Landroid/widget/TextView;

    new-instance p2, Ldev/flexy/controlcenter/Owegv$5$1;

    invoke-direct {p2, p0}, Ldev/flexy/controlcenter/Owegv$5$1;-><init>(Ldev/flexy/controlcenter/Owegv$5;)V

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->post(Ljava/lang/Runnable;)Z

    .line 341
    return-void

    .line 333
    :cond_16
    :goto_16
    return-void
.end method
