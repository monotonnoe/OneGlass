.class Ldev/flexy/squarewidgets/Grid$1;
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

    .line 506
    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected beforeHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 6

    .line 509
    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    .line 510
    instance-of v1, v0, Landroid/widget/TextView;

    if-nez v1, :cond_7

    return-void

    .line 511
    :cond_7
    # getter for: Ldev/flexy/squarewidgets/Grid;->STATE:Ljava/util/Map;
    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->access$200()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/flexy/squarewidgets/Grid$State;

    .line 512
    if-eqz v1, :cond_3f

    iget v2, v1, Ldev/flexy/squarewidgets/Grid$State;->size:F

    const/4 v3, 0x0

    cmpg-float v2, v2, v3

    if-lez v2, :cond_3f

    # invokes: Ldev/flexy/squarewidgets/Grid;->iosLabels()Z
    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->access$300()Z

    move-result v2

    if-nez v2, :cond_21

    goto :goto_3f

    .line 513
    :cond_21
    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->setResult(Ljava/lang/Object;)V

    .line 514
    check-cast v0, Landroid/widget/TextView;

    .line 515
    invoke-virtual {v0}, Landroid/widget/TextView;->getTextSize()F

    move-result p1

    iget v2, v1, Ldev/flexy/squarewidgets/Grid$State;->size:F

    sub-float/2addr p1, v2

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const/high16 v2, 0x3f000000    # 0.5f

    cmpl-float p1, p1, v2

    if-ltz p1, :cond_3e

    const/4 p1, 0x0

    iget v1, v1, Ldev/flexy/squarewidgets/Grid$State;->size:F

    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 516
    :cond_3e
    return-void

    .line 512
    :cond_3f
    :goto_3f
    return-void
.end method
