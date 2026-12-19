.class final Ldev/flexy/controlcenter/TileAnim$Deferred;
.super Ljava/lang/Object;
.source "TileAnim.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/flexy/controlcenter/TileAnim;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Deferred"
.end annotation


# instance fields
.field final action:Ldev/flexy/controlcenter/Fn$ModuleAction;

.field final m:Ldev/flexy/controlcenter/ToggleModule;

.field final part:Ljava/lang/String;

.field final v:Ldev/flexy/controlcenter/CCView;


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/ToggleModule;Ldev/flexy/controlcenter/CCView;Ljava/lang/String;Ldev/flexy/controlcenter/Fn$ModuleAction;)V
    .registers 5

    .line 125
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 126
    iput-object p1, p0, Ldev/flexy/controlcenter/TileAnim$Deferred;->m:Ldev/flexy/controlcenter/ToggleModule;

    .line 127
    iput-object p2, p0, Ldev/flexy/controlcenter/TileAnim$Deferred;->v:Ldev/flexy/controlcenter/CCView;

    .line 128
    iput-object p3, p0, Ldev/flexy/controlcenter/TileAnim$Deferred;->part:Ljava/lang/String;

    .line 129
    iput-object p4, p0, Ldev/flexy/controlcenter/TileAnim$Deferred;->action:Ldev/flexy/controlcenter/Fn$ModuleAction;

    .line 130
    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 134
    # getter for: Ldev/flexy/controlcenter/TileAnim;->STATES:Ljava/util/WeakHashMap;
    invoke-static {}, Ldev/flexy/controlcenter/TileAnim;->access$000()Ljava/util/WeakHashMap;

    move-result-object v0

    iget-object v1, p0, Ldev/flexy/controlcenter/TileAnim$Deferred;->m:Ldev/flexy/controlcenter/ToggleModule;

    invoke-virtual {v0, v1}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/TileAnim$St;

    .line 135
    if-eqz v0, :cond_1b

    iget-object v1, v0, Ldev/flexy/controlcenter/TileAnim$St;->pending:Ldev/flexy/controlcenter/TileAnim$Deferred;

    if-ne v1, p0, :cond_1b

    .line 136
    const/4 v1, 0x0

    iput-object v1, v0, Ldev/flexy/controlcenter/TileAnim$St;->pending:Ldev/flexy/controlcenter/TileAnim$Deferred;

    .line 138
    # invokes: Ldev/flexy/controlcenter/TileAnim;->now()J
    invoke-static {}, Ldev/flexy/controlcenter/TileAnim;->access$100()J

    move-result-wide v1

    iput-wide v1, v0, Ldev/flexy/controlcenter/TileAnim$St;->wantNs:J

    .line 141
    :cond_1b
    :try_start_1b
    iget-object v0, p0, Ldev/flexy/controlcenter/TileAnim$Deferred;->action:Ldev/flexy/controlcenter/Fn$ModuleAction;

    iget-object v1, p0, Ldev/flexy/controlcenter/TileAnim$Deferred;->v:Ldev/flexy/controlcenter/CCView;

    iget-object v2, p0, Ldev/flexy/controlcenter/TileAnim$Deferred;->m:Ldev/flexy/controlcenter/ToggleModule;

    iget-object v3, p0, Ldev/flexy/controlcenter/TileAnim$Deferred;->part:Ljava/lang/String;

    invoke-interface {v0, v1, v2, v3}, Ldev/flexy/controlcenter/Fn$ModuleAction;->run(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;Ljava/lang/String;)V
    :try_end_26
    .catchall {:try_start_1b .. :try_end_26} :catchall_27

    .line 144
    goto :goto_2d

    .line 142
    :catchall_27
    move-exception v0

    .line 143
    const-string v1, "tile deferred tap"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 145
    :goto_2d
    iget-object v0, p0, Ldev/flexy/controlcenter/TileAnim$Deferred;->v:Ldev/flexy/controlcenter/CCView;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    .line 146
    return-void
.end method
