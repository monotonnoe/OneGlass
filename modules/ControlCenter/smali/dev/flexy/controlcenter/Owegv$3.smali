.class Ldev/flexy/controlcenter/Owegv$3;
.super Ljava/lang/Object;
.source "Owegv.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/Owegv;->report(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$c:Landroid/content/Context;

.field final synthetic val$out:Landroid/os/Bundle;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/os/Bundle;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 215
    iput-object p1, p0, Ldev/flexy/controlcenter/Owegv$3;->val$c:Landroid/content/Context;

    iput-object p2, p0, Ldev/flexy/controlcenter/Owegv$3;->val$out:Landroid/os/Bundle;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 219
    :try_start_0
    iget-object v0, p0, Ldev/flexy/controlcenter/Owegv$3;->val$c:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Ldev/flexy/controlcenter/SettingsProvider;->URI:Landroid/net/Uri;

    const-string v2, "owegv_put"

    iget-object v3, p0, Ldev/flexy/controlcenter/Owegv$3;->val$out:Landroid/os/Bundle;

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v4, v3}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    :try_end_10
    .catchall {:try_start_0 .. :try_end_10} :catchall_11

    .line 222
    goto :goto_17

    .line 220
    :catchall_11
    move-exception v0

    .line 221
    const-string v1, "owegv"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 223
    :goto_17
    return-void
.end method
