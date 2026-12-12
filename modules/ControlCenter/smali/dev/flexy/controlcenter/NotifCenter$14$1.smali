.class Ldev/flexy/controlcenter/NotifCenter$14$1;
.super Ljava/lang/Object;
.source "NotifCenter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/NotifCenter$14;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ldev/flexy/controlcenter/NotifCenter$14;


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/NotifCenter$14;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 2045
    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$14$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$14;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 2048
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$14$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$14;

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$14;->val$into:Ljava/util/HashMap;

    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter$14$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$14;

    iget-object v1, v1, Ldev/flexy/controlcenter/NotifCenter$14;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # getter for: Ldev/flexy/controlcenter/NotifCenter;->custom:Ljava/util/HashMap;
    invoke-static {v1}, Ldev/flexy/controlcenter/NotifCenter;->access$2600(Ldev/flexy/controlcenter/NotifCenter;)Ljava/util/HashMap;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    return-void

    .line 2049
    :cond_13
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$14$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$14;

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$14;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # getter for: Ldev/flexy/controlcenter/NotifCenter;->custom:Ljava/util/HashMap;
    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->access$2600(Ldev/flexy/controlcenter/NotifCenter;)Ljava/util/HashMap;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 2050
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$14$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$14;

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$14;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # getter for: Ldev/flexy/controlcenter/NotifCenter;->custom:Ljava/util/HashMap;
    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->access$2600(Ldev/flexy/controlcenter/NotifCenter;)Ljava/util/HashMap;

    move-result-object v0

    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter$14$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$14;

    iget-object v1, v1, Ldev/flexy/controlcenter/NotifCenter$14;->val$into:Ljava/util/HashMap;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    .line 2051
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$14$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$14;

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$14;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # getter for: Ldev/flexy/controlcenter/NotifCenter;->customStamps:Ljava/util/HashMap;
    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->access$2700(Ldev/flexy/controlcenter/NotifCenter;)Ljava/util/HashMap;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 2052
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$14$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$14;

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$14;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # getter for: Ldev/flexy/controlcenter/NotifCenter;->customStamps:Ljava/util/HashMap;
    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->access$2700(Ldev/flexy/controlcenter/NotifCenter;)Ljava/util/HashMap;

    move-result-object v0

    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter$14$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$14;

    iget-object v1, v1, Ldev/flexy/controlcenter/NotifCenter$14;->val$stamps:Ljava/util/HashMap;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    .line 2053
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$14$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$14;

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$14;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # getter for: Ldev/flexy/controlcenter/NotifCenter;->icons:Ljava/util/Map;
    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->access$600(Ldev/flexy/controlcenter/NotifCenter;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 2054
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$14$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$14;

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$14;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # getter for: Ldev/flexy/controlcenter/NotifCenter;->items:Ljava/util/List;
    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->access$2800(Ldev/flexy/controlcenter/NotifCenter;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_5e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_77

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/flexy/controlcenter/NotifCenter$Item;

    iget-object v2, p0, Ldev/flexy/controlcenter/NotifCenter$14$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$14;

    iget-object v2, v2, Ldev/flexy/controlcenter/NotifCenter$14;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    iget-object v3, v1, Ldev/flexy/controlcenter/NotifCenter$Item;->pkg:Ljava/lang/String;

    # invokes: Ldev/flexy/controlcenter/NotifCenter;->icon(Ljava/lang/String;)Landroid/graphics/Bitmap;
    invoke-static {v2, v3}, Ldev/flexy/controlcenter/NotifCenter;->access$2900(Ldev/flexy/controlcenter/NotifCenter;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, v1, Ldev/flexy/controlcenter/NotifCenter$Item;->icon:Landroid/graphics/Bitmap;

    goto :goto_5e

    .line 2055
    :cond_77
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$14$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$14;

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$14;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 2056
    return-void
.end method
