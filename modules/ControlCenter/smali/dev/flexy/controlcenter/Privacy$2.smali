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

    .line 171
    iput-object p1, p0, Ldev/flexy/controlcenter/Privacy$2;->val$ctx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 175
    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Ldev/flexy/controlcenter/Privacy$2;->val$ctx:Landroid/content/Context;

    # invokes: Ldev/flexy/controlcenter/Privacy;->query(Landroid/content/Context;)Ljava/util/List;
    invoke-static {v1}, Ldev/flexy/controlcenter/Privacy;->access$100(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    .line 176
    # getter for: Ldev/flexy/controlcenter/Privacy;->uses:Ljava/util/List;
    invoke-static {}, Ldev/flexy/controlcenter/Privacy;->access$200()Ljava/util/List;

    move-result-object v2

    # invokes: Ldev/flexy/controlcenter/Privacy;->same(Ljava/util/List;Ljava/util/List;)Z
    invoke-static {v2, v1}, Ldev/flexy/controlcenter/Privacy;->access$300(Ljava/util/List;Ljava/util/List;)Z

    move-result v2

    if-nez v2, :cond_28

    .line 177
    # setter for: Ldev/flexy/controlcenter/Privacy;->uses:Ljava/util/List;
    invoke-static {v1}, Ldev/flexy/controlcenter/Privacy;->access$202(Ljava/util/List;)Ljava/util/List;

    .line 178
    # getter for: Ldev/flexy/controlcenter/Privacy;->viewRef:Ljava/lang/ref/WeakReference;
    invoke-static {}, Ldev/flexy/controlcenter/Privacy;->access$000()Ljava/lang/ref/WeakReference;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/flexy/controlcenter/CCView;

    .line 179
    if-eqz v1, :cond_28

    .line 181
    new-instance v2, Ldev/flexy/controlcenter/Privacy$2$1;

    invoke-direct {v2, p0, v1}, Ldev/flexy/controlcenter/Privacy$2$1;-><init>(Ldev/flexy/controlcenter/Privacy$2;Ldev/flexy/controlcenter/CCView;)V

    invoke-virtual {v1, v2}, Ldev/flexy/controlcenter/CCView;->post(Ljava/lang/Runnable;)Z
    :try_end_28
    .catchall {:try_start_1 .. :try_end_28} :catchall_38

    .line 192
    :cond_28
    # setter for: Ldev/flexy/controlcenter/Privacy;->asking:Z
    invoke-static {v0}, Ldev/flexy/controlcenter/Privacy;->access$402(Z)Z

    .line 193
    # getter for: Ldev/flexy/controlcenter/Privacy;->viewRef:Ljava/lang/ref/WeakReference;
    invoke-static {}, Ldev/flexy/controlcenter/Privacy;->access$000()Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/CCView;

    .line 194
    if-eqz v0, :cond_54

    .line 196
    goto :goto_4d

    .line 189
    :catchall_38
    move-exception v1

    .line 190
    :try_start_39
    const-string v2, "privacy query"

    invoke-static {v2, v1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_3e
    .catchall {:try_start_39 .. :try_end_3e} :catchall_56

    .line 192
    # setter for: Ldev/flexy/controlcenter/Privacy;->asking:Z
    invoke-static {v0}, Ldev/flexy/controlcenter/Privacy;->access$402(Z)Z

    .line 193
    # getter for: Ldev/flexy/controlcenter/Privacy;->viewRef:Ljava/lang/ref/WeakReference;
    invoke-static {}, Ldev/flexy/controlcenter/Privacy;->access$000()Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/CCView;

    .line 194
    if-eqz v0, :cond_54

    .line 196
    :goto_4d
    # getter for: Ldev/flexy/controlcenter/Privacy;->POLL_LATER:Ljava/lang/Runnable;
    invoke-static {}, Ldev/flexy/controlcenter/Privacy;->access$500()Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/CCView;->post(Ljava/lang/Runnable;)Z

    .line 198
    :cond_54
    nop

    .line 199
    return-void

    .line 192
    :catchall_56
    move-exception v1

    # setter for: Ldev/flexy/controlcenter/Privacy;->asking:Z
    invoke-static {v0}, Ldev/flexy/controlcenter/Privacy;->access$402(Z)Z

    .line 193
    # getter for: Ldev/flexy/controlcenter/Privacy;->viewRef:Ljava/lang/ref/WeakReference;
    invoke-static {}, Ldev/flexy/controlcenter/Privacy;->access$000()Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/CCView;

    .line 194
    if-eqz v0, :cond_6d

    .line 196
    # getter for: Ldev/flexy/controlcenter/Privacy;->POLL_LATER:Ljava/lang/Runnable;
    invoke-static {}, Ldev/flexy/controlcenter/Privacy;->access$500()Ljava/lang/Runnable;

    move-result-object v2

    invoke-virtual {v0, v2}, Ldev/flexy/controlcenter/CCView;->post(Ljava/lang/Runnable;)Z

    .line 198
    :cond_6d
    throw v1
.end method
