.class final Ldev/flexy/controlcenter/TileMenu;
.super Ldev/flexy/controlcenter/ConnMenu;
.source "TileMenu.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/flexy/controlcenter/TileMenu$Sp;,
        Ldev/flexy/controlcenter/TileMenu$R;
    }
.end annotation


# static fields
.field static final BASE:F = 22.75f

.field static final BLUR:F = 14.0f

.field static final CHECK_SHIFT:F = 17.0f

.field static final CHECK_X:F = 21.0f

.field static final CORNER_FROM:F = 0.133f

.field static final CORNER_TIME:F = 0.15f

.field static final C_GROW:F = 0.18f

.field static final C_HAND:F = 0.08f

.field static final C_SHRINK:F = 0.183f

.field static final DIM:I = 0x73ffffff

.field static final DISC:F = 40.0f

.field static final DISC_AT:F = 35.0f

.field static final DISC_OFF:I = 0x28ffffff

.field static final FLAT:F = 0.18f

.field static final FLAT_T:F = 0.0333f

.field static final HOP:F = 0.165f

.field static final HOP_T:F = 0.07f

.field static final ICON:F = 26.75f

.field static final ICON_TEXT:F = 48.5f

.field static final K:F = 1.069f

.field static final LINE:I = 0x1affffff

.field static final MAX_W:F = 300.0f

.field static final MID:F = 17.75f

.field static final MIN_W:F = 217.5f

.field static final OUT:F = 3.0f

.field static final PAD_BOTTOM:F = 7.75f

.field static final PAD_TOP:F = 7.5f

.field static final PILL:I = 0x24ffffff

.field static final PILL_INSET:F = 9.0f

.field static final PILL_LESS:F = 5.5f

.field static final RADIUS:F = 26.0f

.field static final RIGHT:F = 16.0f

.field static final RIGHT_PAD:F = 40.0f

.field static final ROW:F = 35.5f

.field static final ROW2:F = 51.0f

.field static final SEP:F = 16.0f

.field static final SPRING_V:F = 9.417f

.field static final SPRING_W:F = 17.04f

.field static final SPRING_Z:F = 0.75f

.field static final SQ:F = 0.05f

.field static final SQUEEZE:F = 0.85f

.field private static final STROKE:Landroid/graphics/Paint;

.field static final SUB:F = 12.5f

.field static final SUB2:F = 40.75f

.field static final SUB_COLOR:I = -0x7a000001

.field static final TEXT:F = 14.2f

.field static final TILE:F = 151.85f

.field static final TILE_R:F = 29.83f

.field static final TITLE2:F = 23.25f

.field static final X_CHECK:F = 32.5f

.field static final X_PLAIN:F = 19.0f

.field private static backStart:F


# instance fields
.field private anyCheck:Z

.field private final base:Landroid/graphics/RectF;

.field private blurPt:F

.field private built:I

.field private final closeFrom:Landroid/graphics/RectF;

.field private closeFromR:F

.field private closeT:F

.field private final cur:Landroid/graphics/RectF;

.field private fadeIn:F

.field private finger:Z

.field private ghostA:F

.field private glassA:F

.field private final goal:Landroid/graphics/RectF;

.field private hPt:F

.field private handing:Z

.field private hit:Ldev/flexy/controlcenter/TileMenu$R;

.field private final id:Ljava/lang/String;

.field private kk:F

.field private laid:Z

.field private final list:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldev/flexy/controlcenter/TileMenu$R;",
            ">;"
        }
    .end annotation
.end field

.field private menuA:F

.field private final model:Ldev/flexy/controlcenter/ConnMenu$Model;

.field private node:Landroid/graphics/RenderNode;

.field private final old:Landroid/graphics/RectF;

.field private openT:F

.field private opener:Ljava/lang/Runnable;

.field private final path:Landroid/graphics/Path;

.field private final pill:Landroid/graphics/RectF;

.field private final pillA:Ldev/flexy/controlcenter/TileMenu$Sp;

.field private final pillH:Ldev/flexy/controlcenter/TileMenu$Sp;

.field private final pillY:Ldev/flexy/controlcenter/TileMenu$Sp;

.field private final resize:Ldev/flexy/controlcenter/TileMenu$Sp;

.field private final rest:Landroid/graphics/RectF;

.field private final sBottom:Ldev/flexy/controlcenter/TileMenu$Sp;

.field private final sSide:Ldev/flexy/controlcenter/TileMenu$Sp;

.field private final sTop:Ldev/flexy/controlcenter/TileMenu$Sp;

.field private spinning:Z

.field private final sqz:Landroid/graphics/RectF;

.field private final tmp:Landroid/graphics/RectF;

.field private view:Ldev/flexy/controlcenter/CCView;

.field private wPt:F


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 140
    invoke-static {}, Ldev/flexy/controlcenter/TileMenu;->stroke()Landroid/graphics/Paint;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/TileMenu;->STROKE:Landroid/graphics/Paint;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Ldev/flexy/controlcenter/ConnMenu$Model;)V
    .registers 6

    .line 207
    invoke-direct {p0, p2}, Ldev/flexy/controlcenter/ConnMenu;-><init>(Ldev/flexy/controlcenter/ConnMenu$Model;)V

    .line 101
    const/high16 v0, -0x80000000

    iput v0, p0, Ldev/flexy/controlcenter/TileMenu;->built:I

    .line 102
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    .line 106
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Ldev/flexy/controlcenter/TileMenu;->kk:F

    .line 108
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->rest:Landroid/graphics/RectF;

    .line 109
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->sqz:Landroid/graphics/RectF;

    .line 110
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    .line 111
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->goal:Landroid/graphics/RectF;

    .line 112
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->old:Landroid/graphics/RectF;

    .line 113
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->cur:Landroid/graphics/RectF;

    .line 114
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->closeFrom:Landroid/graphics/RectF;

    .line 115
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->tmp:Landroid/graphics/RectF;

    .line 118
    const/high16 v1, -0x40800000    # -1.0f

    iput v1, p0, Ldev/flexy/controlcenter/TileMenu;->closeT:F

    .line 120
    iput v0, p0, Ldev/flexy/controlcenter/TileMenu;->glassA:F

    .line 122
    iput v0, p0, Ldev/flexy/controlcenter/TileMenu;->ghostA:F

    .line 124
    iput v0, p0, Ldev/flexy/controlcenter/TileMenu;->fadeIn:F

    .line 126
    new-instance v1, Ldev/flexy/controlcenter/TileMenu$Sp;

    invoke-direct {v1, v0}, Ldev/flexy/controlcenter/TileMenu$Sp;-><init>(F)V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->resize:Ldev/flexy/controlcenter/TileMenu$Sp;

    .line 127
    new-instance v0, Ldev/flexy/controlcenter/TileMenu$Sp;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ldev/flexy/controlcenter/TileMenu$Sp;-><init>(F)V

    iput-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->pillY:Ldev/flexy/controlcenter/TileMenu$Sp;

    .line 128
    new-instance v0, Ldev/flexy/controlcenter/TileMenu$Sp;

    const/high16 v2, 0x41f00000    # 30.0f

    invoke-direct {v0, v2}, Ldev/flexy/controlcenter/TileMenu$Sp;-><init>(F)V

    iput-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->pillH:Ldev/flexy/controlcenter/TileMenu$Sp;

    .line 129
    new-instance v0, Ldev/flexy/controlcenter/TileMenu$Sp;

    invoke-direct {v0, v1}, Ldev/flexy/controlcenter/TileMenu$Sp;-><init>(F)V

    iput-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->pillA:Ldev/flexy/controlcenter/TileMenu$Sp;

    .line 130
    new-instance v0, Ldev/flexy/controlcenter/TileMenu$Sp;

    invoke-direct {v0, v1}, Ldev/flexy/controlcenter/TileMenu$Sp;-><init>(F)V

    iput-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->sTop:Ldev/flexy/controlcenter/TileMenu$Sp;

    .line 131
    new-instance v0, Ldev/flexy/controlcenter/TileMenu$Sp;

    invoke-direct {v0, v1}, Ldev/flexy/controlcenter/TileMenu$Sp;-><init>(F)V

    iput-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->sBottom:Ldev/flexy/controlcenter/TileMenu$Sp;

    .line 132
    new-instance v0, Ldev/flexy/controlcenter/TileMenu$Sp;

    invoke-direct {v0, v1}, Ldev/flexy/controlcenter/TileMenu$Sp;-><init>(F)V

    iput-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->sSide:Ldev/flexy/controlcenter/TileMenu$Sp;

    .line 138
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->path:Landroid/graphics/Path;

    .line 139
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->pill:Landroid/graphics/RectF;

    .line 208
    iput-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->id:Ljava/lang/String;

    .line 209
    iput-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->model:Ldev/flexy/controlcenter/ConnMenu$Model;

    .line 210
    return-void
.end method

.method static backStart()F
    .registers 1

    .line 244
    sget v0, Ldev/flexy/controlcenter/TileMenu;->backStart:F

    return v0
.end method

.method private static bump(FF)F
    .registers 6

    .line 500
    const/4 v0, 0x0

    cmpg-float v1, p0, v0

    if-gtz v1, :cond_6

    .line 501
    return v0

    .line 503
    :cond_6
    float-to-double v0, p0

    float-to-double v2, p1

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float/2addr v2, p0

    mul-float/2addr p1, v2

    float-to-double p0, p1

    invoke-static {p0, p1}, Ljava/lang/Math;->exp(D)D

    move-result-wide p0

    mul-double/2addr v0, p0

    double-to-float p0, v0

    return p0
.end method

.method private check(Landroid/graphics/Canvas;FFFI)V
    .registers 10

    .line 785
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 786
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->path:Landroid/graphics/Path;

    const/high16 v1, 0x40880000    # 4.25f

    mul-float/2addr v1, p4

    sub-float v2, p2, v1

    const v3, 0x3eb33333    # 0.35f

    mul-float/2addr v3, p4

    add-float/2addr v3, p3

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 787
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->path:Landroid/graphics/Path;

    const v2, 0x3f933333    # 1.15f

    mul-float/2addr v2, p4

    sub-float v2, p2, v2

    const v3, 0x405ccccd    # 3.45f

    mul-float/2addr v3, p4

    add-float/2addr v3, p3

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 788
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->path:Landroid/graphics/Path;

    add-float/2addr p2, v1

    const v1, 0x40766666    # 3.85f

    mul-float/2addr v1, p4

    sub-float/2addr p3, v1

    invoke-virtual {v0, p2, p3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 789
    sget-object p2, Ldev/flexy/controlcenter/TileMenu;->STROKE:Landroid/graphics/Paint;

    invoke-virtual {p2, p5}, Landroid/graphics/Paint;->setColor(I)V

    .line 790
    sget-object p2, Ldev/flexy/controlcenter/TileMenu;->STROKE:Landroid/graphics/Paint;

    const/high16 p3, 0x3fe00000    # 1.75f

    mul-float/2addr p4, p3

    invoke-virtual {p2, p4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 791
    iget-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->path:Landroid/graphics/Path;

    sget-object p3, Ldev/flexy/controlcenter/TileMenu;->STROKE:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 792
    return-void
.end method

.method private static eq(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 2

    .line 353
    if-nez p0, :cond_8

    if-nez p1, :cond_6

    const/4 p0, 0x1

    goto :goto_c

    :cond_6
    const/4 p0, 0x0

    goto :goto_c

    :cond_8
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    :goto_c
    return p0
.end method

.method private fit(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;)V
    .registers 10

    .line 399
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v0

    const v1, 0x3f88d4fe    # 1.069f

    mul-float/2addr v0, v1

    iget v1, p0, Ldev/flexy/controlcenter/TileMenu;->kk:F

    mul-float/2addr v0, v1

    .line 400
    const/4 v1, 0x0

    move v2, v1

    .line 401
    :goto_d
    iget v3, p0, Ldev/flexy/controlcenter/TileMenu;->hPt:F

    mul-float/2addr v3, v0

    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result v4

    cmpl-float v3, v3, v4

    if-lez v3, :cond_4e

    add-int/lit8 v3, v2, 0x1

    const/16 v4, 0x50

    if-ge v2, v4, :cond_4e

    .line 402
    nop

    .line 403
    const/4 v2, -0x1

    move v4, v1

    :goto_21
    iget-object v5, p0, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_41

    .line 404
    iget-object v5, p0, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ldev/flexy/controlcenter/TileMenu$R;

    .line 405
    iget-boolean v6, v5, Ldev/flexy/controlcenter/TileMenu$R;->net:Z

    if-eqz v6, :cond_3e

    iget-boolean v6, v5, Ldev/flexy/controlcenter/TileMenu$R;->spinner:Z

    if-nez v6, :cond_3e

    iget-boolean v5, v5, Ldev/flexy/controlcenter/TileMenu$R;->check:Z

    if-nez v5, :cond_3e

    .line 406
    move v2, v4

    .line 403
    :cond_3e
    add-int/lit8 v4, v4, 0x1

    goto :goto_21

    .line 409
    :cond_41
    if-gez v2, :cond_44

    .line 410
    goto :goto_4e

    .line 412
    :cond_44
    iget-object v4, p0, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v4, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 413
    invoke-direct {p0, p1, v1}, Ldev/flexy/controlcenter/TileMenu;->measure(Ldev/flexy/controlcenter/CCView;I)V

    .line 414
    move v2, v3

    goto :goto_d

    .line 415
    :cond_4e
    :goto_4e
    return-void
.end method

.method static forPart(Ljava/lang/String;)Ldev/flexy/controlcenter/ConnMenu;
    .registers 4

    .line 215
    :try_start_0
    const-string v0, "wifi"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_22

    .line 216
    new-instance v0, Ldev/flexy/controlcenter/TileMenu;

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$1;->lambdaFactory$()Ldev/flexy/controlcenter/ConnMenu$Model;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Ldev/flexy/controlcenter/TileMenu;-><init>(Ljava/lang/String;Ldev/flexy/controlcenter/ConnMenu$Model;)V

    .line 217
    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$2;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/TileMenu;->onOpen(Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu;

    move-result-object v0

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$3;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/ConnMenu;->onDismiss(Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu;

    move-result-object p0

    .line 216
    return-object p0

    .line 219
    :cond_22
    const-string v0, "bluetooth"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_44

    .line 220
    new-instance v0, Ldev/flexy/controlcenter/TileMenu;

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$4;->lambdaFactory$()Ldev/flexy/controlcenter/ConnMenu$Model;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Ldev/flexy/controlcenter/TileMenu;-><init>(Ljava/lang/String;Ldev/flexy/controlcenter/ConnMenu$Model;)V

    .line 221
    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$5;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/TileMenu;->onOpen(Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu;

    move-result-object v0

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$6;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/ConnMenu;->onDismiss(Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu;

    move-result-object p0

    .line 220
    return-object p0

    .line 223
    :cond_44
    const-string v0, "share"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5e

    .line 224
    new-instance v0, Ldev/flexy/controlcenter/TileMenu;

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$13;->lambdaFactory$()Ldev/flexy/controlcenter/ConnMenu$Model;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Ldev/flexy/controlcenter/TileMenu;-><init>(Ljava/lang/String;Ldev/flexy/controlcenter/ConnMenu$Model;)V

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$14;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/TileMenu;->onOpen(Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu;

    move-result-object p0
    :try_end_5d
    .catchall {:try_start_0 .. :try_end_5d} :catchall_5f

    return-object p0

    .line 228
    :cond_5e
    goto :goto_76

    .line 226
    :catchall_5f
    move-exception v0

    .line 227
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "tile menu "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 229
    :goto_76
    invoke-static {p0}, Ldev/flexy/controlcenter/ConnMenus;->forPart(Ljava/lang/String;)Ldev/flexy/controlcenter/ConnMenu;

    move-result-object p0

    return-object p0
.end method

.method private ghost(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    .registers 20

    .line 709
    move-object/from16 v0, p0

    invoke-virtual/range {p2 .. p2}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v1

    .line 710
    iget-object v2, v0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    iget-object v3, v0, Ldev/flexy/controlcenter/TileMenu;->rest:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v4, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    div-float/2addr v2, v3

    .line 711
    iget-object v3, v0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    iget-object v5, v0, Ldev/flexy/controlcenter/TileMenu;->rest:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    div-float/2addr v3, v5

    .line 712
    iget-object v5, v0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->left:F

    const/high16 v6, 0x420c0000    # 35.0f

    mul-float/2addr v6, v1

    iget v7, v0, Ldev/flexy/controlcenter/TileMenu;->kk:F

    mul-float/2addr v7, v6

    mul-float/2addr v7, v2

    add-float/2addr v5, v7

    .line 713
    iget-object v7, v0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->top:F

    iget v8, v0, Ldev/flexy/controlcenter/TileMenu;->kk:F

    mul-float/2addr v6, v8

    mul-float/2addr v6, v3

    add-float/2addr v6, v7

    .line 714
    iget v7, v0, Ldev/flexy/controlcenter/TileMenu;->kk:F

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    mul-float/2addr v2, v7

    .line 715
    iget-object v3, v0, Ldev/flexy/controlcenter/TileMenu;->id:Ljava/lang/String;

    invoke-static {v3}, Ldev/flexy/controlcenter/ConnectivityModule;->on(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_50

    move v14, v4

    goto :goto_52

    :cond_50
    const/4 v3, 0x0

    move v14, v3

    .line 716
    :goto_52
    iget-object v3, v0, Ldev/flexy/controlcenter/TileMenu;->id:Ljava/lang/String;

    invoke-static {v3}, Ldev/flexy/controlcenter/ConnectivityModule;->available(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_5b

    goto :goto_5e

    :cond_5b
    const v4, 0x3f0ccccd    # 0.55f

    :goto_5e
    mul-float v15, p3, v4

    .line 717
    const/high16 v3, 0x42200000    # 40.0f

    mul-float/2addr v1, v3

    mul-float/2addr v1, v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float v12, v1, v3

    iget-object v1, v0, Ldev/flexy/controlcenter/TileMenu;->id:Ljava/lang/String;

    invoke-static {v1}, Ldev/flexy/controlcenter/ConnectivityModule;->onColor(Ljava/lang/String;)I

    move-result v1

    const v3, 0x28ffffff

    invoke-static {v3, v1, v14}, Ldev/flexy/controlcenter/Style;->mix(IIF)I

    move-result v1

    invoke-static {v1, v15}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v13

    move-object/from16 v8, p2

    move-object/from16 v9, p1

    move v10, v5

    move v11, v6

    invoke-virtual/range {v8 .. v13}, Ldev/flexy/controlcenter/CCView;->fillCircle(Landroid/graphics/Canvas;FFFI)V

    .line 718
    iget-object v10, v0, Ldev/flexy/controlcenter/TileMenu;->id:Ljava/lang/String;

    move-object/from16 v8, p1

    move-object/from16 v9, p2

    move v11, v5

    move v12, v6

    move v13, v2

    invoke-static/range {v8 .. v15}, Ldev/flexy/controlcenter/ConnPageModule;->drawGlyph(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Ljava/lang/String;FFFFF)V

    .line 719
    return-void
.end method

.method static handBack(Ldev/flexy/controlcenter/ConnMenu;)Z
    .registers 2

    .line 234
    instance-of v0, p0, Ldev/flexy/controlcenter/TileMenu;

    if-eqz v0, :cond_e

    .line 235
    const v0, 0x3e8a3d71    # 0.27f

    sput v0, Ldev/flexy/controlcenter/TileMenu;->backStart:F

    .line 236
    check-cast p0, Ldev/flexy/controlcenter/TileMenu;

    iget-boolean p0, p0, Ldev/flexy/controlcenter/TileMenu;->handing:Z

    return p0

    .line 238
    :cond_e
    const/4 p0, 0x0

    sput p0, Ldev/flexy/controlcenter/TileMenu;->backStart:F

    .line 239
    const/4 p0, 0x1

    return p0
.end method

.method private iconX()F
    .registers 3

    .line 364
    iget-boolean v0, p0, Ldev/flexy/controlcenter/TileMenu;->anyCheck:Z

    if-eqz v0, :cond_7

    const/high16 v0, 0x41880000    # 17.0f

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    const/high16 v1, 0x41d60000    # 26.75f

    add-float/2addr v0, v1

    return v0
.end method

.method static kicks(Ldev/flexy/controlcenter/ConnMenu;)Z
    .registers 1

    .line 249
    instance-of p0, p0, Ldev/flexy/controlcenter/TileMenu;

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method private static lerp(FFF)F
    .registers 3

    .line 491
    sub-float/2addr p1, p0

    mul-float/2addr p1, p2

    add-float/2addr p0, p1

    return p0
.end method

.method private static lerp(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;F)V
    .registers 8

    .line 495
    iget v0, p1, Landroid/graphics/RectF;->left:F

    iget v1, p2, Landroid/graphics/RectF;->left:F

    invoke-static {v0, v1, p3}, Ldev/flexy/controlcenter/TileMenu;->lerp(FFF)F

    move-result v0

    iget v1, p1, Landroid/graphics/RectF;->top:F

    iget v2, p2, Landroid/graphics/RectF;->top:F

    invoke-static {v1, v2, p3}, Ldev/flexy/controlcenter/TileMenu;->lerp(FFF)F

    move-result v1

    iget v2, p1, Landroid/graphics/RectF;->right:F

    iget v3, p2, Landroid/graphics/RectF;->right:F

    invoke-static {v2, v3, p3}, Ldev/flexy/controlcenter/TileMenu;->lerp(FFF)F

    move-result v2

    iget p1, p1, Landroid/graphics/RectF;->bottom:F

    iget p2, p2, Landroid/graphics/RectF;->bottom:F

    invoke-static {p1, p2, p3}, Ldev/flexy/controlcenter/TileMenu;->lerp(FFF)F

    move-result p1

    invoke-virtual {p0, v0, v1, v2, p1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 496
    return-void
.end method

.method private letGo()V
    .registers 3

    .line 849
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/TileMenu;->finger:Z

    .line 850
    const/4 v0, 0x0

    iput-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->hit:Ldev/flexy/controlcenter/TileMenu$R;

    .line 851
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->pillA:Ldev/flexy/controlcenter/TileMenu$Sp;

    const/4 v1, 0x0

    iput v1, v0, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 852
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->sTop:Ldev/flexy/controlcenter/TileMenu$Sp;

    iput v1, v0, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 853
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->sBottom:Ldev/flexy/controlcenter/TileMenu$Sp;

    iput v1, v0, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 854
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->sSide:Ldev/flexy/controlcenter/TileMenu$Sp;

    iput v1, v0, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 855
    return-void
.end method

.method private static loading(Z)Ldev/flexy/controlcenter/TileMenu$R;
    .registers 3

    .line 344
    new-instance v0, Ldev/flexy/controlcenter/TileMenu$R;

    invoke-direct {v0}, Ldev/flexy/controlcenter/TileMenu$R;-><init>()V

    .line 345
    const/4 v1, 0x3

    iput v1, v0, Ldev/flexy/controlcenter/TileMenu$R;->kind:I

    .line 346
    sget-object v1, Ldev/flexy/controlcenter/ConnText;->LOADING:Ljava/lang/String;

    iput-object v1, v0, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    .line 347
    const/4 v1, 0x1

    iput-boolean v1, v0, Ldev/flexy/controlcenter/TileMenu$R;->spinner:Z

    .line 348
    iput-boolean p0, v0, Ldev/flexy/controlcenter/TileMenu$R;->net:Z

    .line 349
    return-object v0
.end method

.method private measure(Ldev/flexy/controlcenter/CCView;I)V
    .registers 14

    .line 372
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result p2

    const v0, 0x3f88d4fe    # 1.069f

    mul-float/2addr p2, v0

    iget v0, p0, Ldev/flexy/controlcenter/TileMenu;->kk:F

    mul-float/2addr p2, v0

    .line 373
    nop

    .line 374
    nop

    .line 375
    nop

    .line 376
    const v0, 0x43598000    # 217.5f

    const/high16 v1, 0x40f00000    # 7.5f

    const/4 v2, 0x0

    :goto_14
    iget-object v3, p0, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_9d

    .line 377
    iget-object v3, p0, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldev/flexy/controlcenter/TileMenu$R;

    .line 378
    iget v4, v3, Ldev/flexy/controlcenter/TileMenu$R;->kind:I

    const/4 v5, 0x2

    if-eq v4, v5, :cond_81

    .line 379
    const v4, 0x41633333    # 14.2f

    invoke-direct {p0, v4}, Ldev/flexy/controlcenter/TileMenu;->size(F)F

    move-result v4

    const/16 v6, 0x190

    const/4 v7, -0x1

    invoke-virtual {p1, v4, v6, v7}, Ldev/flexy/controlcenter/CCView;->text(FII)Landroid/text/TextPaint;

    move-result-object v4

    iget-object v8, v3, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    if-eqz v8, :cond_3e

    iget-object v8, v3, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    goto :goto_40

    :cond_3e
    const-string v8, ""

    :goto_40
    invoke-virtual {v4, v8}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v4

    div-float/2addr v4, p2

    .line 380
    iget-object v8, v3, Ldev/flexy/controlcenter/TileMenu$R;->sub:Ljava/lang/String;

    const/high16 v9, 0x41480000    # 12.5f

    if-eqz v8, :cond_5e

    .line 381
    invoke-direct {p0, v9}, Ldev/flexy/controlcenter/TileMenu;->size(F)F

    move-result v8

    invoke-virtual {p1, v8, v6, v7}, Ldev/flexy/controlcenter/CCView;->text(FII)Landroid/text/TextPaint;

    move-result-object v8

    iget-object v10, v3, Ldev/flexy/controlcenter/TileMenu$R;->sub:Ljava/lang/String;

    invoke-virtual {v8, v10}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v8

    div-float/2addr v8, p2

    invoke-static {v4, v8}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 383
    :cond_5e
    iget-object v8, v3, Ldev/flexy/controlcenter/TileMenu$R;->trail:Ljava/lang/String;

    if-eqz v8, :cond_75

    .line 384
    invoke-direct {p0, v9}, Ldev/flexy/controlcenter/TileMenu;->size(F)F

    move-result v8

    invoke-virtual {p1, v8, v6, v7}, Ldev/flexy/controlcenter/CCView;->text(FII)Landroid/text/TextPaint;

    move-result-object v6

    iget-object v7, v3, Ldev/flexy/controlcenter/TileMenu$R;->trail:Ljava/lang/String;

    invoke-virtual {v6, v7}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v6

    div-float/2addr v6, p2

    const/high16 v7, 0x41000000    # 8.0f

    add-float/2addr v6, v7

    add-float/2addr v4, v6

    .line 386
    :cond_75
    invoke-direct {p0, v3}, Ldev/flexy/controlcenter/TileMenu;->textX(Ldev/flexy/controlcenter/TileMenu$R;)F

    move-result v6

    add-float/2addr v6, v4

    const/high16 v4, 0x42200000    # 40.0f

    add-float/2addr v6, v4

    invoke-static {v0, v6}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 388
    :cond_81
    iput v1, v3, Ldev/flexy/controlcenter/TileMenu$R;->top:F

    .line 389
    iget v4, v3, Ldev/flexy/controlcenter/TileMenu$R;->kind:I

    if-ne v4, v5, :cond_8a

    const/high16 v4, 0x41800000    # 16.0f

    goto :goto_93

    :cond_8a
    iget-object v4, v3, Ldev/flexy/controlcenter/TileMenu$R;->sub:Ljava/lang/String;

    if-eqz v4, :cond_91

    const/high16 v4, 0x424c0000    # 51.0f

    goto :goto_93

    :cond_91
    const/high16 v4, 0x420e0000    # 35.5f

    :goto_93
    iput v4, v3, Ldev/flexy/controlcenter/TileMenu$R;->h:F

    .line 390
    iget v3, v3, Ldev/flexy/controlcenter/TileMenu$R;->h:F

    add-float/2addr v1, v3

    .line 391
    nop

    .line 376
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_14

    .line 393
    :cond_9d
    const/high16 p1, 0x43960000    # 300.0f

    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    iput p1, p0, Ldev/flexy/controlcenter/TileMenu;->wPt:F

    .line 394
    const/high16 p1, 0x40f80000    # 7.75f

    add-float/2addr v1, p1

    iput v1, p0, Ldev/flexy/controlcenter/TileMenu;->hPt:F

    .line 395
    return-void
.end method

.method private paint(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    .registers 8

    .line 692
    iget v0, p0, Ldev/flexy/controlcenter/TileMenu;->ghostA:F

    const v1, 0x3b03126f    # 0.002f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_f

    .line 693
    iget v0, p0, Ldev/flexy/controlcenter/TileMenu;->ghostA:F

    mul-float/2addr v0, p3

    invoke-direct {p0, p1, p2, v0}, Ldev/flexy/controlcenter/TileMenu;->ghost(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V

    .line 695
    :cond_f
    iget v0, p0, Ldev/flexy/controlcenter/TileMenu;->menuA:F

    mul-float/2addr p3, v0

    iget v0, p0, Ldev/flexy/controlcenter/TileMenu;->fadeIn:F

    mul-float/2addr p3, v0

    .line 696
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/TileMenu;->spinning:Z

    .line 697
    cmpl-float v0, p3, v1

    if-lez v0, :cond_71

    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_71

    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_71

    .line 698
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v0

    .line 699
    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    iget-object v2, p0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 700
    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    iget-object v2, p0, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    div-float/2addr v1, v2

    iget-object v2, p0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    iget-object v3, p0, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    div-float/2addr v2, v3

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->scale(FF)V

    .line 701
    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    neg-float v1, v1

    iget-object v2, p0, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    neg-float v2, v2

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 702
    invoke-direct {p0, p1, p2, p3}, Ldev/flexy/controlcenter/TileMenu;->rows(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V

    .line 703
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 705
    :cond_71
    return-void
.end method

.method private place(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;)V
    .registers 9

    .line 460
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v0

    const v1, 0x3f88d4fe    # 1.069f

    mul-float/2addr v0, v1

    iget v1, p0, Ldev/flexy/controlcenter/TileMenu;->kk:F

    mul-float/2addr v0, v1

    .line 461
    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->tmp:Landroid/graphics/RectF;

    invoke-virtual {p1, v1}, Ldev/flexy/controlcenter/CCView;->contentArea(Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object v1

    .line 462
    invoke-direct {p0, p1, v1}, Ldev/flexy/controlcenter/TileMenu;->fit(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;)V

    .line 463
    iget p1, p0, Ldev/flexy/controlcenter/TileMenu;->wPt:F

    mul-float/2addr p1, v0

    .line 464
    iget v2, p0, Ldev/flexy/controlcenter/TileMenu;->hPt:F

    mul-float/2addr v2, v0

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 465
    iget-object v3, p0, Ldev/flexy/controlcenter/TileMenu;->rest:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    const/high16 v4, 0x40400000    # 3.0f

    mul-float/2addr v0, v4

    add-float/2addr v3, v0

    .line 466
    iget-object v4, p0, Ldev/flexy/controlcenter/TileMenu;->rest:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    sub-float/2addr v4, v0

    .line 467
    sub-float/2addr v3, p1

    .line 468
    iget v0, v1, Landroid/graphics/RectF;->left:F

    cmpg-float v0, v3, v0

    if-gez v0, :cond_38

    .line 469
    iget v3, v1, Landroid/graphics/RectF;->left:F

    .line 471
    :cond_38
    add-float v0, v3, p1

    iget v5, v1, Landroid/graphics/RectF;->right:F

    cmpl-float v0, v0, v5

    if-lez v0, :cond_49

    .line 472
    iget v0, v1, Landroid/graphics/RectF;->left:F

    iget v3, v1, Landroid/graphics/RectF;->right:F

    sub-float/2addr v3, p1

    invoke-static {v0, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 474
    :cond_49
    add-float v0, v4, v2

    iget v5, v1, Landroid/graphics/RectF;->bottom:F

    cmpl-float v0, v0, v5

    if-lez v0, :cond_55

    .line 475
    iget v0, v1, Landroid/graphics/RectF;->bottom:F

    sub-float v4, v0, v2

    .line 477
    :cond_55
    iget v0, v1, Landroid/graphics/RectF;->top:F

    cmpg-float v0, v4, v0

    if-gez v0, :cond_5d

    .line 478
    iget v4, v1, Landroid/graphics/RectF;->top:F

    .line 480
    :cond_5d
    add-float/2addr p1, v3

    add-float/2addr v2, v4

    invoke-virtual {p2, v3, v4, p1, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 481
    return-void
.end method

.method private rebuild()V
    .registers 12

    .line 261
    sget v0, Ldev/flexy/controlcenter/ConnState;->version:I

    iput v0, p0, Ldev/flexy/controlcenter/TileMenu;->built:I

    .line 262
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->rows:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 264
    :try_start_9
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->model:Ldev/flexy/controlcenter/ConnMenu$Model;

    invoke-interface {v0, p0}, Ldev/flexy/controlcenter/ConnMenu$Model;->build(Ldev/flexy/controlcenter/ConnMenu;)V
    :try_end_e
    .catchall {:try_start_9 .. :try_end_e} :catchall_f

    .line 267
    goto :goto_15

    .line 265
    :catchall_f
    move-exception v0

    .line 266
    const-string v1, "tile menu rows"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 268
    :goto_15
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 269
    const-string v0, "share"

    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 270
    const-string v1, "wifi"

    iget-object v2, p0, Ldev/flexy/controlcenter/TileMenu;->id:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 271
    nop

    .line 272
    nop

    .line 273
    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    move v5, v4

    :goto_30
    iget-object v6, p0, Ldev/flexy/controlcenter/TileMenu;->rows:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    const/4 v7, 0x1

    if-ge v3, v6, :cond_186

    .line 274
    iget-object v6, p0, Ldev/flexy/controlcenter/TileMenu;->rows:Ljava/util/List;

    invoke-interface {v6, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ldev/flexy/controlcenter/ConnMenu$Row;

    .line 275
    iget v8, v6, Ldev/flexy/controlcenter/ConnMenu$Row;->kind:I

    if-nez v8, :cond_47

    .line 276
    goto/16 :goto_182

    .line 278
    :cond_47
    iget v8, v6, Ldev/flexy/controlcenter/ConnMenu$Row;->kind:I

    const/4 v9, 0x2

    if-ne v8, v9, :cond_71

    .line 279
    if-eqz v0, :cond_50

    .line 280
    goto/16 :goto_186

    .line 282
    :cond_50
    if-eqz v1, :cond_61

    sget-boolean v5, Ldev/flexy/controlcenter/ConnWifi;->waiting:Z

    if-eqz v5, :cond_61

    if-lez v4, :cond_61

    .line 283
    iget-object v5, p0, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-static {v7}, Ldev/flexy/controlcenter/TileMenu;->loading(Z)Ldev/flexy/controlcenter/TileMenu$R;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 285
    :cond_61
    new-instance v5, Ldev/flexy/controlcenter/TileMenu$R;

    invoke-direct {v5}, Ldev/flexy/controlcenter/TileMenu$R;-><init>()V

    .line 286
    iput v9, v5, Ldev/flexy/controlcenter/TileMenu$R;->kind:I

    .line 287
    iget-object v6, p0, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 288
    nop

    .line 289
    move v5, v7

    goto/16 :goto_182

    .line 291
    :cond_71
    new-instance v8, Ldev/flexy/controlcenter/TileMenu$R;

    invoke-direct {v8}, Ldev/flexy/controlcenter/TileMenu$R;-><init>()V

    .line 292
    iget v9, v6, Ldev/flexy/controlcenter/ConnMenu$Row;->kind:I

    iput v9, v8, Ldev/flexy/controlcenter/TileMenu$R;->kind:I

    .line 293
    iget-object v9, v6, Ldev/flexy/controlcenter/ConnMenu$Row;->title:Ljava/lang/String;

    iput-object v9, v8, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    .line 294
    iget-object v9, v6, Ldev/flexy/controlcenter/ConnMenu$Row;->action:Ljava/lang/Runnable;

    iput-object v9, v8, Ldev/flexy/controlcenter/TileMenu$R;->action:Ljava/lang/Runnable;

    .line 295
    iget-boolean v9, v6, Ldev/flexy/controlcenter/ConnMenu$Row;->stays:Z

    iput-boolean v9, v8, Ldev/flexy/controlcenter/TileMenu$R;->stays:Z

    .line 296
    iget v9, v6, Ldev/flexy/controlcenter/ConnMenu$Row;->kind:I

    if-ne v9, v7, :cond_94

    iget-boolean v9, v6, Ldev/flexy/controlcenter/ConnMenu$Row;->enabled:Z

    if-eqz v9, :cond_94

    iget-object v9, v6, Ldev/flexy/controlcenter/ConnMenu$Row;->action:Ljava/lang/Runnable;

    if-eqz v9, :cond_94

    move v9, v7

    goto :goto_95

    :cond_94
    move v9, v2

    :goto_95
    iput-boolean v9, v8, Ldev/flexy/controlcenter/TileMenu$R;->enabled:Z

    .line 297
    iget-boolean v9, v6, Ldev/flexy/controlcenter/ConnMenu$Row;->checkLeft:Z

    if-nez v9, :cond_9f

    iget-boolean v9, v6, Ldev/flexy/controlcenter/ConnMenu$Row;->checkRight:Z

    if-eqz v9, :cond_a5

    :cond_9f
    iget-boolean v9, v6, Ldev/flexy/controlcenter/ConnMenu$Row;->checked:Z

    if-eqz v9, :cond_a5

    move v9, v7

    goto :goto_a6

    :cond_a5
    move v9, v2

    :goto_a6
    iput-boolean v9, v8, Ldev/flexy/controlcenter/TileMenu$R;->check:Z

    .line 298
    iget-object v9, v6, Ldev/flexy/controlcenter/ConnMenu$Row;->trailText:Ljava/lang/String;

    iput-object v9, v8, Ldev/flexy/controlcenter/TileMenu$R;->trail:Ljava/lang/String;

    .line 299
    iget v9, v6, Ldev/flexy/controlcenter/ConnMenu$Row;->kind:I

    if-ne v9, v7, :cond_d4

    iget v9, v6, Ldev/flexy/controlcenter/ConnMenu$Row;->wifiLevel:I

    if-ltz v9, :cond_d4

    .line 300
    iput-boolean v7, v8, Ldev/flexy/controlcenter/TileMenu$R;->net:Z

    .line 301
    iget v9, v6, Ldev/flexy/controlcenter/ConnMenu$Row;->wifiLevel:I

    iput v9, v8, Ldev/flexy/controlcenter/TileMenu$R;->level:I

    .line 302
    iget-boolean v9, v6, Ldev/flexy/controlcenter/ConnMenu$Row;->lock:Z

    iput-boolean v9, v8, Ldev/flexy/controlcenter/TileMenu$R;->lock:Z

    .line 303
    iget-object v9, v6, Ldev/flexy/controlcenter/ConnMenu$Row;->subtitle:Ljava/lang/String;

    if-eqz v9, :cond_ce

    iget-object v9, v6, Ldev/flexy/controlcenter/ConnMenu$Row;->subtitle:Ljava/lang/String;

    sget-object v10, Ldev/flexy/controlcenter/ConnText;->CONNECTING:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_ce

    move v9, v7

    goto :goto_cf

    :cond_ce
    move v9, v2

    :goto_cf
    iput-boolean v9, v8, Ldev/flexy/controlcenter/TileMenu$R;->busy:Z

    .line 304
    add-int/lit8 v4, v4, 0x1

    goto :goto_e0

    .line 305
    :cond_d4
    iget v9, v6, Ldev/flexy/controlcenter/ConnMenu$Row;->kind:I

    if-ne v9, v7, :cond_e0

    iget-object v9, v6, Ldev/flexy/controlcenter/ConnMenu$Row;->subtitle:Ljava/lang/String;

    if-eqz v9, :cond_e0

    .line 306
    iget-object v9, v6, Ldev/flexy/controlcenter/ConnMenu$Row;->subtitle:Ljava/lang/String;

    iput-object v9, v8, Ldev/flexy/controlcenter/TileMenu$R;->sub:Ljava/lang/String;

    .line 308
    :cond_e0
    :goto_e0
    iget v9, v6, Ldev/flexy/controlcenter/ConnMenu$Row;->kind:I

    const/4 v10, 0x3

    if-ne v9, v10, :cond_106

    .line 309
    iget-object v9, v6, Ldev/flexy/controlcenter/ConnMenu$Row;->title:Ljava/lang/String;

    if-eqz v9, :cond_ff

    iget-object v9, v6, Ldev/flexy/controlcenter/ConnMenu$Row;->title:Ljava/lang/String;

    sget-object v10, Ldev/flexy/controlcenter/ConnText;->SEARCHING:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_fd

    iget-object v6, v6, Ldev/flexy/controlcenter/ConnMenu$Row;->title:Ljava/lang/String;

    sget-object v9, Ldev/flexy/controlcenter/ConnText;->LOADING:Ljava/lang/String;

    invoke-virtual {v6, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_ff

    :cond_fd
    move v6, v7

    goto :goto_100

    :cond_ff
    move v6, v2

    .line 310
    :goto_100
    if-eqz v6, :cond_106

    .line 311
    invoke-static {v1}, Ldev/flexy/controlcenter/TileMenu;->loading(Z)Ldev/flexy/controlcenter/TileMenu$R;

    move-result-object v8

    .line 314
    :cond_106
    if-eqz v0, :cond_14a

    iget-object v6, v8, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    if-eqz v6, :cond_14a

    .line 315
    iget-object v6, v8, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    sget-object v9, Ldev/flexy/controlcenter/ConnText;->QS_NOBODY:Ljava/lang/String;

    invoke-virtual {v6, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_121

    .line 316
    const-string v6, "\u041f\u0440\u0438\u0435\u043c \u0432\u044b\u043a\u043b."

    const-string v9, "Receiving Off"

    invoke-static {v6, v9}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v8, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    goto :goto_14a

    .line 317
    :cond_121
    iget-object v6, v8, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    sget-object v9, Ldev/flexy/controlcenter/ConnText;->QS_CONTACTS:Ljava/lang/String;

    invoke-virtual {v6, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_136

    .line 318
    const-string v6, "\u0422\u043e\u043b\u044c\u043a\u043e \u0434\u043b\u044f \u043a\u043e\u043d\u0442\u0430\u043a\u0442\u043e\u0432"

    const-string v9, "Contacts Only"

    invoke-static {v6, v9}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v8, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    goto :goto_14a

    .line 319
    :cond_136
    iget-object v6, v8, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    sget-object v9, Ldev/flexy/controlcenter/ConnText;->QS_EVERYONE:Ljava/lang/String;

    invoke-virtual {v6, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_14a

    .line 320
    const-string v6, "\u0414\u043b\u044f \u0432\u0441\u0435\u0445 \u043d\u0430 10 \u043c\u0438\u043d\u0443\u0442"

    const-string v9, "Everyone for 10 Minutes"

    invoke-static {v6, v9}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v8, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    .line 323
    :cond_14a
    :goto_14a
    if-eqz v5, :cond_17d

    iget v6, v8, Ldev/flexy/controlcenter/TileMenu$R;->kind:I

    if-ne v6, v7, :cond_17d

    iget-object v6, v8, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    if-eqz v6, :cond_17d

    iget-object v6, v8, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    const-string v7, "\u2026"

    invoke-virtual {v6, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_17d

    iget-object v6, v8, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    const-string v9, "..."

    invoke-virtual {v6, v9}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_17d

    .line 324
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v9, v8, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v8, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    .line 326
    :cond_17d
    iget-object v6, p0, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 273
    :goto_182
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_30

    .line 328
    :cond_186
    :goto_186
    iput-boolean v2, p0, Ldev/flexy/controlcenter/TileMenu;->anyCheck:Z

    .line 329
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_18e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1ac

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/flexy/controlcenter/TileMenu$R;

    .line 330
    iget-boolean v3, p0, Ldev/flexy/controlcenter/TileMenu;->anyCheck:Z

    iget-boolean v4, v1, Ldev/flexy/controlcenter/TileMenu$R;->check:Z

    if-nez v4, :cond_1a7

    iget-boolean v1, v1, Ldev/flexy/controlcenter/TileMenu$R;->busy:Z

    if-eqz v1, :cond_1a5

    goto :goto_1a7

    :cond_1a5
    move v1, v2

    goto :goto_1a8

    :cond_1a7
    :goto_1a7
    move v1, v7

    :goto_1a8
    or-int/2addr v1, v3

    iput-boolean v1, p0, Ldev/flexy/controlcenter/TileMenu;->anyCheck:Z

    .line 331
    goto :goto_18e

    .line 332
    :cond_1ac
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->hit:Ldev/flexy/controlcenter/TileMenu$R;

    if-eqz v0, :cond_1d8

    .line 333
    nop

    .line 334
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_1b8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1d6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/flexy/controlcenter/TileMenu$R;

    .line 335
    iget-boolean v3, v2, Ldev/flexy/controlcenter/TileMenu$R;->enabled:Z

    if-eqz v3, :cond_1d5

    iget-object v3, v2, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    iget-object v4, p0, Ldev/flexy/controlcenter/TileMenu;->hit:Ldev/flexy/controlcenter/TileMenu$R;

    iget-object v4, v4, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    invoke-static {v3, v4}, Ldev/flexy/controlcenter/TileMenu;->eq(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1d5

    .line 336
    move-object v1, v2

    .line 338
    :cond_1d5
    goto :goto_1b8

    .line 339
    :cond_1d6
    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->hit:Ldev/flexy/controlcenter/TileMenu$R;

    .line 341
    :cond_1d8
    return-void
.end method

.method private rows(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    .registers 34

    .line 722
    move-object/from16 v6, p0

    move-object/from16 v15, p2

    move/from16 v14, p3

    invoke-virtual/range {p2 .. p2}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v0

    const v1, 0x3f88d4fe    # 1.069f

    mul-float/2addr v0, v1

    iget v1, v6, Ldev/flexy/controlcenter/TileMenu;->kk:F

    mul-float v17, v0, v1

    .line 723
    iget-object v0, v6, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget v13, v0, Landroid/graphics/RectF;->left:F

    .line 724
    iget-object v0, v6, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget v12, v0, Landroid/graphics/RectF;->top:F

    .line 725
    iget-object v0, v6, Ldev/flexy/controlcenter/TileMenu;->pillA:Ldev/flexy/controlcenter/TileMenu$Sp;

    iget v0, v0, Ldev/flexy/controlcenter/TileMenu$Sp;->v:F

    mul-float/2addr v0, v14

    .line 726
    const v1, 0x3b03126f    # 0.002f

    cmpl-float v1, v0, v1

    const/high16 v18, 0x40000000    # 2.0f

    if-lez v1, :cond_5c

    .line 727
    iget-object v1, v6, Ldev/flexy/controlcenter/TileMenu;->pillH:Ldev/flexy/controlcenter/TileMenu$Sp;

    iget v1, v1, Ldev/flexy/controlcenter/TileMenu$Sp;->v:F

    mul-float v1, v1, v17

    .line 728
    iget-object v2, v6, Ldev/flexy/controlcenter/TileMenu;->pillY:Ldev/flexy/controlcenter/TileMenu$Sp;

    iget v2, v2, Ldev/flexy/controlcenter/TileMenu$Sp;->v:F

    mul-float v2, v2, v17

    add-float/2addr v2, v12

    .line 729
    iget-object v3, v6, Ldev/flexy/controlcenter/TileMenu;->pill:Landroid/graphics/RectF;

    const/high16 v4, 0x41100000    # 9.0f

    mul-float v4, v4, v17

    add-float v5, v13, v4

    div-float v7, v1, v18

    sub-float v1, v2, v7

    iget-object v8, v6, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->right:F

    sub-float/2addr v8, v4

    add-float/2addr v2, v7

    invoke-virtual {v3, v5, v1, v8, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 730
    iget-object v2, v6, Ldev/flexy/controlcenter/TileMenu;->pill:Landroid/graphics/RectF;

    const v1, 0x24ffffff

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v4

    const/4 v5, 0x0

    move-object/from16 v0, p2

    move-object/from16 v1, p1

    move v3, v7

    invoke-virtual/range {v0 .. v5}, Ldev/flexy/controlcenter/CCView;->fillRoundRect(Landroid/graphics/Canvas;Landroid/graphics/RectF;FIZ)V

    .line 732
    :cond_5c
    const/4 v11, -0x1

    invoke-static {v11, v14}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v19

    .line 733
    const/4 v0, 0x0

    move v10, v0

    :goto_63
    iget-object v0, v6, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v10, v0, :cond_288

    .line 734
    iget-object v0, v6, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v0, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Ldev/flexy/controlcenter/TileMenu$R;

    .line 735
    iget v0, v9, Ldev/flexy/controlcenter/TileMenu$R;->top:F

    mul-float v0, v0, v17

    add-float v20, v12, v0

    .line 736
    iget-object v0, v6, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    cmpl-float v0, v20, v0

    if-lez v0, :cond_84

    .line 737
    goto/16 :goto_288

    .line 739
    :cond_84
    iget v0, v9, Ldev/flexy/controlcenter/TileMenu$R;->kind:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_c4

    .line 740
    iget v0, v9, Ldev/flexy/controlcenter/TileMenu$R;->h:F

    mul-float v0, v0, v17

    div-float v0, v0, v18

    add-float v20, v20, v0

    .line 741
    const/high16 v0, 0x3f000000    # 0.5f

    div-float v1, v17, v18

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 742
    iget-object v1, v6, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    sub-float v23, v20, v0

    iget-object v2, v6, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->right:F

    add-float v25, v20, v0

    const v0, 0x1affffff

    invoke-static {v0, v14}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v0

    invoke-virtual {v15, v0}, Ldev/flexy/controlcenter/CCView;->flat(I)Landroid/graphics/Paint;

    move-result-object v26

    move-object/from16 v21, p1

    move/from16 v22, v1

    move/from16 v24, v2

    invoke-virtual/range {v21 .. v26}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 743
    move/from16 v22, v10

    move/from16 v25, v11

    move/from16 v23, v12

    move/from16 v24, v13

    move v2, v14

    goto/16 :goto_27b

    .line 745
    :cond_c4
    iget v0, v9, Ldev/flexy/controlcenter/TileMenu$R;->kind:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_d3

    const v0, 0x73ffffff

    invoke-static {v0, v14}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v0

    move/from16 v21, v0

    goto :goto_d5

    :cond_d3
    move/from16 v21, v19

    .line 746
    :goto_d5
    iget-object v0, v9, Ldev/flexy/controlcenter/TileMenu$R;->sub:Ljava/lang/String;

    if-eqz v0, :cond_dc

    const/high16 v0, 0x41920000    # 18.25f

    goto :goto_de

    :cond_dc
    const/high16 v0, 0x418e0000    # 17.75f

    :goto_de
    mul-float v0, v0, v17

    add-float v7, v20, v0

    .line 747
    iget-boolean v0, v9, Ldev/flexy/controlcenter/TileMenu$R;->busy:Z

    const/high16 v8, 0x41a80000    # 21.0f

    if-eqz v0, :cond_fc

    .line 748
    mul-float v0, v17, v8

    add-float v2, v13, v0

    const v0, 0x3f4ccccd    # 0.8f

    mul-float v4, v17, v0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v7

    move/from16 v5, p3

    invoke-direct/range {v0 .. v5}, Ldev/flexy/controlcenter/TileMenu;->spinner(Landroid/graphics/Canvas;FFFF)V

    goto :goto_110

    .line 749
    :cond_fc
    iget-boolean v0, v9, Ldev/flexy/controlcenter/TileMenu$R;->check:Z

    if-eqz v0, :cond_110

    .line 750
    mul-float v0, v17, v8

    add-float v2, v13, v0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v7

    move/from16 v4, v17

    move/from16 v5, v19

    invoke-direct/range {v0 .. v5}, Ldev/flexy/controlcenter/TileMenu;->check(Landroid/graphics/Canvas;FFFI)V

    .line 752
    :cond_110
    :goto_110
    iget-boolean v0, v9, Ldev/flexy/controlcenter/TileMenu$R;->net:Z

    if-eqz v0, :cond_178

    .line 753
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/TileMenu;->iconX()F

    move-result v0

    mul-float v0, v0, v17

    add-float v8, v13, v0

    .line 754
    iget-boolean v0, v9, Ldev/flexy/controlcenter/TileMenu$R;->spinner:Z

    if-eqz v0, :cond_136

    .line 755
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v8

    move v3, v7

    move/from16 v4, v17

    move/from16 v5, p3

    invoke-direct/range {v0 .. v5}, Ldev/flexy/controlcenter/TileMenu;->spinner(Landroid/graphics/Canvas;FFFF)V

    move-object v5, v9

    move/from16 v22, v10

    move v4, v11

    move/from16 v23, v12

    move/from16 v24, v13

    goto :goto_175

    .line 757
    :cond_136
    iget v4, v9, Ldev/flexy/controlcenter/TileMenu$R;->level:I

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move v2, v8

    move v3, v7

    move/from16 v5, p3

    invoke-static/range {v0 .. v5}, Ldev/flexy/controlcenter/ConnMenu;->drawWifiLevel(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FFIF)V

    .line 758
    iget-boolean v0, v9, Ldev/flexy/controlcenter/TileMenu$R;->lock:Z

    if-eqz v0, :cond_16d

    .line 759
    const/high16 v0, 0x40e00000    # 7.0f

    mul-float v0, v0, v17

    add-float/2addr v0, v8

    const/high16 v1, 0x40900000    # 4.5f

    mul-float v1, v1, v17

    add-float/2addr v1, v7

    const/high16 v2, 0x41080000    # 8.5f

    mul-float v2, v2, v17

    const-string v3, "conn.lock"

    move-object/from16 v7, p2

    move-object/from16 v8, p1

    move-object v5, v9

    move-object v9, v3

    move/from16 v22, v10

    move v10, v0

    move v4, v11

    move v11, v1

    move/from16 v23, v12

    move v12, v2

    move/from16 v24, v13

    move/from16 v13, v19

    invoke-virtual/range {v7 .. v13}, Ldev/flexy/controlcenter/CCView;->glyphPx(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    goto :goto_175

    .line 758
    :cond_16d
    move-object v5, v9

    move/from16 v22, v10

    move v4, v11

    move/from16 v23, v12

    move/from16 v24, v13

    .line 762
    :goto_175
    move v13, v4

    move-object v12, v5

    goto :goto_1a0

    :cond_178
    move-object v5, v9

    move/from16 v22, v10

    move v4, v11

    move/from16 v23, v12

    move/from16 v24, v13

    iget-boolean v0, v5, Ldev/flexy/controlcenter/TileMenu$R;->spinner:Z

    if-eqz v0, :cond_19e

    .line 763
    iget-boolean v0, v6, Ldev/flexy/controlcenter/TileMenu;->anyCheck:Z

    if-eqz v0, :cond_189

    goto :goto_18b

    :cond_189
    const/high16 v8, 0x41cc0000    # 25.5f

    :goto_18b
    mul-float v8, v8, v17

    add-float v2, v24, v8

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v7

    move v13, v4

    move/from16 v4, v17

    move-object v12, v5

    move/from16 v5, p3

    invoke-direct/range {v0 .. v5}, Ldev/flexy/controlcenter/TileMenu;->spinner(Landroid/graphics/Canvas;FFFF)V

    goto :goto_1a0

    .line 762
    :cond_19e
    move v13, v4

    move-object v12, v5

    .line 765
    :goto_1a0
    iget-boolean v0, v12, Ldev/flexy/controlcenter/TileMenu$R;->spinner:Z

    if-eqz v0, :cond_1b2

    iget-boolean v0, v12, Ldev/flexy/controlcenter/TileMenu$R;->net:Z

    if-nez v0, :cond_1b2

    iget-boolean v0, v6, Ldev/flexy/controlcenter/TileMenu;->anyCheck:Z

    if-eqz v0, :cond_1af

    const/high16 v0, 0x42020000    # 32.5f

    goto :goto_1b6

    :cond_1af
    const/high16 v0, 0x42180000    # 38.0f

    goto :goto_1b6

    :cond_1b2
    invoke-direct {v6, v12}, Ldev/flexy/controlcenter/TileMenu;->textX(Ldev/flexy/controlcenter/TileMenu$R;)F

    move-result v0

    :goto_1b6
    mul-float v0, v0, v17

    add-float v0, v24, v0

    .line 766
    iget-object v1, v6, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    const/high16 v2, 0x41800000    # 16.0f

    mul-float v2, v2, v17

    sub-float/2addr v1, v2

    .line 767
    iget-object v2, v12, Ldev/flexy/controlcenter/TileMenu$R;->trail:Ljava/lang/String;

    const v3, -0x7a000001

    const/high16 v4, 0x41ba0000    # 23.25f

    const/high16 v11, 0x41480000    # 12.5f

    if-eqz v2, :cond_21a

    .line 768
    invoke-direct {v6, v11}, Ldev/flexy/controlcenter/TileMenu;->size(F)F

    move-result v2

    const/16 v7, 0x190

    invoke-virtual {v15, v2, v7, v13}, Ldev/flexy/controlcenter/CCView;->text(FII)Landroid/text/TextPaint;

    move-result-object v2

    iget-object v7, v12, Ldev/flexy/controlcenter/TileMenu$R;->trail:Ljava/lang/String;

    invoke-virtual {v2, v7}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v2

    .line 769
    iget-object v9, v12, Ldev/flexy/controlcenter/TileMenu$R;->trail:Ljava/lang/String;

    sub-float v10, v1, v2

    iget-object v7, v12, Ldev/flexy/controlcenter/TileMenu$R;->sub:Ljava/lang/String;

    if-eqz v7, :cond_1e8

    move v7, v4

    goto :goto_1ea

    :cond_1e8
    const/high16 v7, 0x41b60000    # 22.75f

    :goto_1ea
    mul-float v7, v7, v17

    add-float v16, v20, v7

    invoke-direct {v6, v11}, Ldev/flexy/controlcenter/TileMenu;->size(F)F

    move-result v25

    .line 770
    invoke-static {v3, v14}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v26

    .line 769
    const/16 v27, 0x190

    const/16 v28, 0x0

    const/16 v29, 0x0

    move-object/from16 v7, p2

    move-object/from16 v8, p1

    move v5, v11

    move/from16 v11, v16

    move-object v3, v12

    move/from16 v12, v25

    move/from16 v25, v13

    move/from16 v13, v27

    move/from16 v14, v26

    move/from16 v15, v28

    move/from16 v16, v29

    invoke-virtual/range {v7 .. v16}, Ldev/flexy/controlcenter/CCView;->drawText(Landroid/graphics/Canvas;Ljava/lang/CharSequence;FFFIIFZ)F

    .line 771
    const/high16 v7, 0x41000000    # 8.0f

    mul-float v7, v7, v17

    add-float/2addr v2, v7

    sub-float/2addr v1, v2

    goto :goto_21e

    .line 767
    :cond_21a
    move v5, v11

    move-object v3, v12

    move/from16 v25, v13

    .line 773
    :goto_21e
    const/high16 v2, 0x3f800000    # 1.0f

    sub-float/2addr v1, v0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 774
    iget-object v2, v3, Ldev/flexy/controlcenter/TileMenu$R;->sub:Ljava/lang/String;

    const v7, 0x41633333    # 14.2f

    if-eqz v2, :cond_25e

    .line 775
    iget-object v9, v3, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    mul-float v4, v4, v17

    add-float v11, v20, v4

    invoke-direct {v6, v7}, Ldev/flexy/controlcenter/TileMenu;->size(F)F

    move-result v12

    const/16 v13, 0x190

    const/16 v16, 0x1

    move-object/from16 v7, p2

    move-object/from16 v8, p1

    move v10, v0

    move/from16 v14, v21

    move v15, v1

    invoke-virtual/range {v7 .. v16}, Ldev/flexy/controlcenter/CCView;->drawText(Landroid/graphics/Canvas;Ljava/lang/CharSequence;FFFIIFZ)F

    .line 776
    iget-object v9, v3, Ldev/flexy/controlcenter/TileMenu$R;->sub:Ljava/lang/String;

    const/high16 v2, 0x42230000    # 40.75f

    mul-float v2, v2, v17

    add-float v11, v20, v2

    invoke-direct {v6, v5}, Ldev/flexy/controlcenter/TileMenu;->size(F)F

    move-result v12

    move/from16 v2, p3

    const v3, -0x7a000001

    invoke-static {v3, v2}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v14

    invoke-virtual/range {v7 .. v16}, Ldev/flexy/controlcenter/CCView;->drawText(Landroid/graphics/Canvas;Ljava/lang/CharSequence;FFFIIFZ)F

    goto :goto_27b

    .line 778
    :cond_25e
    move/from16 v2, p3

    iget-object v9, v3, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    const/high16 v3, 0x41b60000    # 22.75f

    mul-float v5, v17, v3

    add-float v11, v20, v5

    invoke-direct {v6, v7}, Ldev/flexy/controlcenter/TileMenu;->size(F)F

    move-result v12

    const/16 v13, 0x190

    const/16 v16, 0x1

    move-object/from16 v7, p2

    move-object/from16 v8, p1

    move v10, v0

    move/from16 v14, v21

    move v15, v1

    invoke-virtual/range {v7 .. v16}, Ldev/flexy/controlcenter/CCView;->drawText(Landroid/graphics/Canvas;Ljava/lang/CharSequence;FFFIIFZ)F

    .line 733
    :goto_27b
    add-int/lit8 v10, v22, 0x1

    move-object/from16 v15, p2

    move v14, v2

    move/from16 v12, v23

    move/from16 v13, v24

    move/from16 v11, v25

    goto/16 :goto_63

    .line 781
    :cond_288
    :goto_288
    return-void
.end method

.method private size(F)F
    .registers 3

    .line 368
    const v0, 0x3f88d4fe    # 1.069f

    mul-float/2addr p1, v0

    iget v0, p0, Ldev/flexy/controlcenter/TileMenu;->kk:F

    mul-float/2addr p1, v0

    return p1
.end method

.method private static smooth(F)F
    .registers 3

    .line 486
    invoke-static {p0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result p0

    .line 487
    mul-float v0, p0, p0

    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr p0, v1

    const/high16 v1, 0x40400000    # 3.0f

    sub-float/2addr v1, p0

    mul-float/2addr v0, v1

    return v0
.end method

.method private spinner(Landroid/graphics/Canvas;FFFF)V
    .registers 18

    .line 796
    const/4 v0, 0x1

    move-object v1, p0

    iput-boolean v0, v1, Ldev/flexy/controlcenter/TileMenu;->spinning:Z

    .line 797
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x53

    div-long/2addr v0, v2

    const-wide/16 v2, 0x8

    rem-long/2addr v0, v2

    long-to-int v0, v0

    .line 798
    sget-object v1, Ldev/flexy/controlcenter/TileMenu;->STROKE:Landroid/graphics/Paint;

    const v2, 0x3fcccccd    # 1.6f

    mul-float v2, v2, p4

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 799
    const/4 v1, 0x0

    :goto_1a
    const/16 v2, 0x8

    if-ge v1, v2, :cond_6f

    .line 800
    sub-int v3, v0, v1

    add-int/2addr v3, v2

    rem-int/2addr v3, v2

    .line 801
    sget-object v2, Ldev/flexy/controlcenter/TileMenu;->STROKE:Landroid/graphics/Paint;

    int-to-float v3, v3

    const v4, 0x3dcccccd    # 0.1f

    mul-float/2addr v3, v4

    const/high16 v4, 0x3f800000    # 1.0f

    sub-float/2addr v4, v3

    mul-float v3, p5, v4

    const/4 v4, -0x1

    invoke-static {v4, v3}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 802
    const-wide v2, 0x3fe921fb54442d18L    # 0.7853981633974483

    int-to-double v4, v1

    mul-double/2addr v4, v2

    const-wide v2, 0x3ff921fb54442d18L    # 1.5707963267948966

    sub-double/2addr v4, v2

    .line 803
    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    double-to-float v2, v2

    .line 804
    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    double-to-float v3, v3

    .line 805
    const/high16 v4, 0x40400000    # 3.0f

    mul-float v5, v2, v4

    mul-float v5, v5, p4

    add-float v7, p2, v5

    mul-float/2addr v4, v3

    mul-float v4, v4, p4

    add-float v8, p3, v4

    const/high16 v4, 0x40c00000    # 6.0f

    mul-float/2addr v2, v4

    mul-float v2, v2, p4

    add-float v9, p2, v2

    mul-float/2addr v3, v4

    mul-float v3, v3, p4

    add-float v10, p3, v3

    sget-object v11, Ldev/flexy/controlcenter/TileMenu;->STROKE:Landroid/graphics/Paint;

    move-object v6, p1

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 799
    add-int/lit8 v1, v1, 0x1

    goto :goto_1a

    .line 807
    :cond_6f
    return-void
.end method

.method private static spring(F)F
    .registers 9

    .line 508
    const/4 v0, 0x0

    cmpg-float v1, p0, v0

    if-gtz v1, :cond_6

    .line 509
    return v0

    .line 511
    :cond_6
    nop

    .line 512
    const-wide/high16 v0, 0x3fdc000000000000L    # 0.4375

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    const-wide v2, 0x40310a3d80000000L    # 17.040000915527344

    mul-double/2addr v0, v2

    .line 513
    const-wide v2, 0x400ae76d00000000L    # 3.3630008697509766

    div-double/2addr v2, v0

    .line 514
    float-to-double v4, p0

    const-wide v6, -0x3fd670a3c0000000L    # -12.780000686645508

    mul-double/2addr v6, v4

    invoke-static {v6, v7}, Ljava/lang/Math;->exp(D)D

    move-result-wide v6

    mul-double/2addr v0, v4

    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    mul-double/2addr v2, v0

    add-double/2addr v4, v2

    mul-double/2addr v6, v4

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v0, v6

    double-to-float p0, v0

    return p0
.end method

.method private static stroke()Landroid/graphics/Paint;
    .registers 2

    .line 199
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    .line 200
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 201
    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 202
    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 203
    return-object v0
.end method

.method private textX(Ldev/flexy/controlcenter/TileMenu$R;)F
    .registers 3

    .line 357
    iget-boolean p1, p1, Ldev/flexy/controlcenter/TileMenu$R;->net:Z

    if-eqz p1, :cond_10

    .line 358
    iget-boolean p1, p0, Ldev/flexy/controlcenter/TileMenu;->anyCheck:Z

    if-eqz p1, :cond_b

    const/high16 p1, 0x41880000    # 17.0f

    goto :goto_c

    :cond_b
    const/4 p1, 0x0

    :goto_c
    const/high16 v0, 0x42420000    # 48.5f

    add-float/2addr p1, v0

    return p1

    .line 360
    :cond_10
    iget-boolean p1, p0, Ldev/flexy/controlcenter/TileMenu;->anyCheck:Z

    if-eqz p1, :cond_17

    const/high16 p1, 0x42020000    # 32.5f

    goto :goto_19

    :cond_17
    const/high16 p1, 0x41980000    # 19.0f

    :goto_19
    return p1
.end method

.method private track(Ldev/flexy/controlcenter/CCView;FFZ)V
    .registers 11

    .line 858
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v0

    const v1, 0x3f88d4fe    # 1.069f

    mul-float/2addr v0, v1

    iget v1, p0, Ldev/flexy/controlcenter/TileMenu;->kk:F

    mul-float/2addr v0, v1

    .line 859
    nop

    .line 860
    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    cmpl-float v1, p2, v1

    const/4 v2, 0x0

    if-ltz v1, :cond_61

    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    cmpg-float p2, p2, v1

    if-gtz p2, :cond_61

    iget-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget p2, p2, Landroid/graphics/RectF;->top:F

    cmpl-float p2, p3, p2

    if-ltz p2, :cond_61

    iget-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget p2, p2, Landroid/graphics/RectF;->bottom:F

    cmpg-float p2, p3, p2

    if-gtz p2, :cond_61

    .line 861
    iget-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget p2, p2, Landroid/graphics/RectF;->top:F

    sub-float p2, p3, p2

    div-float/2addr p2, v0

    .line 862
    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_61

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldev/flexy/controlcenter/TileMenu$R;

    .line 863
    iget v4, v3, Ldev/flexy/controlcenter/TileMenu$R;->kind:I

    const/4 v5, 0x2

    if-eq v4, v5, :cond_60

    iget v4, v3, Ldev/flexy/controlcenter/TileMenu$R;->top:F

    cmpl-float v4, p2, v4

    if-ltz v4, :cond_60

    iget v4, v3, Ldev/flexy/controlcenter/TileMenu$R;->top:F

    iget v5, v3, Ldev/flexy/controlcenter/TileMenu$R;->h:F

    add-float/2addr v4, v5

    cmpg-float v4, p2, v4

    if-gez v4, :cond_60

    .line 864
    iget-boolean p2, v3, Ldev/flexy/controlcenter/TileMenu$R;->enabled:Z

    if-eqz p2, :cond_5f

    move-object v2, v3

    .line 865
    :cond_5f
    goto :goto_61

    .line 867
    :cond_60
    goto :goto_3a

    .line 869
    :cond_61
    :goto_61
    iget-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->hit:Ldev/flexy/controlcenter/TileMenu$R;

    const/4 v1, 0x0

    if-eq v2, p2, :cond_a6

    .line 870
    if-eqz v2, :cond_a0

    .line 871
    iget p2, v2, Ldev/flexy/controlcenter/TileMenu$R;->top:F

    iget v3, v2, Ldev/flexy/controlcenter/TileMenu$R;->h:F

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    add-float/2addr p2, v3

    .line 872
    iget v3, v2, Ldev/flexy/controlcenter/TileMenu$R;->h:F

    const/high16 v4, 0x40b00000    # 5.5f

    sub-float/2addr v3, v4

    .line 873
    iget-object v4, p0, Ldev/flexy/controlcenter/TileMenu;->pillA:Ldev/flexy/controlcenter/TileMenu$Sp;

    iget v4, v4, Ldev/flexy/controlcenter/TileMenu$Sp;->v:F

    const v5, 0x3d4ccccd    # 0.05f

    cmpg-float v4, v4, v5

    if-gez v4, :cond_8b

    .line 874
    iget-object v4, p0, Ldev/flexy/controlcenter/TileMenu;->pillY:Ldev/flexy/controlcenter/TileMenu$Sp;

    invoke-virtual {v4, p2}, Ldev/flexy/controlcenter/TileMenu$Sp;->snap(F)V

    .line 875
    iget-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->pillH:Ldev/flexy/controlcenter/TileMenu$Sp;

    invoke-virtual {p2, v3}, Ldev/flexy/controlcenter/TileMenu$Sp;->snap(F)V

    goto :goto_93

    .line 877
    :cond_8b
    iget-object v4, p0, Ldev/flexy/controlcenter/TileMenu;->pillY:Ldev/flexy/controlcenter/TileMenu$Sp;

    iput p2, v4, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 878
    iget-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->pillH:Ldev/flexy/controlcenter/TileMenu$Sp;

    iput v3, p2, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 880
    :goto_93
    iget-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->pillA:Ldev/flexy/controlcenter/TileMenu$Sp;

    const/high16 v3, 0x3f800000    # 1.0f

    iput v3, p2, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 881
    if-eqz p4, :cond_9f

    .line 882
    const/4 p2, 0x4

    invoke-virtual {p1, p2}, Ldev/flexy/controlcenter/CCView;->haptic(I)V

    .line 884
    :cond_9f
    goto :goto_a4

    .line 885
    :cond_a0
    iget-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->pillA:Ldev/flexy/controlcenter/TileMenu$Sp;

    iput v1, p1, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 887
    :goto_a4
    iput-object v2, p0, Ldev/flexy/controlcenter/TileMenu;->hit:Ldev/flexy/controlcenter/TileMenu$R;

    .line 889
    :cond_a6
    iget-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget p1, p1, Landroid/graphics/RectF;->top:F

    sub-float/2addr p1, p3

    div-float/2addr p1, v0

    .line 890
    iget-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget p2, p2, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr p3, p2

    div-float/2addr p3, v0

    .line 891
    cmpl-float p2, p1, v1

    const/high16 p4, 0x3fc00000    # 1.5f

    const-wide/high16 v2, 0x403e000000000000L    # 30.0

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    if-lez p2, :cond_d9

    .line 892
    neg-float p1, p1

    float-to-double p1, p1

    div-double/2addr p1, v2

    invoke-static {p1, p2}, Ljava/lang/Math;->exp(D)D

    move-result-wide p1

    sub-double/2addr v4, p1

    double-to-float p1, v4

    .line 893
    iget-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->sTop:Ldev/flexy/controlcenter/TileMenu$Sp;

    const/high16 p3, -0x3f500000    # -5.5f

    mul-float/2addr p3, p1

    iput p3, p2, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 894
    iget-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->sBottom:Ldev/flexy/controlcenter/TileMenu$Sp;

    const/high16 p3, -0x3fc00000    # -3.0f

    mul-float/2addr p3, p1

    iput p3, p2, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 895
    iget-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->sSide:Ldev/flexy/controlcenter/TileMenu$Sp;

    mul-float/2addr p1, p4

    iput p1, p2, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 896
    goto :goto_103

    :cond_d9
    cmpl-float p1, p3, v1

    if-lez p1, :cond_f7

    .line 897
    neg-float p1, p3

    float-to-double p1, p1

    div-double/2addr p1, v2

    invoke-static {p1, p2}, Ljava/lang/Math;->exp(D)D

    move-result-wide p1

    sub-double/2addr v4, p1

    double-to-float p1, v4

    .line 898
    iget-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->sTop:Ldev/flexy/controlcenter/TileMenu$Sp;

    mul-float/2addr p4, p1

    iput p4, p2, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 899
    iget-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->sBottom:Ldev/flexy/controlcenter/TileMenu$Sp;

    const/high16 p3, 0x40800000    # 4.0f

    mul-float/2addr p1, p3

    iput p1, p2, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 900
    iget-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->sSide:Ldev/flexy/controlcenter/TileMenu$Sp;

    iput p4, p1, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 901
    goto :goto_103

    .line 902
    :cond_f7
    iget-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->sTop:Ldev/flexy/controlcenter/TileMenu$Sp;

    iput v1, p1, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 903
    iget-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->sBottom:Ldev/flexy/controlcenter/TileMenu$Sp;

    iput v1, p1, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 904
    iget-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->sSide:Ldev/flexy/controlcenter/TileMenu$Sp;

    iput v1, p1, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 906
    :goto_103
    return-void
.end method


# virtual methods
.method contains(FF)Z
    .registers 4

    .line 634
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    return p1
.end method

.method draw(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    .registers 16

    .line 641
    iput-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->view:Ldev/flexy/controlcenter/CCView;

    .line 642
    iget v0, p0, Ldev/flexy/controlcenter/TileMenu;->glassA:F

    mul-float/2addr p3, v0

    .line 643
    const v0, 0x3b03126f    # 0.002f

    cmpg-float v1, p3, v0

    if-lez v1, :cond_10c

    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    cmpg-float v1, v1, v2

    if-ltz v1, :cond_10c

    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    cmpg-float v1, v1, v2

    if-gez v1, :cond_24

    goto/16 :goto_10c

    .line 646
    :cond_24
    iget v1, p0, Ldev/flexy/controlcenter/TileMenu;->radius:F

    iget-object v2, p0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    iget-object v3, p0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v9

    .line 647
    sget-object v1, Ldev/flexy/controlcenter/ConnExpanded;->TILE_LOOK:Ldev/flexy/controlcenter/Glass$Look;

    if-eqz v1, :cond_44

    sget-object v1, Ldev/flexy/controlcenter/ConnExpanded;->TILE_LOOK:Ldev/flexy/controlcenter/Glass$Look;

    goto :goto_46

    :cond_44
    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->look:Ldev/flexy/controlcenter/Glass$Look;

    :goto_46
    move-object v3, v1

    .line 648
    const/4 v10, 0x1

    sput-boolean v10, Ldev/flexy/controlcenter/Capsule;->exact:Z

    .line 650
    const/4 v11, 0x0

    :try_start_4b
    iget-object v4, p0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    const/4 v6, 0x1

    const/4 v8, 0x0

    move-object v1, p2

    move-object v2, p1

    move v5, v9

    move v7, p3

    invoke-virtual/range {v1 .. v8}, Ldev/flexy/controlcenter/CCView;->glass(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FZFLdev/flexy/controlcenter/Glass$Press;)V
    :try_end_56
    .catchall {:try_start_4b .. :try_end_56} :catchall_108

    .line 652
    sput-boolean v11, Ldev/flexy/controlcenter/Capsule;->exact:Z

    .line 653
    nop

    .line 654
    iget v1, p0, Ldev/flexy/controlcenter/TileMenu;->menuA:F

    iget v2, p0, Ldev/flexy/controlcenter/TileMenu;->fadeIn:F

    mul-float/2addr v1, v2

    cmpg-float v1, v1, v0

    if-gtz v1, :cond_6b

    iget v1, p0, Ldev/flexy/controlcenter/TileMenu;->ghostA:F

    cmpg-float v0, v1, v0

    if-gtz v0, :cond_6b

    .line 655
    iput-boolean v11, p0, Ldev/flexy/controlcenter/TileMenu;->spinning:Z

    .line 656
    return-void

    .line 658
    :cond_6b
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v0

    .line 660
    :try_start_6f
    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    .line 661
    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    invoke-static {p1, v1, v9, v10}, Ldev/flexy/controlcenter/NcIcons;->clip(Landroid/graphics/Canvas;Landroid/graphics/RectF;FZ)V

    .line 662
    iget v1, p0, Ldev/flexy/controlcenter/TileMenu;->blurPt:F

    invoke-virtual {p2}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v2

    mul-float/2addr v1, v2

    .line 663
    const/high16 v2, 0x3f000000    # 0.5f

    cmpl-float v2, v1, v2

    if-lez v2, :cond_f4

    invoke-virtual {p1}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v2

    if-eqz v2, :cond_f4

    .line 664
    iget-object v2, p0, Ldev/flexy/controlcenter/TileMenu;->node:Landroid/graphics/RenderNode;

    if-nez v2, :cond_99

    .line 665
    new-instance v2, Landroid/graphics/RenderNode;

    const-string v3, "cc-tile-menu"

    invoke-direct {v2, v3}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    iput-object v2, p0, Ldev/flexy/controlcenter/TileMenu;->node:Landroid/graphics/RenderNode;

    .line 667
    :cond_99
    iget-object v2, p0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->floor(D)D

    move-result-wide v2

    double-to-int v2, v2

    .line 668
    iget-object v3, p0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->floor(D)D

    move-result-wide v3

    double-to-int v3, v3

    .line 669
    iget-object v4, p0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->right:F

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v4

    double-to-int v4, v4

    .line 670
    iget-object v5, p0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->bottom:F

    float-to-double v5, v5

    invoke-static {v5, v6}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v5

    double-to-int v5, v5

    .line 671
    iget-object v6, p0, Ldev/flexy/controlcenter/TileMenu;->node:Landroid/graphics/RenderNode;

    invoke-virtual {v6, v2, v3, v4, v5}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    .line 672
    iget-object v4, p0, Ldev/flexy/controlcenter/TileMenu;->node:Landroid/graphics/RenderNode;

    invoke-virtual {v4}, Landroid/graphics/RenderNode;->beginRecording()Landroid/graphics/RecordingCanvas;

    move-result-object v4
    :try_end_cc
    .catchall {:try_start_6f .. :try_end_cc} :catchall_f8

    .line 674
    neg-int v2, v2

    int-to-float v2, v2

    neg-int v3, v3

    int-to-float v3, v3

    :try_start_d0
    invoke-virtual {v4, v2, v3}, Landroid/graphics/RecordingCanvas;->translate(FF)V

    .line 675
    invoke-direct {p0, v4, p2, p3}, Ldev/flexy/controlcenter/TileMenu;->paint(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    :try_end_d6
    .catchall {:try_start_d0 .. :try_end_d6} :catchall_ed

    .line 677
    :try_start_d6
    iget-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->node:Landroid/graphics/RenderNode;

    invoke-virtual {p2}, Landroid/graphics/RenderNode;->endRecording()V

    .line 678
    nop

    .line 679
    iget-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->node:Landroid/graphics/RenderNode;

    sget-object p3, Landroid/graphics/Shader$TileMode;->DECAL:Landroid/graphics/Shader$TileMode;

    invoke-static {v1, v1, p3}, Landroid/graphics/RenderEffect;->createBlurEffect(FFLandroid/graphics/Shader$TileMode;)Landroid/graphics/RenderEffect;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/graphics/RenderNode;->setRenderEffect(Landroid/graphics/RenderEffect;)Z

    .line 680
    iget-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->node:Landroid/graphics/RenderNode;

    invoke-virtual {p1, p2}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    .line 681
    goto :goto_fe

    .line 677
    :catchall_ed
    move-exception p2

    iget-object p3, p0, Ldev/flexy/controlcenter/TileMenu;->node:Landroid/graphics/RenderNode;

    invoke-virtual {p3}, Landroid/graphics/RenderNode;->endRecording()V

    .line 678
    throw p2

    .line 682
    :cond_f4
    invoke-direct {p0, p1, p2, p3}, Ldev/flexy/controlcenter/TileMenu;->paint(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    :try_end_f7
    .catchall {:try_start_d6 .. :try_end_f7} :catchall_f8

    goto :goto_fe

    .line 684
    :catchall_f8
    move-exception p2

    .line 685
    :try_start_f9
    const-string p3, "tile menu draw"

    invoke-static {p3, p2}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_fe
    .catchall {:try_start_f9 .. :try_end_fe} :catchall_103

    .line 687
    :goto_fe
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 688
    nop

    .line 689
    return-void

    .line 687
    :catchall_103
    move-exception p2

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 688
    throw p2

    .line 652
    :catchall_108
    move-exception p1

    sput-boolean v11, Ldev/flexy/controlcenter/Capsule;->exact:Z

    .line 653
    throw p1

    .line 644
    :cond_10c
    :goto_10c
    return-void
.end method

.method layout(Ldev/flexy/controlcenter/CCView;)V
    .registers 13

    .line 421
    iput-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->view:Ldev/flexy/controlcenter/CCView;

    .line 422
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v0

    .line 423
    iget-boolean v1, p0, Ldev/flexy/controlcenter/TileMenu;->laid:Z

    const v2, 0x4317d99a    # 151.85f

    const/high16 v3, 0x3f800000    # 1.0f

    if-nez v1, :cond_40

    .line 424
    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->opener:Ljava/lang/Runnable;

    if-eqz v1, :cond_1f

    .line 426
    :try_start_13
    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->opener:Ljava/lang/Runnable;

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V
    :try_end_18
    .catchall {:try_start_13 .. :try_end_18} :catchall_19

    .line 429
    goto :goto_1f

    .line 427
    :catchall_19
    move-exception v1

    .line 428
    const-string v4, "tile menu open"

    invoke-static {v4, v1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 431
    :cond_1f
    :goto_1f
    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->from:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3d

    .line 432
    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->from:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    mul-float v4, v0, v2

    div-float/2addr v1, v4

    invoke-static {v3, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const v4, 0x3f19999a    # 0.6f

    invoke-static {v4, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, p0, Ldev/flexy/controlcenter/TileMenu;->kk:F

    .line 434
    :cond_3d
    invoke-direct {p0}, Ldev/flexy/controlcenter/TileMenu;->rebuild()V

    .line 436
    :cond_40
    mul-float/2addr v2, v0

    iget v1, p0, Ldev/flexy/controlcenter/TileMenu;->kk:F

    mul-float/2addr v2, v1

    .line 437
    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->from:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_4f

    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    goto :goto_51

    :cond_4f
    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->from:Landroid/graphics/RectF;

    :goto_51
    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    .line 438
    iget-object v4, p0, Ldev/flexy/controlcenter/TileMenu;->from:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_60

    iget-object v4, p0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    goto :goto_62

    :cond_60
    iget-object v4, p0, Ldev/flexy/controlcenter/TileMenu;->from:Landroid/graphics/RectF;

    :goto_62
    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    .line 439
    iget-object v5, p0, Ldev/flexy/controlcenter/TileMenu;->rest:Landroid/graphics/RectF;

    const/high16 v6, 0x40000000    # 2.0f

    div-float v7, v2, v6

    sub-float v8, v1, v7

    sub-float v9, v4, v7

    add-float v10, v1, v7

    add-float/2addr v7, v4

    invoke-virtual {v5, v8, v9, v10, v7}, Landroid/graphics/RectF;->set(FFFF)V

    .line 440
    const v5, 0x3f59999a    # 0.85f

    mul-float/2addr v2, v5

    div-float/2addr v2, v6

    .line 441
    iget-object v5, p0, Ldev/flexy/controlcenter/TileMenu;->sqz:Landroid/graphics/RectF;

    sub-float v6, v1, v2

    sub-float v7, v4, v2

    add-float/2addr v1, v2

    add-float/2addr v4, v2

    invoke-virtual {v5, v6, v7, v1, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 442
    const/4 v1, 0x0

    invoke-direct {p0, p1, v1}, Ldev/flexy/controlcenter/TileMenu;->measure(Ldev/flexy/controlcenter/CCView;I)V

    .line 443
    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->goal:Landroid/graphics/RectF;

    invoke-direct {p0, p1, v1}, Ldev/flexy/controlcenter/TileMenu;->place(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;)V

    .line 444
    iget-boolean p1, p0, Ldev/flexy/controlcenter/TileMenu;->laid:Z

    if-nez p1, :cond_a9

    .line 445
    iget-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->goal:Landroid/graphics/RectF;

    invoke-virtual {p1, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 446
    iget-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->old:Landroid/graphics/RectF;

    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->goal:Landroid/graphics/RectF;

    invoke-virtual {p1, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 447
    iget-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->resize:Ldev/flexy/controlcenter/TileMenu$Sp;

    invoke-virtual {p1, v3}, Ldev/flexy/controlcenter/TileMenu$Sp;->snap(F)V

    .line 448
    iput v3, p0, Ldev/flexy/controlcenter/TileMenu;->fadeIn:F

    goto :goto_ba

    .line 450
    :cond_a9
    iget-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->old:Landroid/graphics/RectF;

    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    invoke-virtual {p1, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 451
    iget-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->resize:Ldev/flexy/controlcenter/TileMenu$Sp;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Ldev/flexy/controlcenter/TileMenu$Sp;->snap(F)V

    .line 452
    iget-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->resize:Ldev/flexy/controlcenter/TileMenu$Sp;

    iput v3, p1, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 454
    :goto_ba
    iget-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->to:Landroid/graphics/RectF;

    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->goal:Landroid/graphics/RectF;

    invoke-virtual {p1, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 455
    const/high16 p1, 0x41d00000    # 26.0f

    mul-float/2addr v0, p1

    const p1, 0x3f88d4fe    # 1.069f

    mul-float/2addr v0, p1

    iget p1, p0, Ldev/flexy/controlcenter/TileMenu;->kk:F

    mul-float/2addr v0, p1

    iput v0, p0, Ldev/flexy/controlcenter/TileMenu;->toRadius:F

    .line 456
    const/4 p1, 0x1

    iput-boolean p1, p0, Ldev/flexy/controlcenter/TileMenu;->laid:Z

    .line 457
    return-void
.end method

.method onClosed(Ldev/flexy/controlcenter/CCView;)V
    .registers 3

    .line 910
    invoke-direct {p0}, Ldev/flexy/controlcenter/TileMenu;->letGo()V

    .line 911
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/TileMenu;->handing:Z

    .line 912
    invoke-super {p0, p1}, Ldev/flexy/controlcenter/ConnMenu;->onClosed(Ldev/flexy/controlcenter/CCView;)V

    .line 913
    return-void
.end method

.method onOpen(Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu;
    .registers 2

    .line 254
    iput-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->opener:Ljava/lang/Runnable;

    .line 255
    invoke-super {p0, p1}, Ldev/flexy/controlcenter/ConnMenu;->onOpen(Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu;

    move-result-object p1

    return-object p1
.end method

.method onTouch(Ldev/flexy/controlcenter/CCView;Landroid/view/MotionEvent;FF)V
    .registers 7

    .line 813
    iput-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->view:Ldev/flexy/controlcenter/CCView;

    .line 814
    iget-boolean v0, p0, Ldev/flexy/controlcenter/TileMenu;->closing:Z

    if-eqz v0, :cond_7

    .line 815
    return-void

    .line 817
    :cond_7
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    packed-switch v0, :pswitch_data_60

    goto :goto_5c

    .line 840
    :pswitch_f
    invoke-direct {p0}, Ldev/flexy/controlcenter/TileMenu;->letGo()V

    .line 841
    goto :goto_5c

    .line 824
    :pswitch_13
    iget-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->hit:Ldev/flexy/controlcenter/TileMenu$R;

    .line 825
    invoke-direct {p0}, Ldev/flexy/controlcenter/TileMenu;->letGo()V

    .line 826
    if-eqz p2, :cond_5c

    iget-boolean p3, p2, Ldev/flexy/controlcenter/TileMenu$R;->enabled:Z

    if-eqz p3, :cond_5c

    iget-object p3, p2, Ldev/flexy/controlcenter/TileMenu$R;->action:Ljava/lang/Runnable;

    if-eqz p3, :cond_5c

    .line 827
    iget-boolean p3, p2, Ldev/flexy/controlcenter/TileMenu$R;->stays:Z

    if-nez p3, :cond_29

    .line 828
    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/TileMenu;->close(Ldev/flexy/controlcenter/CCView;)V

    .line 831
    :cond_29
    :try_start_29
    iget-object p3, p2, Ldev/flexy/controlcenter/TileMenu$R;->action:Ljava/lang/Runnable;

    invoke-interface {p3}, Ljava/lang/Runnable;->run()V
    :try_end_2e
    .catchall {:try_start_29 .. :try_end_2e} :catchall_2f

    .line 834
    goto :goto_48

    .line 832
    :catchall_2f
    move-exception p3

    .line 833
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "tile menu "

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    iget-object p2, p2, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, p3}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 835
    :goto_48
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->refreshAll()V

    goto :goto_5c

    .line 820
    :pswitch_4c
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/flexy/controlcenter/TileMenu;->finger:Z

    .line 821
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p2

    const/4 v1, 0x2

    if-ne p2, v1, :cond_57

    goto :goto_58

    :cond_57
    const/4 v0, 0x0

    :goto_58
    invoke-direct {p0, p1, p3, p4, v0}, Ldev/flexy/controlcenter/TileMenu;->track(Ldev/flexy/controlcenter/CCView;FFZ)V

    .line 822
    nop

    .line 845
    :cond_5c
    :goto_5c
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    .line 846
    return-void

    :pswitch_data_60
    .packed-switch 0x0
        :pswitch_4c
        :pswitch_13
        :pswitch_4c
        :pswitch_f
    .end packed-switch
.end method

.method progress()F
    .registers 2

    .line 629
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    iget v0, v0, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    return v0
.end method

.method step(Ldev/flexy/controlcenter/CCView;F)Z
    .registers 19

    .line 519
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iput-object v1, v0, Ldev/flexy/controlcenter/TileMenu;->view:Ldev/flexy/controlcenter/CCView;

    .line 520
    const v2, 0x3d4ccccd    # 0.05f

    move/from16 v3, p2

    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v3

    const/4 v4, 0x0

    invoke-static {v4, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 521
    nop

    .line 522
    iget-boolean v5, v0, Ldev/flexy/controlcenter/TileMenu;->laid:Z

    if-eqz v5, :cond_2f

    iget-boolean v5, v0, Ldev/flexy/controlcenter/TileMenu;->closing:Z

    if-nez v5, :cond_2f

    iget v5, v0, Ldev/flexy/controlcenter/TileMenu;->built:I

    sget v6, Ldev/flexy/controlcenter/ConnState;->version:I

    if-eq v5, v6, :cond_2f

    iget-boolean v5, v0, Ldev/flexy/controlcenter/TileMenu;->finger:Z

    if-nez v5, :cond_2f

    .line 523
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/TileMenu;->rebuild()V

    .line 524
    invoke-virtual/range {p0 .. p1}, Ldev/flexy/controlcenter/TileMenu;->layout(Ldev/flexy/controlcenter/CCView;)V

    .line 525
    iput v4, v0, Ldev/flexy/controlcenter/TileMenu;->fadeIn:F

    .line 527
    :cond_2f
    iget v5, v0, Ldev/flexy/controlcenter/TileMenu;->fadeIn:F

    const/high16 v6, 0x3f800000    # 1.0f

    cmpg-float v5, v5, v6

    const v7, 0x3e3851ec    # 0.18f

    if-gez v5, :cond_47

    .line 528
    iget v5, v0, Ldev/flexy/controlcenter/TileMenu;->fadeIn:F

    div-float v10, v3, v7

    add-float/2addr v5, v10

    invoke-static {v6, v5}, Ljava/lang/Math;->min(FF)F

    move-result v5

    iput v5, v0, Ldev/flexy/controlcenter/TileMenu;->fadeIn:F

    .line 529
    const/4 v5, 0x1

    goto :goto_48

    .line 527
    :cond_47
    const/4 v5, 0x0

    .line 531
    :goto_48
    iget-object v10, v0, Ldev/flexy/controlcenter/TileMenu;->resize:Ldev/flexy/controlcenter/TileMenu$Sp;

    const v11, 0x3ea3d70a    # 0.32f

    const v12, 0x3f5c28f6    # 0.86f

    invoke-virtual {v10, v3, v11, v12}, Ldev/flexy/controlcenter/TileMenu$Sp;->step(FFF)Z

    move-result v10

    or-int/2addr v5, v10

    .line 532
    iget-object v10, v0, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget-object v11, v0, Ldev/flexy/controlcenter/TileMenu;->old:Landroid/graphics/RectF;

    iget-object v12, v0, Ldev/flexy/controlcenter/TileMenu;->goal:Landroid/graphics/RectF;

    iget-object v13, v0, Ldev/flexy/controlcenter/TileMenu;->resize:Ldev/flexy/controlcenter/TileMenu$Sp;

    iget v13, v13, Ldev/flexy/controlcenter/TileMenu$Sp;->v:F

    invoke-static {v10, v11, v12, v13}, Ldev/flexy/controlcenter/TileMenu;->lerp(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;F)V

    .line 533
    iget-object v10, v0, Ldev/flexy/controlcenter/TileMenu;->to:Landroid/graphics/RectF;

    iget-object v11, v0, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    invoke-virtual {v10, v11}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 534
    iget-object v10, v0, Ldev/flexy/controlcenter/TileMenu;->sTop:Ldev/flexy/controlcenter/TileMenu$Sp;

    const/high16 v11, 0x3e800000    # 0.25f

    const v12, 0x3f4ccccd    # 0.8f

    invoke-virtual {v10, v3, v11, v12}, Ldev/flexy/controlcenter/TileMenu$Sp;->step(FFF)Z

    move-result v10

    or-int/2addr v5, v10

    .line 535
    iget-object v10, v0, Ldev/flexy/controlcenter/TileMenu;->sBottom:Ldev/flexy/controlcenter/TileMenu$Sp;

    invoke-virtual {v10, v3, v11, v12}, Ldev/flexy/controlcenter/TileMenu$Sp;->step(FFF)Z

    move-result v10

    or-int/2addr v5, v10

    .line 536
    iget-object v10, v0, Ldev/flexy/controlcenter/TileMenu;->sSide:Ldev/flexy/controlcenter/TileMenu$Sp;

    invoke-virtual {v10, v3, v11, v12}, Ldev/flexy/controlcenter/TileMenu$Sp;->step(FFF)Z

    move-result v10

    or-int/2addr v5, v10

    .line 537
    iget-object v10, v0, Ldev/flexy/controlcenter/TileMenu;->pillY:Ldev/flexy/controlcenter/TileMenu$Sp;

    const v11, 0x3e4ccccd    # 0.2f

    const v12, 0x3f666666    # 0.9f

    invoke-virtual {v10, v3, v11, v12}, Ldev/flexy/controlcenter/TileMenu$Sp;->step(FFF)Z

    move-result v10

    or-int/2addr v5, v10

    .line 538
    iget-object v10, v0, Ldev/flexy/controlcenter/TileMenu;->pillH:Ldev/flexy/controlcenter/TileMenu$Sp;

    invoke-virtual {v10, v3, v11, v12}, Ldev/flexy/controlcenter/TileMenu$Sp;->step(FFF)Z

    move-result v10

    or-int/2addr v5, v10

    .line 539
    iget-object v10, v0, Ldev/flexy/controlcenter/TileMenu;->pillA:Ldev/flexy/controlcenter/TileMenu$Sp;

    const v11, 0x3e19999a    # 0.15f

    invoke-virtual {v10, v3, v11, v6}, Ldev/flexy/controlcenter/TileMenu$Sp;->step(FFF)Z

    move-result v10

    or-int/2addr v5, v10

    .line 540
    invoke-virtual/range {p1 .. p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v10

    const v12, 0x3f88d4fe    # 1.069f

    mul-float/2addr v10, v12

    iget v12, v0, Ldev/flexy/controlcenter/TileMenu;->kk:F

    mul-float/2addr v10, v12

    .line 541
    iget-object v12, v0, Ldev/flexy/controlcenter/TileMenu;->cur:Landroid/graphics/RectF;

    iget-object v13, v0, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget v13, v13, Landroid/graphics/RectF;->left:F

    iget-object v14, v0, Ldev/flexy/controlcenter/TileMenu;->sSide:Ldev/flexy/controlcenter/TileMenu$Sp;

    iget v14, v14, Ldev/flexy/controlcenter/TileMenu$Sp;->v:F

    mul-float/2addr v14, v10

    add-float/2addr v13, v14

    iget-object v14, v0, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget v14, v14, Landroid/graphics/RectF;->top:F

    iget-object v15, v0, Ldev/flexy/controlcenter/TileMenu;->sTop:Ldev/flexy/controlcenter/TileMenu$Sp;

    iget v15, v15, Ldev/flexy/controlcenter/TileMenu$Sp;->v:F

    mul-float/2addr v15, v10

    add-float/2addr v14, v15

    iget-object v15, v0, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget v15, v15, Landroid/graphics/RectF;->right:F

    iget-object v8, v0, Ldev/flexy/controlcenter/TileMenu;->sSide:Ldev/flexy/controlcenter/TileMenu$Sp;

    iget v8, v8, Ldev/flexy/controlcenter/TileMenu$Sp;->v:F

    mul-float/2addr v8, v10

    sub-float/2addr v15, v8

    iget-object v8, v0, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->bottom:F

    iget-object v9, v0, Ldev/flexy/controlcenter/TileMenu;->sBottom:Ldev/flexy/controlcenter/TileMenu$Sp;

    iget v9, v9, Ldev/flexy/controlcenter/TileMenu$Sp;->v:F

    mul-float/2addr v9, v10

    add-float/2addr v8, v9

    invoke-virtual {v12, v13, v14, v15, v8}, Landroid/graphics/RectF;->set(FFFF)V

    .line 542
    const v8, 0x41eea3d7    # 29.83f

    invoke-virtual/range {p1 .. p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v1

    mul-float/2addr v1, v8

    iget v8, v0, Ldev/flexy/controlcenter/TileMenu;->kk:F

    mul-float/2addr v1, v8

    .line 543
    iget-boolean v8, v0, Ldev/flexy/controlcenter/TileMenu;->closing:Z

    const v9, 0x3d889a02    # 0.0667f

    const/high16 v10, 0x41600000    # 14.0f

    if-nez v8, :cond_21f

    .line 544
    iget v1, v0, Ldev/flexy/controlcenter/TileMenu;->openT:F

    add-float/2addr v1, v3

    iput v1, v0, Ldev/flexy/controlcenter/TileMenu;->openT:F

    .line 545
    iget v1, v0, Ldev/flexy/controlcenter/TileMenu;->openT:F

    .line 546
    cmpg-float v3, v1, v2

    const/high16 v8, 0x40000000    # 2.0f

    if-gez v3, :cond_12e

    .line 547
    div-float/2addr v1, v2

    invoke-static {v1}, Ldev/flexy/controlcenter/TileMenu;->smooth(F)F

    move-result v1

    .line 548
    iget-object v2, v0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget-object v7, v0, Ldev/flexy/controlcenter/TileMenu;->from:Landroid/graphics/RectF;

    iget-object v9, v0, Ldev/flexy/controlcenter/TileMenu;->sqz:Landroid/graphics/RectF;

    invoke-static {v2, v7, v9, v1}, Ldev/flexy/controlcenter/TileMenu;->lerp(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;F)V

    .line 549
    iget v2, v0, Ldev/flexy/controlcenter/TileMenu;->fromRadius:F

    iget-object v7, v0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    invoke-virtual {v7}, Landroid/graphics/RectF;->width()F

    move-result v7

    iget-object v9, v0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    invoke-virtual {v9}, Landroid/graphics/RectF;->height()F

    move-result v9

    invoke-static {v7, v9}, Ljava/lang/Math;->min(FF)F

    move-result v7

    div-float/2addr v7, v8

    invoke-static {v2, v7, v1}, Ldev/flexy/controlcenter/TileMenu;->lerp(FFF)F

    move-result v2

    iput v2, v0, Ldev/flexy/controlcenter/TileMenu;->radius:F

    .line 550
    iput v4, v0, Ldev/flexy/controlcenter/TileMenu;->menuA:F

    .line 551
    iput v6, v0, Ldev/flexy/controlcenter/TileMenu;->ghostA:F

    .line 552
    mul-float/2addr v1, v10

    iput v1, v0, Ldev/flexy/controlcenter/TileMenu;->blurPt:F

    .line 553
    iget-object v1, v0, Ldev/flexy/controlcenter/TileMenu;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    iput v4, v1, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    .line 554
    goto/16 :goto_20c

    .line 555
    :cond_12e
    sub-float/2addr v1, v2

    .line 556
    invoke-static {v1}, Ldev/flexy/controlcenter/TileMenu;->spring(F)F

    move-result v2

    .line 557
    iget-object v12, v0, Ldev/flexy/controlcenter/TileMenu;->rest:Landroid/graphics/RectF;

    invoke-virtual {v12}, Landroid/graphics/RectF;->height()F

    move-result v12

    const v13, 0x3e28f5c3    # 0.165f

    mul-float/2addr v12, v13

    const v13, 0x3d8f5c29    # 0.07f

    div-float v13, v1, v13

    const/high16 v14, 0x3fc00000    # 1.5f

    invoke-static {v13, v14}, Ldev/flexy/controlcenter/TileMenu;->bump(FF)F

    move-result v13

    mul-float/2addr v12, v13

    .line 558
    iget-object v13, v0, Ldev/flexy/controlcenter/TileMenu;->rest:Landroid/graphics/RectF;

    invoke-virtual {v13}, Landroid/graphics/RectF;->height()F

    move-result v13

    mul-float/2addr v13, v7

    const v7, 0x3d086595    # 0.0333f

    div-float v7, v1, v7

    const v14, 0x3f333333    # 0.7f

    invoke-static {v7, v14}, Ldev/flexy/controlcenter/TileMenu;->bump(FF)F

    move-result v7

    mul-float/2addr v13, v7

    .line 559
    iget-object v7, v0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget-object v14, v0, Ldev/flexy/controlcenter/TileMenu;->sqz:Landroid/graphics/RectF;

    iget v14, v14, Landroid/graphics/RectF;->left:F

    iget-object v15, v0, Ldev/flexy/controlcenter/TileMenu;->cur:Landroid/graphics/RectF;

    iget v15, v15, Landroid/graphics/RectF;->left:F

    invoke-static {v14, v15, v2}, Ldev/flexy/controlcenter/TileMenu;->lerp(FFF)F

    move-result v14

    iget-object v15, v0, Ldev/flexy/controlcenter/TileMenu;->sqz:Landroid/graphics/RectF;

    iget v15, v15, Landroid/graphics/RectF;->top:F

    iget-object v4, v0, Ldev/flexy/controlcenter/TileMenu;->cur:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    invoke-static {v15, v4, v2}, Ldev/flexy/controlcenter/TileMenu;->lerp(FFF)F

    move-result v4

    sub-float/2addr v4, v12

    div-float/2addr v13, v8

    add-float/2addr v4, v13

    iget-object v15, v0, Ldev/flexy/controlcenter/TileMenu;->sqz:Landroid/graphics/RectF;

    iget v15, v15, Landroid/graphics/RectF;->right:F

    iget-object v10, v0, Ldev/flexy/controlcenter/TileMenu;->cur:Landroid/graphics/RectF;

    iget v10, v10, Landroid/graphics/RectF;->right:F

    .line 560
    invoke-static {v15, v10, v2}, Ldev/flexy/controlcenter/TileMenu;->lerp(FFF)F

    move-result v10

    iget-object v15, v0, Ldev/flexy/controlcenter/TileMenu;->sqz:Landroid/graphics/RectF;

    iget v15, v15, Landroid/graphics/RectF;->bottom:F

    iget-object v6, v0, Ldev/flexy/controlcenter/TileMenu;->cur:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->bottom:F

    invoke-static {v15, v6, v2}, Ldev/flexy/controlcenter/TileMenu;->lerp(FFF)F

    move-result v6

    sub-float/2addr v6, v12

    sub-float/2addr v6, v13

    .line 559
    invoke-virtual {v7, v14, v4, v10, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 561
    iget-object v4, v0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->width()F

    move-result v4

    iget-object v6, v0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->height()F

    move-result v6

    invoke-static {v4, v6}, Ljava/lang/Math;->min(FF)F

    move-result v4

    div-float/2addr v4, v8

    .line 562
    iget v6, v0, Ldev/flexy/controlcenter/TileMenu;->toRadius:F

    const v7, 0x3e083127    # 0.133f

    sub-float v7, v1, v7

    div-float/2addr v7, v11

    invoke-static {v7}, Ldev/flexy/controlcenter/TileMenu;->smooth(F)F

    move-result v7

    invoke-static {v4, v6, v7}, Ldev/flexy/controlcenter/TileMenu;->lerp(FFF)F

    move-result v4

    iput v4, v0, Ldev/flexy/controlcenter/TileMenu;->radius:F

    .line 563
    const v4, 0x3c88ce70    # 0.0167f

    sub-float v4, v1, v4

    const v6, 0x3dcccccd    # 0.1f

    div-float/2addr v4, v6

    invoke-static {v4}, Ldev/flexy/controlcenter/TileMenu;->smooth(F)F

    move-result v4

    iput v4, v0, Ldev/flexy/controlcenter/TileMenu;->menuA:F

    .line 564
    div-float v4, v1, v9

    invoke-static {v4}, Ldev/flexy/controlcenter/TileMenu;->smooth(F)F

    move-result v4

    const/high16 v6, 0x3f800000    # 1.0f

    sub-float v4, v6, v4

    iput v4, v0, Ldev/flexy/controlcenter/TileMenu;->ghostA:F

    .line 565
    const v4, 0x3e6e978d    # 0.233f

    div-float v4, v1, v4

    invoke-static {v4}, Ldev/flexy/controlcenter/TileMenu;->smooth(F)F

    move-result v4

    sub-float v4, v6, v4

    const/high16 v7, 0x41600000    # 14.0f

    mul-float/2addr v4, v7

    iput v4, v0, Ldev/flexy/controlcenter/TileMenu;->blurPt:F

    .line 566
    iget-object v4, v0, Ldev/flexy/controlcenter/TileMenu;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    const/4 v7, 0x0

    invoke-static {v7, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-static {v6, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    iput v2, v4, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    .line 567
    const v2, 0x3f19999a    # 0.6f

    cmpg-float v1, v1, v2

    if-gez v1, :cond_1fb

    .line 568
    const/4 v5, 0x1

    goto :goto_20c

    .line 570
    :cond_1fb
    iget-object v1, v0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget-object v2, v0, Ldev/flexy/controlcenter/TileMenu;->cur:Landroid/graphics/RectF;

    invoke-virtual {v1, v2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 571
    iget v1, v0, Ldev/flexy/controlcenter/TileMenu;->toRadius:F

    iput v1, v0, Ldev/flexy/controlcenter/TileMenu;->radius:F

    .line 572
    iget-object v1, v0, Ldev/flexy/controlcenter/TileMenu;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    const/high16 v2, 0x3f800000    # 1.0f

    iput v2, v1, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    .line 575
    :goto_20c
    if-gez v3, :cond_210

    const/4 v1, 0x1

    goto :goto_211

    :cond_210
    const/4 v1, 0x0

    :goto_211
    or-int/2addr v1, v5

    .line 576
    const/high16 v2, 0x3f800000    # 1.0f

    iput v2, v0, Ldev/flexy/controlcenter/TileMenu;->glassA:F

    .line 577
    const/4 v2, 0x0

    iput-boolean v2, v0, Ldev/flexy/controlcenter/TileMenu;->handing:Z

    .line 578
    move v3, v1

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v4, 0x0

    goto/16 :goto_323

    .line 579
    :cond_21f
    iget v4, v0, Ldev/flexy/controlcenter/TileMenu;->closeT:F

    const/4 v5, 0x0

    cmpg-float v4, v4, v5

    if-gez v4, :cond_23f

    .line 580
    iput v5, v0, Ldev/flexy/controlcenter/TileMenu;->closeT:F

    .line 581
    iget-object v3, v0, Ldev/flexy/controlcenter/TileMenu;->closeFrom:Landroid/graphics/RectF;

    iget-object v4, v0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    invoke-virtual {v3, v4}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 582
    iget v3, v0, Ldev/flexy/controlcenter/TileMenu;->radius:F

    iput v3, v0, Ldev/flexy/controlcenter/TileMenu;->closeFromR:F

    .line 583
    const/4 v3, 0x0

    iput-boolean v3, v0, Ldev/flexy/controlcenter/TileMenu;->finger:Z

    .line 584
    const/4 v3, 0x0

    iput-object v3, v0, Ldev/flexy/controlcenter/TileMenu;->hit:Ldev/flexy/controlcenter/TileMenu$R;

    .line 585
    iget-object v3, v0, Ldev/flexy/controlcenter/TileMenu;->pillA:Ldev/flexy/controlcenter/TileMenu$Sp;

    const/4 v4, 0x0

    iput v4, v3, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    goto :goto_244

    .line 587
    :cond_23f
    iget v4, v0, Ldev/flexy/controlcenter/TileMenu;->closeT:F

    add-float/2addr v4, v3

    iput v4, v0, Ldev/flexy/controlcenter/TileMenu;->closeT:F

    .line 589
    :goto_244
    iget v3, v0, Ldev/flexy/controlcenter/TileMenu;->closeT:F

    .line 590
    nop

    .line 591
    div-float v4, v3, v9

    invoke-static {v4}, Ldev/flexy/controlcenter/TileMenu;->smooth(F)F

    move-result v4

    const/high16 v5, 0x3f800000    # 1.0f

    sub-float v6, v5, v4

    iput v6, v0, Ldev/flexy/controlcenter/TileMenu;->menuA:F

    .line 592
    sub-float v4, v3, v2

    const v5, 0x3daa9931    # 0.0833f

    div-float/2addr v4, v5

    invoke-static {v4}, Ldev/flexy/controlcenter/TileMenu;->smooth(F)F

    move-result v4

    iput v4, v0, Ldev/flexy/controlcenter/TileMenu;->ghostA:F

    .line 593
    const v4, 0x3e3b645a    # 0.183f

    cmpg-float v5, v3, v4

    const/high16 v6, 0x3f000000    # 0.5f

    const/high16 v8, 0x3ec00000    # 0.375f

    if-gez v5, :cond_2ab

    .line 594
    div-float v1, v3, v4

    invoke-static {v1}, Ldev/flexy/controlcenter/TileMenu;->smooth(F)F

    move-result v1

    .line 595
    iget-object v4, v0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget-object v5, v0, Ldev/flexy/controlcenter/TileMenu;->closeFrom:Landroid/graphics/RectF;

    iget-object v7, v0, Ldev/flexy/controlcenter/TileMenu;->sqz:Landroid/graphics/RectF;

    invoke-static {v4, v5, v7, v1}, Ldev/flexy/controlcenter/TileMenu;->lerp(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;F)V

    .line 596
    iget v4, v0, Ldev/flexy/controlcenter/TileMenu;->closeFromR:F

    iget-object v5, v0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->width()F

    move-result v5

    iget-object v7, v0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    invoke-virtual {v7}, Landroid/graphics/RectF;->height()F

    move-result v7

    invoke-static {v5, v7}, Ljava/lang/Math;->min(FF)F

    move-result v5

    mul-float/2addr v5, v8

    invoke-static {v4, v5, v1}, Ldev/flexy/controlcenter/TileMenu;->lerp(FFF)F

    move-result v1

    iput v1, v0, Ldev/flexy/controlcenter/TileMenu;->radius:F

    .line 597
    div-float/2addr v3, v2

    invoke-static {v3}, Ldev/flexy/controlcenter/TileMenu;->smooth(F)F

    move-result v1

    const/high16 v2, 0x41600000    # 14.0f

    mul-float/2addr v1, v2

    iput v1, v0, Ldev/flexy/controlcenter/TileMenu;->blurPt:F

    .line 598
    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, v0, Ldev/flexy/controlcenter/TileMenu;->glassA:F

    .line 599
    const/4 v1, 0x0

    iput-boolean v1, v0, Ldev/flexy/controlcenter/TileMenu;->handing:Z

    .line 600
    iget-object v1, v0, Ldev/flexy/controlcenter/TileMenu;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    iput v6, v1, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    .line 601
    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v4, 0x0

    goto :goto_31e

    :cond_2ab
    const v2, 0x3eb9db23    # 0.363f

    cmpg-float v2, v3, v2

    if-gez v2, :cond_2ec

    .line 602
    sub-float/2addr v3, v4

    div-float v2, v3, v7

    invoke-static {v2}, Ldev/flexy/controlcenter/TileMenu;->smooth(F)F

    move-result v2

    .line 603
    iget-object v4, v0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget-object v5, v0, Ldev/flexy/controlcenter/TileMenu;->sqz:Landroid/graphics/RectF;

    iget-object v7, v0, Ldev/flexy/controlcenter/TileMenu;->rest:Landroid/graphics/RectF;

    invoke-static {v4, v5, v7, v2}, Ldev/flexy/controlcenter/TileMenu;->lerp(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;F)V

    .line 604
    iget-object v4, v0, Ldev/flexy/controlcenter/TileMenu;->sqz:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->width()F

    move-result v4

    mul-float/2addr v4, v8

    invoke-static {v4, v1, v2}, Ldev/flexy/controlcenter/TileMenu;->lerp(FFF)F

    move-result v1

    iput v1, v0, Ldev/flexy/controlcenter/TileMenu;->radius:F

    .line 605
    const v1, 0x3df5c28f    # 0.12f

    div-float/2addr v3, v1

    invoke-static {v3}, Ldev/flexy/controlcenter/TileMenu;->smooth(F)F

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float v1, v2, v1

    const/high16 v3, 0x41600000    # 14.0f

    mul-float/2addr v1, v3

    iput v1, v0, Ldev/flexy/controlcenter/TileMenu;->blurPt:F

    .line 606
    iput v2, v0, Ldev/flexy/controlcenter/TileMenu;->glassA:F

    .line 607
    const/4 v2, 0x0

    iput-boolean v2, v0, Ldev/flexy/controlcenter/TileMenu;->handing:Z

    .line 608
    iget-object v1, v0, Ldev/flexy/controlcenter/TileMenu;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    iput v6, v1, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    .line 609
    const/4 v1, 0x1

    const/4 v4, 0x0

    goto :goto_31e

    .line 610
    :cond_2ec
    const/4 v2, 0x0

    sub-float/2addr v3, v4

    sub-float/2addr v3, v7

    const v4, 0x3da3d70a    # 0.08f

    div-float/2addr v3, v4

    invoke-static {v3}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v3

    .line 611
    iget-object v4, v0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget-object v5, v0, Ldev/flexy/controlcenter/TileMenu;->rest:Landroid/graphics/RectF;

    invoke-virtual {v4, v5}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 612
    iput v1, v0, Ldev/flexy/controlcenter/TileMenu;->radius:F

    .line 613
    const/4 v1, 0x0

    iput v1, v0, Ldev/flexy/controlcenter/TileMenu;->blurPt:F

    .line 614
    const/4 v1, 0x1

    iput-boolean v1, v0, Ldev/flexy/controlcenter/TileMenu;->handing:Z

    .line 615
    const/high16 v4, 0x3f800000    # 1.0f

    sub-float v6, v4, v3

    iput v6, v0, Ldev/flexy/controlcenter/TileMenu;->glassA:F

    .line 616
    iget-object v5, v0, Ldev/flexy/controlcenter/TileMenu;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    const/high16 v7, 0x40400000    # 3.0f

    div-float/2addr v6, v7

    iput v6, v5, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    .line 617
    cmpl-float v3, v3, v4

    if-ltz v3, :cond_31d

    .line 618
    iget-object v3, v0, Ldev/flexy/controlcenter/TileMenu;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    const/4 v4, 0x0

    iput v4, v3, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    goto :goto_31e

    .line 617
    :cond_31d
    const/4 v4, 0x0

    .line 621
    :goto_31e
    iget-object v3, v0, Ldev/flexy/controlcenter/TileMenu;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    iput v4, v3, Ldev/flexy/controlcenter/Glass$Spring;->velocity:F

    move v3, v1

    .line 623
    :goto_323
    iget-object v5, v0, Ldev/flexy/controlcenter/TileMenu;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    iput v4, v5, Ldev/flexy/controlcenter/Glass$Spring;->velocity:F

    .line 624
    if-nez v3, :cond_334

    iget-boolean v3, v0, Ldev/flexy/controlcenter/TileMenu;->spinning:Z

    if-nez v3, :cond_334

    iget-boolean v0, v0, Ldev/flexy/controlcenter/TileMenu;->closing:Z

    if-eqz v0, :cond_332

    goto :goto_334

    :cond_332
    move v8, v2

    goto :goto_335

    :cond_334
    :goto_334
    move v8, v1

    :goto_335
    return v8
.end method
