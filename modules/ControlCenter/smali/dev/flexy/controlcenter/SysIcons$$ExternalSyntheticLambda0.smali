.class public final synthetic Ldev/flexy/controlcenter/SysIcons$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 0
    check-cast p1, [F

    check-cast p2, [F

    invoke-static {p1, p2}, Ldev/flexy/controlcenter/SysIcons;->lambda$network$0([F[F)I

    move-result p1

    return p1
.end method
