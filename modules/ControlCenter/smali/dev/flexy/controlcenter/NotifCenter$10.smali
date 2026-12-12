.class Ldev/flexy/controlcenter/NotifCenter$10;
.super Landroid/database/ContentObserver;
.source "NotifCenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/NotifCenter;->observe(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$c:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/os/Handler;Landroid/content/Context;)V
    .registers 3

    .line 1069
    iput-object p2, p0, Ldev/flexy/controlcenter/NotifCenter$10;->val$c:Landroid/content/Context;

    invoke-direct {p0, p1}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .registers 2

    .line 1072
    const/4 p1, 0x1

    # setter for: Ldev/flexy/controlcenter/NotifCenter;->customStale:Z
    invoke-static {p1}, Ldev/flexy/controlcenter/NotifCenter;->access$1402(Z)Z

    .line 1073
    iget-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$10;->val$c:Landroid/content/Context;

    # invokes: Ldev/flexy/controlcenter/NotifCenter;->readSetting(Landroid/content/Context;)V
    invoke-static {p1}, Ldev/flexy/controlcenter/NotifCenter;->access$1500(Landroid/content/Context;)V

    .line 1074
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->update()V

    .line 1075
    return-void
.end method
