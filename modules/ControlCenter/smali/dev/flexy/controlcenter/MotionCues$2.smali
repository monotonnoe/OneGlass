.class Ldev/flexy/controlcenter/MotionCues$2;
.super Ljava/lang/Object;
.source "MotionCues.java"

# interfaces
.implements Ldev/flexy/controlcenter/Fn$Factory;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/MotionCues;->register()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public create(Ldev/flexy/controlcenter/Modules$Info;)Ldev/flexy/controlcenter/Module;
    .registers 2

    .line 65
    invoke-static {p1}, Ldev/flexy/controlcenter/MotionCues;->module(Ldev/flexy/controlcenter/Modules$Info;)Ldev/flexy/controlcenter/Module;

    move-result-object p1

    return-object p1
.end method
