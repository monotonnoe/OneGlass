.class Ldev/flexy/controlcenter/NotifCenter$11;
.super Ljava/lang/Object;
.source "NotifCenter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/NotifCenter;->readSetting(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 1092
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 1

    .line 1095
    # invokes: Ldev/flexy/controlcenter/NotifCenter;->retone()V
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->access$1600()V

    .line 1096
    return-void
.end method
