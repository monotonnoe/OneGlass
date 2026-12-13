.class Ldev/flexy/controlcenter/MotionCues$4;
.super Ljava/lang/Object;
.source "MotionCues.java"

# interfaces
.implements Ldev/flexy/controlcenter/Fn$Str;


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

    .line 89
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public get()Ljava/lang/String;
    .registers 3

    .line 92
    invoke-static {}, Ldev/flexy/controlcenter/MotionCues;->mode()I

    move-result v0

    .line 93
    const/4 v1, 0x2

    if-ne v0, v1, :cond_10

    const-string v0, "\u0410\u0432\u0442\u043e"

    const-string v1, "Auto"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_20

    .line 94
    :cond_10
    const/4 v1, 0x1

    if-ne v0, v1, :cond_18

    const-string v0, "\u0412\u043a\u043b."

    const-string v1, "On"

    goto :goto_1c

    :cond_18
    const-string v0, "\u0412\u044b\u043a\u043b."

    const-string v1, "Off"

    :goto_1c
    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 93
    :goto_20
    return-object v0
.end method
