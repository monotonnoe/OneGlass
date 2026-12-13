.class Ldev/flexy/controlcenter/NotifCenter$11;
.super Ljava/lang/Object;
.source "NotifCenter.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/NotifCenter;->attach(Landroid/view/ViewGroup;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 1438
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreDraw()Z
    .registers 2

    .line 1441
    # invokes: Ldev/flexy/controlcenter/NotifCenter;->guard()V
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->access$1500()V

    .line 1442
    const/4 v0, 0x1

    return v0
.end method
