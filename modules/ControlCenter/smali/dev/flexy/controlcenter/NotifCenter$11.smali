.class Ldev/flexy/controlcenter/NotifCenter$11;
.super Ljava/lang/Object;
.source "NotifCenter.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/NotifCenter;->reload()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Ldev/flexy/controlcenter/NotifCenter$Item;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Ldev/flexy/controlcenter/NotifCenter;


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/NotifCenter;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1810
    iput-object p1, p0, Ldev/flexy/controlcenter/NotifCenter$11;->this$0:Ldev/flexy/controlcenter/NotifCenter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Ldev/flexy/controlcenter/NotifCenter$Item;Ldev/flexy/controlcenter/NotifCenter$Item;)I
    .registers 5

    .line 1813
    iget-wide v0, p2, Ldev/flexy/controlcenter/NotifCenter$Item;->when:J

    iget-wide p1, p1, Ldev/flexy/controlcenter/NotifCenter$Item;->when:J

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Long;->compare(JJ)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 1810
    check-cast p1, Ldev/flexy/controlcenter/NotifCenter$Item;

    check-cast p2, Ldev/flexy/controlcenter/NotifCenter$Item;

    invoke-virtual {p0, p1, p2}, Ldev/flexy/controlcenter/NotifCenter$11;->compare(Ldev/flexy/controlcenter/NotifCenter$Item;Ldev/flexy/controlcenter/NotifCenter$Item;)I

    move-result p1

    return p1
.end method
