.class final Ldev/flexy/controlcenter/OwegvGlass;
.super Ljava/lang/Object;
.source "OwegvGlass.java"


# static fields
.field static final CLEAR:I = 0x3

.field static final DARK:I = 0x5

.field private static final EDGE_ON_SCREEN:Landroid/graphics/RectF;

.field private static final FILL:Landroid/graphics/Paint;

.field static final FROSTED:I = 0x4

.field static final IOS:I = 0x1

.field static final LIQUID:I = 0x2

.field private static final MATRIX:Landroid/graphics/Matrix;

.field static final OFF:I = 0x0

.field private static final PAINT:Landroid/graphics/Paint;

.field private static final R:Landroid/graphics/RectF;

.field private static final SCRIM:F = 0.6196078f

.field private static bdShader:Landroid/graphics/BitmapShader;

.field private static bdShaderFor:Landroid/graphics/Bitmap;

.field private static broken:Z

.field private static edgeBitmap:Landroid/graphics/Bitmap;

.field private static edgeOwner:Ldev/flexy/controlcenter/Glass;

.field private static shader:Landroid/graphics/RuntimeShader;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 35
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Ldev/flexy/controlcenter/OwegvGlass;->PAINT:Landroid/graphics/Paint;

    .line 36
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Ldev/flexy/controlcenter/OwegvGlass;->FILL:Landroid/graphics/Paint;

    .line 37
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/OwegvGlass;->MATRIX:Landroid/graphics/Matrix;

    .line 38
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/OwegvGlass;->R:Landroid/graphics/RectF;

    .line 43
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/OwegvGlass;->EDGE_ON_SCREEN:Landroid/graphics/RectF;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static active(Ldev/flexy/controlcenter/Glass;)Z
    .registers 3

    .line 69
    sget-boolean v0, Ldev/flexy/controlcenter/OwegvGlass;->broken:Z

    const/4 v1, 0x0

    if-nez v0, :cond_18

    sget v0, Ldev/flexy/controlcenter/Owegv;->preset:I

    if-eqz v0, :cond_18

    invoke-static {}, Ldev/flexy/controlcenter/Owegv;->ready()Z

    move-result v0

    if-nez v0, :cond_10

    goto :goto_18

    .line 70
    :cond_10
    invoke-static {p0}, Ldev/flexy/controlcenter/OwegvGlass;->source(Ldev/flexy/controlcenter/Glass;)Landroid/graphics/Bitmap;

    move-result-object p0

    if-eqz p0, :cond_17

    const/4 v1, 0x1

    :cond_17
    return v1

    .line 69
    :cond_18
    :goto_18
    return v1
.end method

.method private static clamp(FFF)F
    .registers 4

    .line 228
    cmpl-float v0, p0, p0

    if-eqz v0, :cond_5

    goto :goto_d

    :cond_5
    invoke-static {p2, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(FF)F

    move-result p1

    :goto_d
    return p1
.end method

.method static clearEdge(Ldev/flexy/controlcenter/Glass;)V
    .registers 2

    .line 61
    sget-object v0, Ldev/flexy/controlcenter/OwegvGlass;->edgeOwner:Ldev/flexy/controlcenter/Glass;

    if-ne v0, p0, :cond_9

    .line 62
    const/4 p0, 0x0

    sput-object p0, Ldev/flexy/controlcenter/OwegvGlass;->edgeOwner:Ldev/flexy/controlcenter/Glass;

    .line 63
    sput-object p0, Ldev/flexy/controlcenter/OwegvGlass;->edgeBitmap:Landroid/graphics/Bitmap;

    .line 65
    :cond_9
    return-void
.end method

.method static draw(Ldev/flexy/controlcenter/Glass;Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FZFLdev/flexy/controlcenter/Glass$Press;)Z
    .registers 19

    .line 81
    invoke-static {p0}, Ldev/flexy/controlcenter/OwegvGlass;->active(Ldev/flexy/controlcenter/Glass;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 82
    :cond_8
    invoke-virtual {p3}, Landroid/graphics/RectF;->width()F

    move-result v0

    const/4 v2, 0x0

    cmpg-float v0, v0, v2

    const/4 v3, 0x1

    if-lez v0, :cond_37

    invoke-virtual {p3}, Landroid/graphics/RectF;->height()F

    move-result v0

    cmpg-float v0, v0, v2

    if-lez v0, :cond_37

    cmpg-float v0, p6, v2

    if-gtz v0, :cond_1f

    goto :goto_37

    .line 84
    :cond_1f
    move-object v4, p0

    move-object v5, p1

    move-object v6, p2

    move-object v7, p3

    move v8, p4

    move/from16 v9, p6

    move-object/from16 v10, p7

    :try_start_28
    invoke-static/range {v4 .. v10}, Ldev/flexy/controlcenter/OwegvGlass;->shape(Ldev/flexy/controlcenter/Glass;Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FFLdev/flexy/controlcenter/Glass$Press;)Z

    move-result v0
    :try_end_2c
    .catchall {:try_start_28 .. :try_end_2c} :catchall_2d

    return v0

    .line 85
    :catchall_2d
    move-exception v0

    move-object v2, v0

    .line 86
    sput-boolean v3, Ldev/flexy/controlcenter/OwegvGlass;->broken:Z

    .line 87
    const-string v0, "owegv glass"

    invoke-static {v0, v2}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 88
    return v1

    .line 82
    :cond_37
    :goto_37
    return v3
.end method

.method static drawMerged(Ldev/flexy/controlcenter/Glass;Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FZLandroid/graphics/RectF;FZFFLdev/flexy/controlcenter/Glass$Press;)Z
    .registers 22

    .line 94
    invoke-static {p0}, Ldev/flexy/controlcenter/OwegvGlass;->active(Ldev/flexy/controlcenter/Glass;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 95
    :cond_8
    const/4 v0, 0x0

    cmpg-float v2, p10, v0

    const/4 v9, 0x1

    if-gtz v2, :cond_f

    return v9

    .line 97
    :cond_f
    nop

    .line 98
    :try_start_10
    invoke-virtual {p3}, Landroid/graphics/RectF;->width()F

    move-result v2

    cmpl-float v2, v2, v0

    if-lez v2, :cond_2e

    invoke-virtual {p3}, Landroid/graphics/RectF;->height()F

    move-result v2

    cmpl-float v2, v2, v0

    if-lez v2, :cond_2e

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move v6, p4

    move/from16 v7, p10

    move-object/from16 v8, p11

    invoke-static/range {v2 .. v8}, Ldev/flexy/controlcenter/OwegvGlass;->shape(Ldev/flexy/controlcenter/Glass;Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FFLdev/flexy/controlcenter/Glass$Press;)Z

    move-result v2

    goto :goto_2f

    .line 99
    :cond_2e
    move v2, v9

    :goto_2f
    if-eqz v2, :cond_55

    cmpl-float v3, p9, v0

    if-lez v3, :cond_55

    if-eqz p6, :cond_55

    invoke-virtual/range {p6 .. p6}, Landroid/graphics/RectF;->width()F

    move-result v3

    cmpl-float v3, v3, v0

    if-lez v3, :cond_55

    invoke-virtual/range {p6 .. p6}, Landroid/graphics/RectF;->height()F

    move-result v3

    cmpl-float v0, v3, v0

    if-lez v0, :cond_55

    .line 100
    const/4 v8, 0x0

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object/from16 v5, p6

    move/from16 v6, p7

    move/from16 v7, p10

    invoke-static/range {v2 .. v8}, Ldev/flexy/controlcenter/OwegvGlass;->shape(Ldev/flexy/controlcenter/Glass;Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FFLdev/flexy/controlcenter/Glass$Press;)Z

    move-result v2
    :try_end_55
    .catchall {:try_start_10 .. :try_end_55} :catchall_56

    .line 102
    :cond_55
    return v2

    .line 103
    :catchall_56
    move-exception v0

    .line 104
    sput-boolean v9, Ldev/flexy/controlcenter/OwegvGlass;->broken:Z

    .line 105
    const-string v2, "owegv glass"

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 106
    return v1
.end method

.method static edge(Ldev/flexy/controlcenter/Glass;Landroid/graphics/Bitmap;Landroid/graphics/RectF;)V
    .registers 3

    .line 51
    if-eqz p1, :cond_f

    if-nez p2, :cond_5

    goto :goto_f

    .line 55
    :cond_5
    sput-object p0, Ldev/flexy/controlcenter/OwegvGlass;->edgeOwner:Ldev/flexy/controlcenter/Glass;

    .line 56
    sput-object p1, Ldev/flexy/controlcenter/OwegvGlass;->edgeBitmap:Landroid/graphics/Bitmap;

    .line 57
    sget-object p0, Ldev/flexy/controlcenter/OwegvGlass;->EDGE_ON_SCREEN:Landroid/graphics/RectF;

    invoke-virtual {p0, p2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 58
    return-void

    .line 52
    :cond_f
    :goto_f
    invoke-static {p0}, Ldev/flexy/controlcenter/OwegvGlass;->clearEdge(Ldev/flexy/controlcenter/Glass;)V

    .line 53
    return-void
.end method

.method private static overlay(Landroid/graphics/Canvas;Landroid/graphics/RectF;FIF)V
    .registers 7

    .line 153
    ushr-int/lit8 v0, p3, 0x18

    int-to-float v0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, p4}, Ljava/lang/Math;->min(FF)F

    move-result p4

    const/4 v1, 0x0

    invoke-static {v1, p4}, Ljava/lang/Math;->max(FF)F

    move-result p4

    mul-float/2addr v0, p4

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p4

    .line 154
    if-gtz p4, :cond_16

    return-void

    .line 155
    :cond_16
    sget-object v0, Ldev/flexy/controlcenter/OwegvGlass;->FILL:Landroid/graphics/Paint;

    const v1, 0xffffff

    and-int/2addr p3, v1

    shl-int/lit8 p4, p4, 0x18

    or-int/2addr p3, p4

    invoke-virtual {v0, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 156
    sget-object p3, Ldev/flexy/controlcenter/OwegvGlass;->FILL:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, p2, p2, p3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 157
    return-void
.end method

.method private static params(FFFLdev/flexy/controlcenter/Glass;Ldev/flexy/controlcenter/Glass$Look;Ldev/flexy/controlcenter/Glass$Press;)Lcom/owegv/glass/GlassParams;
    .registers 22

    .line 161
    move/from16 v0, p0

    move/from16 v1, p2

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    move-object/from16 v4, p5

    iget v5, v2, Ldev/flexy/controlcenter/Glass;->lightY:F

    float-to-double v5, v5

    iget v7, v2, Ldev/flexy/controlcenter/Glass;->lightX:F

    float-to-double v7, v7

    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v5

    double-to-float v5, v5

    .line 162
    cmpl-float v6, v5, v5

    if-eqz v6, :cond_1f

    const/high16 v5, 0x43870000    # 270.0f

    .line 163
    :cond_1f
    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v7, 0x0

    if-eqz v4, :cond_31

    iget-object v8, v4, Ldev/flexy/controlcenter/Glass$Press;->progress:Ldev/flexy/controlcenter/Glass$Spring;

    if-eqz v8, :cond_31

    iget-object v4, v4, Ldev/flexy/controlcenter/Glass$Press;->progress:Ldev/flexy/controlcenter/Glass$Spring;

    iget v4, v4, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    invoke-static {v4, v7, v6}, Ldev/flexy/controlcenter/OwegvGlass;->clamp(FFF)F

    move-result v4

    goto :goto_32

    :cond_31
    move v4, v7

    .line 164
    :goto_32
    iget v8, v2, Ldev/flexy/controlcenter/Glass;->mode:I

    const/4 v9, 0x1

    if-ne v8, v9, :cond_3b

    const v8, 0x3f1e9e9e

    goto :goto_3c

    :cond_3b
    move v8, v6

    .line 165
    :goto_3c
    const/high16 v10, 0x3f000000    # 0.5f

    mul-float v11, p1, v10

    .line 166
    iget v12, v2, Ldev/flexy/controlcenter/Glass;->pt:F

    cmpl-float v12, v12, v7

    if-lez v12, :cond_49

    iget v2, v2, Ldev/flexy/controlcenter/Glass;->pt:F

    goto :goto_4a

    :cond_49
    move v2, v6

    .line 167
    :goto_4a
    sget v12, Ldev/flexy/controlcenter/Owegv;->preset:I

    .line 169
    const v13, 0x3df5c28f    # 0.12f

    const/high16 v14, 0x40400000    # 3.0f

    if-eq v12, v9, :cond_be

    if-nez v3, :cond_56

    goto :goto_be

    .line 202
    :cond_56
    packed-switch v12, :pswitch_data_1da

    .line 213
    invoke-static/range {p0 .. p0}, Lcom/owegv/glass/GlassParams;->liquid(F)Lcom/owegv/glass/GlassParams;

    move-result-object v2

    goto :goto_77

    .line 210
    :pswitch_5e
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    invoke-static {v0, v2}, Lcom/owegv/glass/GlassParams;->dark(FF)Lcom/owegv/glass/GlassParams;

    move-result-object v2

    .line 211
    goto :goto_77

    .line 207
    :pswitch_6d
    invoke-static/range {p0 .. p0}, Lcom/owegv/glass/GlassParams;->frosted(F)Lcom/owegv/glass/GlassParams;

    move-result-object v2

    .line 208
    goto :goto_77

    .line 204
    :pswitch_72
    invoke-static/range {p0 .. p0}, Lcom/owegv/glass/GlassParams;->clear(F)Lcom/owegv/glass/GlassParams;

    move-result-object v2

    .line 205
    nop

    .line 217
    :goto_77
    invoke-virtual {v2}, Lcom/owegv/glass/GlassParams;->toBuilder()Lcom/owegv/glass/GlassParams$Builder;

    move-result-object v3

    .line 218
    invoke-virtual {v3, v0}, Lcom/owegv/glass/GlassParams$Builder;->radius(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object v0

    iget v3, v2, Lcom/owegv/glass/GlassParams;->thickness:F

    const/high16 v9, 0x3e800000    # 0.25f

    mul-float v9, v9, p1

    .line 219
    invoke-static {v3, v9}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-virtual {v0, v3}, Lcom/owegv/glass/GlassParams$Builder;->thickness(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object v0

    iget v3, v2, Lcom/owegv/glass/GlassParams;->refraction:F

    const v9, 0x3e19999a    # 0.15f

    mul-float v9, v9, p1

    .line 220
    invoke-static {v3, v9}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-virtual {v0, v3}, Lcom/owegv/glass/GlassParams$Builder;->refraction(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object v0

    iget v3, v2, Lcom/owegv/glass/GlassParams;->brightness:F

    mul-float/2addr v3, v8

    mul-float/2addr v4, v13

    add-float/2addr v4, v6

    mul-float/2addr v3, v4

    .line 221
    invoke-static {v3, v7, v14}, Ldev/flexy/controlcenter/OwegvGlass;->clamp(FFF)F

    move-result v3

    invoke-virtual {v0, v3}, Lcom/owegv/glass/GlassParams$Builder;->brightness(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object v0

    iget v2, v2, Lcom/owegv/glass/GlassParams;->opacity:F

    mul-float/2addr v1, v2

    .line 222
    invoke-static {v1, v7, v6}, Ldev/flexy/controlcenter/OwegvGlass;->clamp(FFF)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/owegv/glass/GlassParams$Builder;->opacity(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object v0

    .line 223
    invoke-virtual {v0, v5}, Lcom/owegv/glass/GlassParams$Builder;->lightAngle(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object v0

    .line 224
    invoke-virtual {v0}, Lcom/owegv/glass/GlassParams$Builder;->build()Lcom/owegv/glass/GlassParams;

    move-result-object v0

    .line 217
    return-object v0

    .line 171
    :cond_be
    :goto_be
    nop

    .line 172
    if-eqz v3, :cond_cc

    iget v9, v3, Ldev/flexy/controlcenter/Glass$Look;->refractionHeight:F

    mul-float/2addr v9, v2

    iget v12, v3, Ldev/flexy/controlcenter/Glass$Look;->heightShare:F

    mul-float/2addr v12, v11

    invoke-static {v9, v12}, Ljava/lang/Math;->min(FF)F

    move-result v9

    goto :goto_cf

    :cond_cc
    const/high16 v9, 0x40c00000    # 6.0f

    mul-float/2addr v9, v2

    .line 173
    :goto_cf
    if-eqz v3, :cond_dc

    iget v12, v3, Ldev/flexy/controlcenter/Glass$Look;->refractionAmount:F

    mul-float/2addr v12, v2

    iget v15, v3, Ldev/flexy/controlcenter/Glass$Look;->amountShare:F

    mul-float/2addr v15, v11

    invoke-static {v12, v15}, Ljava/lang/Math;->min(FF)F

    move-result v11

    goto :goto_e0

    :cond_dc
    const v12, 0x3e99999a    # 0.3f

    mul-float/2addr v11, v12

    .line 174
    :goto_e0
    if-eqz v3, :cond_e5

    iget v12, v3, Ldev/flexy/controlcenter/Glass$Look;->tint:I

    goto :goto_e6

    :cond_e5
    const/4 v12, 0x0

    .line 175
    :goto_e6
    if-eqz v3, :cond_eb

    iget v15, v3, Ldev/flexy/controlcenter/Glass$Look;->gain:F

    goto :goto_ec

    :cond_eb
    move v15, v6

    .line 176
    :goto_ec
    invoke-static {}, Lcom/owegv/glass/GlassParams;->builder()Lcom/owegv/glass/GlassParams$Builder;

    move-result-object v10

    .line 177
    invoke-virtual {v10, v0}, Lcom/owegv/glass/GlassParams$Builder;->radius(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object v0

    .line 178
    invoke-static {v7, v9}, Ljava/lang/Math;->max(FF)F

    move-result v9

    invoke-virtual {v0, v9}, Lcom/owegv/glass/GlassParams$Builder;->thickness(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object v0

    .line 179
    invoke-static {v7, v11}, Ljava/lang/Math;->max(FF)F

    move-result v9

    invoke-virtual {v0, v9}, Lcom/owegv/glass/GlassParams$Builder;->refraction(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object v0

    .line 180
    const/high16 v9, 0x40000000    # 2.0f

    invoke-virtual {v0, v9}, Lcom/owegv/glass/GlassParams$Builder;->refractionCurve(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object v0

    .line 181
    invoke-virtual {v0, v9}, Lcom/owegv/glass/GlassParams$Builder;->blur(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object v0

    .line 182
    invoke-virtual {v0, v6}, Lcom/owegv/glass/GlassParams$Builder;->blurMix(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object v0

    .line 183
    invoke-virtual {v0, v7}, Lcom/owegv/glass/GlassParams$Builder;->blurEdge(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object v0

    .line 184
    invoke-virtual {v0, v12}, Lcom/owegv/glass/GlassParams$Builder;->tint(I)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object v0

    .line 185
    ushr-int/lit8 v10, v12, 0x18

    if-eqz v10, :cond_121

    const/high16 v10, 0x3f400000    # 0.75f

    goto :goto_122

    :cond_121
    move v10, v7

    :goto_122
    invoke-virtual {v0, v10}, Lcom/owegv/glass/GlassParams$Builder;->tintMix(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object v0

    .line 186
    if-eqz v3, :cond_12b

    iget v10, v3, Ldev/flexy/controlcenter/Glass$Look;->saturation:F

    goto :goto_12e

    :cond_12b
    const v10, 0x3f99999a    # 1.2f

    :goto_12e
    invoke-static {v10, v7, v14}, Ldev/flexy/controlcenter/OwegvGlass;->clamp(FFF)F

    move-result v10

    invoke-virtual {v0, v10}, Lcom/owegv/glass/GlassParams$Builder;->saturation(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object v0

    .line 187
    if-eqz v3, :cond_13b

    iget v10, v3, Ldev/flexy/controlcenter/Glass$Look;->contrast:F

    goto :goto_13c

    :cond_13b
    move v10, v6

    :goto_13c
    invoke-static {v10, v7, v14}, Ldev/flexy/controlcenter/OwegvGlass;->clamp(FFF)F

    move-result v10

    invoke-virtual {v0, v10}, Lcom/owegv/glass/GlassParams$Builder;->contrast(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object v0

    mul-float/2addr v15, v8

    mul-float/2addr v4, v13

    add-float/2addr v4, v6

    mul-float/2addr v15, v4

    .line 188
    invoke-static {v15, v7, v14}, Ldev/flexy/controlcenter/OwegvGlass;->clamp(FFF)F

    move-result v4

    invoke-virtual {v0, v4}, Lcom/owegv/glass/GlassParams$Builder;->brightness(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object v0

    .line 189
    invoke-static {v1, v7, v6}, Ldev/flexy/controlcenter/OwegvGlass;->clamp(FFF)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/owegv/glass/GlassParams$Builder;->opacity(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object v0

    .line 190
    invoke-virtual {v0, v5}, Lcom/owegv/glass/GlassParams$Builder;->lightAngle(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object v0

    .line 191
    if-eqz v3, :cond_161

    iget v1, v3, Ldev/flexy/controlcenter/Glass$Look;->rimWidth:F

    goto :goto_164

    :cond_161
    const v1, 0x3f2b851f    # 0.67f

    :goto_164
    mul-float/2addr v1, v2

    mul-float/2addr v1, v9

    invoke-static {v6, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/owegv/glass/GlassParams$Builder;->highlightWidth(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object v0

    .line 192
    if-eqz v3, :cond_173

    iget v1, v3, Ldev/flexy/controlcenter/Glass$Look;->rimAlpha:F

    goto :goto_176

    :cond_173
    const v1, 0x3f19999a    # 0.6f

    :goto_176
    const/high16 v4, 0x3f000000    # 0.5f

    mul-float/2addr v1, v4

    invoke-static {v1, v7, v9}, Ldev/flexy/controlcenter/OwegvGlass;->clamp(FFF)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/owegv/glass/GlassParams$Builder;->highlightStrength(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object v0

    .line 193
    if-eqz v3, :cond_186

    iget v1, v3, Ldev/flexy/controlcenter/Glass$Look;->rimFalloff:F

    goto :goto_188

    :cond_186
    const/high16 v1, 0x40600000    # 3.5f

    :goto_188
    const v4, 0x3d4ccccd    # 0.05f

    const/high16 v5, 0x41200000    # 10.0f

    invoke-static {v1, v4, v5}, Ldev/flexy/controlcenter/OwegvGlass;->clamp(FFF)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/owegv/glass/GlassParams$Builder;->highlightFalloff(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object v0

    .line 194
    if-eqz v3, :cond_19a

    iget v1, v3, Ldev/flexy/controlcenter/Glass$Look;->innerRadius:F

    goto :goto_19b

    :cond_19a
    move v1, v7

    :goto_19b
    mul-float/2addr v1, v2

    invoke-static {v7, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/owegv/glass/GlassParams$Builder;->shadowWidth(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object v0

    .line 195
    if-eqz v3, :cond_1a9

    iget v1, v3, Ldev/flexy/controlcenter/Glass$Look;->innerAlpha:F

    goto :goto_1aa

    :cond_1a9
    move v1, v7

    :goto_1aa
    invoke-static {v1, v7, v9}, Ldev/flexy/controlcenter/OwegvGlass;->clamp(FFF)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/owegv/glass/GlassParams$Builder;->shadowStrength(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object v0

    .line 196
    if-eqz v3, :cond_1b7

    iget v1, v3, Ldev/flexy/controlcenter/Glass$Look;->ringWidth:F

    goto :goto_1b8

    :cond_1b7
    move v1, v6

    :goto_1b8
    mul-float/2addr v1, v2

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v1, v2

    invoke-static {v7, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/owegv/glass/GlassParams$Builder;->borderWidth(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object v0

    .line 197
    if-eqz v3, :cond_1c9

    iget v1, v3, Ldev/flexy/controlcenter/Glass$Look;->ringAlpha:F

    goto :goto_1cc

    :cond_1c9
    const v1, 0x3eb33333    # 0.35f

    :goto_1cc
    invoke-static {v1, v7, v6}, Ldev/flexy/controlcenter/OwegvGlass;->clamp(FFF)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/owegv/glass/GlassParams$Builder;->borderStrength(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object v0

    .line 198
    invoke-virtual {v0}, Lcom/owegv/glass/GlassParams$Builder;->build()Lcom/owegv/glass/GlassParams;

    move-result-object v0

    return-object v0

    nop

    :pswitch_data_1da
    .packed-switch 0x3
        :pswitch_72
        :pswitch_6d
        :pswitch_5e
    .end packed-switch
.end method

.method private static shape(Ldev/flexy/controlcenter/Glass;Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FFLdev/flexy/controlcenter/Glass$Press;)Z
    .registers 21

    .line 112
    move-object v3, p0

    move-object v6, p1

    move-object/from16 v7, p2

    move-object/from16 v8, p3

    move/from16 v9, p5

    invoke-static {p0}, Ldev/flexy/controlcenter/OwegvGlass;->source(Ldev/flexy/controlcenter/Glass;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 113
    const/4 v10, 0x0

    if-eqz v0, :cond_104

    invoke-virtual {p1}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v1

    if-nez v1, :cond_17

    goto/16 :goto_104

    .line 114
    :cond_17
    iget v1, v3, Ldev/flexy/controlcenter/Glass;->mode:I

    if-nez v1, :cond_1e

    iget-object v1, v3, Ldev/flexy/controlcenter/Glass;->backdropOnScreen:Landroid/graphics/RectF;

    goto :goto_20

    :cond_1e
    sget-object v1, Ldev/flexy/controlcenter/OwegvGlass;->EDGE_ON_SCREEN:Landroid/graphics/RectF;

    .line 115
    :goto_20
    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v2

    const/4 v4, 0x0

    cmpg-float v2, v2, v4

    if-lez v2, :cond_103

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v2

    cmpg-float v2, v2, v4

    if-gtz v2, :cond_33

    goto/16 :goto_103

    .line 117
    :cond_33
    sget-object v2, Ldev/flexy/controlcenter/OwegvGlass;->bdShader:Landroid/graphics/BitmapShader;

    if-eqz v2, :cond_3b

    sget-object v2, Ldev/flexy/controlcenter/OwegvGlass;->bdShaderFor:Landroid/graphics/Bitmap;

    if-eq v2, v0, :cond_4e

    .line 118
    :cond_3b
    new-instance v2, Landroid/graphics/BitmapShader;

    sget-object v5, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    sget-object v11, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {v2, v0, v5, v11}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    sput-object v2, Ldev/flexy/controlcenter/OwegvGlass;->bdShader:Landroid/graphics/BitmapShader;

    .line 119
    sget-object v2, Ldev/flexy/controlcenter/OwegvGlass;->bdShader:Landroid/graphics/BitmapShader;

    const/4 v5, 0x2

    invoke-virtual {v2, v5}, Landroid/graphics/BitmapShader;->setFilterMode(I)V

    .line 120
    sput-object v0, Ldev/flexy/controlcenter/OwegvGlass;->bdShaderFor:Landroid/graphics/Bitmap;

    .line 123
    :cond_4e
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v5

    div-float/2addr v2, v5

    .line 124
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v5

    div-float/2addr v0, v5

    .line 125
    iget v5, v3, Ldev/flexy/controlcenter/Glass;->localScaleX:F

    mul-float/2addr v5, v2

    iget v11, v3, Ldev/flexy/controlcenter/Glass;->localScaleY:F

    mul-float/2addr v11, v0

    .line 126
    cmpl-float v12, v5, v4

    if-eqz v12, :cond_102

    cmpl-float v12, v11, v4

    if-nez v12, :cond_72

    goto/16 :goto_102

    .line 127
    :cond_72
    iget v12, v3, Ldev/flexy/controlcenter/Glass;->localTx:F

    iget v13, v3, Ldev/flexy/controlcenter/Glass;->viewX:F

    add-float/2addr v12, v13

    iget v13, v1, Landroid/graphics/RectF;->left:F

    sub-float/2addr v12, v13

    mul-float/2addr v12, v2

    .line 128
    iget v2, v3, Ldev/flexy/controlcenter/Glass;->localTy:F

    iget v13, v3, Ldev/flexy/controlcenter/Glass;->viewY:F

    add-float/2addr v2, v13

    iget v1, v1, Landroid/graphics/RectF;->top:F

    sub-float/2addr v2, v1

    mul-float/2addr v2, v0

    .line 129
    sget-object v0, Ldev/flexy/controlcenter/OwegvGlass;->MATRIX:Landroid/graphics/Matrix;

    neg-float v1, v12

    neg-float v2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Matrix;->setTranslate(FF)V

    .line 130
    sget-object v0, Ldev/flexy/controlcenter/OwegvGlass;->MATRIX:Landroid/graphics/Matrix;

    const/high16 v1, 0x3f800000    # 1.0f

    div-float v2, v1, v5

    div-float/2addr v1, v11

    invoke-virtual {v0, v2, v1}, Landroid/graphics/Matrix;->postScale(FF)Z

    .line 131
    sget-object v0, Ldev/flexy/controlcenter/OwegvGlass;->bdShader:Landroid/graphics/BitmapShader;

    sget-object v1, Ldev/flexy/controlcenter/OwegvGlass;->MATRIX:Landroid/graphics/Matrix;

    invoke-virtual {v0, v1}, Landroid/graphics/BitmapShader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 133
    invoke-virtual/range {p3 .. p3}, Landroid/graphics/RectF;->width()F

    move-result v0

    invoke-virtual/range {p3 .. p3}, Landroid/graphics/RectF;->height()F

    move-result v1

    .line 134
    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 135
    const/high16 v0, 0x3f000000    # 0.5f

    mul-float/2addr v0, v1

    move/from16 v2, p4

    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v4, v0}, Ljava/lang/Math;->max(FF)F

    move-result v11

    .line 136
    move v0, v11

    move/from16 v2, p5

    move-object v3, p0

    move-object/from16 v4, p2

    move-object/from16 v5, p6

    invoke-static/range {v0 .. v5}, Ldev/flexy/controlcenter/OwegvGlass;->params(FFFLdev/flexy/controlcenter/Glass;Ldev/flexy/controlcenter/Glass$Look;Ldev/flexy/controlcenter/Glass$Press;)Lcom/owegv/glass/GlassParams;

    move-result-object v0

    .line 138
    sget-object v1, Ldev/flexy/controlcenter/OwegvGlass;->shader:Landroid/graphics/RuntimeShader;

    if-nez v1, :cond_cc

    invoke-static {v8, v0}, Lcom/owegv/glass/Glass;->createRuntimeShader(Landroid/graphics/RectF;Lcom/owegv/glass/GlassParams;)Landroid/graphics/RuntimeShader;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/OwegvGlass;->shader:Landroid/graphics/RuntimeShader;

    goto :goto_d1

    .line 139
    :cond_cc
    sget-object v1, Ldev/flexy/controlcenter/OwegvGlass;->shader:Landroid/graphics/RuntimeShader;

    invoke-static {v1, v8, v0}, Lcom/owegv/glass/Glass;->updateShader(Landroid/graphics/RuntimeShader;Landroid/graphics/RectF;Lcom/owegv/glass/GlassParams;)V

    .line 140
    :goto_d1
    sget-object v0, Ldev/flexy/controlcenter/OwegvGlass;->shader:Landroid/graphics/RuntimeShader;

    const-string v1, "background"

    sget-object v2, Ldev/flexy/controlcenter/OwegvGlass;->bdShader:Landroid/graphics/BitmapShader;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/RuntimeShader;->setInputShader(Ljava/lang/String;Landroid/graphics/Shader;)V

    .line 141
    sget-object v0, Ldev/flexy/controlcenter/OwegvGlass;->PAINT:Landroid/graphics/Paint;

    sget-object v1, Ldev/flexy/controlcenter/OwegvGlass;->shader:Landroid/graphics/RuntimeShader;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 142
    sget-object v0, Ldev/flexy/controlcenter/OwegvGlass;->PAINT:Landroid/graphics/Paint;

    invoke-virtual {p1, v8, v0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 145
    if-eqz v7, :cond_eb

    iget v0, v7, Ldev/flexy/controlcenter/Glass$Look;->tint:I

    goto :goto_ec

    :cond_eb
    move v0, v10

    .line 146
    :goto_ec
    if-eqz v7, :cond_f7

    iget v1, v7, Ldev/flexy/controlcenter/Glass$Look;->veil:I

    if-eqz v1, :cond_f5

    iget v10, v7, Ldev/flexy/controlcenter/Glass$Look;->veil:I

    goto :goto_f7

    :cond_f5
    iget v10, v7, Ldev/flexy/controlcenter/Glass$Look;->surface:I

    .line 147
    :cond_f7
    :goto_f7
    const/high16 v1, 0x3f400000    # 0.75f

    mul-float/2addr v1, v9

    invoke-static {p1, v8, v11, v0, v1}, Ldev/flexy/controlcenter/OwegvGlass;->overlay(Landroid/graphics/Canvas;Landroid/graphics/RectF;FIF)V

    .line 148
    invoke-static {p1, v8, v11, v10, v9}, Ldev/flexy/controlcenter/OwegvGlass;->overlay(Landroid/graphics/Canvas;Landroid/graphics/RectF;FIF)V

    .line 149
    const/4 v0, 0x1

    return v0

    .line 126
    :cond_102
    :goto_102
    return v10

    .line 115
    :cond_103
    :goto_103
    return v10

    .line 113
    :cond_104
    :goto_104
    return v10
.end method

.method private static source(Ldev/flexy/controlcenter/Glass;)Landroid/graphics/Bitmap;
    .registers 4

    .line 74
    iget v0, p0, Ldev/flexy/controlcenter/Glass;->mode:I

    const/4 v1, 0x0

    if-nez v0, :cond_18

    iget-boolean v0, p0, Ldev/flexy/controlcenter/Glass;->real:Z

    if-eqz v0, :cond_17

    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->backdrop:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_17

    iget-object v0, p0, Ldev/flexy/controlcenter/Glass;->backdrop:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_17

    iget-object v1, p0, Ldev/flexy/controlcenter/Glass;->backdrop:Landroid/graphics/Bitmap;

    :cond_17
    return-object v1

    .line 75
    :cond_18
    iget v0, p0, Ldev/flexy/controlcenter/Glass;->mode:I

    const/4 v2, 0x1

    if-ne v0, v2, :cond_30

    sget-object v0, Ldev/flexy/controlcenter/OwegvGlass;->edgeOwner:Ldev/flexy/controlcenter/Glass;

    if-ne v0, p0, :cond_30

    sget-object p0, Ldev/flexy/controlcenter/OwegvGlass;->edgeBitmap:Landroid/graphics/Bitmap;

    if-eqz p0, :cond_30

    sget-object p0, Ldev/flexy/controlcenter/OwegvGlass;->edgeBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p0

    if-nez p0, :cond_30

    sget-object p0, Ldev/flexy/controlcenter/OwegvGlass;->edgeBitmap:Landroid/graphics/Bitmap;

    return-object p0

    .line 76
    :cond_30
    return-object v1
.end method
