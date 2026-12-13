.class Ldev/flexy/controlcenter/NotifCenter$16;
.super Ljava/lang/Object;
.source "NotifCenter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/NotifCenter;->loadCustom()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/flexy/controlcenter/NotifCenter;

.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$into:Ljava/util/HashMap;

.field final synthetic val$stamps:Ljava/util/HashMap;


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/NotifCenter;Landroid/content/Context;Ljava/util/HashMap;Ljava/util/HashMap;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2517
    iput-object p2, p0, Ldev/flexy/controlcenter/NotifCenter$16;->val$ctx:Landroid/content/Context;

    iput-object p3, p0, Ldev/flexy/controlcenter/NotifCenter$16;->val$into:Ljava/util/HashMap;

    iput-object p4, p0, Ldev/flexy/controlcenter/NotifCenter$16;->val$stamps:Ljava/util/HashMap;

    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$16;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 2520
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$16;->val$ctx:Landroid/content/Context;

    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter$16;->val$into:Ljava/util/HashMap;

    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter$16;->val$stamps:Ljava/util/HashMap;

    invoke-static {v0, v1, v2}, Ldev/flexy/controlcenter/NcIcons;->load(Landroid/content/Context;Ljava/util/Map;Ljava/util/Map;)V

    .line 2521
    # getter for: Ldev/flexy/controlcenter/NotifCenter;->MAIN:Landroid/os/Handler;
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->access$700()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Ldev/flexy/controlcenter/NotifCenter$16$1;

    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter$16;->val$into:Ljava/util/HashMap;

    iget-object v3, p0, Ldev/flexy/controlcenter/NotifCenter$16;->val$stamps:Ljava/util/HashMap;

    invoke-direct {v1, p0, v2, v3}, Ldev/flexy/controlcenter/NotifCenter$16$1;-><init>(Ldev/flexy/controlcenter/NotifCenter$16;Ljava/util/HashMap;Ljava/util/HashMap;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2534
    return-void
.end method
