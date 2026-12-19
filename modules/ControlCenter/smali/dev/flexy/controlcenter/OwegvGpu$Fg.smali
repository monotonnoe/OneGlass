.class final Ldev/flexy/controlcenter/OwegvGpu$Fg;
.super Landroid/view/View;
.source "OwegvGpu.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/flexy/controlcenter/OwegvGpu;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Fg"
.end annotation


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 377
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 378
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 4

    .line 382
    invoke-virtual {p1}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 383
    :cond_7
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 384
    # getter for: Ldev/flexy/controlcenter/OwegvGpu;->fx:F
    invoke-static {}, Ldev/flexy/controlcenter/OwegvGpu;->access$1700()F

    move-result v0

    # getter for: Ldev/flexy/controlcenter/OwegvGpu;->fy:F
    invoke-static {}, Ldev/flexy/controlcenter/OwegvGpu;->access$1800()F

    move-result v1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 385
    # getter for: Ldev/flexy/controlcenter/OwegvGpu;->LAST_VIEW:Landroid/graphics/Matrix;
    invoke-static {}, Ldev/flexy/controlcenter/OwegvGpu;->access$1900()Landroid/graphics/Matrix;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V

    .line 386
    # getter for: Ldev/flexy/controlcenter/OwegvGpu;->FG:Landroid/graphics/RenderNode;
    invoke-static {}, Ldev/flexy/controlcenter/OwegvGpu;->access$2000()Landroid/graphics/RenderNode;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    .line 387
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 388
    return-void
.end method
