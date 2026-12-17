.class Ldev/flexy/controlcenter/HeadsetBattery$1$1;
.super Ljava/lang/Object;
.source "HeadsetBattery.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/HeadsetBattery$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/flexy/controlcenter/HeadsetBattery$1;

.field final synthetic val$view:Ldev/flexy/controlcenter/CCView;


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/HeadsetBattery$1;Ldev/flexy/controlcenter/CCView;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 65
    iput-object p1, p0, Ldev/flexy/controlcenter/HeadsetBattery$1$1;->this$0:Ldev/flexy/controlcenter/HeadsetBattery$1;

    iput-object p2, p0, Ldev/flexy/controlcenter/HeadsetBattery$1$1;->val$view:Ldev/flexy/controlcenter/CCView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 68
    iget-object v0, p0, Ldev/flexy/controlcenter/HeadsetBattery$1$1;->val$view:Ldev/flexy/controlcenter/CCView;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/CCView;->refresh()V

    .line 69
    return-void
.end method
