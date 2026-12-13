.class Ldev/flexy/controlcenter/MotionCues$14;
.super Ljava/lang/Object;
.source "MotionCues.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/MotionCues;->apply()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 218
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 222
    :try_start_0
    invoke-static {}, Ldev/flexy/controlcenter/MotionCues;->mode()I

    move-result v0

    .line 223
    # getter for: Ldev/flexy/controlcenter/MotionCues;->screenOn:Z
    invoke-static {}, Ldev/flexy/controlcenter/MotionCues;->access$100()Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_10

    if-eqz v0, :cond_10

    move v1, v3

    goto :goto_11

    :cond_10
    move v1, v2

    .line 224
    :goto_11
    if-eqz v1, :cond_1c

    if-eq v0, v3, :cond_1b

    # getter for: Ldev/flexy/controlcenter/MotionCues;->moving:Z
    invoke-static {}, Ldev/flexy/controlcenter/MotionCues;->access$300()Z

    move-result v0

    if-eqz v0, :cond_1c

    :cond_1b
    move v2, v3

    .line 225
    :cond_1c
    if-eqz v1, :cond_22

    .line 226
    # invokes: Ldev/flexy/controlcenter/MotionCues;->listen(Z)V
    invoke-static {v2}, Ldev/flexy/controlcenter/MotionCues;->access$400(Z)V

    goto :goto_25

    .line 228
    :cond_22
    # invokes: Ldev/flexy/controlcenter/MotionCues;->unlisten()V
    invoke-static {}, Ldev/flexy/controlcenter/MotionCues;->access$500()V

    .line 230
    :goto_25
    if-eqz v2, :cond_2b

    .line 231
    # invokes: Ldev/flexy/controlcenter/MotionCues;->showDots()V
    invoke-static {}, Ldev/flexy/controlcenter/MotionCues;->access$600()V

    goto :goto_2e

    .line 233
    :cond_2b
    # invokes: Ldev/flexy/controlcenter/MotionCues;->hideDots()V
    invoke-static {}, Ldev/flexy/controlcenter/MotionCues;->access$700()V
    :try_end_2e
    .catchall {:try_start_0 .. :try_end_2e} :catchall_2f

    .line 237
    :goto_2e
    goto :goto_35

    .line 235
    :catchall_2f
    move-exception v0

    .line 236
    const-string v1, "motion cues: apply"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 238
    :goto_35
    return-void
.end method
