.class abstract Ldev/flexy/controlcenter/Panel;
.super Ljava/lang/Object;
.source "Panel.java"


# static fields
.field static final CONTEXT_MENU:I = 0x0

.field static final EXPANDED:I = 0x1

.field static final MERGE_MORPH:F = 28.0f


# instance fields
.field private final area:Landroid/graphics/RectF;

.field private attached:Z

.field closing:Z

.field continuous:Z

.field final from:Landroid/graphics/RectF;

.field fromRadius:F

.field private final ghost:Landroid/graphics/RectF;

.field hideSource:Z

.field final kind:I

.field look:Ldev/flexy/controlcenter/Glass$Look;

.field final morph:Ldev/flexy/controlcenter/Glass$Spring;

.field radius:F

.field final rect:Landroid/graphics/RectF;

.field source:Ldev/flexy/controlcenter/Module;

.field private sourcePart:Ljava/lang/String;

.field final to:Landroid/graphics/RectF;

.field toRadius:F


# direct methods
.method constructor <init>(I)V
    .registers 6

    .prologue
    const/4 v1, 0x1

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    iput-boolean v1, p0, Ldev/flexy/controlcenter/Panel;->hideSource:Z

    .line 54
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/Panel;->from:Landroid/graphics/RectF;

    .line 57
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/Panel;->to:Landroid/graphics/RectF;

    .line 60
    iput-boolean v1, p0, Ldev/flexy/controlcenter/Panel;->continuous:Z

    .line 62
    sget-object v0, Ldev/flexy/controlcenter/CCView;->LOOK_MENU:Ldev/flexy/controlcenter/Glass$Look;

    iput-object v0, p0, Ldev/flexy/controlcenter/Panel;->look:Ldev/flexy/controlcenter/Glass$Look;

    .line 64
    new-instance v0, Ldev/flexy/controlcenter/Glass$Spring;

    const v1, 0x3f51eb85    # 0.82f

    const v2, 0x3ec28f5c    # 0.38f

    invoke-static {v2}, Ldev/flexy/controlcenter/Style;->stiffness(F)F

    move-result v2

    const v3, 0x3a83126f    # 0.001f

    invoke-direct {v0, v1, v2, v3}, Ldev/flexy/controlcenter/Glass$Spring;-><init>(FFF)V

    iput-object v0, p0, Ldev/flexy/controlcenter/Panel;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    .line 67
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/Panel;->rect:Landroid/graphics/RectF;

    .line 314
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/Panel;->ghost:Landroid/graphics/RectF;

    .line 393
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/Panel;->area:Landroid/graphics/RectF;

    .line 72
    iput p1, p0, Ldev/flexy/controlcenter/Panel;->kind:I

    .line 73
    return-void
.end method

.method private ghost(Ldev/flexy/controlcenter/CCView;F)F
    .registers 11

    .prologue
    const/high16 v6, 0x40000000    # 2.0f

    const/4 v0, 0x0

    .line 330
    iget-object v1, p0, Ldev/flexy/controlcenter/Panel;->ghost:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->setEmpty()V

    .line 331
    iget-object v1, p0, Ldev/flexy/controlcenter/Panel;->source:Ldev/flexy/controlcenter/Module;

    if-eqz v1, :cond_22

    iget-boolean v1, p0, Ldev/flexy/controlcenter/Panel;->hideSource:Z

    if-eqz v1, :cond_22

    iget-object v1, p0, Ldev/flexy/controlcenter/Panel;->from:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_22

    iget-object v1, p0, Ldev/flexy/controlcenter/Panel;->from:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    cmpg-float v1, v1, v6

    if-gtz v1, :cond_23

    .line 346
    :cond_22
    :goto_22
    return v0

    .line 332
    :cond_23
    const v1, 0x3a83126f    # 0.001f

    cmpg-float v1, p2, v1

    if-lez v1, :cond_22

    .line 333
    const v1, 0x3dcccccd    # 0.1f

    sub-float v1, p2, v1

    const/high16 v2, 0x3f400000    # 0.75f

    div-float/2addr v1, v2

    invoke-static {v1}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v1

    .line 334
    const/high16 v2, 0x3f800000    # 1.0f

    mul-float v3, v1, v1

    const/high16 v4, 0x40400000    # 3.0f

    mul-float/2addr v1, v6

    sub-float v1, v4, v1

    mul-float/2addr v1, v3

    sub-float v1, v2, v1

    .line 335
    const v2, 0x3cf5c28f    # 0.03f

    cmpg-float v2, v1, v2

    if-lez v2, :cond_22

    .line 336
    iget-object v2, p0, Ldev/flexy/controlcenter/Panel;->from:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    .line 337
    iget-object v3, p0, Ldev/flexy/controlcenter/Panel;->from:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    .line 338
    iget-object v4, p0, Ldev/flexy/controlcenter/Panel;->from:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->width()F

    move-result v4

    mul-float/2addr v4, v1

    div-float/2addr v4, v6

    .line 339
    iget-object v5, p0, Ldev/flexy/controlcenter/Panel;->from:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    mul-float/2addr v1, v5

    div-float/2addr v1, v6

    .line 340
    iget-object v5, p0, Ldev/flexy/controlcenter/Panel;->ghost:Landroid/graphics/RectF;

    sub-float v6, v2, v4

    sub-float v7, v3, v1

    add-float/2addr v2, v4

    add-float/2addr v1, v3

    invoke-virtual {v5, v6, v7, v2, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 342
    iget-object v1, p0, Ldev/flexy/controlcenter/Panel;->rect:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    iget-object v2, p0, Ldev/flexy/controlcenter/Panel;->ghost:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    sub-float/2addr v1, v2

    iget-object v2, p0, Ldev/flexy/controlcenter/Panel;->ghost:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->right:F

    iget-object v3, p0, Ldev/flexy/controlcenter/Panel;->rect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    sub-float/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iget-object v2, p0, Ldev/flexy/controlcenter/Panel;->rect:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    iget-object v3, p0, Ldev/flexy/controlcenter/Panel;->ghost:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    sub-float/2addr v2, v3

    iget-object v3, p0, Ldev/flexy/controlcenter/Panel;->ghost:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->bottom:F

    iget-object v4, p0, Ldev/flexy/controlcenter/Panel;->rect:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v3, v4

    .line 343
    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 342
    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 344
    cmpl-float v2, v1, v0

    if-lez v2, :cond_22

    .line 345
    const/high16 v0, 0x41e00000    # 28.0f

    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v2

    mul-float/2addr v0, v2

    .line 346
    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v2, v0

    div-float/2addr v1, v2

    invoke-static {v1}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v1

    mul-float/2addr v0, v1

    goto/16 :goto_22
.end method


# virtual methods
.method final attach(Ldev/flexy/controlcenter/CCView;)V
    .registers 9

    .prologue
    const/4 v6, 0x1

    const/high16 v5, 0x3f800000    # 1.0f

    .line 223
    iput-boolean v6, p0, Ldev/flexy/controlcenter/Panel;->attached:Z

    .line 224
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/Panel;->closing:Z

    .line 225
    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/Panel;->layout(Ldev/flexy/controlcenter/CCView;)V

    .line 226
    iget-object v0, p0, Ldev/flexy/controlcenter/Panel;->from:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_36

    .line 227
    iget-object v0, p0, Ldev/flexy/controlcenter/Panel;->from:Landroid/graphics/RectF;

    iget-object v1, p0, Ldev/flexy/controlcenter/Panel;->to:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    sub-float/2addr v1, v5

    iget-object v2, p0, Ldev/flexy/controlcenter/Panel;->to:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    sub-float/2addr v2, v5

    iget-object v3, p0, Ldev/flexy/controlcenter/Panel;->to:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    add-float/2addr v3, v5

    iget-object v4, p0, Ldev/flexy/controlcenter/Panel;->to:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    add-float/2addr v4, v5

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 228
    iput v5, p0, Ldev/flexy/controlcenter/Panel;->fromRadius:F

    .line 230
    :cond_36
    iget-object v0, p0, Ldev/flexy/controlcenter/Panel;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 231
    iget-object v0, p0, Ldev/flexy/controlcenter/Panel;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {p0}, Ldev/flexy/controlcenter/Panel;->openResponse()F

    move-result v1

    invoke-virtual {p0}, Ldev/flexy/controlcenter/Panel;->openDamping()F

    move-result v2

    # 2.97: expanded modules/menus morph with AnimationKit's content spring (Motion)
    invoke-static {v1}, Ldev/flexy/controlcenter/Motion;->closeResponse(F)F

    move-result v1

    invoke-static {v2}, Ldev/flexy/controlcenter/Motion;->closeDamping(F)F

    move-result v2

    invoke-virtual {v0, v5, v1, v2}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 232
    iget-object v0, p0, Ldev/flexy/controlcenter/Panel;->source:Ldev/flexy/controlcenter/Module;

    if-eqz v0, :cond_59

    iget-boolean v0, p0, Ldev/flexy/controlcenter/Panel;->hideSource:Z

    if-eqz v0, :cond_59

    .line 233
    iget-object v0, p0, Ldev/flexy/controlcenter/Panel;->source:Ldev/flexy/controlcenter/Module;

    iput-boolean v6, v0, Ldev/flexy/controlcenter/Module;->hidden:Z

    .line 234
    iget-object v0, p0, Ldev/flexy/controlcenter/Panel;->source:Ldev/flexy/controlcenter/Module;

    iput v5, v0, Ldev/flexy/controlcenter/Module;->panelAlpha:F

    .line 236
    :cond_59
    iget-object v0, p0, Ldev/flexy/controlcenter/Panel;->rect:Landroid/graphics/RectF;

    iget-object v1, p0, Ldev/flexy/controlcenter/Panel;->from:Landroid/graphics/RectF;

    invoke-virtual {v0, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 237
    iget v0, p0, Ldev/flexy/controlcenter/Panel;->fromRadius:F

    iput v0, p0, Ldev/flexy/controlcenter/Panel;->radius:F

    .line 238
    return-void
.end method

.method final beginClose()V
    .registers 5

    .prologue
    .line 281
    iget-boolean v0, p0, Ldev/flexy/controlcenter/Panel;->closing:Z

    if-eqz v0, :cond_5

    .line 284
    :goto_4
    return-void

    .line 282
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/flexy/controlcenter/Panel;->closing:Z

    .line 283
    iget-object v0, p0, Ldev/flexy/controlcenter/Panel;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    const/4 v1, 0x0

    invoke-virtual {p0}, Ldev/flexy/controlcenter/Panel;->closeResponse()F

    move-result v2

    invoke-virtual {p0}, Ldev/flexy/controlcenter/Panel;->closeDamping()F

    move-result v3

    # 2.97: expanded modules/menus morph with AnimationKit's content spring (Motion)
    invoke-static {v2}, Ldev/flexy/controlcenter/Motion;->closeResponse(F)F

    move-result v2

    invoke-static {v3}, Ldev/flexy/controlcenter/Motion;->closeDamping(F)F

    move-result v3

    invoke-virtual {v0, v1, v2, v3}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    goto :goto_4
.end method

.method centerOnScreen(Ldev/flexy/controlcenter/CCView;FF)V
    .registers 12

    .prologue
    const/high16 v7, 0x40000000    # 2.0f

    .line 385
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v0

    mul-float/2addr v0, p2

    .line 386
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v1

    mul-float/2addr v1, p3

    .line 387
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->screenWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v3

    div-float/2addr v2, v3

    div-float/2addr v2, v7

    invoke-virtual {p1, v2}, Ldev/flexy/controlcenter/CCView;->sx(F)F

    move-result v2

    .line 388
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->screenHeight()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v4

    div-float/2addr v3, v4

    div-float/2addr v3, v7

    invoke-virtual {p1, v3}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v3

    .line 389
    iget-object v4, p0, Ldev/flexy/controlcenter/Panel;->to:Landroid/graphics/RectF;

    div-float v5, v0, v7

    sub-float v5, v2, v5

    div-float v6, v1, v7

    sub-float v6, v3, v6

    div-float/2addr v0, v7

    add-float/2addr v0, v2

    div-float/2addr v1, v7

    add-float/2addr v1, v3

    invoke-virtual {v4, v5, v6, v0, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 390
    iget-object v0, p0, Ldev/flexy/controlcenter/Panel;->from:Landroid/graphics/RectF;

    iget-object v1, p0, Ldev/flexy/controlcenter/Panel;->to:Landroid/graphics/RectF;

    invoke-static {p1, v0, v1}, Ldev/flexy/controlcenter/PanelPlace;->shiftRect(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;Landroid/graphics/RectF;)V

    return-void
.end method

.method close(Ldev/flexy/controlcenter/CCView;)V
    .registers 2

    .prologue
    .line 170
    invoke-virtual {p1, p0}, Ldev/flexy/controlcenter/CCView;->close(Ldev/flexy/controlcenter/Panel;)V

    .line 171
    return-void
.end method

.method closeDamping()F
    .registers 2

    .prologue
    .line 190
    const/high16 v0, 0x3f800000    # 1.0f

    return v0
.end method

.method closeResponse()F
    .registers 2

    .prologue
    .line 186
    const v0, 0x3e99999a    # 0.3f

    return v0
.end method

.method final closed()Z
    .registers 3

    .prologue
    .line 287
    iget-boolean v0, p0, Ldev/flexy/controlcenter/Panel;->closing:Z

    if-eqz v0, :cond_20

    iget-object v0, p0, Ldev/flexy/controlcenter/Panel;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    iget v0, v0, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    const v1, 0x3c23d70a    # 0.01f

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_20

    iget-object v0, p0, Ldev/flexy/controlcenter/Panel;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    iget v0, v0, Ldev/flexy/controlcenter/Glass$Spring;->velocity:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3d4ccccd    # 0.05f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_20

    const/4 v0, 0x1

    :goto_1f
    return v0

    :cond_20
    const/4 v0, 0x0

    goto :goto_1f
.end method

.method closesOnOutsideTap()Z
    .registers 2

    .prologue
    .line 141
    const/4 v0, 0x1

    return v0
.end method

.method contains(FF)Z
    .registers 4

    .prologue
    .line 166
    iget-object v0, p0, Ldev/flexy/controlcenter/Panel;->rect:Landroid/graphics/RectF;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    return v0
.end method

.method contentAlpha()F
    .registers 3

    .prologue
    .line 216
    iget-object v0, p0, Ldev/flexy/controlcenter/Panel;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    iget v0, v0, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    .line 217
    iget-boolean v1, p0, Ldev/flexy/controlcenter/Panel;->closing:Z

    if-eqz v1, :cond_14

    const/high16 v1, 0x3f000000    # 0.5f

    sub-float/2addr v0, v1

    const v1, 0x3ecccccd    # 0.4f

    div-float/2addr v0, v1

    invoke-static {v0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v0

    :goto_13
    return v0

    :cond_14
    const v1, 0x3eb33333    # 0.35f

    sub-float/2addr v0, v1

    const v1, 0x3ee66666    # 0.45f

    div-float/2addr v0, v1

    invoke-static {v0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v0

    goto :goto_13
.end method

.method final detach(Ldev/flexy/controlcenter/CCView;)V
    .registers 4

    .prologue
    const/4 v1, 0x0

    .line 271
    iget-boolean v0, p0, Ldev/flexy/controlcenter/Panel;->attached:Z

    if-nez v0, :cond_6

    .line 278
    :goto_5
    return-void

    .line 272
    :cond_6
    iput-boolean v1, p0, Ldev/flexy/controlcenter/Panel;->attached:Z

    .line 273
    iget-object v0, p0, Ldev/flexy/controlcenter/Panel;->source:Ldev/flexy/controlcenter/Module;

    if-eqz v0, :cond_1a

    iget-boolean v0, p0, Ldev/flexy/controlcenter/Panel;->hideSource:Z

    if-eqz v0, :cond_1a

    .line 274
    iget-object v0, p0, Ldev/flexy/controlcenter/Panel;->source:Ldev/flexy/controlcenter/Module;

    iput-boolean v1, v0, Ldev/flexy/controlcenter/Module;->hidden:Z

    .line 275
    iget-object v0, p0, Ldev/flexy/controlcenter/Panel;->source:Ldev/flexy/controlcenter/Module;

    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, v0, Ldev/flexy/controlcenter/Module;->panelAlpha:F

    .line 277
    :cond_1a
    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/Panel;->onClosed(Ldev/flexy/controlcenter/CCView;)V

    goto :goto_5
.end method

.method draw(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    .registers 16

    .prologue
    const/4 v11, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    .line 351
    iget-object v0, p0, Ldev/flexy/controlcenter/Panel;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    iget v0, v0, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    invoke-static {v0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v2

    .line 352
    iget-boolean v0, p0, Ldev/flexy/controlcenter/Panel;->closing:Z

    if-eqz v0, :cond_8a

    const/high16 v0, 0x40400000    # 3.0f

    mul-float/2addr v0, v2

    invoke-static {v0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v0

    :goto_16
    mul-float v10, p3, v0

    .line 353
    iget v0, p0, Ldev/flexy/controlcenter/Panel;->radius:F

    iget-object v3, p0, Ldev/flexy/controlcenter/Panel;->rect:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    iget-object v4, p0, Ldev/flexy/controlcenter/Panel;->rect:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->height()F

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    invoke-static {v0, v3}, Ljava/lang/Math;->min(FF)F

    move-result v4

    .line 354
    invoke-direct {p0, p2, v2}, Ldev/flexy/controlcenter/Panel;->ghost(Ldev/flexy/controlcenter/CCView;F)F

    move-result v9

    .line 355
    const/high16 v0, 0x3f000000    # 0.5f

    cmpl-float v0, v9, v0

    if-lez v0, :cond_8c

    iget-object v0, p0, Ldev/flexy/controlcenter/Panel;->ghost:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_8c

    .line 356
    iget-object v0, p0, Ldev/flexy/controlcenter/Panel;->ghost:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    iget-object v2, p0, Ldev/flexy/controlcenter/Panel;->from:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    div-float/2addr v0, v1

    .line 357
    iget-object v2, p0, Ldev/flexy/controlcenter/Panel;->look:Ldev/flexy/controlcenter/Glass$Look;

    iget-object v3, p0, Ldev/flexy/controlcenter/Panel;->rect:Landroid/graphics/RectF;

    iget-boolean v5, p0, Ldev/flexy/controlcenter/Panel;->continuous:Z

    iget-object v6, p0, Ldev/flexy/controlcenter/Panel;->ghost:Landroid/graphics/RectF;

    iget v1, p0, Ldev/flexy/controlcenter/Panel;->fromRadius:F

    mul-float v7, v1, v0

    iget-object v0, p0, Ldev/flexy/controlcenter/Panel;->source:Ldev/flexy/controlcenter/Module;

    .line 358
    invoke-virtual {v0}, Ldev/flexy/controlcenter/Module;->continuous()Z

    move-result v8

    move-object v0, p2

    move-object v1, p1

    .line 357
    invoke-virtual/range {v0 .. v11}, Ldev/flexy/controlcenter/CCView;->glassMerged(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FZLandroid/graphics/RectF;FZFFLdev/flexy/controlcenter/Glass$Press;)V

    .line 362
    :goto_6b
    invoke-virtual {p0}, Ldev/flexy/controlcenter/Panel;->contentAlpha()F

    move-result v0

    mul-float/2addr v0, p3

    .line 363
    const v1, 0x3a83126f    # 0.001f

    cmpl-float v1, v0, v1

    if-lez v1, :cond_86

    .line 364
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v1

    .line 365
    iget-object v2, p0, Ldev/flexy/controlcenter/Panel;->rect:Landroid/graphics/RectF;

    invoke-virtual {p1, v2}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    iget v3, p0, Ldev/flexy/controlcenter/Panel;->radius:F

    iget-boolean v4, p0, Ldev/flexy/controlcenter/Panel;->continuous:Z

    invoke-static {p1, v2, v3, v4}, Ldev/flexy/controlcenter/NcIcons;->clip(Landroid/graphics/Canvas;Landroid/graphics/RectF;FZ)V

    .line 366
    invoke-virtual {p0, p1, p2, v0}, Ldev/flexy/controlcenter/Panel;->drawContent(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V

    .line 367
    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 369
    :cond_86
    invoke-virtual {p0, p1, p2, v10}, Ldev/flexy/controlcenter/Panel;->drawExtra(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V

    .line 370
    return-void

    :cond_8a
    move v0, v1

    .line 352
    goto :goto_16

    .line 360
    :cond_8c
    iget-object v2, p0, Ldev/flexy/controlcenter/Panel;->look:Ldev/flexy/controlcenter/Glass$Look;

    iget-object v3, p0, Ldev/flexy/controlcenter/Panel;->rect:Landroid/graphics/RectF;

    iget-boolean v5, p0, Ldev/flexy/controlcenter/Panel;->continuous:Z

    move-object v0, p2

    move-object v1, p1

    move v6, v10

    move-object v7, v11

    invoke-virtual/range {v0 .. v7}, Ldev/flexy/controlcenter/CCView;->glass(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FZFLdev/flexy/controlcenter/Glass$Press;)V

    goto :goto_6b
.end method

.method abstract drawContent(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
.end method

.method drawExtra(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    .registers 4

    .prologue
    .line 379
    return-void
.end method

.method fitOnScreen(Ldev/flexy/controlcenter/CCView;FF)F
    .registers 13

    .prologue
    const/high16 v8, 0x40000000    # 2.0f

    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v7, 0x0

    .line 402
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v2

    .line 403
    iget-object v1, p0, Ldev/flexy/controlcenter/Panel;->area:Landroid/graphics/RectF;

    invoke-virtual {p1, v1}, Ldev/flexy/controlcenter/CCView;->contentArea(Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object v3

    .line 404
    mul-float v4, p2, v2

    .line 405
    mul-float v5, p3, v2

    .line 407
    cmpl-float v1, v4, v7

    if-lez v1, :cond_6f

    cmpl-float v1, v5, v7

    if-lez v1, :cond_6f

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v1

    div-float/2addr v1, v4

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v6

    div-float/2addr v6, v5

    invoke-static {v1, v6}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 408
    :goto_2d
    cmpl-float v6, v1, v7

    if-gtz v6, :cond_6d

    .line 409
    :goto_31
    mul-float v1, v4, v0

    .line 410
    mul-float v4, v5, v0

    .line 411
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->screenWidth()I

    move-result v5

    int-to-float v5, v5

    div-float v2, v5, v2

    div-float/2addr v2, v8

    invoke-virtual {p1, v2}, Ldev/flexy/controlcenter/CCView;->sx(F)F

    move-result v2

    .line 412
    iget v5, v3, Landroid/graphics/RectF;->left:F

    iget v6, v3, Landroid/graphics/RectF;->right:F

    sub-float/2addr v6, v1

    div-float v7, v1, v8

    sub-float/2addr v2, v7

    invoke-static {v6, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v5, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 413
    iget v5, v3, Landroid/graphics/RectF;->top:F

    iget v6, v3, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v6, v4

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    div-float v7, v4, v8

    sub-float/2addr v3, v7

    invoke-static {v6, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v5, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 414
    iget-object v5, p0, Ldev/flexy/controlcenter/Panel;->to:Landroid/graphics/RectF;

    add-float/2addr v1, v2

    add-float/2addr v4, v3

    invoke-virtual {v5, v2, v3, v1, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 415
    return v0

    :cond_6d
    move v0, v1

    goto :goto_31

    :cond_6f
    move v1, v0

    goto :goto_2d
.end method

.method from(Landroid/graphics/RectF;F)Ldev/flexy/controlcenter/Panel;
    .registers 4

    .prologue
    const/4 v0, 0x0

    .line 114
    iput-object v0, p0, Ldev/flexy/controlcenter/Panel;->source:Ldev/flexy/controlcenter/Module;

    .line 115
    iput-object v0, p0, Ldev/flexy/controlcenter/Panel;->sourcePart:Ljava/lang/String;

    .line 116
    iget-object v0, p0, Ldev/flexy/controlcenter/Panel;->from:Landroid/graphics/RectF;

    invoke-virtual {v0, p1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 117
    iput p2, p0, Ldev/flexy/controlcenter/Panel;->fromRadius:F

    .line 118
    return-object p0
.end method

.method from(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;)Ldev/flexy/controlcenter/Panel;
    .registers 5

    .prologue
    const/4 v1, 0x0

    .line 81
    if-eqz p2, :cond_7

    iget-boolean v0, p2, Ldev/flexy/controlcenter/Module;->offGrid:Z

    if-eqz v0, :cond_14

    .line 82
    :cond_7
    iput-object v1, p0, Ldev/flexy/controlcenter/Panel;->source:Ldev/flexy/controlcenter/Module;

    .line 83
    iput-object v1, p0, Ldev/flexy/controlcenter/Panel;->sourcePart:Ljava/lang/String;

    .line 84
    iget-object v0, p0, Ldev/flexy/controlcenter/Panel;->from:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->setEmpty()V

    .line 85
    const/4 v0, 0x0

    iput v0, p0, Ldev/flexy/controlcenter/Panel;->fromRadius:F

    .line 92
    :goto_13
    return-object p0

    .line 88
    :cond_14
    iput-object p2, p0, Ldev/flexy/controlcenter/Panel;->source:Ldev/flexy/controlcenter/Module;

    .line 89
    iput-object v1, p0, Ldev/flexy/controlcenter/Panel;->sourcePart:Ljava/lang/String;

    .line 90
    iget-object v0, p0, Ldev/flexy/controlcenter/Panel;->from:Landroid/graphics/RectF;

    invoke-virtual {p2, p1, v0}, Ldev/flexy/controlcenter/Module;->screenRect(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;)Landroid/graphics/RectF;

    .line 91
    iget-object v0, p0, Ldev/flexy/controlcenter/Panel;->from:Landroid/graphics/RectF;

    invoke-virtual {p2, p1, v0}, Ldev/flexy/controlcenter/Module;->radius(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;)F

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/Panel;->fromRadius:F

    goto :goto_13
.end method

.method fromPart(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;Ljava/lang/String;)Ldev/flexy/controlcenter/Panel;
    .registers 7

    .prologue
    .line 100
    if-eqz p2, :cond_6

    iget-boolean v0, p2, Ldev/flexy/controlcenter/Module;->offGrid:Z

    if-eqz v0, :cond_b

    :cond_6
    invoke-virtual {p0, p1, p2}, Ldev/flexy/controlcenter/Panel;->from(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;)Ldev/flexy/controlcenter/Panel;

    move-result-object p0

    .line 109
    :goto_a
    return-object p0

    .line 101
    :cond_b
    if-eqz p3, :cond_18

    invoke-virtual {p2, p3}, Ldev/flexy/controlcenter/Module;->part(Ljava/lang/String;)Ldev/flexy/controlcenter/Module$Part;

    move-result-object v0

    .line 102
    :goto_11
    if-nez v0, :cond_1a

    invoke-virtual {p0, p1, p2}, Ldev/flexy/controlcenter/Panel;->from(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;)Ldev/flexy/controlcenter/Panel;

    move-result-object p0

    goto :goto_a

    .line 101
    :cond_18
    const/4 v0, 0x0

    goto :goto_11

    .line 103
    :cond_1a
    iput-object p2, p0, Ldev/flexy/controlcenter/Panel;->source:Ldev/flexy/controlcenter/Module;

    .line 104
    iput-object p3, p0, Ldev/flexy/controlcenter/Panel;->sourcePart:Ljava/lang/String;

    .line 105
    const/4 v1, 0x0

    iput-boolean v1, p0, Ldev/flexy/controlcenter/Panel;->hideSource:Z

    .line 106
    iget-object v1, p0, Ldev/flexy/controlcenter/Panel;->from:Landroid/graphics/RectF;

    iget-object v0, v0, Ldev/flexy/controlcenter/Module$Part;->r:Landroid/graphics/RectF;

    invoke-virtual {v1, v0}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 107
    iget-object v0, p0, Ldev/flexy/controlcenter/Panel;->from:Landroid/graphics/RectF;

    const/4 v1, 0x0

    iget v2, p2, Ldev/flexy/controlcenter/Module;->page:I

    invoke-virtual {p1, v2}, Ldev/flexy/controlcenter/CCView;->pageOffset(I)F

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/RectF;->offset(FF)V

    .line 108
    iget-object v0, p0, Ldev/flexy/controlcenter/Panel;->from:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    iget-object v1, p0, Ldev/flexy/controlcenter/Panel;->from:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    iput v0, p0, Ldev/flexy/controlcenter/Panel;->fromRadius:F

    goto :goto_a
.end method

.method keepsOnRotation()Z
    .registers 3

    .prologue
    const/4 v0, 0x1

    .line 154
    iget v1, p0, Ldev/flexy/controlcenter/Panel;->kind:I

    if-ne v1, v0, :cond_6

    :goto_5
    return v0

    :cond_6
    const/4 v0, 0x0

    goto :goto_5
.end method

.method abstract layout(Ldev/flexy/controlcenter/CCView;)V
.end method

.method onBack(Ldev/flexy/controlcenter/CCView;)Z
    .registers 3

    .prologue
    .line 136
    const/4 v0, 0x0

    return v0
.end method

.method onClosed(Ldev/flexy/controlcenter/CCView;)V
    .registers 2

    .prologue
    .line 146
    return-void
.end method

.method onOrientationChanged(Ldev/flexy/controlcenter/CCView;)V
    .registers 2

    .prologue
    .line 162
    return-void
.end method

.method onTouch(Ldev/flexy/controlcenter/CCView;Landroid/view/MotionEvent;FF)V
    .registers 5

    .prologue
    .line 132
    return-void
.end method

.method openDamping()F
    .registers 2

    .prologue
    .line 181
    const v0, 0x3f51eb85    # 0.82f

    return v0
.end method

.method openResponse()F
    .registers 2

    .prologue
    .line 177
    const v0, 0x3ec28f5c    # 0.38f

    return v0
.end method

.method progress()F
    .registers 2

    .prologue
    .line 211
    iget-object v0, p0, Ldev/flexy/controlcenter/Panel;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    iget v0, v0, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    return v0
.end method

.method final relayout(Ldev/flexy/controlcenter/CCView;)V
    .registers 8

    .prologue
    const/4 v3, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    .line 245
    iget-boolean v0, p0, Ldev/flexy/controlcenter/Panel;->attached:Z

    if-nez v0, :cond_8

    .line 268
    :cond_7
    :goto_7
    return-void

    .line 246
    :cond_8
    const/4 v0, 0x0

    .line 247
    iget-object v1, p0, Ldev/flexy/controlcenter/Panel;->source:Ldev/flexy/controlcenter/Module;

    if-eqz v1, :cond_42

    iget-object v1, p0, Ldev/flexy/controlcenter/Panel;->source:Ldev/flexy/controlcenter/Module;

    iget-boolean v1, v1, Ldev/flexy/controlcenter/Module;->offGrid:Z

    if-eqz v1, :cond_42

    .line 249
    iget-object v0, p0, Ldev/flexy/controlcenter/Panel;->from:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->setEmpty()V

    .line 250
    const/4 v0, 0x1

    .line 263
    :cond_19
    :goto_19
    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/Panel;->layout(Ldev/flexy/controlcenter/CCView;)V

    .line 264
    if-eqz v0, :cond_7

    .line 265
    iget-object v0, p0, Ldev/flexy/controlcenter/Panel;->from:Landroid/graphics/RectF;

    iget-object v1, p0, Ldev/flexy/controlcenter/Panel;->to:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    sub-float/2addr v1, v5

    iget-object v2, p0, Ldev/flexy/controlcenter/Panel;->to:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    sub-float/2addr v2, v5

    iget-object v3, p0, Ldev/flexy/controlcenter/Panel;->to:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    add-float/2addr v3, v5

    iget-object v4, p0, Ldev/flexy/controlcenter/Panel;->to:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    add-float/2addr v4, v5

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 266
    iput v5, p0, Ldev/flexy/controlcenter/Panel;->fromRadius:F

    goto :goto_7

    .line 251
    :cond_42
    iget-object v1, p0, Ldev/flexy/controlcenter/Panel;->source:Ldev/flexy/controlcenter/Module;

    if-eqz v1, :cond_19

    .line 252
    iget-object v1, p0, Ldev/flexy/controlcenter/Panel;->sourcePart:Ljava/lang/String;

    if-eqz v1, :cond_7e

    iget-object v1, p0, Ldev/flexy/controlcenter/Panel;->source:Ldev/flexy/controlcenter/Module;

    iget-object v2, p0, Ldev/flexy/controlcenter/Panel;->sourcePart:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ldev/flexy/controlcenter/Module;->part(Ljava/lang/String;)Ldev/flexy/controlcenter/Module$Part;

    move-result-object v1

    .line 253
    :goto_52
    if-eqz v1, :cond_80

    .line 254
    iget-object v2, p0, Ldev/flexy/controlcenter/Panel;->from:Landroid/graphics/RectF;

    iget-object v1, v1, Ldev/flexy/controlcenter/Module$Part;->r:Landroid/graphics/RectF;

    invoke-virtual {v2, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 255
    iget-object v1, p0, Ldev/flexy/controlcenter/Panel;->from:Landroid/graphics/RectF;

    iget-object v2, p0, Ldev/flexy/controlcenter/Panel;->source:Ldev/flexy/controlcenter/Module;

    iget v2, v2, Ldev/flexy/controlcenter/Module;->page:I

    invoke-virtual {p1, v2}, Ldev/flexy/controlcenter/CCView;->pageOffset(I)F

    move-result v2

    invoke-virtual {v1, v3, v2}, Landroid/graphics/RectF;->offset(FF)V

    .line 256
    iget-object v1, p0, Ldev/flexy/controlcenter/Panel;->from:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    iget-object v2, p0, Ldev/flexy/controlcenter/Panel;->from:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    iput v1, p0, Ldev/flexy/controlcenter/Panel;->fromRadius:F

    goto :goto_19

    .line 252
    :cond_7e
    const/4 v1, 0x0

    goto :goto_52

    .line 257
    :cond_80
    iget-object v1, p0, Ldev/flexy/controlcenter/Panel;->sourcePart:Ljava/lang/String;

    if-nez v1, :cond_19

    .line 258
    iget-object v1, p0, Ldev/flexy/controlcenter/Panel;->from:Landroid/graphics/RectF;

    iget-object v2, p0, Ldev/flexy/controlcenter/Panel;->source:Ldev/flexy/controlcenter/Module;

    iget-object v2, v2, Ldev/flexy/controlcenter/Module;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v1, v2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 259
    iget-object v1, p0, Ldev/flexy/controlcenter/Panel;->from:Landroid/graphics/RectF;

    iget-object v2, p0, Ldev/flexy/controlcenter/Panel;->source:Ldev/flexy/controlcenter/Module;

    iget v2, v2, Ldev/flexy/controlcenter/Module;->page:I

    invoke-virtual {p1, v2}, Ldev/flexy/controlcenter/CCView;->pageOffset(I)F

    move-result v2

    invoke-virtual {v1, v3, v2}, Landroid/graphics/RectF;->offset(FF)V

    .line 260
    iget-object v1, p0, Ldev/flexy/controlcenter/Panel;->source:Ldev/flexy/controlcenter/Module;

    iget-object v2, p0, Ldev/flexy/controlcenter/Panel;->from:Landroid/graphics/RectF;

    invoke-virtual {v1, p1, v2}, Ldev/flexy/controlcenter/Module;->radius(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;)F

    move-result v1

    iput v1, p0, Ldev/flexy/controlcenter/Panel;->fromRadius:F

    goto/16 :goto_19
.end method

.method restGone()F
    .registers 2

    .prologue
    .line 198
    iget-object v0, p0, Ldev/flexy/controlcenter/Panel;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    iget v0, v0, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    invoke-static {v0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v0

    return v0
.end method

.method sourceReturn()F
    .registers 2

    .prologue
    .line 206
    const v0, 0x3eaaaaab

    return v0
.end method

.method step(Ldev/flexy/controlcenter/CCView;F)Z
    .registers 16

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    const/high16 v12, 0x3f800000    # 1.0f

    const/high16 v11, 0x3f000000    # 0.5f

    .line 292
    iget-object v0, p0, Ldev/flexy/controlcenter/Panel;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v0, p2}, Ldev/flexy/controlcenter/Glass$Spring;->step(F)Z

    move-result v3

    .line 293
    iget-object v0, p0, Ldev/flexy/controlcenter/Panel;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    iget v0, v0, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    .line 294
    iget-object v4, p0, Ldev/flexy/controlcenter/Panel;->rect:Landroid/graphics/RectF;

    iget-object v5, p0, Ldev/flexy/controlcenter/Panel;->from:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->left:F

    iget-object v6, p0, Ldev/flexy/controlcenter/Panel;->to:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->left:F

    iget-object v7, p0, Ldev/flexy/controlcenter/Panel;->from:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->left:F

    sub-float/2addr v6, v7

    mul-float/2addr v6, v0

    add-float/2addr v5, v6

    iget-object v6, p0, Ldev/flexy/controlcenter/Panel;->from:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->top:F

    iget-object v7, p0, Ldev/flexy/controlcenter/Panel;->to:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->top:F

    iget-object v8, p0, Ldev/flexy/controlcenter/Panel;->from:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->top:F

    sub-float/2addr v7, v8

    mul-float/2addr v7, v0

    add-float/2addr v6, v7

    iget-object v7, p0, Ldev/flexy/controlcenter/Panel;->from:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->right:F

    iget-object v8, p0, Ldev/flexy/controlcenter/Panel;->to:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->right:F

    iget-object v9, p0, Ldev/flexy/controlcenter/Panel;->from:Landroid/graphics/RectF;

    iget v9, v9, Landroid/graphics/RectF;->right:F

    sub-float/2addr v8, v9

    mul-float/2addr v8, v0

    add-float/2addr v7, v8

    iget-object v8, p0, Ldev/flexy/controlcenter/Panel;->from:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->bottom:F

    iget-object v9, p0, Ldev/flexy/controlcenter/Panel;->to:Landroid/graphics/RectF;

    iget v9, v9, Landroid/graphics/RectF;->bottom:F

    iget-object v10, p0, Ldev/flexy/controlcenter/Panel;->from:Landroid/graphics/RectF;

    iget v10, v10, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v9, v10

    mul-float/2addr v9, v0

    add-float/2addr v8, v9

    invoke-virtual {v4, v5, v6, v7, v8}, Landroid/graphics/RectF;->set(FFFF)V

    .line 297
    iget-object v4, p0, Ldev/flexy/controlcenter/Panel;->rect:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->width()F

    move-result v4

    cmpg-float v4, v4, v12

    if-ltz v4, :cond_65

    iget-object v4, p0, Ldev/flexy/controlcenter/Panel;->rect:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->height()F

    move-result v4

    cmpg-float v4, v4, v12

    if-gez v4, :cond_86

    .line 298
    :cond_65
    iget-object v4, p0, Ldev/flexy/controlcenter/Panel;->rect:Landroid/graphics/RectF;

    iget-object v5, p0, Ldev/flexy/controlcenter/Panel;->rect:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->centerX()F

    move-result v5

    sub-float/2addr v5, v11

    iget-object v6, p0, Ldev/flexy/controlcenter/Panel;->rect:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->centerY()F

    move-result v6

    sub-float/2addr v6, v11

    iget-object v7, p0, Ldev/flexy/controlcenter/Panel;->rect:Landroid/graphics/RectF;

    invoke-virtual {v7}, Landroid/graphics/RectF;->centerX()F

    move-result v7

    add-float/2addr v7, v11

    iget-object v8, p0, Ldev/flexy/controlcenter/Panel;->rect:Landroid/graphics/RectF;

    .line 299
    invoke-virtual {v8}, Landroid/graphics/RectF;->centerY()F

    move-result v8

    add-float/2addr v8, v11

    .line 298
    invoke-virtual {v4, v5, v6, v7, v8}, Landroid/graphics/RectF;->set(FFFF)V

    .line 301
    :cond_86
    const/4 v4, 0x0

    iget v5, p0, Ldev/flexy/controlcenter/Panel;->fromRadius:F

    iget v6, p0, Ldev/flexy/controlcenter/Panel;->toRadius:F

    iget v7, p0, Ldev/flexy/controlcenter/Panel;->fromRadius:F

    sub-float/2addr v6, v7

    mul-float/2addr v6, v0

    add-float/2addr v5, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    iput v4, p0, Ldev/flexy/controlcenter/Panel;->radius:F

    .line 302
    iget-boolean v4, p0, Ldev/flexy/controlcenter/Panel;->closing:Z

    if-eqz v4, :cond_c1

    iget-object v4, p0, Ldev/flexy/controlcenter/Panel;->source:Ldev/flexy/controlcenter/Module;

    if-eqz v4, :cond_c1

    iget-boolean v4, p0, Ldev/flexy/controlcenter/Panel;->hideSource:Z

    if-eqz v4, :cond_c1

    .line 304
    const v4, 0x3d4ccccd    # 0.05f

    invoke-virtual {p0}, Ldev/flexy/controlcenter/Panel;->sourceReturn()F

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    div-float/2addr v0, v4

    invoke-static {v0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v4

    .line 305
    iget-object v5, p0, Ldev/flexy/controlcenter/Panel;->source:Ldev/flexy/controlcenter/Module;

    cmpl-float v0, v4, v12

    if-ltz v0, :cond_c9

    move v0, v1

    :goto_b9
    iput-boolean v0, v5, Ldev/flexy/controlcenter/Module;->hidden:Z

    .line 306
    iget-object v0, p0, Ldev/flexy/controlcenter/Panel;->source:Ldev/flexy/controlcenter/Module;

    sub-float v4, v12, v4

    iput v4, v0, Ldev/flexy/controlcenter/Module;->panelAlpha:F

    .line 308
    :cond_c1
    if-nez v3, :cond_c7

    iget-boolean v0, p0, Ldev/flexy/controlcenter/Panel;->closing:Z

    if-eqz v0, :cond_c8

    :cond_c7
    move v2, v1

    :cond_c8
    return v2

    :cond_c9
    move v0, v2

    .line 305
    goto :goto_b9
.end method
