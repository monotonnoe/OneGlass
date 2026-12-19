.class final Ldev/flexy/controlcenter/Caption;
.super Ljava/lang/Object;
.source "Caption.java"


# static fields
.field private static final GAP:F = 0.05f

.field private static final HDR_IN:I = 0x5

.field private static final HDR_OUT:I = 0x1

.field private static final HEADER_IN:F = 0.28f

.field private static final HEADER_OUT:F = 0.28f

.field private static final HOLD:F = 1.07f

.field private static final IDLE:I = 0x0

.field private static final SIZE:F = 14.66f

.field private static final TEXT_IN:F = 0.28f

.field private static final TEXT_OUT:F = 0.93f

.field private static final TEXT_SWAP:F = 0.28f

.field private static final TXT_HOLD:I = 0x3

.field private static final TXT_IN:I = 0x2

.field private static final TXT_OUT:I = 0x4

.field private static final WEIGHT:I = 0x1f4

.field private static dur:F

.field private static from:F

.field private static land:Z

.field private static lastDraw:J

.field private static pending:Ljava/lang/String;

.field private static phase:I

.field private static start:J

.field private static text:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 37
    const/4 v0, 0x0

    sput v0, Ldev/flexy/controlcenter/Caption;->phase:I

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    return-void
.end method

.method private static advance(J)V
    .registers 14

    .line 98
    const/4 v0, 0x0

    move v1, v0

    :goto_2
    const/4 v2, 0x6

    if-ge v1, v2, :cond_81

    .line 99
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/Caption;->progress(J)F

    move-result v2

    .line 100
    sget v3, Ldev/flexy/controlcenter/Caption;->phase:I

    if-nez v3, :cond_e

    .line 101
    return-void

    .line 103
    :cond_e
    sget v3, Ldev/flexy/controlcenter/Caption;->phase:I

    const v4, 0x4e6e6b28    # 1.0E9f

    const/4 v5, 0x3

    const/high16 v6, 0x3f800000    # 1.0f

    if-ne v3, v5, :cond_34

    .line 104
    sget-wide v2, Ldev/flexy/controlcenter/Caption;->start:J

    sub-long v2, p0, v2

    long-to-float v2, v2

    div-float/2addr v2, v4

    const v3, 0x3f88f5c3    # 1.07f

    cmpg-float v2, v2, v3

    if-gez v2, :cond_26

    .line 105
    return-void

    .line 107
    :cond_26
    sget-wide v2, Ldev/flexy/controlcenter/Caption;->start:J

    const-wide/32 v4, 0x3fc6e7c0

    add-long/2addr v2, v4

    const/4 v4, 0x4

    const v5, 0x3f6e147b    # 0.93f

    invoke-static {v4, v5, v6, v2, v3}, Ldev/flexy/controlcenter/Caption;->go(IFFJ)V

    .line 108
    goto :goto_7e

    .line 110
    :cond_34
    cmpg-float v2, v2, v6

    if-gez v2, :cond_39

    .line 111
    return-void

    .line 113
    :cond_39
    sget-wide v2, Ldev/flexy/controlcenter/Caption;->start:J

    sget v7, Ldev/flexy/controlcenter/Caption;->dur:F

    mul-float/2addr v7, v4

    float-to-long v7, v7

    add-long/2addr v2, v7

    .line 114
    sget v4, Ldev/flexy/controlcenter/Caption;->phase:I

    const/4 v7, 0x2

    const/4 v8, 0x5

    const/4 v9, 0x0

    const v10, 0x3e8f5c29    # 0.28f

    const/4 v11, 0x0

    packed-switch v4, :pswitch_data_82

    .line 141
    :pswitch_4c
    return-void

    .line 138
    :pswitch_4d
    sput v0, Ldev/flexy/controlcenter/Caption;->phase:I

    .line 139
    return-void

    .line 128
    :pswitch_50
    sget-object v4, Ldev/flexy/controlcenter/Caption;->pending:Ljava/lang/String;

    if-eqz v4, :cond_5e

    .line 129
    sget-object v4, Ldev/flexy/controlcenter/Caption;->pending:Ljava/lang/String;

    sput-object v4, Ldev/flexy/controlcenter/Caption;->text:Ljava/lang/String;

    .line 130
    sput-object v9, Ldev/flexy/controlcenter/Caption;->pending:Ljava/lang/String;

    .line 131
    invoke-static {v7, v10, v11, v2, v3}, Ldev/flexy/controlcenter/Caption;->go(IFFJ)V

    goto :goto_7e

    .line 133
    :cond_5e
    sput-object v9, Ldev/flexy/controlcenter/Caption;->text:Ljava/lang/String;

    .line 134
    invoke-static {v8, v10, v11, v2, v3}, Ldev/flexy/controlcenter/Caption;->go(IFFJ)V

    .line 136
    goto :goto_7e

    .line 125
    :pswitch_64
    invoke-static {v5, v11, v6, v2, v3}, Ldev/flexy/controlcenter/Caption;->go(IFFJ)V

    .line 126
    goto :goto_7e

    .line 116
    :pswitch_68
    sget-object v4, Ldev/flexy/controlcenter/Caption;->pending:Ljava/lang/String;

    if-eqz v4, :cond_7a

    .line 117
    sget-object v4, Ldev/flexy/controlcenter/Caption;->pending:Ljava/lang/String;

    sput-object v4, Ldev/flexy/controlcenter/Caption;->text:Ljava/lang/String;

    .line 118
    sput-object v9, Ldev/flexy/controlcenter/Caption;->pending:Ljava/lang/String;

    .line 119
    const-wide/32 v4, 0x2faf080

    add-long/2addr v2, v4

    invoke-static {v7, v10, v11, v2, v3}, Ldev/flexy/controlcenter/Caption;->go(IFFJ)V

    goto :goto_7e

    .line 121
    :cond_7a
    invoke-static {v8, v10, v11, v2, v3}, Ldev/flexy/controlcenter/Caption;->go(IFFJ)V

    .line 123
    nop

    .line 98
    :goto_7e
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 144
    :cond_81
    return-void

    :pswitch_data_82
    .packed-switch 0x1
        :pswitch_68
        :pswitch_64
        :pswitch_4c
        :pswitch_50
        :pswitch_4d
    .end packed-switch
.end method

.method static declared-synchronized draw(Ldev/flexy/controlcenter/CCView;Landroid/graphics/Canvas;[Landroid/graphics/Canvas;F)V
    .registers 16

    const-class v0, Ldev/flexy/controlcenter/Caption;

    monitor-enter v0

    .line 196
    :try_start_3
    invoke-static {}, Ldev/flexy/controlcenter/Caption;->now()J

    move-result-wide v1

    .line 197
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->landscape()Z

    move-result v3

    sput-boolean v3, Ldev/flexy/controlcenter/Caption;->land:Z

    .line 198
    sget v3, Ldev/flexy/controlcenter/Caption;->phase:I

    if-nez v3, :cond_17

    .line 199
    const-wide/16 p0, 0x0

    sput-wide p0, Ldev/flexy/controlcenter/Caption;->lastDraw:J
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_a1

    .line 200
    monitor-exit v0

    return-void

    .line 202
    :cond_17
    :try_start_17
    sput-wide v1, Ldev/flexy/controlcenter/Caption;->lastDraw:J

    .line 203
    invoke-static {v1, v2}, Ldev/flexy/controlcenter/Caption;->advance(J)V

    .line 204
    sget v3, Ldev/flexy/controlcenter/Caption;->phase:I
    :try_end_1e
    .catchall {:try_start_17 .. :try_end_1e} :catchall_a1

    if-nez v3, :cond_22

    .line 205
    monitor-exit v0

    return-void

    .line 207
    :cond_22
    :try_start_22
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->postInvalidateOnAnimation()V

    .line 208
    invoke-static {v1, v2}, Ldev/flexy/controlcenter/Caption;->textAt(J)F

    move-result v1

    mul-float/2addr v1, p3

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->editProgress()F

    move-result p3

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, p3}, Ljava/lang/Math;->min(FF)F

    move-result p3

    const/4 v3, 0x0

    invoke-static {v3, p3}, Ljava/lang/Math;->max(FF)F

    move-result p3

    sub-float/2addr v2, p3

    mul-float/2addr v1, v2

    .line 209
    sget-object v4, Ldev/flexy/controlcenter/Caption;->text:Ljava/lang/String;

    .line 210
    sget-boolean p3, Ldev/flexy/controlcenter/Caption;->land:Z

    if-nez p3, :cond_9f

    if-eqz v4, :cond_9f

    const p3, 0x3b83126f    # 0.004f

    cmpg-float p3, v1, p3

    if-gez p3, :cond_4b

    goto :goto_9f

    .line 213
    :cond_4b
    if-eqz p2, :cond_58

    array-length p3, p2

    const/16 v2, 0x9

    if-le p3, v2, :cond_58

    aget-object p3, p2, v2

    if-eqz p3, :cond_58

    aget-object p1, p2, v2

    :cond_58
    move-object v3, p1

    .line 214
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result p1

    .line 215
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gridLeft()F

    move-result p2

    .line 216
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gridRight()F

    move-result p3

    .line 217
    sub-float v10, p3, p2

    .line 218
    const/4 v2, -0x1

    invoke-static {v2, v1}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v9

    .line 219
    const v1, 0x416a8f5c    # 14.66f

    const/16 v2, 0x1f4

    invoke-virtual {p0, v1, v2, v9}, Ldev/flexy/controlcenter/CCView;->text(FII)Landroid/text/TextPaint;

    move-result-object v1

    .line 220
    invoke-virtual {v1, v4}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v1

    invoke-static {v10, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 221
    add-float/2addr p2, p3

    const/high16 p3, 0x40000000    # 2.0f

    div-float/2addr p2, p3

    div-float/2addr v1, p3

    sub-float v5, p2, v1

    .line 223
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->statusRowY()F

    move-result p2

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gridShift()F

    move-result p3

    mul-float/2addr p3, p1

    add-float/2addr p2, p3

    const p3, 0x40a33333    # 5.1f

    mul-float/2addr p1, p3

    add-float v6, p2, p1

    .line 224
    const/16 v8, 0x1f4

    const/4 v11, 0x1

    const v7, 0x416a8f5c    # 14.66f

    move-object v2, p0

    invoke-virtual/range {v2 .. v11}, Ldev/flexy/controlcenter/CCView;->drawText(Landroid/graphics/Canvas;Ljava/lang/CharSequence;FFFIIFZ)F
    :try_end_9e
    .catchall {:try_start_22 .. :try_end_9e} :catchall_a1

    .line 228
    goto :goto_aa

    .line 211
    :cond_9f
    :goto_9f
    monitor-exit v0

    return-void

    .line 225
    :catchall_a1
    move-exception p0

    .line 226
    :try_start_a2
    const-string p1, "caption"

    invoke-static {p1, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 227
    invoke-static {}, Ldev/flexy/controlcenter/Caption;->reset()V
    :try_end_aa
    .catchall {:try_start_a2 .. :try_end_aa} :catchall_ac

    .line 229
    :goto_aa
    monitor-exit v0

    return-void

    .line 195
    :catchall_ac
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static go(IFFJ)V
    .registers 5

    .line 66
    sput p0, Ldev/flexy/controlcenter/Caption;->phase:I

    .line 67
    sput-wide p3, Ldev/flexy/controlcenter/Caption;->start:J

    .line 68
    sput p1, Ldev/flexy/controlcenter/Caption;->dur:F

    .line 69
    sput p2, Ldev/flexy/controlcenter/Caption;->from:F

    .line 70
    return-void
.end method

.method static declared-synchronized header()F
    .registers 9

    const-class v0, Ldev/flexy/controlcenter/Caption;

    monitor-enter v0

    .line 174
    :try_start_3
    sget v1, Ldev/flexy/controlcenter/Caption;->phase:I

    const/high16 v2, 0x3f800000    # 1.0f

    if-eqz v1, :cond_33

    sget-boolean v1, Ldev/flexy/controlcenter/Caption;->land:Z

    if-eqz v1, :cond_e

    goto :goto_33

    .line 177
    :cond_e
    invoke-static {}, Ldev/flexy/controlcenter/Caption;->now()J

    move-result-wide v3

    .line 179
    sget-wide v5, Ldev/flexy/controlcenter/Caption;->lastDraw:J

    const-wide/16 v7, 0x0

    cmp-long v1, v5, v7

    if-eqz v1, :cond_2a

    sget-wide v5, Ldev/flexy/controlcenter/Caption;->lastDraw:J

    sub-long v5, v3, v5

    const-wide/32 v7, 0x17d78400

    cmp-long v1, v5, v7

    if-lez v1, :cond_2a

    .line 180
    invoke-static {}, Ldev/flexy/controlcenter/Caption;->reset()V
    :try_end_28
    .catchall {:try_start_3 .. :try_end_28} :catchall_35

    .line 181
    monitor-exit v0

    return v2

    .line 183
    :cond_2a
    :try_start_2a
    invoke-static {v3, v4}, Ldev/flexy/controlcenter/Caption;->advance(J)V

    .line 184
    invoke-static {v3, v4}, Ldev/flexy/controlcenter/Caption;->headerAt(J)F

    move-result v1
    :try_end_31
    .catchall {:try_start_2a .. :try_end_31} :catchall_35

    monitor-exit v0

    return v1

    .line 175
    :cond_33
    :goto_33
    monitor-exit v0

    return v2

    .line 173
    :catchall_35
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static headerAt(J)F
    .registers 5

    .line 147
    sget v0, Ldev/flexy/controlcenter/Caption;->phase:I

    const/high16 v1, 0x3f800000    # 1.0f

    sparse-switch v0, :sswitch_data_28

    .line 155
    const/4 p0, 0x0

    return p0

    .line 153
    :sswitch_9
    sget v0, Ldev/flexy/controlcenter/Caption;->from:F

    sget v2, Ldev/flexy/controlcenter/Caption;->from:F

    sub-float/2addr v1, v2

    invoke-static {p0, p1}, Ldev/flexy/controlcenter/Caption;->progress(J)F

    move-result p0

    invoke-static {p0}, Ldev/flexy/controlcenter/Caption;->smooth(F)F

    move-result p0

    mul-float/2addr v1, p0

    add-float/2addr v0, v1

    return v0

    .line 151
    :sswitch_19
    sget v0, Ldev/flexy/controlcenter/Caption;->from:F

    invoke-static {p0, p1}, Ldev/flexy/controlcenter/Caption;->progress(J)F

    move-result p0

    invoke-static {p0}, Ldev/flexy/controlcenter/Caption;->smooth(F)F

    move-result p0

    sub-float/2addr v1, p0

    mul-float/2addr v0, v1

    return v0

    .line 149
    :sswitch_26
    return v1

    nop

    :sswitch_data_28
    .sparse-switch
        0x0 -> :sswitch_26
        0x1 -> :sswitch_19
        0x5 -> :sswitch_9
    .end sparse-switch
.end method

.method private static now()J
    .registers 2

    .line 50
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    return-wide v0
.end method

.method private static progress(J)F
    .registers 7

    .line 54
    sget v0, Ldev/flexy/controlcenter/Caption;->dur:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    const/high16 v2, 0x3f800000    # 1.0f

    if-gtz v0, :cond_a

    .line 55
    return v2

    .line 57
    :cond_a
    sget-wide v3, Ldev/flexy/controlcenter/Caption;->start:J

    sub-long/2addr p0, v3

    long-to-float p0, p0

    const p1, 0x4e6e6b28    # 1.0E9f

    div-float/2addr p0, p1

    sget p1, Ldev/flexy/controlcenter/Caption;->dur:F

    div-float/2addr p0, p1

    .line 58
    cmpg-float p1, p0, v1

    if-gez p1, :cond_1a

    goto :goto_21

    :cond_1a
    cmpl-float p1, p0, v2

    if-lez p1, :cond_20

    move v1, v2

    goto :goto_21

    :cond_20
    move v1, p0

    :goto_21
    return v1
.end method

.method private static reset()V
    .registers 1

    .line 188
    const/4 v0, 0x0

    sput v0, Ldev/flexy/controlcenter/Caption;->phase:I

    .line 189
    const/4 v0, 0x0

    sput-object v0, Ldev/flexy/controlcenter/Caption;->text:Ljava/lang/String;

    .line 190
    sput-object v0, Ldev/flexy/controlcenter/Caption;->pending:Ljava/lang/String;

    .line 191
    return-void
.end method

.method static declared-synchronized show(Ljava/lang/String;)V
    .registers 6

    const-class v0, Ldev/flexy/controlcenter/Caption;

    monitor-enter v0

    .line 74
    if-eqz p0, :cond_3f

    :try_start_5
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3f

    sget-boolean v1, Ldev/flexy/controlcenter/Motion;->legacy:Z

    if-eqz v1, :cond_10

    goto :goto_3f

    .line 77
    :cond_10
    invoke-static {}, Ldev/flexy/controlcenter/Caption;->now()J

    move-result-wide v1

    .line 78
    invoke-static {v1, v2}, Ldev/flexy/controlcenter/Caption;->advance(J)V

    .line 79
    sput-object p0, Ldev/flexy/controlcenter/Caption;->pending:Ljava/lang/String;

    .line 80
    sget p0, Ldev/flexy/controlcenter/Caption;->phase:I

    const/4 v3, 0x1

    const v4, 0x3e8f5c29    # 0.28f

    packed-switch p0, :pswitch_data_42

    :pswitch_22
    goto :goto_3a

    .line 85
    :pswitch_23
    invoke-static {v1, v2}, Ldev/flexy/controlcenter/Caption;->headerAt(J)F

    move-result p0

    invoke-static {v3, v4, p0, v1, v2}, Ldev/flexy/controlcenter/Caption;->go(IFFJ)V

    .line 86
    goto :goto_3a

    .line 89
    :pswitch_2b
    invoke-static {v1, v2}, Ldev/flexy/controlcenter/Caption;->textAt(J)F

    move-result p0

    const/4 v3, 0x4

    invoke-static {v3, v4, p0, v1, v2}, Ldev/flexy/controlcenter/Caption;->go(IFFJ)V

    .line 90
    goto :goto_3a

    .line 82
    :pswitch_34
    const/high16 p0, 0x3f800000    # 1.0f

    invoke-static {v3, v4, p0, v1, v2}, Ldev/flexy/controlcenter/Caption;->go(IFFJ)V
    :try_end_39
    .catchall {:try_start_5 .. :try_end_39} :catchall_3c

    .line 83
    nop

    .line 95
    :goto_3a
    monitor-exit v0

    return-void

    .line 73
    :catchall_3c
    move-exception p0

    monitor-exit v0

    throw p0

    .line 75
    :cond_3f
    :goto_3f
    monitor-exit v0

    return-void

    nop

    :pswitch_data_42
    .packed-switch 0x0
        :pswitch_34
        :pswitch_22
        :pswitch_2b
        :pswitch_2b
        :pswitch_22
        :pswitch_23
    .end packed-switch
.end method

.method private static smooth(F)F
    .registers 3

    .line 62
    mul-float v0, p0, p0

    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr p0, v1

    const/high16 v1, 0x40400000    # 3.0f

    sub-float/2addr v1, p0

    mul-float/2addr v0, v1

    return v0
.end method

.method private static textAt(J)F
    .registers 4

    .line 160
    sget v0, Ldev/flexy/controlcenter/Caption;->phase:I

    const/high16 v1, 0x3f800000    # 1.0f

    packed-switch v0, :pswitch_data_20

    .line 168
    const/4 p0, 0x0

    return p0

    .line 166
    :pswitch_9
    sget v0, Ldev/flexy/controlcenter/Caption;->from:F

    invoke-static {p0, p1}, Ldev/flexy/controlcenter/Caption;->progress(J)F

    move-result p0

    invoke-static {p0}, Ldev/flexy/controlcenter/Caption;->smooth(F)F

    move-result p0

    sub-float/2addr v1, p0

    mul-float/2addr v0, v1

    return v0

    .line 164
    :pswitch_16
    return v1

    .line 162
    :pswitch_17
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/Caption;->progress(J)F

    move-result p0

    invoke-static {p0}, Ldev/flexy/controlcenter/Caption;->smooth(F)F

    move-result p0

    return p0

    :pswitch_data_20
    .packed-switch 0x2
        :pswitch_17
        :pswitch_16
        :pswitch_9
    .end packed-switch
.end method
