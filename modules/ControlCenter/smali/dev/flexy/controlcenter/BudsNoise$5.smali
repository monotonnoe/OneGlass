.class Ldev/flexy/controlcenter/BudsNoise$5;
.super Ljava/lang/Object;
.source "BudsNoise.java"

# interfaces
.implements Ldev/flexy/controlcenter/Fn$Bool;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/BudsNoise;->menu(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/DSSliderPanel$Button;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$each:I


# direct methods
.method constructor <init>(I)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 109
    iput p1, p0, Ldev/flexy/controlcenter/BudsNoise$5;->val$each:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public get()Z
    .registers 3

    .line 112
    invoke-static {}, Ldev/flexy/controlcenter/BudsNoise;->shown()I

    move-result v0

    iget v1, p0, Ldev/flexy/controlcenter/BudsNoise$5;->val$each:I

    if-ne v0, v1, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method
