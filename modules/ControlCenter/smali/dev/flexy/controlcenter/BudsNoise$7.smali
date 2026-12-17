.class Ldev/flexy/controlcenter/BudsNoise$7;
.super Ljava/lang/Object;
.source "BudsNoise.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/BudsNoise;->menu(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/DSSliderPanel$Button;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 122
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 1

    .line 125
    # invokes: Ldev/flexy/controlcenter/BudsNoise;->settings()V
    invoke-static {}, Ldev/flexy/controlcenter/BudsNoise;->access$100()V

    .line 126
    return-void
.end method
