.class Ldev/flexy/controlcenter/HeadsetBattery$1;
.super Ljava/lang/Object;
.source "HeadsetBattery.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/HeadsetBattery;->ask(Ldev/flexy/controlcenter/CCView;)V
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

    .line 56
    iput-object p1, p0, Ldev/flexy/controlcenter/HeadsetBattery$1;->val$ctx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 60
    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Ldev/flexy/controlcenter/HeadsetBattery$1;->val$ctx:Landroid/content/Context;

    # invokes: Ldev/flexy/controlcenter/HeadsetBattery;->read(Landroid/content/Context;)I
    invoke-static {v1}, Ldev/flexy/controlcenter/HeadsetBattery;->access$000(Landroid/content/Context;)I

    move-result v1

    .line 61
    # getter for: Ldev/flexy/controlcenter/HeadsetBattery;->level:I
    invoke-static {}, Ldev/flexy/controlcenter/HeadsetBattery;->access$100()I

    move-result v2

    if-eq v1, v2, :cond_2b

    .line 62
    # setter for: Ldev/flexy/controlcenter/HeadsetBattery;->level:I
    invoke-static {v1}, Ldev/flexy/controlcenter/HeadsetBattery;->access$102(I)I

    .line 63
    # getter for: Ldev/flexy/controlcenter/HeadsetBattery;->viewRef:Ljava/lang/ref/WeakReference;
    invoke-static {}, Ldev/flexy/controlcenter/HeadsetBattery;->access$200()Ljava/lang/ref/WeakReference;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/flexy/controlcenter/CCView;

    .line 64
    if-eqz v1, :cond_2b

    .line 65
    new-instance v2, Ldev/flexy/controlcenter/HeadsetBattery$1$1;

    invoke-direct {v2, p0, v1}, Ldev/flexy/controlcenter/HeadsetBattery$1$1;-><init>(Ldev/flexy/controlcenter/HeadsetBattery$1;Ldev/flexy/controlcenter/CCView;)V

    invoke-virtual {v1, v2}, Ldev/flexy/controlcenter/CCView;->post(Ljava/lang/Runnable;)Z
    :try_end_24
    .catchall {:try_start_1 .. :try_end_24} :catchall_25

    goto :goto_2b

    .line 73
    :catchall_25
    move-exception v1

    .line 74
    :try_start_26
    const-string v2, "headset query"

    invoke-static {v2, v1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_2b
    .catchall {:try_start_26 .. :try_end_2b} :catchall_30

    .line 76
    :cond_2b
    :goto_2b
    # setter for: Ldev/flexy/controlcenter/HeadsetBattery;->asking:Z
    invoke-static {v0}, Ldev/flexy/controlcenter/HeadsetBattery;->access$302(Z)Z

    .line 77
    nop

    .line 78
    return-void

    .line 76
    :catchall_30
    move-exception v1

    # setter for: Ldev/flexy/controlcenter/HeadsetBattery;->asking:Z
    invoke-static {v0}, Ldev/flexy/controlcenter/HeadsetBattery;->access$302(Z)Z

    .line 77
    throw v1
.end method
