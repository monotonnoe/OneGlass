.class Ldev/flexy/controlcenter/MotionCues$13;
.super Landroid/content/BroadcastReceiver;
.source "MotionCues.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/MotionCues;->start()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 197
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 200
    const-string p1, "android.intent.action.SCREEN_ON"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    # setter for: Ldev/flexy/controlcenter/MotionCues;->screenOn:Z
    invoke-static {p1}, Ldev/flexy/controlcenter/MotionCues;->access$102(Z)Z

    .line 201
    # invokes: Ldev/flexy/controlcenter/MotionCues;->apply()V
    invoke-static {}, Ldev/flexy/controlcenter/MotionCues;->access$200()V

    .line 202
    return-void
.end method
