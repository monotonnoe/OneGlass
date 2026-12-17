.class Ldev/flexy/controlcenter/LaunchPowerOff$2;
.super Ljava/lang/Object;
.source "LaunchPowerOff.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/flexy/controlcenter/LaunchPowerOff;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/flexy/controlcenter/LaunchPowerOff;


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/LaunchPowerOff;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 128
    iput-object p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff$2;->this$0:Ldev/flexy/controlcenter/LaunchPowerOff;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 131
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff$2;->this$0:Ldev/flexy/controlcenter/LaunchPowerOff;

    # invokes: Ldev/flexy/controlcenter/LaunchPowerOff;->onHold()V
    invoke-static {v0}, Ldev/flexy/controlcenter/LaunchPowerOff;->access$100(Ldev/flexy/controlcenter/LaunchPowerOff;)V

    .line 132
    return-void
.end method
