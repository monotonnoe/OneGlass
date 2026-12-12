.class Ldev/flexy/controlcenter/MotionCues$9;
.super Ljava/lang/Object;
.source "MotionCues.java"

# interfaces
.implements Ldev/flexy/controlcenter/Fn$Bool;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/MotionCues;->menu(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 118
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public get()Z
    .registers 3

    .line 121
    invoke-static {}, Ldev/flexy/controlcenter/MotionCues;->mode()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_8

    goto :goto_9

    :cond_8
    const/4 v1, 0x0

    :goto_9
    return v1
.end method
