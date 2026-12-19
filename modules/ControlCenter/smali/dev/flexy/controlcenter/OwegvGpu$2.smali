.class Ldev/flexy/controlcenter/OwegvGpu$2;
.super Ljava/lang/Object;
.source "OwegvGpu.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/OwegvGpu;->create(Landroid/view/ViewGroup;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$h:Landroid/view/View;

.field final synthetic val$p:Landroid/view/ViewGroup;


# direct methods
.method constructor <init>(Landroid/view/View;Landroid/view/ViewGroup;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 289
    iput-object p1, p0, Ldev/flexy/controlcenter/OwegvGpu$2;->val$h:Landroid/view/View;

    iput-object p2, p0, Ldev/flexy/controlcenter/OwegvGpu$2;->val$p:Landroid/view/ViewGroup;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .line 292
    const/4 v0, 0x0

    # setter for: Ldev/flexy/controlcenter/OwegvGpu;->creating:Z
    invoke-static {v0}, Ldev/flexy/controlcenter/OwegvGpu;->access$402(Z)Z

    .line 294
    :try_start_4
    # invokes: Ldev/flexy/controlcenter/OwegvGpu;->release()V
    invoke-static {}, Ldev/flexy/controlcenter/OwegvGpu;->access$500()V

    .line 295
    # getter for: Ldev/flexy/controlcenter/OwegvGpu;->assets:Landroid/content/res/AssetManager;
    invoke-static {}, Ldev/flexy/controlcenter/OwegvGpu;->access$600()Landroid/content/res/AssetManager;

    move-result-object v1

    .line 296
    if-nez v1, :cond_21

    .line 297
    iget-object v1, p0, Ldev/flexy/controlcenter/OwegvGpu$2;->val$h:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "dev.flexy.controlcenter"

    const/4 v3, 0x2

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    .line 298
    # setter for: Ldev/flexy/controlcenter/OwegvGpu;->assets:Landroid/content/res/AssetManager;
    invoke-static {v1}, Ldev/flexy/controlcenter/OwegvGpu;->access$602(Landroid/content/res/AssetManager;)Landroid/content/res/AssetManager;

    .line 300
    :cond_21
    new-instance v2, Lcom/owegv/glass/gpu/GpuGlassView;

    iget-object v3, p0, Ldev/flexy/controlcenter/OwegvGpu$2;->val$h:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3, v1}, Lcom/owegv/glass/gpu/GpuGlassView;-><init>(Landroid/content/Context;Landroid/content/res/AssetManager;)V

    .line 301
    invoke-static {}, Lcom/owegv/glass/gpu/GpuParams;->original()Lcom/owegv/glass/gpu/GpuParams;

    move-result-object v1

    invoke-virtual {v2, v1}, Lcom/owegv/glass/gpu/GpuGlassView;->setParams(Lcom/owegv/glass/gpu/GpuParams;)V

    .line 302
    new-instance v1, Ldev/flexy/controlcenter/OwegvGpu$2$1;

    invoke-direct {v1, p0}, Ldev/flexy/controlcenter/OwegvGpu$2$1;-><init>(Ldev/flexy/controlcenter/OwegvGpu$2;)V

    invoke-virtual {v2, v1}, Lcom/owegv/glass/gpu/GpuGlassView;->setBackdropRenderer(Lcom/owegv/glass/gpu/GpuGlassView$BackdropRenderer;)V

    .line 314
    new-instance v1, Landroid/widget/FrameLayout;

    iget-object v3, p0, Ldev/flexy/controlcenter/OwegvGpu$2;->val$h:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v1, v3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 315
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 316
    const/4 v3, 0x4

    invoke-virtual {v1, v3}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 317
    new-instance v5, Ldev/flexy/controlcenter/OwegvGpu$Fg;

    iget-object v6, p0, Ldev/flexy/controlcenter/OwegvGpu$2;->val$h:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v5, v6}, Ldev/flexy/controlcenter/OwegvGpu$Fg;-><init>(Landroid/content/Context;)V

    .line 318
    invoke-virtual {v5, v3}, Ldev/flexy/controlcenter/OwegvGpu$Fg;->setVisibility(I)V

    .line 319
    iget-object v3, p0, Ldev/flexy/controlcenter/OwegvGpu$2;->val$p:Landroid/view/ViewGroup;

    invoke-virtual {v3}, Landroid/view/ViewGroup;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object v3

    .line 320
    invoke-virtual {v3, v1}, Landroid/view/ViewGroupOverlay;->add(Landroid/view/View;)V

    .line 321
    invoke-virtual {v3, v5}, Landroid/view/ViewGroupOverlay;->add(Landroid/view/View;)V

    .line 322
    iget-object v3, p0, Ldev/flexy/controlcenter/OwegvGpu$2;->val$p:Landroid/view/ViewGroup;

    # setter for: Ldev/flexy/controlcenter/OwegvGpu;->parent:Landroid/view/ViewGroup;
    invoke-static {v3}, Ldev/flexy/controlcenter/OwegvGpu;->access$1002(Landroid/view/ViewGroup;)Landroid/view/ViewGroup;

    .line 323
    # setter for: Ldev/flexy/controlcenter/OwegvGpu;->box:Landroid/widget/FrameLayout;
    invoke-static {v1}, Ldev/flexy/controlcenter/OwegvGpu;->access$1102(Landroid/widget/FrameLayout;)Landroid/widget/FrameLayout;

    .line 324
    # setter for: Ldev/flexy/controlcenter/OwegvGpu;->glass:Lcom/owegv/glass/gpu/GpuGlassView;
    invoke-static {v2}, Ldev/flexy/controlcenter/OwegvGpu;->access$102(Lcom/owegv/glass/gpu/GpuGlassView;)Lcom/owegv/glass/gpu/GpuGlassView;

    .line 325
    # setter for: Ldev/flexy/controlcenter/OwegvGpu;->fg:Ldev/flexy/controlcenter/OwegvGpu$Fg;
    invoke-static {v5}, Ldev/flexy/controlcenter/OwegvGpu;->access$1202(Ldev/flexy/controlcenter/OwegvGpu$Fg;)Ldev/flexy/controlcenter/OwegvGpu$Fg;

    .line 326
    # setter for: Ldev/flexy/controlcenter/OwegvGpu;->bh:I
    invoke-static {v4}, Ldev/flexy/controlcenter/OwegvGpu;->access$1602(I)I

    move-result v1

    # setter for: Ldev/flexy/controlcenter/OwegvGpu;->bw:I
    invoke-static {v1}, Ldev/flexy/controlcenter/OwegvGpu;->access$1502(I)I

    move-result v1

    # setter for: Ldev/flexy/controlcenter/OwegvGpu;->bt:I
    invoke-static {v1}, Ldev/flexy/controlcenter/OwegvGpu;->access$1402(I)I

    move-result v1

    # setter for: Ldev/flexy/controlcenter/OwegvGpu;->bl:I
    invoke-static {v1}, Ldev/flexy/controlcenter/OwegvGpu;->access$1302(I)I

    .line 327
    const/high16 v1, 0x7fc00000    # Float.NaN

    # setter for: Ldev/flexy/controlcenter/OwegvGpu;->fy:F
    invoke-static {v1}, Ldev/flexy/controlcenter/OwegvGpu;->access$1802(F)F

    move-result v1

    # setter for: Ldev/flexy/controlcenter/OwegvGpu;->fx:F
    invoke-static {v1}, Ldev/flexy/controlcenter/OwegvGpu;->access$1702(F)F

    .line 328
    # setter for: Ldev/flexy/controlcenter/OwegvGpu;->shown:Z
    invoke-static {v0}, Ldev/flexy/controlcenter/OwegvGpu;->access$202(Z)Z

    .line 329
    iget-object v0, p0, Ldev/flexy/controlcenter/OwegvGpu$2;->val$h:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V
    :try_end_9b
    .catchall {:try_start_4 .. :try_end_9b} :catchall_9c

    .line 332
    goto :goto_a0

    .line 330
    :catchall_9c
    move-exception v0

    .line 331
    # invokes: Ldev/flexy/controlcenter/OwegvGpu;->fail(Ljava/lang/Throwable;)V
    invoke-static {v0}, Ldev/flexy/controlcenter/OwegvGpu;->access$300(Ljava/lang/Throwable;)V

    .line 333
    :goto_a0
    return-void
.end method
