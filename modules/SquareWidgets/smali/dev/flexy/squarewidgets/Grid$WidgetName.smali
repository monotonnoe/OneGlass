.class final Ldev/flexy/squarewidgets/Grid$WidgetName;
.super Ljava/lang/Object;
.source "Grid.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/flexy/squarewidgets/Grid;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "WidgetName"
.end annotation


# instance fields
.field private final cellChild:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;)V
    .registers 2

    .line 607
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 608
    iput-object p1, p0, Ldev/flexy/squarewidgets/Grid$WidgetName;->cellChild:Landroid/view/View;

    .line 609
    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .line 613
    # getter for: Ldev/flexy/squarewidgets/Grid;->PENDING:Ljava/util/Map;
    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->access$700()Ljava/util/Map;

    move-result-object v0

    iget-object v1, p0, Ldev/flexy/squarewidgets/Grid$WidgetName;->cellChild:Landroid/view/View;

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 615
    :try_start_9
    iget-object v0, p0, Ldev/flexy/squarewidgets/Grid$WidgetName;->cellChild:Landroid/view/View;

    # invokes: Ldev/flexy/squarewidgets/Grid;->widgetName(Landroid/view/View;)Landroid/widget/TextView;
    invoke-static {v0}, Ldev/flexy/squarewidgets/Grid;->access$800(Landroid/view/View;)Landroid/widget/TextView;

    move-result-object v0

    .line 616
    iget-object v1, p0, Ldev/flexy/squarewidgets/Grid$WidgetName;->cellChild:Landroid/view/View;

    const/4 v2, 0x0

    # invokes: Ldev/flexy/squarewidgets/Grid;->widgetIn(Landroid/view/View;I)Landroid/view/View;
    invoke-static {v1, v2}, Ldev/flexy/squarewidgets/Grid;->access$900(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    .line 617
    if-nez v0, :cond_19

    return-void

    .line 618
    :cond_19
    nop

    .line 619
    iget-object v2, p0, Ldev/flexy/squarewidgets/Grid$WidgetName;->cellChild:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v2

    .line 620
    const/4 v3, 0x0

    if-eqz v1, :cond_8d

    # invokes: Ldev/flexy/squarewidgets/Grid;->iosLabels()Z
    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->access$300()Z

    move-result v4

    if-eqz v4, :cond_8d

    # getter for: Ldev/flexy/squarewidgets/Grid;->STATE:Ljava/util/Map;
    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->access$200()Ljava/util/Map;

    move-result-object v4

    invoke-interface {v4, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8d

    if-eqz v2, :cond_8d

    .line 621
    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v4

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v5

    if-le v4, v5, :cond_8d

    invoke-virtual {v0}, Landroid/widget/TextView;->getBaseline()I

    move-result v4

    if-lez v4, :cond_8d

    .line 622
    invoke-virtual {v1}, Landroid/view/View;->isPivotSet()Z

    move-result v4

    if-eqz v4, :cond_50

    invoke-virtual {v1}, Landroid/view/View;->getPivotY()F

    move-result v4

    goto :goto_58

    :cond_50
    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v4

    int-to-float v4, v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    .line 623
    :goto_58
    iget-object v5, p0, Ldev/flexy/squarewidgets/Grid$WidgetName;->cellChild:Landroid/view/View;

    # invokes: Ldev/flexy/squarewidgets/Grid;->topIn(Landroid/view/View;Landroid/view/View;)F
    invoke-static {v1, v5}, Ldev/flexy/squarewidgets/Grid;->access$1000(Landroid/view/View;Landroid/view/View;)F

    move-result v5

    invoke-virtual {v1}, Landroid/view/View;->getTranslationY()F

    move-result v6

    add-float/2addr v5, v6

    add-float/2addr v5, v4

    .line 624
    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v6

    int-to-float v6, v6

    sub-float/2addr v6, v4

    invoke-virtual {v1}, Landroid/view/View;->getScaleY()F

    move-result v1

    mul-float/2addr v6, v1

    add-float/2addr v5, v6

    .line 625
    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const v2, 0x3d1ce076    # 0.0383f

    mul-float/2addr v1, v2

    add-float/2addr v5, v1

    iget-object v1, p0, Ldev/flexy/squarewidgets/Grid$WidgetName;->cellChild:Landroid/view/View;

    .line 626
    # invokes: Ldev/flexy/squarewidgets/Grid;->topIn(Landroid/view/View;Landroid/view/View;)F
    invoke-static {v0, v1}, Ldev/flexy/squarewidgets/Grid;->access$1000(Landroid/view/View;Landroid/view/View;)F

    move-result v1

    invoke-virtual {v0}, Landroid/widget/TextView;->getBaseline()I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v1, v2

    sub-float/2addr v5, v1

    .line 625
    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v1

    int-to-float v1, v1

    goto :goto_8e

    .line 628
    :cond_8d
    move v1, v3

    :goto_8e
    # getter for: Ldev/flexy/squarewidgets/Grid;->TRANSLATED:Ljava/util/Map;
    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->access$1100()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Float;

    .line 629
    cmpl-float v3, v1, v3

    if-nez v3, :cond_9f

    if-nez v2, :cond_9f

    return-void

    .line 630
    :cond_9f
    if-eqz v2, :cond_bc

    invoke-virtual {v0}, Landroid/widget/TextView;->getTranslationY()F

    move-result v4

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    sub-float/2addr v4, v2

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const/high16 v4, 0x3f000000    # 0.5f

    cmpl-float v2, v2, v4

    if-lez v2, :cond_bc

    .line 632
    # getter for: Ldev/flexy/squarewidgets/Grid;->TRANSLATED:Ljava/util/Map;
    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->access$1100()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 633
    return-void

    .line 635
    :cond_bc
    invoke-virtual {v0}, Landroid/widget/TextView;->getTranslationY()F

    move-result v2

    cmpl-float v2, v2, v1

    if-eqz v2, :cond_c7

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTranslationY(F)V

    .line 636
    :cond_c7
    if-nez v3, :cond_d1

    # getter for: Ldev/flexy/squarewidgets/Grid;->TRANSLATED:Ljava/util/Map;
    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->access$1100()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_dc

    .line 637
    :cond_d1
    # getter for: Ldev/flexy/squarewidgets/Grid;->TRANSLATED:Ljava/util/Map;
    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->access$1100()Ljava/util/Map;

    move-result-object v2

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-interface {v2, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_dc
    .catchall {:try_start_9 .. :try_end_dc} :catchall_dd

    .line 643
    :goto_dc
    goto :goto_ed

    .line 638
    :catchall_dd
    move-exception v0

    .line 639
    # getter for: Ldev/flexy/squarewidgets/Grid;->labelFailed:Z
    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->access$600()Z

    move-result v1

    if-nez v1, :cond_ed

    .line 640
    const/4 v1, 0x1

    # setter for: Ldev/flexy/squarewidgets/Grid;->labelFailed:Z
    invoke-static {v1}, Ldev/flexy/squarewidgets/Grid;->access$602(Z)Z

    .line 641
    const-string v1, "1.33: widget name"

    invoke-static {v1, v0}, Ldev/flexy/squarewidgets/Entry;->access$100(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 644
    :cond_ed
    :goto_ed
    return-void
.end method
