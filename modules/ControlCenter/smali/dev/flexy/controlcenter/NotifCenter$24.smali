.class Ldev/flexy/controlcenter/NotifCenter$24;
.super Ljava/lang/Object;
.source "NotifCenter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/NotifCenter;->pressSkip(FF)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/flexy/controlcenter/NotifCenter;


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/NotifCenter;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 4968
    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$24;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 4971
    iget-object v0, p0, Ldev/flexy/controlcenter/NotifCenter$24;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    # invokes: Ldev/flexy/controlcenter/NotifCenter;->startSeek()V
    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->access$5100(Ldev/flexy/controlcenter/NotifCenter;)V

    .line 4972
    return-void
.end method
