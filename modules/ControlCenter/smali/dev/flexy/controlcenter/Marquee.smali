.class final Ldev/flexy/controlcenter/Marquee;
.super Ljava/lang/Object;
.source "Marquee.java"


# static fields
.field static final BLUR:F = 4.0f

.field static final EDGE:F = 26.0f

.field static final GAP:F = 40.0f

.field static final HOLD_MS:J = 0x9c4L

.field static final RAMP:F = 0.5f

.field static final SPEED:F = 30.0f


# instance fields
.field private blurL:Landroid/graphics/Shader;

.field private blurPx:F

.field private blurR:Landroid/graphics/Shader;

.field private final blurred:Landroid/graphics/RenderNode;

.field private final cut:Landroid/graphics/Paint;

.field private failed:Z

.field private final layer:Landroid/graphics/Paint;

.field private openSeen:I

.field private shEdge:F

.field private shW:F

.field private final sharp:Landroid/graphics/RenderNode;

.field private sharpL:Landroid/graphics/Shader;

.field private sharpR:Landroid/graphics/Shader;

.field private t0:J

.field private text:Ljava/lang/String;

.field private textSize:F

.field private textW:F

.field private textWeight:I


# direct methods
.method constructor <init>()V
    .registers 3

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    new-instance v0, Landroid/graphics/RenderNode;

    const-string v1, "marquee"

    invoke-direct {v0, v1}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Ldev/flexy/controlcenter/Marquee;->sharp:Landroid/graphics/RenderNode;

    .line 49
    new-instance v0, Landroid/graphics/RenderNode;

    const-string v1, "marquee-blur"

    invoke-direct {v0, v1}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Ldev/flexy/controlcenter/Marquee;->blurred:Landroid/graphics/RenderNode;

    .line 50
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Ldev/flexy/controlcenter/Marquee;->cut:Landroid/graphics/Paint;

    .line 51
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/Marquee;->layer:Landroid/graphics/Paint;

    .line 52
    const/4 v0, -0x1

    iput v0, p0, Ldev/flexy/controlcenter/Marquee;->openSeen:I

    .line 53
    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Ldev/flexy/controlcenter/Marquee;->shW:F

    .line 54
    iput v0, p0, Ldev/flexy/controlcenter/Marquee;->shEdge:F

    .line 55
    iput v0, p0, Ldev/flexy/controlcenter/Marquee;->blurPx:F

    .line 58
    return-void
.end method

.method private drawRunning(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Landroid/text/TextPaint;Ljava/lang/String;FFF)V
    .registers 27

    .line 110
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v0, p3

    move-object/from16 v3, p4

    invoke-virtual/range {p2 .. p2}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v4

    .line 111
    invoke-static {}, Ldev/flexy/controlcenter/Features;->openCount()I

    move-result v5

    .line 112
    iget v6, v1, Ldev/flexy/controlcenter/Marquee;->openSeen:I

    if-eq v5, v6, :cond_1c

    .line 113
    iput v5, v1, Ldev/flexy/controlcenter/Marquee;->openSeen:I

    .line 114
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    iput-wide v5, v1, Ldev/flexy/controlcenter/Marquee;->t0:J

    .line 116
    :cond_1c
    iget v5, v1, Ldev/flexy/controlcenter/Marquee;->textW:F

    const/high16 v6, 0x42200000    # 40.0f

    mul-float/2addr v6, v4

    add-float/2addr v5, v6

    .line 117
    const/high16 v6, 0x41f00000    # 30.0f

    mul-float/2addr v6, v4

    .line 118
    div-float v7, v5, v6

    .line 119
    const/high16 v8, 0x3f000000    # 0.5f

    invoke-static {v8, v7}, Ljava/lang/Math;->min(FF)F

    move-result v8

    add-float/2addr v7, v8

    const/high16 v8, 0x447a0000    # 1000.0f

    mul-float/2addr v7, v8

    float-to-long v9, v7

    const-wide/16 v11, 0x1

    invoke-static {v11, v12, v9, v10}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v9

    .line 120
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v11

    iget-wide v13, v1, Ldev/flexy/controlcenter/Marquee;->t0:J

    sub-long/2addr v11, v13

    const-wide/16 v13, 0x9c4

    add-long/2addr v9, v13

    rem-long/2addr v11, v9

    .line 121
    cmp-long v7, v11, v13

    if-gez v7, :cond_49

    const/4 v9, 0x0

    goto :goto_52

    :cond_49
    sub-long v9, v11, v13

    long-to-float v9, v9

    div-float/2addr v9, v8

    invoke-static {v9, v5, v6}, Ldev/flexy/controlcenter/Marquee;->offset(FFF)F

    move-result v6

    move v9, v6

    .line 122
    :goto_52
    invoke-virtual/range {p2 .. p2}, Ldev/flexy/controlcenter/CCView;->shown()Z

    move-result v6

    if-eqz v6, :cond_6c

    .line 123
    if-gez v7, :cond_67

    .line 124
    const-wide/16 v6, 0x10

    sub-long/2addr v13, v11

    invoke-static {v6, v7, v13, v14}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    move-object/from16 v8, p2

    invoke-virtual {v8, v6, v7}, Ldev/flexy/controlcenter/CCView;->postInvalidateDelayed(J)V

    goto :goto_6c

    .line 126
    :cond_67
    move-object/from16 v8, p2

    invoke-virtual/range {p2 .. p2}, Ldev/flexy/controlcenter/CCView;->invalidateSoon()V

    .line 129
    :cond_6c
    :goto_6c
    invoke-virtual/range {p3 .. p3}, Landroid/text/TextPaint;->getTextSize()F

    move-result v6

    .line 130
    const/high16 v7, 0x40800000    # 4.0f

    mul-float v8, v4, v7

    const/high16 v10, 0x40000000    # 2.0f

    mul-float v11, v8, v10

    .line 132
    const v12, 0x3f99999a    # 1.2f

    mul-float/2addr v12, v6

    sub-float v12, p6, v12

    sub-float/2addr v12, v11

    float-to-double v13, v12

    invoke-static {v13, v14}, Ljava/lang/Math;->floor(D)D

    move-result-wide v13

    double-to-float v13, v13

    .line 133
    mul-float/2addr v11, v10

    const v10, 0x3fcccccd    # 1.6f

    mul-float/2addr v6, v10

    add-float/2addr v11, v6

    sub-float/2addr v12, v13

    add-float/2addr v11, v12

    float-to-double v10, v11

    invoke-static {v10, v11}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v10

    double-to-float v6, v10

    .line 134
    move/from16 v10, p7

    float-to-double v10, v10

    invoke-static {v10, v11}, Ljava/lang/Math;->floor(D)D

    move-result-wide v10

    double-to-float v10, v10

    .line 135
    invoke-static/range {p5 .. p5}, Ljava/lang/Math;->round(F)I

    move-result v11

    int-to-float v11, v11

    .line 136
    float-to-int v12, v10

    const/4 v14, 0x1

    invoke-static {v14, v12}, Ljava/lang/Math;->max(II)I

    move-result v12

    .line 137
    float-to-int v15, v6

    invoke-static {v14, v15}, Ljava/lang/Math;->max(II)I

    move-result v14

    .line 138
    sub-float v15, p6, v13

    .line 139
    iget-object v7, v1, Ldev/flexy/controlcenter/Marquee;->sharp:Landroid/graphics/RenderNode;

    move/from16 v17, v6

    const/4 v6, 0x0

    invoke-virtual {v7, v6, v6, v12, v14}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    .line 140
    iget-object v7, v1, Ldev/flexy/controlcenter/Marquee;->sharp:Landroid/graphics/RenderNode;

    invoke-virtual {v7, v12, v14}, Landroid/graphics/RenderNode;->beginRecording(II)Landroid/graphics/RecordingCanvas;

    move-result-object v7

    .line 142
    neg-float v6, v9

    :try_start_bc
    invoke-virtual {v7, v3, v6, v15, v0}, Landroid/graphics/RecordingCanvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 143
    sub-float/2addr v5, v9

    iget v6, v1, Ldev/flexy/controlcenter/Marquee;->textW:F

    add-float/2addr v6, v10

    cmpg-float v6, v5, v6

    if-gez v6, :cond_ca

    .line 144
    invoke-virtual {v7, v3, v5, v15, v0}, Landroid/graphics/RecordingCanvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V
    :try_end_ca
    .catchall {:try_start_bc .. :try_end_ca} :catchall_25a

    .line 147
    :cond_ca
    iget-object v0, v1, Ldev/flexy/controlcenter/Marquee;->sharp:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->endRecording()V

    .line 148
    nop

    .line 149
    nop

    .line 150
    iget v0, v1, Ldev/flexy/controlcenter/Marquee;->blurPx:F

    cmpl-float v0, v8, v0

    if-eqz v0, :cond_e4

    .line 151
    iput v8, v1, Ldev/flexy/controlcenter/Marquee;->blurPx:F

    .line 152
    iget-object v0, v1, Ldev/flexy/controlcenter/Marquee;->blurred:Landroid/graphics/RenderNode;

    sget-object v3, Landroid/graphics/Shader$TileMode;->DECAL:Landroid/graphics/Shader$TileMode;

    invoke-static {v8, v8, v3}, Landroid/graphics/RenderEffect;->createBlurEffect(FFLandroid/graphics/Shader$TileMode;)Landroid/graphics/RenderEffect;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/graphics/RenderNode;->setRenderEffect(Landroid/graphics/RenderEffect;)Z

    .line 154
    :cond_e4
    iget-object v0, v1, Ldev/flexy/controlcenter/Marquee;->blurred:Landroid/graphics/RenderNode;

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v3, v12, v14}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    .line 155
    iget-object v0, v1, Ldev/flexy/controlcenter/Marquee;->blurred:Landroid/graphics/RenderNode;

    invoke-virtual {v0, v12, v14}, Landroid/graphics/RenderNode;->beginRecording(II)Landroid/graphics/RecordingCanvas;

    move-result-object v0

    .line 157
    :try_start_f0
    iget-object v3, v1, Ldev/flexy/controlcenter/Marquee;->sharp:Landroid/graphics/RenderNode;

    invoke-virtual {v0, v3}, Landroid/graphics/RecordingCanvas;->drawRenderNode(Landroid/graphics/RenderNode;)V
    :try_end_f5
    .catchall {:try_start_f0 .. :try_end_f5} :catchall_253

    .line 159
    iget-object v0, v1, Ldev/flexy/controlcenter/Marquee;->blurred:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->endRecording()V

    .line 160
    nop

    .line 161
    const/high16 v0, 0x41d00000    # 26.0f

    mul-float/2addr v4, v0

    const v0, 0x3e99999a    # 0.3f

    mul-float/2addr v0, v10

    invoke-static {v4, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    int-to-float v0, v0

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v3, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 162
    invoke-direct {v1, v10, v0}, Ldev/flexy/controlcenter/Marquee;->shaders(FF)V

    .line 164
    invoke-static {v9, v5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    invoke-static {v3, v0}, Ljava/lang/Math;->max(FF)F

    move-result v5

    div-float/2addr v4, v5

    invoke-static {v4}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v4

    .line 165
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v5

    .line 167
    :try_start_125
    invoke-virtual {v2, v11, v13}, Landroid/graphics/Canvas;->translate(FF)V

    .line 168
    move/from16 v7, v17

    const/4 v8, 0x0

    invoke-virtual {v2, v8, v8, v10, v7}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 169
    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v11, 0x0

    move-object/from16 p2, p1

    move/from16 p3, v11

    move/from16 p4, v8

    move/from16 p5, v10

    move/from16 p6, v7

    move-object/from16 p7, v9

    invoke-virtual/range {p2 .. p7}, Landroid/graphics/Canvas;->saveLayer(FFFFLandroid/graphics/Paint;)I

    move-result v8

    .line 170
    iget-object v9, v1, Ldev/flexy/controlcenter/Marquee;->sharp:Landroid/graphics/RenderNode;

    invoke-virtual {v2, v9}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    .line 171
    iget-object v9, v1, Ldev/flexy/controlcenter/Marquee;->cut:Landroid/graphics/Paint;

    sget-object v11, Landroid/graphics/BlendMode;->DST_OUT:Landroid/graphics/BlendMode;

    invoke-virtual {v9, v11}, Landroid/graphics/Paint;->setBlendMode(Landroid/graphics/BlendMode;)V

    .line 172
    iget-object v9, v1, Ldev/flexy/controlcenter/Marquee;->cut:Landroid/graphics/Paint;

    iget-object v11, v1, Ldev/flexy/controlcenter/Marquee;->sharpR:Landroid/graphics/Shader;

    invoke-virtual {v9, v11}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 173
    iget-object v9, v1, Ldev/flexy/controlcenter/Marquee;->cut:Landroid/graphics/Paint;

    const/16 v11, 0xff

    invoke-virtual {v9, v11}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 174
    sub-float v9, v10, v0

    sub-float v12, v9, v3

    const/high16 v13, 0x40800000    # 4.0f

    add-float/2addr v13, v10

    add-float v14, v7, v3

    iget-object v15, v1, Ldev/flexy/controlcenter/Marquee;->cut:Landroid/graphics/Paint;

    const/high16 v16, -0x40800000    # -1.0f

    move-object/from16 p2, p1

    move/from16 p3, v12

    move/from16 p4, v16

    move/from16 p5, v13

    move/from16 p6, v14

    move-object/from16 p7, v15

    invoke-virtual/range {p2 .. p7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 175
    const/4 v13, 0x0

    cmpl-float v13, v4, v13

    const/high16 v15, 0x437f0000    # 255.0f

    if-lez v13, :cond_1a7

    .line 176
    iget-object v6, v1, Ldev/flexy/controlcenter/Marquee;->cut:Landroid/graphics/Paint;

    iget-object v11, v1, Ldev/flexy/controlcenter/Marquee;->sharpL:Landroid/graphics/Shader;

    invoke-virtual {v6, v11}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 177
    iget-object v6, v1, Ldev/flexy/controlcenter/Marquee;->cut:Landroid/graphics/Paint;

    mul-float v11, v4, v15

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v11

    invoke-virtual {v6, v11}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 178
    add-float v6, v0, v3

    iget-object v11, v1, Ldev/flexy/controlcenter/Marquee;->cut:Landroid/graphics/Paint;

    const/high16 v17, -0x3f800000    # -4.0f

    const/high16 v18, -0x40800000    # -1.0f

    move-object/from16 p2, p1

    move/from16 p3, v17

    move/from16 p4, v18

    move/from16 p5, v6

    move/from16 p6, v14

    move-object/from16 p7, v11

    invoke-virtual/range {p2 .. p7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 180
    :cond_1a7
    invoke-virtual {v2, v8}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 181
    iget-object v6, v1, Ldev/flexy/controlcenter/Marquee;->cut:Landroid/graphics/Paint;

    sget-object v8, Landroid/graphics/BlendMode;->DST_IN:Landroid/graphics/BlendMode;

    invoke-virtual {v6, v8}, Landroid/graphics/Paint;->setBlendMode(Landroid/graphics/BlendMode;)V

    .line 182
    iget-object v6, v1, Ldev/flexy/controlcenter/Marquee;->cut:Landroid/graphics/Paint;

    const/16 v8, 0xff

    invoke-virtual {v6, v8}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 183
    const/4 v6, 0x0

    const/4 v8, 0x0

    move-object/from16 p2, p1

    move/from16 p3, v9

    move/from16 p4, v6

    move/from16 p5, v10

    move/from16 p6, v7

    move-object/from16 p7, v8

    invoke-virtual/range {p2 .. p7}, Landroid/graphics/Canvas;->saveLayer(FFFFLandroid/graphics/Paint;)I

    move-result v6

    .line 184
    iget-object v8, v1, Ldev/flexy/controlcenter/Marquee;->blurred:Landroid/graphics/RenderNode;

    invoke-virtual {v2, v8}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    .line 185
    iget-object v8, v1, Ldev/flexy/controlcenter/Marquee;->cut:Landroid/graphics/Paint;

    iget-object v9, v1, Ldev/flexy/controlcenter/Marquee;->blurR:Landroid/graphics/Shader;

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 186
    add-float v8, v10, v3

    iget-object v9, v1, Ldev/flexy/controlcenter/Marquee;->cut:Landroid/graphics/Paint;

    const/high16 v10, -0x40800000    # -1.0f

    move-object/from16 p2, p1

    move/from16 p3, v12

    move/from16 p4, v10

    move/from16 p5, v8

    move/from16 p6, v14

    move-object/from16 p7, v9

    invoke-virtual/range {p2 .. p7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 187
    invoke-virtual {v2, v6}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 188
    if-lez v13, :cond_233

    .line 189
    iget-object v6, v1, Ldev/flexy/controlcenter/Marquee;->layer:Landroid/graphics/Paint;

    mul-float/2addr v4, v15

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-virtual {v6, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 190
    iget-object v4, v1, Ldev/flexy/controlcenter/Marquee;->layer:Landroid/graphics/Paint;

    const/4 v6, 0x0

    const/4 v8, 0x0

    move-object/from16 p2, p1

    move/from16 p3, v6

    move/from16 p4, v8

    move/from16 p5, v0

    move/from16 p6, v7

    move-object/from16 p7, v4

    invoke-virtual/range {p2 .. p7}, Landroid/graphics/Canvas;->saveLayer(FFFFLandroid/graphics/Paint;)I

    move-result v4

    .line 191
    iget-object v6, v1, Ldev/flexy/controlcenter/Marquee;->blurred:Landroid/graphics/RenderNode;

    invoke-virtual {v2, v6}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    .line 192
    iget-object v6, v1, Ldev/flexy/controlcenter/Marquee;->cut:Landroid/graphics/Paint;

    iget-object v7, v1, Ldev/flexy/controlcenter/Marquee;->blurL:Landroid/graphics/Shader;

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 193
    add-float/2addr v0, v3

    iget-object v3, v1, Ldev/flexy/controlcenter/Marquee;->cut:Landroid/graphics/Paint;

    const/high16 v6, -0x40800000    # -1.0f

    const/high16 v7, -0x40800000    # -1.0f

    move-object/from16 p2, p1

    move/from16 p3, v6

    move/from16 p4, v7

    move/from16 p5, v0

    move/from16 p6, v14

    move-object/from16 p7, v3

    invoke-virtual/range {p2 .. p7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 194
    invoke-virtual {v2, v4}, Landroid/graphics/Canvas;->restoreToCount(I)V
    :try_end_233
    .catchall {:try_start_125 .. :try_end_233} :catchall_243

    .line 197
    :cond_233
    iget-object v0, v1, Ldev/flexy/controlcenter/Marquee;->cut:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 198
    iget-object v0, v1, Ldev/flexy/controlcenter/Marquee;->cut:Landroid/graphics/Paint;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setBlendMode(Landroid/graphics/BlendMode;)V

    .line 199
    invoke-virtual {v2, v5}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 200
    nop

    .line 201
    return-void

    .line 197
    :catchall_243
    move-exception v0

    iget-object v3, v1, Ldev/flexy/controlcenter/Marquee;->cut:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 198
    iget-object v1, v1, Ldev/flexy/controlcenter/Marquee;->cut:Landroid/graphics/Paint;

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setBlendMode(Landroid/graphics/BlendMode;)V

    .line 199
    invoke-virtual {v2, v5}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 200
    throw v0

    .line 159
    :catchall_253
    move-exception v0

    iget-object v1, v1, Ldev/flexy/controlcenter/Marquee;->blurred:Landroid/graphics/RenderNode;

    invoke-virtual {v1}, Landroid/graphics/RenderNode;->endRecording()V

    .line 160
    throw v0

    .line 147
    :catchall_25a
    move-exception v0

    iget-object v1, v1, Ldev/flexy/controlcenter/Marquee;->sharp:Landroid/graphics/RenderNode;

    invoke-virtual {v1}, Landroid/graphics/RenderNode;->endRecording()V

    .line 148
    throw v0
.end method

.method private static offset(FFF)F
    .registers 9

    .line 88
    div-float v0, p1, p2

    .line 89
    const/high16 v1, 0x3f000000    # 0.5f

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 90
    add-float v3, v0, v2

    .line 91
    const/4 v4, 0x0

    cmpg-float v5, p0, v4

    if-gtz v5, :cond_10

    .line 92
    return v4

    .line 94
    :cond_10
    cmpl-float v4, p0, v3

    if-ltz v4, :cond_15

    .line 95
    return p1

    .line 97
    :cond_15
    div-float v4, p2, v2

    .line 98
    cmpg-float v5, p0, v2

    if-gez v5, :cond_1f

    .line 99
    mul-float/2addr v4, v1

    mul-float/2addr v4, p0

    mul-float/2addr v4, p0

    return v4

    .line 101
    :cond_1f
    cmpg-float v0, p0, v0

    if-gtz v0, :cond_27

    .line 102
    mul-float/2addr v2, v1

    sub-float/2addr p0, v2

    mul-float/2addr p2, p0

    return p2

    .line 104
    :cond_27
    sub-float/2addr v3, p0

    .line 105
    mul-float/2addr v4, v1

    mul-float/2addr v4, v3

    mul-float/2addr v4, v3

    sub-float/2addr p1, v4

    return p1
.end method

.method private shaders(FF)V
    .registers 20

    .line 204
    move-object/from16 v0, p0

    move/from16 v9, p1

    move/from16 v10, p2

    iget v1, v0, Ldev/flexy/controlcenter/Marquee;->shW:F

    cmpl-float v1, v9, v1

    if-nez v1, :cond_12

    iget v1, v0, Ldev/flexy/controlcenter/Marquee;->shEdge:F

    cmpl-float v1, v10, v1

    if-eqz v1, :cond_6d

    .line 205
    :cond_12
    iput v9, v0, Ldev/flexy/controlcenter/Marquee;->shW:F

    .line 206
    iput v10, v0, Ldev/flexy/controlcenter/Marquee;->shEdge:F

    .line 207
    const/4 v1, 0x0

    const/high16 v2, -0x1000000

    filled-new-array {v1, v2, v2}, [I

    move-result-object v11

    .line 208
    const/4 v3, 0x3

    new-array v12, v3, [F

    fill-array-data v12, :array_6e

    .line 209
    const/high16 v3, -0x80000000

    filled-new-array {v1, v2, v3, v1}, [I

    move-result-object v13

    .line 210
    const/4 v1, 0x4

    new-array v14, v1, [F

    fill-array-data v14, :array_78

    .line 211
    new-instance v15, Landroid/graphics/LinearGradient;

    sub-float v16, v9, v10

    const/4 v5, 0x0

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v3, 0x0

    move-object v1, v15

    move/from16 v2, v16

    move/from16 v4, p1

    move-object v6, v11

    move-object v7, v12

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v15, v0, Ldev/flexy/controlcenter/Marquee;->sharpR:Landroid/graphics/Shader;

    .line 212
    new-instance v15, Landroid/graphics/LinearGradient;

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v4, 0x0

    move-object v1, v15

    move/from16 v2, p2

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v15, v0, Ldev/flexy/controlcenter/Marquee;->sharpL:Landroid/graphics/Shader;

    .line 213
    new-instance v11, Landroid/graphics/LinearGradient;

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v1, v11

    move/from16 v2, v16

    move/from16 v4, p1

    move-object v6, v13

    move-object v7, v14

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v11, v0, Ldev/flexy/controlcenter/Marquee;->blurR:Landroid/graphics/Shader;

    .line 214
    new-instance v9, Landroid/graphics/LinearGradient;

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v4, 0x0

    move-object v1, v9

    move/from16 v2, p2

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v9, v0, Ldev/flexy/controlcenter/Marquee;->blurL:Landroid/graphics/Shader;

    .line 216
    :cond_6d
    return-void

    :array_6e
    .array-data 4
        0x0
        0x3f19999a    # 0.6f
        0x3f800000    # 1.0f
    .end array-data

    :array_78
    .array-data 4
        0x0
        0x3ecccccd    # 0.4f
        0x3f400000    # 0.75f
        0x3f800000    # 1.0f
    .end array-data
.end method


# virtual methods
.method draw(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Ljava/lang/String;FFFIIF)F
    .registers 25

    .line 62
    move-object v9, p0

    move-object/from16 v10, p3

    move/from16 v11, p6

    move/from16 v12, p7

    const/4 v0, 0x0

    if-eqz v10, :cond_a0

    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_12

    goto/16 :goto_a0

    .line 65
    :cond_12
    move-object/from16 v13, p2

    move/from16 v14, p8

    invoke-virtual {v13, v11, v12, v14}, Ldev/flexy/controlcenter/CCView;->text(FII)Landroid/text/TextPaint;

    move-result-object v4

    .line 66
    iget-object v1, v9, Ldev/flexy/controlcenter/Marquee;->text:Ljava/lang/String;

    invoke-virtual {v10, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2c

    iget v1, v9, Ldev/flexy/controlcenter/Marquee;->textSize:F

    cmpl-float v1, v11, v1

    if-nez v1, :cond_2c

    iget v1, v9, Ldev/flexy/controlcenter/Marquee;->textWeight:I

    if-eq v12, v1, :cond_3e

    .line 67
    :cond_2c
    iput-object v10, v9, Ldev/flexy/controlcenter/Marquee;->text:Ljava/lang/String;

    .line 68
    iput v11, v9, Ldev/flexy/controlcenter/Marquee;->textSize:F

    .line 69
    iput v12, v9, Ldev/flexy/controlcenter/Marquee;->textWeight:I

    .line 70
    invoke-virtual {v4, v10}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v1

    iput v1, v9, Ldev/flexy/controlcenter/Marquee;->textW:F

    .line 71
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iput-wide v1, v9, Ldev/flexy/controlcenter/Marquee;->t0:J

    .line 73
    :cond_3e
    iget v1, v9, Ldev/flexy/controlcenter/Marquee;->textW:F

    cmpg-float v1, v1, p9

    if-lez v1, :cond_87

    cmpg-float v0, p9, v0

    if-lez v0, :cond_87

    iget-boolean v0, v9, Ldev/flexy/controlcenter/Marquee;->failed:Z

    if-nez v0, :cond_87

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v0

    if-nez v0, :cond_53

    goto :goto_87

    .line 77
    :cond_53
    move-object v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    move/from16 v8, p9

    :try_start_60
    invoke-direct/range {v1 .. v8}, Ldev/flexy/controlcenter/Marquee;->drawRunning(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Landroid/text/TextPaint;Ljava/lang/String;FFF)V
    :try_end_63
    .catchall {:try_start_60 .. :try_end_63} :catchall_64

    .line 78
    return p9

    .line 79
    :catchall_64
    move-exception v0

    move-object v1, v0

    .line 80
    const/4 v0, 0x1

    iput-boolean v0, v9, Ldev/flexy/controlcenter/Marquee;->failed:Z

    .line 81
    const-string v0, "marquee: the fade-out from now on"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 82
    const/4 v0, 0x1

    move-object/from16 v1, p2

    move-object/from16 v2, p1

    move-object/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    move v10, v0

    invoke-virtual/range {v1 .. v10}, Ldev/flexy/controlcenter/CCView;->drawText(Landroid/graphics/Canvas;Ljava/lang/CharSequence;FFFIIFZ)F

    move-result v0

    return v0

    .line 74
    :cond_87
    :goto_87
    const/4 v0, 0x1

    move-object/from16 v1, p2

    move-object/from16 v2, p1

    move-object/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    move v10, v0

    invoke-virtual/range {v1 .. v10}, Ldev/flexy/controlcenter/CCView;->drawText(Landroid/graphics/Canvas;Ljava/lang/CharSequence;FFFIIFZ)F

    move-result v0

    return v0

    .line 63
    :cond_a0
    :goto_a0
    return v0
.end method
