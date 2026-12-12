.class Ldev/flexy/controlcenter/MotionCues$3;
.super Ljava/lang/Object;
.source "MotionCues.java"

# interfaces
.implements Ldev/flexy/controlcenter/Fn$ModuleAction;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/MotionCues;->module(Ldev/flexy/controlcenter/Modules$Info;)Ldev/flexy/controlcenter/Module;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 96
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;Ljava/lang/String;)V
    .registers 4

    .line 99
    # invokes: Ldev/flexy/controlcenter/MotionCues;->menu(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;)V
    invoke-static {p1, p2}, Ldev/flexy/controlcenter/MotionCues;->access$000(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;)V

    .line 100
    return-void
.end method
