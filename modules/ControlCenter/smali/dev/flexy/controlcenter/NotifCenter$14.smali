.class Ldev/flexy/controlcenter/NotifCenter$14;
.super Ljava/lang/Object;
.source "NotifCenter.java"

# interfaces
.implements Landroid/view/Choreographer$FrameCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/NotifCenter;->startTrace(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/flexy/controlcenter/NotifCenter;


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/NotifCenter;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 4063
    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$14;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doFrame(J)V
    .registers 5

    .line 4067
    :try_start_0
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$14;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # invokes: Ldev/flexy/controlcenter/NotifCenter;->traceFrame(J)V
    invoke-static {v0, p1, p2}, Ldev/flexy/controlcenter/NotifCenter;->access$3400(Ldev/flexy/controlcenter/NotifCenter;J)V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_6

    .line 4070
    goto :goto_c

    .line 4068
    :catchall_6
    move-exception p1

    .line 4069
    const-string p2, "CCTRACE frame"

    invoke-static {p2, p1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 4071
    :goto_c
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    # getter for: Ldev/flexy/controlcenter/NotifCenter;->traceUntil:J
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->access$3500()J

    move-result-wide v0

    cmp-long p1, p1, v0

    if-gez p1, :cond_20

    .line 4072
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    goto :goto_25

    .line 4074
    :cond_20
    const-string p1, "end"

    invoke-static {p1}, Ldev/flexy/controlcenter/NotifCenter;->trace(Ljava/lang/String;)V

    .line 4076
    :goto_25
    return-void
.end method
