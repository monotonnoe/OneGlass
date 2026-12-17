.class Ldev/flexy/controlcenter/Privacy$3;
.super Ljava/lang/Object;
.source "Privacy.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/flexy/controlcenter/Privacy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 201
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 204
    # getter for: Ldev/flexy/controlcenter/Privacy;->viewRef:Ljava/lang/ref/WeakReference;
    invoke-static {}, Ldev/flexy/controlcenter/Privacy;->access$000()Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/CCView;

    .line 205
    if-eqz v0, :cond_1e

    invoke-virtual {v0}, Ldev/flexy/controlcenter/CCView;->isAttachedToWindow()Z

    move-result v1

    if-eqz v1, :cond_1e

    invoke-virtual {v0}, Ldev/flexy/controlcenter/CCView;->privacyShown()F

    move-result v1

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-lez v1, :cond_1e

    .line 206
    # invokes: Ldev/flexy/controlcenter/Privacy;->ask(Ldev/flexy/controlcenter/CCView;)V
    invoke-static {v0}, Ldev/flexy/controlcenter/Privacy;->access$600(Ldev/flexy/controlcenter/CCView;)V

    .line 208
    :cond_1e
    return-void
.end method
