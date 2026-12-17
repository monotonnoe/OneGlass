.class Ldev/flexy/controlcenter/ConnMenu;
.super Ldev/flexy/controlcenter/Panel;
.source "ConnMenu.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/flexy/controlcenter/ConnMenu$Model;,
        Ldev/flexy/controlcenter/ConnMenu$Row;
    }
.end annotation


# static fields
.field private static final AREA:Landroid/graphics/RectF;

.field private static final BAR:I = -0x535354

.field private static final BAR_FADE:F = 0.25f

.field private static final BAR_IN:F = 3.7f

.field private static final BAR_TIME:F = 1.0f

.field private static final BAR_W:F = 2.4f

.field private static final DEV_RADIUS:F = 32.0f

.field static final DEV_ROW:F = 60.6f

.field private static final DEV_SEP:F = 20.0f

.field private static final DEV_SUB:I = -0x70000001

.field private static final DEV_SUB_DOWN:F = 15.5f

.field static final DEV_TEXT_X:F = 29.7f

.field private static final DEV_TITLE_UP:F = 3.5f

.field private static final DROP_SQUEEZE:F = 0.23f

.field private static final DROP_TIME:F = 0.05f

.field private static final FADE_MATRIX:Landroid/graphics/Matrix;

.field private static final FADE_PAINT:Landroid/graphics/Paint;

.field private static final FADE_SHADER:Landroid/graphics/LinearGradient;

.field static final HEADER:I = 0x0

.field static final INFO:I = 0x3

.field static final ITEM:I = 0x1

.field private static final LINE:F = 22.0f

.field static final MAX_H:F = 525.0f

.field static final MAX_WIDTH:F = 300.0f

.field static final OPEN_DAMPING:F = 0.68f

.field static final OPEN_RESPONSE:F = 0.28f

.field private static final RIGHT:F = 16.0f

.field private static final RIGHT_OVER:F = 1.5f

.field static final SEPARATOR:I = 0x2


# instance fields
.field private final bar:Landroid/graphics/RectF;

.field private barT:F

.field private built:I

.field private cc:Ldev/flexy/controlcenter/CCView;

.field private curWidthPt:F

.field private devices:Z

.field private finger:Z

.field private final fitter:Ldev/flexy/controlcenter/ConnFit;

.field private fullPt:F

.field private final hl:Landroid/graphics/RectF;

.field private laidOut:Z

.field private maxScroll:F

.field private final model:Ldev/flexy/controlcenter/ConnMenu$Model;

.field private onDismiss:Ljava/lang/Runnable;

.field private onGone:Ljava/lang/Runnable;

.field private onOpen:Ljava/lang/Runnable;

.field private openT:F

.field private pressed:Ldev/flexy/controlcenter/ConnMenu$Row;

.field private final resize:Ldev/flexy/controlcenter/Glass$Spring;

.field final rows:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ldev/flexy/controlcenter/ConnMenu$Row;",
            ">;"
        }
    .end annotation
.end field

.field private scroll:F

.field private scrollSet:Z

.field private scrolling:Z

.field private slop:I

.field private final start:Landroid/graphics/RectF;

.field private swDown:Ldev/flexy/controlcenter/ConnMenu$Row;

.field private final target:Landroid/graphics/RectF;

.field private touchInside:Z

.field private touchScroll:F

.field private touchY:F

.field private upward:Z

.field private userScrolled:Z

.field private widthPt:F


# direct methods
.method static constructor <clinit>()V
    .registers 8

    .prologue
    const/4 v1, 0x0

    .line 198
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/ConnMenu;->AREA:Landroid/graphics/RectF;

    .line 200
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/ConnMenu;->FADE_MATRIX:Landroid/graphics/Matrix;

    .line 201
    new-instance v0, Landroid/graphics/LinearGradient;

    const/high16 v4, 0x3f800000    # 1.0f

    const/high16 v5, -0x1000000

    const/4 v6, 0x0

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v2, v1

    move v3, v1

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    sput-object v0, Ldev/flexy/controlcenter/ConnMenu;->FADE_SHADER:Landroid/graphics/LinearGradient;

    .line 204
    invoke-static {}, Ldev/flexy/controlcenter/ConnMenu;->fadePaint()Landroid/graphics/Paint;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/ConnMenu;->FADE_PAINT:Landroid/graphics/Paint;

    return-void
.end method

.method constructor <init>(Ldev/flexy/controlcenter/ConnMenu$Model;)V
    .registers 6

    .prologue
    const/high16 v1, 0x43730000    # 243.0f

    .line 214
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/Panel;-><init>(I)V

    .line 152
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/ConnMenu;->rows:Ljava/util/List;

    .line 155
    iput v1, p0, Ldev/flexy/controlcenter/ConnMenu;->widthPt:F

    .line 156
    iput v1, p0, Ldev/flexy/controlcenter/ConnMenu;->curWidthPt:F

    .line 157
    new-instance v0, Ldev/flexy/controlcenter/ConnFit;

    invoke-direct {v0}, Ldev/flexy/controlcenter/ConnFit;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/ConnMenu;->fitter:Ldev/flexy/controlcenter/ConnFit;

    .line 158
    const/high16 v0, -0x80000000

    iput v0, p0, Ldev/flexy/controlcenter/ConnMenu;->built:I

    .line 165
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/ConnMenu;->target:Landroid/graphics/RectF;

    .line 166
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/ConnMenu;->start:Landroid/graphics/RectF;

    .line 167
    new-instance v0, Ldev/flexy/controlcenter/Glass$Spring;

    const v1, 0x3f5c28f6    # 0.86f

    const v2, 0x3ea3d70a    # 0.32f

    invoke-static {v2}, Ldev/flexy/controlcenter/Style;->stiffness(F)F

    move-result v2

    const v3, 0x3b03126f    # 0.002f

    invoke-direct {v0, v1, v2, v3}, Ldev/flexy/controlcenter/Glass$Spring;-><init>(FFF)V

    iput-object v0, p0, Ldev/flexy/controlcenter/ConnMenu;->resize:Ldev/flexy/controlcenter/Glass$Spring;

    .line 169
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/ConnMenu;->hl:Landroid/graphics/RectF;

    .line 182
    const/4 v0, -0x1

    iput v0, p0, Ldev/flexy/controlcenter/ConnMenu;->slop:I

    .line 195
    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Ldev/flexy/controlcenter/ConnMenu;->barT:F

    .line 196
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/ConnMenu;->bar:Landroid/graphics/RectF;

    .line 215
    iput-object p1, p0, Ldev/flexy/controlcenter/ConnMenu;->model:Ldev/flexy/controlcenter/ConnMenu$Model;

    .line 216
    return-void
.end method

.method private add(I)Ldev/flexy/controlcenter/ConnMenu$Row;
    .registers 4

    .prologue
    .line 345
    new-instance v0, Ldev/flexy/controlcenter/ConnMenu$Row;

    invoke-direct {v0}, Ldev/flexy/controlcenter/ConnMenu$Row;-><init>()V

    .line 346
    iput p1, v0, Ldev/flexy/controlcenter/ConnMenu$Row;->kind:I

    .line 347
    iget-object v1, p0, Ldev/flexy/controlcenter/ConnMenu;->rows:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 348
    return-object v0
.end method

.method private drawBar(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FF)V
    .registers 14

    .prologue
    const v8, 0x4019999a    # 2.4f

    const/high16 v7, 0x40000000    # 2.0f

    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v6, 0x3f000000    # 0.5f

    const/4 v5, 0x0

    .line 683
    iget v0, p0, Ldev/flexy/controlcenter/ConnMenu;->barT:F

    cmpg-float v0, v0, v5

    if-ltz v0, :cond_1c

    iget v0, p0, Ldev/flexy/controlcenter/ConnMenu;->barT:F

    cmpl-float v0, v0, v2

    if-gez v0, :cond_1c

    iget v0, p0, Ldev/flexy/controlcenter/ConnMenu;->maxScroll:F

    cmpg-float v0, v0, v6

    if-gtz v0, :cond_1d

    .line 696
    :cond_1c
    :goto_1c
    return-void

    .line 684
    :cond_1d
    iget v0, p0, Ldev/flexy/controlcenter/ConnMenu;->barT:F

    const v1, 0x3dcccccd    # 0.1f

    div-float/2addr v0, v1

    invoke-static {v0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v0

    mul-float/2addr v0, p3

    iget v1, p0, Ldev/flexy/controlcenter/ConnMenu;->barT:F

    sub-float v1, v2, v1

    const/high16 v2, 0x3e800000    # 0.25f

    div-float/2addr v1, v2

    invoke-static {v1}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v1

    mul-float/2addr v0, v1

    .line 685
    const v1, 0x3b03126f    # 0.002f

    cmpg-float v1, v0, v1

    if-lez v1, :cond_1c

    .line 686
    iget-object v1, p0, Ldev/flexy/controlcenter/ConnMenu;->to:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    .line 687
    iget v2, p0, Ldev/flexy/controlcenter/ConnMenu;->maxScroll:F

    add-float/2addr v2, v1

    .line 688
    const/high16 v3, 0x40800000    # 4.0f

    div-float v3, v1, v3

    iget v4, p0, Ldev/flexy/controlcenter/ConnMenu;->toRadius:F

    mul-float/2addr v4, v6

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    .line 689
    mul-float v4, v7, v3

    sub-float v4, v1, v4

    .line 690
    cmpg-float v5, v4, v5

    if-lez v5, :cond_1c

    .line 691
    const/high16 v5, 0x41900000    # 18.0f

    mul-float/2addr v5, p4

    mul-float/2addr v1, v4

    div-float/2addr v1, v2

    invoke-static {v5, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 692
    iget-object v2, p0, Ldev/flexy/controlcenter/ConnMenu;->rect:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    add-float/2addr v2, v3

    sub-float v3, v4, v1

    iget v5, p0, Ldev/flexy/controlcenter/ConnMenu;->scroll:F

    iget v6, p0, Ldev/flexy/controlcenter/ConnMenu;->maxScroll:F

    div-float/2addr v5, v6

    mul-float/2addr v3, v5

    add-float/2addr v2, v3

    .line 693
    iget-object v3, p0, Ldev/flexy/controlcenter/ConnMenu;->rect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    const v5, 0x40c33334    # 6.1000004f

    mul-float/2addr v5, p4

    sub-float/2addr v3, v5

    .line 694
    iget-object v5, p0, Ldev/flexy/controlcenter/ConnMenu;->bar:Landroid/graphics/RectF;

    mul-float v6, v8, p4

    add-float/2addr v6, v3

    invoke-static {v1, v4}, Ljava/lang/Math;->min(FF)F

    move-result v1

    add-float/2addr v1, v2

    invoke-virtual {v5, v3, v2, v6, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 695
    iget-object v2, p0, Ldev/flexy/controlcenter/ConnMenu;->bar:Landroid/graphics/RectF;

    mul-float v1, v8, p4

    div-float v3, v1, v7

    const v1, -0x535354

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v4

    const/4 v5, 0x0

    move-object v0, p2

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Ldev/flexy/controlcenter/CCView;->fillRoundRect(Landroid/graphics/Canvas;Landroid/graphics/RectF;FIZ)V

    goto :goto_1c
.end method

.method private drawRows(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FF)V
    .registers 25

    .prologue
    .line 699
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/ConnMenu;->to:Landroid/graphics/RectF;

    iget v3, v2, Landroid/graphics/RectF;->left:F

    .line 700
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/ConnMenu;->to:Landroid/graphics/RectF;

    iget v5, v2, Landroid/graphics/RectF;->right:F

    .line 701
    const/4 v2, 0x0

    move/from16 v16, v2

    :goto_f
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/ConnMenu;->rows:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    move/from16 v0, v16

    if-ge v0, v2, :cond_2d0

    .line 702
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/ConnMenu;->rows:Ljava/util/List;

    move/from16 v0, v16

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/flexy/controlcenter/ConnMenu$Row;

    .line 703
    move-object/from16 v0, p0

    iget-object v4, v0, Ldev/flexy/controlcenter/ConnMenu;->to:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    iget v6, v2, Ldev/flexy/controlcenter/ConnMenu$Row;->top:F

    mul-float v6, v6, p4

    add-float/2addr v4, v6

    .line 704
    iget v6, v2, Ldev/flexy/controlcenter/ConnMenu$Row;->height:F

    mul-float v6, v6, p4

    add-float v17, v4, v6

    .line 705
    add-float v6, v4, v17

    const/high16 v7, 0x40000000    # 2.0f

    div-float v18, v6, v7

    .line 706
    iget v6, v2, Ldev/flexy/controlcenter/ConnMenu$Row;->kind:I

    const/4 v7, 0x2

    if-ne v6, v7, :cond_64

    .line 708
    const/high16 v2, 0x3f000000    # 0.5f

    sub-float v4, v18, v2

    const/high16 v2, 0x3f000000    # 0.5f

    add-float v6, v18, v2

    const v2, 0x26ffffff

    .line 709
    move/from16 v0, p3

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v2

    move-object/from16 v0, p2

    invoke-virtual {v0, v2}, Ldev/flexy/controlcenter/CCView;->flat(I)Landroid/graphics/Paint;

    move-result-object v7

    move-object/from16 v2, p1

    .line 708
    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 701
    :cond_5f
    :goto_5f
    add-int/lit8 v2, v16, 0x1

    move/from16 v16, v2

    goto :goto_f

    .line 712
    :cond_64
    move-object/from16 v0, p0

    iget-object v6, v0, Ldev/flexy/controlcenter/ConnMenu;->pressed:Ldev/flexy/controlcenter/ConnMenu$Row;

    if-ne v2, v6, :cond_a1

    iget-boolean v6, v2, Ldev/flexy/controlcenter/ConnMenu$Row;->enabled:Z

    if-eqz v6, :cond_a1

    .line 713
    const/high16 v6, 0x40c00000    # 6.0f

    mul-float v6, v6, p4

    .line 714
    move-object/from16 v0, p0

    iget-object v7, v0, Ldev/flexy/controlcenter/ConnMenu;->hl:Landroid/graphics/RectF;

    add-float v8, v3, v6

    const/high16 v9, 0x3f800000    # 1.0f

    mul-float v9, v9, p4

    add-float/2addr v4, v9

    sub-float v6, v5, v6

    const/high16 v9, 0x3f800000    # 1.0f

    mul-float v9, v9, p4

    sub-float v9, v17, v9

    invoke-virtual {v7, v8, v4, v6, v9}, Landroid/graphics/RectF;->set(FFFF)V

    .line 715
    move-object/from16 v0, p0

    iget-object v8, v0, Ldev/flexy/controlcenter/ConnMenu;->hl:Landroid/graphics/RectF;

    const/high16 v4, 0x41600000    # 14.0f

    mul-float v9, v4, p4

    const v4, 0x1fffffff

    move/from16 v0, p3

    invoke-static {v4, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v10

    const/4 v11, 0x1

    move-object/from16 v6, p2

    move-object/from16 v7, p1

    invoke-virtual/range {v6 .. v11}, Ldev/flexy/controlcenter/CCView;->fillRoundRect(Landroid/graphics/Canvas;Landroid/graphics/RectF;FIZ)V

    .line 717
    :cond_a1
    iget v4, v2, Ldev/flexy/controlcenter/ConnMenu$Row;->kind:I

    if-nez v4, :cond_230

    const/4 v4, 0x1

    .line 718
    :goto_a6
    iget v6, v2, Ldev/flexy/controlcenter/ConnMenu$Row;->kind:I

    const/4 v7, 0x3

    if-ne v6, v7, :cond_233

    const/4 v6, 0x1

    .line 719
    :goto_ac
    iget-boolean v7, v2, Ldev/flexy/controlcenter/ConnMenu$Row;->enabled:Z

    if-nez v7, :cond_b4

    if-nez v4, :cond_b4

    if-eqz v6, :cond_236

    :cond_b4
    const/high16 v7, 0x3f800000    # 1.0f

    :goto_b6
    mul-float v19, p3, v7

    .line 720
    const/4 v7, -0x1

    move/from16 v0, v19

    invoke-static {v7, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v14

    .line 721
    if-eqz v6, :cond_23b

    const v7, -0x66000001

    move/from16 v0, v19

    invoke-static {v7, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v13

    .line 724
    :goto_ca
    move-object/from16 v0, p0

    iget-boolean v7, v0, Ldev/flexy/controlcenter/ConnMenu;->devices:Z

    if-eqz v7, :cond_23e

    const/4 v7, 0x0

    .line 725
    :goto_d1
    move-object/from16 v0, p0

    iget-boolean v8, v0, Ldev/flexy/controlcenter/ConnMenu;->devices:Z

    if-nez v8, :cond_2d4

    if-nez v7, :cond_2d4

    iget-boolean v8, v2, Ldev/flexy/controlcenter/ConnMenu$Row;->checkLeft:Z

    if-eqz v8, :cond_2d4

    iget-boolean v8, v2, Ldev/flexy/controlcenter/ConnMenu$Row;->checked:Z

    if-eqz v8, :cond_2d4

    const-string v7, "checkmark"

    move-object v8, v7

    .line 726
    :goto_e4
    if-eqz v8, :cond_ff

    .line 727
    const v7, 0x421acccd    # 38.7f

    mul-float v7, v7, p4

    add-float v9, v3, v7

    invoke-static {v8}, Ldev/flexy/controlcenter/Menu;->iconBoxPt(Ljava/lang/String;)F

    move-result v7

    mul-float v11, v7, p4

    .line 728
    if-eqz v6, :cond_242

    move v12, v13

    :goto_f6
    move-object/from16 v6, p2

    move-object/from16 v7, p1

    move/from16 v10, v18

    .line 727
    invoke-virtual/range {v6 .. v12}, Ldev/flexy/controlcenter/CCView;->glyphPx(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 731
    :cond_ff
    const/high16 v6, 0x41800000    # 16.0f

    mul-float v6, v6, p4

    sub-float v7, v5, v6

    .line 732
    iget-object v6, v2, Ldev/flexy/controlcenter/ConnMenu$Row;->sw:Ldev/flexy/controlcenter/LiquidToggle;

    if-eqz v6, :cond_2d1

    .line 733
    iget-boolean v6, v2, Ldev/flexy/controlcenter/ConnMenu$Row;->enabled:Z

    if-eqz v6, :cond_245

    const/high16 v6, 0x3f800000    # 1.0f

    :goto_10f
    mul-float v6, v6, p3

    .line 734
    iget-object v8, v2, Ldev/flexy/controlcenter/ConnMenu$Row;->sw:Ldev/flexy/controlcenter/LiquidToggle;

    move/from16 v0, v18

    move/from16 v1, p4

    invoke-virtual {v8, v7, v0, v1}, Ldev/flexy/controlcenter/LiquidToggle;->layout(FFF)V

    .line 735
    iget-object v8, v2, Ldev/flexy/controlcenter/ConnMenu$Row;->sw:Ldev/flexy/controlcenter/LiquidToggle;

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    invoke-virtual {v8, v0, v1, v6}, Ldev/flexy/controlcenter/LiquidToggle;->draw(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V

    .line 736
    const/high16 v6, 0x42800000    # 64.0f

    mul-float v6, v6, p4

    const/high16 v8, 0x41200000    # 10.0f

    mul-float v8, v8, p4

    add-float/2addr v6, v8

    sub-float v6, v7, v6

    move v15, v6

    .line 738
    :goto_12f
    iget-boolean v6, v2, Ldev/flexy/controlcenter/ConnMenu$Row;->checkRight:Z

    if-nez v6, :cond_13d

    move-object/from16 v0, p0

    iget-boolean v6, v0, Ldev/flexy/controlcenter/ConnMenu;->devices:Z

    if-eqz v6, :cond_15a

    iget-boolean v6, v2, Ldev/flexy/controlcenter/ConnMenu$Row;->checkLeft:Z

    if-eqz v6, :cond_15a

    .line 739
    :cond_13d
    iget-boolean v6, v2, Ldev/flexy/controlcenter/ConnMenu$Row;->checked:Z

    if-eqz v6, :cond_155

    const-string v8, "checkmark"

    const/high16 v6, 0x41000000    # 8.0f

    mul-float v6, v6, p4

    sub-float v9, v15, v6

    const/high16 v11, 0x41800000    # 16.0f

    move-object/from16 v6, p2

    move-object/from16 v7, p1

    move/from16 v10, v18

    move v12, v14

    invoke-virtual/range {v6 .. v12}, Ldev/flexy/controlcenter/CCView;->glyph(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 740
    :cond_155
    const/high16 v6, 0x41d00000    # 26.0f

    mul-float v6, v6, p4

    sub-float/2addr v15, v6

    .line 742
    :cond_15a
    iget v6, v2, Ldev/flexy/controlcenter/ConnMenu$Row;->wifiLevel:I

    if-ltz v6, :cond_176

    .line 743
    const/high16 v6, 0x41100000    # 9.0f

    mul-float v6, v6, p4

    sub-float v8, v15, v6

    iget v10, v2, Ldev/flexy/controlcenter/ConnMenu$Row;->wifiLevel:I

    move-object/from16 v6, p1

    move-object/from16 v7, p2

    move/from16 v9, v18

    move/from16 v11, v19

    invoke-static/range {v6 .. v11}, Ldev/flexy/controlcenter/ConnMenu;->drawWifiLevel(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FFIF)V

    .line 744
    const/high16 v6, 0x41b00000    # 22.0f

    mul-float v6, v6, p4

    sub-float/2addr v15, v6

    .line 746
    :cond_176
    iget-boolean v6, v2, Ldev/flexy/controlcenter/ConnMenu$Row;->lock:Z

    if-eqz v6, :cond_195

    .line 747
    const-string v8, "conn.lock"

    const/high16 v6, 0x40d00000    # 6.5f

    mul-float v6, v6, p4

    sub-float v9, v15, v6

    const/high16 v6, 0x41700000    # 15.0f

    mul-float v11, v6, p4

    move-object/from16 v6, p2

    move-object/from16 v7, p1

    move/from16 v10, v18

    move v12, v14

    invoke-virtual/range {v6 .. v12}, Ldev/flexy/controlcenter/CCView;->glyphPx(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 748
    const/high16 v6, 0x41980000    # 19.0f

    mul-float v6, v6, p4

    sub-float/2addr v15, v6

    .line 750
    :cond_195
    iget-object v6, v2, Ldev/flexy/controlcenter/ConnMenu$Row;->trailText:Ljava/lang/String;

    if-eqz v6, :cond_1c7

    .line 751
    const/high16 v6, 0x41700000    # 15.0f

    const/16 v7, 0x190

    const v8, -0x66000001

    .line 752
    move/from16 v0, v19

    invoke-static {v8, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v8

    .line 751
    move-object/from16 v0, p2

    invoke-virtual {v0, v6, v7, v8}, Ldev/flexy/controlcenter/CCView;->text(FII)Landroid/text/TextPaint;

    move-result-object v6

    .line 753
    iget-object v7, v2, Ldev/flexy/controlcenter/ConnMenu$Row;->trailText:Ljava/lang/String;

    invoke-virtual {v6, v7}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v7

    .line 754
    iget-object v8, v2, Ldev/flexy/controlcenter/ConnMenu$Row;->trailText:Ljava/lang/String;

    sub-float v9, v15, v7

    const/high16 v10, 0x40b00000    # 5.5f

    mul-float v10, v10, p4

    add-float v10, v10, v18

    move-object/from16 v0, p1

    invoke-virtual {v0, v8, v9, v10, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 755
    const/high16 v6, 0x41000000    # 8.0f

    mul-float v6, v6, p4

    add-float/2addr v6, v7

    sub-float/2addr v15, v6

    .line 757
    :cond_1c7
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/ConnMenu;->textX()F

    move-result v6

    mul-float v6, v6, p4

    add-float v9, v3, v6

    .line 758
    sub-float v14, v15, v9

    .line 759
    if-eqz v4, :cond_24a

    const/16 v12, 0x258

    .line 760
    :goto_1d5
    move-object/from16 v0, p0

    iget-boolean v6, v0, Ldev/flexy/controlcenter/ConnMenu;->devices:Z

    if-eqz v6, :cond_24d

    iget-object v6, v2, Ldev/flexy/controlcenter/ConnMenu$Row;->subtitle:Ljava/lang/String;

    if-eqz v6, :cond_24d

    .line 763
    iget-object v8, v2, Ldev/flexy/controlcenter/ConnMenu$Row;->title:Ljava/lang/String;

    const/high16 v6, 0x40600000    # 3.5f

    mul-float v6, v6, p4

    sub-float v10, v18, v6

    const/high16 v11, 0x41880000    # 17.0f

    const/16 v12, 0x190

    const/4 v15, 0x1

    move-object/from16 v6, p2

    move-object/from16 v7, p1

    invoke-virtual/range {v6 .. v15}, Ldev/flexy/controlcenter/CCView;->drawText(Landroid/graphics/Canvas;Ljava/lang/CharSequence;FFFIIFZ)F

    .line 765
    iget-object v8, v2, Ldev/flexy/controlcenter/ConnMenu$Row;->subtitle:Ljava/lang/String;

    const/high16 v2, 0x41780000    # 15.5f

    mul-float v2, v2, p4

    add-float v10, v18, v2

    const/high16 v11, 0x41500000    # 13.0f

    const/16 v12, 0x190

    const v2, -0x70000001

    .line 766
    move/from16 v0, v19

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v13

    const/4 v15, 0x1

    move-object/from16 v6, p2

    move-object/from16 v7, p1

    .line 765
    invoke-virtual/range {v6 .. v15}, Ldev/flexy/controlcenter/CCView;->drawText(Landroid/graphics/Canvas;Ljava/lang/CharSequence;FFFIIFZ)F

    .line 783
    :goto_210
    if-eqz v4, :cond_5f

    .line 784
    const/high16 v2, 0x3f000000    # 0.5f

    sub-float v4, v17, v2

    const/high16 v2, 0x3f000000    # 0.5f

    add-float v6, v17, v2

    const v2, 0x26ffffff

    .line 785
    move/from16 v0, p3

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v2

    move-object/from16 v0, p2

    invoke-virtual {v0, v2}, Ldev/flexy/controlcenter/CCView;->flat(I)Landroid/graphics/Paint;

    move-result-object v7

    move-object/from16 v2, p1

    .line 784
    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_5f

    .line 717
    :cond_230
    const/4 v4, 0x0

    goto/16 :goto_a6

    .line 718
    :cond_233
    const/4 v6, 0x0

    goto/16 :goto_ac

    .line 719
    :cond_236
    const v7, 0x3ecccccd    # 0.4f

    goto/16 :goto_b6

    :cond_23b
    move v13, v14

    .line 721
    goto/16 :goto_ca

    .line 724
    :cond_23e
    iget-object v7, v2, Ldev/flexy/controlcenter/ConnMenu$Row;->glyph:Ljava/lang/String;

    goto/16 :goto_d1

    :cond_242
    move v12, v14

    .line 728
    goto/16 :goto_f6

    .line 733
    :cond_245
    const v6, 0x3ecccccd    # 0.4f

    goto/16 :goto_10f

    .line 759
    :cond_24a
    const/16 v12, 0x190

    goto :goto_1d5

    .line 767
    :cond_24d
    iget-object v6, v2, Ldev/flexy/controlcenter/ConnMenu$Row;->subtitle:Ljava/lang/String;

    if-eqz v6, :cond_283

    .line 768
    iget-object v8, v2, Ldev/flexy/controlcenter/ConnMenu$Row;->title:Ljava/lang/String;

    const/high16 v6, 0x40000000    # 2.0f

    mul-float v6, v6, p4

    sub-float v10, v18, v6

    const/high16 v11, 0x41880000    # 17.0f

    const/16 v12, 0x190

    const/4 v15, 0x1

    move-object/from16 v6, p2

    move-object/from16 v7, p1

    invoke-virtual/range {v6 .. v15}, Ldev/flexy/controlcenter/CCView;->drawText(Landroid/graphics/Canvas;Ljava/lang/CharSequence;FFFIIFZ)F

    .line 770
    iget-object v8, v2, Ldev/flexy/controlcenter/ConnMenu$Row;->subtitle:Ljava/lang/String;

    const/high16 v2, 0x41700000    # 15.0f

    mul-float v2, v2, p4

    add-float v10, v18, v2

    const/high16 v11, 0x41500000    # 13.0f

    const/16 v12, 0x190

    const v2, -0x66000001

    .line 771
    move/from16 v0, v19

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v13

    const/4 v15, 0x1

    move-object/from16 v6, p2

    move-object/from16 v7, p1

    .line 770
    invoke-virtual/range {v6 .. v15}, Ldev/flexy/controlcenter/CCView;->drawText(Landroid/graphics/Canvas;Ljava/lang/CharSequence;FFFIIFZ)F

    goto :goto_210

    .line 772
    :cond_283
    iget-object v6, v2, Ldev/flexy/controlcenter/ConnMenu$Row;->line2:Ljava/lang/String;

    if-eqz v6, :cond_2b5

    .line 774
    const/high16 v6, 0x41300000    # 11.0f

    mul-float v19, v6, p4

    .line 775
    iget-object v8, v2, Ldev/flexy/controlcenter/ConnMenu$Row;->line1:Ljava/lang/String;

    const/high16 v6, 0x40c00000    # 6.0f

    mul-float v6, v6, p4

    add-float v6, v6, v18

    sub-float v10, v6, v19

    const/high16 v11, 0x41880000    # 17.0f

    const/4 v15, 0x1

    move-object/from16 v6, p2

    move-object/from16 v7, p1

    invoke-virtual/range {v6 .. v15}, Ldev/flexy/controlcenter/CCView;->drawText(Landroid/graphics/Canvas;Ljava/lang/CharSequence;FFFIIFZ)F

    .line 777
    iget-object v8, v2, Ldev/flexy/controlcenter/ConnMenu$Row;->line2:Ljava/lang/String;

    const/high16 v2, 0x40c00000    # 6.0f

    mul-float v2, v2, p4

    add-float v2, v2, v18

    add-float v10, v2, v19

    const/high16 v11, 0x41880000    # 17.0f

    const/4 v15, 0x1

    move-object/from16 v6, p2

    move-object/from16 v7, p1

    invoke-virtual/range {v6 .. v15}, Ldev/flexy/controlcenter/CCView;->drawText(Landroid/graphics/Canvas;Ljava/lang/CharSequence;FFFIIFZ)F

    goto/16 :goto_210

    .line 780
    :cond_2b5
    iget-object v6, v2, Ldev/flexy/controlcenter/ConnMenu$Row;->line1:Ljava/lang/String;

    if-eqz v6, :cond_2cd

    iget-object v8, v2, Ldev/flexy/controlcenter/ConnMenu$Row;->line1:Ljava/lang/String;

    :goto_2bb
    const/high16 v2, 0x40c00000    # 6.0f

    mul-float v2, v2, p4

    add-float v10, v18, v2

    const/high16 v11, 0x41880000    # 17.0f

    const/4 v15, 0x1

    move-object/from16 v6, p2

    move-object/from16 v7, p1

    invoke-virtual/range {v6 .. v15}, Ldev/flexy/controlcenter/CCView;->drawText(Landroid/graphics/Canvas;Ljava/lang/CharSequence;FFFIIFZ)F

    goto/16 :goto_210

    :cond_2cd
    iget-object v8, v2, Ldev/flexy/controlcenter/ConnMenu$Row;->title:Ljava/lang/String;

    goto :goto_2bb

    .line 788
    :cond_2d0
    return-void

    :cond_2d1
    move v15, v7

    goto/16 :goto_12f

    :cond_2d4
    move-object v8, v7

    goto/16 :goto_e4
.end method

.method static drawWifiLevel(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FFIF)V
    .registers 14

    .prologue
    const/4 v7, -0x1

    .line 811
    const/high16 v0, 0x41980000    # 19.0f

    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v1

    mul-float v5, v0, v1

    .line 812
    const/4 v0, 0x3

    if-lt p4, v0, :cond_1a

    .line 813
    const-string v2, "conn.wifi"

    invoke-static {v7, p5}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v6

    move-object v0, p1

    move-object v1, p0

    move v3, p2

    move v4, p3

    invoke-virtual/range {v0 .. v6}, Ldev/flexy/controlcenter/CCView;->glyphPx(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 819
    :goto_19
    return-void

    .line 816
    :cond_1a
    const-string v2, "conn.wifi"

    const v0, 0x3e99999a    # 0.3f

    mul-float/2addr v0, p5

    invoke-static {v7, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v6

    move-object v0, p1

    move-object v1, p0

    move v3, p2

    move v4, p3

    invoke-virtual/range {v0 .. v6}, Ldev/flexy/controlcenter/CCView;->glyphPx(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 817
    const/4 v0, 0x2

    if-lt p4, v0, :cond_3c

    const-string v2, "wifi.2"

    .line 818
    :goto_30
    invoke-static {v7, p5}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v6

    move-object v0, p1

    move-object v1, p0

    move v3, p2

    move v4, p3

    .line 817
    invoke-virtual/range {v0 .. v6}, Ldev/flexy/controlcenter/CCView;->glyphPx(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    goto :goto_19

    :cond_3c
    const-string v2, "wifi.1"

    goto :goto_30
.end method

.method private droplet()V
    .registers 11

    .prologue
    const/high16 v9, 0x3f000000    # 0.5f

    const/4 v5, 0x0

    const/high16 v8, 0x40000000    # 2.0f

    const/high16 v4, 0x3f800000    # 1.0f

    .line 616
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnMenu;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    iget v3, v0, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    .line 617
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnMenu;->from:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v1

    .line 618
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnMenu;->to:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v2

    .line 621
    iget-boolean v0, p0, Ldev/flexy/controlcenter/ConnMenu;->closing:Z

    if-nez v0, :cond_9f

    .line 622
    invoke-static {v5, v3}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 623
    cmpg-float v5, v0, v4

    if-gtz v5, :cond_98

    float-to-double v6, v0

    invoke-static {v6, v7}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v6

    double-to-float v5, v6

    mul-float/2addr v0, v5

    .line 624
    :goto_2a
    const v5, 0x3e6b851f    # 0.23f

    iget v6, p0, Ldev/flexy/controlcenter/ConnMenu;->openT:F

    const v7, 0x3d4ccccd    # 0.05f

    div-float/2addr v6, v7

    invoke-static {v6}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v6

    mul-float/2addr v5, v6

    .line 625
    invoke-static {v0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v6

    sub-float v6, v4, v6

    mul-float/2addr v5, v6

    sub-float v5, v4, v5

    .line 626
    mul-float v6, v1, v5

    mul-float/2addr v1, v5

    sub-float v1, v2, v1

    mul-float/2addr v1, v0

    add-float/2addr v1, v6

    .line 633
    :goto_48
    iget-object v2, p0, Ldev/flexy/controlcenter/ConnMenu;->from:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    iget-object v5, p0, Ldev/flexy/controlcenter/ConnMenu;->to:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->centerX()F

    move-result v5

    iget-object v6, p0, Ldev/flexy/controlcenter/ConnMenu;->from:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->centerX()F

    move-result v6

    sub-float/2addr v5, v6

    mul-float/2addr v0, v5

    add-float v5, v2, v0

    .line 634
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnMenu;->from:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    iget-object v2, p0, Ldev/flexy/controlcenter/ConnMenu;->to:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    iget-object v6, p0, Ldev/flexy/controlcenter/ConnMenu;->from:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->top:F

    sub-float/2addr v2, v6

    mul-float/2addr v2, v3

    add-float/2addr v2, v0

    .line 635
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnMenu;->from:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    iget-object v6, p0, Ldev/flexy/controlcenter/ConnMenu;->to:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->bottom:F

    iget-object v7, p0, Ldev/flexy/controlcenter/ConnMenu;->from:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v6, v7

    mul-float/2addr v3, v6

    add-float/2addr v0, v3

    .line 636
    cmpl-float v3, v1, v4

    if-gez v3, :cond_b2

    move v3, v4

    .line 637
    :goto_81
    sub-float v1, v0, v2

    cmpl-float v1, v1, v4

    if-gez v1, :cond_b0

    .line 638
    add-float/2addr v0, v2

    div-float/2addr v0, v8

    .line 639
    sub-float v1, v0, v9

    .line 640
    add-float/2addr v0, v9

    .line 642
    :goto_8c
    iget-object v2, p0, Ldev/flexy/controlcenter/ConnMenu;->rect:Landroid/graphics/RectF;

    div-float v4, v3, v8

    sub-float v4, v5, v4

    div-float/2addr v3, v8

    add-float/2addr v3, v5

    invoke-virtual {v2, v4, v1, v3, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 643
    return-void

    .line 623
    :cond_98
    const v5, 0x3e4ccccd    # 0.2f

    sub-float/2addr v0, v4

    mul-float/2addr v0, v5

    add-float/2addr v0, v4

    goto :goto_2a

    .line 629
    :cond_9f
    invoke-static {v3}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v0

    sub-float v0, v4, v0

    .line 630
    sub-float/2addr v2, v1

    invoke-static {v5, v3}, Ljava/lang/Math;->max(FF)F

    move-result v5

    mul-float/2addr v2, v5

    add-float/2addr v1, v2

    .line 631
    mul-float/2addr v0, v0

    sub-float v0, v4, v0

    goto :goto_48

    :cond_b0
    move v1, v2

    goto :goto_8c

    :cond_b2
    move v3, v1

    goto :goto_81
.end method

.method private static eq(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 3

    .prologue
    .line 472
    if-nez p0, :cond_8

    if-nez p1, :cond_6

    const/4 v0, 0x1

    :goto_5
    return v0

    :cond_6
    const/4 v0, 0x0

    goto :goto_5

    :cond_8
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    goto :goto_5
.end method

.method private fadeEdge(Landroid/graphics/Canvas;FF)V
    .registers 10

    .prologue
    .line 792
    sget-object v0, Ldev/flexy/controlcenter/ConnMenu;->FADE_MATRIX:Landroid/graphics/Matrix;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1, p3}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 793
    sget-object v0, Ldev/flexy/controlcenter/ConnMenu;->FADE_MATRIX:Landroid/graphics/Matrix;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p2}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 794
    sget-object v0, Ldev/flexy/controlcenter/ConnMenu;->FADE_SHADER:Landroid/graphics/LinearGradient;

    sget-object v1, Ldev/flexy/controlcenter/ConnMenu;->FADE_MATRIX:Landroid/graphics/Matrix;

    invoke-virtual {v0, v1}, Landroid/graphics/LinearGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 795
    sget-object v0, Ldev/flexy/controlcenter/ConnMenu;->FADE_PAINT:Landroid/graphics/Paint;

    sget-object v1, Ldev/flexy/controlcenter/ConnMenu;->FADE_SHADER:Landroid/graphics/LinearGradient;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 796
    add-float v0, p2, p3

    invoke-static {p2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 797
    add-float v0, p2, p3

    invoke-static {p2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 798
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnMenu;->rect:Landroid/graphics/RectF;

    iget v1, v0, Landroid/graphics/RectF;->left:F

    iget-object v0, p0, Ldev/flexy/controlcenter/ConnMenu;->rect:Landroid/graphics/RectF;

    iget v3, v0, Landroid/graphics/RectF;->right:F

    sget-object v5, Ldev/flexy/controlcenter/ConnMenu;->FADE_PAINT:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 799
    return-void
.end method

.method private static fadePaint()Landroid/graphics/Paint;
    .registers 3

    .prologue
    .line 207
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    .line 208
    new-instance v1, Landroid/graphics/PorterDuffXfermode;

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->DST_OUT:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 210
    return-object v0
.end method

.method private heightPt()F
    .registers 3

    .prologue
    .line 476
    iget v0, p0, Ldev/flexy/controlcenter/ConnMenu;->fullPt:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_a

    iget v0, p0, Ldev/flexy/controlcenter/ConnMenu;->fullPt:F

    :goto_9
    return v0

    :cond_a
    const/high16 v0, 0x41a80000    # 21.0f

    goto :goto_9
.end method

.method private static isOn(Ldev/flexy/controlcenter/ConnMenu$Row;)Z
    .registers 3

    .prologue
    const/4 v0, 0x0

    .line 803
    :try_start_1
    iget-object v1, p0, Ldev/flexy/controlcenter/ConnMenu$Row;->switchOn:Ldev/flexy/controlcenter/Fn$Bool;

    if-eqz v1, :cond_e

    iget-object v1, p0, Ldev/flexy/controlcenter/ConnMenu$Row;->switchOn:Ldev/flexy/controlcenter/Fn$Bool;

    invoke-interface {v1}, Ldev/flexy/controlcenter/Fn$Bool;->get()Z
    :try_end_a
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_a} :catch_f

    move-result v1

    if-eqz v1, :cond_e

    const/4 v0, 0x1

    .line 805
    :cond_e
    :goto_e
    return v0

    .line 804
    :catch_f
    move-exception v1

    goto :goto_e
.end method

.method private measure()V
    .registers 15

    .prologue
    const/4 v13, -0x1

    const/high16 v11, 0x43960000    # 300.0f

    const/high16 v12, 0x41800000    # 16.0f

    const/high16 v3, 0x41880000    # 17.0f

    .line 434
    iget-object v1, p0, Ldev/flexy/controlcenter/ConnMenu;->cc:Ldev/flexy/controlcenter/CCView;

    .line 435
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnMenu;->rows:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_23

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/ConnMenu$Row;

    .line 436
    iget-object v4, v0, Ldev/flexy/controlcenter/ConnMenu$Row;->title:Ljava/lang/String;

    iput-object v4, v0, Ldev/flexy/controlcenter/ConnMenu$Row;->line1:Ljava/lang/String;

    .line 437
    const/4 v4, 0x0

    iput-object v4, v0, Ldev/flexy/controlcenter/ConnMenu$Row;->line2:Ljava/lang/String;

    goto :goto_f

    .line 439
    :cond_23
    iget v0, p0, Ldev/flexy/controlcenter/ConnMenu;->widthPt:F

    iput v0, p0, Ldev/flexy/controlcenter/ConnMenu;->curWidthPt:F

    .line 440
    if-nez v1, :cond_2a

    .line 469
    :cond_29
    return-void

    .line 441
    :cond_2a
    invoke-virtual {v1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v9

    .line 442
    iget v0, p0, Ldev/flexy/controlcenter/ConnMenu;->widthPt:F

    .line 443
    invoke-direct {p0}, Ldev/flexy/controlcenter/ConnMenu;->textX()F

    move-result v10

    .line 444
    iget-object v2, p0, Ldev/flexy/controlcenter/ConnMenu;->rows:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move v2, v0

    :cond_3b
    :goto_3b
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_9f

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/ConnMenu$Row;

    .line 445
    invoke-static {v0}, Ldev/flexy/controlcenter/ConnMenu;->sized(Ldev/flexy/controlcenter/ConnMenu$Row;)Z

    move-result v4

    if-eqz v4, :cond_3b

    .line 446
    invoke-direct {p0, v1, v0}, Ldev/flexy/controlcenter/ConnMenu;->trailPt(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/ConnMenu$Row;)F

    move-result v6

    .line 447
    invoke-static {v0}, Ldev/flexy/controlcenter/ConnMenu;->weight(Ldev/flexy/controlcenter/ConnMenu$Row;)I

    move-result v4

    invoke-virtual {v1, v3, v4, v13}, Ldev/flexy/controlcenter/CCView;->text(FII)Landroid/text/TextPaint;

    move-result-object v4

    iget-object v7, v0, Ldev/flexy/controlcenter/ConnMenu$Row;->title:Ljava/lang/String;

    invoke-virtual {v4, v7}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v4

    div-float/2addr v4, v9

    .line 448
    iget-object v7, v0, Ldev/flexy/controlcenter/ConnMenu$Row;->subtitle:Ljava/lang/String;

    if-eqz v7, :cond_77

    .line 449
    const/high16 v7, 0x41500000    # 13.0f

    const/16 v8, 0x190

    .line 450
    invoke-virtual {v1, v7, v8, v13}, Ldev/flexy/controlcenter/CCView;->text(FII)Landroid/text/TextPaint;

    move-result-object v7

    iget-object v8, v0, Ldev/flexy/controlcenter/ConnMenu$Row;->subtitle:Ljava/lang/String;

    invoke-virtual {v7, v8}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v7

    div-float/2addr v7, v9

    .line 449
    invoke-static {v4, v7}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 452
    :cond_77
    add-float/2addr v4, v10

    add-float/2addr v4, v12

    add-float/2addr v4, v6

    .line 453
    cmpg-float v7, v4, v11

    if-gtz v7, :cond_84

    .line 454
    invoke-static {v2, v4}, Ljava/lang/Math;->max(FF)F

    move-result v0

    :goto_82
    move v2, v0

    .line 460
    goto :goto_3b

    .line 455
    :cond_84
    iget-object v4, v0, Ldev/flexy/controlcenter/ConnMenu$Row;->subtitle:Ljava/lang/String;

    if-nez v4, :cond_e7

    .line 457
    iget-object v4, v0, Ldev/flexy/controlcenter/ConnMenu$Row;->title:Ljava/lang/String;

    invoke-static {v0}, Ldev/flexy/controlcenter/ConnMenu;->weight(Ldev/flexy/controlcenter/ConnMenu$Row;)I

    move-result v0

    invoke-static {v1, v4, v3, v0}, Ldev/flexy/controlcenter/ConnFit;->widestWord(Ldev/flexy/controlcenter/CCView;Ljava/lang/String;FI)F

    move-result v0

    div-float/2addr v0, v9

    .line 458
    add-float/2addr v0, v10

    add-float/2addr v0, v12

    add-float/2addr v0, v6

    invoke-static {v11, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    goto :goto_82

    .line 461
    :cond_9f
    invoke-static {v2, v11}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/ConnMenu;->curWidthPt:F

    .line 462
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnMenu;->rows:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_ab
    :goto_ab
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_29

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Ldev/flexy/controlcenter/ConnMenu$Row;

    .line 463
    invoke-static {v8}, Ldev/flexy/controlcenter/ConnMenu;->sized(Ldev/flexy/controlcenter/ConnMenu$Row;)Z

    move-result v0

    if-eqz v0, :cond_ab

    iget-object v0, v8, Ldev/flexy/controlcenter/ConnMenu$Row;->subtitle:Ljava/lang/String;

    if-nez v0, :cond_ab

    .line 464
    iget v0, p0, Ldev/flexy/controlcenter/ConnMenu;->curWidthPt:F

    sub-float/2addr v0, v10

    sub-float/2addr v0, v12

    invoke-direct {p0, v1, v8}, Ldev/flexy/controlcenter/ConnMenu;->trailPt(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/ConnMenu$Row;)F

    move-result v2

    sub-float/2addr v0, v2

    mul-float v6, v0, v9

    .line 465
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnMenu;->fitter:Ldev/flexy/controlcenter/ConnFit;

    iget-object v2, v8, Ldev/flexy/controlcenter/ConnMenu$Row;->title:Ljava/lang/String;

    invoke-static {v8}, Ldev/flexy/controlcenter/ConnMenu;->weight(Ldev/flexy/controlcenter/ConnMenu$Row;)I

    move-result v5

    const/4 v7, 0x1

    move v4, v3

    invoke-virtual/range {v0 .. v7}, Ldev/flexy/controlcenter/ConnFit;->fit(Ldev/flexy/controlcenter/CCView;Ljava/lang/String;FFIFZ)Z

    .line 466
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnMenu;->fitter:Ldev/flexy/controlcenter/ConnFit;

    iget-object v0, v0, Ldev/flexy/controlcenter/ConnFit;->line1:Ljava/lang/String;

    iput-object v0, v8, Ldev/flexy/controlcenter/ConnMenu$Row;->line1:Ljava/lang/String;

    .line 467
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnMenu;->fitter:Ldev/flexy/controlcenter/ConnFit;

    iget-object v0, v0, Ldev/flexy/controlcenter/ConnFit;->line2:Ljava/lang/String;

    iput-object v0, v8, Ldev/flexy/controlcenter/ConnMenu$Row;->line2:Ljava/lang/String;

    goto :goto_ab

    :cond_e7
    move v0, v2

    goto :goto_82
.end method

.method private place(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;)V
    .registers 19

    .prologue
    .line 506
    invoke-virtual/range {p1 .. p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v4

    .line 507
    sget-object v1, Ldev/flexy/controlcenter/ConnMenu;->AREA:Landroid/graphics/RectF;

    move-object/from16 v0, p1

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/CCView;->contentArea(Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object v9

    .line 508
    invoke-virtual/range {p1 .. p1}, Ldev/flexy/controlcenter/CCView;->landscape()Z

    move-result v8

    .line 509
    move-object/from16 v0, p0

    iget v1, v0, Ldev/flexy/controlcenter/ConnMenu;->curWidthPt:F

    mul-float v10, v1, v4

    .line 510
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/ConnMenu;->heightPt()F

    move-result v1

    mul-float v2, v1, v4

    .line 512
    if-eqz v8, :cond_fe

    invoke-virtual {v9}, Landroid/graphics/RectF;->height()F

    move-result v1

    .line 513
    :goto_22
    const/high16 v3, 0x42240000    # 41.0f

    mul-float/2addr v3, v4

    invoke-static {v3, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->min(FF)F

    move-result v11

    .line 514
    move-object/from16 v0, p0

    iget v1, v0, Ldev/flexy/controlcenter/ConnMenu;->maxScroll:F

    .line 515
    move-object/from16 v0, p0

    iget v3, v0, Ldev/flexy/controlcenter/ConnMenu;->scroll:F

    const/high16 v5, 0x3f000000    # 0.5f

    sub-float/2addr v1, v5

    cmpl-float v1, v3, v1

    if-ltz v1, :cond_10c

    const/4 v1, 0x1

    .line 517
    :goto_3d
    const/4 v3, 0x0

    sub-float/2addr v2, v11

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    move-object/from16 v0, p0

    iput v2, v0, Ldev/flexy/controlcenter/ConnMenu;->maxScroll:F

    .line 518
    const/4 v2, 0x0

    move-object/from16 v0, p1

    invoke-virtual {v0, v2}, Ldev/flexy/controlcenter/CCView;->sx(F)F

    move-result v2

    .line 519
    invoke-virtual/range {p1 .. p1}, Ldev/flexy/controlcenter/CCView;->screenWidth()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v4

    move-object/from16 v0, p1

    invoke-virtual {v0, v3}, Ldev/flexy/controlcenter/CCView;->sx(F)F

    move-result v3

    .line 520
    const/4 v5, 0x0

    move-object/from16 v0, p1

    invoke-virtual {v0, v5}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v5

    .line 521
    invoke-virtual/range {p1 .. p1}, Ldev/flexy/controlcenter/CCView;->screenHeight()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v6, v4

    move-object/from16 v0, p1

    invoke-virtual {v0, v6}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v12

    .line 522
    add-float/2addr v2, v3

    const/high16 v3, 0x40000000    # 2.0f

    div-float v7, v2, v3

    .line 523
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/ConnMenu;->from:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_10f

    const/4 v2, 0x0

    .line 526
    :goto_7d
    iget v6, v9, Landroid/graphics/RectF;->top:F

    .line 527
    iget v13, v9, Landroid/graphics/RectF;->bottom:F

    .line 528
    const/4 v3, 0x0

    .line 529
    if-eqz v2, :cond_8e

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v14

    const/high16 v15, 0x40000000    # 2.0f

    cmpg-float v14, v14, v15

    if-gtz v14, :cond_11c

    .line 530
    :cond_8e
    const/high16 v2, 0x40000000    # 2.0f

    div-float v2, v10, v2

    sub-float/2addr v7, v2

    .line 531
    if-eqz v8, :cond_115

    invoke-virtual {v9}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    :goto_99
    const/high16 v4, 0x40000000    # 2.0f

    div-float v4, v11, v4

    sub-float v4, v2, v4

    move v5, v3

    move v8, v7

    .line 551
    :goto_a1
    add-float v2, v4, v11

    cmpl-float v2, v2, v13

    if-lez v2, :cond_18c

    sub-float v2, v13, v11

    .line 552
    :goto_a9
    cmpg-float v3, v2, v6

    if-gez v3, :cond_189

    .line 553
    :goto_ad
    iget v2, v9, Landroid/graphics/RectF;->left:F

    iget v3, v9, Landroid/graphics/RectF;->right:F

    sub-float/2addr v3, v10

    invoke-static {v3, v8}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 554
    add-float v3, v2, v10

    add-float v4, v6, v11

    move-object/from16 v0, p2

    invoke-virtual {v0, v2, v6, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 555
    move-object/from16 v0, p0

    iput-boolean v5, v0, Ldev/flexy/controlcenter/ConnMenu;->upward:Z

    .line 558
    move-object/from16 v0, p0

    iget-boolean v2, v0, Ldev/flexy/controlcenter/ConnMenu;->upward:Z

    if-eqz v2, :cond_e3

    move-object/from16 v0, p0

    iget-boolean v2, v0, Ldev/flexy/controlcenter/ConnMenu;->userScrolled:Z

    if-nez v2, :cond_e3

    move-object/from16 v0, p0

    iget-boolean v2, v0, Ldev/flexy/controlcenter/ConnMenu;->scrollSet:Z

    if-eqz v2, :cond_db

    if-eqz v1, :cond_e3

    :cond_db
    move-object/from16 v0, p0

    iget v1, v0, Ldev/flexy/controlcenter/ConnMenu;->maxScroll:F

    move-object/from16 v0, p0

    iput v1, v0, Ldev/flexy/controlcenter/ConnMenu;->scroll:F

    .line 559
    :cond_e3
    const/4 v1, 0x1

    move-object/from16 v0, p0

    iput-boolean v1, v0, Ldev/flexy/controlcenter/ConnMenu;->scrollSet:Z

    .line 560
    const/4 v1, 0x0

    move-object/from16 v0, p0

    iget v2, v0, Ldev/flexy/controlcenter/ConnMenu;->maxScroll:F

    move-object/from16 v0, p0

    iget v3, v0, Ldev/flexy/controlcenter/ConnMenu;->scroll:F

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    move-object/from16 v0, p0

    iput v1, v0, Ldev/flexy/controlcenter/ConnMenu;->scroll:F

    .line 561
    return-void

    .line 512
    :cond_fe
    invoke-virtual {v9}, Landroid/graphics/RectF;->height()F

    move-result v1

    const v3, 0x44034000    # 525.0f

    mul-float/2addr v3, v4

    invoke-static {v1, v3}, Ljava/lang/Math;->min(FF)F

    move-result v1

    goto/16 :goto_22

    .line 515
    :cond_10c
    const/4 v1, 0x0

    goto/16 :goto_3d

    .line 523
    :cond_10f
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/ConnMenu;->from:Landroid/graphics/RectF;

    goto/16 :goto_7d

    .line 531
    :cond_115
    add-float v2, v5, v12

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v2, v4

    goto/16 :goto_99

    .line 533
    :cond_11c
    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    const/high16 v5, 0x3f800000    # 1.0f

    add-float/2addr v5, v7

    cmpl-float v3, v3, v5

    if-lez v3, :cond_164

    const/4 v3, 0x1

    move v7, v3

    .line 535
    :goto_129
    if-eqz v7, :cond_167

    iget v3, v2, Landroid/graphics/RectF;->right:F

    const/high16 v5, 0x3fc00000    # 1.5f

    mul-float/2addr v5, v4

    add-float/2addr v3, v5

    sub-float/2addr v3, v10

    .line 536
    :goto_132
    iget v5, v2, Landroid/graphics/RectF;->bottom:F

    const/high16 v12, 0x41000000    # 8.0f

    mul-float/2addr v12, v4

    add-float/2addr v5, v12

    sub-float/2addr v5, v11

    .line 537
    iget v12, v2, Landroid/graphics/RectF;->top:F

    const/high16 v14, 0x40c00000    # 6.0f

    mul-float/2addr v4, v14

    sub-float v4, v12, v4

    .line 538
    if-eqz v8, :cond_174

    .line 540
    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    invoke-virtual {v9}, Landroid/graphics/RectF;->centerY()F

    move-result v7

    cmpg-float v2, v2, v7

    if-gez v2, :cond_16c

    add-float v2, v4, v11

    cmpg-float v2, v2, v13

    if-gtz v2, :cond_16a

    move v2, v4

    :goto_155
    move v7, v2

    .line 549
    :goto_156
    const/high16 v2, 0x3f000000    # 0.5f

    sub-float v2, v4, v2

    cmpg-float v2, v7, v2

    if-gez v2, :cond_187

    const/4 v2, 0x1

    :goto_15f
    move v5, v2

    move v4, v7

    move v8, v3

    goto/16 :goto_a1

    .line 533
    :cond_164
    const/4 v3, 0x0

    move v7, v3

    goto :goto_129

    .line 535
    :cond_167
    iget v3, v2, Landroid/graphics/RectF;->left:F

    goto :goto_132

    :cond_16a
    move v2, v5

    .line 540
    goto :goto_155

    .line 541
    :cond_16c
    cmpl-float v2, v5, v6

    if-ltz v2, :cond_172

    :goto_170
    move v7, v5

    goto :goto_156

    :cond_172
    move v5, v4

    goto :goto_170

    .line 542
    :cond_174
    if-eqz v7, :cond_17e

    .line 545
    cmpl-float v2, v5, v6

    if-ltz v2, :cond_17c

    :goto_17a
    move v7, v5

    goto :goto_156

    :cond_17c
    move v5, v6

    goto :goto_17a

    .line 547
    :cond_17e
    add-float v2, v4, v11

    cmpg-float v2, v2, v13

    if-gtz v2, :cond_185

    move v5, v4

    :cond_185
    move v7, v5

    goto :goto_156

    .line 549
    :cond_187
    const/4 v2, 0x0

    goto :goto_15f

    :cond_189
    move v6, v2

    goto/16 :goto_ad

    :cond_18c
    move v2, v4

    goto/16 :goto_a9
.end method

.method private rebuild()V
    .registers 10

    .prologue
    const/high16 v2, 0x41280000    # 10.5f

    const/4 v8, 0x0

    .line 368
    sget v0, Ldev/flexy/controlcenter/ConnState;->version:I

    iput v0, p0, Ldev/flexy/controlcenter/ConnMenu;->built:I

    .line 369
    new-instance v3, Ljava/util/ArrayList;

    iget-object v0, p0, Ldev/flexy/controlcenter/ConnMenu;->rows:Ljava/util/List;

    invoke-direct {v3, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 370
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnMenu;->rows:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 372
    :try_start_13
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnMenu;->model:Ldev/flexy/controlcenter/ConnMenu$Model;

    invoke-interface {v0, p0}, Ldev/flexy/controlcenter/ConnMenu$Model;->build(Ldev/flexy/controlcenter/ConnMenu;)V
    :try_end_18
    .catch Ljava/lang/Throwable; {:try_start_13 .. :try_end_18} :catch_5a

    .line 377
    :goto_18
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnMenu;->rows:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_1e
    :goto_1e
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_61

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/ConnMenu$Row;

    .line 378
    iget-object v1, v0, Ldev/flexy/controlcenter/ConnMenu$Row;->sw:Ldev/flexy/controlcenter/LiquidToggle;

    if-eqz v1, :cond_1e

    .line 379
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_32
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1e

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/flexy/controlcenter/ConnMenu$Row;

    .line 380
    iget-object v6, v1, Ldev/flexy/controlcenter/ConnMenu$Row;->sw:Ldev/flexy/controlcenter/LiquidToggle;

    if-eqz v6, :cond_32

    iget v6, v1, Ldev/flexy/controlcenter/ConnMenu$Row;->kind:I

    iget v7, v0, Ldev/flexy/controlcenter/ConnMenu$Row;->kind:I

    if-ne v6, v7, :cond_32

    iget-object v6, v1, Ldev/flexy/controlcenter/ConnMenu$Row;->title:Ljava/lang/String;

    iget-object v7, v0, Ldev/flexy/controlcenter/ConnMenu$Row;->title:Ljava/lang/String;

    invoke-static {v6, v7}, Ldev/flexy/controlcenter/ConnMenu;->eq(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_32

    .line 381
    iget-object v0, v0, Ldev/flexy/controlcenter/ConnMenu$Row;->sw:Ldev/flexy/controlcenter/LiquidToggle;

    iget-object v1, v1, Ldev/flexy/controlcenter/ConnMenu$Row;->sw:Ldev/flexy/controlcenter/LiquidToggle;

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/LiquidToggle;->takeFrom(Ldev/flexy/controlcenter/LiquidToggle;)V

    goto :goto_1e

    .line 373
    :catch_5a
    move-exception v0

    .line 374
    const-string v1, "conn menu"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_18

    .line 386
    :cond_61
    iput-object v8, p0, Ldev/flexy/controlcenter/ConnMenu;->swDown:Ldev/flexy/controlcenter/ConnMenu$Row;

    .line 387
    iput-object v8, p0, Ldev/flexy/controlcenter/ConnMenu;->pressed:Ldev/flexy/controlcenter/ConnMenu$Row;

    .line 389
    :try_start_65
    invoke-direct {p0}, Ldev/flexy/controlcenter/ConnMenu;->measure()V
    :try_end_68
    .catch Ljava/lang/Throwable; {:try_start_65 .. :try_end_68} :catch_8a

    .line 399
    :cond_68
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnMenu;->rows:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move v1, v2

    :goto_6f
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_ad

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/ConnMenu$Row;

    .line 400
    iput v1, v0, Ldev/flexy/controlcenter/ConnMenu$Row;->top:F

    .line 401
    iget-boolean v4, p0, Ldev/flexy/controlcenter/ConnMenu;->devices:Z

    invoke-virtual {v0, v4}, Ldev/flexy/controlcenter/ConnMenu$Row;->heightPt(Z)F

    move-result v4

    iput v4, v0, Ldev/flexy/controlcenter/ConnMenu$Row;->height:F

    .line 402
    iget v0, v0, Ldev/flexy/controlcenter/ConnMenu$Row;->height:F

    add-float/2addr v0, v1

    move v1, v0

    .line 403
    goto :goto_6f

    .line 390
    :catch_8a
    move-exception v0

    .line 391
    const-string v1, "conn: menu measure"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/ConnRefl;->once(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 392
    iget v0, p0, Ldev/flexy/controlcenter/ConnMenu;->widthPt:F

    iput v0, p0, Ldev/flexy/controlcenter/ConnMenu;->curWidthPt:F

    .line 393
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnMenu;->rows:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_9a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_68

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/ConnMenu$Row;

    .line 394
    iget-object v3, v0, Ldev/flexy/controlcenter/ConnMenu$Row;->title:Ljava/lang/String;

    iput-object v3, v0, Ldev/flexy/controlcenter/ConnMenu$Row;->line1:Ljava/lang/String;

    .line 395
    iput-object v8, v0, Ldev/flexy/controlcenter/ConnMenu$Row;->line2:Ljava/lang/String;

    goto :goto_9a

    .line 404
    :cond_ad
    add-float v0, v1, v2

    iput v0, p0, Ldev/flexy/controlcenter/ConnMenu;->fullPt:F

    .line 405
    return-void
.end method

.method private rowAt(FF)Ldev/flexy/controlcenter/ConnMenu$Row;
    .registers 10

    .prologue
    const/4 v2, 0x0

    .line 824
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnMenu;->cc:Ldev/flexy/controlcenter/CCView;

    if-eqz v0, :cond_d

    iget-object v0, p0, Ldev/flexy/controlcenter/ConnMenu;->rect:Landroid/graphics/RectF;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-nez v0, :cond_f

    :cond_d
    move-object v0, v2

    .line 835
    :goto_e
    return-object v0

    .line 825
    :cond_f
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnMenu;->cc:Ldev/flexy/controlcenter/CCView;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v3

    .line 828
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnMenu;->rect:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    sub-float v1, p2, v0

    iget v0, p0, Ldev/flexy/controlcenter/ConnMenu;->maxScroll:F

    const/high16 v4, 0x3f000000    # 0.5f

    cmpl-float v0, v0, v4

    if-lez v0, :cond_41

    iget v0, p0, Ldev/flexy/controlcenter/ConnMenu;->scroll:F

    :goto_25
    add-float v4, v1, v0

    .line 829
    const/4 v0, 0x0

    move v1, v0

    :goto_29
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnMenu;->rows:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_53

    .line 830
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnMenu;->rows:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/ConnMenu$Row;

    .line 831
    iget-boolean v5, v0, Ldev/flexy/controlcenter/ConnMenu$Row;->enabled:Z

    if-nez v5, :cond_43

    .line 829
    :cond_3d
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_29

    .line 828
    :cond_41
    const/4 v0, 0x0

    goto :goto_25

    .line 832
    :cond_43
    iget v5, v0, Ldev/flexy/controlcenter/ConnMenu$Row;->top:F

    mul-float/2addr v5, v3

    .line 833
    cmpl-float v6, v4, v5

    if-ltz v6, :cond_3d

    iget v6, v0, Ldev/flexy/controlcenter/ConnMenu$Row;->height:F

    mul-float/2addr v6, v3

    add-float/2addr v5, v6

    cmpg-float v5, v4, v5

    if-gez v5, :cond_3d

    goto :goto_e

    :cond_53
    move-object v0, v2

    .line 835
    goto :goto_e
.end method

.method private run(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/ConnMenu$Row;)V
    .registers 6

    .prologue
    .line 975
    iget-boolean v0, p2, Ldev/flexy/controlcenter/ConnMenu$Row;->stays:Z

    if-nez v0, :cond_7

    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/ConnMenu;->close(Ldev/flexy/controlcenter/CCView;)V

    .line 977
    :cond_7
    iget-object v0, p2, Ldev/flexy/controlcenter/ConnMenu$Row;->sw:Ldev/flexy/controlcenter/LiquidToggle;

    if-eqz v0, :cond_17

    iget-object v1, p2, Ldev/flexy/controlcenter/ConnMenu$Row;->sw:Ldev/flexy/controlcenter/LiquidToggle;

    invoke-static {p2}, Ldev/flexy/controlcenter/ConnMenu;->isOn(Ldev/flexy/controlcenter/ConnMenu$Row;)Z

    move-result v0

    if-nez v0, :cond_20

    const/4 v0, 0x1

    :goto_14
    invoke-virtual {v1, v0}, Ldev/flexy/controlcenter/LiquidToggle;->flip(Z)V

    .line 979
    :cond_17
    :try_start_17
    iget-object v0, p2, Ldev/flexy/controlcenter/ConnMenu$Row;->action:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_1c
    .catch Ljava/lang/Throwable; {:try_start_17 .. :try_end_1c} :catch_22

    .line 983
    :goto_1c
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->refreshAll()V

    .line 984
    return-void

    .line 977
    :cond_20
    const/4 v0, 0x0

    goto :goto_14

    .line 980
    :catch_22
    move-exception v0

    .line 981
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "conn menu "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p2, Ldev/flexy/controlcenter/ConnMenu$Row;->title:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_1c
.end method

.method private static sized(Ldev/flexy/controlcenter/ConnMenu$Row;)Z
    .registers 3

    .prologue
    .line 409
    iget v0, p0, Ldev/flexy/controlcenter/ConnMenu$Row;->kind:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_f

    iget-object v0, p0, Ldev/flexy/controlcenter/ConnMenu$Row;->title:Ljava/lang/String;

    if-eqz v0, :cond_f

    iget-boolean v0, p0, Ldev/flexy/controlcenter/ConnMenu$Row;->oneLine:Z

    if-nez v0, :cond_f

    const/4 v0, 0x1

    :goto_e
    return v0

    :cond_f
    const/4 v0, 0x0

    goto :goto_e
.end method

.method private switchTouch(Ldev/flexy/controlcenter/CCView;IFF)Z
    .registers 13

    .prologue
    const/4 v6, 0x0

    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 925
    iget-object v2, p0, Ldev/flexy/controlcenter/ConnMenu;->rect:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    iget-object v3, p0, Ldev/flexy/controlcenter/ConnMenu;->to:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    sub-float/2addr v2, v3

    sub-float v3, p3, v2

    .line 926
    iget-object v2, p0, Ldev/flexy/controlcenter/ConnMenu;->rect:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    iget-object v4, p0, Ldev/flexy/controlcenter/ConnMenu;->to:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    sub-float/2addr v2, v4

    sub-float v4, p4, v2

    iget v2, p0, Ldev/flexy/controlcenter/ConnMenu;->maxScroll:F

    const/high16 v5, 0x3f000000    # 0.5f

    cmpl-float v2, v2, v5

    if-lez v2, :cond_4d

    iget v2, p0, Ldev/flexy/controlcenter/ConnMenu;->scroll:F

    :goto_23
    add-float/2addr v2, v4

    .line 927
    if-nez p2, :cond_51

    .line 928
    iput-object v6, p0, Ldev/flexy/controlcenter/ConnMenu;->swDown:Ldev/flexy/controlcenter/ConnMenu$Row;

    .line 929
    invoke-direct {p0, p3, p4}, Ldev/flexy/controlcenter/ConnMenu;->rowAt(FF)Ldev/flexy/controlcenter/ConnMenu$Row;

    move-result-object v4

    .line 930
    if-eqz v4, :cond_4f

    iget-object v5, v4, Ldev/flexy/controlcenter/ConnMenu$Row;->sw:Ldev/flexy/controlcenter/LiquidToggle;

    if-eqz v5, :cond_4f

    iget-boolean v5, v4, Ldev/flexy/controlcenter/ConnMenu$Row;->enabled:Z

    if-eqz v5, :cond_4f

    iget-object v5, v4, Ldev/flexy/controlcenter/ConnMenu$Row;->sw:Ldev/flexy/controlcenter/LiquidToggle;

    invoke-virtual {v5, v3, v2}, Ldev/flexy/controlcenter/LiquidToggle;->hit(FF)Z

    move-result v2

    if-eqz v2, :cond_4f

    .line 931
    iput-object v4, p0, Ldev/flexy/controlcenter/ConnMenu;->swDown:Ldev/flexy/controlcenter/ConnMenu$Row;

    .line 932
    iput-object v6, p0, Ldev/flexy/controlcenter/ConnMenu;->pressed:Ldev/flexy/controlcenter/ConnMenu$Row;

    .line 933
    iput-boolean v1, p0, Ldev/flexy/controlcenter/ConnMenu;->finger:Z

    .line 934
    iget-object v0, v4, Ldev/flexy/controlcenter/ConnMenu$Row;->sw:Ldev/flexy/controlcenter/LiquidToggle;

    invoke-virtual {v0, v3}, Ldev/flexy/controlcenter/LiquidToggle;->down(F)V

    .line 935
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    .line 971
    :goto_4c
    return v1

    .line 926
    :cond_4d
    const/4 v2, 0x0

    goto :goto_23

    :cond_4f
    move v1, v0

    .line 938
    goto :goto_4c

    .line 940
    :cond_51
    iget-object v4, p0, Ldev/flexy/controlcenter/ConnMenu;->swDown:Ldev/flexy/controlcenter/ConnMenu$Row;

    .line 941
    if-nez v4, :cond_57

    move v1, v0

    goto :goto_4c

    .line 942
    :cond_57
    packed-switch p2, :pswitch_data_cc

    .line 970
    :cond_5a
    :goto_5a
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    goto :goto_4c

    .line 944
    :pswitch_5e
    iget-object v2, v4, Ldev/flexy/controlcenter/ConnMenu$Row;->sw:Ldev/flexy/controlcenter/LiquidToggle;

    iget v0, p0, Ldev/flexy/controlcenter/ConnMenu;->slop:I

    if-lez v0, :cond_6b

    iget v0, p0, Ldev/flexy/controlcenter/ConnMenu;->slop:I

    int-to-float v0, v0

    :goto_67
    invoke-virtual {v2, v3, v0}, Ldev/flexy/controlcenter/LiquidToggle;->move(FF)V

    goto :goto_5a

    :cond_6b
    const/high16 v0, 0x41000000    # 8.0f

    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v4

    mul-float/2addr v0, v4

    goto :goto_67

    .line 947
    :pswitch_73
    iput-object v6, p0, Ldev/flexy/controlcenter/ConnMenu;->swDown:Ldev/flexy/controlcenter/ConnMenu$Row;

    .line 948
    iput-boolean v0, p0, Ldev/flexy/controlcenter/ConnMenu;->finger:Z

    .line 949
    iput-boolean v0, p0, Ldev/flexy/controlcenter/ConnMenu;->touchInside:Z

    .line 950
    iget-object v5, v4, Ldev/flexy/controlcenter/ConnMenu$Row;->sw:Ldev/flexy/controlcenter/LiquidToggle;

    invoke-static {v4}, Ldev/flexy/controlcenter/ConnMenu;->isOn(Ldev/flexy/controlcenter/ConnMenu$Row;)Z

    move-result v6

    iget-object v7, v4, Ldev/flexy/controlcenter/ConnMenu$Row;->sw:Ldev/flexy/controlcenter/LiquidToggle;

    invoke-virtual {v7, v3, v2}, Ldev/flexy/controlcenter/LiquidToggle;->hit(FF)Z

    move-result v2

    invoke-virtual {v5, v6, v2}, Ldev/flexy/controlcenter/LiquidToggle;->up(ZZ)I

    move-result v2

    .line 951
    if-ltz v2, :cond_5a

    if-ne v2, v1, :cond_8e

    move v0, v1

    :cond_8e
    invoke-static {v4}, Ldev/flexy/controlcenter/ConnMenu;->isOn(Ldev/flexy/controlcenter/ConnMenu$Row;)Z

    move-result v2

    if-eq v0, v2, :cond_5a

    iget-object v0, v4, Ldev/flexy/controlcenter/ConnMenu$Row;->action:Ljava/lang/Runnable;

    if-eqz v0, :cond_5a

    .line 953
    :try_start_98
    iget-object v0, v4, Ldev/flexy/controlcenter/ConnMenu$Row;->action:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_9d
    .catch Ljava/lang/Throwable; {:try_start_98 .. :try_end_9d} :catch_a1

    .line 957
    :goto_9d
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->refreshAll()V

    goto :goto_5a

    .line 954
    :catch_a1
    move-exception v0

    .line 955
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "conn menu "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v4, Ldev/flexy/controlcenter/ConnMenu$Row;->title:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_9d

    .line 962
    :pswitch_bb
    iput-object v6, p0, Ldev/flexy/controlcenter/ConnMenu;->swDown:Ldev/flexy/controlcenter/ConnMenu$Row;

    .line 963
    iput-boolean v0, p0, Ldev/flexy/controlcenter/ConnMenu;->finger:Z

    .line 964
    iput-boolean v0, p0, Ldev/flexy/controlcenter/ConnMenu;->touchInside:Z

    .line 965
    iget-object v0, v4, Ldev/flexy/controlcenter/ConnMenu$Row;->sw:Ldev/flexy/controlcenter/LiquidToggle;

    invoke-static {v4}, Ldev/flexy/controlcenter/ConnMenu;->isOn(Ldev/flexy/controlcenter/ConnMenu$Row;)Z

    move-result v2

    invoke-virtual {v0, v2}, Ldev/flexy/controlcenter/LiquidToggle;->cancel(Z)V

    goto :goto_5a

    .line 942
    nop

    :pswitch_data_cc
    .packed-switch 0x1
        :pswitch_73
        :pswitch_5e
        :pswitch_bb
    .end packed-switch
.end method

.method private textX()F
    .registers 2

    .prologue
    .line 267
    iget-boolean v0, p0, Ldev/flexy/controlcenter/ConnMenu;->devices:Z

    if-eqz v0, :cond_8

    const v0, 0x41ed999a    # 29.7f

    :goto_7
    return v0

    :cond_8
    const v0, 0x427acccd    # 62.7f

    goto :goto_7
.end method

.method private trailPt(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/ConnMenu$Row;)F
    .registers 7

    .prologue
    .line 418
    const/4 v0, 0x0

    .line 419
    iget-object v1, p2, Ldev/flexy/controlcenter/ConnMenu$Row;->sw:Ldev/flexy/controlcenter/LiquidToggle;

    if-eqz v1, :cond_8

    const/high16 v1, 0x42940000    # 74.0f

    add-float/2addr v0, v1

    .line 420
    :cond_8
    iget-boolean v1, p2, Ldev/flexy/controlcenter/ConnMenu$Row;->checkRight:Z

    if-nez v1, :cond_14

    iget-boolean v1, p0, Ldev/flexy/controlcenter/ConnMenu;->devices:Z

    if-eqz v1, :cond_17

    iget-boolean v1, p2, Ldev/flexy/controlcenter/ConnMenu$Row;->checkLeft:Z

    if-eqz v1, :cond_17

    :cond_14
    const/high16 v1, 0x41d00000    # 26.0f

    add-float/2addr v0, v1

    .line 421
    :cond_17
    iget v1, p2, Ldev/flexy/controlcenter/ConnMenu$Row;->wifiLevel:I

    if-ltz v1, :cond_1e

    const/high16 v1, 0x41b00000    # 22.0f

    add-float/2addr v0, v1

    .line 422
    :cond_1e
    iget-boolean v1, p2, Ldev/flexy/controlcenter/ConnMenu$Row;->lock:Z

    if-eqz v1, :cond_25

    const/high16 v1, 0x41980000    # 19.0f

    add-float/2addr v0, v1

    .line 423
    :cond_25
    iget-object v1, p2, Ldev/flexy/controlcenter/ConnMenu$Row;->trailText:Ljava/lang/String;

    if-eqz v1, :cond_41

    .line 424
    const/high16 v1, 0x41700000    # 15.0f

    const/16 v2, 0x190

    const/4 v3, -0x1

    invoke-virtual {p1, v1, v2, v3}, Ldev/flexy/controlcenter/CCView;->text(FII)Landroid/text/TextPaint;

    move-result-object v1

    iget-object v2, p2, Ldev/flexy/controlcenter/ConnMenu$Row;->trailText:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v1

    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v2

    div-float/2addr v1, v2

    const/high16 v2, 0x41000000    # 8.0f

    add-float/2addr v1, v2

    add-float/2addr v0, v1

    .line 426
    :cond_41
    return v0
.end method

.method private static weight(Ldev/flexy/controlcenter/ConnMenu$Row;)I
    .registers 2

    .prologue
    .line 413
    iget v0, p0, Ldev/flexy/controlcenter/ConnMenu$Row;->kind:I

    if-nez v0, :cond_7

    const/16 v0, 0x258

    :goto_6
    return v0

    :cond_7
    const/16 v0, 0x190

    goto :goto_6
.end method


# virtual methods
.method contentAlpha()F
    .registers 3

    .prologue
    .line 286
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnMenu;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    iget v0, v0, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    .line 287
    iget-boolean v1, p0, Ldev/flexy/controlcenter/ConnMenu;->closing:Z

    if-eqz v1, :cond_13

    const/high16 v1, 0x3f400000    # 0.75f

    sub-float/2addr v0, v1

    const/high16 v1, 0x3e800000    # 0.25f

    div-float/2addr v0, v1

    invoke-static {v0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v0

    :goto_12
    return v0

    :cond_13
    const v1, 0x3eb33333    # 0.35f

    sub-float/2addr v0, v1

    const v1, 0x3ee66666    # 0.45f

    div-float/2addr v0, v1

    invoke-static {v0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v0

    goto :goto_12
.end method

.method devices()Ldev/flexy/controlcenter/ConnMenu;
    .registers 2

    .prologue
    .line 261
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/flexy/controlcenter/ConnMenu;->devices:Z

    .line 262
    return-object p0
.end method

.method dismiss()V
    .registers 2

    .prologue
    .line 298
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnMenu;->cc:Ldev/flexy/controlcenter/CCView;

    if-eqz v0, :cond_9

    iget-object v0, p0, Ldev/flexy/controlcenter/ConnMenu;->cc:Ldev/flexy/controlcenter/CCView;

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/ConnMenu;->close(Ldev/flexy/controlcenter/CCView;)V

    .line 299
    :cond_9
    return-void
.end method

.method drawContent(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    .registers 14

    .prologue
    const/4 v2, 0x0

    const/high16 v9, 0x3f000000    # 0.5f

    .line 649
    invoke-virtual {p2}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v4

    .line 650
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnMenu;->rect:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    iget-object v1, p0, Ldev/flexy/controlcenter/ConnMenu;->to:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    sub-float v5, v0, v1

    .line 651
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnMenu;->rect:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    iget-object v1, p0, Ldev/flexy/controlcenter/ConnMenu;->to:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    sub-float v6, v0, v1

    .line 654
    iget v7, p0, Ldev/flexy/controlcenter/ConnMenu;->maxScroll:F

    .line 655
    cmpl-float v0, v7, v9

    if-lez v0, :cond_74

    const/4 v0, 0x1

    move v3, v0

    .line 656
    :goto_23
    if-eqz v3, :cond_77

    iget-object v0, p0, Ldev/flexy/controlcenter/ConnMenu;->rect:Landroid/graphics/RectF;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->saveLayer(Landroid/graphics/RectF;Landroid/graphics/Paint;)I

    move-result v0

    .line 657
    :goto_2c
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v8

    .line 658
    if-eqz v3, :cond_79

    iget v1, p0, Ldev/flexy/controlcenter/ConnMenu;->scroll:F

    :goto_34
    sub-float v1, v6, v1

    invoke-virtual {p1, v5, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 660
    if-eqz v3, :cond_3d

    iget v2, p0, Ldev/flexy/controlcenter/ConnMenu;->scroll:F

    :cond_3d
    sub-float v1, v6, v2

    invoke-virtual {p2, v5, v1}, Ldev/flexy/controlcenter/CCView;->glassTranslate(FF)V

    .line 662
    :try_start_42
    invoke-direct {p0, p1, p2, p3, v4}, Ldev/flexy/controlcenter/ConnMenu;->drawRows(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FF)V
    :try_end_45
    .catchall {:try_start_42 .. :try_end_45} :catchall_7b

    .line 664
    invoke-virtual {p2}, Ldev/flexy/controlcenter/CCView;->glassTranslateEnd()V

    .line 666
    invoke-virtual {p1, v8}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 667
    if-ltz v0, :cond_73

    .line 669
    const/high16 v1, 0x41400000    # 12.0f

    mul-float/2addr v1, v4

    .line 670
    iget v2, p0, Ldev/flexy/controlcenter/ConnMenu;->scroll:F

    cmpl-float v2, v2, v9

    if-lez v2, :cond_5d

    iget-object v2, p0, Ldev/flexy/controlcenter/ConnMenu;->rect:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    invoke-direct {p0, p1, v2, v1}, Ldev/flexy/controlcenter/ConnMenu;->fadeEdge(Landroid/graphics/Canvas;FF)V

    .line 671
    :cond_5d
    iget v2, p0, Ldev/flexy/controlcenter/ConnMenu;->scroll:F

    sub-float v3, v7, v9

    cmpg-float v2, v2, v3

    if-gez v2, :cond_6d

    iget-object v2, p0, Ldev/flexy/controlcenter/ConnMenu;->rect:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->bottom:F

    neg-float v1, v1

    invoke-direct {p0, p1, v2, v1}, Ldev/flexy/controlcenter/ConnMenu;->fadeEdge(Landroid/graphics/Canvas;FF)V

    .line 672
    :cond_6d
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 673
    invoke-direct {p0, p1, p2, p3, v4}, Ldev/flexy/controlcenter/ConnMenu;->drawBar(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FF)V

    .line 675
    :cond_73
    return-void

    .line 655
    :cond_74
    const/4 v0, 0x0

    move v3, v0

    goto :goto_23

    .line 656
    :cond_77
    const/4 v0, -0x1

    goto :goto_2c

    :cond_79
    move v1, v2

    .line 658
    goto :goto_34

    .line 664
    :catchall_7b
    move-exception v0

    invoke-virtual {p2}, Ldev/flexy/controlcenter/CCView;->glassTranslateEnd()V

    .line 665
    throw v0
.end method

.method fitRows(F)I
    .registers 5

    .prologue
    .line 357
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnMenu;->cc:Ldev/flexy/controlcenter/CCView;

    if-nez v0, :cond_7

    const/16 v0, 0x8

    .line 361
    :goto_6
    return v0

    .line 358
    :cond_7
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnMenu;->cc:Ldev/flexy/controlcenter/CCView;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v0

    .line 359
    iget-object v1, p0, Ldev/flexy/controlcenter/ConnMenu;->cc:Ldev/flexy/controlcenter/CCView;

    sget-object v2, Ldev/flexy/controlcenter/ConnMenu;->AREA:Landroid/graphics/RectF;

    invoke-virtual {v1, v2}, Ldev/flexy/controlcenter/CCView;->contentArea(Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    div-float v0, v1, v0

    .line 360
    const/high16 v1, 0x41a80000    # 21.0f

    sub-float/2addr v0, v1

    sub-float/2addr v0, p1

    .line 361
    const/4 v1, 0x1

    const/high16 v2, 0x42240000    # 41.0f

    div-float/2addr v0, v2

    float-to-int v0, v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    goto :goto_6
.end method

.method from(Landroid/graphics/RectF;F)Ldev/flexy/controlcenter/ConnMenu;
    .registers 3

    .prologue
    .line 232
    invoke-super {p0, p1, p2}, Ldev/flexy/controlcenter/Panel;->from(Landroid/graphics/RectF;F)Ldev/flexy/controlcenter/Panel;

    .line 233
    return-object p0
.end method

.method from(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;)Ldev/flexy/controlcenter/ConnMenu;
    .registers 3

    .prologue
    .line 220
    invoke-super {p0, p1, p2}, Ldev/flexy/controlcenter/Panel;->from(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;)Ldev/flexy/controlcenter/Panel;

    .line 221
    return-object p0
.end method

.method bridge synthetic from(Landroid/graphics/RectF;F)Ldev/flexy/controlcenter/Panel;
    .registers 4

    .prologue
    .line 55
    invoke-virtual {p0, p1, p2}, Ldev/flexy/controlcenter/ConnMenu;->from(Landroid/graphics/RectF;F)Ldev/flexy/controlcenter/ConnMenu;

    move-result-object v0

    return-object v0
.end method

.method bridge synthetic from(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;)Ldev/flexy/controlcenter/Panel;
    .registers 4

    .prologue
    .line 55
    invoke-virtual {p0, p1, p2}, Ldev/flexy/controlcenter/ConnMenu;->from(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;)Ldev/flexy/controlcenter/ConnMenu;

    move-result-object v0

    return-object v0
.end method

.method fromPart(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;Ljava/lang/String;)Ldev/flexy/controlcenter/ConnMenu;
    .registers 4

    .prologue
    .line 226
    invoke-super {p0, p1, p2, p3}, Ldev/flexy/controlcenter/Panel;->fromPart(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;Ljava/lang/String;)Ldev/flexy/controlcenter/Panel;

    .line 227
    return-object p0
.end method

.method bridge synthetic fromPart(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;Ljava/lang/String;)Ldev/flexy/controlcenter/Panel;
    .registers 5

    .prologue
    .line 55
    invoke-virtual {p0, p1, p2, p3}, Ldev/flexy/controlcenter/ConnMenu;->fromPart(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;Ljava/lang/String;)Ldev/flexy/controlcenter/ConnMenu;

    move-result-object v0

    return-object v0
.end method

.method header(Ljava/lang/String;Ljava/lang/String;Ldev/flexy/controlcenter/Fn$Bool;Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu$Row;
    .registers 9

    .prologue
    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 310
    invoke-direct {p0, v1}, Ldev/flexy/controlcenter/ConnMenu;->add(I)Ldev/flexy/controlcenter/ConnMenu$Row;

    move-result-object v2

    .line 311
    iput v0, v2, Ldev/flexy/controlcenter/ConnMenu$Row;->kind:I

    .line 312
    iput-object p1, v2, Ldev/flexy/controlcenter/ConnMenu$Row;->glyph:Ljava/lang/String;

    .line 313
    iput-object p2, v2, Ldev/flexy/controlcenter/ConnMenu$Row;->title:Ljava/lang/String;

    .line 314
    iput-object p3, v2, Ldev/flexy/controlcenter/ConnMenu$Row;->switchOn:Ldev/flexy/controlcenter/Fn$Bool;

    .line 315
    if-eqz p3, :cond_17

    new-instance v3, Ldev/flexy/controlcenter/LiquidToggle;

    invoke-direct {v3}, Ldev/flexy/controlcenter/LiquidToggle;-><init>()V

    iput-object v3, v2, Ldev/flexy/controlcenter/ConnMenu$Row;->sw:Ldev/flexy/controlcenter/LiquidToggle;

    .line 316
    :cond_17
    iput-object p4, v2, Ldev/flexy/controlcenter/ConnMenu$Row;->action:Ljava/lang/Runnable;

    .line 317
    if-eqz p3, :cond_1e

    if-eqz p4, :cond_1e

    move v0, v1

    :cond_1e
    iput-boolean v0, v2, Ldev/flexy/controlcenter/ConnMenu$Row;->enabled:Z

    .line 318
    iput-boolean v1, v2, Ldev/flexy/controlcenter/ConnMenu$Row;->stays:Z

    .line 319
    return-object v2
.end method

.method info(Ljava/lang/String;Ljava/lang/String;)Ldev/flexy/controlcenter/ConnMenu$Row;
    .registers 5

    .prologue
    .line 332
    const/4 v0, 0x3

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/ConnMenu;->add(I)Ldev/flexy/controlcenter/ConnMenu$Row;

    move-result-object v0

    .line 333
    iput-object p1, v0, Ldev/flexy/controlcenter/ConnMenu$Row;->glyph:Ljava/lang/String;

    .line 334
    iput-object p2, v0, Ldev/flexy/controlcenter/ConnMenu$Row;->title:Ljava/lang/String;

    .line 335
    const/4 v1, 0x0

    iput-boolean v1, v0, Ldev/flexy/controlcenter/ConnMenu$Row;->enabled:Z

    .line 336
    return-object v0
.end method

.method item(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu$Row;
    .registers 5

    .prologue
    .line 323
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/ConnMenu;->add(I)Ldev/flexy/controlcenter/ConnMenu$Row;

    move-result-object v0

    .line 324
    iput-object p1, v0, Ldev/flexy/controlcenter/ConnMenu$Row;->glyph:Ljava/lang/String;

    .line 325
    iput-object p2, v0, Ldev/flexy/controlcenter/ConnMenu$Row;->title:Ljava/lang/String;

    .line 326
    iput-object p3, v0, Ldev/flexy/controlcenter/ConnMenu$Row;->action:Ljava/lang/Runnable;

    .line 327
    return-object v0
.end method

.method layout(Ldev/flexy/controlcenter/CCView;)V
    .registers 4

    .prologue
    .line 483
    iput-object p1, p0, Ldev/flexy/controlcenter/ConnMenu;->cc:Ldev/flexy/controlcenter/CCView;

    .line 484
    iget v0, p0, Ldev/flexy/controlcenter/ConnMenu;->built:I

    const/high16 v1, -0x80000000

    if-ne v0, v1, :cond_14

    .line 485
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnMenu;->onOpen:Ljava/lang/Runnable;

    if-eqz v0, :cond_11

    .line 487
    :try_start_c
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnMenu;->onOpen:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_11
    .catch Ljava/lang/Throwable; {:try_start_c .. :try_end_11} :catch_38

    .line 492
    :cond_11
    :goto_11
    invoke-direct {p0}, Ldev/flexy/controlcenter/ConnMenu;->rebuild()V

    .line 494
    :cond_14
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnMenu;->target:Landroid/graphics/RectF;

    invoke-direct {p0, p1, v0}, Ldev/flexy/controlcenter/ConnMenu;->place(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;)V

    .line 495
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnMenu;->to:Landroid/graphics/RectF;

    iget-object v1, p0, Ldev/flexy/controlcenter/ConnMenu;->target:Landroid/graphics/RectF;

    invoke-virtual {v0, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 496
    iget-boolean v0, p0, Ldev/flexy/controlcenter/ConnMenu;->devices:Z

    if-eqz v0, :cond_3f

    const/high16 v0, 0x42000000    # 32.0f

    :goto_26
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v1

    mul-float/2addr v0, v1

    iput v0, p0, Ldev/flexy/controlcenter/ConnMenu;->toRadius:F

    .line 497
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnMenu;->resize:Ldev/flexy/controlcenter/Glass$Spring;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 498
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/flexy/controlcenter/ConnMenu;->laidOut:Z

    .line 499
    return-void

    .line 488
    :catch_38
    move-exception v0

    .line 489
    const-string v1, "conn menu open"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_11

    .line 496
    :cond_3f
    const/high16 v0, 0x41f00000    # 30.0f

    goto :goto_26
.end method

.method onClosed(Ldev/flexy/controlcenter/CCView;)V
    .registers 4

    .prologue
    const/4 v1, 0x0

    const/4 v0, 0x0

    .line 988
    iput-boolean v0, p0, Ldev/flexy/controlcenter/ConnMenu;->finger:Z

    .line 989
    iput-object v1, p0, Ldev/flexy/controlcenter/ConnMenu;->swDown:Ldev/flexy/controlcenter/ConnMenu$Row;

    .line 990
    iput-object v1, p0, Ldev/flexy/controlcenter/ConnMenu;->pressed:Ldev/flexy/controlcenter/ConnMenu$Row;

    .line 991
    iput-boolean v0, p0, Ldev/flexy/controlcenter/ConnMenu;->touchInside:Z

    .line 992
    iput-boolean v0, p0, Ldev/flexy/controlcenter/ConnMenu;->scrolling:Z

    .line 993
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnMenu;->onDismiss:Ljava/lang/Runnable;

    if-eqz v0, :cond_15

    .line 995
    :try_start_10
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnMenu;->onDismiss:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_15
    .catch Ljava/lang/Throwable; {:try_start_10 .. :try_end_15} :catch_1f

    .line 1000
    :cond_15
    :goto_15
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnMenu;->onGone:Ljava/lang/Runnable;

    if-eqz v0, :cond_1e

    .line 1002
    :try_start_19
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnMenu;->onGone:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_1e
    .catch Ljava/lang/Throwable; {:try_start_19 .. :try_end_1e} :catch_26

    .line 1007
    :cond_1e
    :goto_1e
    return-void

    .line 996
    :catch_1f
    move-exception v0

    .line 997
    const-string v1, "conn menu dismiss"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_15

    .line 1003
    :catch_26
    move-exception v0

    .line 1004
    const-string v1, "conn menu gone"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_1e
.end method

.method onDismiss(Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu;
    .registers 2

    .prologue
    .line 244
    iput-object p1, p0, Ldev/flexy/controlcenter/ConnMenu;->onDismiss:Ljava/lang/Runnable;

    .line 245
    return-object p0
.end method

.method onGone(Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu;
    .registers 2

    .prologue
    .line 250
    iput-object p1, p0, Ldev/flexy/controlcenter/ConnMenu;->onGone:Ljava/lang/Runnable;

    .line 251
    return-object p0
.end method

.method onOpen(Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu;
    .registers 2

    .prologue
    .line 292
    iput-object p1, p0, Ldev/flexy/controlcenter/ConnMenu;->onOpen:Ljava/lang/Runnable;

    .line 293
    return-object p0
.end method

.method onTouch(Ldev/flexy/controlcenter/CCView;Landroid/view/MotionEvent;FF)V
    .registers 13

    .prologue
    const/4 v7, 0x2

    const/4 v6, 0x0

    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 840
    iput-object p1, p0, Ldev/flexy/controlcenter/ConnMenu;->cc:Ldev/flexy/controlcenter/CCView;

    .line 841
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 842
    if-nez v0, :cond_28

    .line 843
    iput-boolean v5, p0, Ldev/flexy/controlcenter/ConnMenu;->touchInside:Z

    .line 844
    iput-boolean v4, p0, Ldev/flexy/controlcenter/ConnMenu;->scrolling:Z

    .line 845
    iput p4, p0, Ldev/flexy/controlcenter/ConnMenu;->touchY:F

    .line 846
    iget v1, p0, Ldev/flexy/controlcenter/ConnMenu;->scroll:F

    iput v1, p0, Ldev/flexy/controlcenter/ConnMenu;->touchScroll:F

    .line 847
    iget v1, p0, Ldev/flexy/controlcenter/ConnMenu;->slop:I

    if-gez v1, :cond_28

    .line 849
    :try_start_1a
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v1

    .line 850
    invoke-virtual {v1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v1

    iput v1, p0, Ldev/flexy/controlcenter/ConnMenu;->slop:I
    :try_end_28
    .catch Ljava/lang/Throwable; {:try_start_1a .. :try_end_28} :catch_2f

    .line 856
    :cond_28
    :goto_28
    invoke-direct {p0, p1, v0, p3, p4}, Ldev/flexy/controlcenter/ConnMenu;->switchTouch(Ldev/flexy/controlcenter/CCView;IFF)Z

    move-result v1

    if-eqz v1, :cond_3e

    .line 918
    :cond_2e
    :goto_2e
    return-void

    .line 851
    :catch_2f
    move-exception v1

    .line 852
    const/high16 v1, 0x41000000    # 8.0f

    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v2

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    iput v1, p0, Ldev/flexy/controlcenter/ConnMenu;->slop:I

    goto :goto_28

    .line 857
    :cond_3e
    if-ne v0, v7, :cond_86

    iget-boolean v1, p0, Ldev/flexy/controlcenter/ConnMenu;->touchInside:Z

    if-eqz v1, :cond_86

    .line 858
    iget v1, p0, Ldev/flexy/controlcenter/ConnMenu;->maxScroll:F

    .line 859
    const/high16 v2, 0x3f000000    # 0.5f

    cmpl-float v2, v1, v2

    if-lez v2, :cond_86

    .line 862
    iget-boolean v2, p0, Ldev/flexy/controlcenter/ConnMenu;->scrolling:Z

    if-nez v2, :cond_63

    iget v2, p0, Ldev/flexy/controlcenter/ConnMenu;->touchY:F

    sub-float v2, p4, v2

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    iget v3, p0, Ldev/flexy/controlcenter/ConnMenu;->slop:I

    int-to-float v3, v3

    cmpl-float v2, v2, v3

    if-lez v2, :cond_63

    .line 863
    iput-boolean v5, p0, Ldev/flexy/controlcenter/ConnMenu;->scrolling:Z

    .line 864
    iput-object v6, p0, Ldev/flexy/controlcenter/ConnMenu;->pressed:Ldev/flexy/controlcenter/ConnMenu$Row;

    .line 866
    :cond_63
    iget-boolean v2, p0, Ldev/flexy/controlcenter/ConnMenu;->scrolling:Z

    if-eqz v2, :cond_86

    .line 867
    iput-boolean v5, p0, Ldev/flexy/controlcenter/ConnMenu;->finger:Z

    .line 868
    iput-boolean v5, p0, Ldev/flexy/controlcenter/ConnMenu;->userScrolled:Z

    .line 869
    const/4 v0, 0x0

    iget v2, p0, Ldev/flexy/controlcenter/ConnMenu;->touchScroll:F

    iget v3, p0, Ldev/flexy/controlcenter/ConnMenu;->touchY:F

    sub-float v3, p4, v3

    sub-float/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/ConnMenu;->scroll:F

    .line 871
    const v0, 0x3e19999a    # 0.15f

    iput v0, p0, Ldev/flexy/controlcenter/ConnMenu;->barT:F

    .line 872
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    goto :goto_2e

    .line 877
    :cond_86
    if-eq v0, v5, :cond_8b

    const/4 v1, 0x3

    if-ne v0, v1, :cond_9b

    .line 878
    :cond_8b
    iget-boolean v1, p0, Ldev/flexy/controlcenter/ConnMenu;->scrolling:Z

    .line 879
    iput-boolean v4, p0, Ldev/flexy/controlcenter/ConnMenu;->touchInside:Z

    .line 880
    iput-boolean v4, p0, Ldev/flexy/controlcenter/ConnMenu;->scrolling:Z

    .line 881
    if-eqz v1, :cond_9b

    .line 882
    iput-object v6, p0, Ldev/flexy/controlcenter/ConnMenu;->pressed:Ldev/flexy/controlcenter/ConnMenu$Row;

    .line 883
    iput-boolean v4, p0, Ldev/flexy/controlcenter/ConnMenu;->finger:Z

    .line 884
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    goto :goto_2e

    .line 888
    :cond_9b
    packed-switch v0, :pswitch_data_de

    goto :goto_2e

    .line 891
    :pswitch_9f
    iput-boolean v5, p0, Ldev/flexy/controlcenter/ConnMenu;->finger:Z

    .line 892
    invoke-direct {p0, p3, p4}, Ldev/flexy/controlcenter/ConnMenu;->rowAt(FF)Ldev/flexy/controlcenter/ConnMenu$Row;

    move-result-object v0

    .line 893
    iget-object v1, p0, Ldev/flexy/controlcenter/ConnMenu;->pressed:Ldev/flexy/controlcenter/ConnMenu$Row;

    if-eq v0, v1, :cond_2e

    .line 894
    iput-object v0, p0, Ldev/flexy/controlcenter/ConnMenu;->pressed:Ldev/flexy/controlcenter/ConnMenu$Row;

    .line 895
    if-eqz v0, :cond_b7

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-ne v0, v7, :cond_b7

    .line 896
    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Ldev/flexy/controlcenter/CCView;->haptic(I)V

    .line 898
    :cond_b7
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    goto/16 :goto_2e

    .line 903
    :pswitch_bc
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnMenu;->pressed:Ldev/flexy/controlcenter/ConnMenu$Row;

    .line 904
    iput-object v6, p0, Ldev/flexy/controlcenter/ConnMenu;->pressed:Ldev/flexy/controlcenter/ConnMenu$Row;

    .line 905
    iput-boolean v4, p0, Ldev/flexy/controlcenter/ConnMenu;->finger:Z

    .line 906
    if-eqz v0, :cond_cf

    iget-object v1, v0, Ldev/flexy/controlcenter/ConnMenu$Row;->action:Ljava/lang/Runnable;

    if-eqz v1, :cond_cf

    iget-boolean v1, v0, Ldev/flexy/controlcenter/ConnMenu$Row;->enabled:Z

    if-eqz v1, :cond_cf

    invoke-direct {p0, p1, v0}, Ldev/flexy/controlcenter/ConnMenu;->run(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/ConnMenu$Row;)V

    .line 907
    :cond_cf
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    goto/16 :goto_2e

    .line 911
    :pswitch_d4
    iput-object v6, p0, Ldev/flexy/controlcenter/ConnMenu;->pressed:Ldev/flexy/controlcenter/ConnMenu$Row;

    .line 912
    iput-boolean v4, p0, Ldev/flexy/controlcenter/ConnMenu;->finger:Z

    .line 913
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    goto/16 :goto_2e

    .line 888
    nop

    :pswitch_data_de
    .packed-switch 0x0
        :pswitch_9f
        :pswitch_bc
        :pswitch_9f
        :pswitch_d4
    .end packed-switch
.end method

.method openDamping()F
    .registers 2

    .prologue
    .line 277
    const v0, 0x3f2e147b    # 0.68f

    return v0
.end method

.method openResponse()F
    .registers 2

    .prologue
    .line 272
    const v0, 0x3e8f5c29    # 0.28f

    return v0
.end method

.method separator()V
    .registers 3

    .prologue
    .line 340
    const/4 v0, 0x2

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/ConnMenu;->add(I)Ldev/flexy/controlcenter/ConnMenu$Row;

    move-result-object v0

    .line 341
    const/4 v1, 0x0

    iput-boolean v1, v0, Ldev/flexy/controlcenter/ConnMenu$Row;->enabled:Z

    .line 342
    return-void
.end method

.method show(Ldev/flexy/controlcenter/CCView;)Ldev/flexy/controlcenter/ConnMenu;
    .registers 2

    .prologue
    .line 302
    iput-object p1, p0, Ldev/flexy/controlcenter/ConnMenu;->cc:Ldev/flexy/controlcenter/CCView;

    .line 303
    invoke-virtual {p1, p0}, Ldev/flexy/controlcenter/CCView;->open(Ldev/flexy/controlcenter/Panel;)V

    .line 304
    return-object p0
.end method

.method step(Ldev/flexy/controlcenter/CCView;F)Z
    .registers 16

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x1

    const/high16 v12, 0x3f800000    # 1.0f

    const/4 v11, 0x0

    .line 565
    iput-object p1, p0, Ldev/flexy/controlcenter/ConnMenu;->cc:Ldev/flexy/controlcenter/CCView;

    .line 567
    iget-boolean v0, p0, Ldev/flexy/controlcenter/ConnMenu;->laidOut:Z

    if-eqz v0, :cond_42

    iget-boolean v0, p0, Ldev/flexy/controlcenter/ConnMenu;->closing:Z

    if-nez v0, :cond_42

    iget v0, p0, Ldev/flexy/controlcenter/ConnMenu;->built:I

    sget v3, Ldev/flexy/controlcenter/ConnState;->version:I

    if-eq v0, v3, :cond_42

    iget-boolean v0, p0, Ldev/flexy/controlcenter/ConnMenu;->finger:Z

    if-nez v0, :cond_42

    .line 568
    invoke-direct {p0}, Ldev/flexy/controlcenter/ConnMenu;->rebuild()V

    .line 569
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnMenu;->start:Landroid/graphics/RectF;

    iget-object v3, p0, Ldev/flexy/controlcenter/ConnMenu;->to:Landroid/graphics/RectF;

    invoke-virtual {v0, v3}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 570
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnMenu;->target:Landroid/graphics/RectF;

    invoke-direct {p0, p1, v0}, Ldev/flexy/controlcenter/ConnMenu;->place(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;)V

    .line 571
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnMenu;->target:Landroid/graphics/RectF;

    iget-object v3, p0, Ldev/flexy/controlcenter/ConnMenu;->start:Landroid/graphics/RectF;

    invoke-virtual {v0, v3}, Landroid/graphics/RectF;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_42

    .line 572
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnMenu;->resize:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v0, v11}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 573
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnMenu;->resize:Ldev/flexy/controlcenter/Glass$Spring;

    const v3, 0x3ea3d70a    # 0.32f

    const v4, 0x3f5c28f6    # 0.86f

    invoke-virtual {v0, v12, v3, v4}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 576
    :cond_42
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnMenu;->resize:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v0, p2}, Ldev/flexy/controlcenter/Glass$Spring;->step(F)Z

    move-result v0

    if-eqz v0, :cond_121

    move v0, v1

    .line 577
    :goto_4b
    iget-boolean v3, p0, Ldev/flexy/controlcenter/ConnMenu;->laidOut:Z

    if-eqz v3, :cond_b6

    iget-object v3, p0, Ldev/flexy/controlcenter/ConnMenu;->resize:Ldev/flexy/controlcenter/Glass$Spring;

    iget v3, v3, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    cmpl-float v3, v3, v12

    if-eqz v3, :cond_b6

    .line 578
    iget-object v3, p0, Ldev/flexy/controlcenter/ConnMenu;->resize:Ldev/flexy/controlcenter/Glass$Spring;

    iget v3, v3, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    .line 579
    iget-object v4, p0, Ldev/flexy/controlcenter/ConnMenu;->to:Landroid/graphics/RectF;

    iget-object v5, p0, Ldev/flexy/controlcenter/ConnMenu;->start:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->left:F

    iget-object v6, p0, Ldev/flexy/controlcenter/ConnMenu;->target:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->left:F

    iget-object v7, p0, Ldev/flexy/controlcenter/ConnMenu;->start:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->left:F

    sub-float/2addr v6, v7

    mul-float/2addr v6, v3

    add-float/2addr v5, v6

    iget-object v6, p0, Ldev/flexy/controlcenter/ConnMenu;->start:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->top:F

    iget-object v7, p0, Ldev/flexy/controlcenter/ConnMenu;->target:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->top:F

    iget-object v8, p0, Ldev/flexy/controlcenter/ConnMenu;->start:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->top:F

    sub-float/2addr v7, v8

    mul-float/2addr v7, v3

    add-float/2addr v6, v7

    iget-object v7, p0, Ldev/flexy/controlcenter/ConnMenu;->start:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->right:F

    iget-object v8, p0, Ldev/flexy/controlcenter/ConnMenu;->target:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->right:F

    iget-object v9, p0, Ldev/flexy/controlcenter/ConnMenu;->start:Landroid/graphics/RectF;

    iget v9, v9, Landroid/graphics/RectF;->right:F

    sub-float/2addr v8, v9

    mul-float/2addr v8, v3

    add-float/2addr v7, v8

    iget-object v8, p0, Ldev/flexy/controlcenter/ConnMenu;->start:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->bottom:F

    iget-object v9, p0, Ldev/flexy/controlcenter/ConnMenu;->target:Landroid/graphics/RectF;

    iget v9, v9, Landroid/graphics/RectF;->bottom:F

    iget-object v10, p0, Ldev/flexy/controlcenter/ConnMenu;->start:Landroid/graphics/RectF;

    iget v10, v10, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v9, v10

    mul-float/2addr v3, v9

    add-float/2addr v3, v8

    invoke-virtual {v4, v5, v6, v7, v3}, Landroid/graphics/RectF;->set(FFFF)V

    :cond_9c
    :goto_9c
    move v3, v0

    .line 587
    :goto_9d
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnMenu;->rows:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v2, v0, :cond_d0

    .line 588
    iget-object v0, p0, Ldev/flexy/controlcenter/ConnMenu;->rows:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/ConnMenu$Row;

    .line 589
    iget-object v4, v0, Ldev/flexy/controlcenter/ConnMenu$Row;->sw:Ldev/flexy/controlcenter/LiquidToggle;

    if-nez v4, :cond_c2

    move v0, v3

    .line 587
    :goto_b2
    add-int/lit8 v2, v2, 0x1

    move v3, v0

    goto :goto_9d

    .line 583
    :cond_b6
    iget-boolean v3, p0, Ldev/flexy/controlcenter/ConnMenu;->laidOut:Z

    if-eqz v3, :cond_9c

    .line 584
    iget-object v3, p0, Ldev/flexy/controlcenter/ConnMenu;->to:Landroid/graphics/RectF;

    iget-object v4, p0, Ldev/flexy/controlcenter/ConnMenu;->target:Landroid/graphics/RectF;

    invoke-virtual {v3, v4}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    goto :goto_9c

    .line 590
    :cond_c2
    iget-object v4, v0, Ldev/flexy/controlcenter/ConnMenu$Row;->sw:Ldev/flexy/controlcenter/LiquidToggle;

    invoke-static {v0}, Ldev/flexy/controlcenter/ConnMenu;->isOn(Ldev/flexy/controlcenter/ConnMenu$Row;)Z

    move-result v0

    invoke-virtual {v4, p2, v0}, Ldev/flexy/controlcenter/LiquidToggle;->step(FZ)Z

    move-result v0

    if-eqz v0, :cond_11f

    move v0, v1

    goto :goto_b2

    .line 592
    :cond_d0
    const v0, 0x3dcccccd    # 0.1f

    invoke-static {p2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v11, v0}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 593
    iget-boolean v0, p0, Ldev/flexy/controlcenter/ConnMenu;->closing:Z

    if-nez v0, :cond_e4

    iget v0, p0, Ldev/flexy/controlcenter/ConnMenu;->openT:F

    add-float/2addr v0, v2

    iput v0, p0, Ldev/flexy/controlcenter/ConnMenu;->openT:F

    .line 594
    :cond_e4
    invoke-super {p0, p1, p2}, Ldev/flexy/controlcenter/Panel;->step(Ldev/flexy/controlcenter/CCView;F)Z

    move-result v0

    or-int/2addr v0, v3

    .line 595
    invoke-direct {p0}, Ldev/flexy/controlcenter/ConnMenu;->droplet()V

    .line 598
    iget v3, p0, Ldev/flexy/controlcenter/ConnMenu;->maxScroll:F

    const/high16 v4, 0x3f000000    # 0.5f

    cmpl-float v3, v3, v4

    if-lez v3, :cond_10b

    iget v3, p0, Ldev/flexy/controlcenter/ConnMenu;->barT:F

    cmpg-float v3, v3, v11

    if-gez v3, :cond_10b

    iget-boolean v3, p0, Ldev/flexy/controlcenter/ConnMenu;->closing:Z

    if-nez v3, :cond_10b

    iget-object v3, p0, Ldev/flexy/controlcenter/ConnMenu;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    iget v3, v3, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    const v4, 0x3f666666    # 0.9f

    cmpl-float v3, v3, v4

    if-ltz v3, :cond_10b

    iput v11, p0, Ldev/flexy/controlcenter/ConnMenu;->barT:F

    .line 599
    :cond_10b
    iget v3, p0, Ldev/flexy/controlcenter/ConnMenu;->barT:F

    cmpl-float v3, v3, v11

    if-ltz v3, :cond_11d

    iget v3, p0, Ldev/flexy/controlcenter/ConnMenu;->barT:F

    cmpg-float v3, v3, v12

    if-gez v3, :cond_11d

    .line 600
    iget v0, p0, Ldev/flexy/controlcenter/ConnMenu;->barT:F

    add-float/2addr v0, v2

    iput v0, p0, Ldev/flexy/controlcenter/ConnMenu;->barT:F

    .line 603
    :goto_11c
    return v1

    :cond_11d
    move v1, v0

    goto :goto_11c

    :cond_11f
    move v0, v3

    goto :goto_b2

    :cond_121
    move v0, v2

    goto/16 :goto_4b
.end method

.method width(F)Ldev/flexy/controlcenter/ConnMenu;
    .registers 2

    .prologue
    .line 238
    iput p1, p0, Ldev/flexy/controlcenter/ConnMenu;->widthPt:F

    .line 239
    iput p1, p0, Ldev/flexy/controlcenter/ConnMenu;->curWidthPt:F

    .line 240
    return-object p0
.end method
