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

.field static final BT_MAX:I = 0x5

.field static final CHECK_SHIFT:F = 17.0f

.field static final CHECK_X:F = 21.0f

.field static final CORNER_FROM:F = 0.133f

.field static final CORNER_TIME:F = 0.15f

.field static final C_FADE:F = 0.04f

.field static final C_GROW:F = 0.1f

.field static final C_HAND:F = 0.05f

.field static final C_QUICK:F = 0.12f

.field static final C_SHRINK:F = 0.1f

.field static final DIM:I = 0x73ffffff

.field static final DISC:F = 40.0f

.field static final DISC_AT:F = 35.0f

.field static final DISC_OFF:I = 0x28ffffff

.field static final FLAT:F = 0.11f

.field static final FLAT_T:F = 0.05f

.field static final HOP:F = 0.11f

.field static final HOP_T:F = 0.09f

.field static final ICON:F = 26.75f

.field static final ICON_TEXT:F = 48.5f

.field static final K:F = 1.069f

.field static final LENS_A:F = 20.0f

.field static final LENS_H:F = 12.0f

.field static final LENS_RIM:F = 0.5f

.field static final LINE:I = 0x1affffff

.field static final MAX_H_SHARE:F = 0.62f

.field static final MAX_W:F = 260.0f

.field static final MID:F = 17.75f

.field static final MIN_W:F = 217.5f

.field static final OUT:F = 3.0f

.field static final PAD_BOTTOM:F = 7.75f

.field static final PAD_TOP:F = 7.5f

.field private static final PENDING:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ldev/flexy/controlcenter/TileMenu;",
            ">;"
        }
    .end annotation
.end field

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

.field static final UNDER_CLOSE:F = 0.95f

.field static final UNDER_OPEN:F = 0.35f

.field static final UNDER_OPEN_BLUR:F = 3.0f

.field static final X_CHECK:F = 32.5f

.field static final X_PLAIN:F = 19.0f

.field private static backStart:F

.field private static deferring:Z

.field private static frame:Landroid/graphics/RenderNode;

.field private static lensBroken:Z

.field private static wanted:I


# instance fields
.field private anyCheck:Z

.field private final base:Landroid/graphics/RectF;

.field private blurPt:F

.field private built:I

.field private final closeFrom:Landroid/graphics/RectF;

.field private closeFromR:F

.field private closeT:F

.field private final cur:Landroid/graphics/RectF;

.field private drawA:F

.field private finger:Z

.field private ghostA:F

.field private glassA:F

.field private final goal:Landroid/graphics/RectF;

.field private hPt:F

.field private handing:Z

.field private hit:Ldev/flexy/controlcenter/TileMenu$R;

.field private final id:Ljava/lang/String;

.field private final inside:Ldev/flexy/controlcenter/GlassPaint$Backdrop;

.field private kk:F

.field private laid:Z

.field private lastAlpha:F

.field private lens:Ldev/flexy/controlcenter/GlassPaint;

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

.field private final mixed:Ldev/flexy/controlcenter/Glass$Look;

.field private final model:Ldev/flexy/controlcenter/ConnMenu$Model;

.field private node:Landroid/graphics/RenderNode;

.field private final old:Landroid/graphics/RectF;

.field private openT:F

.field private opener:Ljava/lang/Runnable;

.field private page:Z

.field private final path:Landroid/graphics/Path;

.field private final pill:Landroid/graphics/RectF;

.field private final pillA:Ldev/flexy/controlcenter/TileMenu$Sp;

.field private final pillH:Ldev/flexy/controlcenter/TileMenu$Sp;

.field private final pillY:Ldev/flexy/controlcenter/TileMenu$Sp;

.field private quick:Z

.field private final resize:Ldev/flexy/controlcenter/TileMenu$Sp;

.field private final rest:Landroid/graphics/RectF;

.field private final sBottom:Ldev/flexy/controlcenter/TileMenu$Sp;

.field private final sSide:Ldev/flexy/controlcenter/TileMenu$Sp;

.field private final sTop:Ldev/flexy/controlcenter/TileMenu$Sp;

.field private spinning:Z

.field private final sqz:Landroid/graphics/RectF;

.field private final tmp:Landroid/graphics/RectF;

.field private under:Landroid/graphics/RenderNode;

.field private underA:F

.field private underBlur:F

.field private underNow:F

.field private view:Ldev/flexy/controlcenter/CCView;

.field private wPt:F

.field private wide:Z

.field private final zm:F


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 149
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/TileMenu;->PENDING:Ljava/util/ArrayList;

    .line 182
    invoke-static {}, Ldev/flexy/controlcenter/TileMenu;->stroke()Landroid/graphics/Paint;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/TileMenu;->STROKE:Landroid/graphics/Paint;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Ldev/flexy/controlcenter/ConnMenu$Model;)V
    .registers 7

    .line 249
    invoke-direct {p0, p2}, Ldev/flexy/controlcenter/ConnMenu;-><init>(Ldev/flexy/controlcenter/ConnMenu$Model;)V

    .line 122
    const/high16 v0, -0x80000000

    iput v0, p0, Ldev/flexy/controlcenter/TileMenu;->built:I

    .line 123
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    .line 127
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Ldev/flexy/controlcenter/TileMenu;->kk:F

    .line 132
    iput v0, p0, Ldev/flexy/controlcenter/TileMenu;->lastAlpha:F

    .line 133
    new-instance v1, Ldev/flexy/controlcenter/Glass$Look;

    invoke-direct {v1}, Ldev/flexy/controlcenter/Glass$Look;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->mixed:Ldev/flexy/controlcenter/Glass$Look;

    .line 136
    iput v0, p0, Ldev/flexy/controlcenter/TileMenu;->drawA:F

    .line 139
    new-instance v1, Ldev/flexy/controlcenter/TileMenu$1;

    invoke-direct {v1, p0}, Ldev/flexy/controlcenter/TileMenu$1;-><init>(Ldev/flexy/controlcenter/TileMenu;)V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->inside:Ldev/flexy/controlcenter/GlassPaint$Backdrop;

    .line 151
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->rest:Landroid/graphics/RectF;

    .line 152
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->sqz:Landroid/graphics/RectF;

    .line 153
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    .line 154
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->goal:Landroid/graphics/RectF;

    .line 155
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->old:Landroid/graphics/RectF;

    .line 156
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->cur:Landroid/graphics/RectF;

    .line 157
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->closeFrom:Landroid/graphics/RectF;

    .line 158
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->tmp:Landroid/graphics/RectF;

    .line 161
    const/high16 v1, -0x40800000    # -1.0f

    iput v1, p0, Ldev/flexy/controlcenter/TileMenu;->closeT:F

    .line 163
    iput v0, p0, Ldev/flexy/controlcenter/TileMenu;->glassA:F

    .line 165
    iput v0, p0, Ldev/flexy/controlcenter/TileMenu;->ghostA:F

    .line 168
    new-instance v1, Ldev/flexy/controlcenter/TileMenu$Sp;

    invoke-direct {v1, v0}, Ldev/flexy/controlcenter/TileMenu$Sp;-><init>(F)V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->resize:Ldev/flexy/controlcenter/TileMenu$Sp;

    .line 169
    new-instance v1, Ldev/flexy/controlcenter/TileMenu$Sp;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Ldev/flexy/controlcenter/TileMenu$Sp;-><init>(F)V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->pillY:Ldev/flexy/controlcenter/TileMenu$Sp;

    .line 170
    new-instance v1, Ldev/flexy/controlcenter/TileMenu$Sp;

    const/high16 v3, 0x41f00000    # 30.0f

    invoke-direct {v1, v3}, Ldev/flexy/controlcenter/TileMenu$Sp;-><init>(F)V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->pillH:Ldev/flexy/controlcenter/TileMenu$Sp;

    .line 171
    new-instance v1, Ldev/flexy/controlcenter/TileMenu$Sp;

    invoke-direct {v1, v2}, Ldev/flexy/controlcenter/TileMenu$Sp;-><init>(F)V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->pillA:Ldev/flexy/controlcenter/TileMenu$Sp;

    .line 172
    new-instance v1, Ldev/flexy/controlcenter/TileMenu$Sp;

    invoke-direct {v1, v2}, Ldev/flexy/controlcenter/TileMenu$Sp;-><init>(F)V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->sTop:Ldev/flexy/controlcenter/TileMenu$Sp;

    .line 173
    new-instance v1, Ldev/flexy/controlcenter/TileMenu$Sp;

    invoke-direct {v1, v2}, Ldev/flexy/controlcenter/TileMenu$Sp;-><init>(F)V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->sBottom:Ldev/flexy/controlcenter/TileMenu$Sp;

    .line 174
    new-instance v1, Ldev/flexy/controlcenter/TileMenu$Sp;

    invoke-direct {v1, v2}, Ldev/flexy/controlcenter/TileMenu$Sp;-><init>(F)V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->sSide:Ldev/flexy/controlcenter/TileMenu$Sp;

    .line 180
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->path:Landroid/graphics/Path;

    .line 181
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->pill:Landroid/graphics/RectF;

    .line 250
    iput-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->id:Ljava/lang/String;

    .line 251
    iput-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->model:Ldev/flexy/controlcenter/ConnMenu$Model;

    .line 252
    iput v0, p0, Ldev/flexy/controlcenter/TileMenu;->zm:F

    .line 253
    return-void
.end method

.method static synthetic access$000(Ldev/flexy/controlcenter/TileMenu;Landroid/graphics/Canvas;)V
    .registers 2

    .line 45
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/TileMenu;->drawInside(Landroid/graphics/Canvas;)V

    return-void
.end method

.method static backStart()F
    .registers 1

    .line 303
    sget v0, Ldev/flexy/controlcenter/TileMenu;->backStart:F

    return v0
.end method

.method private static bump(FF)F
    .registers 6

    .line 679
    const/4 v0, 0x0

    cmpg-float v1, p0, v0

    if-gtz v1, :cond_6

    .line 680
    return v0

    .line 682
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

    .line 1147
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 1148
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->path:Landroid/graphics/Path;

    const/high16 v1, 0x40880000    # 4.25f

    mul-float/2addr v1, p4

    sub-float v2, p2, v1

    const v3, 0x3eb33333    # 0.35f

    mul-float/2addr v3, p4

    add-float/2addr v3, p3

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1149
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->path:Landroid/graphics/Path;

    const v2, 0x3f933333    # 1.15f

    mul-float/2addr v2, p4

    sub-float v2, p2, v2

    const v3, 0x405ccccd    # 3.45f

    mul-float/2addr v3, p4

    add-float/2addr v3, p3

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1150
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->path:Landroid/graphics/Path;

    add-float/2addr p2, v1

    const v1, 0x40766666    # 3.85f

    mul-float/2addr v1, p4

    sub-float/2addr p3, v1

    invoke-virtual {v0, p2, p3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1151
    sget-object p2, Ldev/flexy/controlcenter/TileMenu;->STROKE:Landroid/graphics/Paint;

    invoke-virtual {p2, p5}, Landroid/graphics/Paint;->setColor(I)V

    .line 1152
    sget-object p2, Ldev/flexy/controlcenter/TileMenu;->STROKE:Landroid/graphics/Paint;

    const/high16 p3, 0x3fe00000    # 1.75f

    mul-float/2addr p4, p3

    invoke-virtual {p2, p4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1153
    iget-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->path:Landroid/graphics/Path;

    sget-object p3, Ldev/flexy/controlcenter/TileMenu;->STROKE:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1154
    return-void
.end method

.method static drawFrame(Ldev/flexy/controlcenter/CCView;Landroid/graphics/Canvas;)V
    .registers 7

    .line 869
    sget v0, Ldev/flexy/controlcenter/TileMenu;->wanted:I

    .line 870
    const/4 v1, 0x0

    sput v1, Ldev/flexy/controlcenter/TileMenu;->wanted:I

    .line 871
    if-lez v0, :cond_a5

    sget-boolean v0, Ldev/flexy/controlcenter/TileMenu;->lensBroken:Z

    if-nez v0, :cond_a5

    invoke-virtual {p1}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v0

    if-eqz v0, :cond_a5

    invoke-static {}, Ldev/flexy/controlcenter/GlassPaint;->live()Z

    move-result v0

    if-nez v0, :cond_19

    goto/16 :goto_a5

    .line 875
    :cond_19
    sget-object v0, Ldev/flexy/controlcenter/TileMenu;->PENDING:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 876
    nop

    .line 878
    const/4 v0, 0x1

    :try_start_20
    sget-object v2, Ldev/flexy/controlcenter/TileMenu;->frame:Landroid/graphics/RenderNode;

    if-nez v2, :cond_2d

    .line 879
    new-instance v2, Landroid/graphics/RenderNode;

    const-string v3, "cc-under-tile-menu"

    invoke-direct {v2, v3}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    sput-object v2, Ldev/flexy/controlcenter/TileMenu;->frame:Landroid/graphics/RenderNode;

    .line 881
    :cond_2d
    sget-object v2, Ldev/flexy/controlcenter/TileMenu;->frame:Landroid/graphics/RenderNode;

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getWidth()I

    move-result v3

    invoke-static {v0, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getHeight()I

    move-result v4

    invoke-static {v0, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-virtual {v2, v1, v1, v3, v4}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    .line 882
    sget-object v2, Ldev/flexy/controlcenter/TileMenu;->frame:Landroid/graphics/RenderNode;

    invoke-virtual {v2}, Landroid/graphics/RenderNode;->beginRecording()Landroid/graphics/RecordingCanvas;

    move-result-object v2

    .line 883
    sput-boolean v0, Ldev/flexy/controlcenter/TileMenu;->deferring:Z
    :try_end_4a
    .catchall {:try_start_20 .. :try_end_4a} :catchall_68

    .line 885
    :try_start_4a
    invoke-virtual {p0, v2}, Ldev/flexy/controlcenter/CCView;->drawSafely(Landroid/graphics/Canvas;)V
    :try_end_4d
    .catchall {:try_start_4a .. :try_end_4d} :catchall_5f

    .line 887
    :try_start_4d
    sput-boolean v1, Ldev/flexy/controlcenter/TileMenu;->deferring:Z

    .line 888
    sget-object v2, Ldev/flexy/controlcenter/TileMenu;->frame:Landroid/graphics/RenderNode;

    invoke-virtual {v2}, Landroid/graphics/RenderNode;->endRecording()V
    :try_end_54
    .catchall {:try_start_4d .. :try_end_54} :catchall_68

    .line 889
    nop

    .line 890
    nop

    .line 891
    :try_start_56
    sget-object v1, Ldev/flexy/controlcenter/TileMenu;->frame:Landroid/graphics/RenderNode;

    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V
    :try_end_5b
    .catchall {:try_start_56 .. :try_end_5b} :catchall_5c

    .line 900
    goto :goto_7b

    .line 892
    :catchall_5c
    move-exception v2

    move v1, v0

    goto :goto_69

    .line 887
    :catchall_5f
    move-exception v2

    :try_start_60
    sput-boolean v1, Ldev/flexy/controlcenter/TileMenu;->deferring:Z

    .line 888
    sget-object v3, Ldev/flexy/controlcenter/TileMenu;->frame:Landroid/graphics/RenderNode;

    invoke-virtual {v3}, Landroid/graphics/RenderNode;->endRecording()V

    .line 889
    throw v2
    :try_end_68
    .catchall {:try_start_60 .. :try_end_68} :catchall_68

    .line 892
    :catchall_68
    move-exception v2

    .line 893
    :goto_69
    sput-boolean v0, Ldev/flexy/controlcenter/TileMenu;->lensBroken:Z

    .line 894
    const-string v3, "tile menu: inner glass"

    invoke-static {v3, v2}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 895
    if-nez v1, :cond_7b

    .line 896
    sget-object v0, Ldev/flexy/controlcenter/TileMenu;->PENDING:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 897
    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/CCView;->drawSafely(Landroid/graphics/Canvas;)V

    .line 898
    return-void

    .line 901
    :cond_7b
    :goto_7b
    new-instance v1, Ljava/util/ArrayList;

    sget-object v2, Ldev/flexy/controlcenter/TileMenu;->PENDING:Ljava/util/ArrayList;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 902
    sget-object v2, Ldev/flexy/controlcenter/TileMenu;->PENDING:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 903
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_8b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_a4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/flexy/controlcenter/TileMenu;

    .line 905
    :try_start_97
    iget v3, v2, Ldev/flexy/controlcenter/TileMenu;->drawA:F

    invoke-direct {v2, p1, p0, v3, v0}, Ldev/flexy/controlcenter/TileMenu;->drawMenu(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FZ)V
    :try_end_9c
    .catchall {:try_start_97 .. :try_end_9c} :catchall_9d

    .line 908
    goto :goto_a3

    .line 906
    :catchall_9d
    move-exception v2

    .line 907
    const-string v3, "tile menu draw"

    invoke-static {v3, v2}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 909
    :goto_a3
    goto :goto_8b

    .line 910
    :cond_a4
    return-void

    .line 872
    :cond_a5
    :goto_a5
    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/CCView;->drawSafely(Landroid/graphics/Canvas;)V

    .line 873
    return-void
.end method

.method private drawInside(Landroid/graphics/Canvas;)V
    .registers 13

    .line 1003
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->view:Ldev/flexy/controlcenter/CCView;

    .line 1004
    if-nez v0, :cond_5

    .line 1005
    return-void

    .line 1007
    :cond_5
    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->floor(D)D

    move-result-wide v1

    double-to-int v1, v1

    .line 1008
    iget-object v2, p0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->floor(D)D

    move-result-wide v2

    double-to-int v2, v2

    .line 1009
    iget-object v3, p0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v3

    double-to-int v3, v3

    .line 1010
    iget-object v4, p0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->bottom:F

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v4

    double-to-int v4, v4

    .line 1011
    sget-object v5, Ldev/flexy/controlcenter/TileMenu;->frame:Landroid/graphics/RenderNode;

    .line 1012
    iget v6, p0, Ldev/flexy/controlcenter/TileMenu;->underNow:F

    const v7, 0x3b03126f    # 0.002f

    cmpl-float v6, v6, v7

    const/high16 v8, 0x3f000000    # 0.5f

    if-lez v6, :cond_94

    if-eqz v5, :cond_94

    .line 1013
    iget-object v6, p0, Ldev/flexy/controlcenter/TileMenu;->under:Landroid/graphics/RenderNode;

    if-nez v6, :cond_49

    .line 1014
    new-instance v6, Landroid/graphics/RenderNode;

    const-string v9, "cc-tile-menu-under"

    invoke-direct {v6, v9}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    iput-object v6, p0, Ldev/flexy/controlcenter/TileMenu;->under:Landroid/graphics/RenderNode;

    .line 1016
    :cond_49
    iget-object v6, p0, Ldev/flexy/controlcenter/TileMenu;->under:Landroid/graphics/RenderNode;

    invoke-virtual {v6, v1, v2, v3, v4}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    .line 1017
    iget-object v6, p0, Ldev/flexy/controlcenter/TileMenu;->under:Landroid/graphics/RenderNode;

    invoke-virtual {v6}, Landroid/graphics/RenderNode;->beginRecording()Landroid/graphics/RecordingCanvas;

    move-result-object v6

    .line 1019
    neg-int v9, v1

    int-to-float v9, v9

    neg-int v10, v2

    int-to-float v10, v10

    :try_start_58
    invoke-virtual {v6, v9, v10}, Landroid/graphics/RecordingCanvas;->translate(FF)V

    .line 1020
    invoke-virtual {v6, v5}, Landroid/graphics/RecordingCanvas;->drawRenderNode(Landroid/graphics/RenderNode;)V
    :try_end_5e
    .catchall {:try_start_58 .. :try_end_5e} :catchall_8d

    .line 1022
    iget-object v5, p0, Ldev/flexy/controlcenter/TileMenu;->under:Landroid/graphics/RenderNode;

    invoke-virtual {v5}, Landroid/graphics/RenderNode;->endRecording()V

    .line 1023
    nop

    .line 1024
    iget v5, p0, Ldev/flexy/controlcenter/TileMenu;->underBlur:F

    invoke-virtual {v0}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v6

    mul-float/2addr v5, v6

    .line 1025
    iget-object v6, p0, Ldev/flexy/controlcenter/TileMenu;->under:Landroid/graphics/RenderNode;

    cmpl-float v9, v5, v8

    if-lez v9, :cond_78

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-static {v5, v5, v9}, Landroid/graphics/RenderEffect;->createBlurEffect(FFLandroid/graphics/Shader$TileMode;)Landroid/graphics/RenderEffect;

    move-result-object v5

    goto :goto_79

    :cond_78
    const/4 v5, 0x0

    :goto_79
    invoke-virtual {v6, v5}, Landroid/graphics/RenderNode;->setRenderEffect(Landroid/graphics/RenderEffect;)Z

    .line 1026
    iget-object v5, p0, Ldev/flexy/controlcenter/TileMenu;->under:Landroid/graphics/RenderNode;

    iget v6, p0, Ldev/flexy/controlcenter/TileMenu;->underNow:F

    invoke-static {v6}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v6

    invoke-virtual {v5, v6}, Landroid/graphics/RenderNode;->setAlpha(F)Z

    .line 1027
    iget-object v5, p0, Ldev/flexy/controlcenter/TileMenu;->under:Landroid/graphics/RenderNode;

    invoke-virtual {p1, v5}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    goto :goto_94

    .line 1022
    :catchall_8d
    move-exception p1

    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->under:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->endRecording()V

    .line 1023
    throw p1

    .line 1029
    :cond_94
    :goto_94
    iget v5, p0, Ldev/flexy/controlcenter/TileMenu;->menuA:F

    cmpg-float v5, v5, v7

    if-gtz v5, :cond_a4

    iget v5, p0, Ldev/flexy/controlcenter/TileMenu;->ghostA:F

    cmpg-float v5, v5, v7

    if-gtz v5, :cond_a4

    .line 1030
    const/4 p1, 0x0

    iput-boolean p1, p0, Ldev/flexy/controlcenter/TileMenu;->spinning:Z

    .line 1031
    return-void

    .line 1033
    :cond_a4
    iget v5, p0, Ldev/flexy/controlcenter/TileMenu;->blurPt:F

    invoke-virtual {v0}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v6

    mul-float/2addr v5, v6

    .line 1034
    cmpl-float v6, v5, v8

    if-lez v6, :cond_f1

    .line 1035
    iget-object v6, p0, Ldev/flexy/controlcenter/TileMenu;->node:Landroid/graphics/RenderNode;

    if-nez v6, :cond_bc

    .line 1036
    new-instance v6, Landroid/graphics/RenderNode;

    const-string v7, "cc-tile-menu"

    invoke-direct {v6, v7}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    iput-object v6, p0, Ldev/flexy/controlcenter/TileMenu;->node:Landroid/graphics/RenderNode;

    .line 1038
    :cond_bc
    iget-object v6, p0, Ldev/flexy/controlcenter/TileMenu;->node:Landroid/graphics/RenderNode;

    invoke-virtual {v6, v1, v2, v3, v4}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    .line 1039
    iget-object v3, p0, Ldev/flexy/controlcenter/TileMenu;->node:Landroid/graphics/RenderNode;

    invoke-virtual {v3}, Landroid/graphics/RenderNode;->beginRecording()Landroid/graphics/RecordingCanvas;

    move-result-object v3

    .line 1041
    neg-int v1, v1

    int-to-float v1, v1

    neg-int v2, v2

    int-to-float v2, v2

    :try_start_cb
    invoke-virtual {v3, v1, v2}, Landroid/graphics/RecordingCanvas;->translate(FF)V

    .line 1042
    iget v1, p0, Ldev/flexy/controlcenter/TileMenu;->drawA:F

    invoke-direct {p0, v3, v0, v1}, Ldev/flexy/controlcenter/TileMenu;->paint(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    :try_end_d3
    .catchall {:try_start_cb .. :try_end_d3} :catchall_ea

    .line 1044
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->node:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->endRecording()V

    .line 1045
    nop

    .line 1046
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->node:Landroid/graphics/RenderNode;

    sget-object v1, Landroid/graphics/Shader$TileMode;->DECAL:Landroid/graphics/Shader$TileMode;

    invoke-static {v5, v5, v1}, Landroid/graphics/RenderEffect;->createBlurEffect(FFLandroid/graphics/Shader$TileMode;)Landroid/graphics/RenderEffect;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/RenderNode;->setRenderEffect(Landroid/graphics/RenderEffect;)Z

    .line 1047
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->node:Landroid/graphics/RenderNode;

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    .line 1048
    goto :goto_f6

    .line 1044
    :catchall_ea
    move-exception p1

    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->node:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->endRecording()V

    .line 1045
    throw p1

    .line 1049
    :cond_f1
    iget v1, p0, Ldev/flexy/controlcenter/TileMenu;->drawA:F

    invoke-direct {p0, p1, v0, v1}, Ldev/flexy/controlcenter/TileMenu;->paint(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V

    .line 1051
    :goto_f6
    return-void
.end method

.method private drawMenu(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FZ)V
    .registers 22

    .line 913
    move-object/from16 v1, p0

    move-object/from16 v10, p1

    move-object/from16 v11, p2

    iget v0, v1, Ldev/flexy/controlcenter/TileMenu;->glassA:F

    mul-float v12, p3, v0

    .line 914
    const v0, 0x3b03126f    # 0.002f

    cmpg-float v2, v12, v0

    if-lez v2, :cond_1c9

    iget-object v2, v1, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    const/high16 v13, 0x3f800000    # 1.0f

    cmpg-float v2, v2, v13

    if-ltz v2, :cond_1c9

    iget-object v2, v1, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    cmpg-float v2, v2, v13

    if-gez v2, :cond_29

    goto/16 :goto_1c9

    .line 917
    :cond_29
    iget v2, v1, Ldev/flexy/controlcenter/TileMenu;->radius:F

    iget-object v3, v1, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    iget-object v4, v1, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->height()F

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v14

    .line 920
    iget-object v2, v1, Ldev/flexy/controlcenter/TileMenu;->look:Ldev/flexy/controlcenter/Glass$Look;

    if-eqz v2, :cond_49

    iget-object v2, v1, Ldev/flexy/controlcenter/TileMenu;->look:Ldev/flexy/controlcenter/Glass$Look;

    goto :goto_4b

    :cond_49
    sget-object v2, Ldev/flexy/controlcenter/CCView;->LOOK_MENU:Ldev/flexy/controlcenter/Glass$Look;

    .line 921
    :goto_4b
    nop

    .line 922
    iget-object v3, v1, Ldev/flexy/controlcenter/TileMenu;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    iget v3, v3, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    mul-float/2addr v3, v4

    invoke-static {v3}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v3

    sub-float v3, v13, v3

    .line 923
    iget-boolean v4, v1, Ldev/flexy/controlcenter/TileMenu;->closing:Z

    if-eqz v4, :cond_6e

    iget-boolean v4, v1, Ldev/flexy/controlcenter/TileMenu;->quick:Z

    if-nez v4, :cond_6e

    .line 924
    iget v4, v1, Ldev/flexy/controlcenter/TileMenu;->menuA:F

    const/high16 v5, 0x40400000    # 3.0f

    mul-float/2addr v4, v5

    invoke-static {v4}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v4

    sub-float v4, v13, v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 926
    :cond_6e
    sget-object v4, Ldev/flexy/controlcenter/ConnExpanded;->TILE_LOOK:Ldev/flexy/controlcenter/Glass$Look;

    if-eqz v4, :cond_83

    const v4, 0x3a83126f    # 0.001f

    cmpl-float v4, v3, v4

    if-lez v4, :cond_83

    .line 927
    iget-object v4, v1, Ldev/flexy/controlcenter/TileMenu;->mixed:Ldev/flexy/controlcenter/Glass$Look;

    sget-object v5, Ldev/flexy/controlcenter/ConnExpanded;->TILE_LOOK:Ldev/flexy/controlcenter/Glass$Look;

    invoke-virtual {v4, v2, v5, v3}, Ldev/flexy/controlcenter/Glass$Look;->lerp(Ldev/flexy/controlcenter/Glass$Look;Ldev/flexy/controlcenter/Glass$Look;F)Ldev/flexy/controlcenter/Glass$Look;

    move-result-object v2

    move-object v4, v2

    goto :goto_84

    .line 929
    :cond_83
    move-object v4, v2

    :goto_84
    const/4 v15, 0x1

    sput-boolean v15, Ldev/flexy/controlcenter/Capsule;->exact:Z

    .line 931
    const/4 v9, 0x0

    :try_start_88
    iget-object v5, v1, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;
    :try_end_8a
    .catchall {:try_start_88 .. :try_end_8a} :catchall_1c4

    const/4 v7, 0x1

    const/16 v16, 0x0

    move-object/from16 v2, p2

    move-object/from16 v3, p1

    move v6, v14

    move v8, v12

    move v15, v9

    move-object/from16 v9, v16

    :try_start_96
    invoke-virtual/range {v2 .. v9}, Ldev/flexy/controlcenter/CCView;->glass(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FZFLdev/flexy/controlcenter/Glass$Press;)V
    :try_end_99
    .catchall {:try_start_96 .. :try_end_99} :catchall_1c2

    .line 933
    sput-boolean v15, Ldev/flexy/controlcenter/Capsule;->exact:Z

    .line 934
    nop

    .line 935
    const/4 v2, 0x0

    if-eqz p4, :cond_a6

    sget-object v3, Ldev/flexy/controlcenter/TileMenu;->frame:Landroid/graphics/RenderNode;

    if-eqz v3, :cond_a6

    iget v3, v1, Ldev/flexy/controlcenter/TileMenu;->underA:F

    goto :goto_a7

    :cond_a6
    move v3, v2

    .line 936
    :goto_a7
    iget v4, v1, Ldev/flexy/controlcenter/TileMenu;->menuA:F

    cmpg-float v4, v4, v0

    if-gtz v4, :cond_ba

    iget v4, v1, Ldev/flexy/controlcenter/TileMenu;->ghostA:F

    cmpg-float v4, v4, v0

    if-gtz v4, :cond_ba

    cmpg-float v0, v3, v0

    if-gtz v0, :cond_ba

    .line 937
    iput-boolean v15, v1, Ldev/flexy/controlcenter/TileMenu;->spinning:Z

    .line 938
    return-void

    .line 940
    :cond_ba
    sget-boolean v0, Ldev/flexy/controlcenter/TileMenu;->lensBroken:Z

    const/high16 v4, 0x3f000000    # 0.5f

    if-nez v0, :cond_126

    invoke-static {}, Ldev/flexy/controlcenter/GlassPaint;->live()Z

    move-result v0

    if-eqz v0, :cond_126

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v0

    if-eqz v0, :cond_126

    .line 943
    :try_start_cc
    iget-object v0, v1, Ldev/flexy/controlcenter/TileMenu;->lens:Ldev/flexy/controlcenter/GlassPaint;

    if-nez v0, :cond_db

    .line 944
    new-instance v0, Ldev/flexy/controlcenter/GlassPaint;

    invoke-virtual/range {p2 .. p2}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v5

    invoke-direct {v0, v5}, Ldev/flexy/controlcenter/GlassPaint;-><init>(F)V

    iput-object v0, v1, Ldev/flexy/controlcenter/TileMenu;->lens:Ldev/flexy/controlcenter/GlassPaint;

    .line 946
    :cond_db
    invoke-direct {v1, v11}, Ldev/flexy/controlcenter/TileMenu;->unit(Ldev/flexy/controlcenter/CCView;)F

    move-result v0

    .line 947
    iget-object v5, v1, Ldev/flexy/controlcenter/TileMenu;->lens:Ldev/flexy/controlcenter/GlassPaint;

    iput v15, v5, Ldev/flexy/controlcenter/GlassPaint;->surface:I

    .line 948
    iget-object v5, v1, Ldev/flexy/controlcenter/TileMenu;->lens:Ldev/flexy/controlcenter/GlassPaint;

    iput v2, v5, Ldev/flexy/controlcenter/GlassPaint;->blur:F

    .line 949
    iget-object v5, v1, Ldev/flexy/controlcenter/TileMenu;->lens:Ldev/flexy/controlcenter/GlassPaint;

    iput v13, v5, Ldev/flexy/controlcenter/GlassPaint;->saturation:F

    .line 950
    iget-object v5, v1, Ldev/flexy/controlcenter/TileMenu;->lens:Ldev/flexy/controlcenter/GlassPaint;

    iput-boolean v15, v5, Ldev/flexy/controlcenter/GlassPaint;->dispersion:Z

    .line 951
    iget-object v5, v1, Ldev/flexy/controlcenter/TileMenu;->lens:Ldev/flexy/controlcenter/GlassPaint;

    iput v2, v5, Ldev/flexy/controlcenter/GlassPaint;->shadowAlpha:F

    .line 952
    iget-object v5, v1, Ldev/flexy/controlcenter/TileMenu;->lens:Ldev/flexy/controlcenter/GlassPaint;

    iput v2, v5, Ldev/flexy/controlcenter/GlassPaint;->innerAlpha:F

    .line 953
    iget-object v5, v1, Ldev/flexy/controlcenter/TileMenu;->lens:Ldev/flexy/controlcenter/GlassPaint;

    iput v2, v5, Ldev/flexy/controlcenter/GlassPaint;->pressAlpha:F

    .line 954
    iget-object v2, v1, Ldev/flexy/controlcenter/TileMenu;->lens:Ldev/flexy/controlcenter/GlassPaint;

    const/high16 v5, 0x41400000    # 12.0f

    mul-float/2addr v5, v0

    iput v5, v2, Ldev/flexy/controlcenter/GlassPaint;->lensHeight:F

    .line 955
    iget-object v2, v1, Ldev/flexy/controlcenter/TileMenu;->lens:Ldev/flexy/controlcenter/GlassPaint;

    const/high16 v5, 0x41a00000    # 20.0f

    mul-float/2addr v0, v5

    iput v0, v2, Ldev/flexy/controlcenter/GlassPaint;->lensAmount:F

    .line 956
    iget-object v0, v1, Ldev/flexy/controlcenter/TileMenu;->lens:Ldev/flexy/controlcenter/GlassPaint;

    mul-float v2, v12, v4

    iput v2, v0, Ldev/flexy/controlcenter/GlassPaint;->rimAlpha:F

    .line 957
    iput v12, v1, Ldev/flexy/controlcenter/TileMenu;->drawA:F

    .line 958
    iput v3, v1, Ldev/flexy/controlcenter/TileMenu;->underNow:F

    .line 959
    iget-object v0, v1, Ldev/flexy/controlcenter/TileMenu;->lens:Ldev/flexy/controlcenter/GlassPaint;

    iget-object v2, v1, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget-object v3, v1, Ldev/flexy/controlcenter/TileMenu;->inside:Ldev/flexy/controlcenter/GlassPaint$Backdrop;

    invoke-virtual {v0, v10, v2, v14, v3}, Ldev/flexy/controlcenter/GlassPaint;->draw(Landroid/graphics/Canvas;Landroid/graphics/RectF;FLdev/flexy/controlcenter/GlassPaint$Backdrop;)V
    :try_end_11c
    .catchall {:try_start_cc .. :try_end_11c} :catchall_11d

    .line 960
    return-void

    .line 961
    :catchall_11d
    move-exception v0

    .line 962
    const/4 v2, 0x1

    sput-boolean v2, Ldev/flexy/controlcenter/TileMenu;->lensBroken:Z

    .line 963
    const-string v2, "tile menu: lens"

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 966
    :cond_126
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v2

    .line 968
    :try_start_12a
    iget-object v0, v1, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    invoke-virtual {v10, v0}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    .line 969
    iget-object v0, v1, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    const/4 v3, 0x1

    invoke-static {v10, v0, v14, v3}, Ldev/flexy/controlcenter/NcIcons;->clip(Landroid/graphics/Canvas;Landroid/graphics/RectF;FZ)V

    .line 970
    iget v0, v1, Ldev/flexy/controlcenter/TileMenu;->blurPt:F

    invoke-virtual/range {p2 .. p2}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v3

    mul-float/2addr v0, v3

    .line 971
    cmpl-float v3, v0, v4

    if-lez v3, :cond_1ae

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v3

    if-eqz v3, :cond_1ae

    .line 972
    iget-object v3, v1, Ldev/flexy/controlcenter/TileMenu;->node:Landroid/graphics/RenderNode;

    if-nez v3, :cond_153

    .line 973
    new-instance v3, Landroid/graphics/RenderNode;

    const-string v4, "cc-tile-menu"

    invoke-direct {v3, v4}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    iput-object v3, v1, Ldev/flexy/controlcenter/TileMenu;->node:Landroid/graphics/RenderNode;

    .line 975
    :cond_153
    iget-object v3, v1, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->floor(D)D

    move-result-wide v3

    double-to-int v3, v3

    .line 976
    iget-object v4, v1, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->floor(D)D

    move-result-wide v4

    double-to-int v4, v4

    .line 977
    iget-object v5, v1, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->right:F

    float-to-double v5, v5

    invoke-static {v5, v6}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v5

    double-to-int v5, v5

    .line 978
    iget-object v6, v1, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->bottom:F

    float-to-double v6, v6

    invoke-static {v6, v7}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v6

    double-to-int v6, v6

    .line 979
    iget-object v7, v1, Ldev/flexy/controlcenter/TileMenu;->node:Landroid/graphics/RenderNode;

    invoke-virtual {v7, v3, v4, v5, v6}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    .line 980
    iget-object v5, v1, Ldev/flexy/controlcenter/TileMenu;->node:Landroid/graphics/RenderNode;

    invoke-virtual {v5}, Landroid/graphics/RenderNode;->beginRecording()Landroid/graphics/RecordingCanvas;

    move-result-object v5
    :try_end_186
    .catchall {:try_start_12a .. :try_end_186} :catchall_1b2

    .line 982
    neg-int v3, v3

    int-to-float v3, v3

    neg-int v4, v4

    int-to-float v4, v4

    :try_start_18a
    invoke-virtual {v5, v3, v4}, Landroid/graphics/RecordingCanvas;->translate(FF)V

    .line 983
    invoke-direct {v1, v5, v11, v12}, Ldev/flexy/controlcenter/TileMenu;->paint(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    :try_end_190
    .catchall {:try_start_18a .. :try_end_190} :catchall_1a7

    .line 985
    :try_start_190
    iget-object v3, v1, Ldev/flexy/controlcenter/TileMenu;->node:Landroid/graphics/RenderNode;

    invoke-virtual {v3}, Landroid/graphics/RenderNode;->endRecording()V

    .line 986
    nop

    .line 987
    iget-object v3, v1, Ldev/flexy/controlcenter/TileMenu;->node:Landroid/graphics/RenderNode;

    sget-object v4, Landroid/graphics/Shader$TileMode;->DECAL:Landroid/graphics/Shader$TileMode;

    invoke-static {v0, v0, v4}, Landroid/graphics/RenderEffect;->createBlurEffect(FFLandroid/graphics/Shader$TileMode;)Landroid/graphics/RenderEffect;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/graphics/RenderNode;->setRenderEffect(Landroid/graphics/RenderEffect;)Z

    .line 988
    iget-object v0, v1, Ldev/flexy/controlcenter/TileMenu;->node:Landroid/graphics/RenderNode;

    invoke-virtual {v10, v0}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    .line 989
    goto :goto_1b8

    .line 985
    :catchall_1a7
    move-exception v0

    iget-object v1, v1, Ldev/flexy/controlcenter/TileMenu;->node:Landroid/graphics/RenderNode;

    invoke-virtual {v1}, Landroid/graphics/RenderNode;->endRecording()V

    .line 986
    throw v0

    .line 990
    :cond_1ae
    invoke-direct {v1, v10, v11, v12}, Ldev/flexy/controlcenter/TileMenu;->paint(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    :try_end_1b1
    .catchall {:try_start_190 .. :try_end_1b1} :catchall_1b2

    goto :goto_1b8

    .line 992
    :catchall_1b2
    move-exception v0

    .line 993
    :try_start_1b3
    const-string v1, "tile menu draw"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_1b8
    .catchall {:try_start_1b3 .. :try_end_1b8} :catchall_1bd

    .line 995
    :goto_1b8
    invoke-virtual {v10, v2}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 996
    nop

    .line 997
    return-void

    .line 995
    :catchall_1bd
    move-exception v0

    invoke-virtual {v10, v2}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 996
    throw v0

    .line 933
    :catchall_1c2
    move-exception v0

    goto :goto_1c6

    :catchall_1c4
    move-exception v0

    move v15, v9

    :goto_1c6
    sput-boolean v15, Ldev/flexy/controlcenter/Capsule;->exact:Z

    .line 934
    throw v0

    .line 915
    :cond_1c9
    :goto_1c9
    return-void
.end method

.method private static eq(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 2

    .line 509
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

.method private fewDevices()V
    .registers 11

    .line 442
    const/4 v0, 0x0

    move v1, v0

    .line 443
    :goto_2
    iget-object v2, p0, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1a

    iget-object v2, p0, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/flexy/controlcenter/TileMenu$R;

    iget v2, v2, Ldev/flexy/controlcenter/TileMenu$R;->kind:I

    const/4 v3, 0x2

    if-eq v2, v3, :cond_1a

    .line 444
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 446
    :cond_1a
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 447
    move v3, v0

    :goto_20
    const/4 v4, 0x1

    if-ge v3, v1, :cond_39

    .line 448
    iget-object v5, p0, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v5, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ldev/flexy/controlcenter/TileMenu$R;

    .line 449
    iget v6, v5, Ldev/flexy/controlcenter/TileMenu$R;->kind:I

    if-ne v6, v4, :cond_36

    iget-object v4, v5, Ldev/flexy/controlcenter/TileMenu$R;->sub:Ljava/lang/String;

    if-eqz v4, :cond_36

    .line 450
    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 447
    :cond_36
    add-int/lit8 v3, v3, 0x1

    goto :goto_20

    .line 453
    :cond_39
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    if-gt v3, v4, :cond_40

    .line 454
    return-void

    .line 456
    :cond_40
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 457
    move v5, v0

    :goto_46
    const/4 v6, 0x3

    if-ge v5, v6, :cond_73

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v6

    const/4 v7, 0x5

    if-ge v6, v7, :cond_73

    .line 458
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_54
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_70

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ldev/flexy/controlcenter/TileMenu$R;

    .line 459
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v9

    if-ge v9, v7, :cond_6f

    invoke-static {v8}, Ldev/flexy/controlcenter/TileMenu;->rank(Ldev/flexy/controlcenter/TileMenu$R;)I

    move-result v9

    if-ne v9, v5, :cond_6f

    .line 460
    invoke-interface {v3, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 462
    :cond_6f
    goto :goto_54

    .line 457
    :cond_70
    add-int/lit8 v5, v5, 0x1

    goto :goto_46

    .line 464
    :cond_73
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 465
    move v5, v0

    :goto_79
    if-ge v5, v1, :cond_91

    .line 466
    iget-object v6, p0, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ldev/flexy/controlcenter/TileMenu$R;

    .line 467
    iget v7, v6, Ldev/flexy/controlcenter/TileMenu$R;->kind:I

    if-ne v7, v4, :cond_8b

    iget-object v7, v6, Ldev/flexy/controlcenter/TileMenu$R;->sub:Ljava/lang/String;

    if-nez v7, :cond_8e

    .line 468
    :cond_8b
    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 465
    :cond_8e
    add-int/lit8 v5, v5, 0x1

    goto :goto_79

    .line 471
    :cond_91
    invoke-interface {v2, v0, v3}, Ljava/util/List;->addAll(ILjava/util/Collection;)Z

    .line 472
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    iget-object v3, p0, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-interface {v0, v1, v3}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 473
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 474
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 475
    return-void
.end method

.method private fit(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;)V
    .registers 12

    .line 564
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/TileMenu;->unit(Ldev/flexy/controlcenter/CCView;)F

    move-result v0

    .line 565
    const/4 v1, 0x0

    move v2, v1

    .line 566
    :goto_6
    iget v3, p0, Ldev/flexy/controlcenter/TileMenu;->hPt:F

    mul-float/2addr v3, v0

    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result v4

    const v5, 0x3f1eb852    # 0.62f

    mul-float/2addr v4, v5

    cmpl-float v3, v3, v4

    if-lez v3, :cond_66

    add-int/lit8 v3, v2, 0x1

    const/16 v4, 0x50

    if-ge v2, v4, :cond_66

    .line 567
    nop

    .line 568
    const/4 v2, -0x1

    move v4, v1

    :goto_1e
    iget-object v5, p0, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_59

    .line 569
    iget-object v5, p0, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ldev/flexy/controlcenter/TileMenu$R;

    .line 570
    iget v6, v5, Ldev/flexy/controlcenter/TileMenu$R;->kind:I

    const/4 v7, 0x1

    if-ne v6, v7, :cond_42

    iget-object v6, v5, Ldev/flexy/controlcenter/TileMenu$R;->sub:Ljava/lang/String;

    if-eqz v6, :cond_42

    const-string v6, "bluetooth"

    iget-object v8, p0, Ldev/flexy/controlcenter/TileMenu;->id:Ljava/lang/String;

    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_42

    goto :goto_43

    :cond_42
    move v7, v1

    .line 571
    :goto_43
    iget-boolean v6, v5, Ldev/flexy/controlcenter/TileMenu$R;->net:Z

    if-nez v6, :cond_49

    if-eqz v7, :cond_56

    :cond_49
    iget-boolean v6, v5, Ldev/flexy/controlcenter/TileMenu$R;->spinner:Z

    if-nez v6, :cond_56

    iget-boolean v6, v5, Ldev/flexy/controlcenter/TileMenu$R;->check:Z

    if-nez v6, :cond_56

    iget-boolean v5, v5, Ldev/flexy/controlcenter/TileMenu$R;->busy:Z

    if-nez v5, :cond_56

    .line 572
    move v2, v4

    .line 568
    :cond_56
    add-int/lit8 v4, v4, 0x1

    goto :goto_1e

    .line 575
    :cond_59
    if-gez v2, :cond_5c

    .line 576
    goto :goto_66

    .line 578
    :cond_5c
    iget-object v4, p0, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v4, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 579
    invoke-direct {p0, p1, v1}, Ldev/flexy/controlcenter/TileMenu;->measure(Ldev/flexy/controlcenter/CCView;I)V

    .line 580
    move v2, v3

    goto :goto_6

    .line 581
    :cond_66
    :goto_66
    return-void
.end method

.method static forPart(Ljava/lang/String;)Ldev/flexy/controlcenter/ConnMenu;
    .registers 4

    .line 258
    :try_start_0
    const-string v0, "wifi"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_22

    .line 259
    new-instance v0, Ldev/flexy/controlcenter/TileMenu;

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$1;->lambdaFactory$()Ldev/flexy/controlcenter/ConnMenu$Model;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Ldev/flexy/controlcenter/TileMenu;-><init>(Ljava/lang/String;Ldev/flexy/controlcenter/ConnMenu$Model;)V

    .line 260
    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$2;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/TileMenu;->onOpen(Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu;

    move-result-object v0

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$3;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/ConnMenu;->onDismiss(Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu;

    move-result-object p0

    .line 259
    return-object p0

    .line 262
    :cond_22
    const-string v0, "bluetooth"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_44

    .line 263
    new-instance v0, Ldev/flexy/controlcenter/TileMenu;

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$4;->lambdaFactory$()Ldev/flexy/controlcenter/ConnMenu$Model;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Ldev/flexy/controlcenter/TileMenu;-><init>(Ljava/lang/String;Ldev/flexy/controlcenter/ConnMenu$Model;)V

    .line 264
    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$5;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/TileMenu;->onOpen(Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu;

    move-result-object v0

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$6;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/ConnMenu;->onDismiss(Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu;

    move-result-object p0

    .line 263
    return-object p0

    .line 266
    :cond_44
    const-string v0, "share"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5e

    .line 267
    new-instance v0, Ldev/flexy/controlcenter/TileMenu;

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$13;->lambdaFactory$()Ldev/flexy/controlcenter/ConnMenu$Model;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Ldev/flexy/controlcenter/TileMenu;-><init>(Ljava/lang/String;Ldev/flexy/controlcenter/ConnMenu$Model;)V

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$14;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/TileMenu;->onOpen(Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu;

    move-result-object p0

    return-object p0

    .line 270
    :cond_5e
    const-string v0, "cellular"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_70

    .line 271
    new-instance v0, Ldev/flexy/controlcenter/TileMenu;

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$7;->lambdaFactory$()Ldev/flexy/controlcenter/ConnMenu$Model;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Ldev/flexy/controlcenter/TileMenu;-><init>(Ljava/lang/String;Ldev/flexy/controlcenter/ConnMenu$Model;)V

    return-object v0

    .line 273
    :cond_70
    const-string v0, "hotspot"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8a

    .line 274
    new-instance v0, Ldev/flexy/controlcenter/TileMenu;

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$8;->lambdaFactory$()Ldev/flexy/controlcenter/ConnMenu$Model;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Ldev/flexy/controlcenter/TileMenu;-><init>(Ljava/lang/String;Ldev/flexy/controlcenter/ConnMenu$Model;)V

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$9;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/TileMenu;->onOpen(Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu;

    move-result-object p0

    return-object p0

    .line 276
    :cond_8a
    const-string v0, "vpn"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9c

    .line 277
    new-instance v0, Ldev/flexy/controlcenter/TileMenu;

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$10;->lambdaFactory$()Ldev/flexy/controlcenter/ConnMenu$Model;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Ldev/flexy/controlcenter/TileMenu;-><init>(Ljava/lang/String;Ldev/flexy/controlcenter/ConnMenu$Model;)V

    return-object v0

    .line 279
    :cond_9c
    const-string v0, "nfc"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ae

    .line 280
    new-instance v0, Ldev/flexy/controlcenter/TileMenu;

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$11;->lambdaFactory$()Ldev/flexy/controlcenter/ConnMenu$Model;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Ldev/flexy/controlcenter/TileMenu;-><init>(Ljava/lang/String;Ldev/flexy/controlcenter/ConnMenu$Model;)V

    return-object v0

    .line 282
    :cond_ae
    const-string v0, "airplane"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c0

    .line 283
    new-instance v0, Ldev/flexy/controlcenter/TileMenu;

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$12;->lambdaFactory$()Ldev/flexy/controlcenter/ConnMenu$Model;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Ldev/flexy/controlcenter/TileMenu;-><init>(Ljava/lang/String;Ldev/flexy/controlcenter/ConnMenu$Model;)V
    :try_end_bf
    .catchall {:try_start_0 .. :try_end_bf} :catchall_c1

    return-object v0

    .line 287
    :cond_c0
    goto :goto_d8

    .line 285
    :catchall_c1
    move-exception v0

    .line 286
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

    .line 288
    :goto_d8
    invoke-static {p0}, Ldev/flexy/controlcenter/ConnMenus;->forPart(Ljava/lang/String;)Ldev/flexy/controlcenter/ConnMenu;

    move-result-object p0

    return-object p0
.end method

.method private ghost(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    .registers 20

    .line 1071
    move-object/from16 v0, p0

    invoke-virtual/range {p2 .. p2}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v1

    .line 1072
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

    .line 1073
    iget-object v3, v0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    iget-object v5, v0, Ldev/flexy/controlcenter/TileMenu;->rest:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    div-float/2addr v3, v5

    .line 1074
    iget-object v5, v0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->left:F

    const/high16 v6, 0x420c0000    # 35.0f

    mul-float/2addr v6, v1

    iget v7, v0, Ldev/flexy/controlcenter/TileMenu;->kk:F

    mul-float/2addr v7, v6

    mul-float/2addr v7, v2

    add-float/2addr v5, v7

    .line 1075
    iget-object v7, v0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->top:F

    iget v8, v0, Ldev/flexy/controlcenter/TileMenu;->kk:F

    mul-float/2addr v6, v8

    mul-float/2addr v6, v3

    add-float/2addr v6, v7

    .line 1076
    iget v7, v0, Ldev/flexy/controlcenter/TileMenu;->kk:F

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    mul-float/2addr v2, v7

    .line 1077
    iget-object v3, v0, Ldev/flexy/controlcenter/TileMenu;->id:Ljava/lang/String;

    invoke-static {v3}, Ldev/flexy/controlcenter/ConnectivityModule;->on(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_50

    move v14, v4

    goto :goto_52

    :cond_50
    const/4 v3, 0x0

    move v14, v3

    .line 1078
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

    .line 1079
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

    .line 1080
    iget-object v10, v0, Ldev/flexy/controlcenter/TileMenu;->id:Ljava/lang/String;

    move-object/from16 v8, p1

    move-object/from16 v9, p2

    move v11, v5

    move v12, v6

    move v13, v2

    invoke-static/range {v8 .. v15}, Ldev/flexy/controlcenter/ConnPageModule;->drawGlyph(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Ljava/lang/String;FFFFF)V

    .line 1081
    return-void
.end method

.method static handBack(Ldev/flexy/controlcenter/ConnMenu;)Z
    .registers 2

    .line 293
    instance-of v0, p0, Ldev/flexy/controlcenter/TileMenu;

    if-eqz v0, :cond_e

    .line 294
    const v0, 0x3e8a3d71    # 0.27f

    sput v0, Ldev/flexy/controlcenter/TileMenu;->backStart:F

    .line 295
    check-cast p0, Ldev/flexy/controlcenter/TileMenu;

    iget-boolean p0, p0, Ldev/flexy/controlcenter/TileMenu;->handing:Z

    return p0

    .line 297
    :cond_e
    const/4 p0, 0x0

    sput p0, Ldev/flexy/controlcenter/TileMenu;->backStart:F

    .line 298
    const/4 p0, 0x1

    return p0
.end method

.method private iconX()F
    .registers 3

    .line 520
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

    .line 308
    instance-of p0, p0, Ldev/flexy/controlcenter/TileMenu;

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method private static lerp(FFF)F
    .registers 3

    .line 670
    sub-float/2addr p1, p0

    mul-float/2addr p1, p2

    add-float/2addr p0, p1

    return p0
.end method

.method private static lerp(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;F)V
    .registers 8

    .line 674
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

    .line 675
    return-void
.end method

.method private letGo()V
    .registers 3

    .line 1211
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/TileMenu;->finger:Z

    .line 1212
    const/4 v0, 0x0

    iput-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->hit:Ldev/flexy/controlcenter/TileMenu$R;

    .line 1213
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->pillA:Ldev/flexy/controlcenter/TileMenu$Sp;

    const/4 v1, 0x0

    iput v1, v0, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 1214
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->sTop:Ldev/flexy/controlcenter/TileMenu$Sp;

    iput v1, v0, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 1215
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->sBottom:Ldev/flexy/controlcenter/TileMenu$Sp;

    iput v1, v0, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 1216
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->sSide:Ldev/flexy/controlcenter/TileMenu$Sp;

    iput v1, v0, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 1217
    return-void
.end method

.method private static loading(Z)Ldev/flexy/controlcenter/TileMenu$R;
    .registers 3

    .line 500
    new-instance v0, Ldev/flexy/controlcenter/TileMenu$R;

    invoke-direct {v0}, Ldev/flexy/controlcenter/TileMenu$R;-><init>()V

    .line 501
    const/4 v1, 0x3

    iput v1, v0, Ldev/flexy/controlcenter/TileMenu$R;->kind:I

    .line 502
    sget-object v1, Ldev/flexy/controlcenter/ConnText;->LOADING:Ljava/lang/String;

    iput-object v1, v0, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    .line 503
    const/4 v1, 0x1

    iput-boolean v1, v0, Ldev/flexy/controlcenter/TileMenu$R;->spinner:Z

    .line 504
    iput-boolean p0, v0, Ldev/flexy/controlcenter/TileMenu$R;->net:Z

    .line 505
    return-object v0
.end method

.method private measure(Ldev/flexy/controlcenter/CCView;I)V
    .registers 13

    .line 537
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/TileMenu;->unit(Ldev/flexy/controlcenter/CCView;)F

    move-result p2

    .line 538
    nop

    .line 539
    nop

    .line 540
    nop

    .line 541
    const v0, 0x43598000    # 217.5f

    const/high16 v1, 0x40f00000    # 7.5f

    const/4 v2, 0x0

    :goto_d
    iget-object v3, p0, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_9c

    .line 542
    iget-object v3, p0, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldev/flexy/controlcenter/TileMenu$R;

    .line 543
    iget v4, v3, Ldev/flexy/controlcenter/TileMenu$R;->kind:I

    const/4 v5, 0x2

    if-eq v4, v5, :cond_80

    .line 544
    const v4, 0x41633333    # 14.2f

    invoke-direct {p0, v4}, Ldev/flexy/controlcenter/TileMenu;->size(F)F

    move-result v4

    const/16 v6, 0x190

    const/4 v7, -0x1

    invoke-virtual {p1, v4, v6, v7}, Ldev/flexy/controlcenter/CCView;->text(FII)Landroid/text/TextPaint;

    move-result-object v4

    iget-object v8, v3, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    if-eqz v8, :cond_37

    iget-object v8, v3, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    goto :goto_39

    :cond_37
    const-string v8, ""

    :goto_39
    invoke-virtual {v4, v8}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v4

    div-float/2addr v4, p2

    .line 545
    iget-object v8, v3, Ldev/flexy/controlcenter/TileMenu$R;->sub:Ljava/lang/String;

    if-eqz v8, :cond_59

    .line 546
    invoke-direct {p0}, Ldev/flexy/controlcenter/TileMenu;->sub()F

    move-result v8

    invoke-direct {p0, v8}, Ldev/flexy/controlcenter/TileMenu;->size(F)F

    move-result v8

    invoke-virtual {p1, v8, v6, v7}, Ldev/flexy/controlcenter/CCView;->text(FII)Landroid/text/TextPaint;

    move-result-object v8

    iget-object v9, v3, Ldev/flexy/controlcenter/TileMenu$R;->sub:Ljava/lang/String;

    invoke-virtual {v8, v9}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v8

    div-float/2addr v8, p2

    invoke-static {v4, v8}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 548
    :cond_59
    iget-object v8, v3, Ldev/flexy/controlcenter/TileMenu$R;->trail:Ljava/lang/String;

    if-eqz v8, :cond_74

    .line 549
    invoke-direct {p0}, Ldev/flexy/controlcenter/TileMenu;->sub()F

    move-result v8

    invoke-direct {p0, v8}, Ldev/flexy/controlcenter/TileMenu;->size(F)F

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

    .line 551
    :cond_74
    invoke-direct {p0, v3}, Ldev/flexy/controlcenter/TileMenu;->textX(Ldev/flexy/controlcenter/TileMenu$R;)F

    move-result v6

    add-float/2addr v6, v4

    const/high16 v4, 0x42200000    # 40.0f

    add-float/2addr v6, v4

    invoke-static {v0, v6}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 553
    :cond_80
    iput v1, v3, Ldev/flexy/controlcenter/TileMenu$R;->top:F

    .line 554
    iget v4, v3, Ldev/flexy/controlcenter/TileMenu$R;->kind:I

    if-ne v4, v5, :cond_89

    const/high16 v4, 0x41800000    # 16.0f

    goto :goto_92

    :cond_89
    iget-object v4, v3, Ldev/flexy/controlcenter/TileMenu$R;->sub:Ljava/lang/String;

    if-eqz v4, :cond_90

    const/high16 v4, 0x424c0000    # 51.0f

    goto :goto_92

    :cond_90
    const/high16 v4, 0x420e0000    # 35.5f

    :goto_92
    iput v4, v3, Ldev/flexy/controlcenter/TileMenu$R;->h:F

    .line 555
    iget v3, v3, Ldev/flexy/controlcenter/TileMenu$R;->h:F

    add-float/2addr v1, v3

    .line 556
    nop

    .line 541
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_d

    .line 558
    :cond_9c
    const/high16 p1, 0x43820000    # 260.0f

    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    iput p1, p0, Ldev/flexy/controlcenter/TileMenu;->wPt:F

    .line 559
    const/high16 p1, 0x40f80000    # 7.75f

    add-float/2addr v1, p1

    iput v1, p0, Ldev/flexy/controlcenter/TileMenu;->hPt:F

    .line 560
    return-void
.end method

.method private paint(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    .registers 8

    .line 1054
    iget v0, p0, Ldev/flexy/controlcenter/TileMenu;->ghostA:F

    const v1, 0x3b03126f    # 0.002f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_f

    .line 1055
    iget v0, p0, Ldev/flexy/controlcenter/TileMenu;->ghostA:F

    mul-float/2addr v0, p3

    invoke-direct {p0, p1, p2, v0}, Ldev/flexy/controlcenter/TileMenu;->ghost(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V

    .line 1057
    :cond_f
    iget v0, p0, Ldev/flexy/controlcenter/TileMenu;->menuA:F

    mul-float/2addr p3, v0

    .line 1058
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/TileMenu;->spinning:Z

    .line 1059
    cmpl-float v0, p3, v1

    if-lez v0, :cond_6e

    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_6e

    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_6e

    .line 1060
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v0

    .line 1061
    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    iget-object v2, p0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 1062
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

    .line 1063
    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    neg-float v1, v1

    iget-object v2, p0, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    neg-float v2, v2

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 1064
    invoke-direct {p0, p1, p2, p3}, Ldev/flexy/controlcenter/TileMenu;->rows(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V

    .line 1065
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 1067
    :cond_6e
    return-void
.end method

.method private place(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;)V
    .registers 9

    .line 639
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/TileMenu;->unit(Ldev/flexy/controlcenter/CCView;)F

    move-result v0

    .line 640
    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->tmp:Landroid/graphics/RectF;

    invoke-virtual {p1, v1}, Ldev/flexy/controlcenter/CCView;->contentArea(Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object v1

    .line 641
    invoke-direct {p0, p1, v1}, Ldev/flexy/controlcenter/TileMenu;->fit(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;)V

    .line 642
    iget p1, p0, Ldev/flexy/controlcenter/TileMenu;->wPt:F

    mul-float/2addr p1, v0

    .line 643
    iget v2, p0, Ldev/flexy/controlcenter/TileMenu;->hPt:F

    mul-float/2addr v2, v0

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 644
    iget-object v3, p0, Ldev/flexy/controlcenter/TileMenu;->rest:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    const/high16 v4, 0x40400000    # 3.0f

    mul-float/2addr v0, v4

    add-float/2addr v3, v0

    .line 645
    iget-object v4, p0, Ldev/flexy/controlcenter/TileMenu;->rest:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    sub-float/2addr v4, v0

    .line 646
    sub-float/2addr v3, p1

    .line 647
    iget v0, v1, Landroid/graphics/RectF;->left:F

    cmpg-float v0, v3, v0

    if-gez v0, :cond_31

    .line 648
    iget v3, v1, Landroid/graphics/RectF;->left:F

    .line 650
    :cond_31
    add-float v0, v3, p1

    iget v5, v1, Landroid/graphics/RectF;->right:F

    cmpl-float v0, v0, v5

    if-lez v0, :cond_42

    .line 651
    iget v0, v1, Landroid/graphics/RectF;->left:F

    iget v3, v1, Landroid/graphics/RectF;->right:F

    sub-float/2addr v3, p1

    invoke-static {v0, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 653
    :cond_42
    add-float v0, v4, v2

    iget v5, v1, Landroid/graphics/RectF;->bottom:F

    cmpl-float v0, v0, v5

    if-lez v0, :cond_4e

    .line 654
    iget v0, v1, Landroid/graphics/RectF;->bottom:F

    sub-float v4, v0, v2

    .line 656
    :cond_4e
    iget v0, v1, Landroid/graphics/RectF;->top:F

    cmpg-float v0, v4, v0

    if-gez v0, :cond_56

    .line 657
    iget v4, v1, Landroid/graphics/RectF;->top:F

    .line 659
    :cond_56
    add-float/2addr p1, v3

    add-float/2addr v2, v4

    invoke-virtual {p2, v3, v4, p1, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 660
    return-void
.end method

.method private static rank(Ldev/flexy/controlcenter/TileMenu$R;)I
    .registers 6

    .line 478
    iget-boolean v0, p0, Ldev/flexy/controlcenter/TileMenu$R;->check:Z

    if-nez v0, :cond_6f

    iget-boolean v0, p0, Ldev/flexy/controlcenter/TileMenu$R;->busy:Z

    if-eqz v0, :cond_9

    goto :goto_6f

    .line 481
    :cond_9
    nop

    .line 483
    const/4 v0, 0x0

    :try_start_b
    sget-object v1, Ldev/flexy/controlcenter/ConnBluetooth;->devs:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_11
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/flexy/controlcenter/ConnBluetooth$Dev;

    .line 484
    if-eqz v2, :cond_2c

    iget-object v3, v2, Ldev/flexy/controlcenter/ConnBluetooth$Dev;->name:Ljava/lang/String;

    iget-object v4, p0, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    invoke-static {v3, v4}, Ldev/flexy/controlcenter/TileMenu;->eq(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2c

    .line 485
    iget-object v0, v2, Ldev/flexy/controlcenter/ConnBluetooth$Dev;->glyph:Ljava/lang/String;
    :try_end_2b
    .catchall {:try_start_b .. :try_end_2b} :catchall_2e

    .line 486
    goto :goto_2d

    .line 488
    :cond_2c
    goto :goto_11

    .line 491
    :cond_2d
    :goto_2d
    goto :goto_30

    .line 489
    :catchall_2e
    move-exception p0

    .line 490
    nop

    .line 492
    :goto_30
    if-eqz v0, :cond_6d

    const-string p0, "bluetooth"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6d

    const-string p0, "conn.phone"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6d

    const-string p0, "conn.laptop"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6d

    const-string p0, "conn.tv"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6d

    .line 493
    const-string p0, "conn.watch"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6d

    const-string p0, "conn.keyboard"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6d

    const-string p0, "conn.mouse"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_6b

    goto :goto_6d

    .line 496
    :cond_6b
    const/4 p0, 0x1

    return p0

    .line 494
    :cond_6d
    :goto_6d
    const/4 p0, 0x2

    return p0

    .line 479
    :cond_6f
    :goto_6f
    const/4 p0, 0x0

    return p0
.end method

.method private rebuild()V
    .registers 17

    .line 320
    move-object/from16 v1, p0

    sget v0, Ldev/flexy/controlcenter/ConnState;->version:I

    iput v0, v1, Ldev/flexy/controlcenter/TileMenu;->built:I

    .line 321
    iget-object v0, v1, Ldev/flexy/controlcenter/TileMenu;->rows:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 323
    :try_start_b
    iget-object v0, v1, Ldev/flexy/controlcenter/TileMenu;->model:Ldev/flexy/controlcenter/ConnMenu$Model;

    invoke-interface {v0, v1}, Ldev/flexy/controlcenter/ConnMenu$Model;->build(Ldev/flexy/controlcenter/ConnMenu;)V
    :try_end_10
    .catchall {:try_start_b .. :try_end_10} :catchall_11

    .line 326
    goto :goto_17

    .line 324
    :catchall_11
    move-exception v0

    .line 325
    const-string v2, "tile menu rows"

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 327
    :goto_17
    iget-object v0, v1, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 328
    const-string v0, "share"

    iget-object v2, v1, Ldev/flexy/controlcenter/TileMenu;->id:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 329
    const-string v0, "wifi"

    iget-object v3, v1, Ldev/flexy/controlcenter/TileMenu;->id:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    .line 330
    nop

    .line 331
    const-string v4, "bluetooth"

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-nez v2, :cond_3f

    if-nez v3, :cond_3f

    iget-object v0, v1, Ldev/flexy/controlcenter/TileMenu;->id:Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3f

    move v7, v6

    goto :goto_40

    :cond_3f
    move v7, v5

    .line 332
    :goto_40
    nop

    .line 333
    nop

    .line 334
    move v9, v5

    move v10, v9

    move v11, v10

    const/4 v0, 0x0

    :goto_46
    iget-object v12, v1, Ldev/flexy/controlcenter/TileMenu;->rows:Ljava/util/List;

    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v12

    if-ge v9, v12, :cond_20c

    .line 335
    iget-object v12, v1, Ldev/flexy/controlcenter/TileMenu;->rows:Ljava/util/List;

    invoke-interface {v12, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ldev/flexy/controlcenter/ConnMenu$Row;

    .line 336
    iget v13, v12, Ldev/flexy/controlcenter/ConnMenu$Row;->kind:I

    if-nez v13, :cond_95

    .line 337
    if-eqz v7, :cond_208

    iget-object v13, v12, Ldev/flexy/controlcenter/ConnMenu$Row;->switchOn:Ldev/flexy/controlcenter/Fn$Bool;

    if-nez v13, :cond_62

    .line 338
    goto/16 :goto_208

    .line 341
    :cond_62
    new-instance v13, Ldev/flexy/controlcenter/TileMenu$R;

    invoke-direct {v13}, Ldev/flexy/controlcenter/TileMenu$R;-><init>()V

    .line 342
    iput v6, v13, Ldev/flexy/controlcenter/TileMenu$R;->kind:I

    .line 343
    iget-object v0, v12, Ldev/flexy/controlcenter/ConnMenu$Row;->title:Ljava/lang/String;

    iput-object v0, v13, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    .line 344
    iget-object v0, v12, Ldev/flexy/controlcenter/ConnMenu$Row;->action:Ljava/lang/Runnable;

    iput-object v0, v13, Ldev/flexy/controlcenter/TileMenu$R;->action:Ljava/lang/Runnable;

    .line 345
    iput-boolean v6, v13, Ldev/flexy/controlcenter/TileMenu$R;->stays:Z

    .line 346
    iget-boolean v0, v12, Ldev/flexy/controlcenter/ConnMenu$Row;->enabled:Z

    if-eqz v0, :cond_7d

    iget-object v0, v12, Ldev/flexy/controlcenter/ConnMenu$Row;->action:Ljava/lang/Runnable;

    if-eqz v0, :cond_7d

    move v0, v6

    goto :goto_7e

    :cond_7d
    move v0, v5

    :goto_7e
    iput-boolean v0, v13, Ldev/flexy/controlcenter/TileMenu$R;->enabled:Z

    .line 348
    :try_start_80
    iget-object v0, v12, Ldev/flexy/controlcenter/ConnMenu$Row;->switchOn:Ldev/flexy/controlcenter/Fn$Bool;

    invoke-interface {v0}, Ldev/flexy/controlcenter/Fn$Bool;->get()Z

    move-result v0

    iput-boolean v0, v13, Ldev/flexy/controlcenter/TileMenu$R;->check:Z
    :try_end_88
    .catchall {:try_start_80 .. :try_end_88} :catchall_89

    .line 351
    goto :goto_8c

    .line 349
    :catchall_89
    move-exception v0

    .line 350
    iput-boolean v5, v13, Ldev/flexy/controlcenter/TileMenu$R;->check:Z

    .line 352
    :goto_8c
    iget-object v0, v1, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v0, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 353
    nop

    .line 354
    move-object v0, v13

    goto/16 :goto_208

    .line 356
    :cond_95
    const/4 v13, 0x3

    const/4 v14, 0x2

    if-eqz v0, :cond_cf

    .line 357
    nop

    .line 358
    nop

    .line 359
    iget v15, v12, Ldev/flexy/controlcenter/ConnMenu$Row;->kind:I

    if-ne v15, v13, :cond_be

    iget-object v15, v12, Ldev/flexy/controlcenter/ConnMenu$Row;->title:Ljava/lang/String;

    if-eqz v15, :cond_be

    iget-object v15, v12, Ldev/flexy/controlcenter/ConnMenu$Row;->title:Ljava/lang/String;

    sget-object v8, Ldev/flexy/controlcenter/ConnText;->LOADING:Ljava/lang/String;

    invoke-virtual {v15, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_be

    iget-object v8, v12, Ldev/flexy/controlcenter/ConnMenu$Row;->title:Ljava/lang/String;

    sget-object v15, Ldev/flexy/controlcenter/ConnText;->SEARCHING:Ljava/lang/String;

    .line 360
    invoke-virtual {v8, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_be

    .line 362
    iget-object v8, v12, Ldev/flexy/controlcenter/ConnMenu$Row;->title:Ljava/lang/String;

    iput-object v8, v0, Ldev/flexy/controlcenter/TileMenu$R;->sub:Ljava/lang/String;

    .line 363
    const/4 v0, 0x0

    goto/16 :goto_208

    .line 365
    :cond_be
    iget v0, v12, Ldev/flexy/controlcenter/ConnMenu$Row;->kind:I

    if-ne v0, v6, :cond_ce

    .line 367
    new-instance v0, Ldev/flexy/controlcenter/TileMenu$R;

    invoke-direct {v0}, Ldev/flexy/controlcenter/TileMenu$R;-><init>()V

    .line 368
    iput v14, v0, Ldev/flexy/controlcenter/TileMenu$R;->kind:I

    .line 369
    iget-object v8, v1, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v8, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 372
    :cond_ce
    const/4 v0, 0x0

    :cond_cf
    iget v8, v12, Ldev/flexy/controlcenter/ConnMenu$Row;->kind:I

    if-ne v8, v14, :cond_f8

    .line 373
    if-eqz v2, :cond_d7

    .line 374
    goto/16 :goto_20c

    .line 376
    :cond_d7
    if-eqz v3, :cond_e8

    sget-boolean v8, Ldev/flexy/controlcenter/ConnWifi;->waiting:Z

    if-eqz v8, :cond_e8

    if-lez v10, :cond_e8

    .line 377
    iget-object v8, v1, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-static {v6}, Ldev/flexy/controlcenter/TileMenu;->loading(Z)Ldev/flexy/controlcenter/TileMenu$R;

    move-result-object v11

    invoke-interface {v8, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 379
    :cond_e8
    new-instance v8, Ldev/flexy/controlcenter/TileMenu$R;

    invoke-direct {v8}, Ldev/flexy/controlcenter/TileMenu$R;-><init>()V

    .line 380
    iput v14, v8, Ldev/flexy/controlcenter/TileMenu$R;->kind:I

    .line 381
    iget-object v11, v1, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v11, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 382
    nop

    .line 383
    move v11, v6

    goto/16 :goto_208

    .line 385
    :cond_f8
    new-instance v8, Ldev/flexy/controlcenter/TileMenu$R;

    invoke-direct {v8}, Ldev/flexy/controlcenter/TileMenu$R;-><init>()V

    .line 386
    iget v14, v12, Ldev/flexy/controlcenter/ConnMenu$Row;->kind:I

    iput v14, v8, Ldev/flexy/controlcenter/TileMenu$R;->kind:I

    .line 387
    iget-object v14, v12, Ldev/flexy/controlcenter/ConnMenu$Row;->title:Ljava/lang/String;

    iput-object v14, v8, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    .line 388
    iget-object v14, v12, Ldev/flexy/controlcenter/ConnMenu$Row;->action:Ljava/lang/Runnable;

    iput-object v14, v8, Ldev/flexy/controlcenter/TileMenu$R;->action:Ljava/lang/Runnable;

    .line 389
    iget-boolean v14, v12, Ldev/flexy/controlcenter/ConnMenu$Row;->stays:Z

    iput-boolean v14, v8, Ldev/flexy/controlcenter/TileMenu$R;->stays:Z

    .line 390
    iget v14, v12, Ldev/flexy/controlcenter/ConnMenu$Row;->kind:I

    if-ne v14, v6, :cond_11b

    iget-boolean v14, v12, Ldev/flexy/controlcenter/ConnMenu$Row;->enabled:Z

    if-eqz v14, :cond_11b

    iget-object v14, v12, Ldev/flexy/controlcenter/ConnMenu$Row;->action:Ljava/lang/Runnable;

    if-eqz v14, :cond_11b

    move v14, v6

    goto :goto_11c

    :cond_11b
    move v14, v5

    :goto_11c
    iput-boolean v14, v8, Ldev/flexy/controlcenter/TileMenu$R;->enabled:Z

    .line 391
    iget-boolean v14, v12, Ldev/flexy/controlcenter/ConnMenu$Row;->checkLeft:Z

    if-nez v14, :cond_126

    iget-boolean v14, v12, Ldev/flexy/controlcenter/ConnMenu$Row;->checkRight:Z

    if-eqz v14, :cond_12c

    :cond_126
    iget-boolean v14, v12, Ldev/flexy/controlcenter/ConnMenu$Row;->checked:Z

    if-eqz v14, :cond_12c

    move v14, v6

    goto :goto_12d

    :cond_12c
    move v14, v5

    :goto_12d
    iput-boolean v14, v8, Ldev/flexy/controlcenter/TileMenu$R;->check:Z

    .line 392
    iget-object v14, v12, Ldev/flexy/controlcenter/ConnMenu$Row;->trailText:Ljava/lang/String;

    iput-object v14, v8, Ldev/flexy/controlcenter/TileMenu$R;->trail:Ljava/lang/String;

    .line 393
    iget v14, v12, Ldev/flexy/controlcenter/ConnMenu$Row;->kind:I

    if-ne v14, v6, :cond_15b

    iget v14, v12, Ldev/flexy/controlcenter/ConnMenu$Row;->wifiLevel:I

    if-ltz v14, :cond_15b

    .line 394
    iput-boolean v6, v8, Ldev/flexy/controlcenter/TileMenu$R;->net:Z

    .line 395
    iget v14, v12, Ldev/flexy/controlcenter/ConnMenu$Row;->wifiLevel:I

    iput v14, v8, Ldev/flexy/controlcenter/TileMenu$R;->level:I

    .line 396
    iget-boolean v14, v12, Ldev/flexy/controlcenter/ConnMenu$Row;->lock:Z

    iput-boolean v14, v8, Ldev/flexy/controlcenter/TileMenu$R;->lock:Z

    .line 397
    iget-object v14, v12, Ldev/flexy/controlcenter/ConnMenu$Row;->subtitle:Ljava/lang/String;

    if-eqz v14, :cond_155

    iget-object v14, v12, Ldev/flexy/controlcenter/ConnMenu$Row;->subtitle:Ljava/lang/String;

    sget-object v15, Ldev/flexy/controlcenter/ConnText;->CONNECTING:Ljava/lang/String;

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_155

    move v14, v6

    goto :goto_156

    :cond_155
    move v14, v5

    :goto_156
    iput-boolean v14, v8, Ldev/flexy/controlcenter/TileMenu$R;->busy:Z

    .line 398
    add-int/lit8 v10, v10, 0x1

    goto :goto_167

    .line 399
    :cond_15b
    iget v14, v12, Ldev/flexy/controlcenter/ConnMenu$Row;->kind:I

    if-ne v14, v6, :cond_167

    iget-object v14, v12, Ldev/flexy/controlcenter/ConnMenu$Row;->subtitle:Ljava/lang/String;

    if-eqz v14, :cond_167

    .line 400
    iget-object v14, v12, Ldev/flexy/controlcenter/ConnMenu$Row;->subtitle:Ljava/lang/String;

    iput-object v14, v8, Ldev/flexy/controlcenter/TileMenu$R;->sub:Ljava/lang/String;

    .line 402
    :cond_167
    :goto_167
    iget v14, v12, Ldev/flexy/controlcenter/ConnMenu$Row;->kind:I

    if-ne v14, v13, :cond_18c

    .line 403
    iget-object v13, v12, Ldev/flexy/controlcenter/ConnMenu$Row;->title:Ljava/lang/String;

    if-eqz v13, :cond_185

    iget-object v13, v12, Ldev/flexy/controlcenter/ConnMenu$Row;->title:Ljava/lang/String;

    sget-object v14, Ldev/flexy/controlcenter/ConnText;->SEARCHING:Ljava/lang/String;

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_183

    iget-object v12, v12, Ldev/flexy/controlcenter/ConnMenu$Row;->title:Ljava/lang/String;

    sget-object v13, Ldev/flexy/controlcenter/ConnText;->LOADING:Ljava/lang/String;

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_185

    :cond_183
    move v12, v6

    goto :goto_186

    :cond_185
    move v12, v5

    .line 404
    :goto_186
    if-eqz v12, :cond_18c

    .line 405
    invoke-static {v3}, Ldev/flexy/controlcenter/TileMenu;->loading(Z)Ldev/flexy/controlcenter/TileMenu$R;

    move-result-object v8

    .line 408
    :cond_18c
    if-eqz v2, :cond_1d0

    iget-object v12, v8, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    if-eqz v12, :cond_1d0

    .line 409
    iget-object v12, v8, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    sget-object v13, Ldev/flexy/controlcenter/ConnText;->QS_NOBODY:Ljava/lang/String;

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_1a7

    .line 410
    const-string v12, "\u041f\u0440\u0438\u0435\u043c \u0432\u044b\u043a\u043b."

    const-string v13, "Receiving Off"

    invoke-static {v12, v13}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    iput-object v12, v8, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    goto :goto_1d0

    .line 411
    :cond_1a7
    iget-object v12, v8, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    sget-object v13, Ldev/flexy/controlcenter/ConnText;->QS_CONTACTS:Ljava/lang/String;

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_1bc

    .line 412
    const-string v12, "\u0422\u043e\u043b\u044c\u043a\u043e \u0434\u043b\u044f \u043a\u043e\u043d\u0442\u0430\u043a\u0442\u043e\u0432"

    const-string v13, "Contacts Only"

    invoke-static {v12, v13}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    iput-object v12, v8, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    goto :goto_1d0

    .line 413
    :cond_1bc
    iget-object v12, v8, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    sget-object v13, Ldev/flexy/controlcenter/ConnText;->QS_EVERYONE:Ljava/lang/String;

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_1d0

    .line 414
    const-string v12, "\u0414\u043b\u044f \u0432\u0441\u0435\u0445 \u043d\u0430 10 \u043c\u0438\u043d\u0443\u0442"

    const-string v13, "Everyone for 10 Minutes"

    invoke-static {v12, v13}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    iput-object v12, v8, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    .line 417
    :cond_1d0
    :goto_1d0
    if-eqz v11, :cond_203

    iget v12, v8, Ldev/flexy/controlcenter/TileMenu$R;->kind:I

    if-ne v12, v6, :cond_203

    iget-object v12, v8, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    if-eqz v12, :cond_203

    iget-object v12, v8, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    const-string v13, "\u2026"

    invoke-virtual {v12, v13}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_203

    iget-object v12, v8, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    const-string v14, "..."

    invoke-virtual {v12, v14}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_203

    .line 418
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v14, v8, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    iput-object v12, v8, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    .line 420
    :cond_203
    iget-object v12, v1, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v12, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 334
    :cond_208
    :goto_208
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_46

    .line 422
    :cond_20c
    :goto_20c
    iget-object v0, v1, Ldev/flexy/controlcenter/TileMenu;->id:Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_217

    .line 423
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/TileMenu;->fewDevices()V

    .line 425
    :cond_217
    iput-boolean v5, v1, Ldev/flexy/controlcenter/TileMenu;->anyCheck:Z

    .line 426
    iget-object v0, v1, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_21f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_23d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/flexy/controlcenter/TileMenu$R;

    .line 427
    iget-boolean v3, v1, Ldev/flexy/controlcenter/TileMenu;->anyCheck:Z

    iget-boolean v4, v2, Ldev/flexy/controlcenter/TileMenu$R;->check:Z

    if-nez v4, :cond_238

    iget-boolean v2, v2, Ldev/flexy/controlcenter/TileMenu$R;->busy:Z

    if-eqz v2, :cond_236

    goto :goto_238

    :cond_236
    move v2, v5

    goto :goto_239

    :cond_238
    :goto_238
    move v2, v6

    :goto_239
    or-int/2addr v2, v3

    iput-boolean v2, v1, Ldev/flexy/controlcenter/TileMenu;->anyCheck:Z

    .line 428
    goto :goto_21f

    .line 429
    :cond_23d
    iget-object v0, v1, Ldev/flexy/controlcenter/TileMenu;->hit:Ldev/flexy/controlcenter/TileMenu$R;

    if-eqz v0, :cond_269

    .line 430
    nop

    .line 431
    iget-object v0, v1, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v8, 0x0

    :goto_249
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_267

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/flexy/controlcenter/TileMenu$R;

    .line 432
    iget-boolean v3, v2, Ldev/flexy/controlcenter/TileMenu$R;->enabled:Z

    if-eqz v3, :cond_266

    iget-object v3, v2, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    iget-object v4, v1, Ldev/flexy/controlcenter/TileMenu;->hit:Ldev/flexy/controlcenter/TileMenu$R;

    iget-object v4, v4, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    invoke-static {v3, v4}, Ldev/flexy/controlcenter/TileMenu;->eq(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_266

    .line 433
    move-object v8, v2

    .line 435
    :cond_266
    goto :goto_249

    .line 436
    :cond_267
    iput-object v8, v1, Ldev/flexy/controlcenter/TileMenu;->hit:Ldev/flexy/controlcenter/TileMenu$R;

    .line 438
    :cond_269
    return-void
.end method

.method private rows(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    .registers 34

    .line 1084
    move-object/from16 v6, p0

    move-object/from16 v15, p2

    move/from16 v14, p3

    invoke-direct {v6, v15}, Ldev/flexy/controlcenter/TileMenu;->unit(Ldev/flexy/controlcenter/CCView;)F

    move-result v17

    .line 1085
    iget-object v0, v6, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget v13, v0, Landroid/graphics/RectF;->left:F

    .line 1086
    iget-object v0, v6, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget v12, v0, Landroid/graphics/RectF;->top:F

    .line 1087
    iget-object v0, v6, Ldev/flexy/controlcenter/TileMenu;->pillA:Ldev/flexy/controlcenter/TileMenu$Sp;

    iget v0, v0, Ldev/flexy/controlcenter/TileMenu$Sp;->v:F

    mul-float/2addr v0, v14

    .line 1088
    const v1, 0x3b03126f    # 0.002f

    cmpl-float v1, v0, v1

    const/high16 v18, 0x40000000    # 2.0f

    if-lez v1, :cond_54

    .line 1089
    iget-object v1, v6, Ldev/flexy/controlcenter/TileMenu;->pillH:Ldev/flexy/controlcenter/TileMenu$Sp;

    iget v1, v1, Ldev/flexy/controlcenter/TileMenu$Sp;->v:F

    mul-float v1, v1, v17

    .line 1090
    iget-object v2, v6, Ldev/flexy/controlcenter/TileMenu;->pillY:Ldev/flexy/controlcenter/TileMenu$Sp;

    iget v2, v2, Ldev/flexy/controlcenter/TileMenu$Sp;->v:F

    mul-float v2, v2, v17

    add-float/2addr v2, v12

    .line 1091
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

    .line 1092
    iget-object v2, v6, Ldev/flexy/controlcenter/TileMenu;->pill:Landroid/graphics/RectF;

    const v1, 0x24ffffff

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v4

    const/4 v5, 0x0

    move-object/from16 v0, p2

    move-object/from16 v1, p1

    move v3, v7

    invoke-virtual/range {v0 .. v5}, Ldev/flexy/controlcenter/CCView;->fillRoundRect(Landroid/graphics/Canvas;Landroid/graphics/RectF;FIZ)V

    .line 1094
    :cond_54
    const/4 v11, -0x1

    invoke-static {v11, v14}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v19

    .line 1095
    const/4 v0, 0x0

    move v10, v0

    :goto_5b
    iget-object v0, v6, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v10, v0, :cond_28d

    .line 1096
    iget-object v0, v6, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v0, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Ldev/flexy/controlcenter/TileMenu$R;

    .line 1097
    iget v0, v9, Ldev/flexy/controlcenter/TileMenu$R;->top:F

    mul-float v0, v0, v17

    add-float v20, v12, v0

    .line 1098
    iget-object v0, v6, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    cmpl-float v0, v20, v0

    if-lez v0, :cond_7c

    .line 1099
    goto/16 :goto_28d

    .line 1101
    :cond_7c
    iget v0, v9, Ldev/flexy/controlcenter/TileMenu$R;->kind:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_bc

    .line 1102
    iget v0, v9, Ldev/flexy/controlcenter/TileMenu$R;->h:F

    mul-float v0, v0, v17

    div-float v0, v0, v18

    add-float v20, v20, v0

    .line 1103
    const/high16 v0, 0x3f000000    # 0.5f

    div-float v1, v17, v18

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 1104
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

    .line 1105
    move/from16 v22, v10

    move/from16 v29, v11

    move/from16 v23, v12

    move/from16 v24, v13

    move v2, v14

    goto/16 :goto_280

    .line 1107
    :cond_bc
    iget v0, v9, Ldev/flexy/controlcenter/TileMenu$R;->kind:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_ce

    iget v0, v9, Ldev/flexy/controlcenter/TileMenu$R;->kind:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_cb

    iget-boolean v0, v9, Ldev/flexy/controlcenter/TileMenu$R;->enabled:Z

    if-nez v0, :cond_cb

    goto :goto_ce

    :cond_cb
    move/from16 v21, v19

    goto :goto_d7

    :cond_ce
    :goto_ce
    const v0, 0x73ffffff

    invoke-static {v0, v14}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v0

    move/from16 v21, v0

    .line 1108
    :goto_d7
    iget-object v0, v9, Ldev/flexy/controlcenter/TileMenu$R;->sub:Ljava/lang/String;

    if-eqz v0, :cond_de

    const/high16 v0, 0x41920000    # 18.25f

    goto :goto_e0

    :cond_de
    const/high16 v0, 0x418e0000    # 17.75f

    :goto_e0
    mul-float v0, v0, v17

    add-float v7, v20, v0

    .line 1109
    iget-boolean v0, v9, Ldev/flexy/controlcenter/TileMenu$R;->busy:Z

    const/high16 v8, 0x41a80000    # 21.0f

    if-eqz v0, :cond_fe

    .line 1110
    mul-float v0, v17, v8

    add-float v2, v13, v0

    const v0, 0x3f4ccccd    # 0.8f

    mul-float v4, v17, v0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v7

    move/from16 v5, p3

    invoke-direct/range {v0 .. v5}, Ldev/flexy/controlcenter/TileMenu;->spinner(Landroid/graphics/Canvas;FFFF)V

    goto :goto_112

    .line 1111
    :cond_fe
    iget-boolean v0, v9, Ldev/flexy/controlcenter/TileMenu$R;->check:Z

    if-eqz v0, :cond_112

    .line 1112
    mul-float v0, v17, v8

    add-float v2, v13, v0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v7

    move/from16 v4, v17

    move/from16 v5, v19

    invoke-direct/range {v0 .. v5}, Ldev/flexy/controlcenter/TileMenu;->check(Landroid/graphics/Canvas;FFFI)V

    .line 1114
    :cond_112
    :goto_112
    iget-boolean v0, v9, Ldev/flexy/controlcenter/TileMenu$R;->net:Z

    if-eqz v0, :cond_17a

    .line 1115
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/TileMenu;->iconX()F

    move-result v0

    mul-float v0, v0, v17

    add-float v8, v13, v0

    .line 1116
    iget-boolean v0, v9, Ldev/flexy/controlcenter/TileMenu$R;->spinner:Z

    if-eqz v0, :cond_138

    .line 1117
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

    goto :goto_177

    .line 1119
    :cond_138
    iget v4, v9, Ldev/flexy/controlcenter/TileMenu$R;->level:I

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move v2, v8

    move v3, v7

    move/from16 v5, p3

    invoke-static/range {v0 .. v5}, Ldev/flexy/controlcenter/ConnMenu;->drawWifiLevel(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FFIF)V

    .line 1120
    iget-boolean v0, v9, Ldev/flexy/controlcenter/TileMenu$R;->lock:Z

    if-eqz v0, :cond_16f

    .line 1121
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

    goto :goto_177

    .line 1120
    :cond_16f
    move-object v5, v9

    move/from16 v22, v10

    move v4, v11

    move/from16 v23, v12

    move/from16 v24, v13

    .line 1124
    :goto_177
    move v13, v4

    move-object v12, v5

    goto :goto_1a2

    :cond_17a
    move-object v5, v9

    move/from16 v22, v10

    move v4, v11

    move/from16 v23, v12

    move/from16 v24, v13

    iget-boolean v0, v5, Ldev/flexy/controlcenter/TileMenu$R;->spinner:Z

    if-eqz v0, :cond_1a0

    .line 1125
    iget-boolean v0, v6, Ldev/flexy/controlcenter/TileMenu;->anyCheck:Z

    if-eqz v0, :cond_18b

    goto :goto_18d

    :cond_18b
    const/high16 v8, 0x41cc0000    # 25.5f

    :goto_18d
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

    goto :goto_1a2

    .line 1124
    :cond_1a0
    move v13, v4

    move-object v12, v5

    .line 1127
    :goto_1a2
    iget-boolean v0, v12, Ldev/flexy/controlcenter/TileMenu$R;->spinner:Z

    if-eqz v0, :cond_1b4

    iget-boolean v0, v12, Ldev/flexy/controlcenter/TileMenu$R;->net:Z

    if-nez v0, :cond_1b4

    iget-boolean v0, v6, Ldev/flexy/controlcenter/TileMenu;->anyCheck:Z

    if-eqz v0, :cond_1b1

    const/high16 v0, 0x42020000    # 32.5f

    goto :goto_1b8

    :cond_1b1
    const/high16 v0, 0x42180000    # 38.0f

    goto :goto_1b8

    :cond_1b4
    invoke-direct {v6, v12}, Ldev/flexy/controlcenter/TileMenu;->textX(Ldev/flexy/controlcenter/TileMenu$R;)F

    move-result v0

    :goto_1b8
    mul-float v0, v0, v17

    add-float v0, v24, v0

    .line 1128
    iget-object v1, v6, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    const/high16 v2, 0x41800000    # 16.0f

    mul-float v2, v2, v17

    sub-float/2addr v1, v2

    .line 1129
    iget-object v2, v12, Ldev/flexy/controlcenter/TileMenu$R;->trail:Ljava/lang/String;

    const v3, -0x7a000001

    const/high16 v4, 0x41ba0000    # 23.25f

    if-eqz v2, :cond_21f

    .line 1130
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/TileMenu;->sub()F

    move-result v2

    invoke-direct {v6, v2}, Ldev/flexy/controlcenter/TileMenu;->size(F)F

    move-result v2

    const/16 v7, 0x190

    invoke-virtual {v15, v2, v7, v13}, Ldev/flexy/controlcenter/CCView;->text(FII)Landroid/text/TextPaint;

    move-result-object v2

    iget-object v7, v12, Ldev/flexy/controlcenter/TileMenu$R;->trail:Ljava/lang/String;

    invoke-virtual {v2, v7}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v2

    .line 1131
    iget-object v9, v12, Ldev/flexy/controlcenter/TileMenu$R;->trail:Ljava/lang/String;

    sub-float v10, v1, v2

    iget-object v7, v12, Ldev/flexy/controlcenter/TileMenu$R;->sub:Ljava/lang/String;

    if-eqz v7, :cond_1ec

    move v7, v4

    goto :goto_1ee

    :cond_1ec
    const/high16 v7, 0x41b60000    # 22.75f

    :goto_1ee
    mul-float v7, v7, v17

    add-float v11, v20, v7

    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/TileMenu;->sub()F

    move-result v7

    invoke-direct {v6, v7}, Ldev/flexy/controlcenter/TileMenu;->size(F)F

    move-result v16

    .line 1132
    invoke-static {v3, v14}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v25

    .line 1131
    const/16 v26, 0x190

    const/16 v27, 0x0

    const/16 v28, 0x0

    move-object/from16 v7, p2

    move-object/from16 v8, p1

    move-object v5, v12

    move/from16 v12, v16

    move/from16 v29, v13

    move/from16 v13, v26

    move/from16 v14, v25

    move/from16 v15, v27

    move/from16 v16, v28

    invoke-virtual/range {v7 .. v16}, Ldev/flexy/controlcenter/CCView;->drawText(Landroid/graphics/Canvas;Ljava/lang/CharSequence;FFFIIFZ)F

    .line 1133
    const/high16 v7, 0x41000000    # 8.0f

    mul-float v7, v7, v17

    add-float/2addr v2, v7

    sub-float/2addr v1, v2

    goto :goto_222

    .line 1129
    :cond_21f
    move-object v5, v12

    move/from16 v29, v13

    .line 1135
    :goto_222
    const/high16 v2, 0x3f800000    # 1.0f

    sub-float/2addr v1, v0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 1136
    iget-object v2, v5, Ldev/flexy/controlcenter/TileMenu$R;->sub:Ljava/lang/String;

    const v7, 0x41633333    # 14.2f

    if-eqz v2, :cond_263

    .line 1137
    iget-object v9, v5, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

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

    .line 1138
    iget-object v9, v5, Ldev/flexy/controlcenter/TileMenu$R;->sub:Ljava/lang/String;

    const/high16 v2, 0x42230000    # 40.75f

    mul-float v2, v2, v17

    add-float v11, v20, v2

    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/TileMenu;->sub()F

    move-result v2

    invoke-direct {v6, v2}, Ldev/flexy/controlcenter/TileMenu;->size(F)F

    move-result v12

    move/from16 v2, p3

    invoke-static {v3, v2}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v14

    invoke-virtual/range {v7 .. v16}, Ldev/flexy/controlcenter/CCView;->drawText(Landroid/graphics/Canvas;Ljava/lang/CharSequence;FFFIIFZ)F

    goto :goto_280

    .line 1140
    :cond_263
    move/from16 v2, p3

    iget-object v9, v5, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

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

    .line 1095
    :goto_280
    add-int/lit8 v10, v22, 0x1

    move-object/from16 v15, p2

    move v14, v2

    move/from16 v12, v23

    move/from16 v13, v24

    move/from16 v11, v29

    goto/16 :goto_5b

    .line 1143
    :cond_28d
    :goto_28d
    return-void
.end method

.method private size(F)F
    .registers 3

    .line 524
    const v0, 0x3f88d4fe    # 1.069f

    mul-float/2addr p1, v0

    iget v0, p0, Ldev/flexy/controlcenter/TileMenu;->kk:F

    mul-float/2addr p1, v0

    iget v0, p0, Ldev/flexy/controlcenter/TileMenu;->zm:F

    mul-float/2addr p1, v0

    return p1
.end method

.method private static smooth(F)F
    .registers 3

    .line 665
    invoke-static {p0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result p0

    .line 666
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

    .line 1158
    const/4 v0, 0x1

    move-object v1, p0

    iput-boolean v0, v1, Ldev/flexy/controlcenter/TileMenu;->spinning:Z

    .line 1159
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x53

    div-long/2addr v0, v2

    const-wide/16 v2, 0x8

    rem-long/2addr v0, v2

    long-to-int v0, v0

    .line 1160
    sget-object v1, Ldev/flexy/controlcenter/TileMenu;->STROKE:Landroid/graphics/Paint;

    const v2, 0x3fcccccd    # 1.6f

    mul-float v2, v2, p4

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1161
    const/4 v1, 0x0

    :goto_1a
    const/16 v2, 0x8

    if-ge v1, v2, :cond_6f

    .line 1162
    sub-int v3, v0, v1

    add-int/2addr v3, v2

    rem-int/2addr v3, v2

    .line 1163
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

    .line 1164
    const-wide v2, 0x3fe921fb54442d18L    # 0.7853981633974483

    int-to-double v4, v1

    mul-double/2addr v4, v2

    const-wide v2, 0x3ff921fb54442d18L    # 1.5707963267948966

    sub-double/2addr v4, v2

    .line 1165
    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    double-to-float v2, v2

    .line 1166
    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    double-to-float v3, v3

    .line 1167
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

    .line 1161
    add-int/lit8 v1, v1, 0x1

    goto :goto_1a

    .line 1169
    :cond_6f
    return-void
.end method

.method private static spring(F)F
    .registers 9

    .line 687
    const/4 v0, 0x0

    cmpg-float v1, p0, v0

    if-gtz v1, :cond_6

    .line 688
    return v0

    .line 690
    :cond_6
    nop

    .line 691
    const-wide/high16 v0, 0x3fdc000000000000L    # 0.4375

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    const-wide v2, 0x40310a3d80000000L    # 17.040000915527344

    mul-double/2addr v0, v2

    .line 692
    const-wide v2, 0x400ae76d00000000L    # 3.3630008697509766

    div-double/2addr v2, v0

    .line 693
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

    .line 241
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    .line 242
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 243
    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 244
    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 245
    return-object v0
.end method

.method private sub()F
    .registers 2

    .line 533
    const/high16 v0, 0x41480000    # 12.5f

    return v0
.end method

.method private textX(Ldev/flexy/controlcenter/TileMenu$R;)F
    .registers 3

    .line 513
    iget-boolean p1, p1, Ldev/flexy/controlcenter/TileMenu$R;->net:Z

    if-eqz p1, :cond_10

    .line 514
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

    .line 516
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

    .line 1220
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/TileMenu;->unit(Ldev/flexy/controlcenter/CCView;)F

    move-result v0

    .line 1221
    nop

    .line 1222
    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    cmpl-float v1, p2, v1

    const/4 v2, 0x0

    if-ltz v1, :cond_5a

    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    cmpg-float p2, p2, v1

    if-gtz p2, :cond_5a

    iget-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget p2, p2, Landroid/graphics/RectF;->top:F

    cmpl-float p2, p3, p2

    if-ltz p2, :cond_5a

    iget-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget p2, p2, Landroid/graphics/RectF;->bottom:F

    cmpg-float p2, p3, p2

    if-gtz p2, :cond_5a

    .line 1223
    iget-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget p2, p2, Landroid/graphics/RectF;->top:F

    sub-float p2, p3, p2

    div-float/2addr p2, v0

    .line 1224
    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_33
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldev/flexy/controlcenter/TileMenu$R;

    .line 1225
    iget v4, v3, Ldev/flexy/controlcenter/TileMenu$R;->kind:I

    const/4 v5, 0x2

    if-eq v4, v5, :cond_59

    iget v4, v3, Ldev/flexy/controlcenter/TileMenu$R;->top:F

    cmpl-float v4, p2, v4

    if-ltz v4, :cond_59

    iget v4, v3, Ldev/flexy/controlcenter/TileMenu$R;->top:F

    iget v5, v3, Ldev/flexy/controlcenter/TileMenu$R;->h:F

    add-float/2addr v4, v5

    cmpg-float v4, p2, v4

    if-gez v4, :cond_59

    .line 1226
    iget-boolean p2, v3, Ldev/flexy/controlcenter/TileMenu$R;->enabled:Z

    if-eqz p2, :cond_58

    move-object v2, v3

    .line 1227
    :cond_58
    goto :goto_5a

    .line 1229
    :cond_59
    goto :goto_33

    .line 1231
    :cond_5a
    :goto_5a
    iget-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->hit:Ldev/flexy/controlcenter/TileMenu$R;

    const/4 v1, 0x0

    if-eq v2, p2, :cond_9f

    .line 1232
    if-eqz v2, :cond_99

    .line 1233
    iget p2, v2, Ldev/flexy/controlcenter/TileMenu$R;->top:F

    iget v3, v2, Ldev/flexy/controlcenter/TileMenu$R;->h:F

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    add-float/2addr p2, v3

    .line 1234
    iget v3, v2, Ldev/flexy/controlcenter/TileMenu$R;->h:F

    const/high16 v4, 0x40b00000    # 5.5f

    sub-float/2addr v3, v4

    .line 1235
    iget-object v4, p0, Ldev/flexy/controlcenter/TileMenu;->pillA:Ldev/flexy/controlcenter/TileMenu$Sp;

    iget v4, v4, Ldev/flexy/controlcenter/TileMenu$Sp;->v:F

    const v5, 0x3d4ccccd    # 0.05f

    cmpg-float v4, v4, v5

    if-gez v4, :cond_84

    .line 1236
    iget-object v4, p0, Ldev/flexy/controlcenter/TileMenu;->pillY:Ldev/flexy/controlcenter/TileMenu$Sp;

    invoke-virtual {v4, p2}, Ldev/flexy/controlcenter/TileMenu$Sp;->snap(F)V

    .line 1237
    iget-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->pillH:Ldev/flexy/controlcenter/TileMenu$Sp;

    invoke-virtual {p2, v3}, Ldev/flexy/controlcenter/TileMenu$Sp;->snap(F)V

    goto :goto_8c

    .line 1239
    :cond_84
    iget-object v4, p0, Ldev/flexy/controlcenter/TileMenu;->pillY:Ldev/flexy/controlcenter/TileMenu$Sp;

    iput p2, v4, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 1240
    iget-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->pillH:Ldev/flexy/controlcenter/TileMenu$Sp;

    iput v3, p2, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 1242
    :goto_8c
    iget-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->pillA:Ldev/flexy/controlcenter/TileMenu$Sp;

    const/high16 v3, 0x3f800000    # 1.0f

    iput v3, p2, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 1243
    if-eqz p4, :cond_98

    .line 1244
    const/4 p2, 0x4

    invoke-virtual {p1, p2}, Ldev/flexy/controlcenter/CCView;->haptic(I)V

    .line 1246
    :cond_98
    goto :goto_9d

    .line 1247
    :cond_99
    iget-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->pillA:Ldev/flexy/controlcenter/TileMenu$Sp;

    iput v1, p1, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 1249
    :goto_9d
    iput-object v2, p0, Ldev/flexy/controlcenter/TileMenu;->hit:Ldev/flexy/controlcenter/TileMenu$R;

    .line 1251
    :cond_9f
    iget-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget p1, p1, Landroid/graphics/RectF;->top:F

    sub-float/2addr p1, p3

    div-float/2addr p1, v0

    .line 1252
    iget-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget p2, p2, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr p3, p2

    div-float/2addr p3, v0

    .line 1253
    cmpl-float p2, p1, v1

    const/high16 p4, 0x3fc00000    # 1.5f

    const-wide/high16 v2, 0x403e000000000000L    # 30.0

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    if-lez p2, :cond_d2

    .line 1254
    neg-float p1, p1

    float-to-double p1, p1

    div-double/2addr p1, v2

    invoke-static {p1, p2}, Ljava/lang/Math;->exp(D)D

    move-result-wide p1

    sub-double/2addr v4, p1

    double-to-float p1, v4

    .line 1255
    iget-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->sTop:Ldev/flexy/controlcenter/TileMenu$Sp;

    const/high16 p3, -0x3f500000    # -5.5f

    mul-float/2addr p3, p1

    iput p3, p2, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 1256
    iget-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->sBottom:Ldev/flexy/controlcenter/TileMenu$Sp;

    const/high16 p3, -0x3fc00000    # -3.0f

    mul-float/2addr p3, p1

    iput p3, p2, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 1257
    iget-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->sSide:Ldev/flexy/controlcenter/TileMenu$Sp;

    mul-float/2addr p1, p4

    iput p1, p2, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 1258
    goto :goto_fc

    :cond_d2
    cmpl-float p1, p3, v1

    if-lez p1, :cond_f0

    .line 1259
    neg-float p1, p3

    float-to-double p1, p1

    div-double/2addr p1, v2

    invoke-static {p1, p2}, Ljava/lang/Math;->exp(D)D

    move-result-wide p1

    sub-double/2addr v4, p1

    double-to-float p1, v4

    .line 1260
    iget-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->sTop:Ldev/flexy/controlcenter/TileMenu$Sp;

    mul-float/2addr p4, p1

    iput p4, p2, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 1261
    iget-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->sBottom:Ldev/flexy/controlcenter/TileMenu$Sp;

    const/high16 p3, 0x40800000    # 4.0f

    mul-float/2addr p1, p3

    iput p1, p2, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 1262
    iget-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->sSide:Ldev/flexy/controlcenter/TileMenu$Sp;

    iput p4, p1, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 1263
    goto :goto_fc

    .line 1264
    :cond_f0
    iget-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->sTop:Ldev/flexy/controlcenter/TileMenu$Sp;

    iput v1, p1, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 1265
    iget-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->sBottom:Ldev/flexy/controlcenter/TileMenu$Sp;

    iput v1, p1, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 1266
    iget-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->sSide:Ldev/flexy/controlcenter/TileMenu$Sp;

    iput v1, p1, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 1268
    :goto_fc
    return-void
.end method

.method private unit(Ldev/flexy/controlcenter/CCView;)F
    .registers 3

    .line 529
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result p1

    const v0, 0x3f88d4fe    # 1.069f

    mul-float/2addr p1, v0

    iget v0, p0, Ldev/flexy/controlcenter/TileMenu;->kk:F

    mul-float/2addr p1, v0

    iget v0, p0, Ldev/flexy/controlcenter/TileMenu;->zm:F

    mul-float/2addr p1, v0

    return p1
.end method


# virtual methods
.method contains(FF)Z
    .registers 4

    .line 849
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    return p1
.end method

.method draw(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    .registers 5

    .line 856
    iput-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->view:Ldev/flexy/controlcenter/CCView;

    .line 857
    iput p3, p0, Ldev/flexy/controlcenter/TileMenu;->lastAlpha:F

    .line 858
    sget-boolean v0, Ldev/flexy/controlcenter/TileMenu;->deferring:Z

    if-eqz v0, :cond_10

    .line 860
    iput p3, p0, Ldev/flexy/controlcenter/TileMenu;->drawA:F

    .line 861
    sget-object p1, Ldev/flexy/controlcenter/TileMenu;->PENDING:Ljava/util/ArrayList;

    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 862
    return-void

    .line 864
    :cond_10
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, p3, v0}, Ldev/flexy/controlcenter/TileMenu;->drawMenu(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FZ)V

    .line 865
    return-void
.end method

.method layout(Ldev/flexy/controlcenter/CCView;)V
    .registers 16

    .line 587
    iput-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->view:Ldev/flexy/controlcenter/CCView;

    .line 588
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v0

    .line 589
    iget-boolean v1, p0, Ldev/flexy/controlcenter/TileMenu;->laid:Z

    const v2, 0x4317d99a    # 151.85f

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-nez v1, :cond_4b

    .line 591
    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->source:Ldev/flexy/controlcenter/Module;

    if-eqz v1, :cond_17

    move v1, v4

    goto :goto_18

    :cond_17
    move v1, v5

    :goto_18
    iput-boolean v1, p0, Ldev/flexy/controlcenter/TileMenu;->page:Z

    .line 592
    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->opener:Ljava/lang/Runnable;

    if-eqz v1, :cond_2a

    .line 594
    :try_start_1e
    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->opener:Ljava/lang/Runnable;

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V
    :try_end_23
    .catchall {:try_start_1e .. :try_end_23} :catchall_24

    .line 597
    goto :goto_2a

    .line 595
    :catchall_24
    move-exception v1

    .line 596
    const-string v6, "tile menu open"

    invoke-static {v6, v1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 599
    :cond_2a
    :goto_2a
    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->from:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_48

    .line 600
    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->from:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    mul-float v6, v0, v2

    div-float/2addr v1, v6

    invoke-static {v3, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const v6, 0x3f19999a    # 0.6f

    invoke-static {v6, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, p0, Ldev/flexy/controlcenter/TileMenu;->kk:F

    .line 602
    :cond_48
    invoke-direct {p0}, Ldev/flexy/controlcenter/TileMenu;->rebuild()V

    .line 604
    :cond_4b
    mul-float/2addr v2, v0

    iget v1, p0, Ldev/flexy/controlcenter/TileMenu;->kk:F

    mul-float/2addr v2, v1

    .line 605
    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->from:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_5a

    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    goto :goto_5c

    :cond_5a
    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->from:Landroid/graphics/RectF;

    :goto_5c
    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    .line 606
    iget-object v6, p0, Ldev/flexy/controlcenter/TileMenu;->from:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_6b

    iget-object v6, p0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    goto :goto_6d

    :cond_6b
    iget-object v6, p0, Ldev/flexy/controlcenter/TileMenu;->from:Landroid/graphics/RectF;

    :goto_6d
    invoke-virtual {v6}, Landroid/graphics/RectF;->centerY()F

    move-result v6

    .line 608
    iget-object v7, p0, Ldev/flexy/controlcenter/TileMenu;->from:Landroid/graphics/RectF;

    invoke-virtual {v7}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_8e

    iget-object v7, p0, Ldev/flexy/controlcenter/TileMenu;->from:Landroid/graphics/RectF;

    invoke-virtual {v7}, Landroid/graphics/RectF;->width()F

    move-result v7

    iget-object v8, p0, Ldev/flexy/controlcenter/TileMenu;->from:Landroid/graphics/RectF;

    invoke-virtual {v8}, Landroid/graphics/RectF;->height()F

    move-result v8

    const/high16 v9, 0x3fc00000    # 1.5f

    mul-float/2addr v8, v9

    cmpl-float v7, v7, v8

    if-lez v7, :cond_8e

    move v7, v4

    goto :goto_8f

    :cond_8e
    move v7, v5

    :goto_8f
    iput-boolean v7, p0, Ldev/flexy/controlcenter/TileMenu;->wide:Z

    .line 609
    iget-boolean v7, p0, Ldev/flexy/controlcenter/TileMenu;->page:Z

    if-eqz v7, :cond_ac

    iget-object v7, p0, Ldev/flexy/controlcenter/TileMenu;->from:Landroid/graphics/RectF;

    invoke-virtual {v7}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_ac

    .line 610
    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->rest:Landroid/graphics/RectF;

    iget-object v2, p0, Ldev/flexy/controlcenter/TileMenu;->from:Landroid/graphics/RectF;

    invoke-virtual {v1, v2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 611
    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->sqz:Landroid/graphics/RectF;

    iget-object v2, p0, Ldev/flexy/controlcenter/TileMenu;->from:Landroid/graphics/RectF;

    invoke-virtual {v1, v2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    goto :goto_f3

    .line 612
    :cond_ac
    iget-boolean v7, p0, Ldev/flexy/controlcenter/TileMenu;->wide:Z

    const v8, 0x3f59999a    # 0.85f

    const/high16 v9, 0x40000000    # 2.0f

    if-eqz v7, :cond_d8

    .line 613
    iget-object v2, p0, Ldev/flexy/controlcenter/TileMenu;->rest:Landroid/graphics/RectF;

    iget-object v7, p0, Ldev/flexy/controlcenter/TileMenu;->from:Landroid/graphics/RectF;

    invoke-virtual {v2, v7}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 614
    iget-object v2, p0, Ldev/flexy/controlcenter/TileMenu;->from:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    mul-float/2addr v2, v8

    div-float/2addr v2, v9

    .line 615
    iget-object v7, p0, Ldev/flexy/controlcenter/TileMenu;->from:Landroid/graphics/RectF;

    invoke-virtual {v7}, Landroid/graphics/RectF;->height()F

    move-result v7

    mul-float/2addr v7, v8

    div-float/2addr v7, v9

    .line 616
    iget-object v8, p0, Ldev/flexy/controlcenter/TileMenu;->sqz:Landroid/graphics/RectF;

    sub-float v9, v1, v2

    sub-float v10, v6, v7

    add-float/2addr v1, v2

    add-float/2addr v6, v7

    invoke-virtual {v8, v9, v10, v1, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 617
    goto :goto_f3

    .line 618
    :cond_d8
    iget-object v7, p0, Ldev/flexy/controlcenter/TileMenu;->rest:Landroid/graphics/RectF;

    div-float v10, v2, v9

    sub-float v11, v1, v10

    sub-float v12, v6, v10

    add-float v13, v1, v10

    add-float/2addr v10, v6

    invoke-virtual {v7, v11, v12, v13, v10}, Landroid/graphics/RectF;->set(FFFF)V

    .line 619
    mul-float/2addr v2, v8

    div-float/2addr v2, v9

    .line 620
    iget-object v7, p0, Ldev/flexy/controlcenter/TileMenu;->sqz:Landroid/graphics/RectF;

    sub-float v8, v1, v2

    sub-float v9, v6, v2

    add-float/2addr v1, v2

    add-float/2addr v6, v2

    invoke-virtual {v7, v8, v9, v1, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 622
    :goto_f3
    invoke-direct {p0, p1, v5}, Ldev/flexy/controlcenter/TileMenu;->measure(Ldev/flexy/controlcenter/CCView;I)V

    .line 623
    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->goal:Landroid/graphics/RectF;

    invoke-direct {p0, p1, v1}, Ldev/flexy/controlcenter/TileMenu;->place(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;)V

    .line 624
    iget-boolean p1, p0, Ldev/flexy/controlcenter/TileMenu;->laid:Z

    if-nez p1, :cond_113

    .line 625
    iget-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->goal:Landroid/graphics/RectF;

    invoke-virtual {p1, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 626
    iget-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->old:Landroid/graphics/RectF;

    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->goal:Landroid/graphics/RectF;

    invoke-virtual {p1, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 627
    iget-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->resize:Ldev/flexy/controlcenter/TileMenu$Sp;

    invoke-virtual {p1, v3}, Ldev/flexy/controlcenter/TileMenu$Sp;->snap(F)V

    goto :goto_124

    .line 629
    :cond_113
    iget-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->old:Landroid/graphics/RectF;

    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    invoke-virtual {p1, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 630
    iget-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->resize:Ldev/flexy/controlcenter/TileMenu$Sp;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Ldev/flexy/controlcenter/TileMenu$Sp;->snap(F)V

    .line 631
    iget-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->resize:Ldev/flexy/controlcenter/TileMenu$Sp;

    iput v3, p1, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 633
    :goto_124
    iget-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->to:Landroid/graphics/RectF;

    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->goal:Landroid/graphics/RectF;

    invoke-virtual {p1, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 634
    const/high16 p1, 0x41d00000    # 26.0f

    mul-float/2addr v0, p1

    const p1, 0x3f88d4fe    # 1.069f

    mul-float/2addr v0, p1

    iget p1, p0, Ldev/flexy/controlcenter/TileMenu;->kk:F

    mul-float/2addr v0, p1

    iget p1, p0, Ldev/flexy/controlcenter/TileMenu;->zm:F

    mul-float/2addr v0, p1

    iput v0, p0, Ldev/flexy/controlcenter/TileMenu;->toRadius:F

    .line 635
    iput-boolean v4, p0, Ldev/flexy/controlcenter/TileMenu;->laid:Z

    .line 636
    return-void
.end method

.method onClosed(Ldev/flexy/controlcenter/CCView;)V
    .registers 3

    .line 1272
    invoke-direct {p0}, Ldev/flexy/controlcenter/TileMenu;->letGo()V

    .line 1273
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/TileMenu;->handing:Z

    .line 1274
    invoke-super {p0, p1}, Ldev/flexy/controlcenter/ConnMenu;->onClosed(Ldev/flexy/controlcenter/CCView;)V

    .line 1275
    return-void
.end method

.method onOpen(Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu;
    .registers 2

    .line 313
    iput-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->opener:Ljava/lang/Runnable;

    .line 314
    invoke-super {p0, p1}, Ldev/flexy/controlcenter/ConnMenu;->onOpen(Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu;

    move-result-object p1

    return-object p1
.end method

.method onTouch(Ldev/flexy/controlcenter/CCView;Landroid/view/MotionEvent;FF)V
    .registers 7

    .line 1175
    iput-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->view:Ldev/flexy/controlcenter/CCView;

    .line 1176
    iget-boolean v0, p0, Ldev/flexy/controlcenter/TileMenu;->closing:Z

    if-eqz v0, :cond_7

    .line 1177
    return-void

    .line 1179
    :cond_7
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    packed-switch v0, :pswitch_data_60

    goto :goto_5c

    .line 1202
    :pswitch_f
    invoke-direct {p0}, Ldev/flexy/controlcenter/TileMenu;->letGo()V

    .line 1203
    goto :goto_5c

    .line 1186
    :pswitch_13
    iget-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->hit:Ldev/flexy/controlcenter/TileMenu$R;

    .line 1187
    invoke-direct {p0}, Ldev/flexy/controlcenter/TileMenu;->letGo()V

    .line 1188
    if-eqz p2, :cond_5c

    iget-boolean p3, p2, Ldev/flexy/controlcenter/TileMenu$R;->enabled:Z

    if-eqz p3, :cond_5c

    iget-object p3, p2, Ldev/flexy/controlcenter/TileMenu$R;->action:Ljava/lang/Runnable;

    if-eqz p3, :cond_5c

    .line 1189
    iget-boolean p3, p2, Ldev/flexy/controlcenter/TileMenu$R;->stays:Z

    if-nez p3, :cond_29

    .line 1190
    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/TileMenu;->close(Ldev/flexy/controlcenter/CCView;)V

    .line 1193
    :cond_29
    :try_start_29
    iget-object p3, p2, Ldev/flexy/controlcenter/TileMenu$R;->action:Ljava/lang/Runnable;

    invoke-interface {p3}, Ljava/lang/Runnable;->run()V
    :try_end_2e
    .catchall {:try_start_29 .. :try_end_2e} :catchall_2f

    .line 1196
    goto :goto_48

    .line 1194
    :catchall_2f
    move-exception p3

    .line 1195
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

    .line 1197
    :goto_48
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->refreshAll()V

    goto :goto_5c

    .line 1182
    :pswitch_4c
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/flexy/controlcenter/TileMenu;->finger:Z

    .line 1183
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p2

    const/4 v1, 0x2

    if-ne p2, v1, :cond_57

    goto :goto_58

    :cond_57
    const/4 v0, 0x0

    :goto_58
    invoke-direct {p0, p1, p3, p4, v0}, Ldev/flexy/controlcenter/TileMenu;->track(Ldev/flexy/controlcenter/CCView;FFZ)V

    .line 1184
    nop

    .line 1207
    :cond_5c
    :goto_5c
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    .line 1208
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

    .line 844
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    iget v0, v0, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    return v0
.end method

.method step(Ldev/flexy/controlcenter/CCView;F)Z
    .registers 25

    .line 698
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iput-object v1, v0, Ldev/flexy/controlcenter/TileMenu;->view:Ldev/flexy/controlcenter/CCView;

    .line 700
    iget v2, v0, Ldev/flexy/controlcenter/TileMenu;->openT:F

    const/4 v3, 0x0

    cmpg-float v2, v2, v3

    if-gtz v2, :cond_15

    iget-boolean v2, v0, Ldev/flexy/controlcenter/TileMenu;->closing:Z

    if-nez v2, :cond_15

    const v2, 0x3c88ce70    # 0.0167f

    goto :goto_18

    :cond_15
    const v2, 0x3d08ce70    # 0.0334f

    :goto_18
    move/from16 v5, p2

    invoke-static {v5, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 701
    nop

    .line 702
    iget-boolean v5, v0, Ldev/flexy/controlcenter/TileMenu;->laid:Z

    if-eqz v5, :cond_3b

    iget-boolean v5, v0, Ldev/flexy/controlcenter/TileMenu;->closing:Z

    if-nez v5, :cond_3b

    iget v5, v0, Ldev/flexy/controlcenter/TileMenu;->built:I

    sget v6, Ldev/flexy/controlcenter/ConnState;->version:I

    if-eq v5, v6, :cond_3b

    iget-boolean v5, v0, Ldev/flexy/controlcenter/TileMenu;->finger:Z

    if-nez v5, :cond_3b

    .line 704
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/TileMenu;->rebuild()V

    .line 705
    invoke-virtual/range {p0 .. p1}, Ldev/flexy/controlcenter/TileMenu;->layout(Ldev/flexy/controlcenter/CCView;)V

    .line 707
    :cond_3b
    iget-object v5, v0, Ldev/flexy/controlcenter/TileMenu;->resize:Ldev/flexy/controlcenter/TileMenu$Sp;

    const v6, 0x3ea3d70a    # 0.32f

    const v7, 0x3f5c28f6    # 0.86f

    invoke-virtual {v5, v2, v6, v7}, Ldev/flexy/controlcenter/TileMenu$Sp;->step(FFF)Z

    move-result v5

    const/4 v6, 0x0

    or-int/2addr v5, v6

    .line 708
    iget-object v7, v0, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget-object v8, v0, Ldev/flexy/controlcenter/TileMenu;->old:Landroid/graphics/RectF;

    iget-object v9, v0, Ldev/flexy/controlcenter/TileMenu;->goal:Landroid/graphics/RectF;

    iget-object v10, v0, Ldev/flexy/controlcenter/TileMenu;->resize:Ldev/flexy/controlcenter/TileMenu$Sp;

    iget v10, v10, Ldev/flexy/controlcenter/TileMenu$Sp;->v:F

    invoke-static {v7, v8, v9, v10}, Ldev/flexy/controlcenter/TileMenu;->lerp(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;F)V

    .line 709
    iget-object v7, v0, Ldev/flexy/controlcenter/TileMenu;->to:Landroid/graphics/RectF;

    iget-object v8, v0, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    invoke-virtual {v7, v8}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 710
    iget-object v7, v0, Ldev/flexy/controlcenter/TileMenu;->sTop:Ldev/flexy/controlcenter/TileMenu$Sp;

    const/high16 v8, 0x3e800000    # 0.25f

    const v9, 0x3f4ccccd    # 0.8f

    invoke-virtual {v7, v2, v8, v9}, Ldev/flexy/controlcenter/TileMenu$Sp;->step(FFF)Z

    move-result v7

    or-int/2addr v5, v7

    .line 711
    iget-object v7, v0, Ldev/flexy/controlcenter/TileMenu;->sBottom:Ldev/flexy/controlcenter/TileMenu$Sp;

    invoke-virtual {v7, v2, v8, v9}, Ldev/flexy/controlcenter/TileMenu$Sp;->step(FFF)Z

    move-result v7

    or-int/2addr v5, v7

    .line 712
    iget-object v7, v0, Ldev/flexy/controlcenter/TileMenu;->sSide:Ldev/flexy/controlcenter/TileMenu$Sp;

    invoke-virtual {v7, v2, v8, v9}, Ldev/flexy/controlcenter/TileMenu$Sp;->step(FFF)Z

    move-result v7

    or-int/2addr v5, v7

    .line 713
    iget-object v7, v0, Ldev/flexy/controlcenter/TileMenu;->pillY:Ldev/flexy/controlcenter/TileMenu$Sp;

    const v8, 0x3e4ccccd    # 0.2f

    const v9, 0x3f666666    # 0.9f

    invoke-virtual {v7, v2, v8, v9}, Ldev/flexy/controlcenter/TileMenu$Sp;->step(FFF)Z

    move-result v7

    or-int/2addr v5, v7

    .line 714
    iget-object v7, v0, Ldev/flexy/controlcenter/TileMenu;->pillH:Ldev/flexy/controlcenter/TileMenu$Sp;

    invoke-virtual {v7, v2, v8, v9}, Ldev/flexy/controlcenter/TileMenu$Sp;->step(FFF)Z

    move-result v7

    or-int/2addr v5, v7

    .line 715
    iget-object v7, v0, Ldev/flexy/controlcenter/TileMenu;->pillA:Ldev/flexy/controlcenter/TileMenu$Sp;

    const v9, 0x3e19999a    # 0.15f

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-virtual {v7, v2, v9, v10}, Ldev/flexy/controlcenter/TileMenu$Sp;->step(FFF)Z

    move-result v7

    or-int/2addr v5, v7

    .line 716
    invoke-direct/range {p0 .. p1}, Ldev/flexy/controlcenter/TileMenu;->unit(Ldev/flexy/controlcenter/CCView;)F

    move-result v7

    .line 717
    iget-object v11, v0, Ldev/flexy/controlcenter/TileMenu;->cur:Landroid/graphics/RectF;

    iget-object v12, v0, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget v12, v12, Landroid/graphics/RectF;->left:F

    iget-object v13, v0, Ldev/flexy/controlcenter/TileMenu;->sSide:Ldev/flexy/controlcenter/TileMenu$Sp;

    iget v13, v13, Ldev/flexy/controlcenter/TileMenu$Sp;->v:F

    mul-float/2addr v13, v7

    add-float/2addr v12, v13

    iget-object v13, v0, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget v13, v13, Landroid/graphics/RectF;->top:F

    iget-object v14, v0, Ldev/flexy/controlcenter/TileMenu;->sTop:Ldev/flexy/controlcenter/TileMenu$Sp;

    iget v14, v14, Ldev/flexy/controlcenter/TileMenu$Sp;->v:F

    mul-float/2addr v14, v7

    add-float/2addr v13, v14

    iget-object v14, v0, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget v14, v14, Landroid/graphics/RectF;->right:F

    iget-object v15, v0, Ldev/flexy/controlcenter/TileMenu;->sSide:Ldev/flexy/controlcenter/TileMenu$Sp;

    iget v15, v15, Ldev/flexy/controlcenter/TileMenu$Sp;->v:F

    mul-float/2addr v15, v7

    sub-float/2addr v14, v15

    iget-object v15, v0, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget v15, v15, Landroid/graphics/RectF;->bottom:F

    iget-object v8, v0, Ldev/flexy/controlcenter/TileMenu;->sBottom:Ldev/flexy/controlcenter/TileMenu$Sp;

    iget v8, v8, Ldev/flexy/controlcenter/TileMenu$Sp;->v:F

    mul-float/2addr v8, v7

    add-float/2addr v15, v8

    invoke-virtual {v11, v12, v13, v14, v15}, Landroid/graphics/RectF;->set(FFFF)V

    .line 718
    iget-boolean v7, v0, Ldev/flexy/controlcenter/TileMenu;->wide:Z

    const/high16 v8, 0x40000000    # 2.0f

    if-eqz v7, :cond_d6

    iget-object v7, v0, Ldev/flexy/controlcenter/TileMenu;->rest:Landroid/graphics/RectF;

    invoke-virtual {v7}, Landroid/graphics/RectF;->height()F

    move-result v7

    div-float/2addr v7, v8

    goto :goto_e1

    :cond_d6
    const v7, 0x41eea3d7    # 29.83f

    invoke-virtual/range {p1 .. p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v11

    mul-float/2addr v11, v7

    iget v7, v0, Ldev/flexy/controlcenter/TileMenu;->kk:F

    mul-float/2addr v7, v11

    .line 719
    :goto_e1
    iget-boolean v11, v0, Ldev/flexy/controlcenter/TileMenu;->page:Z

    if-eqz v11, :cond_f1

    iget-boolean v11, v0, Ldev/flexy/controlcenter/TileMenu;->wide:Z

    if-eqz v11, :cond_ea

    goto :goto_f1

    :cond_ea
    iget v11, v0, Ldev/flexy/controlcenter/TileMenu;->fromRadius:F

    invoke-static {v11, v7}, Ljava/lang/Math;->min(FF)F

    move-result v11

    goto :goto_f3

    :cond_f1
    :goto_f1
    iget v11, v0, Ldev/flexy/controlcenter/TileMenu;->fromRadius:F

    .line 720
    :goto_f3
    iget-boolean v12, v0, Ldev/flexy/controlcenter/TileMenu;->wide:Z

    if-eqz v12, :cond_fa

    const/high16 v12, 0x3f000000    # 0.5f

    goto :goto_fc

    :cond_fa
    const/high16 v12, 0x3ec00000    # 0.375f

    .line 721
    :goto_fc
    iget-boolean v14, v0, Ldev/flexy/controlcenter/TileMenu;->closing:Z

    const v16, 0x3d23d70a    # 0.04f

    const v17, 0x3df5c28f    # 0.12f

    const/high16 v18, 0x41600000    # 14.0f

    const v20, 0x3d4ccccd    # 0.05f

    const v21, 0x3dcccccd    # 0.1f

    if-nez v14, :cond_270

    .line 722
    iget v1, v0, Ldev/flexy/controlcenter/TileMenu;->openT:F

    add-float/2addr v1, v2

    iput v1, v0, Ldev/flexy/controlcenter/TileMenu;->openT:F

    .line 724
    iget-boolean v1, v0, Ldev/flexy/controlcenter/TileMenu;->page:Z

    if-eqz v1, :cond_11c

    iget v1, v0, Ldev/flexy/controlcenter/TileMenu;->openT:F

    add-float v1, v1, v20

    goto :goto_11e

    :cond_11c
    iget v1, v0, Ldev/flexy/controlcenter/TileMenu;->openT:F

    .line 725
    :goto_11e
    cmpg-float v2, v1, v20

    if-gez v2, :cond_15f

    .line 726
    div-float v1, v1, v20

    invoke-static {v1}, Ldev/flexy/controlcenter/TileMenu;->smooth(F)F

    move-result v1

    .line 727
    iget-object v4, v0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget-object v7, v0, Ldev/flexy/controlcenter/TileMenu;->from:Landroid/graphics/RectF;

    iget-object v9, v0, Ldev/flexy/controlcenter/TileMenu;->sqz:Landroid/graphics/RectF;

    invoke-static {v4, v7, v9, v1}, Ldev/flexy/controlcenter/TileMenu;->lerp(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;F)V

    .line 728
    iget-boolean v4, v0, Ldev/flexy/controlcenter/TileMenu;->page:Z

    if-eqz v4, :cond_136

    goto :goto_14d

    :cond_136
    iget v4, v0, Ldev/flexy/controlcenter/TileMenu;->fromRadius:F

    iget-object v7, v0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    invoke-virtual {v7}, Landroid/graphics/RectF;->width()F

    move-result v7

    iget-object v9, v0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    invoke-virtual {v9}, Landroid/graphics/RectF;->height()F

    move-result v9

    invoke-static {v7, v9}, Ljava/lang/Math;->min(FF)F

    move-result v7

    div-float/2addr v7, v8

    invoke-static {v4, v7, v1}, Ldev/flexy/controlcenter/TileMenu;->lerp(FFF)F

    move-result v11

    :goto_14d
    iput v11, v0, Ldev/flexy/controlcenter/TileMenu;->radius:F

    .line 729
    iput v3, v0, Ldev/flexy/controlcenter/TileMenu;->menuA:F

    .line 730
    iput v10, v0, Ldev/flexy/controlcenter/TileMenu;->ghostA:F

    .line 731
    mul-float v1, v1, v18

    iput v1, v0, Ldev/flexy/controlcenter/TileMenu;->blurPt:F

    .line 732
    iput v3, v0, Ldev/flexy/controlcenter/TileMenu;->underA:F

    .line 733
    iget-object v1, v0, Ldev/flexy/controlcenter/TileMenu;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    iput v3, v1, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    .line 734
    goto/16 :goto_25e

    .line 735
    :cond_15f
    sub-float v1, v1, v20

    .line 736
    invoke-static {v1}, Ldev/flexy/controlcenter/TileMenu;->spring(F)F

    move-result v7

    .line 737
    iget-object v12, v0, Ldev/flexy/controlcenter/TileMenu;->rest:Landroid/graphics/RectF;

    invoke-virtual {v12}, Landroid/graphics/RectF;->height()F

    move-result v12

    const v14, 0x3de147ae    # 0.11f

    mul-float/2addr v12, v14

    const v19, 0x3db851ec    # 0.09f

    div-float v13, v1, v19

    const/high16 v6, 0x3fc00000    # 1.5f

    invoke-static {v13, v6}, Ldev/flexy/controlcenter/TileMenu;->bump(FF)F

    move-result v6

    mul-float/2addr v12, v6

    .line 738
    iget-object v6, v0, Ldev/flexy/controlcenter/TileMenu;->rest:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->height()F

    move-result v6

    mul-float/2addr v6, v14

    div-float v13, v1, v20

    const v14, 0x3f333333    # 0.7f

    invoke-static {v13, v14}, Ldev/flexy/controlcenter/TileMenu;->bump(FF)F

    move-result v13

    mul-float/2addr v6, v13

    .line 739
    iget-object v13, v0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget-object v14, v0, Ldev/flexy/controlcenter/TileMenu;->sqz:Landroid/graphics/RectF;

    iget v14, v14, Landroid/graphics/RectF;->left:F

    iget-object v3, v0, Ldev/flexy/controlcenter/TileMenu;->cur:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    invoke-static {v14, v3, v7}, Ldev/flexy/controlcenter/TileMenu;->lerp(FFF)F

    move-result v3

    iget-object v14, v0, Ldev/flexy/controlcenter/TileMenu;->sqz:Landroid/graphics/RectF;

    iget v14, v14, Landroid/graphics/RectF;->top:F

    iget-object v15, v0, Ldev/flexy/controlcenter/TileMenu;->cur:Landroid/graphics/RectF;

    iget v15, v15, Landroid/graphics/RectF;->top:F

    invoke-static {v14, v15, v7}, Ldev/flexy/controlcenter/TileMenu;->lerp(FFF)F

    move-result v14

    sub-float/2addr v14, v12

    div-float/2addr v6, v8

    add-float/2addr v14, v6

    iget-object v15, v0, Ldev/flexy/controlcenter/TileMenu;->sqz:Landroid/graphics/RectF;

    iget v15, v15, Landroid/graphics/RectF;->right:F

    iget-object v10, v0, Ldev/flexy/controlcenter/TileMenu;->cur:Landroid/graphics/RectF;

    iget v10, v10, Landroid/graphics/RectF;->right:F

    .line 740
    invoke-static {v15, v10, v7}, Ldev/flexy/controlcenter/TileMenu;->lerp(FFF)F

    move-result v10

    iget-object v15, v0, Ldev/flexy/controlcenter/TileMenu;->sqz:Landroid/graphics/RectF;

    iget v15, v15, Landroid/graphics/RectF;->bottom:F

    iget-object v4, v0, Ldev/flexy/controlcenter/TileMenu;->cur:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->bottom:F

    invoke-static {v15, v4, v7}, Ldev/flexy/controlcenter/TileMenu;->lerp(FFF)F

    move-result v4

    sub-float/2addr v4, v12

    sub-float/2addr v4, v6

    .line 739
    invoke-virtual {v13, v3, v14, v10, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 741
    iget-boolean v3, v0, Ldev/flexy/controlcenter/TileMenu;->page:Z

    if-eqz v3, :cond_1cb

    goto :goto_1dd

    :cond_1cb
    iget-object v3, v0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    iget-object v4, v0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->height()F

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    div-float v11, v3, v8

    .line 742
    :goto_1dd
    iget v3, v0, Ldev/flexy/controlcenter/TileMenu;->toRadius:F

    const v4, 0x3e083127    # 0.133f

    sub-float v4, v1, v4

    div-float/2addr v4, v9

    invoke-static {v4}, Ldev/flexy/controlcenter/TileMenu;->smooth(F)F

    move-result v4

    invoke-static {v11, v3, v4}, Ldev/flexy/controlcenter/TileMenu;->lerp(FFF)F

    move-result v3

    iput v3, v0, Ldev/flexy/controlcenter/TileMenu;->radius:F

    .line 743
    const v3, 0x3c88ce70    # 0.0167f

    sub-float v3, v1, v3

    div-float v3, v3, v21

    invoke-static {v3}, Ldev/flexy/controlcenter/TileMenu;->smooth(F)F

    move-result v3

    iput v3, v0, Ldev/flexy/controlcenter/TileMenu;->menuA:F

    .line 744
    const v3, 0x3d889a02    # 0.0667f

    div-float v3, v1, v3

    invoke-static {v3}, Ldev/flexy/controlcenter/TileMenu;->smooth(F)F

    move-result v3

    const/high16 v4, 0x3f800000    # 1.0f

    sub-float v10, v4, v3

    iput v10, v0, Ldev/flexy/controlcenter/TileMenu;->ghostA:F

    .line 745
    div-float v3, v1, v16

    invoke-static {v3}, Ldev/flexy/controlcenter/TileMenu;->smooth(F)F

    move-result v3

    const v6, 0x3eb33333    # 0.35f

    mul-float/2addr v3, v6

    sub-float v6, v1, v17

    div-float/2addr v6, v9

    invoke-static {v6}, Ldev/flexy/controlcenter/TileMenu;->smooth(F)F

    move-result v6

    sub-float v10, v4, v6

    mul-float/2addr v3, v10

    iput v3, v0, Ldev/flexy/controlcenter/TileMenu;->underA:F

    .line 746
    const/high16 v3, 0x40400000    # 3.0f

    iput v3, v0, Ldev/flexy/controlcenter/TileMenu;->underBlur:F

    .line 747
    const v3, 0x3e6e978d    # 0.233f

    div-float v3, v1, v3

    invoke-static {v3}, Ldev/flexy/controlcenter/TileMenu;->smooth(F)F

    move-result v3

    sub-float v10, v4, v3

    mul-float v10, v10, v18

    iput v10, v0, Ldev/flexy/controlcenter/TileMenu;->blurPt:F

    .line 748
    iget-object v3, v0, Ldev/flexy/controlcenter/TileMenu;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    const/4 v6, 0x0

    invoke-static {v6, v7}, Ljava/lang/Math;->max(FF)F

    move-result v7

    invoke-static {v4, v7}, Ljava/lang/Math;->min(FF)F

    move-result v6

    iput v6, v3, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    .line 749
    const v3, 0x3f19999a    # 0.6f

    cmpg-float v1, v1, v3

    if-gez v1, :cond_24a

    .line 750
    const/4 v5, 0x1

    goto :goto_25e

    .line 752
    :cond_24a
    iget-object v1, v0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget-object v3, v0, Ldev/flexy/controlcenter/TileMenu;->cur:Landroid/graphics/RectF;

    invoke-virtual {v1, v3}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 753
    iget v1, v0, Ldev/flexy/controlcenter/TileMenu;->toRadius:F

    iput v1, v0, Ldev/flexy/controlcenter/TileMenu;->radius:F

    .line 754
    iget-object v1, v0, Ldev/flexy/controlcenter/TileMenu;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    const/high16 v3, 0x3f800000    # 1.0f

    iput v3, v1, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    .line 755
    const/4 v1, 0x0

    iput v1, v0, Ldev/flexy/controlcenter/TileMenu;->underA:F

    .line 758
    :goto_25e
    if-gez v2, :cond_262

    const/4 v1, 0x1

    goto :goto_263

    :cond_262
    const/4 v1, 0x0

    :goto_263
    or-int/2addr v1, v5

    .line 759
    const/high16 v2, 0x3f800000    # 1.0f

    iput v2, v0, Ldev/flexy/controlcenter/TileMenu;->glassA:F

    .line 760
    const/4 v2, 0x0

    iput-boolean v2, v0, Ldev/flexy/controlcenter/TileMenu;->handing:Z

    .line 761
    move v2, v1

    const/4 v1, 0x0

    const/4 v3, 0x0

    goto/16 :goto_455

    .line 762
    :cond_270
    iget v3, v0, Ldev/flexy/controlcenter/TileMenu;->closeT:F

    const/4 v4, 0x0

    cmpg-float v3, v3, v4

    if-gez v3, :cond_290

    .line 763
    iput v4, v0, Ldev/flexy/controlcenter/TileMenu;->closeT:F

    .line 764
    iget-object v2, v0, Ldev/flexy/controlcenter/TileMenu;->closeFrom:Landroid/graphics/RectF;

    iget-object v3, v0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    invoke-virtual {v2, v3}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 765
    iget v2, v0, Ldev/flexy/controlcenter/TileMenu;->radius:F

    iput v2, v0, Ldev/flexy/controlcenter/TileMenu;->closeFromR:F

    .line 766
    const/4 v2, 0x0

    iput-boolean v2, v0, Ldev/flexy/controlcenter/TileMenu;->finger:Z

    .line 767
    const/4 v2, 0x0

    iput-object v2, v0, Ldev/flexy/controlcenter/TileMenu;->hit:Ldev/flexy/controlcenter/TileMenu$R;

    .line 768
    iget-object v2, v0, Ldev/flexy/controlcenter/TileMenu;->pillA:Ldev/flexy/controlcenter/TileMenu$Sp;

    const/4 v3, 0x0

    iput v3, v2, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    goto :goto_295

    .line 770
    :cond_290
    iget v3, v0, Ldev/flexy/controlcenter/TileMenu;->closeT:F

    add-float/2addr v3, v2

    iput v3, v0, Ldev/flexy/controlcenter/TileMenu;->closeT:F

    .line 772
    :goto_295
    iget v2, v0, Ldev/flexy/controlcenter/TileMenu;->closeT:F

    .line 773
    nop

    .line 775
    iget-boolean v3, v0, Ldev/flexy/controlcenter/TileMenu;->quick:Z

    if-nez v3, :cond_2c4

    iget v3, v0, Ldev/flexy/controlcenter/TileMenu;->lastAlpha:F

    const v4, 0x3f7851ec    # 0.97f

    cmpg-float v3, v3, v4

    if-ltz v3, :cond_2b1

    iget-boolean v3, v0, Ldev/flexy/controlcenter/TileMenu;->page:Z

    if-nez v3, :cond_2c4

    invoke-virtual/range {p1 .. p1}, Ldev/flexy/controlcenter/CCView;->topPanel()Ldev/flexy/controlcenter/Panel;

    move-result-object v1

    instance-of v1, v1, Ldev/flexy/controlcenter/ConnExpanded;

    if-nez v1, :cond_2c4

    .line 776
    :cond_2b1
    const/4 v1, 0x1

    iput-boolean v1, v0, Ldev/flexy/controlcenter/TileMenu;->quick:Z

    .line 777
    const/4 v1, 0x0

    iput v1, v0, Ldev/flexy/controlcenter/TileMenu;->closeT:F

    .line 778
    nop

    .line 779
    iget-object v1, v0, Ldev/flexy/controlcenter/TileMenu;->closeFrom:Landroid/graphics/RectF;

    iget-object v2, v0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    invoke-virtual {v1, v2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 780
    iget v1, v0, Ldev/flexy/controlcenter/TileMenu;->radius:F

    iput v1, v0, Ldev/flexy/controlcenter/TileMenu;->closeFromR:F

    const/4 v2, 0x0

    .line 782
    :cond_2c4
    div-float v1, v2, v16

    invoke-static {v1}, Ldev/flexy/controlcenter/TileMenu;->smooth(F)F

    move-result v1

    const/high16 v3, 0x3f800000    # 1.0f

    sub-float v10, v3, v1

    iput v10, v0, Ldev/flexy/controlcenter/TileMenu;->menuA:F

    .line 783
    iget-boolean v1, v0, Ldev/flexy/controlcenter/TileMenu;->quick:Z

    if-eqz v1, :cond_2d6

    const/4 v1, 0x0

    goto :goto_2e0

    :cond_2d6
    sub-float v1, v2, v16

    const v3, 0x3da3d70a    # 0.08f

    div-float/2addr v1, v3

    invoke-static {v1}, Ldev/flexy/controlcenter/TileMenu;->smooth(F)F

    move-result v1

    :goto_2e0
    iput v1, v0, Ldev/flexy/controlcenter/TileMenu;->ghostA:F

    .line 785
    iget-boolean v1, v0, Ldev/flexy/controlcenter/TileMenu;->quick:Z

    if-eqz v1, :cond_2e8

    const/4 v1, 0x0

    goto :goto_303

    .line 786
    :cond_2e8
    const v1, 0x3cf5c28f    # 0.03f

    div-float v1, v2, v1

    .line 785
    invoke-static {v1}, Ldev/flexy/controlcenter/TileMenu;->smooth(F)F

    move-result v1

    const v3, 0x3f733333    # 0.95f

    mul-float/2addr v1, v3

    sub-float v3, v2, v21

    const/high16 v4, 0x3e000000    # 0.125f

    div-float/2addr v3, v4

    .line 786
    invoke-static {v3}, Ldev/flexy/controlcenter/TileMenu;->smooth(F)F

    move-result v3

    const/high16 v4, 0x3f800000    # 1.0f

    sub-float v10, v4, v3

    mul-float/2addr v1, v10

    :goto_303
    iput v1, v0, Ldev/flexy/controlcenter/TileMenu;->underA:F

    .line 787
    const/4 v1, 0x0

    iput v1, v0, Ldev/flexy/controlcenter/TileMenu;->underBlur:F

    .line 788
    iget-boolean v1, v0, Ldev/flexy/controlcenter/TileMenu;->quick:Z

    if-eqz v1, :cond_340

    .line 789
    div-float v2, v2, v17

    invoke-static {v2}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v1

    .line 790
    iget-object v2, v0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget-object v3, v0, Ldev/flexy/controlcenter/TileMenu;->closeFrom:Landroid/graphics/RectF;

    invoke-virtual {v2, v3}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 791
    iget v2, v0, Ldev/flexy/controlcenter/TileMenu;->closeFromR:F

    iput v2, v0, Ldev/flexy/controlcenter/TileMenu;->radius:F

    .line 792
    const/4 v2, 0x0

    iput v2, v0, Ldev/flexy/controlcenter/TileMenu;->blurPt:F

    .line 793
    const/4 v2, 0x1

    iput-boolean v2, v0, Ldev/flexy/controlcenter/TileMenu;->handing:Z

    .line 794
    invoke-static {v1}, Ldev/flexy/controlcenter/TileMenu;->smooth(F)F

    move-result v2

    const/high16 v3, 0x3f800000    # 1.0f

    sub-float v10, v3, v2

    iput v10, v0, Ldev/flexy/controlcenter/TileMenu;->glassA:F

    .line 795
    iget-object v2, v0, Ldev/flexy/controlcenter/TileMenu;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    cmpl-float v4, v1, v3

    if-ltz v4, :cond_335

    const/4 v1, 0x0

    goto :goto_33a

    :cond_335
    sub-float v10, v3, v1

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v1, v10

    :goto_33a
    iput v1, v2, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    .line 796
    const/4 v1, 0x0

    const/4 v3, 0x0

    goto/16 :goto_450

    :cond_340
    iget-boolean v1, v0, Ldev/flexy/controlcenter/TileMenu;->page:Z

    if-eqz v1, :cond_388

    const v1, 0x3e4ccccd    # 0.2f

    cmpg-float v3, v2, v1

    if-gez v3, :cond_388

    .line 798
    div-float v1, v2, v1

    invoke-static {v1}, Ldev/flexy/controlcenter/TileMenu;->smooth(F)F

    move-result v1

    .line 799
    iget-object v3, v0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget-object v4, v0, Ldev/flexy/controlcenter/TileMenu;->closeFrom:Landroid/graphics/RectF;

    iget-object v5, v0, Ldev/flexy/controlcenter/TileMenu;->rest:Landroid/graphics/RectF;

    invoke-static {v3, v4, v5, v1}, Ldev/flexy/controlcenter/TileMenu;->lerp(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;F)V

    .line 800
    iget v3, v0, Ldev/flexy/controlcenter/TileMenu;->closeFromR:F

    invoke-static {v3, v11, v1}, Ldev/flexy/controlcenter/TileMenu;->lerp(FFF)F

    move-result v1

    iput v1, v0, Ldev/flexy/controlcenter/TileMenu;->radius:F

    .line 801
    div-float v1, v2, v20

    invoke-static {v1}, Ldev/flexy/controlcenter/TileMenu;->smooth(F)F

    move-result v1

    mul-float v1, v1, v18

    sub-float v2, v2, v21

    div-float v2, v2, v17

    invoke-static {v2}, Ldev/flexy/controlcenter/TileMenu;->smooth(F)F

    move-result v2

    const/high16 v3, 0x3f800000    # 1.0f

    sub-float v10, v3, v2

    mul-float/2addr v1, v10

    iput v1, v0, Ldev/flexy/controlcenter/TileMenu;->blurPt:F

    .line 802
    iput v3, v0, Ldev/flexy/controlcenter/TileMenu;->glassA:F

    .line 803
    const/4 v1, 0x0

    iput-boolean v1, v0, Ldev/flexy/controlcenter/TileMenu;->handing:Z

    .line 804
    iget-object v1, v0, Ldev/flexy/controlcenter/TileMenu;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    const/high16 v2, 0x3f000000    # 0.5f

    iput v2, v1, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    .line 805
    const/4 v1, 0x0

    const/4 v3, 0x0

    goto/16 :goto_450

    :cond_388
    cmpg-float v1, v2, v21

    if-gez v1, :cond_3cf

    .line 806
    div-float v1, v2, v21

    invoke-static {v1}, Ldev/flexy/controlcenter/TileMenu;->smooth(F)F

    move-result v1

    .line 807
    iget-object v3, v0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget-object v4, v0, Ldev/flexy/controlcenter/TileMenu;->closeFrom:Landroid/graphics/RectF;

    iget-object v5, v0, Ldev/flexy/controlcenter/TileMenu;->sqz:Landroid/graphics/RectF;

    invoke-static {v3, v4, v5, v1}, Ldev/flexy/controlcenter/TileMenu;->lerp(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;F)V

    .line 808
    iget v3, v0, Ldev/flexy/controlcenter/TileMenu;->closeFromR:F

    iget-object v4, v0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->width()F

    move-result v4

    iget-object v5, v0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    mul-float/2addr v4, v12

    invoke-static {v3, v4, v1}, Ldev/flexy/controlcenter/TileMenu;->lerp(FFF)F

    move-result v1

    iput v1, v0, Ldev/flexy/controlcenter/TileMenu;->radius:F

    .line 809
    div-float v2, v2, v20

    invoke-static {v2}, Ldev/flexy/controlcenter/TileMenu;->smooth(F)F

    move-result v1

    mul-float v1, v1, v18

    iput v1, v0, Ldev/flexy/controlcenter/TileMenu;->blurPt:F

    .line 810
    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, v0, Ldev/flexy/controlcenter/TileMenu;->glassA:F

    .line 811
    const/4 v1, 0x0

    iput-boolean v1, v0, Ldev/flexy/controlcenter/TileMenu;->handing:Z

    .line 812
    iget-object v1, v0, Ldev/flexy/controlcenter/TileMenu;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    const/high16 v2, 0x3f000000    # 0.5f

    iput v2, v1, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    .line 813
    const/4 v1, 0x0

    const/4 v3, 0x0

    goto/16 :goto_450

    :cond_3cf
    const v1, 0x3e4ccccd    # 0.2f

    cmpg-float v1, v2, v1

    if-gez v1, :cond_419

    .line 814
    sub-float v2, v2, v21

    div-float v1, v2, v21

    invoke-static {v1}, Ldev/flexy/controlcenter/TileMenu;->smooth(F)F

    move-result v1

    .line 815
    iget-object v3, v0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget-object v4, v0, Ldev/flexy/controlcenter/TileMenu;->sqz:Landroid/graphics/RectF;

    iget-object v5, v0, Ldev/flexy/controlcenter/TileMenu;->rest:Landroid/graphics/RectF;

    invoke-static {v3, v4, v5, v1}, Ldev/flexy/controlcenter/TileMenu;->lerp(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;F)V

    .line 816
    iget-object v3, v0, Ldev/flexy/controlcenter/TileMenu;->sqz:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    iget-object v4, v0, Ldev/flexy/controlcenter/TileMenu;->sqz:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->height()F

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    mul-float/2addr v3, v12

    invoke-static {v3, v7, v1}, Ldev/flexy/controlcenter/TileMenu;->lerp(FFF)F

    move-result v1

    iput v1, v0, Ldev/flexy/controlcenter/TileMenu;->radius:F

    .line 817
    div-float v2, v2, v17

    invoke-static {v2}, Ldev/flexy/controlcenter/TileMenu;->smooth(F)F

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float v10, v2, v1

    mul-float v10, v10, v18

    iput v10, v0, Ldev/flexy/controlcenter/TileMenu;->blurPt:F

    .line 818
    iput v2, v0, Ldev/flexy/controlcenter/TileMenu;->glassA:F

    .line 819
    const/4 v1, 0x0

    iput-boolean v1, v0, Ldev/flexy/controlcenter/TileMenu;->handing:Z

    .line 820
    iget-object v2, v0, Ldev/flexy/controlcenter/TileMenu;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    const/high16 v3, 0x3f000000    # 0.5f

    iput v3, v2, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    .line 821
    const/4 v3, 0x0

    goto :goto_450

    .line 822
    :cond_419
    const/4 v1, 0x0

    sub-float v2, v2, v21

    sub-float v2, v2, v21

    div-float v2, v2, v20

    invoke-static {v2}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v2

    .line 823
    iget-object v3, v0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget-object v4, v0, Ldev/flexy/controlcenter/TileMenu;->rest:Landroid/graphics/RectF;

    invoke-virtual {v3, v4}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 824
    iget-boolean v3, v0, Ldev/flexy/controlcenter/TileMenu;->page:Z

    if-eqz v3, :cond_430

    move v7, v11

    :cond_430
    iput v7, v0, Ldev/flexy/controlcenter/TileMenu;->radius:F

    .line 825
    const/4 v3, 0x0

    iput v3, v0, Ldev/flexy/controlcenter/TileMenu;->blurPt:F

    .line 826
    const/4 v3, 0x1

    iput-boolean v3, v0, Ldev/flexy/controlcenter/TileMenu;->handing:Z

    .line 827
    const/high16 v3, 0x3f800000    # 1.0f

    sub-float v10, v3, v2

    iput v10, v0, Ldev/flexy/controlcenter/TileMenu;->glassA:F

    .line 828
    iget-object v4, v0, Ldev/flexy/controlcenter/TileMenu;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    const/high16 v5, 0x40400000    # 3.0f

    div-float/2addr v10, v5

    iput v10, v4, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    .line 829
    cmpl-float v2, v2, v3

    if-ltz v2, :cond_44f

    .line 830
    iget-object v2, v0, Ldev/flexy/controlcenter/TileMenu;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    const/4 v3, 0x0

    iput v3, v2, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    goto :goto_450

    .line 829
    :cond_44f
    const/4 v3, 0x0

    .line 833
    :goto_450
    iget-object v2, v0, Ldev/flexy/controlcenter/TileMenu;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    iput v3, v2, Ldev/flexy/controlcenter/Glass$Spring;->velocity:F

    const/4 v2, 0x1

    .line 835
    :goto_455
    iget-object v4, v0, Ldev/flexy/controlcenter/TileMenu;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    iput v3, v4, Ldev/flexy/controlcenter/Glass$Spring;->velocity:F

    .line 836
    iget v3, v0, Ldev/flexy/controlcenter/TileMenu;->underA:F

    const v4, 0x3b03126f    # 0.002f

    cmpl-float v3, v3, v4

    if-lez v3, :cond_469

    .line 837
    sget v3, Ldev/flexy/controlcenter/TileMenu;->wanted:I

    const/4 v4, 0x1

    add-int/2addr v3, v4

    sput v3, Ldev/flexy/controlcenter/TileMenu;->wanted:I

    goto :goto_46a

    .line 836
    :cond_469
    const/4 v4, 0x1

    .line 839
    :goto_46a
    if-nez v2, :cond_477

    iget-boolean v2, v0, Ldev/flexy/controlcenter/TileMenu;->spinning:Z

    if-nez v2, :cond_477

    iget-boolean v0, v0, Ldev/flexy/controlcenter/TileMenu;->closing:Z

    if-eqz v0, :cond_475

    goto :goto_477

    :cond_475
    move v6, v1

    goto :goto_478

    :cond_477
    :goto_477
    move v6, v4

    :goto_478
    return v6
.end method
