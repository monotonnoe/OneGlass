.class Ldev/flexy/controlcenter/Perf$3;
.super Ljava/lang/Object;
.source "Perf.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/flexy/controlcenter/Perf;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 605
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 609
    :try_start_0
    # getter for: Ldev/flexy/controlcenter/Perf;->endedEp:I
    invoke-static {}, Ldev/flexy/controlcenter/Perf;->access$400()I

    move-result v0

    .line 610
    # getter for: Ldev/flexy/controlcenter/Perf;->statsEp:I
    invoke-static {}, Ldev/flexy/controlcenter/Perf;->access$500()I

    move-result v1

    if-ne v1, v0, :cond_14

    .line 611
    # getter for: Ldev/flexy/controlcenter/Perf;->reported:Z
    invoke-static {}, Ldev/flexy/controlcenter/Perf;->access$600()Z

    move-result v0

    if-nez v0, :cond_13

    # invokes: Ldev/flexy/controlcenter/Perf;->report()V
    invoke-static {}, Ldev/flexy/controlcenter/Perf;->access$700()V

    .line 620
    :cond_13
    :goto_13
    return-void

    .line 612
    :cond_14
    # getter for: Ldev/flexy/controlcenter/Perf;->statsEp:I
    invoke-static {}, Ldev/flexy/controlcenter/Perf;->access$500()I

    move-result v1

    if-ge v1, v0, :cond_13

    .line 614
    # invokes: Ldev/flexy/controlcenter/Perf;->reset(I)V
    invoke-static {v0}, Ldev/flexy/controlcenter/Perf;->access$800(I)V

    .line 615
    # invokes: Ldev/flexy/controlcenter/Perf;->report()V
    invoke-static {}, Ldev/flexy/controlcenter/Perf;->access$700()V
    :try_end_20
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_20} :catch_21

    goto :goto_13

    .line 617
    :catch_21
    move-exception v0

    goto :goto_13
.end method
