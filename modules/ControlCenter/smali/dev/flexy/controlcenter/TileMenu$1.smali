.class Ldev/flexy/controlcenter/TileMenu$1;
.super Ljava/lang/Object;
.source "TileMenu.java"

# interfaces
.implements Ldev/flexy/controlcenter/GlassPaint$Backdrop;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/flexy/controlcenter/TileMenu;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/flexy/controlcenter/TileMenu;


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/TileMenu;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 139
    iput-object p1, p0, Ldev/flexy/controlcenter/TileMenu$1;->this$0:Ldev/flexy/controlcenter/TileMenu;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .registers 3

    .line 142
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu$1;->this$0:Ldev/flexy/controlcenter/TileMenu;

    # invokes: Ldev/flexy/controlcenter/TileMenu;->drawInside(Landroid/graphics/Canvas;)V
    invoke-static {v0, p1}, Ldev/flexy/controlcenter/TileMenu;->access$000(Ldev/flexy/controlcenter/TileMenu;Landroid/graphics/Canvas;)V

    .line 143
    return-void
.end method
