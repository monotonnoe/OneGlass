.class final Ldev/flexy/controlcenter/MediaModule;
.super Ldev/flexy/controlcenter/NowPlayingModule;
.source "MediaModule.java"


# instance fields
.field private empty:Z

.field private final otherR:Landroid/graphics/RectF;

.field private ours:Z

.field private final plat:Landroid/graphics/RectF;

.field private final player:Ldev/flexy/controlcenter/MediaPlayer;

.field private zone:I


# direct methods
.method constructor <init>(Ldev/flexy/controlcenter/Modules$Info;)V
    .registers 4

    .prologue
    .line 40
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/NowPlayingModule;-><init>(Ldev/flexy/controlcenter/Modules$Info;)V

    .line 30
    new-instance v0, Ldev/flexy/controlcenter/MediaPlayer;

    invoke-direct {v0}, Ldev/flexy/controlcenter/MediaPlayer;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/MediaModule;->player:Ldev/flexy/controlcenter/MediaPlayer;

    .line 31
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/MediaModule;->plat:Landroid/graphics/RectF;

    .line 32
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/MediaModule;->otherR:Landroid/graphics/RectF;

    .line 34
    const/4 v0, 0x0

    iput v0, p0, Ldev/flexy/controlcenter/MediaModule;->zone:I

    .line 41
    iget-object v0, p0, Ldev/flexy/controlcenter/MediaModule;->player:Ldev/flexy/controlcenter/MediaPlayer;

    invoke-static {p0}, Ldev/flexy/controlcenter/MediaModule$$Lambda$1;->lambdaFactory$(Ldev/flexy/controlcenter/MediaModule;)Ljava/lang/Runnable;

    move-result-object v1

    iput-object v1, v0, Ldev/flexy/controlcenter/MediaPlayer;->hostMoved:Ljava/lang/Runnable;

    .line 45
    return-void
.end method

.method static synthetic lambda$new$0(Ldev/flexy/controlcenter/MediaModule;)V
    .registers 4

    .prologue
    const/4 v2, 0x6

    .line 42
    sget-object v0, Ldev/flexy/controlcenter/MediaPlayer;->IDS:[Ljava/lang/String;

    aget-object v0, v0, v2

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/MediaModule;->part(Ljava/lang/String;)Ldev/flexy/controlcenter/Module$Part;

    move-result-object v0

    .line 43
    if-eqz v0, :cond_16

    iget-object v0, v0, Ldev/flexy/controlcenter/Module$Part;->r:Landroid/graphics/RectF;

    iget-object v1, p0, Ldev/flexy/controlcenter/MediaModule;->player:Ldev/flexy/controlcenter/MediaPlayer;

    iget-object v1, v1, Ldev/flexy/controlcenter/MediaPlayer;->hit:[Landroid/graphics/RectF;

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 44
    :cond_16
    return-void
.end method

.method private mine()Z
    .registers 2

    .prologue
    .line 49
    invoke-virtual {p0}, Ldev/flexy/controlcenter/MediaModule;->mode()I

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    :goto_7
    return v0

    :cond_8
    const/4 v0, 0x0

    goto :goto_7
.end method


# virtual methods
.method artRect(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;[F)Z
    .registers 8

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 166
    invoke-virtual {p0}, Ldev/flexy/controlcenter/MediaModule;->mode()I

    move-result v2

    if-nez v2, :cond_1c

    .line 169
    iget-object v2, p0, Ldev/flexy/controlcenter/MediaModule;->art:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_11

    .line 177
    :cond_10
    :goto_10
    return v0

    .line 170
    :cond_11
    iget-object v2, p0, Ldev/flexy/controlcenter/MediaModule;->art:Landroid/graphics/RectF;

    invoke-virtual {p2, v2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 171
    iget v2, p0, Ldev/flexy/controlcenter/MediaModule;->artR:F

    aput v2, p3, v0

    move v0, v1

    .line 172
    goto :goto_10

    .line 174
    :cond_1c
    invoke-virtual {p0}, Ldev/flexy/controlcenter/MediaModule;->mode()I

    move-result v2

    const/4 v3, 0x2

    if-eq v2, v3, :cond_10

    .line 175
    iget-object v2, p0, Ldev/flexy/controlcenter/MediaModule;->player:Ldev/flexy/controlcenter/MediaPlayer;

    iget-object v2, v2, Ldev/flexy/controlcenter/MediaPlayer;->art:Landroid/graphics/RectF;

    invoke-virtual {p2, v2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 176
    iget-object v2, p0, Ldev/flexy/controlcenter/MediaModule;->player:Ldev/flexy/controlcenter/MediaPlayer;

    iget v2, v2, Ldev/flexy/controlcenter/MediaPlayer;->artRadius:F

    aput v2, p3, v0

    move v0, v1

    .line 177
    goto :goto_10
.end method

.method draggable()Z
    .registers 2

    .prologue
    .line 205
    iget v0, p0, Ldev/flexy/controlcenter/MediaModule;->zone:I

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    :goto_5
    return v0

    :cond_6
    const/4 v0, 0x0

    goto :goto_5
.end method

.method dragsAlong(FF)Z
    .registers 6

    .prologue
    const/4 v0, 0x0

    .line 214
    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result v1

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_f

    const/4 v0, 0x1

    .line 216
    :goto_e
    return v0

    .line 215
    :cond_f
    iput v0, p0, Ldev/flexy/controlcenter/MediaModule;->zone:I

    goto :goto_e
.end method

.method drawContent(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    .registers 12

    .prologue
    .line 144
    invoke-direct {p0}, Ldev/flexy/controlcenter/MediaModule;->mine()Z

    move-result v0

    if-nez v0, :cond_a

    .line 145
    iget-object v0, p0, Ldev/flexy/controlcenter/Module;->bounds:Landroid/graphics/RectF;

    invoke-virtual {p0, p2, v0}, Ldev/flexy/controlcenter/MediaModule;->radius(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;)F

    move-result v1

    invoke-static {p1, v0, v1, p3}, Ldev/flexy/controlcenter/ArtGlow;->draw(Landroid/graphics/Canvas;Landroid/graphics/RectF;FF)V

    invoke-super {p0, p1, p2, p3}, Ldev/flexy/controlcenter/NowPlayingModule;->drawContent(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V

    .line 159
    :cond_9
    :goto_9
    return-void

    .line 148
    :cond_a
    invoke-virtual {p0}, Ldev/flexy/controlcenter/MediaModule;->drawsOwnGlass()Z

    move-result v0

    if-eqz v0, :cond_4c

    .line 149
    const v0, 0x41e2cccd    # 28.35f

    invoke-virtual {p2}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v1

    mul-float/2addr v0, v1

    iget-object v1, p0, Ldev/flexy/controlcenter/MediaModule;->plat:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    const/high16 v2, 0x439f0000    # 318.0f

    invoke-virtual {p2}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v3

    mul-float/2addr v2, v3

    div-float/2addr v1, v2

    mul-float v4, v0, v1

    .line 150
    invoke-virtual {p0, p2}, Ldev/flexy/controlcenter/MediaModule;->look(Ldev/flexy/controlcenter/CCView;)Ldev/flexy/controlcenter/Glass$Look;

    move-result-object v2

    iget-object v3, p0, Ldev/flexy/controlcenter/MediaModule;->plat:Landroid/graphics/RectF;

    const/4 v5, 0x1

    const/4 v7, 0x0

    move-object v0, p2

    move-object v1, p1

    move v6, p3

    invoke-virtual/range {v0 .. v7}, Ldev/flexy/controlcenter/CCView;->glass(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FZFLdev/flexy/controlcenter/Glass$Press;)V

    .line 151
    sget-object v2, Ldev/flexy/controlcenter/CCView;->LOOK_MODULE:Ldev/flexy/controlcenter/Glass$Look;

    iget-object v3, p0, Ldev/flexy/controlcenter/MediaModule;->otherR:Landroid/graphics/RectF;

    iget-object v0, p0, Ldev/flexy/controlcenter/MediaModule;->otherR:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float v4, v0, v1

    const/4 v5, 0x0

    const/4 v7, 0x0

    move-object v0, p2

    move-object v1, p1

    move v6, p3

    invoke-virtual/range {v0 .. v7}, Ldev/flexy/controlcenter/CCView;->glass(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FZFLdev/flexy/controlcenter/Glass$Press;)V

    .line 153
    :cond_4c
    invoke-virtual {p0}, Ldev/flexy/controlcenter/MediaModule;->drawsOwnGlass()Z

    move-result v0

    iget-object v1, p0, Ldev/flexy/controlcenter/Module;->bounds:Landroid/graphics/RectF;

    if-eqz v0, :cond_glow_mod

    iget-object v1, p0, Ldev/flexy/controlcenter/MediaModule;->plat:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v2

    const v3, 0x3db694c5    # 28.35f / 318f, as the platter's own glass above

    mul-float/2addr v2, v3

    goto :cond_glow_go

    :cond_glow_mod
    invoke-virtual {p0, p2, v1}, Ldev/flexy/controlcenter/MediaModule;->radius(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;)F

    move-result v2

    :cond_glow_go
    # 3.36: with the player's cover, so a large cover gets the even tint round it
    iget-object v0, p0, Ldev/flexy/controlcenter/MediaModule;->player:Ldev/flexy/controlcenter/MediaPlayer;

    iget-object v0, v0, Ldev/flexy/controlcenter/MediaPlayer;->art:Landroid/graphics/RectF;

    invoke-static {p1, v1, v2, p3, v0}, Ldev/flexy/controlcenter/ArtGlow;->draw(Landroid/graphics/Canvas;Landroid/graphics/RectF;FFLandroid/graphics/RectF;)V

    const/4 v0, 0x0

    move v1, v0

    :goto_4e
    const/16 v0, 0x8

    if-ge v1, v0, :cond_70

    .line 154
    sget-object v0, Ldev/flexy/controlcenter/MediaPlayer;->IDS:[Ljava/lang/String;

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/MediaModule;->part(Ljava/lang/String;)Ldev/flexy/controlcenter/Module$Part;

    move-result-object v0

    .line 155
    iget-object v2, p0, Ldev/flexy/controlcenter/MediaModule;->player:Ldev/flexy/controlcenter/MediaPlayer;

    iget-object v2, v2, Ldev/flexy/controlcenter/MediaPlayer;->press:[F

    if-eqz v0, :cond_6e

    iget-boolean v3, v0, Ldev/flexy/controlcenter/Module$Part;->enabled:Z

    if-eqz v3, :cond_6e

    iget-object v0, v0, Ldev/flexy/controlcenter/Module$Part;->press:Ldev/flexy/controlcenter/Glass$Spring;

    iget v0, v0, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    :goto_68
    aput v0, v2, v1

    .line 153
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_4e

    .line 155
    :cond_6e
    const/4 v0, 0x0

    goto :goto_68

    .line 157
    :cond_70
    iget-object v0, p0, Ldev/flexy/controlcenter/MediaModule;->player:Ldev/flexy/controlcenter/MediaPlayer;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, p2, p3, v1}, Ldev/flexy/controlcenter/MediaPlayer;->draw(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FZ)V

    .line 158
    iget-object v0, p0, Ldev/flexy/controlcenter/MediaModule;->otherR:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_9

    iget-object v0, p0, Ldev/flexy/controlcenter/MediaModule;->player:Ldev/flexy/controlcenter/MediaPlayer;

    invoke-virtual {v0, p1, p2, p3}, Ldev/flexy/controlcenter/MediaPlayer;->drawOther(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V

    goto :goto_9
.end method

.method drawsOwnGlass()Z
    .registers 3

    .prologue
    .line 54
    invoke-virtual {p0}, Ldev/flexy/controlcenter/MediaModule;->mode()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_11

    iget-object v0, p0, Ldev/flexy/controlcenter/MediaModule;->otherR:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_11

    const/4 v0, 0x1

    :goto_10
    return v0

    :cond_11
    const/4 v0, 0x0

    goto :goto_10
.end method

.method glassCount()I
    .registers 3

    .prologue
    const/4 v0, 0x2

    .line 63
    invoke-virtual {p0}, Ldev/flexy/controlcenter/MediaModule;->mode()I

    move-result v1

    if-ne v1, v0, :cond_8

    :goto_7
    return v0

    :cond_8
    const/4 v0, 0x1

    goto :goto_7
.end method

.method hit(FF)Ljava/lang/String;
    .registers 6

    .prologue
    const/4 v1, 0x0

    .line 196
    invoke-super {p0, p1, p2}, Ldev/flexy/controlcenter/NowPlayingModule;->hit(FF)Ljava/lang/String;

    move-result-object v2

    .line 198
    if-nez v2, :cond_35

    invoke-virtual {p0}, Ldev/flexy/controlcenter/MediaModule;->drawsOwnGlass()Z

    move-result v0

    if-eqz v0, :cond_35

    iget-object v0, p0, Ldev/flexy/controlcenter/MediaModule;->plat:Landroid/graphics/RectF;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-nez v0, :cond_35

    iget-object v0, p0, Ldev/flexy/controlcenter/MediaModule;->otherR:Landroid/graphics/RectF;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-nez v0, :cond_35

    const/4 v0, 0x1

    :goto_1e
    iput-boolean v0, p0, Ldev/flexy/controlcenter/MediaModule;->empty:Z

    .line 199
    if-nez v2, :cond_32

    invoke-direct {p0}, Ldev/flexy/controlcenter/MediaModule;->mine()Z

    move-result v0

    if-eqz v0, :cond_32

    iget-boolean v0, p0, Ldev/flexy/controlcenter/MediaModule;->empty:Z

    if-nez v0, :cond_32

    iget-object v0, p0, Ldev/flexy/controlcenter/MediaModule;->player:Ldev/flexy/controlcenter/MediaPlayer;

    invoke-virtual {v0, p1, p2}, Ldev/flexy/controlcenter/MediaPlayer;->sliderAt(FF)I

    move-result v1

    :cond_32
    iput v1, p0, Ldev/flexy/controlcenter/MediaModule;->zone:I

    .line 200
    return-object v2

    :cond_35
    move v0, v1

    .line 198
    goto :goto_1e
.end method

.method layout(Ldev/flexy/controlcenter/CCView;)V
    .registers 14

    .prologue
    const/4 v11, 0x1

    const/high16 v10, 0x42c80000    # 100.0f

    const/high16 v9, 0x40000000    # 2.0f

    const/high16 v2, -0x40800000    # -1.0f

    const/4 v7, 0x0

    .line 68
    invoke-virtual {p0}, Ldev/flexy/controlcenter/MediaModule;->mode()I

    move-result v0

    .line 69
    if-nez v0, :cond_14

    .line 70
    iput-boolean v7, p0, Ldev/flexy/controlcenter/MediaModule;->ours:Z

    .line 71
    invoke-super {p0, p1}, Ldev/flexy/controlcenter/NowPlayingModule;->layout(Ldev/flexy/controlcenter/CCView;)V

    .line 140
    :cond_13
    return-void

    .line 74
    :cond_14
    iget-boolean v1, p0, Ldev/flexy/controlcenter/MediaModule;->ours:Z

    if-nez v1, :cond_23

    .line 77
    iget-object v1, p0, Ldev/flexy/controlcenter/MediaModule;->parts:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 78
    iput-boolean v11, p0, Ldev/flexy/controlcenter/MediaModule;->ours:Z

    .line 79
    iput v2, p0, Ldev/flexy/controlcenter/MediaModule;->laidW:F

    .line 80
    iput v2, p0, Ldev/flexy/controlcenter/MediaModule;->laidH:F

    .line 82
    :cond_23
    iget-object v1, p0, Ldev/flexy/controlcenter/MediaModule;->otherR:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->setEmpty()V

    .line 83
    packed-switch v0, :pswitch_data_124

    .line 91
    :pswitch_2b
    iget-boolean v0, p0, Ldev/flexy/controlcenter/MediaModule;->landFull:Z

    if-eqz v0, :cond_7d

    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->landscape()Z

    move-result v0

    if-eqz v0, :cond_7d

    .line 93
    iget-object v0, p0, Ldev/flexy/controlcenter/MediaModule;->plat:Landroid/graphics/RectF;

    iget-object v1, p0, Ldev/flexy/controlcenter/MediaModule;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v0, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 94
    iget-object v0, p0, Ldev/flexy/controlcenter/MediaModule;->player:Ldev/flexy/controlcenter/MediaPlayer;

    iget-object v1, p0, Ldev/flexy/controlcenter/MediaModule;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v0, p1, v1}, Ldev/flexy/controlcenter/MediaPlayer;->layoutLandscape(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;)V

    :goto_43
    move v6, v7

    .line 127
    :goto_44
    const/16 v0, 0x8

    if-ge v6, v0, :cond_13

    .line 128
    sget-object v0, Ldev/flexy/controlcenter/MediaPlayer;->IDS:[Ljava/lang/String;

    aget-object v1, v0, v6

    .line 129
    iget-object v0, p0, Ldev/flexy/controlcenter/MediaModule;->player:Ldev/flexy/controlcenter/MediaPlayer;

    iget-object v0, v0, Ldev/flexy/controlcenter/MediaPlayer;->has:[Z

    aget-boolean v0, v0, v6

    if-eqz v0, :cond_114

    .line 130
    iget-object v0, p0, Ldev/flexy/controlcenter/MediaModule;->player:Ldev/flexy/controlcenter/MediaPlayer;

    iget-object v0, v0, Ldev/flexy/controlcenter/MediaPlayer;->hit:[Landroid/graphics/RectF;

    aget-object v0, v0, v6

    .line 131
    iget v2, v0, Landroid/graphics/RectF;->left:F

    iget v3, v0, Landroid/graphics/RectF;->top:F

    iget v4, v0, Landroid/graphics/RectF;->right:F

    iget v5, v0, Landroid/graphics/RectF;->bottom:F

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Ldev/flexy/controlcenter/MediaModule;->rectPart(Ljava/lang/String;FFFF)Ldev/flexy/controlcenter/Module$Part;

    move-result-object v0

    iput-boolean v11, v0, Ldev/flexy/controlcenter/Module$Part;->enabled:Z

    .line 127
    :cond_69
    :goto_69
    add-int/lit8 v0, v6, 0x1

    move v6, v0

    goto :goto_44

    .line 85
    :pswitch_6d
    iget-object v0, p0, Ldev/flexy/controlcenter/MediaModule;->player:Ldev/flexy/controlcenter/MediaPlayer;

    iget-object v1, p0, Ldev/flexy/controlcenter/MediaModule;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v0, p1, v1}, Ldev/flexy/controlcenter/MediaPlayer;->layoutWide(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;)V

    goto :goto_43

    .line 88
    :pswitch_75
    iget-object v0, p0, Ldev/flexy/controlcenter/MediaModule;->player:Ldev/flexy/controlcenter/MediaPlayer;

    iget-object v1, p0, Ldev/flexy/controlcenter/MediaModule;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v0, p1, v1}, Ldev/flexy/controlcenter/MediaPlayer;->layoutBar(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;)V

    goto :goto_43

    .line 98
    :cond_7d
    iget-object v0, p0, Ldev/flexy/controlcenter/MediaModule;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    const/high16 v1, 0x439f0000    # 318.0f

    div-float/2addr v0, v1

    .line 99
    const v1, 0x440d8000    # 566.0f

    mul-float/2addr v1, v0

    .line 100
    const/high16 v2, 0x42800000    # 64.0f

    mul-float/2addr v2, v0

    add-float/2addr v2, v1

    .line 101
    iget-object v3, p0, Ldev/flexy/controlcenter/MediaModule;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    cmpl-float v3, v3, v2

    if-ltz v3, :cond_10c

    .line 107
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v3

    .line 108
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->gridRestTop()F

    move-result v4

    iget v5, p0, Ldev/flexy/controlcenter/MediaModule;->drow:I

    int-to-float v5, v5

    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->u()F

    move-result v6

    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->gap()F

    move-result v8

    add-float/2addr v6, v8

    mul-float/2addr v5, v6

    add-float/2addr v4, v5

    .line 109
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->screenHeight()I

    move-result v5

    int-to-float v5, v5

    div-float v3, v5, v3

    div-float/2addr v3, v9

    invoke-virtual {p1, v3}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v3

    div-float v5, v1, v9

    sub-float/2addr v3, v5

    .line 110
    iget-object v5, p0, Ldev/flexy/controlcenter/MediaModule;->bounds:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->top:F

    sub-float/2addr v3, v4

    add-float/2addr v3, v5

    .line 111
    iget-object v4, p0, Ldev/flexy/controlcenter/MediaModule;->bounds:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    iget-object v5, p0, Ldev/flexy/controlcenter/MediaModule;->bounds:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->bottom:F

    sub-float v2, v5, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v4, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 112
    iget-object v3, p0, Ldev/flexy/controlcenter/MediaModule;->plat:Landroid/graphics/RectF;

    iget-object v4, p0, Ldev/flexy/controlcenter/MediaModule;->bounds:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->left:F

    iget-object v5, p0, Ldev/flexy/controlcenter/MediaModule;->bounds:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->right:F

    add-float/2addr v1, v2

    invoke-virtual {v3, v4, v2, v5, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 113
    iget-object v1, p0, Ldev/flexy/controlcenter/MediaModule;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    .line 114
    iget-object v2, p0, Ldev/flexy/controlcenter/MediaModule;->plat:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->bottom:F

    const/high16 v3, 0x41c00000    # 24.0f

    mul-float/2addr v3, v0

    add-float/2addr v2, v3

    .line 115
    iget-object v3, p0, Ldev/flexy/controlcenter/MediaModule;->otherR:Landroid/graphics/RectF;

    mul-float v4, v10, v0

    sub-float v4, v1, v4

    mul-float v5, v10, v0

    add-float/2addr v1, v5

    const/high16 v5, 0x42200000    # 40.0f

    mul-float/2addr v0, v5

    add-float/2addr v0, v2

    invoke-virtual {v3}, Landroid/graphics/RectF;->setEmpty()V

    .line 122
    :goto_101
    iget-object v0, p0, Ldev/flexy/controlcenter/MediaModule;->player:Ldev/flexy/controlcenter/MediaPlayer;

    iget-object v1, p0, Ldev/flexy/controlcenter/MediaModule;->plat:Landroid/graphics/RectF;

    iget-object v2, p0, Ldev/flexy/controlcenter/MediaModule;->otherR:Landroid/graphics/RectF;

    invoke-virtual {v0, p1, v1, v2}, Ldev/flexy/controlcenter/MediaPlayer;->layoutLarge(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;Landroid/graphics/RectF;)V

    goto/16 :goto_43

    .line 120
    :cond_10c
    iget-object v0, p0, Ldev/flexy/controlcenter/MediaModule;->plat:Landroid/graphics/RectF;

    iget-object v1, p0, Ldev/flexy/controlcenter/MediaModule;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v0, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    goto :goto_101

    .line 133
    :cond_114
    invoke-virtual {p0, v1}, Ldev/flexy/controlcenter/MediaModule;->part(Ljava/lang/String;)Ldev/flexy/controlcenter/Module$Part;

    move-result-object v0

    .line 134
    if-eqz v0, :cond_69

    .line 135
    iput-boolean v7, v0, Ldev/flexy/controlcenter/Module$Part;->enabled:Z

    .line 136
    iget-object v0, v0, Ldev/flexy/controlcenter/Module$Part;->r:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->setEmpty()V

    goto/16 :goto_69

    .line 83
    nop

    :pswitch_data_124
    .packed-switch 0x1
        :pswitch_6d
        :pswitch_2b
        :pswitch_75
    .end packed-switch
.end method

.method longPressable(Ljava/lang/String;)Z
    .registers 4

    .prologue
    .line 221
    invoke-virtual {p0}, Ldev/flexy/controlcenter/MediaModule;->mode()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_d

    iget v0, p0, Ldev/flexy/controlcenter/MediaModule;->zone:I

    if-nez v0, :cond_d

    const/4 v0, 0x1

    :goto_c
    return v0

    :cond_d
    const/4 v0, 0x0

    goto :goto_c
.end method

.method moreAnchor(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;)F
    .registers 6

    .prologue
    .line 186
    invoke-virtual {p0}, Ldev/flexy/controlcenter/MediaModule;->mode()I

    move-result v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Ldev/flexy/controlcenter/MediaModule;->player:Ldev/flexy/controlcenter/MediaPlayer;

    iget v0, v0, Ldev/flexy/controlcenter/MediaPlayer;->kind:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_11

    iget-boolean v0, p0, Ldev/flexy/controlcenter/MediaModule;->landFull:Z

    if-nez v0, :cond_14

    :cond_11
    const/high16 v0, -0x40800000    # -1.0f

    .line 189
    :goto_13
    return v0

    .line 187
    :cond_14
    iget-object v0, p0, Ldev/flexy/controlcenter/MediaModule;->player:Ldev/flexy/controlcenter/MediaPlayer;

    invoke-virtual {v0, p2}, Ldev/flexy/controlcenter/MediaPlayer;->moreAnchor(Landroid/graphics/RectF;)F

    move-result v0

    .line 188
    const/4 v1, 0x0

    iget v2, p0, Ldev/flexy/controlcenter/MediaModule;->page:I

    invoke-virtual {p1, v2}, Ldev/flexy/controlcenter/CCView;->pageOffset(I)F

    move-result v2

    invoke-virtual {p2, v1, v2}, Landroid/graphics/RectF;->offset(FF)V

    goto :goto_13
.end method

.method onDrag(Ldev/flexy/controlcenter/CCView;FF)V
    .registers 5

    .prologue
    .line 231
    iget-object v0, p0, Ldev/flexy/controlcenter/MediaModule;->player:Ldev/flexy/controlcenter/MediaPlayer;

    invoke-virtual {v0, p1, p2}, Ldev/flexy/controlcenter/MediaPlayer;->dragBy(Ldev/flexy/controlcenter/CCView;F)V

    .line 232
    return-void
.end method

.method onDragEnd(Ldev/flexy/controlcenter/CCView;Z)V
    .registers 6

    .prologue
    const/4 v2, 0x0

    .line 236
    iget-object v0, p0, Ldev/flexy/controlcenter/MediaModule;->player:Ldev/flexy/controlcenter/MediaPlayer;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Ldev/flexy/controlcenter/MediaPlayer;->endDrag(Ldev/flexy/controlcenter/CCView;Z)V

    .line 237
    iput v2, p0, Ldev/flexy/controlcenter/MediaModule;->zone:I

    .line 238
    iput-boolean v2, p0, Ldev/flexy/controlcenter/MediaModule;->empty:Z

    .line 239
    return-void
.end method

.method onDragStart(Ldev/flexy/controlcenter/CCView;)V
    .registers 4

    .prologue
    .line 226
    iget-object v0, p0, Ldev/flexy/controlcenter/MediaModule;->player:Ldev/flexy/controlcenter/MediaPlayer;

    iget v1, p0, Ldev/flexy/controlcenter/MediaModule;->zone:I

    invoke-virtual {v0, p1, v1}, Ldev/flexy/controlcenter/MediaPlayer;->beginDrag(Ldev/flexy/controlcenter/CCView;I)V

    .line 227
    return-void
.end method

.method onTap(Ldev/flexy/controlcenter/CCView;Ljava/lang/String;)V
    .registers 6

    .prologue
    const/4 v0, 0x0

    .line 243
    iget v1, p0, Ldev/flexy/controlcenter/MediaModule;->zone:I

    .line 244
    iput v0, p0, Ldev/flexy/controlcenter/MediaModule;->zone:I

    .line 245
    iget-boolean v2, p0, Ldev/flexy/controlcenter/MediaModule;->empty:Z

    .line 246
    iput-boolean v0, p0, Ldev/flexy/controlcenter/MediaModule;->empty:Z

    .line 247
    if-nez p2, :cond_11

    if-eqz v2, :cond_11

    .line 249
    invoke-static {}, Ldev/flexy/controlcenter/Launch;->collapse()V

    .line 270
    :cond_10
    :goto_10
    return-void

    .line 253
    :cond_11
    if-nez v1, :cond_10

    .line 254
    invoke-direct {p0}, Ldev/flexy/controlcenter/MediaModule;->mine()Z

    move-result v1

    if-eqz v1, :cond_27

    if-eqz p2, :cond_27

    .line 255
    const/4 v1, -0x1

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v2

    sparse-switch v2, :sswitch_data_58

    :cond_23
    move v0, v1

    :goto_24
    packed-switch v0, :pswitch_data_66

    .line 269
    :cond_27
    invoke-super {p0, p1, p2}, Ldev/flexy/controlcenter/NowPlayingModule;->onTap(Ldev/flexy/controlcenter/CCView;Ljava/lang/String;)V

    goto :goto_10

    .line 255
    :sswitch_2b
    const-string v2, "previous"

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_23

    goto :goto_24

    :sswitch_34
    const-string v0, "playpause"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_23

    const/4 v0, 0x1

    goto :goto_24

    :sswitch_3e
    const-string v0, "next"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_23

    const/4 v0, 0x2

    goto :goto_24

    .line 257
    :pswitch_48
    const/4 v0, 0x3

    invoke-static {p1, v0}, Ldev/flexy/controlcenter/MediaPlayer;->transport(Ldev/flexy/controlcenter/CCView;I)V

    goto :goto_10

    .line 260
    :pswitch_4d
    const/4 v0, 0x4

    invoke-static {p1, v0}, Ldev/flexy/controlcenter/MediaPlayer;->transport(Ldev/flexy/controlcenter/CCView;I)V

    goto :goto_10

    .line 263
    :pswitch_52
    const/4 v0, 0x5

    invoke-static {p1, v0}, Ldev/flexy/controlcenter/MediaPlayer;->transport(Ldev/flexy/controlcenter/CCView;I)V

    goto :goto_10

    .line 255
    nop

    :sswitch_data_58
    .sparse-switch
        -0x6f0184be -> :sswitch_34
        -0x4bec4509 -> :sswitch_2b
        0x338af3 -> :sswitch_3e
    .end sparse-switch

    :pswitch_data_66
    .packed-switch 0x0
        :pswitch_48
        :pswitch_4d
        :pswitch_52
    .end packed-switch
.end method

.method step(FJ)Z
    .registers 8

    .prologue
    const/4 v3, 0x0

    .line 274
    invoke-super {p0, p1, p2, p3}, Ldev/flexy/controlcenter/NowPlayingModule;->step(FJ)Z

    move-result v0

    .line 275
    invoke-direct {p0}, Ldev/flexy/controlcenter/MediaModule;->mine()Z

    move-result v1

    if-eqz v1, :cond_12

    iget-object v1, p0, Ldev/flexy/controlcenter/MediaModule;->player:Ldev/flexy/controlcenter/MediaPlayer;

    invoke-virtual {v1, p1}, Ldev/flexy/controlcenter/MediaPlayer;->step(F)Z

    move-result v1

    or-int/2addr v0, v1

    .line 276
    :cond_12
    invoke-virtual {p0}, Ldev/flexy/controlcenter/MediaModule;->mode()I

    move-result v1

    const/4 v2, 0x2

    if-eq v1, v2, :cond_1d

    iget v1, p0, Ldev/flexy/controlcenter/MediaModule;->zone:I

    if-eqz v1, :cond_32

    .line 278
    :cond_1d
    iget-object v1, p0, Ldev/flexy/controlcenter/MediaModule;->press:Ldev/flexy/controlcenter/Glass$Press;

    iget-object v1, v1, Ldev/flexy/controlcenter/Glass$Press;->progress:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v1, v3}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 279
    iget-object v1, p0, Ldev/flexy/controlcenter/MediaModule;->press:Ldev/flexy/controlcenter/Glass$Press;

    iget-object v1, v1, Ldev/flexy/controlcenter/Glass$Press;->dx:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v1, v3}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 280
    iget-object v1, p0, Ldev/flexy/controlcenter/MediaModule;->press:Ldev/flexy/controlcenter/Glass$Press;

    iget-object v1, v1, Ldev/flexy/controlcenter/Glass$Press;->dy:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v1, v3}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 282
    :cond_32
    invoke-static {}, Ldev/flexy/controlcenter/MediaRoute;->sync()V

    .line 283
    return v0
.end method
