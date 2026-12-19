.class final Ldev/flexy/controlcenter/OwegvGlass;
.super Ljava/lang/Object;
.source "OwegvGlass.java"


# static fields
.field static final CLEAR:I = 0x2

.field static final DARK:I = 0x4

.field private static final EDGE_ON_SCREEN:Landroid/graphics/RectF;

.field private static final FILL:Landroid/graphics/Paint;

.field static final FROSTED:I = 0x3

.field static final LIQUID:I = 0x1

.field private static final MATRIX:Landroid/graphics/Matrix;

.field static final OFF:I

.field private static final PAINT:Landroid/graphics/Paint;

.field private static final R:Landroid/graphics/RectF;

.field private static bdShader:Landroid/graphics/BitmapShader;

.field private static bdShaderFor:Landroid/graphics/Bitmap;

.field private static broken:Z

.field private static edgeBitmap:Landroid/graphics/Bitmap;

.field private static edgeOwner:Ldev/flexy/controlcenter/Glass;

.field private static shader:Landroid/graphics/RuntimeShader;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 32
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Ldev/flexy/controlcenter/OwegvGlass;->PAINT:Landroid/graphics/Paint;

    .line 33
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Ldev/flexy/controlcenter/OwegvGlass;->FILL:Landroid/graphics/Paint;

    .line 34
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/OwegvGlass;->MATRIX:Landroid/graphics/Matrix;

    .line 35
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/OwegvGlass;->R:Landroid/graphics/RectF;

    .line 40
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/OwegvGlass;->EDGE_ON_SCREEN:Landroid/graphics/RectF;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static active(Ldev/flexy/controlcenter/Glass;)Z
    .registers 3

    .line 66
    sget-boolean v0, Ldev/flexy/controlcenter/OwegvGlass;->broken:Z

    const/4 v1, 0x0

    if-nez v0, :cond_18

    sget v0, Ldev/flexy/controlcenter/Owegv;->preset:I

    if-eqz v0, :cond_18

    invoke-static {}, Ldev/flexy/controlcenter/Owegv;->ready()Z

    move-result v0

    if-nez v0, :cond_10

    goto :goto_18

    .line 67
    :cond_10
    invoke-static {p0}, Ldev/flexy/controlcenter/OwegvGlass;->source(Ldev/flexy/controlcenter/Glass;)Landroid/graphics/Bitmap;

    move-result-object p0

    if-eqz p0, :cond_17

    const/4 v1, 0x1

    :cond_17
    return v1

    .line 66
    :cond_18
    :goto_18
    return v1
.end method

.method static clearEdge(Ldev/flexy/controlcenter/Glass;)V
    .registers 2

    .line 58
    sget-object v0, Ldev/flexy/controlcenter/OwegvGlass;->edgeOwner:Ldev/flexy/controlcenter/Glass;

    if-ne v0, p0, :cond_9

    .line 59
    const/4 p0, 0x0

    sput-object p0, Ldev/flexy/controlcenter/OwegvGlass;->edgeOwner:Ldev/flexy/controlcenter/Glass;

    .line 60
    sput-object p0, Ldev/flexy/controlcenter/OwegvGlass;->edgeBitmap:Landroid/graphics/Bitmap;

    .line 62
    :cond_9
    return-void
.end method

.method static draw(Ldev/flexy/controlcenter/Glass;Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FZFLdev/flexy/controlcenter/Glass$Press;)Z
    .registers 19

    .line 78
    invoke-static {p0}, Ldev/flexy/controlcenter/OwegvGlass;->active(Ldev/flexy/controlcenter/Glass;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 79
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

    .line 81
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

    .line 82
    :catchall_2d
    move-exception v0

    move-object v2, v0

    .line 83
    sput-boolean v3, Ldev/flexy/controlcenter/OwegvGlass;->broken:Z

    .line 84
    const-string v0, "owegv glass"

    invoke-static {v0, v2}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 85
    return v1

    .line 79
    :cond_37
    :goto_37
    return v3
.end method

.method static drawMerged(Ldev/flexy/controlcenter/Glass;Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FZLandroid/graphics/RectF;FZFFLdev/flexy/controlcenter/Glass$Press;)Z
    .registers 22

    .line 91
    invoke-static {p0}, Ldev/flexy/controlcenter/OwegvGlass;->active(Ldev/flexy/controlcenter/Glass;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 92
    :cond_8
    const/4 v0, 0x0

    cmpg-float v2, p10, v0

    const/4 v9, 0x1

    if-gtz v2, :cond_f

    return v9

    .line 94
    :cond_f
    nop

    .line 95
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

    .line 96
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

    .line 97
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

    .line 99
    :cond_55
    return v2

    .line 100
    :catchall_56
    move-exception v0

    .line 101
    sput-boolean v9, Ldev/flexy/controlcenter/OwegvGlass;->broken:Z

    .line 102
    const-string v2, "owegv glass"

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 103
    return v1
.end method

.method static edge(Ldev/flexy/controlcenter/Glass;Landroid/graphics/Bitmap;Landroid/graphics/RectF;)V
    .registers 3

    .line 48
    if-eqz p1, :cond_f

    if-nez p2, :cond_5

    goto :goto_f

    .line 52
    :cond_5
    sput-object p0, Ldev/flexy/controlcenter/OwegvGlass;->edgeOwner:Ldev/flexy/controlcenter/Glass;

    .line 53
    sput-object p1, Ldev/flexy/controlcenter/OwegvGlass;->edgeBitmap:Landroid/graphics/Bitmap;

    .line 54
    sget-object p0, Ldev/flexy/controlcenter/OwegvGlass;->EDGE_ON_SCREEN:Landroid/graphics/RectF;

    invoke-virtual {p0, p2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 55
    return-void

    .line 49
    :cond_f
    :goto_f
    invoke-static {p0}, Ldev/flexy/controlcenter/OwegvGlass;->clearEdge(Ldev/flexy/controlcenter/Glass;)V

    .line 50
    return-void
.end method

.method private static overlay(Landroid/graphics/Canvas;Landroid/graphics/RectF;FIF)V
    .registers 7

    .line 150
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

    .line 151
    if-gtz p4, :cond_16

    return-void

    .line 152
    :cond_16
    sget-object v0, Ldev/flexy/controlcenter/OwegvGlass;->FILL:Landroid/graphics/Paint;

    const v1, 0xffffff

    and-int/2addr p3, v1

    shl-int/lit8 p4, p4, 0x18

    or-int/2addr p3, p4

    invoke-virtual {v0, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 153
    sget-object p3, Ldev/flexy/controlcenter/OwegvGlass;->FILL:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, p2, p2, p3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 154
    return-void
.end method

.method private static params(FFFLdev/flexy/controlcenter/Glass;Ldev/flexy/controlcenter/Glass$Press;)Lcom/owegv/glass/GlassParams;
    .registers 10

    .line 158
    sget v0, Ldev/flexy/controlcenter/Owegv;->preset:I

    packed-switch v0, :pswitch_data_9a

    .line 169
    invoke-static {p0}, Lcom/owegv/glass/GlassParams;->liquid(F)Lcom/owegv/glass/GlassParams;

    move-result-object v0

    goto :goto_23

    .line 166
    :pswitch_a
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    invoke-static {p0, v0}, Lcom/owegv/glass/GlassParams;->dark(FF)Lcom/owegv/glass/GlassParams;

    move-result-object v0

    .line 167
    goto :goto_23

    .line 163
    :pswitch_19
    invoke-static {p0}, Lcom/owegv/glass/GlassParams;->frosted(F)Lcom/owegv/glass/GlassParams;

    move-result-object v0

    .line 164
    goto :goto_23

    .line 160
    :pswitch_1e
    invoke-static {p0}, Lcom/owegv/glass/GlassParams;->clear(F)Lcom/owegv/glass/GlassParams;

    move-result-object v0

    .line 161
    nop

    .line 172
    :goto_23
    iget v1, p3, Ldev/flexy/controlcenter/Glass;->lightY:F

    float-to-double v1, v1

    iget p3, p3, Ldev/flexy/controlcenter/Glass;->lightX:F

    float-to-double v3, p3

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v1

    double-to-float p3, v1

    .line 173
    cmpl-float v1, p3, p3

    if-eqz v1, :cond_38

    const/high16 p3, 0x43870000    # 270.0f

    .line 174
    :cond_38
    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    if-eqz p4, :cond_4e

    iget-object v3, p4, Ldev/flexy/controlcenter/Glass$Press;->progress:Ldev/flexy/controlcenter/Glass$Spring;

    if-eqz v3, :cond_4e

    iget-object p4, p4, Ldev/flexy/controlcenter/Glass$Press;->progress:Ldev/flexy/controlcenter/Glass$Spring;

    iget p4, p4, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    invoke-static {v1, p4}, Ljava/lang/Math;->min(FF)F

    move-result p4

    invoke-static {v2, p4}, Ljava/lang/Math;->max(FF)F

    move-result p4

    goto :goto_4f

    :cond_4e
    move p4, v2

    .line 175
    :goto_4f
    invoke-virtual {v0}, Lcom/owegv/glass/GlassParams;->toBuilder()Lcom/owegv/glass/GlassParams$Builder;

    move-result-object v3

    .line 176
    invoke-virtual {v3, p0}, Lcom/owegv/glass/GlassParams$Builder;->radius(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    iget v3, v0, Lcom/owegv/glass/GlassParams;->thickness:F

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float/2addr v4, p1

    .line 177
    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-virtual {p0, v3}, Lcom/owegv/glass/GlassParams$Builder;->thickness(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    iget v3, v0, Lcom/owegv/glass/GlassParams;->refraction:F

    const v4, 0x3eb33333    # 0.35f

    mul-float/2addr p1, v4

    .line 178
    invoke-static {v3, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-virtual {p0, p1}, Lcom/owegv/glass/GlassParams$Builder;->refraction(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    iget p1, v0, Lcom/owegv/glass/GlassParams;->opacity:F

    mul-float/2addr p2, p1

    .line 179
    invoke-static {v1, p2}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {v2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-virtual {p0, p1}, Lcom/owegv/glass/GlassParams$Builder;->opacity(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 180
    invoke-virtual {p0, p3}, Lcom/owegv/glass/GlassParams$Builder;->lightAngle(F)Lcom/owegv/glass/GlassParams$Builder;

    move-result-object p0

    .line 181
    cmpl-float p1, p4, v2

    if-lez p1, :cond_94

    iget p1, v0, Lcom/owegv/glass/GlassParams;->brightness:F

    const p2, 0x3df5c28f    # 0.12f

    mul-float/2addr p4, p2

    add-float/2addr p4, v1

    mul-float/2addr p1, p4

    invoke-virtual {p0, p1}, Lcom/owegv/glass/GlassParams$Builder;->brightness(F)Lcom/owegv/glass/GlassParams$Builder;

    .line 182
    :cond_94
    invoke-virtual {p0}, Lcom/owegv/glass/GlassParams$Builder;->build()Lcom/owegv/glass/GlassParams;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_9a
    .packed-switch 0x2
        :pswitch_1e
        :pswitch_19
        :pswitch_a
    .end packed-switch
.end method

.method private static shape(Ldev/flexy/controlcenter/Glass;Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FFLdev/flexy/controlcenter/Glass$Press;)Z
    .registers 16

    .line 109
    invoke-static {p0}, Ldev/flexy/controlcenter/OwegvGlass;->source(Ldev/flexy/controlcenter/Glass;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 110
    const/4 v1, 0x0

    if-eqz v0, :cond_f2

    invoke-virtual {p1}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v2

    if-nez v2, :cond_f

    goto/16 :goto_f2

    .line 111
    :cond_f
    iget v2, p0, Ldev/flexy/controlcenter/Glass;->mode:I

    if-nez v2, :cond_16

    iget-object v2, p0, Ldev/flexy/controlcenter/Glass;->backdropOnScreen:Landroid/graphics/RectF;

    goto :goto_18

    :cond_16
    sget-object v2, Ldev/flexy/controlcenter/OwegvGlass;->EDGE_ON_SCREEN:Landroid/graphics/RectF;

    .line 112
    :goto_18
    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v3

    const/4 v4, 0x0

    cmpg-float v3, v3, v4

    if-lez v3, :cond_f1

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v3

    cmpg-float v3, v3, v4

    if-gtz v3, :cond_2b

    goto/16 :goto_f1

    .line 114
    :cond_2b
    sget-object v3, Ldev/flexy/controlcenter/OwegvGlass;->bdShader:Landroid/graphics/BitmapShader;

    if-eqz v3, :cond_33

    sget-object v3, Ldev/flexy/controlcenter/OwegvGlass;->bdShaderFor:Landroid/graphics/Bitmap;

    if-eq v3, v0, :cond_46

    .line 115
    :cond_33
    new-instance v3, Landroid/graphics/BitmapShader;

    sget-object v5, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    sget-object v6, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {v3, v0, v5, v6}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    sput-object v3, Ldev/flexy/controlcenter/OwegvGlass;->bdShader:Landroid/graphics/BitmapShader;

    .line 116
    sget-object v3, Ldev/flexy/controlcenter/OwegvGlass;->bdShader:Landroid/graphics/BitmapShader;

    const/4 v5, 0x2

    invoke-virtual {v3, v5}, Landroid/graphics/BitmapShader;->setFilterMode(I)V

    .line 117
    sput-object v0, Ldev/flexy/controlcenter/OwegvGlass;->bdShaderFor:Landroid/graphics/Bitmap;

    .line 120
    :cond_46
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v5

    div-float/2addr v3, v5

    .line 121
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v5

    div-float/2addr v0, v5

    .line 122
    iget v5, p0, Ldev/flexy/controlcenter/Glass;->localScaleX:F

    mul-float/2addr v5, v3

    iget v6, p0, Ldev/flexy/controlcenter/Glass;->localScaleY:F

    mul-float/2addr v6, v0

    .line 123
    cmpl-float v7, v5, v4

    if-eqz v7, :cond_f0

    cmpl-float v7, v6, v4

    if-nez v7, :cond_6a

    goto/16 :goto_f0

    .line 124
    :cond_6a
    iget v7, p0, Ldev/flexy/controlcenter/Glass;->localTx:F

    iget v8, p0, Ldev/flexy/controlcenter/Glass;->viewX:F

    add-float/2addr v7, v8

    iget v8, v2, Landroid/graphics/RectF;->left:F

    sub-float/2addr v7, v8

    mul-float/2addr v7, v3

    .line 125
    iget v3, p0, Ldev/flexy/controlcenter/Glass;->localTy:F

    iget v8, p0, Ldev/flexy/controlcenter/Glass;->viewY:F

    add-float/2addr v3, v8

    iget v2, v2, Landroid/graphics/RectF;->top:F

    sub-float/2addr v3, v2

    mul-float/2addr v3, v0

    .line 126
    sget-object v0, Ldev/flexy/controlcenter/OwegvGlass;->MATRIX:Landroid/graphics/Matrix;

    neg-float v2, v7

    neg-float v3, v3

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Matrix;->setTranslate(FF)V

    .line 127
    sget-object v0, Ldev/flexy/controlcenter/OwegvGlass;->MATRIX:Landroid/graphics/Matrix;

    const/high16 v2, 0x3f800000    # 1.0f

    div-float v3, v2, v5

    div-float/2addr v2, v6

    invoke-virtual {v0, v3, v2}, Landroid/graphics/Matrix;->postScale(FF)Z

    .line 128
    sget-object v0, Ldev/flexy/controlcenter/OwegvGlass;->bdShader:Landroid/graphics/BitmapShader;

    sget-object v2, Ldev/flexy/controlcenter/OwegvGlass;->MATRIX:Landroid/graphics/Matrix;

    invoke-virtual {v0, v2}, Landroid/graphics/BitmapShader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 130
    invoke-virtual {p3}, Landroid/graphics/RectF;->width()F

    move-result v0

    invoke-virtual {p3}, Landroid/graphics/RectF;->height()F

    move-result v2

    .line 131
    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 132
    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v2, v0

    invoke-static {p4, v2}, Ljava/lang/Math;->min(FF)F

    move-result p4

    invoke-static {v4, p4}, Ljava/lang/Math;->max(FF)F

    move-result p4

    .line 133
    invoke-static {p4, v0, p5, p0, p6}, Ldev/flexy/controlcenter/OwegvGlass;->params(FFFLdev/flexy/controlcenter/Glass;Ldev/flexy/controlcenter/Glass$Press;)Lcom/owegv/glass/GlassParams;

    move-result-object p0

    .line 135
    sget-object p6, Ldev/flexy/controlcenter/OwegvGlass;->shader:Landroid/graphics/RuntimeShader;

    if-nez p6, :cond_ba

    invoke-static {p3, p0}, Lcom/owegv/glass/Glass;->createRuntimeShader(Landroid/graphics/RectF;Lcom/owegv/glass/GlassParams;)Landroid/graphics/RuntimeShader;

    move-result-object p0

    sput-object p0, Ldev/flexy/controlcenter/OwegvGlass;->shader:Landroid/graphics/RuntimeShader;

    goto :goto_bf

    .line 136
    :cond_ba
    sget-object p6, Ldev/flexy/controlcenter/OwegvGlass;->shader:Landroid/graphics/RuntimeShader;

    invoke-static {p6, p3, p0}, Lcom/owegv/glass/Glass;->updateShader(Landroid/graphics/RuntimeShader;Landroid/graphics/RectF;Lcom/owegv/glass/GlassParams;)V

    .line 137
    :goto_bf
    sget-object p0, Ldev/flexy/controlcenter/OwegvGlass;->shader:Landroid/graphics/RuntimeShader;

    const-string p6, "background"

    sget-object v0, Ldev/flexy/controlcenter/OwegvGlass;->bdShader:Landroid/graphics/BitmapShader;

    invoke-virtual {p0, p6, v0}, Landroid/graphics/RuntimeShader;->setInputShader(Ljava/lang/String;Landroid/graphics/Shader;)V

    .line 138
    sget-object p0, Ldev/flexy/controlcenter/OwegvGlass;->PAINT:Landroid/graphics/Paint;

    sget-object p6, Ldev/flexy/controlcenter/OwegvGlass;->shader:Landroid/graphics/RuntimeShader;

    invoke-virtual {p0, p6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 139
    sget-object p0, Ldev/flexy/controlcenter/OwegvGlass;->PAINT:Landroid/graphics/Paint;

    invoke-virtual {p1, p3, p0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 142
    if-eqz p2, :cond_d9

    iget p0, p2, Ldev/flexy/controlcenter/Glass$Look;->tint:I

    goto :goto_da

    :cond_d9
    move p0, v1

    .line 143
    :goto_da
    if-eqz p2, :cond_e5

    iget p6, p2, Ldev/flexy/controlcenter/Glass$Look;->veil:I

    if-eqz p6, :cond_e3

    iget v1, p2, Ldev/flexy/controlcenter/Glass$Look;->veil:I

    goto :goto_e5

    :cond_e3
    iget v1, p2, Ldev/flexy/controlcenter/Glass$Look;->surface:I

    .line 144
    :cond_e5
    :goto_e5
    const/high16 p2, 0x3f400000    # 0.75f

    mul-float/2addr p2, p5

    invoke-static {p1, p3, p4, p0, p2}, Ldev/flexy/controlcenter/OwegvGlass;->overlay(Landroid/graphics/Canvas;Landroid/graphics/RectF;FIF)V

    .line 145
    invoke-static {p1, p3, p4, v1, p5}, Ldev/flexy/controlcenter/OwegvGlass;->overlay(Landroid/graphics/Canvas;Landroid/graphics/RectF;FIF)V

    .line 146
    const/4 p0, 0x1

    return p0

    .line 123
    :cond_f0
    :goto_f0
    return v1

    .line 112
    :cond_f1
    :goto_f1
    return v1

    .line 110
    :cond_f2
    :goto_f2
    return v1
.end method

.method private static source(Ldev/flexy/controlcenter/Glass;)Landroid/graphics/Bitmap;
    .registers 4

    .line 71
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

    .line 72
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

    .line 73
    :cond_30
    return-object v1
.end method
