.class Ldev/flexy/squarewidgets/Grid$2;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "Grid.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/flexy/squarewidgets/Grid;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 600
    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 4

    .line 603
    iget-object p1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    .line 604
    instance-of v0, p1, Landroid/widget/TextView;

    if-nez v0, :cond_7

    return-void

    .line 605
    :cond_7
    # getter for: Ldev/flexy/squarewidgets/Grid;->STATE:Ljava/util/Map;
    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->access$200()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/squarewidgets/Grid$State;

    .line 606
    if-eqz v0, :cond_37

    # invokes: Ldev/flexy/squarewidgets/Grid;->iosLabels()Z
    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->access$300()Z

    move-result v1

    if-nez v1, :cond_1a

    goto :goto_37

    .line 608
    :cond_1a
    :try_start_1a
    move-object v1, p1

    check-cast v1, Landroid/widget/TextView;

    # invokes: Ldev/flexy/squarewidgets/Grid;->keepOneUi(Landroid/widget/TextView;Ldev/flexy/squarewidgets/Grid$State;)V
    invoke-static {v1, v0}, Ldev/flexy/squarewidgets/Grid;->access$400(Landroid/widget/TextView;Ldev/flexy/squarewidgets/Grid$State;)V

    .line 609
    check-cast p1, Landroid/widget/TextView;

    # invokes: Ldev/flexy/squarewidgets/Grid;->applyOurs(Landroid/widget/TextView;Ldev/flexy/squarewidgets/Grid$State;)V
    invoke-static {p1, v0}, Ldev/flexy/squarewidgets/Grid;->access$500(Landroid/widget/TextView;Ldev/flexy/squarewidgets/Grid$State;)V
    :try_end_25
    .catchall {:try_start_1a .. :try_end_25} :catchall_26

    .line 615
    goto :goto_36

    .line 610
    :catchall_26
    move-exception p1

    .line 611
    # getter for: Ldev/flexy/squarewidgets/Grid;->labelFailed:Z
    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->access$600()Z

    move-result v0

    if-nez v0, :cond_36

    .line 612
    const/4 v0, 0x1

    # setter for: Ldev/flexy/squarewidgets/Grid;->labelFailed:Z
    invoke-static {v0}, Ldev/flexy/squarewidgets/Grid;->access$602(Z)Z

    .line 613
    const-string v0, "1.33: app name style"

    invoke-static {v0, p1}, Ldev/flexy/squarewidgets/Entry;->access$100(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 616
    :cond_36
    :goto_36
    return-void

    .line 606
    :cond_37
    :goto_37
    return-void
.end method
