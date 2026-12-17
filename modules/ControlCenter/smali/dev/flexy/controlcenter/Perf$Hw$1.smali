.class Ldev/flexy/controlcenter/Perf$Hw$1;
.super Ljava/lang/Object;
.source "Perf.java"

# interfaces
.implements Landroid/graphics/HardwareRendererObserver$OnFrameMetricsAvailableListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/flexy/controlcenter/Perf$Hw;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 535
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFrameMetricsAvailable(I)V
    .registers 3

    .prologue
    .line 539
    :try_start_0
    # getter for: Ldev/flexy/controlcenter/Perf$Hw;->metrics:Landroid/view/FrameMetrics;
    invoke-static {}, Ldev/flexy/controlcenter/Perf$Hw;->access$200()Landroid/view/FrameMetrics;

    move-result-object v0

    .line 540
    if-eqz v0, :cond_9

    # invokes: Ldev/flexy/controlcenter/Perf;->onFrame(Landroid/view/FrameMetrics;I)V
    invoke-static {v0, p1}, Ldev/flexy/controlcenter/Perf;->access$300(Landroid/view/FrameMetrics;I)V
    :try_end_9
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_9} :catch_a

    .line 544
    :cond_9
    :goto_9
    return-void

    .line 541
    :catch_a
    move-exception v0

    goto :goto_9
.end method
