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

.field static final BT_SUB:F = 13.0f

.field static final BT_ZOOM:F = 1.111f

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

.field static final MAX_W:F = 300.0f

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

    .line 146
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/TileMenu;->PENDING:Ljava/util/ArrayList;

    .line 179
    invoke-static {}, Ldev/flexy/controlcenter/TileMenu;->stroke()Landroid/graphics/Paint;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/TileMenu;->STROKE:Landroid/graphics/Paint;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Ldev/flexy/controlcenter/ConnMenu$Model;)V
    .registers 7

    .line 246
    invoke-direct {p0, p2}, Ldev/flexy/controlcenter/ConnMenu;-><init>(Ldev/flexy/controlcenter/ConnMenu$Model;)V

    .line 119
    const/high16 v0, -0x80000000

    iput v0, p0, Ldev/flexy/controlcenter/TileMenu;->built:I

    .line 120
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    .line 124
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Ldev/flexy/controlcenter/TileMenu;->kk:F

    .line 129
    iput v0, p0, Ldev/flexy/controlcenter/TileMenu;->lastAlpha:F

    .line 130
    new-instance v1, Ldev/flexy/controlcenter/Glass$Look;

    invoke-direct {v1}, Ldev/flexy/controlcenter/Glass$Look;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->mixed:Ldev/flexy/controlcenter/Glass$Look;

    .line 133
    iput v0, p0, Ldev/flexy/controlcenter/TileMenu;->drawA:F

    .line 136
    new-instance v1, Ldev/flexy/controlcenter/TileMenu$1;

    invoke-direct {v1, p0}, Ldev/flexy/controlcenter/TileMenu$1;-><init>(Ldev/flexy/controlcenter/TileMenu;)V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->inside:Ldev/flexy/controlcenter/GlassPaint$Backdrop;

    .line 148
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->rest:Landroid/graphics/RectF;

    .line 149
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->sqz:Landroid/graphics/RectF;

    .line 150
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    .line 151
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->goal:Landroid/graphics/RectF;

    .line 152
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->old:Landroid/graphics/RectF;

    .line 153
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->cur:Landroid/graphics/RectF;

    .line 154
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->closeFrom:Landroid/graphics/RectF;

    .line 155
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->tmp:Landroid/graphics/RectF;

    .line 158
    const/high16 v1, -0x40800000    # -1.0f

    iput v1, p0, Ldev/flexy/controlcenter/TileMenu;->closeT:F

    .line 160
    iput v0, p0, Ldev/flexy/controlcenter/TileMenu;->glassA:F

    .line 162
    iput v0, p0, Ldev/flexy/controlcenter/TileMenu;->ghostA:F

    .line 165
    new-instance v1, Ldev/flexy/controlcenter/TileMenu$Sp;

    invoke-direct {v1, v0}, Ldev/flexy/controlcenter/TileMenu$Sp;-><init>(F)V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->resize:Ldev/flexy/controlcenter/TileMenu$Sp;

    .line 166
    new-instance v1, Ldev/flexy/controlcenter/TileMenu$Sp;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Ldev/flexy/controlcenter/TileMenu$Sp;-><init>(F)V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->pillY:Ldev/flexy/controlcenter/TileMenu$Sp;

    .line 167
    new-instance v1, Ldev/flexy/controlcenter/TileMenu$Sp;

    const/high16 v3, 0x41f00000    # 30.0f

    invoke-direct {v1, v3}, Ldev/flexy/controlcenter/TileMenu$Sp;-><init>(F)V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->pillH:Ldev/flexy/controlcenter/TileMenu$Sp;

    .line 168
    new-instance v1, Ldev/flexy/controlcenter/TileMenu$Sp;

    invoke-direct {v1, v2}, Ldev/flexy/controlcenter/TileMenu$Sp;-><init>(F)V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->pillA:Ldev/flexy/controlcenter/TileMenu$Sp;

    .line 169
    new-instance v1, Ldev/flexy/controlcenter/TileMenu$Sp;

    invoke-direct {v1, v2}, Ldev/flexy/controlcenter/TileMenu$Sp;-><init>(F)V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->sTop:Ldev/flexy/controlcenter/TileMenu$Sp;

    .line 170
    new-instance v1, Ldev/flexy/controlcenter/TileMenu$Sp;

    invoke-direct {v1, v2}, Ldev/flexy/controlcenter/TileMenu$Sp;-><init>(F)V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->sBottom:Ldev/flexy/controlcenter/TileMenu$Sp;

    .line 171
    new-instance v1, Ldev/flexy/controlcenter/TileMenu$Sp;

    invoke-direct {v1, v2}, Ldev/flexy/controlcenter/TileMenu$Sp;-><init>(F)V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->sSide:Ldev/flexy/controlcenter/TileMenu$Sp;

    .line 177
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->path:Landroid/graphics/Path;

    .line 178
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->pill:Landroid/graphics/RectF;

    .line 247
    iput-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->id:Ljava/lang/String;

    .line 248
    iput-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->model:Ldev/flexy/controlcenter/ConnMenu$Model;

    .line 249
    const-string p2, "bluetooth"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_b5

    const v0, 0x3f8e353f    # 1.111f

    :cond_b5
    iput v0, p0, Ldev/flexy/controlcenter/TileMenu;->zm:F

    .line 250
    return-void
.end method

.method static synthetic access$000(Ldev/flexy/controlcenter/TileMenu;Landroid/graphics/Canvas;)V
    .registers 2

    .line 43
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/TileMenu;->drawInside(Landroid/graphics/Canvas;)V

    return-void
.end method

.method static backStart()F
    .registers 1

    .line 300
    sget v0, Ldev/flexy/controlcenter/TileMenu;->backStart:F

    return v0
.end method

.method private static bump(FF)F
    .registers 6

    .line 613
    const/4 v0, 0x0

    cmpg-float v1, p0, v0

    if-gtz v1, :cond_6

    .line 614
    return v0

    .line 616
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

    .line 1081
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 1082
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->path:Landroid/graphics/Path;

    const/high16 v1, 0x40880000    # 4.25f

    mul-float/2addr v1, p4

    sub-float v2, p2, v1

    const v3, 0x3eb33333    # 0.35f

    mul-float/2addr v3, p4

    add-float/2addr v3, p3

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1083
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->path:Landroid/graphics/Path;

    const v2, 0x3f933333    # 1.15f

    mul-float/2addr v2, p4

    sub-float v2, p2, v2

    const v3, 0x405ccccd    # 3.45f

    mul-float/2addr v3, p4

    add-float/2addr v3, p3

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1084
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->path:Landroid/graphics/Path;

    add-float/2addr p2, v1

    const v1, 0x40766666    # 3.85f

    mul-float/2addr v1, p4

    sub-float/2addr p3, v1

    invoke-virtual {v0, p2, p3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1085
    sget-object p2, Ldev/flexy/controlcenter/TileMenu;->STROKE:Landroid/graphics/Paint;

    invoke-virtual {p2, p5}, Landroid/graphics/Paint;->setColor(I)V

    .line 1086
    sget-object p2, Ldev/flexy/controlcenter/TileMenu;->STROKE:Landroid/graphics/Paint;

    const/high16 p3, 0x3fe00000    # 1.75f

    mul-float/2addr p4, p3

    invoke-virtual {p2, p4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1087
    iget-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->path:Landroid/graphics/Path;

    sget-object p3, Ldev/flexy/controlcenter/TileMenu;->STROKE:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1088
    return-void
.end method

.method static drawFrame(Ldev/flexy/controlcenter/CCView;Landroid/graphics/Canvas;)V
    .registers 7

    .line 803
    sget v0, Ldev/flexy/controlcenter/TileMenu;->wanted:I

    .line 804
    const/4 v1, 0x0

    sput v1, Ldev/flexy/controlcenter/TileMenu;->wanted:I

    .line 805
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

    .line 809
    :cond_19
    sget-object v0, Ldev/flexy/controlcenter/TileMenu;->PENDING:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 810
    nop

    .line 812
    const/4 v0, 0x1

    :try_start_20
    sget-object v2, Ldev/flexy/controlcenter/TileMenu;->frame:Landroid/graphics/RenderNode;

    if-nez v2, :cond_2d

    .line 813
    new-instance v2, Landroid/graphics/RenderNode;

    const-string v3, "cc-under-tile-menu"

    invoke-direct {v2, v3}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    sput-object v2, Ldev/flexy/controlcenter/TileMenu;->frame:Landroid/graphics/RenderNode;

    .line 815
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

    .line 816
    sget-object v2, Ldev/flexy/controlcenter/TileMenu;->frame:Landroid/graphics/RenderNode;

    invoke-virtual {v2}, Landroid/graphics/RenderNode;->beginRecording()Landroid/graphics/RecordingCanvas;

    move-result-object v2

    .line 817
    sput-boolean v0, Ldev/flexy/controlcenter/TileMenu;->deferring:Z
    :try_end_4a
    .catchall {:try_start_20 .. :try_end_4a} :catchall_68

    .line 819
    :try_start_4a
    invoke-virtual {p0, v2}, Ldev/flexy/controlcenter/CCView;->drawSafely(Landroid/graphics/Canvas;)V
    :try_end_4d
    .catchall {:try_start_4a .. :try_end_4d} :catchall_5f

    .line 821
    :try_start_4d
    sput-boolean v1, Ldev/flexy/controlcenter/TileMenu;->deferring:Z

    .line 822
    sget-object v2, Ldev/flexy/controlcenter/TileMenu;->frame:Landroid/graphics/RenderNode;

    invoke-virtual {v2}, Landroid/graphics/RenderNode;->endRecording()V
    :try_end_54
    .catchall {:try_start_4d .. :try_end_54} :catchall_68

    .line 823
    nop

    .line 824
    nop

    .line 825
    :try_start_56
    sget-object v1, Ldev/flexy/controlcenter/TileMenu;->frame:Landroid/graphics/RenderNode;

    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V
    :try_end_5b
    .catchall {:try_start_56 .. :try_end_5b} :catchall_5c

    .line 834
    goto :goto_7b

    .line 826
    :catchall_5c
    move-exception v2

    move v1, v0

    goto :goto_69

    .line 821
    :catchall_5f
    move-exception v2

    :try_start_60
    sput-boolean v1, Ldev/flexy/controlcenter/TileMenu;->deferring:Z

    .line 822
    sget-object v3, Ldev/flexy/controlcenter/TileMenu;->frame:Landroid/graphics/RenderNode;

    invoke-virtual {v3}, Landroid/graphics/RenderNode;->endRecording()V

    .line 823
    throw v2
    :try_end_68
    .catchall {:try_start_60 .. :try_end_68} :catchall_68

    .line 826
    :catchall_68
    move-exception v2

    .line 827
    :goto_69
    sput-boolean v0, Ldev/flexy/controlcenter/TileMenu;->lensBroken:Z

    .line 828
    const-string v3, "tile menu: inner glass"

    invoke-static {v3, v2}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 829
    if-nez v1, :cond_7b

    .line 830
    sget-object v0, Ldev/flexy/controlcenter/TileMenu;->PENDING:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 831
    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/CCView;->drawSafely(Landroid/graphics/Canvas;)V

    .line 832
    return-void

    .line 835
    :cond_7b
    :goto_7b
    new-instance v1, Ljava/util/ArrayList;

    sget-object v2, Ldev/flexy/controlcenter/TileMenu;->PENDING:Ljava/util/ArrayList;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 836
    sget-object v2, Ldev/flexy/controlcenter/TileMenu;->PENDING:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 837
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_8b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_a4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/flexy/controlcenter/TileMenu;

    .line 839
    :try_start_97
    iget v3, v2, Ldev/flexy/controlcenter/TileMenu;->drawA:F

    invoke-direct {v2, p1, p0, v3, v0}, Ldev/flexy/controlcenter/TileMenu;->drawMenu(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FZ)V
    :try_end_9c
    .catchall {:try_start_97 .. :try_end_9c} :catchall_9d

    .line 842
    goto :goto_a3

    .line 840
    :catchall_9d
    move-exception v2

    .line 841
    const-string v3, "tile menu draw"

    invoke-static {v3, v2}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 843
    :goto_a3
    goto :goto_8b

    .line 844
    :cond_a4
    return-void

    .line 806
    :cond_a5
    :goto_a5
    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/CCView;->drawSafely(Landroid/graphics/Canvas;)V

    .line 807
    return-void
.end method

.method private drawInside(Landroid/graphics/Canvas;)V
    .registers 13

    .line 937
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->view:Ldev/flexy/controlcenter/CCView;

    .line 938
    if-nez v0, :cond_5

    .line 939
    return-void

    .line 941
    :cond_5
    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->floor(D)D

    move-result-wide v1

    double-to-int v1, v1

    .line 942
    iget-object v2, p0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->floor(D)D

    move-result-wide v2

    double-to-int v2, v2

    .line 943
    iget-object v3, p0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v3

    double-to-int v3, v3

    .line 944
    iget-object v4, p0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->bottom:F

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v4

    double-to-int v4, v4

    .line 945
    sget-object v5, Ldev/flexy/controlcenter/TileMenu;->frame:Landroid/graphics/RenderNode;

    .line 946
    iget v6, p0, Ldev/flexy/controlcenter/TileMenu;->underNow:F

    const v7, 0x3b03126f    # 0.002f

    cmpl-float v6, v6, v7

    const/high16 v8, 0x3f000000    # 0.5f

    if-lez v6, :cond_94

    if-eqz v5, :cond_94

    .line 947
    iget-object v6, p0, Ldev/flexy/controlcenter/TileMenu;->under:Landroid/graphics/RenderNode;

    if-nez v6, :cond_49

    .line 948
    new-instance v6, Landroid/graphics/RenderNode;

    const-string v9, "cc-tile-menu-under"

    invoke-direct {v6, v9}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    iput-object v6, p0, Ldev/flexy/controlcenter/TileMenu;->under:Landroid/graphics/RenderNode;

    .line 950
    :cond_49
    iget-object v6, p0, Ldev/flexy/controlcenter/TileMenu;->under:Landroid/graphics/RenderNode;

    invoke-virtual {v6, v1, v2, v3, v4}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    .line 951
    iget-object v6, p0, Ldev/flexy/controlcenter/TileMenu;->under:Landroid/graphics/RenderNode;

    invoke-virtual {v6}, Landroid/graphics/RenderNode;->beginRecording()Landroid/graphics/RecordingCanvas;

    move-result-object v6

    .line 953
    neg-int v9, v1

    int-to-float v9, v9

    neg-int v10, v2

    int-to-float v10, v10

    :try_start_58
    invoke-virtual {v6, v9, v10}, Landroid/graphics/RecordingCanvas;->translate(FF)V

    .line 954
    invoke-virtual {v6, v5}, Landroid/graphics/RecordingCanvas;->drawRenderNode(Landroid/graphics/RenderNode;)V
    :try_end_5e
    .catchall {:try_start_58 .. :try_end_5e} :catchall_8d

    .line 956
    iget-object v5, p0, Ldev/flexy/controlcenter/TileMenu;->under:Landroid/graphics/RenderNode;

    invoke-virtual {v5}, Landroid/graphics/RenderNode;->endRecording()V

    .line 957
    nop

    .line 958
    iget v5, p0, Ldev/flexy/controlcenter/TileMenu;->underBlur:F

    invoke-virtual {v0}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v6

    mul-float/2addr v5, v6

    .line 959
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

    .line 960
    iget-object v5, p0, Ldev/flexy/controlcenter/TileMenu;->under:Landroid/graphics/RenderNode;

    iget v6, p0, Ldev/flexy/controlcenter/TileMenu;->underNow:F

    invoke-static {v6}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v6

    invoke-virtual {v5, v6}, Landroid/graphics/RenderNode;->setAlpha(F)Z

    .line 961
    iget-object v5, p0, Ldev/flexy/controlcenter/TileMenu;->under:Landroid/graphics/RenderNode;

    invoke-virtual {p1, v5}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    goto :goto_94

    .line 956
    :catchall_8d
    move-exception p1

    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->under:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->endRecording()V

    .line 957
    throw p1

    .line 963
    :cond_94
    :goto_94
    iget v5, p0, Ldev/flexy/controlcenter/TileMenu;->menuA:F

    cmpg-float v5, v5, v7

    if-gtz v5, :cond_a4

    iget v5, p0, Ldev/flexy/controlcenter/TileMenu;->ghostA:F

    cmpg-float v5, v5, v7

    if-gtz v5, :cond_a4

    .line 964
    const/4 p1, 0x0

    iput-boolean p1, p0, Ldev/flexy/controlcenter/TileMenu;->spinning:Z

    .line 965
    return-void

    .line 967
    :cond_a4
    iget v5, p0, Ldev/flexy/controlcenter/TileMenu;->blurPt:F

    invoke-virtual {v0}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v6

    mul-float/2addr v5, v6

    .line 968
    cmpl-float v6, v5, v8

    if-lez v6, :cond_f1

    .line 969
    iget-object v6, p0, Ldev/flexy/controlcenter/TileMenu;->node:Landroid/graphics/RenderNode;

    if-nez v6, :cond_bc

    .line 970
    new-instance v6, Landroid/graphics/RenderNode;

    const-string v7, "cc-tile-menu"

    invoke-direct {v6, v7}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    iput-object v6, p0, Ldev/flexy/controlcenter/TileMenu;->node:Landroid/graphics/RenderNode;

    .line 972
    :cond_bc
    iget-object v6, p0, Ldev/flexy/controlcenter/TileMenu;->node:Landroid/graphics/RenderNode;

    invoke-virtual {v6, v1, v2, v3, v4}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    .line 973
    iget-object v3, p0, Ldev/flexy/controlcenter/TileMenu;->node:Landroid/graphics/RenderNode;

    invoke-virtual {v3}, Landroid/graphics/RenderNode;->beginRecording()Landroid/graphics/RecordingCanvas;

    move-result-object v3

    .line 975
    neg-int v1, v1

    int-to-float v1, v1

    neg-int v2, v2

    int-to-float v2, v2

    :try_start_cb
    invoke-virtual {v3, v1, v2}, Landroid/graphics/RecordingCanvas;->translate(FF)V

    .line 976
    iget v1, p0, Ldev/flexy/controlcenter/TileMenu;->drawA:F

    invoke-direct {p0, v3, v0, v1}, Ldev/flexy/controlcenter/TileMenu;->paint(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    :try_end_d3
    .catchall {:try_start_cb .. :try_end_d3} :catchall_ea

    .line 978
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->node:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->endRecording()V

    .line 979
    nop

    .line 980
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->node:Landroid/graphics/RenderNode;

    sget-object v1, Landroid/graphics/Shader$TileMode;->DECAL:Landroid/graphics/Shader$TileMode;

    invoke-static {v5, v5, v1}, Landroid/graphics/RenderEffect;->createBlurEffect(FFLandroid/graphics/Shader$TileMode;)Landroid/graphics/RenderEffect;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/RenderNode;->setRenderEffect(Landroid/graphics/RenderEffect;)Z

    .line 981
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->node:Landroid/graphics/RenderNode;

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    .line 982
    goto :goto_f6

    .line 978
    :catchall_ea
    move-exception p1

    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->node:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->endRecording()V

    .line 979
    throw p1

    .line 983
    :cond_f1
    iget v1, p0, Ldev/flexy/controlcenter/TileMenu;->drawA:F

    invoke-direct {p0, p1, v0, v1}, Ldev/flexy/controlcenter/TileMenu;->paint(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V

    .line 985
    :goto_f6
    return-void
.end method

.method private drawMenu(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FZ)V
    .registers 22

    .line 847
    move-object/from16 v1, p0

    move-object/from16 v10, p1

    move-object/from16 v11, p2

    iget v0, v1, Ldev/flexy/controlcenter/TileMenu;->glassA:F

    mul-float v12, p3, v0

    .line 848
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

    .line 851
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

    .line 854
    iget-object v2, v1, Ldev/flexy/controlcenter/TileMenu;->look:Ldev/flexy/controlcenter/Glass$Look;

    if-eqz v2, :cond_49

    iget-object v2, v1, Ldev/flexy/controlcenter/TileMenu;->look:Ldev/flexy/controlcenter/Glass$Look;

    goto :goto_4b

    :cond_49
    sget-object v2, Ldev/flexy/controlcenter/CCView;->LOOK_MENU:Ldev/flexy/controlcenter/Glass$Look;

    .line 855
    :goto_4b
    nop

    .line 856
    iget-object v3, v1, Ldev/flexy/controlcenter/TileMenu;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    iget v3, v3, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    mul-float/2addr v3, v4

    invoke-static {v3}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v3

    sub-float v3, v13, v3

    .line 857
    iget-boolean v4, v1, Ldev/flexy/controlcenter/TileMenu;->closing:Z

    if-eqz v4, :cond_6e

    iget-boolean v4, v1, Ldev/flexy/controlcenter/TileMenu;->quick:Z

    if-nez v4, :cond_6e

    .line 858
    iget v4, v1, Ldev/flexy/controlcenter/TileMenu;->menuA:F

    const/high16 v5, 0x40400000    # 3.0f

    mul-float/2addr v4, v5

    invoke-static {v4}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v4

    sub-float v4, v13, v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 860
    :cond_6e
    sget-object v4, Ldev/flexy/controlcenter/ConnExpanded;->TILE_LOOK:Ldev/flexy/controlcenter/Glass$Look;

    if-eqz v4, :cond_83

    const v4, 0x3a83126f    # 0.001f

    cmpl-float v4, v3, v4

    if-lez v4, :cond_83

    .line 861
    iget-object v4, v1, Ldev/flexy/controlcenter/TileMenu;->mixed:Ldev/flexy/controlcenter/Glass$Look;

    sget-object v5, Ldev/flexy/controlcenter/ConnExpanded;->TILE_LOOK:Ldev/flexy/controlcenter/Glass$Look;

    invoke-virtual {v4, v2, v5, v3}, Ldev/flexy/controlcenter/Glass$Look;->lerp(Ldev/flexy/controlcenter/Glass$Look;Ldev/flexy/controlcenter/Glass$Look;F)Ldev/flexy/controlcenter/Glass$Look;

    move-result-object v2

    move-object v4, v2

    goto :goto_84

    .line 863
    :cond_83
    move-object v4, v2

    :goto_84
    const/4 v15, 0x1

    sput-boolean v15, Ldev/flexy/controlcenter/Capsule;->exact:Z

    .line 865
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

    .line 867
    sput-boolean v15, Ldev/flexy/controlcenter/Capsule;->exact:Z

    .line 868
    nop

    .line 869
    const/4 v2, 0x0

    if-eqz p4, :cond_a6

    sget-object v3, Ldev/flexy/controlcenter/TileMenu;->frame:Landroid/graphics/RenderNode;

    if-eqz v3, :cond_a6

    iget v3, v1, Ldev/flexy/controlcenter/TileMenu;->underA:F

    goto :goto_a7

    :cond_a6
    move v3, v2

    .line 870
    :goto_a7
    iget v4, v1, Ldev/flexy/controlcenter/TileMenu;->menuA:F

    cmpg-float v4, v4, v0

    if-gtz v4, :cond_ba

    iget v4, v1, Ldev/flexy/controlcenter/TileMenu;->ghostA:F

    cmpg-float v4, v4, v0

    if-gtz v4, :cond_ba

    cmpg-float v0, v3, v0

    if-gtz v0, :cond_ba

    .line 871
    iput-boolean v15, v1, Ldev/flexy/controlcenter/TileMenu;->spinning:Z

    .line 872
    return-void

    .line 874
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

    .line 877
    :try_start_cc
    iget-object v0, v1, Ldev/flexy/controlcenter/TileMenu;->lens:Ldev/flexy/controlcenter/GlassPaint;

    if-nez v0, :cond_db

    .line 878
    new-instance v0, Ldev/flexy/controlcenter/GlassPaint;

    invoke-virtual/range {p2 .. p2}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v5

    invoke-direct {v0, v5}, Ldev/flexy/controlcenter/GlassPaint;-><init>(F)V

    iput-object v0, v1, Ldev/flexy/controlcenter/TileMenu;->lens:Ldev/flexy/controlcenter/GlassPaint;

    .line 880
    :cond_db
    invoke-direct {v1, v11}, Ldev/flexy/controlcenter/TileMenu;->unit(Ldev/flexy/controlcenter/CCView;)F

    move-result v0

    .line 881
    iget-object v5, v1, Ldev/flexy/controlcenter/TileMenu;->lens:Ldev/flexy/controlcenter/GlassPaint;

    iput v15, v5, Ldev/flexy/controlcenter/GlassPaint;->surface:I

    .line 882
    iget-object v5, v1, Ldev/flexy/controlcenter/TileMenu;->lens:Ldev/flexy/controlcenter/GlassPaint;

    iput v2, v5, Ldev/flexy/controlcenter/GlassPaint;->blur:F

    .line 883
    iget-object v5, v1, Ldev/flexy/controlcenter/TileMenu;->lens:Ldev/flexy/controlcenter/GlassPaint;

    iput v13, v5, Ldev/flexy/controlcenter/GlassPaint;->saturation:F

    .line 884
    iget-object v5, v1, Ldev/flexy/controlcenter/TileMenu;->lens:Ldev/flexy/controlcenter/GlassPaint;

    iput-boolean v15, v5, Ldev/flexy/controlcenter/GlassPaint;->dispersion:Z

    .line 885
    iget-object v5, v1, Ldev/flexy/controlcenter/TileMenu;->lens:Ldev/flexy/controlcenter/GlassPaint;

    iput v2, v5, Ldev/flexy/controlcenter/GlassPaint;->shadowAlpha:F

    .line 886
    iget-object v5, v1, Ldev/flexy/controlcenter/TileMenu;->lens:Ldev/flexy/controlcenter/GlassPaint;

    iput v2, v5, Ldev/flexy/controlcenter/GlassPaint;->innerAlpha:F

    .line 887
    iget-object v5, v1, Ldev/flexy/controlcenter/TileMenu;->lens:Ldev/flexy/controlcenter/GlassPaint;

    iput v2, v5, Ldev/flexy/controlcenter/GlassPaint;->pressAlpha:F

    .line 888
    iget-object v2, v1, Ldev/flexy/controlcenter/TileMenu;->lens:Ldev/flexy/controlcenter/GlassPaint;

    const/high16 v5, 0x41400000    # 12.0f

    mul-float/2addr v5, v0

    iput v5, v2, Ldev/flexy/controlcenter/GlassPaint;->lensHeight:F

    .line 889
    iget-object v2, v1, Ldev/flexy/controlcenter/TileMenu;->lens:Ldev/flexy/controlcenter/GlassPaint;

    const/high16 v5, 0x41a00000    # 20.0f

    mul-float/2addr v0, v5

    iput v0, v2, Ldev/flexy/controlcenter/GlassPaint;->lensAmount:F

    .line 890
    iget-object v0, v1, Ldev/flexy/controlcenter/TileMenu;->lens:Ldev/flexy/controlcenter/GlassPaint;

    mul-float v2, v12, v4

    iput v2, v0, Ldev/flexy/controlcenter/GlassPaint;->rimAlpha:F

    .line 891
    iput v12, v1, Ldev/flexy/controlcenter/TileMenu;->drawA:F

    .line 892
    iput v3, v1, Ldev/flexy/controlcenter/TileMenu;->underNow:F

    .line 893
    iget-object v0, v1, Ldev/flexy/controlcenter/TileMenu;->lens:Ldev/flexy/controlcenter/GlassPaint;

    iget-object v2, v1, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget-object v3, v1, Ldev/flexy/controlcenter/TileMenu;->inside:Ldev/flexy/controlcenter/GlassPaint$Backdrop;

    invoke-virtual {v0, v10, v2, v14, v3}, Ldev/flexy/controlcenter/GlassPaint;->draw(Landroid/graphics/Canvas;Landroid/graphics/RectF;FLdev/flexy/controlcenter/GlassPaint$Backdrop;)V
    :try_end_11c
    .catchall {:try_start_cc .. :try_end_11c} :catchall_11d

    .line 894
    return-void

    .line 895
    :catchall_11d
    move-exception v0

    .line 896
    const/4 v2, 0x1

    sput-boolean v2, Ldev/flexy/controlcenter/TileMenu;->lensBroken:Z

    .line 897
    const-string v2, "tile menu: lens"

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 900
    :cond_126
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v2

    .line 902
    :try_start_12a
    iget-object v0, v1, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    invoke-virtual {v10, v0}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    .line 903
    iget-object v0, v1, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    const/4 v3, 0x1

    invoke-static {v10, v0, v14, v3}, Ldev/flexy/controlcenter/NcIcons;->clip(Landroid/graphics/Canvas;Landroid/graphics/RectF;FZ)V

    .line 904
    iget v0, v1, Ldev/flexy/controlcenter/TileMenu;->blurPt:F

    invoke-virtual/range {p2 .. p2}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v3

    mul-float/2addr v0, v3

    .line 905
    cmpl-float v3, v0, v4

    if-lez v3, :cond_1ae

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v3

    if-eqz v3, :cond_1ae

    .line 906
    iget-object v3, v1, Ldev/flexy/controlcenter/TileMenu;->node:Landroid/graphics/RenderNode;

    if-nez v3, :cond_153

    .line 907
    new-instance v3, Landroid/graphics/RenderNode;

    const-string v4, "cc-tile-menu"

    invoke-direct {v3, v4}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    iput-object v3, v1, Ldev/flexy/controlcenter/TileMenu;->node:Landroid/graphics/RenderNode;

    .line 909
    :cond_153
    iget-object v3, v1, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->floor(D)D

    move-result-wide v3

    double-to-int v3, v3

    .line 910
    iget-object v4, v1, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->floor(D)D

    move-result-wide v4

    double-to-int v4, v4

    .line 911
    iget-object v5, v1, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->right:F

    float-to-double v5, v5

    invoke-static {v5, v6}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v5

    double-to-int v5, v5

    .line 912
    iget-object v6, v1, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->bottom:F

    float-to-double v6, v6

    invoke-static {v6, v7}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v6

    double-to-int v6, v6

    .line 913
    iget-object v7, v1, Ldev/flexy/controlcenter/TileMenu;->node:Landroid/graphics/RenderNode;

    invoke-virtual {v7, v3, v4, v5, v6}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    .line 914
    iget-object v5, v1, Ldev/flexy/controlcenter/TileMenu;->node:Landroid/graphics/RenderNode;

    invoke-virtual {v5}, Landroid/graphics/RenderNode;->beginRecording()Landroid/graphics/RecordingCanvas;

    move-result-object v5
    :try_end_186
    .catchall {:try_start_12a .. :try_end_186} :catchall_1b2

    .line 916
    neg-int v3, v3

    int-to-float v3, v3

    neg-int v4, v4

    int-to-float v4, v4

    :try_start_18a
    invoke-virtual {v5, v3, v4}, Landroid/graphics/RecordingCanvas;->translate(FF)V

    .line 917
    invoke-direct {v1, v5, v11, v12}, Ldev/flexy/controlcenter/TileMenu;->paint(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    :try_end_190
    .catchall {:try_start_18a .. :try_end_190} :catchall_1a7

    .line 919
    :try_start_190
    iget-object v3, v1, Ldev/flexy/controlcenter/TileMenu;->node:Landroid/graphics/RenderNode;

    invoke-virtual {v3}, Landroid/graphics/RenderNode;->endRecording()V

    .line 920
    nop

    .line 921
    iget-object v3, v1, Ldev/flexy/controlcenter/TileMenu;->node:Landroid/graphics/RenderNode;

    sget-object v4, Landroid/graphics/Shader$TileMode;->DECAL:Landroid/graphics/Shader$TileMode;

    invoke-static {v0, v0, v4}, Landroid/graphics/RenderEffect;->createBlurEffect(FFLandroid/graphics/Shader$TileMode;)Landroid/graphics/RenderEffect;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/graphics/RenderNode;->setRenderEffect(Landroid/graphics/RenderEffect;)Z

    .line 922
    iget-object v0, v1, Ldev/flexy/controlcenter/TileMenu;->node:Landroid/graphics/RenderNode;

    invoke-virtual {v10, v0}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    .line 923
    goto :goto_1b8

    .line 919
    :catchall_1a7
    move-exception v0

    iget-object v1, v1, Ldev/flexy/controlcenter/TileMenu;->node:Landroid/graphics/RenderNode;

    invoke-virtual {v1}, Landroid/graphics/RenderNode;->endRecording()V

    .line 920
    throw v0

    .line 924
    :cond_1ae
    invoke-direct {v1, v10, v11, v12}, Ldev/flexy/controlcenter/TileMenu;->paint(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    :try_end_1b1
    .catchall {:try_start_190 .. :try_end_1b1} :catchall_1b2

    goto :goto_1b8

    .line 926
    :catchall_1b2
    move-exception v0

    .line 927
    :try_start_1b3
    const-string v1, "tile menu draw"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_1b8
    .catchall {:try_start_1b3 .. :try_end_1b8} :catchall_1bd

    .line 929
    :goto_1b8
    invoke-virtual {v10, v2}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 930
    nop

    .line 931
    return-void

    .line 929
    :catchall_1bd
    move-exception v0

    invoke-virtual {v10, v2}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 930
    throw v0

    .line 867
    :catchall_1c2
    move-exception v0

    goto :goto_1c6

    :catchall_1c4
    move-exception v0

    move v15, v9

    :goto_1c6
    sput-boolean v15, Ldev/flexy/controlcenter/Capsule;->exact:Z

    .line 868
    throw v0

    .line 849
    :cond_1c9
    :goto_1c9
    return-void
.end method

.method private static eq(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 2

    .line 444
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

    .line 499
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/TileMenu;->unit(Ldev/flexy/controlcenter/CCView;)F

    move-result v0

    .line 500
    const/4 v1, 0x0

    move v2, v1

    .line 501
    :goto_6
    iget v3, p0, Ldev/flexy/controlcenter/TileMenu;->hPt:F

    mul-float/2addr v3, v0

    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result v4

    cmpl-float v3, v3, v4

    if-lez v3, :cond_47

    add-int/lit8 v3, v2, 0x1

    const/16 v4, 0x50

    if-ge v2, v4, :cond_47

    .line 502
    nop

    .line 503
    const/4 v2, -0x1

    move v4, v1

    :goto_1a
    iget-object v5, p0, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_3a

    .line 504
    iget-object v5, p0, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ldev/flexy/controlcenter/TileMenu$R;

    .line 505
    iget-boolean v6, v5, Ldev/flexy/controlcenter/TileMenu$R;->net:Z

    if-eqz v6, :cond_37

    iget-boolean v6, v5, Ldev/flexy/controlcenter/TileMenu$R;->spinner:Z

    if-nez v6, :cond_37

    iget-boolean v5, v5, Ldev/flexy/controlcenter/TileMenu$R;->check:Z

    if-nez v5, :cond_37

    .line 506
    move v2, v4

    .line 503
    :cond_37
    add-int/lit8 v4, v4, 0x1

    goto :goto_1a

    .line 509
    :cond_3a
    if-gez v2, :cond_3d

    .line 510
    goto :goto_47

    .line 512
    :cond_3d
    iget-object v4, p0, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v4, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 513
    invoke-direct {p0, p1, v1}, Ldev/flexy/controlcenter/TileMenu;->measure(Ldev/flexy/controlcenter/CCView;I)V

    .line 514
    move v2, v3

    goto :goto_6

    .line 515
    :cond_47
    :goto_47
    return-void
.end method

.method static forPart(Ljava/lang/String;)Ldev/flexy/controlcenter/ConnMenu;
    .registers 4

    .line 255
    :try_start_0
    const-string v0, "wifi"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_22

    .line 256
    new-instance v0, Ldev/flexy/controlcenter/TileMenu;

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$1;->lambdaFactory$()Ldev/flexy/controlcenter/ConnMenu$Model;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Ldev/flexy/controlcenter/TileMenu;-><init>(Ljava/lang/String;Ldev/flexy/controlcenter/ConnMenu$Model;)V

    .line 257
    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$2;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/TileMenu;->onOpen(Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu;

    move-result-object v0

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$3;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/ConnMenu;->onDismiss(Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu;

    move-result-object p0

    .line 256
    return-object p0

    .line 259
    :cond_22
    const-string v0, "bluetooth"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_44

    .line 260
    new-instance v0, Ldev/flexy/controlcenter/TileMenu;

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$4;->lambdaFactory$()Ldev/flexy/controlcenter/ConnMenu$Model;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Ldev/flexy/controlcenter/TileMenu;-><init>(Ljava/lang/String;Ldev/flexy/controlcenter/ConnMenu$Model;)V

    .line 261
    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$5;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/TileMenu;->onOpen(Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu;

    move-result-object v0

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$6;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/ConnMenu;->onDismiss(Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu;

    move-result-object p0

    .line 260
    return-object p0

    .line 263
    :cond_44
    const-string v0, "share"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5e

    .line 264
    new-instance v0, Ldev/flexy/controlcenter/TileMenu;

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$13;->lambdaFactory$()Ldev/flexy/controlcenter/ConnMenu$Model;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Ldev/flexy/controlcenter/TileMenu;-><init>(Ljava/lang/String;Ldev/flexy/controlcenter/ConnMenu$Model;)V

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$14;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/TileMenu;->onOpen(Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu;

    move-result-object p0

    return-object p0

    .line 267
    :cond_5e
    const-string v0, "cellular"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_70

    .line 268
    new-instance v0, Ldev/flexy/controlcenter/TileMenu;

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$7;->lambdaFactory$()Ldev/flexy/controlcenter/ConnMenu$Model;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Ldev/flexy/controlcenter/TileMenu;-><init>(Ljava/lang/String;Ldev/flexy/controlcenter/ConnMenu$Model;)V

    return-object v0

    .line 270
    :cond_70
    const-string v0, "hotspot"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8a

    .line 271
    new-instance v0, Ldev/flexy/controlcenter/TileMenu;

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$8;->lambdaFactory$()Ldev/flexy/controlcenter/ConnMenu$Model;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Ldev/flexy/controlcenter/TileMenu;-><init>(Ljava/lang/String;Ldev/flexy/controlcenter/ConnMenu$Model;)V

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$9;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/TileMenu;->onOpen(Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu;

    move-result-object p0

    return-object p0

    .line 273
    :cond_8a
    const-string v0, "vpn"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9c

    .line 274
    new-instance v0, Ldev/flexy/controlcenter/TileMenu;

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$10;->lambdaFactory$()Ldev/flexy/controlcenter/ConnMenu$Model;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Ldev/flexy/controlcenter/TileMenu;-><init>(Ljava/lang/String;Ldev/flexy/controlcenter/ConnMenu$Model;)V

    return-object v0

    .line 276
    :cond_9c
    const-string v0, "nfc"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ae

    .line 277
    new-instance v0, Ldev/flexy/controlcenter/TileMenu;

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$11;->lambdaFactory$()Ldev/flexy/controlcenter/ConnMenu$Model;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Ldev/flexy/controlcenter/TileMenu;-><init>(Ljava/lang/String;Ldev/flexy/controlcenter/ConnMenu$Model;)V

    return-object v0

    .line 279
    :cond_ae
    const-string v0, "airplane"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c0

    .line 280
    new-instance v0, Ldev/flexy/controlcenter/TileMenu;

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$12;->lambdaFactory$()Ldev/flexy/controlcenter/ConnMenu$Model;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Ldev/flexy/controlcenter/TileMenu;-><init>(Ljava/lang/String;Ldev/flexy/controlcenter/ConnMenu$Model;)V
    :try_end_bf
    .catchall {:try_start_0 .. :try_end_bf} :catchall_c1

    return-object v0

    .line 284
    :cond_c0
    goto :goto_d8

    .line 282
    :catchall_c1
    move-exception v0

    .line 283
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

    .line 285
    :goto_d8
    invoke-static {p0}, Ldev/flexy/controlcenter/ConnMenus;->forPart(Ljava/lang/String;)Ldev/flexy/controlcenter/ConnMenu;

    move-result-object p0

    return-object p0
.end method

.method private ghost(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    .registers 20

    .line 1005
    move-object/from16 v0, p0

    invoke-virtual/range {p2 .. p2}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v1

    .line 1006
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

    .line 1007
    iget-object v3, v0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    iget-object v5, v0, Ldev/flexy/controlcenter/TileMenu;->rest:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    div-float/2addr v3, v5

    .line 1008
    iget-object v5, v0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->left:F

    const/high16 v6, 0x420c0000    # 35.0f

    mul-float/2addr v6, v1

    iget v7, v0, Ldev/flexy/controlcenter/TileMenu;->kk:F

    mul-float/2addr v7, v6

    mul-float/2addr v7, v2

    add-float/2addr v5, v7

    .line 1009
    iget-object v7, v0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->top:F

    iget v8, v0, Ldev/flexy/controlcenter/TileMenu;->kk:F

    mul-float/2addr v6, v8

    mul-float/2addr v6, v3

    add-float/2addr v6, v7

    .line 1010
    iget v7, v0, Ldev/flexy/controlcenter/TileMenu;->kk:F

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    mul-float/2addr v2, v7

    .line 1011
    iget-object v3, v0, Ldev/flexy/controlcenter/TileMenu;->id:Ljava/lang/String;

    invoke-static {v3}, Ldev/flexy/controlcenter/ConnectivityModule;->on(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_50

    move v14, v4

    goto :goto_52

    :cond_50
    const/4 v3, 0x0

    move v14, v3

    .line 1012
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

    .line 1013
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

    .line 1014
    iget-object v10, v0, Ldev/flexy/controlcenter/TileMenu;->id:Ljava/lang/String;

    move-object/from16 v8, p1

    move-object/from16 v9, p2

    move v11, v5

    move v12, v6

    move v13, v2

    invoke-static/range {v8 .. v15}, Ldev/flexy/controlcenter/ConnPageModule;->drawGlyph(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Ljava/lang/String;FFFFF)V

    .line 1015
    return-void
.end method

.method static handBack(Ldev/flexy/controlcenter/ConnMenu;)Z
    .registers 2

    .line 290
    instance-of v0, p0, Ldev/flexy/controlcenter/TileMenu;

    if-eqz v0, :cond_e

    .line 291
    const v0, 0x3e8a3d71    # 0.27f

    sput v0, Ldev/flexy/controlcenter/TileMenu;->backStart:F

    .line 292
    check-cast p0, Ldev/flexy/controlcenter/TileMenu;

    iget-boolean p0, p0, Ldev/flexy/controlcenter/TileMenu;->handing:Z

    return p0

    .line 294
    :cond_e
    const/4 p0, 0x0

    sput p0, Ldev/flexy/controlcenter/TileMenu;->backStart:F

    .line 295
    const/4 p0, 0x1

    return p0
.end method

.method private iconX()F
    .registers 3

    .line 455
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

    .line 305
    instance-of p0, p0, Ldev/flexy/controlcenter/TileMenu;

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method private static lerp(FFF)F
    .registers 3

    .line 604
    sub-float/2addr p1, p0

    mul-float/2addr p1, p2

    add-float/2addr p0, p1

    return p0
.end method

.method private static lerp(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;F)V
    .registers 8

    .line 608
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

    .line 609
    return-void
.end method

.method private letGo()V
    .registers 3

    .line 1145
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/TileMenu;->finger:Z

    .line 1146
    const/4 v0, 0x0

    iput-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->hit:Ldev/flexy/controlcenter/TileMenu$R;

    .line 1147
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->pillA:Ldev/flexy/controlcenter/TileMenu$Sp;

    const/4 v1, 0x0

    iput v1, v0, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 1148
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->sTop:Ldev/flexy/controlcenter/TileMenu$Sp;

    iput v1, v0, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 1149
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->sBottom:Ldev/flexy/controlcenter/TileMenu$Sp;

    iput v1, v0, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 1150
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->sSide:Ldev/flexy/controlcenter/TileMenu$Sp;

    iput v1, v0, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 1151
    return-void
.end method

.method private static loading(Z)Ldev/flexy/controlcenter/TileMenu$R;
    .registers 3

    .line 435
    new-instance v0, Ldev/flexy/controlcenter/TileMenu$R;

    invoke-direct {v0}, Ldev/flexy/controlcenter/TileMenu$R;-><init>()V

    .line 436
    const/4 v1, 0x3

    iput v1, v0, Ldev/flexy/controlcenter/TileMenu$R;->kind:I

    .line 437
    sget-object v1, Ldev/flexy/controlcenter/ConnText;->LOADING:Ljava/lang/String;

    iput-object v1, v0, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    .line 438
    const/4 v1, 0x1

    iput-boolean v1, v0, Ldev/flexy/controlcenter/TileMenu$R;->spinner:Z

    .line 439
    iput-boolean p0, v0, Ldev/flexy/controlcenter/TileMenu$R;->net:Z

    .line 440
    return-object v0
.end method

.method private measure(Ldev/flexy/controlcenter/CCView;I)V
    .registers 13

    .line 472
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/TileMenu;->unit(Ldev/flexy/controlcenter/CCView;)F

    move-result p2

    .line 473
    nop

    .line 474
    nop

    .line 475
    nop

    .line 476
    const v0, 0x43598000    # 217.5f

    const/high16 v1, 0x40f00000    # 7.5f

    const/4 v2, 0x0

    :goto_d
    iget-object v3, p0, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_9c

    .line 477
    iget-object v3, p0, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldev/flexy/controlcenter/TileMenu$R;

    .line 478
    iget v4, v3, Ldev/flexy/controlcenter/TileMenu$R;->kind:I

    const/4 v5, 0x2

    if-eq v4, v5, :cond_80

    .line 479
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

    .line 480
    iget-object v8, v3, Ldev/flexy/controlcenter/TileMenu$R;->sub:Ljava/lang/String;

    if-eqz v8, :cond_59

    .line 481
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

    .line 483
    :cond_59
    iget-object v8, v3, Ldev/flexy/controlcenter/TileMenu$R;->trail:Ljava/lang/String;

    if-eqz v8, :cond_74

    .line 484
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

    .line 486
    :cond_74
    invoke-direct {p0, v3}, Ldev/flexy/controlcenter/TileMenu;->textX(Ldev/flexy/controlcenter/TileMenu$R;)F

    move-result v6

    add-float/2addr v6, v4

    const/high16 v4, 0x42200000    # 40.0f

    add-float/2addr v6, v4

    invoke-static {v0, v6}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 488
    :cond_80
    iput v1, v3, Ldev/flexy/controlcenter/TileMenu$R;->top:F

    .line 489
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

    .line 490
    iget v3, v3, Ldev/flexy/controlcenter/TileMenu$R;->h:F

    add-float/2addr v1, v3

    .line 491
    nop

    .line 476
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_d

    .line 493
    :cond_9c
    const/high16 p1, 0x43960000    # 300.0f

    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    iput p1, p0, Ldev/flexy/controlcenter/TileMenu;->wPt:F

    .line 494
    const/high16 p1, 0x40f80000    # 7.75f

    add-float/2addr v1, p1

    iput v1, p0, Ldev/flexy/controlcenter/TileMenu;->hPt:F

    .line 495
    return-void
.end method

.method private paint(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    .registers 8

    .line 988
    iget v0, p0, Ldev/flexy/controlcenter/TileMenu;->ghostA:F

    const v1, 0x3b03126f    # 0.002f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_f

    .line 989
    iget v0, p0, Ldev/flexy/controlcenter/TileMenu;->ghostA:F

    mul-float/2addr v0, p3

    invoke-direct {p0, p1, p2, v0}, Ldev/flexy/controlcenter/TileMenu;->ghost(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V

    .line 991
    :cond_f
    iget v0, p0, Ldev/flexy/controlcenter/TileMenu;->menuA:F

    mul-float/2addr p3, v0

    .line 992
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/TileMenu;->spinning:Z

    .line 993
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

    .line 994
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v0

    .line 995
    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    iget-object v2, p0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 996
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

    .line 997
    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    neg-float v1, v1

    iget-object v2, p0, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    neg-float v2, v2

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 998
    invoke-direct {p0, p1, p2, p3}, Ldev/flexy/controlcenter/TileMenu;->rows(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V

    .line 999
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 1001
    :cond_6e
    return-void
.end method

.method private place(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;)V
    .registers 9

    .line 573
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/TileMenu;->unit(Ldev/flexy/controlcenter/CCView;)F

    move-result v0

    .line 574
    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->tmp:Landroid/graphics/RectF;

    invoke-virtual {p1, v1}, Ldev/flexy/controlcenter/CCView;->contentArea(Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object v1

    .line 575
    invoke-direct {p0, p1, v1}, Ldev/flexy/controlcenter/TileMenu;->fit(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;)V

    .line 576
    iget p1, p0, Ldev/flexy/controlcenter/TileMenu;->wPt:F

    mul-float/2addr p1, v0

    .line 577
    iget v2, p0, Ldev/flexy/controlcenter/TileMenu;->hPt:F

    mul-float/2addr v2, v0

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 578
    iget-object v3, p0, Ldev/flexy/controlcenter/TileMenu;->rest:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    const/high16 v4, 0x40400000    # 3.0f

    mul-float/2addr v0, v4

    add-float/2addr v3, v0

    .line 579
    iget-object v4, p0, Ldev/flexy/controlcenter/TileMenu;->rest:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    sub-float/2addr v4, v0

    .line 580
    sub-float/2addr v3, p1

    .line 581
    iget v0, v1, Landroid/graphics/RectF;->left:F

    cmpg-float v0, v3, v0

    if-gez v0, :cond_31

    .line 582
    iget v3, v1, Landroid/graphics/RectF;->left:F

    .line 584
    :cond_31
    add-float v0, v3, p1

    iget v5, v1, Landroid/graphics/RectF;->right:F

    cmpl-float v0, v0, v5

    if-lez v0, :cond_42

    .line 585
    iget v0, v1, Landroid/graphics/RectF;->left:F

    iget v3, v1, Landroid/graphics/RectF;->right:F

    sub-float/2addr v3, p1

    invoke-static {v0, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 587
    :cond_42
    add-float v0, v4, v2

    iget v5, v1, Landroid/graphics/RectF;->bottom:F

    cmpl-float v0, v0, v5

    if-lez v0, :cond_4e

    .line 588
    iget v0, v1, Landroid/graphics/RectF;->bottom:F

    sub-float v4, v0, v2

    .line 590
    :cond_4e
    iget v0, v1, Landroid/graphics/RectF;->top:F

    cmpg-float v0, v4, v0

    if-gez v0, :cond_56

    .line 591
    iget v4, v1, Landroid/graphics/RectF;->top:F

    .line 593
    :cond_56
    add-float/2addr p1, v3

    add-float/2addr v2, v4

    invoke-virtual {p2, v3, v4, p1, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 594
    return-void
.end method

.method private rebuild()V
    .registers 16

    .line 317
    sget v0, Ldev/flexy/controlcenter/ConnState;->version:I

    iput v0, p0, Ldev/flexy/controlcenter/TileMenu;->built:I

    .line 318
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->rows:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 320
    :try_start_9
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->model:Ldev/flexy/controlcenter/ConnMenu$Model;

    invoke-interface {v0, p0}, Ldev/flexy/controlcenter/ConnMenu$Model;->build(Ldev/flexy/controlcenter/ConnMenu;)V
    :try_end_e
    .catchall {:try_start_9 .. :try_end_e} :catchall_f

    .line 323
    goto :goto_15

    .line 321
    :catchall_f
    move-exception v0

    .line 322
    const-string v1, "tile menu rows"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 324
    :goto_15
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 325
    const-string v0, "share"

    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 326
    const-string v1, "wifi"

    iget-object v2, p0, Ldev/flexy/controlcenter/TileMenu;->id:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 327
    nop

    .line 328
    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v0, :cond_3d

    if-nez v1, :cond_3d

    const-string v4, "bluetooth"

    iget-object v5, p0, Ldev/flexy/controlcenter/TileMenu;->id:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3d

    move v4, v3

    goto :goto_3e

    :cond_3d
    move v4, v2

    .line 329
    :goto_3e
    nop

    .line 330
    nop

    .line 331
    const/4 v5, 0x0

    move v6, v2

    move v8, v6

    move v9, v8

    move-object v7, v5

    :goto_45
    iget-object v10, p0, Ldev/flexy/controlcenter/TileMenu;->rows:Ljava/util/List;

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v10

    if-ge v6, v10, :cond_20a

    .line 332
    iget-object v10, p0, Ldev/flexy/controlcenter/TileMenu;->rows:Ljava/util/List;

    invoke-interface {v10, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ldev/flexy/controlcenter/ConnMenu$Row;

    .line 333
    iget v11, v10, Ldev/flexy/controlcenter/ConnMenu$Row;->kind:I

    if-nez v11, :cond_93

    .line 334
    if-eqz v4, :cond_206

    iget-object v11, v10, Ldev/flexy/controlcenter/ConnMenu$Row;->switchOn:Ldev/flexy/controlcenter/Fn$Bool;

    if-nez v11, :cond_61

    .line 335
    goto/16 :goto_206

    .line 338
    :cond_61
    new-instance v7, Ldev/flexy/controlcenter/TileMenu$R;

    invoke-direct {v7}, Ldev/flexy/controlcenter/TileMenu$R;-><init>()V

    .line 339
    iput v3, v7, Ldev/flexy/controlcenter/TileMenu$R;->kind:I

    .line 340
    iget-object v11, v10, Ldev/flexy/controlcenter/ConnMenu$Row;->title:Ljava/lang/String;

    iput-object v11, v7, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    .line 341
    iget-object v11, v10, Ldev/flexy/controlcenter/ConnMenu$Row;->action:Ljava/lang/Runnable;

    iput-object v11, v7, Ldev/flexy/controlcenter/TileMenu$R;->action:Ljava/lang/Runnable;

    .line 342
    iput-boolean v3, v7, Ldev/flexy/controlcenter/TileMenu$R;->stays:Z

    .line 343
    iget-boolean v11, v10, Ldev/flexy/controlcenter/ConnMenu$Row;->enabled:Z

    if-eqz v11, :cond_7c

    iget-object v11, v10, Ldev/flexy/controlcenter/ConnMenu$Row;->action:Ljava/lang/Runnable;

    if-eqz v11, :cond_7c

    move v11, v3

    goto :goto_7d

    :cond_7c
    move v11, v2

    :goto_7d
    iput-boolean v11, v7, Ldev/flexy/controlcenter/TileMenu$R;->enabled:Z

    .line 345
    :try_start_7f
    iget-object v10, v10, Ldev/flexy/controlcenter/ConnMenu$Row;->switchOn:Ldev/flexy/controlcenter/Fn$Bool;

    invoke-interface {v10}, Ldev/flexy/controlcenter/Fn$Bool;->get()Z

    move-result v10

    iput-boolean v10, v7, Ldev/flexy/controlcenter/TileMenu$R;->check:Z
    :try_end_87
    .catchall {:try_start_7f .. :try_end_87} :catchall_88

    .line 348
    goto :goto_8b

    .line 346
    :catchall_88
    move-exception v10

    .line 347
    iput-boolean v2, v7, Ldev/flexy/controlcenter/TileMenu$R;->check:Z

    .line 349
    :goto_8b
    iget-object v10, p0, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v10, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 350
    nop

    .line 351
    goto/16 :goto_206

    .line 353
    :cond_93
    const/4 v11, 0x3

    const/4 v12, 0x2

    if-eqz v7, :cond_cd

    .line 354
    nop

    .line 355
    nop

    .line 356
    iget v13, v10, Ldev/flexy/controlcenter/ConnMenu$Row;->kind:I

    if-ne v13, v11, :cond_bc

    iget-object v13, v10, Ldev/flexy/controlcenter/ConnMenu$Row;->title:Ljava/lang/String;

    if-eqz v13, :cond_bc

    iget-object v13, v10, Ldev/flexy/controlcenter/ConnMenu$Row;->title:Ljava/lang/String;

    sget-object v14, Ldev/flexy/controlcenter/ConnText;->LOADING:Ljava/lang/String;

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_bc

    iget-object v13, v10, Ldev/flexy/controlcenter/ConnMenu$Row;->title:Ljava/lang/String;

    sget-object v14, Ldev/flexy/controlcenter/ConnText;->SEARCHING:Ljava/lang/String;

    .line 357
    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_bc

    .line 359
    iget-object v10, v10, Ldev/flexy/controlcenter/ConnMenu$Row;->title:Ljava/lang/String;

    iput-object v10, v7, Ldev/flexy/controlcenter/TileMenu$R;->sub:Ljava/lang/String;

    .line 360
    move-object v7, v5

    goto/16 :goto_206

    .line 362
    :cond_bc
    iget v7, v10, Ldev/flexy/controlcenter/ConnMenu$Row;->kind:I

    if-ne v7, v3, :cond_cc

    .line 364
    new-instance v7, Ldev/flexy/controlcenter/TileMenu$R;

    invoke-direct {v7}, Ldev/flexy/controlcenter/TileMenu$R;-><init>()V

    .line 365
    iput v12, v7, Ldev/flexy/controlcenter/TileMenu$R;->kind:I

    .line 366
    iget-object v13, p0, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v13, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 369
    :cond_cc
    move-object v7, v5

    :cond_cd
    iget v13, v10, Ldev/flexy/controlcenter/ConnMenu$Row;->kind:I

    if-ne v13, v12, :cond_f6

    .line 370
    if-eqz v0, :cond_d5

    .line 371
    goto/16 :goto_20a

    .line 373
    :cond_d5
    if-eqz v1, :cond_e6

    sget-boolean v9, Ldev/flexy/controlcenter/ConnWifi;->waiting:Z

    if-eqz v9, :cond_e6

    if-lez v8, :cond_e6

    .line 374
    iget-object v9, p0, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-static {v3}, Ldev/flexy/controlcenter/TileMenu;->loading(Z)Ldev/flexy/controlcenter/TileMenu$R;

    move-result-object v10

    invoke-interface {v9, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 376
    :cond_e6
    new-instance v9, Ldev/flexy/controlcenter/TileMenu$R;

    invoke-direct {v9}, Ldev/flexy/controlcenter/TileMenu$R;-><init>()V

    .line 377
    iput v12, v9, Ldev/flexy/controlcenter/TileMenu$R;->kind:I

    .line 378
    iget-object v10, p0, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v10, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 379
    nop

    .line 380
    move v9, v3

    goto/16 :goto_206

    .line 382
    :cond_f6
    new-instance v12, Ldev/flexy/controlcenter/TileMenu$R;

    invoke-direct {v12}, Ldev/flexy/controlcenter/TileMenu$R;-><init>()V

    .line 383
    iget v13, v10, Ldev/flexy/controlcenter/ConnMenu$Row;->kind:I

    iput v13, v12, Ldev/flexy/controlcenter/TileMenu$R;->kind:I

    .line 384
    iget-object v13, v10, Ldev/flexy/controlcenter/ConnMenu$Row;->title:Ljava/lang/String;

    iput-object v13, v12, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    .line 385
    iget-object v13, v10, Ldev/flexy/controlcenter/ConnMenu$Row;->action:Ljava/lang/Runnable;

    iput-object v13, v12, Ldev/flexy/controlcenter/TileMenu$R;->action:Ljava/lang/Runnable;

    .line 386
    iget-boolean v13, v10, Ldev/flexy/controlcenter/ConnMenu$Row;->stays:Z

    iput-boolean v13, v12, Ldev/flexy/controlcenter/TileMenu$R;->stays:Z

    .line 387
    iget v13, v10, Ldev/flexy/controlcenter/ConnMenu$Row;->kind:I

    if-ne v13, v3, :cond_119

    iget-boolean v13, v10, Ldev/flexy/controlcenter/ConnMenu$Row;->enabled:Z

    if-eqz v13, :cond_119

    iget-object v13, v10, Ldev/flexy/controlcenter/ConnMenu$Row;->action:Ljava/lang/Runnable;

    if-eqz v13, :cond_119

    move v13, v3

    goto :goto_11a

    :cond_119
    move v13, v2

    :goto_11a
    iput-boolean v13, v12, Ldev/flexy/controlcenter/TileMenu$R;->enabled:Z

    .line 388
    iget-boolean v13, v10, Ldev/flexy/controlcenter/ConnMenu$Row;->checkLeft:Z

    if-nez v13, :cond_124

    iget-boolean v13, v10, Ldev/flexy/controlcenter/ConnMenu$Row;->checkRight:Z

    if-eqz v13, :cond_12a

    :cond_124
    iget-boolean v13, v10, Ldev/flexy/controlcenter/ConnMenu$Row;->checked:Z

    if-eqz v13, :cond_12a

    move v13, v3

    goto :goto_12b

    :cond_12a
    move v13, v2

    :goto_12b
    iput-boolean v13, v12, Ldev/flexy/controlcenter/TileMenu$R;->check:Z

    .line 389
    iget-object v13, v10, Ldev/flexy/controlcenter/ConnMenu$Row;->trailText:Ljava/lang/String;

    iput-object v13, v12, Ldev/flexy/controlcenter/TileMenu$R;->trail:Ljava/lang/String;

    .line 390
    iget v13, v10, Ldev/flexy/controlcenter/ConnMenu$Row;->kind:I

    if-ne v13, v3, :cond_159

    iget v13, v10, Ldev/flexy/controlcenter/ConnMenu$Row;->wifiLevel:I

    if-ltz v13, :cond_159

    .line 391
    iput-boolean v3, v12, Ldev/flexy/controlcenter/TileMenu$R;->net:Z

    .line 392
    iget v13, v10, Ldev/flexy/controlcenter/ConnMenu$Row;->wifiLevel:I

    iput v13, v12, Ldev/flexy/controlcenter/TileMenu$R;->level:I

    .line 393
    iget-boolean v13, v10, Ldev/flexy/controlcenter/ConnMenu$Row;->lock:Z

    iput-boolean v13, v12, Ldev/flexy/controlcenter/TileMenu$R;->lock:Z

    .line 394
    iget-object v13, v10, Ldev/flexy/controlcenter/ConnMenu$Row;->subtitle:Ljava/lang/String;

    if-eqz v13, :cond_153

    iget-object v13, v10, Ldev/flexy/controlcenter/ConnMenu$Row;->subtitle:Ljava/lang/String;

    sget-object v14, Ldev/flexy/controlcenter/ConnText;->CONNECTING:Ljava/lang/String;

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_153

    move v13, v3

    goto :goto_154

    :cond_153
    move v13, v2

    :goto_154
    iput-boolean v13, v12, Ldev/flexy/controlcenter/TileMenu$R;->busy:Z

    .line 395
    add-int/lit8 v8, v8, 0x1

    goto :goto_165

    .line 396
    :cond_159
    iget v13, v10, Ldev/flexy/controlcenter/ConnMenu$Row;->kind:I

    if-ne v13, v3, :cond_165

    iget-object v13, v10, Ldev/flexy/controlcenter/ConnMenu$Row;->subtitle:Ljava/lang/String;

    if-eqz v13, :cond_165

    .line 397
    iget-object v13, v10, Ldev/flexy/controlcenter/ConnMenu$Row;->subtitle:Ljava/lang/String;

    iput-object v13, v12, Ldev/flexy/controlcenter/TileMenu$R;->sub:Ljava/lang/String;

    .line 399
    :cond_165
    :goto_165
    iget v13, v10, Ldev/flexy/controlcenter/ConnMenu$Row;->kind:I

    if-ne v13, v11, :cond_18a

    .line 400
    iget-object v11, v10, Ldev/flexy/controlcenter/ConnMenu$Row;->title:Ljava/lang/String;

    if-eqz v11, :cond_183

    iget-object v11, v10, Ldev/flexy/controlcenter/ConnMenu$Row;->title:Ljava/lang/String;

    sget-object v13, Ldev/flexy/controlcenter/ConnText;->SEARCHING:Ljava/lang/String;

    invoke-virtual {v11, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_181

    iget-object v10, v10, Ldev/flexy/controlcenter/ConnMenu$Row;->title:Ljava/lang/String;

    sget-object v11, Ldev/flexy/controlcenter/ConnText;->LOADING:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_183

    :cond_181
    move v10, v3

    goto :goto_184

    :cond_183
    move v10, v2

    .line 401
    :goto_184
    if-eqz v10, :cond_18a

    .line 402
    invoke-static {v1}, Ldev/flexy/controlcenter/TileMenu;->loading(Z)Ldev/flexy/controlcenter/TileMenu$R;

    move-result-object v12

    .line 405
    :cond_18a
    if-eqz v0, :cond_1ce

    iget-object v10, v12, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    if-eqz v10, :cond_1ce

    .line 406
    iget-object v10, v12, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    sget-object v11, Ldev/flexy/controlcenter/ConnText;->QS_NOBODY:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_1a5

    .line 407
    const-string v10, "\u041f\u0440\u0438\u0435\u043c \u0432\u044b\u043a\u043b."

    const-string v11, "Receiving Off"

    invoke-static {v10, v11}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v12, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    goto :goto_1ce

    .line 408
    :cond_1a5
    iget-object v10, v12, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    sget-object v11, Ldev/flexy/controlcenter/ConnText;->QS_CONTACTS:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_1ba

    .line 409
    const-string v10, "\u0422\u043e\u043b\u044c\u043a\u043e \u0434\u043b\u044f \u043a\u043e\u043d\u0442\u0430\u043a\u0442\u043e\u0432"

    const-string v11, "Contacts Only"

    invoke-static {v10, v11}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v12, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    goto :goto_1ce

    .line 410
    :cond_1ba
    iget-object v10, v12, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    sget-object v11, Ldev/flexy/controlcenter/ConnText;->QS_EVERYONE:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_1ce

    .line 411
    const-string v10, "\u0414\u043b\u044f \u0432\u0441\u0435\u0445 \u043d\u0430 10 \u043c\u0438\u043d\u0443\u0442"

    const-string v11, "Everyone for 10 Minutes"

    invoke-static {v10, v11}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v12, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    .line 414
    :cond_1ce
    :goto_1ce
    if-eqz v9, :cond_201

    iget v10, v12, Ldev/flexy/controlcenter/TileMenu$R;->kind:I

    if-ne v10, v3, :cond_201

    iget-object v10, v12, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    if-eqz v10, :cond_201

    iget-object v10, v12, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    const-string v11, "\u2026"

    invoke-virtual {v10, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_201

    iget-object v10, v12, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    const-string v13, "..."

    invoke-virtual {v10, v13}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_201

    .line 415
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v13, v12, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    iput-object v10, v12, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    .line 417
    :cond_201
    iget-object v10, p0, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v10, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 331
    :cond_206
    :goto_206
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_45

    .line 419
    :cond_20a
    :goto_20a
    iput-boolean v2, p0, Ldev/flexy/controlcenter/TileMenu;->anyCheck:Z

    .line 420
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_212
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_230

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/flexy/controlcenter/TileMenu$R;

    .line 421
    iget-boolean v4, p0, Ldev/flexy/controlcenter/TileMenu;->anyCheck:Z

    iget-boolean v6, v1, Ldev/flexy/controlcenter/TileMenu$R;->check:Z

    if-nez v6, :cond_22b

    iget-boolean v1, v1, Ldev/flexy/controlcenter/TileMenu$R;->busy:Z

    if-eqz v1, :cond_229

    goto :goto_22b

    :cond_229
    move v1, v2

    goto :goto_22c

    :cond_22b
    :goto_22b
    move v1, v3

    :goto_22c
    or-int/2addr v1, v4

    iput-boolean v1, p0, Ldev/flexy/controlcenter/TileMenu;->anyCheck:Z

    .line 422
    goto :goto_212

    .line 423
    :cond_230
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->hit:Ldev/flexy/controlcenter/TileMenu$R;

    if-eqz v0, :cond_25b

    .line 424
    nop

    .line 425
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_23b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_259

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/flexy/controlcenter/TileMenu$R;

    .line 426
    iget-boolean v2, v1, Ldev/flexy/controlcenter/TileMenu$R;->enabled:Z

    if-eqz v2, :cond_258

    iget-object v2, v1, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    iget-object v3, p0, Ldev/flexy/controlcenter/TileMenu;->hit:Ldev/flexy/controlcenter/TileMenu$R;

    iget-object v3, v3, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    invoke-static {v2, v3}, Ldev/flexy/controlcenter/TileMenu;->eq(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_258

    .line 427
    move-object v5, v1

    .line 429
    :cond_258
    goto :goto_23b

    .line 430
    :cond_259
    iput-object v5, p0, Ldev/flexy/controlcenter/TileMenu;->hit:Ldev/flexy/controlcenter/TileMenu$R;

    .line 432
    :cond_25b
    return-void
.end method

.method private rows(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    .registers 34

    .line 1018
    move-object/from16 v6, p0

    move-object/from16 v15, p2

    move/from16 v14, p3

    invoke-direct {v6, v15}, Ldev/flexy/controlcenter/TileMenu;->unit(Ldev/flexy/controlcenter/CCView;)F

    move-result v17

    .line 1019
    iget-object v0, v6, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget v13, v0, Landroid/graphics/RectF;->left:F

    .line 1020
    iget-object v0, v6, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget v12, v0, Landroid/graphics/RectF;->top:F

    .line 1021
    iget-object v0, v6, Ldev/flexy/controlcenter/TileMenu;->pillA:Ldev/flexy/controlcenter/TileMenu$Sp;

    iget v0, v0, Ldev/flexy/controlcenter/TileMenu$Sp;->v:F

    mul-float/2addr v0, v14

    .line 1022
    const v1, 0x3b03126f    # 0.002f

    cmpl-float v1, v0, v1

    const/high16 v18, 0x40000000    # 2.0f

    if-lez v1, :cond_54

    .line 1023
    iget-object v1, v6, Ldev/flexy/controlcenter/TileMenu;->pillH:Ldev/flexy/controlcenter/TileMenu$Sp;

    iget v1, v1, Ldev/flexy/controlcenter/TileMenu$Sp;->v:F

    mul-float v1, v1, v17

    .line 1024
    iget-object v2, v6, Ldev/flexy/controlcenter/TileMenu;->pillY:Ldev/flexy/controlcenter/TileMenu$Sp;

    iget v2, v2, Ldev/flexy/controlcenter/TileMenu$Sp;->v:F

    mul-float v2, v2, v17

    add-float/2addr v2, v12

    .line 1025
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

    .line 1026
    iget-object v2, v6, Ldev/flexy/controlcenter/TileMenu;->pill:Landroid/graphics/RectF;

    const v1, 0x24ffffff

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v4

    const/4 v5, 0x0

    move-object/from16 v0, p2

    move-object/from16 v1, p1

    move v3, v7

    invoke-virtual/range {v0 .. v5}, Ldev/flexy/controlcenter/CCView;->fillRoundRect(Landroid/graphics/Canvas;Landroid/graphics/RectF;FIZ)V

    .line 1028
    :cond_54
    const/4 v11, -0x1

    invoke-static {v11, v14}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v19

    .line 1029
    const/4 v0, 0x0

    move v10, v0

    :goto_5b
    iget-object v0, v6, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v10, v0, :cond_28d

    .line 1030
    iget-object v0, v6, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v0, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Ldev/flexy/controlcenter/TileMenu$R;

    .line 1031
    iget v0, v9, Ldev/flexy/controlcenter/TileMenu$R;->top:F

    mul-float v0, v0, v17

    add-float v20, v12, v0

    .line 1032
    iget-object v0, v6, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    cmpl-float v0, v20, v0

    if-lez v0, :cond_7c

    .line 1033
    goto/16 :goto_28d

    .line 1035
    :cond_7c
    iget v0, v9, Ldev/flexy/controlcenter/TileMenu$R;->kind:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_bc

    .line 1036
    iget v0, v9, Ldev/flexy/controlcenter/TileMenu$R;->h:F

    mul-float v0, v0, v17

    div-float v0, v0, v18

    add-float v20, v20, v0

    .line 1037
    const/high16 v0, 0x3f000000    # 0.5f

    div-float v1, v17, v18

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 1038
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

    .line 1039
    move/from16 v22, v10

    move/from16 v29, v11

    move/from16 v23, v12

    move/from16 v24, v13

    move v2, v14

    goto/16 :goto_280

    .line 1041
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

    .line 1042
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

    .line 1043
    iget-boolean v0, v9, Ldev/flexy/controlcenter/TileMenu$R;->busy:Z

    const/high16 v8, 0x41a80000    # 21.0f

    if-eqz v0, :cond_fe

    .line 1044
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

    .line 1045
    :cond_fe
    iget-boolean v0, v9, Ldev/flexy/controlcenter/TileMenu$R;->check:Z

    if-eqz v0, :cond_112

    .line 1046
    mul-float v0, v17, v8

    add-float v2, v13, v0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v7

    move/from16 v4, v17

    move/from16 v5, v19

    invoke-direct/range {v0 .. v5}, Ldev/flexy/controlcenter/TileMenu;->check(Landroid/graphics/Canvas;FFFI)V

    .line 1048
    :cond_112
    :goto_112
    iget-boolean v0, v9, Ldev/flexy/controlcenter/TileMenu$R;->net:Z

    if-eqz v0, :cond_17a

    .line 1049
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/TileMenu;->iconX()F

    move-result v0

    mul-float v0, v0, v17

    add-float v8, v13, v0

    .line 1050
    iget-boolean v0, v9, Ldev/flexy/controlcenter/TileMenu$R;->spinner:Z

    if-eqz v0, :cond_138

    .line 1051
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

    .line 1053
    :cond_138
    iget v4, v9, Ldev/flexy/controlcenter/TileMenu$R;->level:I

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move v2, v8

    move v3, v7

    move/from16 v5, p3

    invoke-static/range {v0 .. v5}, Ldev/flexy/controlcenter/ConnMenu;->drawWifiLevel(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FFIF)V

    .line 1054
    iget-boolean v0, v9, Ldev/flexy/controlcenter/TileMenu$R;->lock:Z

    if-eqz v0, :cond_16f

    .line 1055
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

    .line 1054
    :cond_16f
    move-object v5, v9

    move/from16 v22, v10

    move v4, v11

    move/from16 v23, v12

    move/from16 v24, v13

    .line 1058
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

    .line 1059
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

    .line 1058
    :cond_1a0
    move v13, v4

    move-object v12, v5

    .line 1061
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

    .line 1062
    iget-object v1, v6, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    const/high16 v2, 0x41800000    # 16.0f

    mul-float v2, v2, v17

    sub-float/2addr v1, v2

    .line 1063
    iget-object v2, v12, Ldev/flexy/controlcenter/TileMenu$R;->trail:Ljava/lang/String;

    const v3, -0x7a000001

    const/high16 v4, 0x41ba0000    # 23.25f

    if-eqz v2, :cond_21f

    .line 1064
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

    .line 1065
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

    .line 1066
    invoke-static {v3, v14}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v25

    .line 1065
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

    .line 1067
    const/high16 v7, 0x41000000    # 8.0f

    mul-float v7, v7, v17

    add-float/2addr v2, v7

    sub-float/2addr v1, v2

    goto :goto_222

    .line 1063
    :cond_21f
    move-object v5, v12

    move/from16 v29, v13

    .line 1069
    :goto_222
    const/high16 v2, 0x3f800000    # 1.0f

    sub-float/2addr v1, v0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 1070
    iget-object v2, v5, Ldev/flexy/controlcenter/TileMenu$R;->sub:Ljava/lang/String;

    const v7, 0x41633333    # 14.2f

    if-eqz v2, :cond_263

    .line 1071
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

    .line 1072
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

    .line 1074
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

    .line 1029
    :goto_280
    add-int/lit8 v10, v22, 0x1

    move-object/from16 v15, p2

    move v14, v2

    move/from16 v12, v23

    move/from16 v13, v24

    move/from16 v11, v29

    goto/16 :goto_5b

    .line 1077
    :cond_28d
    :goto_28d
    return-void
.end method

.method private size(F)F
    .registers 3

    .line 459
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

    .line 599
    invoke-static {p0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result p0

    .line 600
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

    .line 1092
    const/4 v0, 0x1

    move-object v1, p0

    iput-boolean v0, v1, Ldev/flexy/controlcenter/TileMenu;->spinning:Z

    .line 1093
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x53

    div-long/2addr v0, v2

    const-wide/16 v2, 0x8

    rem-long/2addr v0, v2

    long-to-int v0, v0

    .line 1094
    sget-object v1, Ldev/flexy/controlcenter/TileMenu;->STROKE:Landroid/graphics/Paint;

    const v2, 0x3fcccccd    # 1.6f

    mul-float v2, v2, p4

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1095
    const/4 v1, 0x0

    :goto_1a
    const/16 v2, 0x8

    if-ge v1, v2, :cond_6f

    .line 1096
    sub-int v3, v0, v1

    add-int/2addr v3, v2

    rem-int/2addr v3, v2

    .line 1097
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

    .line 1098
    const-wide v2, 0x3fe921fb54442d18L    # 0.7853981633974483

    int-to-double v4, v1

    mul-double/2addr v4, v2

    const-wide v2, 0x3ff921fb54442d18L    # 1.5707963267948966

    sub-double/2addr v4, v2

    .line 1099
    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    double-to-float v2, v2

    .line 1100
    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    double-to-float v3, v3

    .line 1101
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

    .line 1095
    add-int/lit8 v1, v1, 0x1

    goto :goto_1a

    .line 1103
    :cond_6f
    return-void
.end method

.method private static spring(F)F
    .registers 9

    .line 621
    const/4 v0, 0x0

    cmpg-float v1, p0, v0

    if-gtz v1, :cond_6

    .line 622
    return v0

    .line 624
    :cond_6
    nop

    .line 625
    const-wide/high16 v0, 0x3fdc000000000000L    # 0.4375

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    const-wide v2, 0x40310a3d80000000L    # 17.040000915527344

    mul-double/2addr v0, v2

    .line 626
    const-wide v2, 0x400ae76d00000000L    # 3.3630008697509766

    div-double/2addr v2, v0

    .line 627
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

    .line 238
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    .line 239
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 240
    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 241
    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 242
    return-object v0
.end method

.method private sub()F
    .registers 3

    .line 468
    iget v0, p0, Ldev/flexy/controlcenter/TileMenu;->zm:F

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_12

    const v0, 0x3f88d4fe    # 1.069f

    iget v1, p0, Ldev/flexy/controlcenter/TileMenu;->zm:F

    mul-float/2addr v1, v0

    const/high16 v0, 0x41500000    # 13.0f

    div-float/2addr v0, v1

    goto :goto_14

    :cond_12
    const/high16 v0, 0x41480000    # 12.5f

    :goto_14
    return v0
.end method

.method private textX(Ldev/flexy/controlcenter/TileMenu$R;)F
    .registers 3

    .line 448
    iget-boolean p1, p1, Ldev/flexy/controlcenter/TileMenu$R;->net:Z

    if-eqz p1, :cond_10

    .line 449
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

    .line 451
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

    .line 1154
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/TileMenu;->unit(Ldev/flexy/controlcenter/CCView;)F

    move-result v0

    .line 1155
    nop

    .line 1156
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

    .line 1157
    iget-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget p2, p2, Landroid/graphics/RectF;->top:F

    sub-float p2, p3, p2

    div-float/2addr p2, v0

    .line 1158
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

    .line 1159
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

    .line 1160
    iget-boolean p2, v3, Ldev/flexy/controlcenter/TileMenu$R;->enabled:Z

    if-eqz p2, :cond_58

    move-object v2, v3

    .line 1161
    :cond_58
    goto :goto_5a

    .line 1163
    :cond_59
    goto :goto_33

    .line 1165
    :cond_5a
    :goto_5a
    iget-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->hit:Ldev/flexy/controlcenter/TileMenu$R;

    const/4 v1, 0x0

    if-eq v2, p2, :cond_9f

    .line 1166
    if-eqz v2, :cond_99

    .line 1167
    iget p2, v2, Ldev/flexy/controlcenter/TileMenu$R;->top:F

    iget v3, v2, Ldev/flexy/controlcenter/TileMenu$R;->h:F

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    add-float/2addr p2, v3

    .line 1168
    iget v3, v2, Ldev/flexy/controlcenter/TileMenu$R;->h:F

    const/high16 v4, 0x40b00000    # 5.5f

    sub-float/2addr v3, v4

    .line 1169
    iget-object v4, p0, Ldev/flexy/controlcenter/TileMenu;->pillA:Ldev/flexy/controlcenter/TileMenu$Sp;

    iget v4, v4, Ldev/flexy/controlcenter/TileMenu$Sp;->v:F

    const v5, 0x3d4ccccd    # 0.05f

    cmpg-float v4, v4, v5

    if-gez v4, :cond_84

    .line 1170
    iget-object v4, p0, Ldev/flexy/controlcenter/TileMenu;->pillY:Ldev/flexy/controlcenter/TileMenu$Sp;

    invoke-virtual {v4, p2}, Ldev/flexy/controlcenter/TileMenu$Sp;->snap(F)V

    .line 1171
    iget-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->pillH:Ldev/flexy/controlcenter/TileMenu$Sp;

    invoke-virtual {p2, v3}, Ldev/flexy/controlcenter/TileMenu$Sp;->snap(F)V

    goto :goto_8c

    .line 1173
    :cond_84
    iget-object v4, p0, Ldev/flexy/controlcenter/TileMenu;->pillY:Ldev/flexy/controlcenter/TileMenu$Sp;

    iput p2, v4, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 1174
    iget-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->pillH:Ldev/flexy/controlcenter/TileMenu$Sp;

    iput v3, p2, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 1176
    :goto_8c
    iget-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->pillA:Ldev/flexy/controlcenter/TileMenu$Sp;

    const/high16 v3, 0x3f800000    # 1.0f

    iput v3, p2, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 1177
    if-eqz p4, :cond_98

    .line 1178
    const/4 p2, 0x4

    invoke-virtual {p1, p2}, Ldev/flexy/controlcenter/CCView;->haptic(I)V

    .line 1180
    :cond_98
    goto :goto_9d

    .line 1181
    :cond_99
    iget-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->pillA:Ldev/flexy/controlcenter/TileMenu$Sp;

    iput v1, p1, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 1183
    :goto_9d
    iput-object v2, p0, Ldev/flexy/controlcenter/TileMenu;->hit:Ldev/flexy/controlcenter/TileMenu$R;

    .line 1185
    :cond_9f
    iget-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget p1, p1, Landroid/graphics/RectF;->top:F

    sub-float/2addr p1, p3

    div-float/2addr p1, v0

    .line 1186
    iget-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget p2, p2, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr p3, p2

    div-float/2addr p3, v0

    .line 1187
    cmpl-float p2, p1, v1

    const/high16 p4, 0x3fc00000    # 1.5f

    const-wide/high16 v2, 0x403e000000000000L    # 30.0

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    if-lez p2, :cond_d2

    .line 1188
    neg-float p1, p1

    float-to-double p1, p1

    div-double/2addr p1, v2

    invoke-static {p1, p2}, Ljava/lang/Math;->exp(D)D

    move-result-wide p1

    sub-double/2addr v4, p1

    double-to-float p1, v4

    .line 1189
    iget-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->sTop:Ldev/flexy/controlcenter/TileMenu$Sp;

    const/high16 p3, -0x3f500000    # -5.5f

    mul-float/2addr p3, p1

    iput p3, p2, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 1190
    iget-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->sBottom:Ldev/flexy/controlcenter/TileMenu$Sp;

    const/high16 p3, -0x3fc00000    # -3.0f

    mul-float/2addr p3, p1

    iput p3, p2, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 1191
    iget-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->sSide:Ldev/flexy/controlcenter/TileMenu$Sp;

    mul-float/2addr p1, p4

    iput p1, p2, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 1192
    goto :goto_fc

    :cond_d2
    cmpl-float p1, p3, v1

    if-lez p1, :cond_f0

    .line 1193
    neg-float p1, p3

    float-to-double p1, p1

    div-double/2addr p1, v2

    invoke-static {p1, p2}, Ljava/lang/Math;->exp(D)D

    move-result-wide p1

    sub-double/2addr v4, p1

    double-to-float p1, v4

    .line 1194
    iget-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->sTop:Ldev/flexy/controlcenter/TileMenu$Sp;

    mul-float/2addr p4, p1

    iput p4, p2, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 1195
    iget-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->sBottom:Ldev/flexy/controlcenter/TileMenu$Sp;

    const/high16 p3, 0x40800000    # 4.0f

    mul-float/2addr p1, p3

    iput p1, p2, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 1196
    iget-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->sSide:Ldev/flexy/controlcenter/TileMenu$Sp;

    iput p4, p1, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 1197
    goto :goto_fc

    .line 1198
    :cond_f0
    iget-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->sTop:Ldev/flexy/controlcenter/TileMenu$Sp;

    iput v1, p1, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 1199
    iget-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->sBottom:Ldev/flexy/controlcenter/TileMenu$Sp;

    iput v1, p1, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 1200
    iget-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->sSide:Ldev/flexy/controlcenter/TileMenu$Sp;

    iput v1, p1, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 1202
    :goto_fc
    return-void
.end method

.method private unit(Ldev/flexy/controlcenter/CCView;)F
    .registers 3

    .line 464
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

    .line 783
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    return p1
.end method

.method draw(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    .registers 5

    .line 790
    iput-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->view:Ldev/flexy/controlcenter/CCView;

    .line 791
    iput p3, p0, Ldev/flexy/controlcenter/TileMenu;->lastAlpha:F

    .line 792
    sget-boolean v0, Ldev/flexy/controlcenter/TileMenu;->deferring:Z

    if-eqz v0, :cond_10

    .line 794
    iput p3, p0, Ldev/flexy/controlcenter/TileMenu;->drawA:F

    .line 795
    sget-object p1, Ldev/flexy/controlcenter/TileMenu;->PENDING:Ljava/util/ArrayList;

    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 796
    return-void

    .line 798
    :cond_10
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, p3, v0}, Ldev/flexy/controlcenter/TileMenu;->drawMenu(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FZ)V

    .line 799
    return-void
.end method

.method layout(Ldev/flexy/controlcenter/CCView;)V
    .registers 16

    .line 521
    iput-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->view:Ldev/flexy/controlcenter/CCView;

    .line 522
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v0

    .line 523
    iget-boolean v1, p0, Ldev/flexy/controlcenter/TileMenu;->laid:Z

    const v2, 0x4317d99a    # 151.85f

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-nez v1, :cond_4b

    .line 525
    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->source:Ldev/flexy/controlcenter/Module;

    if-eqz v1, :cond_17

    move v1, v4

    goto :goto_18

    :cond_17
    move v1, v5

    :goto_18
    iput-boolean v1, p0, Ldev/flexy/controlcenter/TileMenu;->page:Z

    .line 526
    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->opener:Ljava/lang/Runnable;

    if-eqz v1, :cond_2a

    .line 528
    :try_start_1e
    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->opener:Ljava/lang/Runnable;

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V
    :try_end_23
    .catchall {:try_start_1e .. :try_end_23} :catchall_24

    .line 531
    goto :goto_2a

    .line 529
    :catchall_24
    move-exception v1

    .line 530
    const-string v6, "tile menu open"

    invoke-static {v6, v1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 533
    :cond_2a
    :goto_2a
    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->from:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_48

    .line 534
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

    .line 536
    :cond_48
    invoke-direct {p0}, Ldev/flexy/controlcenter/TileMenu;->rebuild()V

    .line 538
    :cond_4b
    mul-float/2addr v2, v0

    iget v1, p0, Ldev/flexy/controlcenter/TileMenu;->kk:F

    mul-float/2addr v2, v1

    .line 539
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

    .line 540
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

    .line 542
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

    .line 543
    iget-boolean v7, p0, Ldev/flexy/controlcenter/TileMenu;->page:Z

    if-eqz v7, :cond_ac

    iget-object v7, p0, Ldev/flexy/controlcenter/TileMenu;->from:Landroid/graphics/RectF;

    invoke-virtual {v7}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_ac

    .line 544
    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->rest:Landroid/graphics/RectF;

    iget-object v2, p0, Ldev/flexy/controlcenter/TileMenu;->from:Landroid/graphics/RectF;

    invoke-virtual {v1, v2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 545
    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->sqz:Landroid/graphics/RectF;

    iget-object v2, p0, Ldev/flexy/controlcenter/TileMenu;->from:Landroid/graphics/RectF;

    invoke-virtual {v1, v2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    goto :goto_f3

    .line 546
    :cond_ac
    iget-boolean v7, p0, Ldev/flexy/controlcenter/TileMenu;->wide:Z

    const v8, 0x3f59999a    # 0.85f

    const/high16 v9, 0x40000000    # 2.0f

    if-eqz v7, :cond_d8

    .line 547
    iget-object v2, p0, Ldev/flexy/controlcenter/TileMenu;->rest:Landroid/graphics/RectF;

    iget-object v7, p0, Ldev/flexy/controlcenter/TileMenu;->from:Landroid/graphics/RectF;

    invoke-virtual {v2, v7}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 548
    iget-object v2, p0, Ldev/flexy/controlcenter/TileMenu;->from:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    mul-float/2addr v2, v8

    div-float/2addr v2, v9

    .line 549
    iget-object v7, p0, Ldev/flexy/controlcenter/TileMenu;->from:Landroid/graphics/RectF;

    invoke-virtual {v7}, Landroid/graphics/RectF;->height()F

    move-result v7

    mul-float/2addr v7, v8

    div-float/2addr v7, v9

    .line 550
    iget-object v8, p0, Ldev/flexy/controlcenter/TileMenu;->sqz:Landroid/graphics/RectF;

    sub-float v9, v1, v2

    sub-float v10, v6, v7

    add-float/2addr v1, v2

    add-float/2addr v6, v7

    invoke-virtual {v8, v9, v10, v1, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 551
    goto :goto_f3

    .line 552
    :cond_d8
    iget-object v7, p0, Ldev/flexy/controlcenter/TileMenu;->rest:Landroid/graphics/RectF;

    div-float v10, v2, v9

    sub-float v11, v1, v10

    sub-float v12, v6, v10

    add-float v13, v1, v10

    add-float/2addr v10, v6

    invoke-virtual {v7, v11, v12, v13, v10}, Landroid/graphics/RectF;->set(FFFF)V

    .line 553
    mul-float/2addr v2, v8

    div-float/2addr v2, v9

    .line 554
    iget-object v7, p0, Ldev/flexy/controlcenter/TileMenu;->sqz:Landroid/graphics/RectF;

    sub-float v8, v1, v2

    sub-float v9, v6, v2

    add-float/2addr v1, v2

    add-float/2addr v6, v2

    invoke-virtual {v7, v8, v9, v1, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 556
    :goto_f3
    invoke-direct {p0, p1, v5}, Ldev/flexy/controlcenter/TileMenu;->measure(Ldev/flexy/controlcenter/CCView;I)V

    .line 557
    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->goal:Landroid/graphics/RectF;

    invoke-direct {p0, p1, v1}, Ldev/flexy/controlcenter/TileMenu;->place(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;)V

    .line 558
    iget-boolean p1, p0, Ldev/flexy/controlcenter/TileMenu;->laid:Z

    if-nez p1, :cond_113

    .line 559
    iget-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->goal:Landroid/graphics/RectF;

    invoke-virtual {p1, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 560
    iget-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->old:Landroid/graphics/RectF;

    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->goal:Landroid/graphics/RectF;

    invoke-virtual {p1, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 561
    iget-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->resize:Ldev/flexy/controlcenter/TileMenu$Sp;

    invoke-virtual {p1, v3}, Ldev/flexy/controlcenter/TileMenu$Sp;->snap(F)V

    goto :goto_124

    .line 563
    :cond_113
    iget-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->old:Landroid/graphics/RectF;

    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    invoke-virtual {p1, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 564
    iget-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->resize:Ldev/flexy/controlcenter/TileMenu$Sp;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Ldev/flexy/controlcenter/TileMenu$Sp;->snap(F)V

    .line 565
    iget-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->resize:Ldev/flexy/controlcenter/TileMenu$Sp;

    iput v3, p1, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 567
    :goto_124
    iget-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->to:Landroid/graphics/RectF;

    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->goal:Landroid/graphics/RectF;

    invoke-virtual {p1, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 568
    const/high16 p1, 0x41d00000    # 26.0f

    mul-float/2addr v0, p1

    const p1, 0x3f88d4fe    # 1.069f

    mul-float/2addr v0, p1

    iget p1, p0, Ldev/flexy/controlcenter/TileMenu;->kk:F

    mul-float/2addr v0, p1

    iget p1, p0, Ldev/flexy/controlcenter/TileMenu;->zm:F

    mul-float/2addr v0, p1

    iput v0, p0, Ldev/flexy/controlcenter/TileMenu;->toRadius:F

    .line 569
    iput-boolean v4, p0, Ldev/flexy/controlcenter/TileMenu;->laid:Z

    .line 570
    return-void
.end method

.method onClosed(Ldev/flexy/controlcenter/CCView;)V
    .registers 3

    .line 1206
    invoke-direct {p0}, Ldev/flexy/controlcenter/TileMenu;->letGo()V

    .line 1207
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/TileMenu;->handing:Z

    .line 1208
    invoke-super {p0, p1}, Ldev/flexy/controlcenter/ConnMenu;->onClosed(Ldev/flexy/controlcenter/CCView;)V

    .line 1209
    return-void
.end method

.method onOpen(Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu;
    .registers 2

    .line 310
    iput-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->opener:Ljava/lang/Runnable;

    .line 311
    invoke-super {p0, p1}, Ldev/flexy/controlcenter/ConnMenu;->onOpen(Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu;

    move-result-object p1

    return-object p1
.end method

.method onTouch(Ldev/flexy/controlcenter/CCView;Landroid/view/MotionEvent;FF)V
    .registers 7

    .line 1109
    iput-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->view:Ldev/flexy/controlcenter/CCView;

    .line 1110
    iget-boolean v0, p0, Ldev/flexy/controlcenter/TileMenu;->closing:Z

    if-eqz v0, :cond_7

    .line 1111
    return-void

    .line 1113
    :cond_7
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    packed-switch v0, :pswitch_data_60

    goto :goto_5c

    .line 1136
    :pswitch_f
    invoke-direct {p0}, Ldev/flexy/controlcenter/TileMenu;->letGo()V

    .line 1137
    goto :goto_5c

    .line 1120
    :pswitch_13
    iget-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->hit:Ldev/flexy/controlcenter/TileMenu$R;

    .line 1121
    invoke-direct {p0}, Ldev/flexy/controlcenter/TileMenu;->letGo()V

    .line 1122
    if-eqz p2, :cond_5c

    iget-boolean p3, p2, Ldev/flexy/controlcenter/TileMenu$R;->enabled:Z

    if-eqz p3, :cond_5c

    iget-object p3, p2, Ldev/flexy/controlcenter/TileMenu$R;->action:Ljava/lang/Runnable;

    if-eqz p3, :cond_5c

    .line 1123
    iget-boolean p3, p2, Ldev/flexy/controlcenter/TileMenu$R;->stays:Z

    if-nez p3, :cond_29

    .line 1124
    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/TileMenu;->close(Ldev/flexy/controlcenter/CCView;)V

    .line 1127
    :cond_29
    :try_start_29
    iget-object p3, p2, Ldev/flexy/controlcenter/TileMenu$R;->action:Ljava/lang/Runnable;

    invoke-interface {p3}, Ljava/lang/Runnable;->run()V
    :try_end_2e
    .catchall {:try_start_29 .. :try_end_2e} :catchall_2f

    .line 1130
    goto :goto_48

    .line 1128
    :catchall_2f
    move-exception p3

    .line 1129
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

    .line 1131
    :goto_48
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->refreshAll()V

    goto :goto_5c

    .line 1116
    :pswitch_4c
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/flexy/controlcenter/TileMenu;->finger:Z

    .line 1117
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p2

    const/4 v1, 0x2

    if-ne p2, v1, :cond_57

    goto :goto_58

    :cond_57
    const/4 v0, 0x0

    :goto_58
    invoke-direct {p0, p1, p3, p4, v0}, Ldev/flexy/controlcenter/TileMenu;->track(Ldev/flexy/controlcenter/CCView;FFZ)V

    .line 1118
    nop

    .line 1141
    :cond_5c
    :goto_5c
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    .line 1142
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

    .line 778
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    iget v0, v0, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    return v0
.end method

.method step(Ldev/flexy/controlcenter/CCView;F)Z
    .registers 25

    .line 632
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iput-object v1, v0, Ldev/flexy/controlcenter/TileMenu;->view:Ldev/flexy/controlcenter/CCView;

    .line 634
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

    .line 635
    nop

    .line 636
    iget-boolean v5, v0, Ldev/flexy/controlcenter/TileMenu;->laid:Z

    if-eqz v5, :cond_3b

    iget-boolean v5, v0, Ldev/flexy/controlcenter/TileMenu;->closing:Z

    if-nez v5, :cond_3b

    iget v5, v0, Ldev/flexy/controlcenter/TileMenu;->built:I

    sget v6, Ldev/flexy/controlcenter/ConnState;->version:I

    if-eq v5, v6, :cond_3b

    iget-boolean v5, v0, Ldev/flexy/controlcenter/TileMenu;->finger:Z

    if-nez v5, :cond_3b

    .line 638
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/TileMenu;->rebuild()V

    .line 639
    invoke-virtual/range {p0 .. p1}, Ldev/flexy/controlcenter/TileMenu;->layout(Ldev/flexy/controlcenter/CCView;)V

    .line 641
    :cond_3b
    iget-object v5, v0, Ldev/flexy/controlcenter/TileMenu;->resize:Ldev/flexy/controlcenter/TileMenu$Sp;

    const v6, 0x3ea3d70a    # 0.32f

    const v7, 0x3f5c28f6    # 0.86f

    invoke-virtual {v5, v2, v6, v7}, Ldev/flexy/controlcenter/TileMenu$Sp;->step(FFF)Z

    move-result v5

    const/4 v6, 0x0

    or-int/2addr v5, v6

    .line 642
    iget-object v7, v0, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget-object v8, v0, Ldev/flexy/controlcenter/TileMenu;->old:Landroid/graphics/RectF;

    iget-object v9, v0, Ldev/flexy/controlcenter/TileMenu;->goal:Landroid/graphics/RectF;

    iget-object v10, v0, Ldev/flexy/controlcenter/TileMenu;->resize:Ldev/flexy/controlcenter/TileMenu$Sp;

    iget v10, v10, Ldev/flexy/controlcenter/TileMenu$Sp;->v:F

    invoke-static {v7, v8, v9, v10}, Ldev/flexy/controlcenter/TileMenu;->lerp(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;F)V

    .line 643
    iget-object v7, v0, Ldev/flexy/controlcenter/TileMenu;->to:Landroid/graphics/RectF;

    iget-object v8, v0, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    invoke-virtual {v7, v8}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 644
    iget-object v7, v0, Ldev/flexy/controlcenter/TileMenu;->sTop:Ldev/flexy/controlcenter/TileMenu$Sp;

    const/high16 v8, 0x3e800000    # 0.25f

    const v9, 0x3f4ccccd    # 0.8f

    invoke-virtual {v7, v2, v8, v9}, Ldev/flexy/controlcenter/TileMenu$Sp;->step(FFF)Z

    move-result v7

    or-int/2addr v5, v7

    .line 645
    iget-object v7, v0, Ldev/flexy/controlcenter/TileMenu;->sBottom:Ldev/flexy/controlcenter/TileMenu$Sp;

    invoke-virtual {v7, v2, v8, v9}, Ldev/flexy/controlcenter/TileMenu$Sp;->step(FFF)Z

    move-result v7

    or-int/2addr v5, v7

    .line 646
    iget-object v7, v0, Ldev/flexy/controlcenter/TileMenu;->sSide:Ldev/flexy/controlcenter/TileMenu$Sp;

    invoke-virtual {v7, v2, v8, v9}, Ldev/flexy/controlcenter/TileMenu$Sp;->step(FFF)Z

    move-result v7

    or-int/2addr v5, v7

    .line 647
    iget-object v7, v0, Ldev/flexy/controlcenter/TileMenu;->pillY:Ldev/flexy/controlcenter/TileMenu$Sp;

    const v8, 0x3e4ccccd    # 0.2f

    const v9, 0x3f666666    # 0.9f

    invoke-virtual {v7, v2, v8, v9}, Ldev/flexy/controlcenter/TileMenu$Sp;->step(FFF)Z

    move-result v7

    or-int/2addr v5, v7

    .line 648
    iget-object v7, v0, Ldev/flexy/controlcenter/TileMenu;->pillH:Ldev/flexy/controlcenter/TileMenu$Sp;

    invoke-virtual {v7, v2, v8, v9}, Ldev/flexy/controlcenter/TileMenu$Sp;->step(FFF)Z

    move-result v7

    or-int/2addr v5, v7

    .line 649
    iget-object v7, v0, Ldev/flexy/controlcenter/TileMenu;->pillA:Ldev/flexy/controlcenter/TileMenu$Sp;

    const v9, 0x3e19999a    # 0.15f

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-virtual {v7, v2, v9, v10}, Ldev/flexy/controlcenter/TileMenu$Sp;->step(FFF)Z

    move-result v7

    or-int/2addr v5, v7

    .line 650
    invoke-direct/range {p0 .. p1}, Ldev/flexy/controlcenter/TileMenu;->unit(Ldev/flexy/controlcenter/CCView;)F

    move-result v7

    .line 651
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

    .line 652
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

    .line 653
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

    .line 654
    :goto_f3
    iget-boolean v12, v0, Ldev/flexy/controlcenter/TileMenu;->wide:Z

    if-eqz v12, :cond_fa

    const/high16 v12, 0x3f000000    # 0.5f

    goto :goto_fc

    :cond_fa
    const/high16 v12, 0x3ec00000    # 0.375f

    .line 655
    :goto_fc
    iget-boolean v14, v0, Ldev/flexy/controlcenter/TileMenu;->closing:Z

    const v16, 0x3d23d70a    # 0.04f

    const v17, 0x3df5c28f    # 0.12f

    const/high16 v18, 0x41600000    # 14.0f

    const v20, 0x3d4ccccd    # 0.05f

    const v21, 0x3dcccccd    # 0.1f

    if-nez v14, :cond_270

    .line 656
    iget v1, v0, Ldev/flexy/controlcenter/TileMenu;->openT:F

    add-float/2addr v1, v2

    iput v1, v0, Ldev/flexy/controlcenter/TileMenu;->openT:F

    .line 658
    iget-boolean v1, v0, Ldev/flexy/controlcenter/TileMenu;->page:Z

    if-eqz v1, :cond_11c

    iget v1, v0, Ldev/flexy/controlcenter/TileMenu;->openT:F

    add-float v1, v1, v20

    goto :goto_11e

    :cond_11c
    iget v1, v0, Ldev/flexy/controlcenter/TileMenu;->openT:F

    .line 659
    :goto_11e
    cmpg-float v2, v1, v20

    if-gez v2, :cond_15f

    .line 660
    div-float v1, v1, v20

    invoke-static {v1}, Ldev/flexy/controlcenter/TileMenu;->smooth(F)F

    move-result v1

    .line 661
    iget-object v4, v0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget-object v7, v0, Ldev/flexy/controlcenter/TileMenu;->from:Landroid/graphics/RectF;

    iget-object v9, v0, Ldev/flexy/controlcenter/TileMenu;->sqz:Landroid/graphics/RectF;

    invoke-static {v4, v7, v9, v1}, Ldev/flexy/controlcenter/TileMenu;->lerp(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;F)V

    .line 662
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

    .line 663
    iput v3, v0, Ldev/flexy/controlcenter/TileMenu;->menuA:F

    .line 664
    iput v10, v0, Ldev/flexy/controlcenter/TileMenu;->ghostA:F

    .line 665
    mul-float v1, v1, v18

    iput v1, v0, Ldev/flexy/controlcenter/TileMenu;->blurPt:F

    .line 666
    iput v3, v0, Ldev/flexy/controlcenter/TileMenu;->underA:F

    .line 667
    iget-object v1, v0, Ldev/flexy/controlcenter/TileMenu;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    iput v3, v1, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    .line 668
    goto/16 :goto_25e

    .line 669
    :cond_15f
    sub-float v1, v1, v20

    .line 670
    invoke-static {v1}, Ldev/flexy/controlcenter/TileMenu;->spring(F)F

    move-result v7

    .line 671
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

    .line 672
    iget-object v6, v0, Ldev/flexy/controlcenter/TileMenu;->rest:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->height()F

    move-result v6

    mul-float/2addr v6, v14

    div-float v13, v1, v20

    const v14, 0x3f333333    # 0.7f

    invoke-static {v13, v14}, Ldev/flexy/controlcenter/TileMenu;->bump(FF)F

    move-result v13

    mul-float/2addr v6, v13

    .line 673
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

    .line 674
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

    .line 673
    invoke-virtual {v13, v3, v14, v10, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 675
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

    .line 676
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

    .line 677
    const v3, 0x3c88ce70    # 0.0167f

    sub-float v3, v1, v3

    div-float v3, v3, v21

    invoke-static {v3}, Ldev/flexy/controlcenter/TileMenu;->smooth(F)F

    move-result v3

    iput v3, v0, Ldev/flexy/controlcenter/TileMenu;->menuA:F

    .line 678
    const v3, 0x3d889a02    # 0.0667f

    div-float v3, v1, v3

    invoke-static {v3}, Ldev/flexy/controlcenter/TileMenu;->smooth(F)F

    move-result v3

    const/high16 v4, 0x3f800000    # 1.0f

    sub-float v10, v4, v3

    iput v10, v0, Ldev/flexy/controlcenter/TileMenu;->ghostA:F

    .line 679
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

    .line 680
    const/high16 v3, 0x40400000    # 3.0f

    iput v3, v0, Ldev/flexy/controlcenter/TileMenu;->underBlur:F

    .line 681
    const v3, 0x3e6e978d    # 0.233f

    div-float v3, v1, v3

    invoke-static {v3}, Ldev/flexy/controlcenter/TileMenu;->smooth(F)F

    move-result v3

    sub-float v10, v4, v3

    mul-float v10, v10, v18

    iput v10, v0, Ldev/flexy/controlcenter/TileMenu;->blurPt:F

    .line 682
    iget-object v3, v0, Ldev/flexy/controlcenter/TileMenu;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    const/4 v6, 0x0

    invoke-static {v6, v7}, Ljava/lang/Math;->max(FF)F

    move-result v7

    invoke-static {v4, v7}, Ljava/lang/Math;->min(FF)F

    move-result v6

    iput v6, v3, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    .line 683
    const v3, 0x3f19999a    # 0.6f

    cmpg-float v1, v1, v3

    if-gez v1, :cond_24a

    .line 684
    const/4 v5, 0x1

    goto :goto_25e

    .line 686
    :cond_24a
    iget-object v1, v0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget-object v3, v0, Ldev/flexy/controlcenter/TileMenu;->cur:Landroid/graphics/RectF;

    invoke-virtual {v1, v3}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 687
    iget v1, v0, Ldev/flexy/controlcenter/TileMenu;->toRadius:F

    iput v1, v0, Ldev/flexy/controlcenter/TileMenu;->radius:F

    .line 688
    iget-object v1, v0, Ldev/flexy/controlcenter/TileMenu;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    const/high16 v3, 0x3f800000    # 1.0f

    iput v3, v1, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    .line 689
    const/4 v1, 0x0

    iput v1, v0, Ldev/flexy/controlcenter/TileMenu;->underA:F

    .line 692
    :goto_25e
    if-gez v2, :cond_262

    const/4 v1, 0x1

    goto :goto_263

    :cond_262
    const/4 v1, 0x0

    :goto_263
    or-int/2addr v1, v5

    .line 693
    const/high16 v2, 0x3f800000    # 1.0f

    iput v2, v0, Ldev/flexy/controlcenter/TileMenu;->glassA:F

    .line 694
    const/4 v2, 0x0

    iput-boolean v2, v0, Ldev/flexy/controlcenter/TileMenu;->handing:Z

    .line 695
    move v2, v1

    const/4 v1, 0x0

    const/4 v3, 0x0

    goto/16 :goto_455

    .line 696
    :cond_270
    iget v3, v0, Ldev/flexy/controlcenter/TileMenu;->closeT:F

    const/4 v4, 0x0

    cmpg-float v3, v3, v4

    if-gez v3, :cond_290

    .line 697
    iput v4, v0, Ldev/flexy/controlcenter/TileMenu;->closeT:F

    .line 698
    iget-object v2, v0, Ldev/flexy/controlcenter/TileMenu;->closeFrom:Landroid/graphics/RectF;

    iget-object v3, v0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    invoke-virtual {v2, v3}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 699
    iget v2, v0, Ldev/flexy/controlcenter/TileMenu;->radius:F

    iput v2, v0, Ldev/flexy/controlcenter/TileMenu;->closeFromR:F

    .line 700
    const/4 v2, 0x0

    iput-boolean v2, v0, Ldev/flexy/controlcenter/TileMenu;->finger:Z

    .line 701
    const/4 v2, 0x0

    iput-object v2, v0, Ldev/flexy/controlcenter/TileMenu;->hit:Ldev/flexy/controlcenter/TileMenu$R;

    .line 702
    iget-object v2, v0, Ldev/flexy/controlcenter/TileMenu;->pillA:Ldev/flexy/controlcenter/TileMenu$Sp;

    const/4 v3, 0x0

    iput v3, v2, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    goto :goto_295

    .line 704
    :cond_290
    iget v3, v0, Ldev/flexy/controlcenter/TileMenu;->closeT:F

    add-float/2addr v3, v2

    iput v3, v0, Ldev/flexy/controlcenter/TileMenu;->closeT:F

    .line 706
    :goto_295
    iget v2, v0, Ldev/flexy/controlcenter/TileMenu;->closeT:F

    .line 707
    nop

    .line 709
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

    .line 710
    :cond_2b1
    const/4 v1, 0x1

    iput-boolean v1, v0, Ldev/flexy/controlcenter/TileMenu;->quick:Z

    .line 711
    const/4 v1, 0x0

    iput v1, v0, Ldev/flexy/controlcenter/TileMenu;->closeT:F

    .line 712
    nop

    .line 713
    iget-object v1, v0, Ldev/flexy/controlcenter/TileMenu;->closeFrom:Landroid/graphics/RectF;

    iget-object v2, v0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    invoke-virtual {v1, v2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 714
    iget v1, v0, Ldev/flexy/controlcenter/TileMenu;->radius:F

    iput v1, v0, Ldev/flexy/controlcenter/TileMenu;->closeFromR:F

    const/4 v2, 0x0

    .line 716
    :cond_2c4
    div-float v1, v2, v16

    invoke-static {v1}, Ldev/flexy/controlcenter/TileMenu;->smooth(F)F

    move-result v1

    const/high16 v3, 0x3f800000    # 1.0f

    sub-float v10, v3, v1

    iput v10, v0, Ldev/flexy/controlcenter/TileMenu;->menuA:F

    .line 717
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

    .line 719
    iget-boolean v1, v0, Ldev/flexy/controlcenter/TileMenu;->quick:Z

    if-eqz v1, :cond_2e8

    const/4 v1, 0x0

    goto :goto_303

    .line 720
    :cond_2e8
    const v1, 0x3cf5c28f    # 0.03f

    div-float v1, v2, v1

    .line 719
    invoke-static {v1}, Ldev/flexy/controlcenter/TileMenu;->smooth(F)F

    move-result v1

    const v3, 0x3f733333    # 0.95f

    mul-float/2addr v1, v3

    sub-float v3, v2, v21

    const/high16 v4, 0x3e000000    # 0.125f

    div-float/2addr v3, v4

    .line 720
    invoke-static {v3}, Ldev/flexy/controlcenter/TileMenu;->smooth(F)F

    move-result v3

    const/high16 v4, 0x3f800000    # 1.0f

    sub-float v10, v4, v3

    mul-float/2addr v1, v10

    :goto_303
    iput v1, v0, Ldev/flexy/controlcenter/TileMenu;->underA:F

    .line 721
    const/4 v1, 0x0

    iput v1, v0, Ldev/flexy/controlcenter/TileMenu;->underBlur:F

    .line 722
    iget-boolean v1, v0, Ldev/flexy/controlcenter/TileMenu;->quick:Z

    if-eqz v1, :cond_340

    .line 723
    div-float v2, v2, v17

    invoke-static {v2}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v1

    .line 724
    iget-object v2, v0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget-object v3, v0, Ldev/flexy/controlcenter/TileMenu;->closeFrom:Landroid/graphics/RectF;

    invoke-virtual {v2, v3}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 725
    iget v2, v0, Ldev/flexy/controlcenter/TileMenu;->closeFromR:F

    iput v2, v0, Ldev/flexy/controlcenter/TileMenu;->radius:F

    .line 726
    const/4 v2, 0x0

    iput v2, v0, Ldev/flexy/controlcenter/TileMenu;->blurPt:F

    .line 727
    const/4 v2, 0x1

    iput-boolean v2, v0, Ldev/flexy/controlcenter/TileMenu;->handing:Z

    .line 728
    invoke-static {v1}, Ldev/flexy/controlcenter/TileMenu;->smooth(F)F

    move-result v2

    const/high16 v3, 0x3f800000    # 1.0f

    sub-float v10, v3, v2

    iput v10, v0, Ldev/flexy/controlcenter/TileMenu;->glassA:F

    .line 729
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

    .line 730
    const/4 v1, 0x0

    const/4 v3, 0x0

    goto/16 :goto_450

    :cond_340
    iget-boolean v1, v0, Ldev/flexy/controlcenter/TileMenu;->page:Z

    if-eqz v1, :cond_388

    const v1, 0x3e4ccccd    # 0.2f

    cmpg-float v3, v2, v1

    if-gez v3, :cond_388

    .line 732
    div-float v1, v2, v1

    invoke-static {v1}, Ldev/flexy/controlcenter/TileMenu;->smooth(F)F

    move-result v1

    .line 733
    iget-object v3, v0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget-object v4, v0, Ldev/flexy/controlcenter/TileMenu;->closeFrom:Landroid/graphics/RectF;

    iget-object v5, v0, Ldev/flexy/controlcenter/TileMenu;->rest:Landroid/graphics/RectF;

    invoke-static {v3, v4, v5, v1}, Ldev/flexy/controlcenter/TileMenu;->lerp(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;F)V

    .line 734
    iget v3, v0, Ldev/flexy/controlcenter/TileMenu;->closeFromR:F

    invoke-static {v3, v11, v1}, Ldev/flexy/controlcenter/TileMenu;->lerp(FFF)F

    move-result v1

    iput v1, v0, Ldev/flexy/controlcenter/TileMenu;->radius:F

    .line 735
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

    .line 736
    iput v3, v0, Ldev/flexy/controlcenter/TileMenu;->glassA:F

    .line 737
    const/4 v1, 0x0

    iput-boolean v1, v0, Ldev/flexy/controlcenter/TileMenu;->handing:Z

    .line 738
    iget-object v1, v0, Ldev/flexy/controlcenter/TileMenu;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    const/high16 v2, 0x3f000000    # 0.5f

    iput v2, v1, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    .line 739
    const/4 v1, 0x0

    const/4 v3, 0x0

    goto/16 :goto_450

    :cond_388
    cmpg-float v1, v2, v21

    if-gez v1, :cond_3cf

    .line 740
    div-float v1, v2, v21

    invoke-static {v1}, Ldev/flexy/controlcenter/TileMenu;->smooth(F)F

    move-result v1

    .line 741
    iget-object v3, v0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget-object v4, v0, Ldev/flexy/controlcenter/TileMenu;->closeFrom:Landroid/graphics/RectF;

    iget-object v5, v0, Ldev/flexy/controlcenter/TileMenu;->sqz:Landroid/graphics/RectF;

    invoke-static {v3, v4, v5, v1}, Ldev/flexy/controlcenter/TileMenu;->lerp(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;F)V

    .line 742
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

    .line 743
    div-float v2, v2, v20

    invoke-static {v2}, Ldev/flexy/controlcenter/TileMenu;->smooth(F)F

    move-result v1

    mul-float v1, v1, v18

    iput v1, v0, Ldev/flexy/controlcenter/TileMenu;->blurPt:F

    .line 744
    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, v0, Ldev/flexy/controlcenter/TileMenu;->glassA:F

    .line 745
    const/4 v1, 0x0

    iput-boolean v1, v0, Ldev/flexy/controlcenter/TileMenu;->handing:Z

    .line 746
    iget-object v1, v0, Ldev/flexy/controlcenter/TileMenu;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    const/high16 v2, 0x3f000000    # 0.5f

    iput v2, v1, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    .line 747
    const/4 v1, 0x0

    const/4 v3, 0x0

    goto/16 :goto_450

    :cond_3cf
    const v1, 0x3e4ccccd    # 0.2f

    cmpg-float v1, v2, v1

    if-gez v1, :cond_419

    .line 748
    sub-float v2, v2, v21

    div-float v1, v2, v21

    invoke-static {v1}, Ldev/flexy/controlcenter/TileMenu;->smooth(F)F

    move-result v1

    .line 749
    iget-object v3, v0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget-object v4, v0, Ldev/flexy/controlcenter/TileMenu;->sqz:Landroid/graphics/RectF;

    iget-object v5, v0, Ldev/flexy/controlcenter/TileMenu;->rest:Landroid/graphics/RectF;

    invoke-static {v3, v4, v5, v1}, Ldev/flexy/controlcenter/TileMenu;->lerp(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;F)V

    .line 750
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

    .line 751
    div-float v2, v2, v17

    invoke-static {v2}, Ldev/flexy/controlcenter/TileMenu;->smooth(F)F

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float v10, v2, v1

    mul-float v10, v10, v18

    iput v10, v0, Ldev/flexy/controlcenter/TileMenu;->blurPt:F

    .line 752
    iput v2, v0, Ldev/flexy/controlcenter/TileMenu;->glassA:F

    .line 753
    const/4 v1, 0x0

    iput-boolean v1, v0, Ldev/flexy/controlcenter/TileMenu;->handing:Z

    .line 754
    iget-object v2, v0, Ldev/flexy/controlcenter/TileMenu;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    const/high16 v3, 0x3f000000    # 0.5f

    iput v3, v2, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    .line 755
    const/4 v3, 0x0

    goto :goto_450

    .line 756
    :cond_419
    const/4 v1, 0x0

    sub-float v2, v2, v21

    sub-float v2, v2, v21

    div-float v2, v2, v20

    invoke-static {v2}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v2

    .line 757
    iget-object v3, v0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget-object v4, v0, Ldev/flexy/controlcenter/TileMenu;->rest:Landroid/graphics/RectF;

    invoke-virtual {v3, v4}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 758
    iget-boolean v3, v0, Ldev/flexy/controlcenter/TileMenu;->page:Z

    if-eqz v3, :cond_430

    move v7, v11

    :cond_430
    iput v7, v0, Ldev/flexy/controlcenter/TileMenu;->radius:F

    .line 759
    const/4 v3, 0x0

    iput v3, v0, Ldev/flexy/controlcenter/TileMenu;->blurPt:F

    .line 760
    const/4 v3, 0x1

    iput-boolean v3, v0, Ldev/flexy/controlcenter/TileMenu;->handing:Z

    .line 761
    const/high16 v3, 0x3f800000    # 1.0f

    sub-float v10, v3, v2

    iput v10, v0, Ldev/flexy/controlcenter/TileMenu;->glassA:F

    .line 762
    iget-object v4, v0, Ldev/flexy/controlcenter/TileMenu;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    const/high16 v5, 0x40400000    # 3.0f

    div-float/2addr v10, v5

    iput v10, v4, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    .line 763
    cmpl-float v2, v2, v3

    if-ltz v2, :cond_44f

    .line 764
    iget-object v2, v0, Ldev/flexy/controlcenter/TileMenu;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    const/4 v3, 0x0

    iput v3, v2, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    goto :goto_450

    .line 763
    :cond_44f
    const/4 v3, 0x0

    .line 767
    :goto_450
    iget-object v2, v0, Ldev/flexy/controlcenter/TileMenu;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    iput v3, v2, Ldev/flexy/controlcenter/Glass$Spring;->velocity:F

    const/4 v2, 0x1

    .line 769
    :goto_455
    iget-object v4, v0, Ldev/flexy/controlcenter/TileMenu;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    iput v3, v4, Ldev/flexy/controlcenter/Glass$Spring;->velocity:F

    .line 770
    iget v3, v0, Ldev/flexy/controlcenter/TileMenu;->underA:F

    const v4, 0x3b03126f    # 0.002f

    cmpl-float v3, v3, v4

    if-lez v3, :cond_469

    .line 771
    sget v3, Ldev/flexy/controlcenter/TileMenu;->wanted:I

    const/4 v4, 0x1

    add-int/2addr v3, v4

    sput v3, Ldev/flexy/controlcenter/TileMenu;->wanted:I

    goto :goto_46a

    .line 770
    :cond_469
    const/4 v4, 0x1

    .line 773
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
