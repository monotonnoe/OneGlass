.class Ldev/flexy/controlcenter/Perf$2;
.super Ljava/lang/Object;
.source "Perf.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/flexy/controlcenter/Perf;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 337
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 1

    .prologue
    .line 340
    # invokes: Ldev/flexy/controlcenter/Perf;->endEpisode()V
    invoke-static {}, Ldev/flexy/controlcenter/Perf;->access$100()V

    .line 341
    return-void
.end method
