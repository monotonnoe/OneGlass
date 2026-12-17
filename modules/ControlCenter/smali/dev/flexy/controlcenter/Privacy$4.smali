.class Ldev/flexy/controlcenter/Privacy$4;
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

    .line 217
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 220
    # getter for: Ldev/flexy/controlcenter/Privacy;->viewRef:Ljava/lang/ref/WeakReference;
    invoke-static {}, Ldev/flexy/controlcenter/Privacy;->access$000()Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/CCView;

    .line 221
    if-eqz v0, :cond_1c

    .line 222
    # getter for: Ldev/flexy/controlcenter/Privacy;->POLL:Ljava/lang/Runnable;
    invoke-static {}, Ldev/flexy/controlcenter/Privacy;->access$700()Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/CCView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 223
    # getter for: Ldev/flexy/controlcenter/Privacy;->POLL:Ljava/lang/Runnable;
    invoke-static {}, Ldev/flexy/controlcenter/Privacy;->access$700()Ljava/lang/Runnable;

    move-result-object v1

    const-wide/16 v2, 0x41a

    invoke-virtual {v0, v1, v2, v3}, Ldev/flexy/controlcenter/CCView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 225
    :cond_1c
    return-void
.end method
