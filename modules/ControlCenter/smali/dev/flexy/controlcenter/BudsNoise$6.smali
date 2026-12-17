.class Ldev/flexy/controlcenter/BudsNoise$6;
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

    .line 114
    iput p1, p0, Ldev/flexy/controlcenter/BudsNoise$6;->val$each:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 117
    iget v0, p0, Ldev/flexy/controlcenter/BudsNoise$6;->val$each:I

    invoke-static {v0}, Ldev/flexy/controlcenter/BudsNoise;->set(I)V

    .line 118
    return-void
.end method
