.class final Ldev/flexy/squarewidgets/Grid$Tally;
.super Ljava/lang/Object;
.source "Grid.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/flexy/squarewidgets/Grid;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Tally"
.end annotation


# instance fields
.field count:I

.field final margins:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "[I>;"
        }
    .end annotation
.end field

.field tile:I

.field top:F


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 707
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 708
    const/4 v0, -0x1

    iput v0, p0, Ldev/flexy/squarewidgets/Grid$Tally;->tile:I

    .line 711
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldev/flexy/squarewidgets/Grid$Tally;->margins:Ljava/util/Map;

    return-void
.end method

.method synthetic constructor <init>(Ldev/flexy/squarewidgets/Grid$1;)V
    .registers 2

    .line 707
    invoke-direct {p0}, Ldev/flexy/squarewidgets/Grid$Tally;-><init>()V

    return-void
.end method


# virtual methods
.method add(IF)V
    .registers 5

    .line 720
    iget v0, p0, Ldev/flexy/squarewidgets/Grid$Tally;->count:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Ldev/flexy/squarewidgets/Grid$Tally;->count:I

    .line 721
    iput p2, p0, Ldev/flexy/squarewidgets/Grid$Tally;->top:F

    .line 722
    iget-object p2, p0, Ldev/flexy/squarewidgets/Grid$Tally;->margins:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [I

    .line 723
    if-nez p2, :cond_24

    iget-object p2, p0, Ldev/flexy/squarewidgets/Grid$Tally;->margins:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {v1}, [I

    move-result-object v0

    invoke-interface {p2, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2a

    .line 724
    :cond_24
    const/4 p1, 0x0

    aget v0, p2, p1

    add-int/2addr v0, v1

    aput v0, p2, p1

    .line 725
    :goto_2a
    return-void
.end method

.method copy(Ldev/flexy/squarewidgets/Grid$Tally;)V
    .registers 6

    .line 728
    iget v0, p1, Ldev/flexy/squarewidgets/Grid$Tally;->tile:I

    iput v0, p0, Ldev/flexy/squarewidgets/Grid$Tally;->tile:I

    .line 729
    iget v0, p1, Ldev/flexy/squarewidgets/Grid$Tally;->count:I

    iput v0, p0, Ldev/flexy/squarewidgets/Grid$Tally;->count:I

    .line 730
    iget v0, p1, Ldev/flexy/squarewidgets/Grid$Tally;->top:F

    iput v0, p0, Ldev/flexy/squarewidgets/Grid$Tally;->top:F

    .line 731
    iget-object v0, p0, Ldev/flexy/squarewidgets/Grid$Tally;->margins:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 732
    iget-object p1, p1, Ldev/flexy/squarewidgets/Grid$Tally;->margins:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1b
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_40

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 733
    iget-object v1, p0, Ldev/flexy/squarewidgets/Grid$Tally;->margins:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    const/4 v3, 0x0

    aget v0, v0, v3

    filled-new-array {v0}, [I

    move-result-object v0

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 734
    goto :goto_1b

    .line 735
    :cond_40
    return-void
.end method

.method icon()[F
    .registers 5

    .line 755
    iget v0, p0, Ldev/flexy/squarewidgets/Grid$Tally;->tile:I

    if-lez v0, :cond_2a

    iget v0, p0, Ldev/flexy/squarewidgets/Grid$Tally;->count:I

    if-nez v0, :cond_9

    goto :goto_2a

    .line 756
    :cond_9
    invoke-virtual {p0}, Ldev/flexy/squarewidgets/Grid$Tally;->margin()I

    move-result v0

    iget v1, p0, Ldev/flexy/squarewidgets/Grid$Tally;->tile:I

    div-int/lit8 v1, v1, 0x3

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 757
    iget v1, p0, Ldev/flexy/squarewidgets/Grid$Tally;->top:F

    int-to-float v0, v0

    add-float/2addr v1, v0

    iget v2, p0, Ldev/flexy/squarewidgets/Grid$Tally;->tile:I

    int-to-float v2, v2

    const/high16 v3, 0x40000000    # 2.0f

    mul-float/2addr v0, v3

    sub-float/2addr v2, v0

    const/4 v0, 0x2

    new-array v0, v0, [F

    const/4 v3, 0x0

    aput v1, v0, v3

    const/4 v1, 0x1

    aput v2, v0, v1

    return-object v0

    .line 755
    :cond_2a
    :goto_2a
    const/4 v0, 0x0

    return-object v0
.end method

.method margin()I
    .registers 8

    .line 739
    nop

    .line 740
    nop

    .line 741
    iget-object v0, p0, Ldev/flexy/squarewidgets/Grid$Tally;->margins:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, -0x1

    const/4 v2, 0x0

    move v3, v2

    :goto_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 742
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 743
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [I

    aget v4, v4, v2

    .line 744
    const/4 v6, 0x1

    if-gt v5, v6, :cond_31

    goto :goto_f

    .line 745
    :cond_31
    if-gt v4, v3, :cond_37

    if-ne v4, v3, :cond_3a

    if-ge v5, v1, :cond_3a

    .line 746
    :cond_37
    nop

    .line 747
    move v3, v4

    move v1, v5

    .line 749
    :cond_3a
    goto :goto_f

    .line 750
    :cond_3b
    if-ltz v1, :cond_3e

    goto :goto_49

    :cond_3e
    iget v0, p0, Ldev/flexy/squarewidgets/Grid$Tally;->tile:I

    int-to-float v0, v0

    const v1, 0x3d23d70a    # 0.04f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v1

    :goto_49
    return v1
.end method

.method restart(I)V
    .registers 2

    .line 714
    iput p1, p0, Ldev/flexy/squarewidgets/Grid$Tally;->tile:I

    .line 715
    const/4 p1, 0x0

    iput p1, p0, Ldev/flexy/squarewidgets/Grid$Tally;->count:I

    .line 716
    iget-object p1, p0, Ldev/flexy/squarewidgets/Grid$Tally;->margins:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->clear()V

    .line 717
    return-void
.end method
