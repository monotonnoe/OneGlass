.class Ldev/flexy/controlcenter/BudsNoise$4;
.super Ljava/lang/Object;
.source "BudsNoise.java"

# interfaces
.implements Ldev/flexy/controlcenter/DSSliderPanel$Action;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/BudsNoise;->addButton(Ldev/flexy/controlcenter/DSSliderPanel;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/DSSliderPanel$Button;)V
    .registers 3

    .line 89
    # invokes: Ldev/flexy/controlcenter/BudsNoise;->menu(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/DSSliderPanel$Button;)V
    invoke-static {p1, p2}, Ldev/flexy/controlcenter/BudsNoise;->access$000(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/DSSliderPanel$Button;)V

    .line 90
    return-void
.end method
