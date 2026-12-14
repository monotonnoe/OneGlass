.class final Ldev/flexy/squarewidgets/Grid$State;
.super Ljava/lang/Object;
.source "Grid.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/flexy/squarewidgets/Grid;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "State"
.end annotation


# instance fields
.field ellipsize:Landroid/text/TextUtils$TruncateAt;

.field maxLines:I

.field oneUiPad:I

.field oneUiSize:F

.field pad:I

.field shadowColor:I

.field shadowDx:F

.field shadowDy:F

.field shadowRadius:F

.field size:F


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 729
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 731
    const/high16 v0, -0x80000000

    iput v0, p0, Ldev/flexy/squarewidgets/Grid$State;->pad:I

    return-void
.end method

.method synthetic constructor <init>(Ldev/flexy/squarewidgets/Grid$1;)V
    .registers 2

    .line 729
    invoke-direct {p0}, Ldev/flexy/squarewidgets/Grid$State;-><init>()V

    return-void
.end method
