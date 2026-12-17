.class Ldev/flexy/controlcenter/BudsNoise$1;
.super Ljava/lang/Object;
.source "BudsNoise.java"

# interfaces
.implements Ldev/flexy/controlcenter/Fn$Str;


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

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public get()Ljava/lang/String;
    .registers 2

    .line 73
    invoke-static {}, Ldev/flexy/controlcenter/BudsNoise;->shown()I

    move-result v0

    invoke-static {v0}, Ldev/flexy/controlcenter/BudsNoise;->glyph(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
