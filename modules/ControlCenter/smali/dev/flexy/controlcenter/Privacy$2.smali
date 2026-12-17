.class Ldev/flexy/controlcenter/Privacy$2;
.super Ljava/lang/Object;
.source "Privacy.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/Privacy;->ask(Ldev/flexy/controlcenter/CCView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 166
    iput-object p1, p0, Ldev/flexy/controlcenter/Privacy$2;->val$ctx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 170
    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Ldev/flexy/controlcenter/Privacy$2;->val$ctx:Landroid/content/Context;

    # invokes: Ldev/flexy/controlcenter/Privacy;->query(Landroid/content/Context;)Ljava/util/List;
    invoke-static {v1}, Ldev/flexy/controlcenter/Privacy;->access$100(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    .line 171
    # getter for: Ldev/flexy/controlcenter/Privacy;->uses:Ljava/util/List;
    invoke-static {}, Ldev/flexy/controlcenter/Privacy;->access$200()Ljava/util/List;

    move-result-object v2

    # invokes: Ldev/flexy/controlcenter/Privacy;->same(Ljava/util/List;Ljava/util/List;)Z
    invoke-static {v2, v1}, Ldev/flexy/controlcenter/Privacy;->access$300(Ljava/util/List;Ljava/util/List;)Z

    move-result v2

    if-nez v2, :cond_2f

    .line 172
    # setter for: Ldev/flexy/controlcenter/Privacy;->uses:Ljava/util/List;
    invoke-static {v1}, Ldev/flexy/controlcenter/Privacy;->access$202(Ljava/util/List;)Ljava/util/List;

    .line 173
    # getter for: Ldev/flexy/controlcenter/Privacy;->viewRef:Ljava/lang/ref/WeakReference;
    invoke-static {}, Ldev/flexy/controlcenter/Privacy;->access$000()Ljava/lang/ref/WeakReference;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/flexy/controlcenter/CCView;

    .line 174
    if-eqz v1, :cond_2f

    .line 176
    new-instance v2, Ldev/flexy/controlcenter/Privacy$2$1;

    invoke-direct {v2, p0, v1}, Ldev/flexy/controlcenter/Privacy$2$1;-><init>(Ldev/flexy/controlcenter/Privacy$2;Ldev/flexy/controlcenter/CCView;)V

    invoke-virtual {v1, v2}, Ldev/flexy/controlcenter/CCView;->post(Ljava/lang/Runnable;)Z
    :try_end_28
    .catchall {:try_start_1 .. :try_end_28} :catchall_29

    goto :goto_2f

    .line 184
    :catchall_29
    move-exception v1

    .line 185
    :try_start_2a
    const-string v2, "privacy query"

    invoke-static {v2, v1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_2f
    .catchall {:try_start_2a .. :try_end_2f} :catchall_34

    .line 187
    :cond_2f
    :goto_2f
    # setter for: Ldev/flexy/controlcenter/Privacy;->asking:Z
    invoke-static {v0}, Ldev/flexy/controlcenter/Privacy;->access$402(Z)Z

    .line 188
    nop

    .line 189
    return-void

    .line 187
    :catchall_34
    move-exception v1

    # setter for: Ldev/flexy/controlcenter/Privacy;->asking:Z
    invoke-static {v0}, Ldev/flexy/controlcenter/Privacy;->access$402(Z)Z

    .line 188
    throw v1
.end method
