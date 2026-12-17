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

    .line 712
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 713
    iput-object p1, p0, Ldev/flexy/squarewidgets/Grid$WidgetName;->cellChild:Landroid/view/View;

    .line 714
    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .line 718
    # getter for: Ldev/flexy/squarewidgets/Grid;->PENDING:Ljava/util/Map;
    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->access$700()Ljava/util/Map;

    move-result-object v0

    iget-object v1, p0, Ldev/flexy/squarewidgets/Grid$WidgetName;->cellChild:Landroid/view/View;

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 720
    :try_start_9
    iget-object v0, p0, Ldev/flexy/squarewidgets/Grid$WidgetName;->cellChild:Landroid/view/View;

    # invokes: Ldev/flexy/squarewidgets/Grid;->widgetName(Landroid/view/View;)Landroid/widget/TextView;
    invoke-static {v0}, Ldev/flexy/squarewidgets/Grid;->access$800(Landroid/view/View;)Landroid/widget/TextView;

    move-result-object v0

    .line 721
    iget-object v1, p0, Ldev/flexy/squarewidgets/Grid$WidgetName;->cellChild:Landroid/view/View;

    const/4 v2, 0x0

    # invokes: Ldev/flexy/squarewidgets/Grid;->widgetIn(Landroid/view/View;I)Landroid/view/View;
    invoke-static {v1, v2}, Ldev/flexy/squarewidgets/Grid;->access$900(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    .line 722
    if-nez v0, :cond_19

    return-void

    .line 723
    :cond_19
    nop

    .line 724
    iget-object v2, p0, Ldev/flexy/squarewidgets/Grid$WidgetName;->cellChild:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v2

    .line 725
    const/4 v3, 0x0

    if-eqz v1, :cond_92

    # invokes: Ldev/flexy/squarewidgets/Grid;->iosLabels()Z
    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->access$300()Z

    move-result v4

    if-eqz v4, :cond_92

    # getter for: Ldev/flexy/squarewidgets/Grid;->STATE:Ljava/util/Map;
    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->access$200()Ljava/util/Map;

    move-result-object v4

    invoke-interface {v4, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_92

    if-eqz v2, :cond_92

    .line 726
    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v4

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v5

    if-le v4, v5, :cond_92

    invoke-virtual {v0}, Landroid/widget/TextView;->getBaseline()I

    move-result v4

    if-lez v4, :cond_92

    .line 727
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

    .line 728
    :goto_58
    iget-object v5, p0, Ldev/flexy/squarewidgets/Grid$WidgetName;->cellChild:Landroid/view/View;

    # invokes: Ldev/flexy/squarewidgets/Grid;->topIn(Landroid/view/View;Landroid/view/View;)F
    invoke-static {v1, v5}, Ldev/flexy/squarewidgets/Grid;->access$1000(Landroid/view/View;Landroid/view/View;)F

    move-result v5

    invoke-virtual {v1}, Landroid/view/View;->getTranslationY()F

    move-result v6

    add-float/2addr v5, v6

    add-float/2addr v5, v4

    .line 729
    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v6

    int-to-float v6, v6

    sub-float/2addr v6, v4

    invoke-virtual {v1}, Landroid/view/View;->getScaleY()F

    move-result v1

    mul-float/2addr v6, v1

    add-float/2addr v5, v6

    .line 730
    # invokes: Ldev/flexy/squarewidgets/Grid;->grid()[F
    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->access$1100()[F

    move-result-object v1

    const/16 v4, 0xa

    aget v1, v1, v4

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v1, v2

    add-float/2addr v5, v1

    iget-object v1, p0, Ldev/flexy/squarewidgets/Grid$WidgetName;->cellChild:Landroid/view/View;

    .line 731
    # invokes: Ldev/flexy/squarewidgets/Grid;->topIn(Landroid/view/View;Landroid/view/View;)F
    invoke-static {v0, v1}, Ldev/flexy/squarewidgets/Grid;->access$1000(Landroid/view/View;Landroid/view/View;)F

    move-result v1

    invoke-virtual {v0}, Landroid/widget/TextView;->getBaseline()I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v1, v2

    sub-float/2addr v5, v1

    .line 730
    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v1

    int-to-float v1, v1

    goto :goto_93

    .line 733
    :cond_92
    move v1, v3

    :goto_93
    # getter for: Ldev/flexy/squarewidgets/Grid;->TRANSLATED:Ljava/util/Map;
    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->access$1200()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Float;

    .line 734
    cmpl-float v3, v1, v3

    if-nez v3, :cond_a4

    if-nez v2, :cond_a4

    return-void

    .line 735
    :cond_a4
    if-eqz v2, :cond_c1

    invoke-virtual {v0}, Landroid/widget/TextView;->getTranslationY()F

    move-result v4

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    sub-float/2addr v4, v2

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const/high16 v4, 0x3f000000    # 0.5f

    cmpl-float v2, v2, v4

    if-lez v2, :cond_c1

    .line 737
    # getter for: Ldev/flexy/squarewidgets/Grid;->TRANSLATED:Ljava/util/Map;
    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->access$1200()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 738
    return-void

    .line 740
    :cond_c1
    invoke-virtual {v0}, Landroid/widget/TextView;->getTranslationY()F

    move-result v2

    cmpl-float v2, v2, v1

    if-eqz v2, :cond_cc

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTranslationY(F)V

    .line 741
    :cond_cc
    if-nez v3, :cond_d6

    # getter for: Ldev/flexy/squarewidgets/Grid;->TRANSLATED:Ljava/util/Map;
    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->access$1200()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_e1

    .line 742
    :cond_d6
    # getter for: Ldev/flexy/squarewidgets/Grid;->TRANSLATED:Ljava/util/Map;
    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->access$1200()Ljava/util/Map;

    move-result-object v2

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-interface {v2, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_e1
    .catchall {:try_start_9 .. :try_end_e1} :catchall_e2

    .line 748
    :goto_e1
    goto :goto_f2

    .line 743
    :catchall_e2
    move-exception v0

    .line 744
    # getter for: Ldev/flexy/squarewidgets/Grid;->labelFailed:Z
    invoke-static {}, Ldev/flexy/squarewidgets/Grid;->access$600()Z

    move-result v1

    if-nez v1, :cond_f2

    .line 745
    const/4 v1, 0x1

    # setter for: Ldev/flexy/squarewidgets/Grid;->labelFailed:Z
    invoke-static {v1}, Ldev/flexy/squarewidgets/Grid;->access$602(Z)Z

    .line 746
    const-string v1, "1.33: widget name"

    invoke-static {v1, v0}, Ldev/flexy/squarewidgets/Entry;->access$100(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 749
    :cond_f2
    :goto_f2
    return-void
.end method
