.class Ldev/flexy/controlcenter/NotifCenter$10$1;
.super Ljava/lang/Object;
.source "NotifCenter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/NotifCenter$10;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ldev/flexy/controlcenter/NotifCenter$10;

.field final synthetic val$a:Landroid/graphics/Bitmap;

.field final synthetic val$b:Landroid/graphics/Bitmap;

.field final synthetic val$c:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/NotifCenter$10;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)V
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

    .line 1553
    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$10$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$10;

    iput-object p2, p0, Ldev/flexy/controlcenter/NotifCenter$10$1;->val$a:Landroid/graphics/Bitmap;

    iput-object p3, p0, Ldev/flexy/controlcenter/NotifCenter$10$1;->val$b:Landroid/graphics/Bitmap;

    iput-object p4, p0, Ldev/flexy/controlcenter/NotifCenter$10$1;->val$c:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 1556
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$10$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$10;

    iget v0, v0, Ldev/flexy/controlcenter/NotifCenter$10;->val$g:I

    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter$10$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$10;

    iget-object v1, v1, Ldev/flexy/controlcenter/NotifCenter$10;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # getter for: Ldev/flexy/controlcenter/NotifCenter;->gen:I
    invoke-static {v1}, Ldev/flexy/controlcenter/NotifCenter;->access$1700(Ldev/flexy/controlcenter/NotifCenter;)I

    move-result v1

    if-ne v0, v1, :cond_8a

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$10$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$10;

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$10;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # getter for: Ldev/flexy/controlcenter/NotifCenter;->shown:Z
    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->access$100(Ldev/flexy/controlcenter/NotifCenter;)Z

    move-result v0

    if-eqz v0, :cond_8a

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$10$1;->val$a:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_8a

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$10$1;->val$b:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_8a

    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$10$1;->val$c:Landroid/graphics/Bitmap;

    if-nez v0, :cond_25

    goto :goto_8a

    .line 1557
    :cond_25
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$10$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$10;

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$10;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter$10$1;->val$a:Landroid/graphics/Bitmap;

    # setter for: Ldev/flexy/controlcenter/NotifCenter;->bdSharp:Landroid/graphics/Bitmap;
    invoke-static {v0, v1}, Ldev/flexy/controlcenter/NotifCenter;->access$1802(Ldev/flexy/controlcenter/NotifCenter;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    .line 1558
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$10$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$10;

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$10;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter$10$1;->val$b:Landroid/graphics/Bitmap;

    # setter for: Ldev/flexy/controlcenter/NotifCenter;->bdMid:Landroid/graphics/Bitmap;
    invoke-static {v0, v1}, Ldev/flexy/controlcenter/NotifCenter;->access$1902(Ldev/flexy/controlcenter/NotifCenter;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    .line 1559
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$10$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$10;

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$10;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter$10$1;->val$c:Landroid/graphics/Bitmap;

    # setter for: Ldev/flexy/controlcenter/NotifCenter;->bdFull:Landroid/graphics/Bitmap;
    invoke-static {v0, v1}, Ldev/flexy/controlcenter/NotifCenter;->access$2002(Ldev/flexy/controlcenter/NotifCenter;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    .line 1560
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$10$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$10;

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$10;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    # setter for: Ldev/flexy/controlcenter/NotifCenter;->bdAt:J
    invoke-static {v0, v1, v2}, Ldev/flexy/controlcenter/NotifCenter;->access$2102(Ldev/flexy/controlcenter/NotifCenter;J)J

    .line 1561
    # getter for: Ldev/flexy/controlcenter/NotifCenter;->loggedCapture:Z
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->access$2200()Z

    move-result v0

    if-nez v0, :cond_82

    .line 1562
    const/4 v0, 0x1

    # setter for: Ldev/flexy/controlcenter/NotifCenter;->loggedCapture:Z
    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->access$2202(Z)Z

    .line 1563
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "notification center: backdrop captured in "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Ldev/flexy/controlcenter/NotifCenter$10$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$10;

    iget-object v1, v1, Ldev/flexy/controlcenter/NotifCenter$10;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    .line 1564
    # getter for: Ldev/flexy/controlcenter/NotifCenter;->bdAt:J
    invoke-static {v1}, Ldev/flexy/controlcenter/NotifCenter;->access$2100(Ldev/flexy/controlcenter/NotifCenter;)J

    move-result-wide v1

    iget-object v3, p0, Ldev/flexy/controlcenter/NotifCenter$10$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$10;

    iget-object v3, v3, Ldev/flexy/controlcenter/NotifCenter$10;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # getter for: Ldev/flexy/controlcenter/NotifCenter;->shownAt:J
    invoke-static {v3}, Ldev/flexy/controlcenter/NotifCenter;->access$2300(Ldev/flexy/controlcenter/NotifCenter;)J

    move-result-wide v3

    sub-long/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ms"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1563
    invoke-static {v0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    .line 1566
    :cond_82
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$10$1;->this$1:Ldev/flexy/controlcenter/NotifCenter$10;

    iget-object v0, v0, Ldev/flexy/controlcenter/NotifCenter$10;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/NotifCenter;->invalidate()V

    .line 1567
    return-void

    .line 1556
    :cond_8a
    :goto_8a
    return-void
.end method
