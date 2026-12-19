.class final Ldev/flexy/controlcenter/DSTorchPanel;
.super Ldev/flexy/controlcenter/DSSliderPanel;
.source "DSTorchPanel.java"


# static fields
.field static final FILL:I = 0x4d96cdff

.field static final GLYPH_ABOVE:F = 101.4f

.field private static final GLYPH_HALF:F = 26.0f

.field static final GLYPH_SCALE:F = 1.75f

.field static final GLYPH_SIDE:F = 64.0f

.field static final LEVELS:I = 0x5

.field static final LINE:I = 0x45ffffff

.field static final LINE_W:F = 0.7f


# instance fields
.field private final area:Landroid/graphics/RectF;

.field private big:Z

.field private final fill:Ldev/flexy/controlcenter/Glass$Spring;

.field private glyphMinY:F

.field private land:Z

.field private level:I

.field private final mixed:Ldev/flexy/controlcenter/Glass$Look;

.field private titled:Z

.field private usable:Z

.field private wroteAt:J


# direct methods
.method constructor <init>()V
    .registers 6

    .prologue
    const/4 v1, 0x0

    .line 66
    invoke-direct {p0}, Ldev/flexy/controlcenter/DSSliderPanel;-><init>()V

    .line 52
    new-instance v0, Ldev/flexy/controlcenter/Glass$Spring;

    const v2, 0x3f666666    # 0.9f

    const/high16 v3, 0x3e800000    # 0.25f

    invoke-static {v3}, Ldev/flexy/controlcenter/Style;->stiffness(F)F

    move-result v3

    const v4, 0x3b03126f    # 0.002f

    invoke-direct {v0, v2, v3, v4}, Ldev/flexy/controlcenter/Glass$Spring;-><init>(FFF)V

    iput-object v0, p0, Ldev/flexy/controlcenter/DSTorchPanel;->fill:Ldev/flexy/controlcenter/Glass$Spring;

    .line 56
    new-instance v0, Ldev/flexy/controlcenter/Glass$Look;

    invoke-direct {v0}, Ldev/flexy/controlcenter/Glass$Look;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/DSTorchPanel;->mixed:Ldev/flexy/controlcenter/Glass$Look;

    .line 64
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/DSTorchPanel;->area:Landroid/graphics/RectF;

    .line 67
    invoke-static {}, Ldev/flexy/controlcenter/DSState;->install()V

    .line 68
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->torch()Z

    move-result v0

    if-eqz v0, :cond_4f

    invoke-static {}, Ldev/flexy/controlcenter/DSState;->torchLevel()I

    move-result v0

    :goto_32
    iput v0, p0, Ldev/flexy/controlcenter/DSTorchPanel;->level:I

    .line 69
    iget-object v0, p0, Ldev/flexy/controlcenter/DSTorchPanel;->fill:Ldev/flexy/controlcenter/Glass$Spring;

    iget v2, p0, Ldev/flexy/controlcenter/DSTorchPanel;->level:I

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 70
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->torch()Z

    move-result v0

    if-nez v0, :cond_48

    invoke-static {}, Ldev/flexy/controlcenter/DSState;->torchUsable()Z

    move-result v0

    if-eqz v0, :cond_49

    :cond_48
    const/4 v1, 0x1

    :cond_49
    iput-boolean v1, p0, Ldev/flexy/controlcenter/DSTorchPanel;->usable:Z

    .line 72
    invoke-static {}, Ldev/flexy/controlcenter/DSState;->refreshTorch()V

    .line 73
    return-void

    :cond_4f
    move v0, v1

    .line 68
    goto :goto_32
.end method

.method private drawSourceTitles(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;F)V
    .registers 19

    .prologue
    .line 251
    iget-object v8, p0, Ldev/flexy/controlcenter/DSTorchPanel;->source:Ldev/flexy/controlcenter/Module;

    .line 252
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {p0}, Ldev/flexy/controlcenter/DSTorchPanel;->progress()F

    move-result v2

    const v3, 0x3e99999a    # 0.3f

    div-float/2addr v2, v3

    invoke-static {v2}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v2

    sub-float/2addr v1, v2

    mul-float v11, p4, v1

    .line 253
    if-eqz v8, :cond_1c

    const v1, 0x3b83126f    # 0.004f

    cmpg-float v1, v11, v1

    if-gtz v1, :cond_1d

    .line 278
    :cond_1c
    :goto_1c
    return-void

    .line 254
    :cond_1d
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->torch()Z

    move-result v12

    .line 255
    if-eqz v12, :cond_96

    const/high16 v1, 0x3f800000    # 1.0f

    move v7, v1

    .line 259
    :goto_26
    iget-boolean v1, p0, Ldev/flexy/controlcenter/DSTorchPanel;->big:Z

    if-eqz v1, :cond_99

    .line 260
    move-object/from16 v0, p3

    iget v1, v0, Landroid/graphics/RectF;->left:F

    const/high16 v2, 0x41880000    # 17.0f

    iget v3, p0, Ldev/flexy/controlcenter/DSTorchPanel;->pt:F

    mul-float/2addr v2, v3

    add-float v4, v1, v2

    .line 261
    move-object/from16 v0, p3

    iget v1, v0, Landroid/graphics/RectF;->top:F

    const/high16 v2, 0x42d60000    # 107.0f

    iget v3, p0, Ldev/flexy/controlcenter/DSTorchPanel;->pt:F

    mul-float/2addr v2, v3

    iget v3, v8, Ldev/flexy/controlcenter/Module;->h:I

    int-to-float v3, v3

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v3, v5

    mul-float/2addr v2, v3

    add-float v5, v1, v2

    .line 262
    const/high16 v6, 0x41700000    # 15.0f

    .line 270
    :goto_49
    move-object/from16 v0, p3

    iget v1, v0, Landroid/graphics/RectF;->right:F

    sub-float/2addr v1, v4

    const/high16 v2, 0x41400000    # 12.0f

    iget v3, p0, Ldev/flexy/controlcenter/DSTorchPanel;->pt:F

    mul-float/2addr v2, v3

    sub-float v9, v1, v2

    .line 271
    const/4 v1, 0x0

    cmpg-float v1, v9, v1

    if-lez v1, :cond_1c

    .line 272
    const/4 v1, -0x1

    const/high16 v2, -0x1000000

    invoke-static {v1, v2, v7}, Ldev/flexy/controlcenter/Style;->mix(IIF)I

    move-result v1

    .line 273
    const v2, -0x66000001

    const v3, -0x757572

    invoke-static {v2, v3, v7}, Ldev/flexy/controlcenter/Style;->mix(IIF)I

    move-result v13

    .line 274
    invoke-virtual {v8}, Ldev/flexy/controlcenter/Module;->title()Ljava/lang/String;

    move-result-object v3

    const/16 v7, 0x258

    invoke-static {v1, v11}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v8

    const/4 v10, 0x1

    move-object/from16 v1, p2

    move-object v2, p1

    invoke-virtual/range {v1 .. v10}, Ldev/flexy/controlcenter/CCView;->drawText(Landroid/graphics/Canvas;Ljava/lang/CharSequence;FFFIIFZ)F

    .line 276
    invoke-static {v12}, Ldev/flexy/controlcenter/Text;->onOff(Z)Ljava/lang/String;

    move-result-object v3

    const/high16 v1, 0x41880000    # 17.0f

    iget v2, p0, Ldev/flexy/controlcenter/DSTorchPanel;->pt:F

    mul-float/2addr v1, v2

    add-float/2addr v5, v1

    const/high16 v6, 0x41500000    # 13.0f

    const/16 v7, 0x190

    .line 277
    invoke-static {v13, v11}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v8

    const/4 v10, 0x1

    move-object/from16 v1, p2

    move-object v2, p1

    .line 276
    invoke-virtual/range {v1 .. v10}, Ldev/flexy/controlcenter/CCView;->drawText(Landroid/graphics/Canvas;Ljava/lang/CharSequence;FFFIIFZ)F

    goto :goto_1c

    .line 255
    :cond_96
    const/4 v1, 0x0

    move v7, v1

    goto :goto_26

    .line 264
    :cond_99
    const v1, 0x1fffffff

    const v2, 0xffffff

    invoke-static {v1, v2, v7}, Ldev/flexy/controlcenter/Style;->mix(IIF)I

    move-result v1

    .line 265
    move-object/from16 v0, p3

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/DSTorchPanel;->glyphCX(Landroid/graphics/RectF;)F

    move-result v3

    move-object/from16 v0, p3

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/DSTorchPanel;->glyphCY(Landroid/graphics/RectF;)F

    move-result v4

    const/high16 v2, 0x41980000    # 19.0f

    iget v5, p0, Ldev/flexy/controlcenter/DSTorchPanel;->pt:F

    mul-float/2addr v5, v2

    invoke-static {v1, v11}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v6

    move-object/from16 v1, p2

    move-object v2, p1

    invoke-virtual/range {v1 .. v6}, Ldev/flexy/controlcenter/CCView;->fillCircle(Landroid/graphics/Canvas;FFFI)V

    .line 266
    move-object/from16 v0, p3

    iget v1, v0, Landroid/graphics/RectF;->left:F

    const v2, 0x427a6666    # 62.6f

    iget v3, p0, Ldev/flexy/controlcenter/DSTorchPanel;->pt:F

    mul-float/2addr v2, v3

    add-float v4, v1, v2

    .line 267
    invoke-virtual/range {p3 .. p3}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    const/high16 v2, 0x40600000    # 3.5f

    iget v3, p0, Ldev/flexy/controlcenter/DSTorchPanel;->pt:F

    mul-float/2addr v2, v3

    sub-float v5, v1, v2

    .line 268
    const/high16 v6, 0x41600000    # 14.0f

    goto/16 :goto_49
.end method

.method private glassK()F
    .registers 3

    .prologue
    .line 182
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->torch()Z

    move-result v0

    if-eqz v0, :cond_13

    invoke-virtual {p0}, Ldev/flexy/controlcenter/DSTorchPanel;->progress()F

    move-result v0

    const v1, 0x3f19999a    # 0.6f

    div-float/2addr v0, v1

    invoke-static {v0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v0

    :goto_12
    return v0

    :cond_13
    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_12
.end method

.method private glyphCX(Landroid/graphics/RectF;)F
    .registers 6

    .prologue
    .line 235
    invoke-virtual {p1}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    iget v1, p0, Ldev/flexy/controlcenter/DSTorchPanel;->srcDX:F

    add-float/2addr v1, v0

    .line 236
    iget-boolean v0, p0, Ldev/flexy/controlcenter/DSTorchPanel;->land:Z

    if-eqz v0, :cond_1b

    iget v0, p1, Landroid/graphics/RectF;->left:F

    const/high16 v2, 0x42800000    # 64.0f

    iget v3, p0, Ldev/flexy/controlcenter/DSTorchPanel;->pt:F

    mul-float/2addr v2, v3

    sub-float/2addr v0, v2

    .line 237
    :goto_13
    sub-float/2addr v0, v1

    invoke-virtual {p0}, Ldev/flexy/controlcenter/DSTorchPanel;->glyphK()F

    move-result v2

    mul-float/2addr v0, v2

    add-float/2addr v0, v1

    return v0

    .line 236
    :cond_1b
    invoke-virtual {p1}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    goto :goto_13
.end method

.method private glyphCY(Landroid/graphics/RectF;)F
    .registers 7

    .prologue
    .line 241
    iget v0, p1, Landroid/graphics/RectF;->bottom:F

    iget v1, p0, Ldev/flexy/controlcenter/DSTorchPanel;->srcDY:F

    sub-float v1, v0, v1

    .line 242
    iget-boolean v0, p0, Ldev/flexy/controlcenter/DSTorchPanel;->land:Z

    if-eqz v0, :cond_16

    invoke-virtual {p1}, Landroid/graphics/RectF;->centerY()F

    move-result v0

    .line 243
    :goto_e
    sub-float/2addr v0, v1

    invoke-virtual {p0}, Ldev/flexy/controlcenter/DSTorchPanel;->glyphK()F

    move-result v2

    mul-float/2addr v0, v2

    add-float/2addr v0, v1

    return v0

    .line 242
    :cond_16
    iget v0, p0, Ldev/flexy/controlcenter/DSTorchPanel;->glyphMinY:F

    iget v2, p1, Landroid/graphics/RectF;->top:F

    const v3, 0x42cacccd    # 101.4f

    iget v4, p0, Ldev/flexy/controlcenter/DSTorchPanel;->pt:F

    mul-float/2addr v3, v4

    sub-float/2addr v2, v3

    invoke-static {v0, v2}, Ljava/lang/Math;->max(FF)F

    move-result v0

    goto :goto_e
.end method

.method private set(Ldev/flexy/controlcenter/CCView;IZ)V
    .registers 10

    .prologue
    const/4 v0, 0x0

    .line 129
    const/4 v1, 0x5

    invoke-static {v1, p2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 130
    iget v2, p0, Ldev/flexy/controlcenter/DSTorchPanel;->level:I

    if-eq v1, v2, :cond_13

    const/16 v2, 0x1b

    invoke-virtual {p1, v2}, Ldev/flexy/controlcenter/CCView;->haptic(I)V

    .line 131
    :cond_13
    iput v1, p0, Ldev/flexy/controlcenter/DSTorchPanel;->level:I

    .line 132
    iget-object v2, p0, Ldev/flexy/controlcenter/DSTorchPanel;->fill:Ldev/flexy/controlcenter/Glass$Spring;

    int-to-float v3, v1

    const/high16 v4, 0x3e800000    # 0.25f

    const v5, 0x3f666666    # 0.9f

    invoke-static {v2, v3, v4, v5}, Ldev/flexy/controlcenter/TorchLevels;->snap(Ldev/flexy/controlcenter/Glass$Spring;FFF)V

    .line 133
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Ldev/flexy/controlcenter/DSTorchPanel;->wroteAt:J

    .line 134
    if-eqz p3, :cond_2b

    if-lez v1, :cond_2b

    const/4 v0, 0x1

    :cond_2b
    invoke-static {v1, v0}, Ldev/flexy/controlcenter/DSState;->setTorchLevel(IZ)V

    .line 135
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->invalidateSoon()V

    .line 136
    return-void
.end method


# virtual methods
.method draw(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    .registers 13

    .prologue
    const/4 v6, -0x1

    .line 219
    invoke-super {p0, p1, p2, p3}, Ldev/flexy/controlcenter/DSSliderPanel;->draw(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V

    .line 220
    iget-object v0, p0, Ldev/flexy/controlcenter/DSTorchPanel;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    iget v0, v0, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    invoke-static {v0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v0

    .line 222
    iget-boolean v1, p0, Ldev/flexy/controlcenter/DSTorchPanel;->closing:Z

    if-eqz v1, :cond_29

    const/high16 v1, 0x40400000    # 3.0f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v0

    :goto_17
    mul-float v7, p3, v0

    .line 223
    iget-boolean v0, p0, Ldev/flexy/controlcenter/DSTorchPanel;->usable:Z

    if-nez v0, :cond_21

    const v0, 0x3ecccccd    # 0.4f

    mul-float/2addr v7, v0

    .line 224
    :cond_21
    const v0, 0x3b03126f    # 0.002f

    cmpg-float v0, v7, v0

    if-gtz v0, :cond_2c

    .line 231
    :goto_28
    return-void

    .line 222
    :cond_29
    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_17

    .line 225
    :cond_2c
    invoke-virtual {p0}, Ldev/flexy/controlcenter/DSTorchPanel;->glyphK()F

    move-result v0

    .line 226
    iget v1, p0, Ldev/flexy/controlcenter/DSTorchPanel;->pt:F

    iget v2, p0, Ldev/flexy/controlcenter/DSTorchPanel;->srcScale:F

    const/high16 v3, 0x3fe00000    # 1.75f

    iget v4, p0, Ldev/flexy/controlcenter/DSTorchPanel;->srcScale:F

    sub-float/2addr v3, v4

    mul-float/2addr v0, v3

    add-float/2addr v0, v2

    mul-float v5, v1, v0

    .line 228
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->torch()Z

    move-result v0

    if-eqz v0, :cond_4e

    const v0, -0xff7701

    invoke-direct {p0}, Ldev/flexy/controlcenter/DSTorchPanel;->glassK()F

    move-result v1

    invoke-static {v0, v6, v1}, Ldev/flexy/controlcenter/Style;->mix(IIF)I

    move-result v6

    .line 229
    :cond_4e
    const-string v1, "flashlight"

    const-string v2, "flashlight.on"

    iget-object v0, p0, Ldev/flexy/controlcenter/DSTorchPanel;->track:Landroid/graphics/RectF;

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/DSTorchPanel;->glyphCX(Landroid/graphics/RectF;)F

    move-result v3

    iget-object v0, p0, Ldev/flexy/controlcenter/DSTorchPanel;->track:Landroid/graphics/RectF;

    .line 230
    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/DSTorchPanel;->glyphCY(Landroid/graphics/RectF;)F

    move-result v4

    iget-object v0, p0, Ldev/flexy/controlcenter/DSTorchPanel;->fill:Ldev/flexy/controlcenter/Glass$Spring;

    iget v0, v0, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    invoke-static {v0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v8

    move-object v0, p1

    .line 229
    invoke-static/range {v0 .. v8}, Ldev/flexy/controlcenter/ToggleModule;->drawStates(Landroid/graphics/Canvas;Ljava/lang/String;Ljava/lang/String;FFFIFF)V

    goto :goto_28
.end method

.method drawTrack(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;FF)V
    .registers 16

    .prologue
    # 3.61: the segments as on the iPad (TorchLevels)
    invoke-virtual {p0}, Ldev/flexy/controlcenter/DSTorchPanel;->contentAlpha()F

    move-result v6

    iget v4, p0, Ldev/flexy/controlcenter/DSTorchPanel;->level:I

    iget-boolean v5, p0, Ldev/flexy/controlcenter/DSTorchPanel;->usable:Z

    move-object v0, p1

    move-object v1, p2

    move-object v2, p3

    move v3, p5

    invoke-static/range {v0 .. v6}, Ldev/flexy/controlcenter/TorchLevels;->draw(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;FIZF)V

    iget-boolean v0, p0, Ldev/flexy/controlcenter/DSTorchPanel;->titled:Z

    if-eqz v0, :cond_end

    move v3, p5

    if-nez v5, :cond_titles

    const v0, 0x3ecccccd    # 0.4f

    mul-float/2addr v3, v0

    :cond_titles
    invoke-direct {p0, p1, p2, p3, v3}, Ldev/flexy/controlcenter/DSTorchPanel;->drawSourceTitles(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;F)V

    :cond_end
    return-void
.end method

.method endTicks()Z
    .registers 2

    .prologue
    .line 91
    const/4 v0, 0x0

    return v0
.end method

.method layout(Ldev/flexy/controlcenter/CCView;)V
    .registers 5

    .prologue
    .line 77
    invoke-super {p0, p1}, Ldev/flexy/controlcenter/DSSliderPanel;->layout(Ldev/flexy/controlcenter/CCView;)V

    .line 78
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->landscape()Z

    move-result v0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/DSTorchPanel;->land:Z

    .line 80
    iget-boolean v0, p0, Ldev/flexy/controlcenter/DSTorchPanel;->land:Z

    if-eqz v0, :cond_1b

    iget-object v0, p0, Ldev/flexy/controlcenter/DSTorchPanel;->to:Landroid/graphics/RectF;

    const/high16 v1, 0x42800000    # 64.0f

    iget v2, p0, Ldev/flexy/controlcenter/DSTorchPanel;->pt:F

    mul-float/2addr v1, v2

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/graphics/RectF;->offset(FF)V

    .line 81
    :cond_1b
    iget-object v0, p0, Ldev/flexy/controlcenter/DSTorchPanel;->area:Landroid/graphics/RectF;

    invoke-virtual {p1, v0}, Ldev/flexy/controlcenter/CCView;->contentArea(Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object v0

    iget v0, v0, Landroid/graphics/RectF;->top:F

    const/high16 v1, 0x41d00000    # 26.0f

    iget v2, p0, Ldev/flexy/controlcenter/DSTorchPanel;->pt:F

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    iput v0, p0, Ldev/flexy/controlcenter/DSTorchPanel;->glyphMinY:F

    .line 82
    return-void
.end method

.method onTrackTap(Ldev/flexy/controlcenter/CCView;FF)V
    .registers 6

    .prologue
    # 3.61: the tapped segment; the bottom one is off (TorchLevels)
    iget-object v0, p0, Ldev/flexy/controlcenter/DSTorchPanel;->track:Landroid/graphics/RectF;

    invoke-static {v0, p3}, Ldev/flexy/controlcenter/TorchLevels;->fromTap(Landroid/graphics/RectF;F)I

    move-result v0

    const/4 v1, 0x1

    invoke-direct {p0, p1, v0, v1}, Ldev/flexy/controlcenter/DSTorchPanel;->set(Ldev/flexy/controlcenter/CCView;IZ)V

    return-void
.end method

.method onValue(Ldev/flexy/controlcenter/CCView;FZ)V
    .registers 6

    .prologue
    .line 140
    # 3.61: the step under the finger (TorchLevels)
    invoke-static {p2}, Ldev/flexy/controlcenter/TorchLevels;->fromValue(F)I

    move-result v0

    .line 141
    iget v1, p0, Ldev/flexy/controlcenter/DSTorchPanel;->level:I

    if-eq v0, v1, :cond_f

    const/4 v1, 0x0

    invoke-direct {p0, p1, v0, v1}, Ldev/flexy/controlcenter/DSTorchPanel;->set(Ldev/flexy/controlcenter/CCView;IZ)V

    .line 143
    :cond_f
    if-eqz p3, :cond_17

    iget v0, p0, Ldev/flexy/controlcenter/DSTorchPanel;->level:I

    const/4 v1, 0x1

    invoke-direct {p0, p1, v0, v1}, Ldev/flexy/controlcenter/DSTorchPanel;->set(Ldev/flexy/controlcenter/CCView;IZ)V

    .line 144
    :cond_17
    return-void
.end method

.method placeSource(Ldev/flexy/controlcenter/CCView;)V
    .registers 8

    .prologue
    const/4 v1, 0x0

    const/high16 v5, 0x42000000    # 32.0f

    const/4 v4, 0x2

    const/4 v3, 0x1

    const/high16 v2, 0x40000000    # 2.0f

    .line 97
    invoke-virtual {p0}, Ldev/flexy/controlcenter/DSTorchPanel;->placedSource()Ldev/flexy/controlcenter/Module;

    move-result-object v0

    .line 98
    iput-boolean v1, p0, Ldev/flexy/controlcenter/DSTorchPanel;->titled:Z

    .line 99
    iput-boolean v1, p0, Ldev/flexy/controlcenter/DSTorchPanel;->big:Z

    .line 100
    if-eqz v0, :cond_3f

    iget v1, v0, Ldev/flexy/controlcenter/Module;->w:I

    if-lt v1, v4, :cond_3f

    iget v1, v0, Ldev/flexy/controlcenter/Module;->h:I

    if-lt v1, v4, :cond_3f

    .line 101
    iget-object v0, p0, Ldev/flexy/controlcenter/DSTorchPanel;->from:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    iget v1, p0, Ldev/flexy/controlcenter/DSTorchPanel;->pt:F

    mul-float/2addr v1, v5

    add-float/2addr v0, v1

    iget-object v1, p0, Ldev/flexy/controlcenter/DSTorchPanel;->from:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    sub-float/2addr v0, v1

    iput v0, p0, Ldev/flexy/controlcenter/DSTorchPanel;->srcDX:F

    .line 102
    iget-object v0, p0, Ldev/flexy/controlcenter/DSTorchPanel;->from:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    iget v1, p0, Ldev/flexy/controlcenter/DSTorchPanel;->pt:F

    mul-float/2addr v1, v5

    sub-float/2addr v0, v1

    iput v0, p0, Ldev/flexy/controlcenter/DSTorchPanel;->srcDY:F

    .line 103
    const/high16 v0, 0x3f400000    # 0.75f

    iput v0, p0, Ldev/flexy/controlcenter/DSTorchPanel;->srcScale:F

    .line 104
    iput-boolean v3, p0, Ldev/flexy/controlcenter/DSTorchPanel;->titled:Z

    .line 105
    iput-boolean v3, p0, Ldev/flexy/controlcenter/DSTorchPanel;->big:Z

    .line 116
    :goto_3e
    return-void

    .line 106
    :cond_3f
    if-eqz v0, :cond_6b

    iget v0, v0, Ldev/flexy/controlcenter/Module;->w:I

    if-lt v0, v4, :cond_6b

    .line 107
    iget-object v0, p0, Ldev/flexy/controlcenter/DSTorchPanel;->from:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    iget-object v1, p0, Ldev/flexy/controlcenter/DSTorchPanel;->from:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    div-float/2addr v1, v2

    add-float/2addr v0, v1

    iget-object v1, p0, Ldev/flexy/controlcenter/DSTorchPanel;->from:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    sub-float/2addr v0, v1

    iput v0, p0, Ldev/flexy/controlcenter/DSTorchPanel;->srcDX:F

    .line 108
    iget-object v0, p0, Ldev/flexy/controlcenter/DSTorchPanel;->from:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    div-float/2addr v0, v2

    iput v0, p0, Ldev/flexy/controlcenter/DSTorchPanel;->srcDY:F

    .line 109
    const v0, 0x3f19999a    # 0.6f

    iput v0, p0, Ldev/flexy/controlcenter/DSTorchPanel;->srcScale:F

    .line 110
    iput-boolean v3, p0, Ldev/flexy/controlcenter/DSTorchPanel;->titled:Z

    goto :goto_3e

    .line 112
    :cond_6b
    const/4 v0, 0x0

    iput v0, p0, Ldev/flexy/controlcenter/DSTorchPanel;->srcDX:F

    .line 113
    iget-object v0, p0, Ldev/flexy/controlcenter/DSTorchPanel;->from:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    div-float/2addr v0, v2

    iput v0, p0, Ldev/flexy/controlcenter/DSTorchPanel;->srcDY:F

    .line 114
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Ldev/flexy/controlcenter/DSTorchPanel;->srcScale:F

    goto :goto_3e
.end method

.method stepContent(Ldev/flexy/controlcenter/CCView;F)Z
    .registers 13

    .prologue
    const/4 v1, 0x0

    const v9, 0x3f666666    # 0.9f

    const/high16 v8, 0x3e800000    # 0.25f

    const/4 v2, 0x1

    .line 157
    iget-object v0, p0, Ldev/flexy/controlcenter/DSTorchPanel;->fill:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v0, p2}, Ldev/flexy/controlcenter/Glass$Spring;->step(F)Z

    move-result v3

    .line 160
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->torch()Z

    move-result v0

    if-nez v0, :cond_19

    invoke-static {}, Ldev/flexy/controlcenter/DSState;->torchUsable()Z

    move-result v0

    if-eqz v0, :cond_48

    :cond_19
    move v0, v2

    :goto_1a
    iput-boolean v0, p0, Ldev/flexy/controlcenter/DSTorchPanel;->usable:Z

    .line 161
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    iget-wide v6, p0, Ldev/flexy/controlcenter/DSTorchPanel;->wroteAt:J

    sub-long/2addr v4, v6

    .line 163
    const-wide/16 v6, 0x384

    cmp-long v0, v4, v6

    if-gtz v0, :cond_60

    move v0, v2

    .line 165
    :goto_2a
    iget-boolean v3, p0, Ldev/flexy/controlcenter/DSTorchPanel;->dragging:Z

    if-nez v3, :cond_47

    const-wide/16 v6, 0x320

    cmp-long v3, v4, v6

    if-lez v3, :cond_47

    .line 166
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->torch()Z

    move-result v3

    .line 167
    if-nez v3, :cond_4a

    iget v4, p0, Ldev/flexy/controlcenter/DSTorchPanel;->level:I

    if-lez v4, :cond_4a

    .line 168
    iput v1, p0, Ldev/flexy/controlcenter/DSTorchPanel;->level:I

    .line 169
    iget-object v0, p0, Ldev/flexy/controlcenter/DSTorchPanel;->fill:Ldev/flexy/controlcenter/Glass$Spring;

    const/4 v1, 0x0

    invoke-static {v0, v1, v8, v9}, Ldev/flexy/controlcenter/TorchLevels;->snap(Ldev/flexy/controlcenter/Glass$Spring;FFF)V

    move v0, v2

    .line 177
    :cond_47
    :goto_47
    return v0

    :cond_48
    move v0, v1

    .line 160
    goto :goto_1a

    .line 171
    :cond_4a
    if-eqz v3, :cond_47

    iget v1, p0, Ldev/flexy/controlcenter/DSTorchPanel;->level:I

    if-nez v1, :cond_47

    .line 172
    invoke-static {}, Ldev/flexy/controlcenter/DSState;->torchLevel()I

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/DSTorchPanel;->level:I

    .line 173
    iget-object v0, p0, Ldev/flexy/controlcenter/DSTorchPanel;->fill:Ldev/flexy/controlcenter/Glass$Spring;

    iget v1, p0, Ldev/flexy/controlcenter/DSTorchPanel;->level:I

    int-to-float v1, v1

    invoke-static {v0, v1, v8, v9}, Ldev/flexy/controlcenter/TorchLevels;->snap(Ldev/flexy/controlcenter/Glass$Spring;FFF)V

    move v0, v2

    .line 174
    goto :goto_47

    :cond_60
    move v0, v3

    goto :goto_2a
.end method

.method trackEnabled(Ldev/flexy/controlcenter/CCView;)Z
    .registers 4

    .prologue
    const/4 v0, 0x0

    .line 121
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->torch()Z

    move-result v1

    if-nez v1, :cond_d

    invoke-static {}, Ldev/flexy/controlcenter/DSState;->torchUsable()Z

    move-result v1

    if-eqz v1, :cond_f

    :cond_d
    const/4 v0, 0x1

    .line 125
    :goto_e
    return v0

    .line 122
    :cond_f
    iput-boolean v0, p0, Ldev/flexy/controlcenter/DSTorchPanel;->usable:Z

    .line 123
    invoke-static {}, Ldev/flexy/controlcenter/DSState;->showTorchUnavailable()V

    .line 124
    invoke-static {}, Ldev/flexy/controlcenter/DSState;->refreshTorch()V

    goto :goto_e
.end method

.method trackLook()Ldev/flexy/controlcenter/Glass$Look;
    .registers 5

    .prologue
    .line 188
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->torch()Z

    move-result v0

    if-nez v0, :cond_9

    sget-object v0, Ldev/flexy/controlcenter/CCView;->LOOK_MODULE:Ldev/flexy/controlcenter/Glass$Look;

    .line 189
    :goto_8
    return-object v0

    :cond_9
    iget-object v0, p0, Ldev/flexy/controlcenter/DSTorchPanel;->mixed:Ldev/flexy/controlcenter/Glass$Look;

    sget-object v1, Ldev/flexy/controlcenter/CCView;->LOOK_SELECTED:Ldev/flexy/controlcenter/Glass$Look;

    sget-object v2, Ldev/flexy/controlcenter/CCView;->LOOK_MODULE:Ldev/flexy/controlcenter/Glass$Look;

    invoke-direct {p0}, Ldev/flexy/controlcenter/DSTorchPanel;->glassK()F

    move-result v3

    invoke-virtual {v0, v1, v2, v3}, Ldev/flexy/controlcenter/Glass$Look;->lerp(Ldev/flexy/controlcenter/Glass$Look;Ldev/flexy/controlcenter/Glass$Look;F)Ldev/flexy/controlcenter/Glass$Look;

    move-result-object v0

    goto :goto_8
.end method

.method value()F
    .registers 2

    .prologue
    # 3.61: four steps above the "off" segment (TorchLevels)
    iget v0, p0, Ldev/flexy/controlcenter/DSTorchPanel;->level:I

    invoke-static {v0}, Ldev/flexy/controlcenter/TorchLevels;->value(I)F

    move-result v0

    return v0
.end method
