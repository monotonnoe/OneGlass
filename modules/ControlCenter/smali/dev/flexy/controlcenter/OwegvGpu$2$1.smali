.class Ldev/flexy/controlcenter/OwegvGpu$2$1;
.super Ljava/lang/Object;
.source "OwegvGpu.java"

# interfaces
.implements Lcom/owegv/glass/gpu/GpuGlassView$BackdropRenderer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/OwegvGpu$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/flexy/controlcenter/OwegvGpu$2;


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/OwegvGpu$2;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 302
    iput-object p1, p0, Ldev/flexy/controlcenter/OwegvGpu$2$1;->this$0:Ldev/flexy/controlcenter/OwegvGpu$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .registers 4

    .line 305
    # getter for: Ldev/flexy/controlcenter/OwegvGpu;->content:Landroid/graphics/RenderNode;
    invoke-static {}, Ldev/flexy/controlcenter/OwegvGpu;->access$700()Landroid/graphics/RenderNode;

    move-result-object v0

    .line 306
    if-nez v0, :cond_7

    return-void

    .line 307
    :cond_7
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 308
    # getter for: Ldev/flexy/controlcenter/OwegvGpu;->BACK:Landroid/graphics/Matrix;
    invoke-static {}, Ldev/flexy/controlcenter/OwegvGpu;->access$800()Landroid/graphics/Matrix;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V

    .line 309
    # getter for: Ldev/flexy/controlcenter/OwegvGpu;->ground:I
    invoke-static {}, Ldev/flexy/controlcenter/OwegvGpu;->access$900()I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 310
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    .line 311
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 312
    return-void
.end method
