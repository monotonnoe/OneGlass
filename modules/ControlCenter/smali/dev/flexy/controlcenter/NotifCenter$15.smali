.class Ldev/flexy/controlcenter/NotifCenter$15;
.super Ljava/lang/Object;
.source "NotifCenter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/NotifCenter;->watchControlCenter(J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/flexy/controlcenter/NotifCenter;

.field final synthetic val$until:J


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/NotifCenter;J)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 4137
    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$15;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    iput-wide p2, p0, Ldev/flexy/controlcenter/NotifCenter$15;->val$until:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 4140
    nop

    .line 4142
    :try_start_1
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->current()Ldev/flexy/controlcenter/CCView;

    move-result-object v0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_6

    .line 4145
    goto :goto_8

    .line 4143
    :catchall_6
    move-exception v0

    .line 4144
    const/4 v0, 0x0

    .line 4146
    :goto_8
    if-eqz v0, :cond_51

    sget v1, Ldev/flexy/controlcenter/ControlCenter;->expansion:F

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-lez v1, :cond_51

    .line 4147
    nop

    .line 4149
    :try_start_12
    const-class v1, Ldev/flexy/controlcenter/CCView;

    const-string v3, "prog"

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 4150
    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 4151
    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result v2
    :try_end_22
    .catchall {:try_start_12 .. :try_end_22} :catchall_23

    .line 4154
    goto :goto_25

    .line 4152
    :catchall_23
    move-exception v0

    .line 4153
    nop

    .line 4155
    :goto_25
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Control Center on, prog="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const v1, 0x3f666666    # 0.9f

    cmpl-float v1, v2, v1

    if-lez v1, :cond_3e

    const-string v2, ": replay"

    goto :goto_40

    :cond_3e
    const-string v2, ": plays by itself"

    :goto_40
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->trace(Ljava/lang/String;)V

    .line 4156
    if-lez v1, :cond_63

    # invokes: Ldev/flexy/controlcenter/NotifCenter;->replayControlCenter()V
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->access$3600()V

    goto :goto_63

    .line 4157
    :cond_51
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Ldev/flexy/controlcenter/NotifCenter$15;->val$until:J

    cmp-long v0, v0, v2

    if-gez v0, :cond_63

    .line 4158
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$15;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    iget-wide v1, p0, Ldev/flexy/controlcenter/NotifCenter$15;->val$until:J

    # invokes: Ldev/flexy/controlcenter/NotifCenter;->watchControlCenter(J)V
    invoke-static {v0, v1, v2}, Ldev/flexy/controlcenter/NotifCenter;->access$3700(Ldev/flexy/controlcenter/NotifCenter;J)V

    goto :goto_64

    .line 4157
    :cond_63
    :goto_63
    nop

    .line 4160
    :goto_64
    return-void
.end method
