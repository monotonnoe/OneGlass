.class Ldev/flexy/controlcenter/NotifCenter$16$1;
.super Ljava/lang/Object;
.source "NotifCenter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/NotifCenter$16;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ldev/flexy/controlcenter/NotifCenter$16;

.field final synthetic val$into:Ljava/util/HashMap;

.field final synthetic val$stamps:Ljava/util/HashMap;


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/NotifCenter$16;Ljava/util/HashMap;Ljava/util/HashMap;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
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

    .line 2521
    iput-object p2, p0, Ldev/flexy/controlcenter/NotifCenter$16$1;->val$into:Ljava/util/HashMap;

    iput-object p3, p0, Ldev/flexy/controlcenter/NotifCenter$16$1;->val$stamps:Ljava/util/HashMap;

    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$16$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$16;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 2524
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$16$1;->val$into:Ljava/util/HashMap;

    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter$16$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$16;

    iget-object v1, v1, Ldev/flexy/controlcenter/NotifCenter$16;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # getter for: Ldev/flexy/controlcenter/NotifCenter;->custom:Ljava/util/HashMap;
    invoke-static {v1}, Ldev/flexy/controlcenter/NotifCenter;->access$2800(Ldev/flexy/controlcenter/NotifCenter;)Ljava/util/HashMap;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    return-void

    .line 2525
    :cond_11
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$16$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$16;

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$16;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # getter for: Ldev/flexy/controlcenter/NotifCenter;->custom:Ljava/util/HashMap;
    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->access$2800(Ldev/flexy/controlcenter/NotifCenter;)Ljava/util/HashMap;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 2526
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$16$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$16;

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$16;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # getter for: Ldev/flexy/controlcenter/NotifCenter;->custom:Ljava/util/HashMap;
    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->access$2800(Ldev/flexy/controlcenter/NotifCenter;)Ljava/util/HashMap;

    move-result-object v0

    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter$16$1;->val$into:Ljava/util/HashMap;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    .line 2527
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$16$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$16;

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$16;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # getter for: Ldev/flexy/controlcenter/NotifCenter;->customStamps:Ljava/util/HashMap;
    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->access$2900(Ldev/flexy/controlcenter/NotifCenter;)Ljava/util/HashMap;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 2528
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$16$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$16;

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$16;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # getter for: Ldev/flexy/controlcenter/NotifCenter;->customStamps:Ljava/util/HashMap;
    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->access$2900(Ldev/flexy/controlcenter/NotifCenter;)Ljava/util/HashMap;

    move-result-object v0

    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter$16$1;->val$stamps:Ljava/util/HashMap;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    .line 2529
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$16$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$16;

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$16;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # getter for: Ldev/flexy/controlcenter/NotifCenter;->icons:Ljava/util/Map;
    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->access$800(Ldev/flexy/controlcenter/NotifCenter;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 2530
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$16$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$16;

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$16;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # getter for: Ldev/flexy/controlcenter/NotifCenter;->items:Ljava/util/List;
    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->access$3000(Ldev/flexy/controlcenter/NotifCenter;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_58
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_71

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/flexy/controlcenter/NotifCenter$Item;

    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter$16$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$16;

    iget-object v2, v2, Ldev/flexy/controlcenter/NotifCenter$16;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    iget-object v3, v1, Ldev/flexy/controlcenter/NotifCenter$Item;->pkg:Ljava/lang/String;

    # invokes: Ldev/flexy/controlcenter/NotifCenter;->icon(Ljava/lang/String;)Landroid/graphics/Bitmap;
    invoke-static {v2, v3}, Ldev/flexy/controlcenter/NotifCenter;->access$3100(Ldev/flexy/controlcenter/NotifCenter;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, v1, Ldev/flexy/controlcenter/NotifCenter$Item;->icon:Landroid/graphics/Bitmap;

    goto :goto_58

    .line 2531
    :cond_71
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$16$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$16;

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$16;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 2532
    return-void
.end method
