.class Ldev/flexy/controlcenter/OwegvGpu$1;
.super Ljava/lang/Object;
.source "OwegvGpu.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/OwegvGpu;->frame()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 272
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 275
    const/4 v0, 0x0

    # setter for: Ldev/flexy/controlcenter/OwegvGpu;->framePosted:Z
    invoke-static {v0}, Ldev/flexy/controlcenter/OwegvGpu;->access$002(Z)Z

    .line 277
    :try_start_4
    # getter for: Ldev/flexy/controlcenter/OwegvGpu;->glass:Lcom/owegv/glass/gpu/GpuGlassView;
    invoke-static {}, Ldev/flexy/controlcenter/OwegvGpu;->access$100()Lcom/owegv/glass/gpu/GpuGlassView;

    move-result-object v0

    if-eqz v0, :cond_17

    # getter for: Ldev/flexy/controlcenter/OwegvGpu;->shown:Z
    invoke-static {}, Ldev/flexy/controlcenter/OwegvGpu;->access$200()Z

    move-result v0

    if-eqz v0, :cond_17

    # getter for: Ldev/flexy/controlcenter/OwegvGpu;->glass:Lcom/owegv/glass/gpu/GpuGlassView;
    invoke-static {}, Ldev/flexy/controlcenter/OwegvGpu;->access$100()Lcom/owegv/glass/gpu/GpuGlassView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/owegv/glass/gpu/GpuGlassView;->requestFrame()V
    :try_end_17
    .catchall {:try_start_4 .. :try_end_17} :catchall_18

    .line 280
    :cond_17
    goto :goto_1c

    .line 278
    :catchall_18
    move-exception v0

    .line 279
    # invokes: Ldev/flexy/controlcenter/OwegvGpu;->fail(Ljava/lang/Throwable;)V
    invoke-static {v0}, Ldev/flexy/controlcenter/OwegvGpu;->access$300(Ljava/lang/Throwable;)V

    .line 281
    :goto_1c
    return-void
.end method
