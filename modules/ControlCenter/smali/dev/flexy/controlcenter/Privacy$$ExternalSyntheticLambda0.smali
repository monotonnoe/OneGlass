.class public final synthetic Ldev/flexy/controlcenter/Privacy$$ExternalSyntheticLambda0;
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
    check-cast p1, Ldev/flexy/controlcenter/Privacy$Use;

    check-cast p2, Ldev/flexy/controlcenter/Privacy$Use;

    invoke-static {p1, p2}, Ldev/flexy/controlcenter/Privacy;->lambda$query$0(Ldev/flexy/controlcenter/Privacy$Use;Ldev/flexy/controlcenter/Privacy$Use;)I

    move-result p1

    return p1
.end method
