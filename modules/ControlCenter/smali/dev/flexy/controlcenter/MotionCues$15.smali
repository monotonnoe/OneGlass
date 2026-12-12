.class Ldev/flexy/controlcenter/MotionCues$15;
.super Ljava/lang/Object;
.source "MotionCues.java"

# interfaces
.implements Landroid/hardware/SensorEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/flexy/controlcenter/MotionCues;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 235
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .registers 3

    .line 247
    return-void
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .registers 7

    .line 239
    :try_start_0
    iget-object v0, p1, Landroid/hardware/SensorEvent;->values:[F

    const/4 v1, 0x0

    aget v0, v0, v1

    iget-object v1, p1, Landroid/hardware/SensorEvent;->values:[F

    const/4 v2, 0x1

    aget v1, v1, v2

    iget-object v2, p1, Landroid/hardware/SensorEvent;->values:[F

    const/4 v3, 0x2

    aget v2, v2, v3

    iget-wide v3, p1, Landroid/hardware/SensorEvent;->timestamp:J

    # invokes: Ldev/flexy/controlcenter/MotionCues;->onAccel(FFFJ)V
    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/MotionCues;->access$800(FFFJ)V
    :try_end_14
    .catchall {:try_start_0 .. :try_end_14} :catchall_15

    .line 242
    goto :goto_1b

    .line 240
    :catchall_15
    move-exception p1

    .line 241
    const-string v0, "motion cues: sensor"

    invoke-static {v0, p1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 243
    :goto_1b
    return-void
.end method
