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
.field static final BASE:F = 22.0f

.field static final BLUR:F = 14.0f

.field static final BT_MAX:I = 0x5

.field static final CHECK_SHIFT:F = 17.0f

.field static final CHECK_X:F = 21.5f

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

.field static final ICON_TEXT:F = 47.25f

.field static final K:F = 1.069f

.field static final LENS_A:F = 20.0f

.field static final LENS_H:F = 12.0f

.field static final LENS_RIM:F = 0.5f

.field static final LINE:I = 0x1affffff

.field static final MAX_H_SHARE:F = 0.62f

.field static final MAX_W:F = 260.0f

.field static final MIN_W:F = 217.5f

.field static final OUT:F = 3.0f

.field static final OUT_TOP:F = 2.5f

.field static final PAD_BOTTOM:F = 7.5f

.field static final PAD_TOP:F = 8.5f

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

.field static final RIGHT_PAD:F = 46.0f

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

.field static final SUB2:F = 40.0f

.field static final SUB_COLOR:I = -0x7a000001

.field static final TEXT:F = 14.2f

.field static final TILE:F = 151.85f

.field static final TILE_R:F = 29.83f

.field static final TITLE2:F = 22.0f

.field static final UNDER_CLOSE:F = 0.95f

.field static final UNDER_OPEN:F = 0.35f

.field static final UNDER_OPEN_BLUR:F = 3.0f

.field static final X_CHECK:F = 31.75f

.field static final X_PLAIN:F = 20.5f

.field private static backStart:F

.field private static deferring:Z

.field private static frame:Landroid/graphics/RenderNode;

.field private static lensBroken:Z

.field private static wanted:I


# instance fields
.field private anyCheck:Z

.field private final base:Landroid/graphics/RectF;

.field private final baseY:F

.field private blurPt:F

.field private built:I

.field private final checkX:F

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

.field private final home:Landroid/graphics/RectF;

.field private homeK:F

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

.field private final minW:F

.field private final mixed:Ldev/flexy/controlcenter/Glass$Look;

.field private final model:Ldev/flexy/controlcenter/ConnMenu$Model;

.field private node:Landroid/graphics/RenderNode;

.field private final old:Landroid/graphics/RectF;

.field private openT:F

.field private opener:Ljava/lang/Runnable;

.field private final padBottom:F

.field private final padTop:F

.field private page:Z

.field private final path:Landroid/graphics/Path;

.field private final pill:Landroid/graphics/RectF;

.field private final pillA:Ldev/flexy/controlcenter/TileMenu$Sp;

.field private final pillH:Ldev/flexy/controlcenter/TileMenu$Sp;

.field private final pillY:Ldev/flexy/controlcenter/TileMenu$Sp;

.field private quick:Z

.field private final resize:Ldev/flexy/controlcenter/TileMenu$Sp;

.field private final rest:Landroid/graphics/RectF;

.field private final rowH:F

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

.field private final xCheck:F

.field private final zm:F


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 165
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/TileMenu;->PENDING:Ljava/util/ArrayList;

    .line 198
    invoke-static {}, Ldev/flexy/controlcenter/TileMenu;->stroke()Landroid/graphics/Paint;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/TileMenu;->STROKE:Landroid/graphics/Paint;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Ldev/flexy/controlcenter/ConnMenu$Model;)V
    .registers 7

    .line 265
    invoke-direct {p0, p2}, Ldev/flexy/controlcenter/ConnMenu;-><init>(Ldev/flexy/controlcenter/ConnMenu$Model;)V

    .line 127
    const/high16 v0, -0x80000000

    iput v0, p0, Ldev/flexy/controlcenter/TileMenu;->built:I

    .line 128
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    .line 132
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Ldev/flexy/controlcenter/TileMenu;->kk:F

    .line 143
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->home:Landroid/graphics/RectF;

    .line 148
    iput v0, p0, Ldev/flexy/controlcenter/TileMenu;->lastAlpha:F

    .line 149
    new-instance v1, Ldev/flexy/controlcenter/Glass$Look;

    invoke-direct {v1}, Ldev/flexy/controlcenter/Glass$Look;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->mixed:Ldev/flexy/controlcenter/Glass$Look;

    .line 152
    iput v0, p0, Ldev/flexy/controlcenter/TileMenu;->drawA:F

    .line 155
    new-instance v1, Ldev/flexy/controlcenter/TileMenu$1;

    invoke-direct {v1, p0}, Ldev/flexy/controlcenter/TileMenu$1;-><init>(Ldev/flexy/controlcenter/TileMenu;)V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->inside:Ldev/flexy/controlcenter/GlassPaint$Backdrop;

    .line 167
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->rest:Landroid/graphics/RectF;

    .line 168
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->sqz:Landroid/graphics/RectF;

    .line 169
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    .line 170
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->goal:Landroid/graphics/RectF;

    .line 171
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->old:Landroid/graphics/RectF;

    .line 172
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->cur:Landroid/graphics/RectF;

    .line 173
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->closeFrom:Landroid/graphics/RectF;

    .line 174
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->tmp:Landroid/graphics/RectF;

    .line 177
    const/high16 v1, -0x40800000    # -1.0f

    iput v1, p0, Ldev/flexy/controlcenter/TileMenu;->closeT:F

    .line 179
    iput v0, p0, Ldev/flexy/controlcenter/TileMenu;->glassA:F

    .line 181
    iput v0, p0, Ldev/flexy/controlcenter/TileMenu;->ghostA:F

    .line 184
    new-instance v1, Ldev/flexy/controlcenter/TileMenu$Sp;

    invoke-direct {v1, v0}, Ldev/flexy/controlcenter/TileMenu$Sp;-><init>(F)V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->resize:Ldev/flexy/controlcenter/TileMenu$Sp;

    .line 185
    new-instance v1, Ldev/flexy/controlcenter/TileMenu$Sp;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Ldev/flexy/controlcenter/TileMenu$Sp;-><init>(F)V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->pillY:Ldev/flexy/controlcenter/TileMenu$Sp;

    .line 186
    new-instance v1, Ldev/flexy/controlcenter/TileMenu$Sp;

    const/high16 v3, 0x41f00000    # 30.0f

    invoke-direct {v1, v3}, Ldev/flexy/controlcenter/TileMenu$Sp;-><init>(F)V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->pillH:Ldev/flexy/controlcenter/TileMenu$Sp;

    .line 187
    new-instance v1, Ldev/flexy/controlcenter/TileMenu$Sp;

    invoke-direct {v1, v2}, Ldev/flexy/controlcenter/TileMenu$Sp;-><init>(F)V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->pillA:Ldev/flexy/controlcenter/TileMenu$Sp;

    .line 188
    new-instance v1, Ldev/flexy/controlcenter/TileMenu$Sp;

    invoke-direct {v1, v2}, Ldev/flexy/controlcenter/TileMenu$Sp;-><init>(F)V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->sTop:Ldev/flexy/controlcenter/TileMenu$Sp;

    .line 189
    new-instance v1, Ldev/flexy/controlcenter/TileMenu$Sp;

    invoke-direct {v1, v2}, Ldev/flexy/controlcenter/TileMenu$Sp;-><init>(F)V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->sBottom:Ldev/flexy/controlcenter/TileMenu$Sp;

    .line 190
    new-instance v1, Ldev/flexy/controlcenter/TileMenu$Sp;

    invoke-direct {v1, v2}, Ldev/flexy/controlcenter/TileMenu$Sp;-><init>(F)V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->sSide:Ldev/flexy/controlcenter/TileMenu$Sp;

    .line 196
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->path:Landroid/graphics/Path;

    .line 197
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->pill:Landroid/graphics/RectF;

    .line 266
    iput-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->id:Ljava/lang/String;

    .line 267
    iput-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->model:Ldev/flexy/controlcenter/ConnMenu$Model;

    .line 268
    iput v0, p0, Ldev/flexy/controlcenter/TileMenu;->zm:F

    .line 269
    const-string p2, "share"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    .line 270
    const-string v0, "wifi"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 271
    if-eqz p2, :cond_c4

    const/high16 v1, 0x42140000    # 37.0f

    goto :goto_c6

    :cond_c4
    const/high16 v1, 0x420e0000    # 35.5f

    :goto_c6
    iput v1, p0, Ldev/flexy/controlcenter/TileMenu;->rowH:F

    .line 272
    if-eqz p2, :cond_cd

    const/high16 v1, 0x41b60000    # 22.75f

    goto :goto_cf

    :cond_cd
    const/high16 v1, 0x41b00000    # 22.0f

    :goto_cf
    iput v1, p0, Ldev/flexy/controlcenter/TileMenu;->baseY:F

    .line 273
    if-eqz p2, :cond_d6

    const/high16 v1, 0x410c0000    # 8.75f

    goto :goto_d8

    :cond_d6
    const/high16 v1, 0x41080000    # 8.5f

    :goto_d8
    iput v1, p0, Ldev/flexy/controlcenter/TileMenu;->padTop:F

    .line 274
    if-eqz p2, :cond_df

    const/high16 v1, 0x40e80000    # 7.25f

    goto :goto_e1

    :cond_df
    const/high16 v1, 0x40f00000    # 7.5f

    :goto_e1
    iput v1, p0, Ldev/flexy/controlcenter/TileMenu;->padBottom:F

    .line 275
    if-eqz p2, :cond_e8

    const/high16 v1, 0x41f20000    # 30.25f

    goto :goto_ea

    :cond_e8
    const/high16 v1, 0x41fe0000    # 31.75f

    :goto_ea
    iput v1, p0, Ldev/flexy/controlcenter/TileMenu;->xCheck:F

    .line 276
    if-eqz p2, :cond_f1

    const/high16 v1, 0x41aa0000    # 21.25f

    goto :goto_f8

    :cond_f1
    if-eqz v0, :cond_f6

    const/high16 v1, 0x41ae0000    # 21.75f

    goto :goto_f8

    :cond_f6
    const/high16 v1, 0x41ac0000    # 21.5f

    :goto_f8
    iput v1, p0, Ldev/flexy/controlcenter/TileMenu;->checkX:F

    .line 277
    if-eqz v0, :cond_ff

    const/high16 p1, 0x43670000    # 231.0f

    goto :goto_113

    :cond_ff
    const-string v0, "bluetooth"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_10a

    const/high16 p1, 0x43600000    # 224.0f

    goto :goto_113

    :cond_10a
    if-eqz p2, :cond_110

    const p1, 0x43578000    # 215.5f

    goto :goto_113

    :cond_110
    const p1, 0x43598000    # 217.5f

    :goto_113
    iput p1, p0, Ldev/flexy/controlcenter/TileMenu;->minW:F

    .line 278
    return-void
.end method

.method static synthetic access$000(Ldev/flexy/controlcenter/TileMenu;Landroid/graphics/Canvas;)V
    .registers 2

    .line 50
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/TileMenu;->drawInside(Landroid/graphics/Canvas;)V

    return-void
.end method

.method static backStart()F
    .registers 1

    .line 346
    sget v0, Ldev/flexy/controlcenter/TileMenu;->backStart:F

    return v0
.end method

.method private static bump(FF)F
    .registers 6

    .line 733
    const/4 v0, 0x0

    cmpg-float v1, p0, v0

    if-gtz v1, :cond_6

    .line 734
    return v0

    .line 736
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

    .line 1222
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 1223
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->path:Landroid/graphics/Path;

    const v1, 0x405ccccd    # 3.45f

    mul-float/2addr v1, p4

    sub-float v2, p2, v1

    const v3, 0x3e99999a    # 0.3f

    mul-float/2addr v3, p4

    add-float/2addr v3, p3

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1224
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->path:Landroid/graphics/Path;

    const v2, 0x3f4ccccd    # 0.8f

    mul-float/2addr v2, p4

    sub-float v2, p2, v2

    const/high16 v3, 0x40500000    # 3.25f

    mul-float/2addr v3, p4

    add-float/2addr v3, p3

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1225
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->path:Landroid/graphics/Path;

    add-float/2addr p2, v1

    sub-float/2addr p3, v1

    invoke-virtual {v0, p2, p3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1226
    sget-object p2, Ldev/flexy/controlcenter/TileMenu;->STROKE:Landroid/graphics/Paint;

    invoke-virtual {p2, p5}, Landroid/graphics/Paint;->setColor(I)V

    .line 1227
    sget-object p2, Ldev/flexy/controlcenter/TileMenu;->STROKE:Landroid/graphics/Paint;

    const/high16 p3, 0x3fc00000    # 1.5f

    mul-float/2addr p4, p3

    invoke-virtual {p2, p4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1228
    iget-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->path:Landroid/graphics/Path;

    sget-object p3, Ldev/flexy/controlcenter/TileMenu;->STROKE:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1229
    return-void
.end method

.method static drawFrame(Ldev/flexy/controlcenter/CCView;Landroid/graphics/Canvas;)V
    .registers 7

    .line 923
    sget v0, Ldev/flexy/controlcenter/TileMenu;->wanted:I

    .line 924
    const/4 v1, 0x0

    sput v1, Ldev/flexy/controlcenter/TileMenu;->wanted:I

    .line 925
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

    .line 929
    :cond_19
    sget-object v0, Ldev/flexy/controlcenter/TileMenu;->PENDING:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 930
    nop

    .line 932
    const/4 v0, 0x1

    :try_start_20
    sget-object v2, Ldev/flexy/controlcenter/TileMenu;->frame:Landroid/graphics/RenderNode;

    if-nez v2, :cond_2d

    .line 933
    new-instance v2, Landroid/graphics/RenderNode;

    const-string v3, "cc-under-tile-menu"

    invoke-direct {v2, v3}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    sput-object v2, Ldev/flexy/controlcenter/TileMenu;->frame:Landroid/graphics/RenderNode;

    .line 935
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

    .line 936
    sget-object v2, Ldev/flexy/controlcenter/TileMenu;->frame:Landroid/graphics/RenderNode;

    invoke-virtual {v2}, Landroid/graphics/RenderNode;->beginRecording()Landroid/graphics/RecordingCanvas;

    move-result-object v2

    .line 937
    sput-boolean v0, Ldev/flexy/controlcenter/TileMenu;->deferring:Z
    :try_end_4a
    .catchall {:try_start_20 .. :try_end_4a} :catchall_68

    .line 939
    :try_start_4a
    invoke-virtual {p0, v2}, Ldev/flexy/controlcenter/CCView;->drawSafely(Landroid/graphics/Canvas;)V
    :try_end_4d
    .catchall {:try_start_4a .. :try_end_4d} :catchall_5f

    .line 941
    :try_start_4d
    sput-boolean v1, Ldev/flexy/controlcenter/TileMenu;->deferring:Z

    .line 942
    sget-object v2, Ldev/flexy/controlcenter/TileMenu;->frame:Landroid/graphics/RenderNode;

    invoke-virtual {v2}, Landroid/graphics/RenderNode;->endRecording()V
    :try_end_54
    .catchall {:try_start_4d .. :try_end_54} :catchall_68

    .line 943
    nop

    .line 944
    nop

    .line 945
    :try_start_56
    sget-object v1, Ldev/flexy/controlcenter/TileMenu;->frame:Landroid/graphics/RenderNode;

    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V
    :try_end_5b
    .catchall {:try_start_56 .. :try_end_5b} :catchall_5c

    .line 954
    goto :goto_7b

    .line 946
    :catchall_5c
    move-exception v2

    move v1, v0

    goto :goto_69

    .line 941
    :catchall_5f
    move-exception v2

    :try_start_60
    sput-boolean v1, Ldev/flexy/controlcenter/TileMenu;->deferring:Z

    .line 942
    sget-object v3, Ldev/flexy/controlcenter/TileMenu;->frame:Landroid/graphics/RenderNode;

    invoke-virtual {v3}, Landroid/graphics/RenderNode;->endRecording()V

    .line 943
    throw v2
    :try_end_68
    .catchall {:try_start_60 .. :try_end_68} :catchall_68

    .line 946
    :catchall_68
    move-exception v2

    .line 947
    :goto_69
    sput-boolean v0, Ldev/flexy/controlcenter/TileMenu;->lensBroken:Z

    .line 948
    const-string v3, "tile menu: inner glass"

    invoke-static {v3, v2}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 949
    if-nez v1, :cond_7b

    .line 950
    sget-object v0, Ldev/flexy/controlcenter/TileMenu;->PENDING:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 951
    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/CCView;->drawSafely(Landroid/graphics/Canvas;)V

    .line 952
    return-void

    .line 955
    :cond_7b
    :goto_7b
    new-instance v1, Ljava/util/ArrayList;

    sget-object v2, Ldev/flexy/controlcenter/TileMenu;->PENDING:Ljava/util/ArrayList;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 956
    sget-object v2, Ldev/flexy/controlcenter/TileMenu;->PENDING:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 957
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_8b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_a4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/flexy/controlcenter/TileMenu;

    .line 959
    :try_start_97
    iget v3, v2, Ldev/flexy/controlcenter/TileMenu;->drawA:F

    invoke-direct {v2, p1, p0, v3, v0}, Ldev/flexy/controlcenter/TileMenu;->drawMenu(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FZ)V
    :try_end_9c
    .catchall {:try_start_97 .. :try_end_9c} :catchall_9d

    .line 962
    goto :goto_a3

    .line 960
    :catchall_9d
    move-exception v2

    .line 961
    const-string v3, "tile menu draw"

    invoke-static {v3, v2}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 963
    :goto_a3
    goto :goto_8b

    .line 964
    :cond_a4
    return-void

    .line 926
    :cond_a5
    :goto_a5
    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/CCView;->drawSafely(Landroid/graphics/Canvas;)V

    .line 927
    return-void
.end method

.method private drawInside(Landroid/graphics/Canvas;)V
    .registers 13

    .line 1069
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->view:Ldev/flexy/controlcenter/CCView;

    .line 1070
    if-nez v0, :cond_5

    .line 1071
    return-void

    .line 1073
    :cond_5
    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->floor(D)D

    move-result-wide v1

    double-to-int v1, v1

    .line 1074
    iget-object v2, p0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->floor(D)D

    move-result-wide v2

    double-to-int v2, v2

    .line 1075
    iget-object v3, p0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v3

    double-to-int v3, v3

    .line 1076
    iget-object v4, p0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->bottom:F

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v4

    double-to-int v4, v4

    .line 1077
    sget-object v5, Ldev/flexy/controlcenter/TileMenu;->frame:Landroid/graphics/RenderNode;

    .line 1078
    iget v6, p0, Ldev/flexy/controlcenter/TileMenu;->underNow:F

    const v7, 0x3b03126f    # 0.002f

    cmpl-float v6, v6, v7

    const/high16 v8, 0x3f000000    # 0.5f

    if-lez v6, :cond_94

    if-eqz v5, :cond_94

    .line 1079
    iget-object v6, p0, Ldev/flexy/controlcenter/TileMenu;->under:Landroid/graphics/RenderNode;

    if-nez v6, :cond_49

    .line 1080
    new-instance v6, Landroid/graphics/RenderNode;

    const-string v9, "cc-tile-menu-under"

    invoke-direct {v6, v9}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    iput-object v6, p0, Ldev/flexy/controlcenter/TileMenu;->under:Landroid/graphics/RenderNode;

    .line 1082
    :cond_49
    iget-object v6, p0, Ldev/flexy/controlcenter/TileMenu;->under:Landroid/graphics/RenderNode;

    invoke-virtual {v6, v1, v2, v3, v4}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    .line 1083
    iget-object v6, p0, Ldev/flexy/controlcenter/TileMenu;->under:Landroid/graphics/RenderNode;

    invoke-virtual {v6}, Landroid/graphics/RenderNode;->beginRecording()Landroid/graphics/RecordingCanvas;

    move-result-object v6

    .line 1085
    neg-int v9, v1

    int-to-float v9, v9

    neg-int v10, v2

    int-to-float v10, v10

    :try_start_58
    invoke-virtual {v6, v9, v10}, Landroid/graphics/RecordingCanvas;->translate(FF)V

    .line 1086
    invoke-virtual {v6, v5}, Landroid/graphics/RecordingCanvas;->drawRenderNode(Landroid/graphics/RenderNode;)V
    :try_end_5e
    .catchall {:try_start_58 .. :try_end_5e} :catchall_8d

    .line 1088
    iget-object v5, p0, Ldev/flexy/controlcenter/TileMenu;->under:Landroid/graphics/RenderNode;

    invoke-virtual {v5}, Landroid/graphics/RenderNode;->endRecording()V

    .line 1089
    nop

    .line 1090
    iget v5, p0, Ldev/flexy/controlcenter/TileMenu;->underBlur:F

    invoke-virtual {v0}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v6

    mul-float/2addr v5, v6

    .line 1091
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

    .line 1092
    iget-object v5, p0, Ldev/flexy/controlcenter/TileMenu;->under:Landroid/graphics/RenderNode;

    iget v6, p0, Ldev/flexy/controlcenter/TileMenu;->underNow:F

    invoke-static {v6}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v6

    invoke-virtual {v5, v6}, Landroid/graphics/RenderNode;->setAlpha(F)Z

    .line 1093
    iget-object v5, p0, Ldev/flexy/controlcenter/TileMenu;->under:Landroid/graphics/RenderNode;

    invoke-virtual {p1, v5}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    goto :goto_94

    .line 1088
    :catchall_8d
    move-exception p1

    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->under:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->endRecording()V

    .line 1089
    throw p1

    .line 1095
    :cond_94
    :goto_94
    iget v5, p0, Ldev/flexy/controlcenter/TileMenu;->menuA:F

    cmpg-float v5, v5, v7

    if-gtz v5, :cond_a4

    iget v5, p0, Ldev/flexy/controlcenter/TileMenu;->ghostA:F

    cmpg-float v5, v5, v7

    if-gtz v5, :cond_a4

    .line 1096
    const/4 p1, 0x0

    iput-boolean p1, p0, Ldev/flexy/controlcenter/TileMenu;->spinning:Z

    .line 1097
    return-void

    .line 1099
    :cond_a4
    iget v5, p0, Ldev/flexy/controlcenter/TileMenu;->blurPt:F

    invoke-virtual {v0}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v6

    mul-float/2addr v5, v6

    .line 1100
    cmpl-float v6, v5, v8

    if-lez v6, :cond_f1

    .line 1101
    iget-object v6, p0, Ldev/flexy/controlcenter/TileMenu;->node:Landroid/graphics/RenderNode;

    if-nez v6, :cond_bc

    .line 1102
    new-instance v6, Landroid/graphics/RenderNode;

    const-string v7, "cc-tile-menu"

    invoke-direct {v6, v7}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    iput-object v6, p0, Ldev/flexy/controlcenter/TileMenu;->node:Landroid/graphics/RenderNode;

    .line 1104
    :cond_bc
    iget-object v6, p0, Ldev/flexy/controlcenter/TileMenu;->node:Landroid/graphics/RenderNode;

    invoke-virtual {v6, v1, v2, v3, v4}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    .line 1105
    iget-object v3, p0, Ldev/flexy/controlcenter/TileMenu;->node:Landroid/graphics/RenderNode;

    invoke-virtual {v3}, Landroid/graphics/RenderNode;->beginRecording()Landroid/graphics/RecordingCanvas;

    move-result-object v3

    .line 1107
    neg-int v1, v1

    int-to-float v1, v1

    neg-int v2, v2

    int-to-float v2, v2

    :try_start_cb
    invoke-virtual {v3, v1, v2}, Landroid/graphics/RecordingCanvas;->translate(FF)V

    .line 1108
    iget v1, p0, Ldev/flexy/controlcenter/TileMenu;->drawA:F

    invoke-direct {p0, v3, v0, v1}, Ldev/flexy/controlcenter/TileMenu;->paint(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    :try_end_d3
    .catchall {:try_start_cb .. :try_end_d3} :catchall_ea

    .line 1110
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->node:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->endRecording()V

    .line 1111
    nop

    .line 1112
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->node:Landroid/graphics/RenderNode;

    sget-object v1, Landroid/graphics/Shader$TileMode;->DECAL:Landroid/graphics/Shader$TileMode;

    invoke-static {v5, v5, v1}, Landroid/graphics/RenderEffect;->createBlurEffect(FFLandroid/graphics/Shader$TileMode;)Landroid/graphics/RenderEffect;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/RenderNode;->setRenderEffect(Landroid/graphics/RenderEffect;)Z

    .line 1113
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->node:Landroid/graphics/RenderNode;

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    .line 1114
    goto :goto_f6

    .line 1110
    :catchall_ea
    move-exception p1

    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->node:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->endRecording()V

    .line 1111
    throw p1

    .line 1115
    :cond_f1
    iget v1, p0, Ldev/flexy/controlcenter/TileMenu;->drawA:F

    invoke-direct {p0, p1, v0, v1}, Ldev/flexy/controlcenter/TileMenu;->paint(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V

    .line 1117
    :goto_f6
    return-void
.end method

.method private drawMenu(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FZ)V
    .registers 22

    .line 967
    move-object/from16 v1, p0

    move-object/from16 v10, p1

    move-object/from16 v11, p2

    iget v0, v1, Ldev/flexy/controlcenter/TileMenu;->glassA:F

    mul-float v12, p3, v0

    .line 968
    const v0, 0x3b03126f    # 0.002f

    cmpg-float v2, v12, v0

    if-lez v2, :cond_1d0

    iget-object v2, v1, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    const/high16 v13, 0x3f800000    # 1.0f

    cmpg-float v2, v2, v13

    if-ltz v2, :cond_1d0

    iget-object v2, v1, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    cmpg-float v2, v2, v13

    if-gez v2, :cond_29

    goto/16 :goto_1d0

    .line 971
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

    .line 974
    iget-object v2, v1, Ldev/flexy/controlcenter/TileMenu;->look:Ldev/flexy/controlcenter/Glass$Look;

    if-eqz v2, :cond_49

    iget-object v2, v1, Ldev/flexy/controlcenter/TileMenu;->look:Ldev/flexy/controlcenter/Glass$Look;

    goto :goto_4b

    :cond_49
    sget-object v2, Ldev/flexy/controlcenter/CCView;->LOOK_MENU:Ldev/flexy/controlcenter/Glass$Look;

    .line 975
    :goto_4b
    nop

    .line 976
    iget-object v3, v1, Ldev/flexy/controlcenter/TileMenu;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    iget v3, v3, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    mul-float/2addr v3, v4

    invoke-static {v3}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v3

    sub-float v3, v13, v3

    .line 977
    iget-boolean v4, v1, Ldev/flexy/controlcenter/TileMenu;->closing:Z

    if-eqz v4, :cond_6e

    iget-boolean v4, v1, Ldev/flexy/controlcenter/TileMenu;->quick:Z

    if-nez v4, :cond_6e

    .line 978
    iget v4, v1, Ldev/flexy/controlcenter/TileMenu;->menuA:F

    const/high16 v5, 0x40400000    # 3.0f

    mul-float/2addr v4, v5

    invoke-static {v4}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v4

    sub-float v4, v13, v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 980
    :cond_6e
    sget-object v4, Ldev/flexy/controlcenter/ConnExpanded;->TILE_LOOK:Ldev/flexy/controlcenter/Glass$Look;

    if-eqz v4, :cond_83

    const v4, 0x3a83126f    # 0.001f

    cmpl-float v4, v3, v4

    if-lez v4, :cond_83

    .line 981
    iget-object v4, v1, Ldev/flexy/controlcenter/TileMenu;->mixed:Ldev/flexy/controlcenter/Glass$Look;

    sget-object v5, Ldev/flexy/controlcenter/ConnExpanded;->TILE_LOOK:Ldev/flexy/controlcenter/Glass$Look;

    invoke-virtual {v4, v2, v5, v3}, Ldev/flexy/controlcenter/Glass$Look;->lerp(Ldev/flexy/controlcenter/Glass$Look;Ldev/flexy/controlcenter/Glass$Look;F)Ldev/flexy/controlcenter/Glass$Look;

    move-result-object v2

    move-object v4, v2

    goto :goto_84

    .line 983
    :cond_83
    move-object v4, v2

    :goto_84
    const/4 v15, 0x1

    sput-boolean v15, Ldev/flexy/controlcenter/Capsule;->exact:Z

    .line 985
    const/4 v9, 0x0

    :try_start_88
    iget-object v5, v1, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;
    :try_end_8a
    .catchall {:try_start_88 .. :try_end_8a} :catchall_1cb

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
    .catchall {:try_start_96 .. :try_end_99} :catchall_1c9

    .line 987
    sput-boolean v15, Ldev/flexy/controlcenter/Capsule;->exact:Z

    .line 988
    nop

    .line 989
    const/4 v2, 0x0

    if-eqz p4, :cond_a6

    sget-object v3, Ldev/flexy/controlcenter/TileMenu;->frame:Landroid/graphics/RenderNode;

    if-eqz v3, :cond_a6

    iget v3, v1, Ldev/flexy/controlcenter/TileMenu;->underA:F

    goto :goto_a7

    :cond_a6
    move v3, v2

    .line 990
    :goto_a7
    iget v4, v1, Ldev/flexy/controlcenter/TileMenu;->menuA:F

    cmpg-float v4, v4, v0

    if-gtz v4, :cond_ba

    iget v4, v1, Ldev/flexy/controlcenter/TileMenu;->ghostA:F

    cmpg-float v4, v4, v0

    if-gtz v4, :cond_ba

    cmpg-float v0, v3, v0

    if-gtz v0, :cond_ba

    .line 991
    iput-boolean v15, v1, Ldev/flexy/controlcenter/TileMenu;->spinning:Z

    .line 992
    return-void

    .line 994
    :cond_ba
    sget-boolean v0, Ldev/flexy/controlcenter/TileMenu;->lensBroken:Z

    const/high16 v4, 0x3f000000    # 0.5f

    if-nez v0, :cond_12d

    invoke-static {}, Ldev/flexy/controlcenter/GlassPaint;->live()Z

    move-result v0

    if-eqz v0, :cond_12d

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v0

    if-eqz v0, :cond_12d

    .line 997
    :try_start_cc
    iget-object v0, v1, Ldev/flexy/controlcenter/TileMenu;->lens:Ldev/flexy/controlcenter/GlassPaint;

    if-nez v0, :cond_db

    .line 998
    new-instance v0, Ldev/flexy/controlcenter/GlassPaint;

    invoke-virtual/range {p2 .. p2}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v5

    invoke-direct {v0, v5}, Ldev/flexy/controlcenter/GlassPaint;-><init>(F)V

    iput-object v0, v1, Ldev/flexy/controlcenter/TileMenu;->lens:Ldev/flexy/controlcenter/GlassPaint;

    .line 1000
    :cond_db
    invoke-direct {v1, v11}, Ldev/flexy/controlcenter/TileMenu;->unit(Ldev/flexy/controlcenter/CCView;)F

    move-result v0

    .line 1001
    iget-object v5, v1, Ldev/flexy/controlcenter/TileMenu;->lens:Ldev/flexy/controlcenter/GlassPaint;

    iput v15, v5, Ldev/flexy/controlcenter/GlassPaint;->surface:I

    .line 1002
    iget-object v5, v1, Ldev/flexy/controlcenter/TileMenu;->lens:Ldev/flexy/controlcenter/GlassPaint;

    iput v2, v5, Ldev/flexy/controlcenter/GlassPaint;->blur:F

    .line 1003
    iget-object v5, v1, Ldev/flexy/controlcenter/TileMenu;->lens:Ldev/flexy/controlcenter/GlassPaint;

    iput v13, v5, Ldev/flexy/controlcenter/GlassPaint;->saturation:F

    .line 1004
    iget-object v5, v1, Ldev/flexy/controlcenter/TileMenu;->lens:Ldev/flexy/controlcenter/GlassPaint;

    iput-boolean v15, v5, Ldev/flexy/controlcenter/GlassPaint;->dispersion:Z

    .line 1005
    iget-object v5, v1, Ldev/flexy/controlcenter/TileMenu;->lens:Ldev/flexy/controlcenter/GlassPaint;

    iput v2, v5, Ldev/flexy/controlcenter/GlassPaint;->shadowAlpha:F

    .line 1006
    iget-object v5, v1, Ldev/flexy/controlcenter/TileMenu;->lens:Ldev/flexy/controlcenter/GlassPaint;

    iput v2, v5, Ldev/flexy/controlcenter/GlassPaint;->innerAlpha:F

    .line 1007
    iget-object v5, v1, Ldev/flexy/controlcenter/TileMenu;->lens:Ldev/flexy/controlcenter/GlassPaint;

    iput v2, v5, Ldev/flexy/controlcenter/GlassPaint;->pressAlpha:F

    .line 1008
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/TileMenu;->lensShare()F

    move-result v2

    .line 1009
    iget-object v5, v1, Ldev/flexy/controlcenter/TileMenu;->lens:Ldev/flexy/controlcenter/GlassPaint;

    const/high16 v6, 0x41400000    # 12.0f

    mul-float/2addr v6, v0

    mul-float/2addr v6, v2

    iput v6, v5, Ldev/flexy/controlcenter/GlassPaint;->lensHeight:F

    .line 1010
    iget-object v5, v1, Ldev/flexy/controlcenter/TileMenu;->lens:Ldev/flexy/controlcenter/GlassPaint;

    const/high16 v6, 0x41a00000    # 20.0f

    mul-float/2addr v0, v6

    mul-float/2addr v0, v2

    iput v0, v5, Ldev/flexy/controlcenter/GlassPaint;->lensAmount:F

    .line 1011
    iget-object v0, v1, Ldev/flexy/controlcenter/TileMenu;->lens:Ldev/flexy/controlcenter/GlassPaint;

    mul-float v5, v12, v4

    mul-float/2addr v5, v2

    iput v5, v0, Ldev/flexy/controlcenter/GlassPaint;->rimAlpha:F

    .line 1012
    iput v12, v1, Ldev/flexy/controlcenter/TileMenu;->drawA:F

    .line 1013
    iput v3, v1, Ldev/flexy/controlcenter/TileMenu;->underNow:F

    .line 1014
    iget-object v0, v1, Ldev/flexy/controlcenter/TileMenu;->lens:Ldev/flexy/controlcenter/GlassPaint;

    iget-object v2, v1, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget-object v3, v1, Ldev/flexy/controlcenter/TileMenu;->inside:Ldev/flexy/controlcenter/GlassPaint$Backdrop;

    invoke-virtual {v0, v10, v2, v14, v3}, Ldev/flexy/controlcenter/GlassPaint;->draw(Landroid/graphics/Canvas;Landroid/graphics/RectF;FLdev/flexy/controlcenter/GlassPaint$Backdrop;)V
    :try_end_123
    .catchall {:try_start_cc .. :try_end_123} :catchall_124

    .line 1015
    return-void

    .line 1016
    :catchall_124
    move-exception v0

    .line 1017
    const/4 v2, 0x1

    sput-boolean v2, Ldev/flexy/controlcenter/TileMenu;->lensBroken:Z

    .line 1018
    const-string v2, "tile menu: lens"

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1021
    :cond_12d
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v2

    .line 1023
    :try_start_131
    iget-object v0, v1, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    invoke-virtual {v10, v0}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    .line 1024
    iget-object v0, v1, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    const/4 v3, 0x1

    invoke-static {v10, v0, v14, v3}, Ldev/flexy/controlcenter/NcIcons;->clip(Landroid/graphics/Canvas;Landroid/graphics/RectF;FZ)V

    .line 1025
    iget v0, v1, Ldev/flexy/controlcenter/TileMenu;->blurPt:F

    invoke-virtual/range {p2 .. p2}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v3

    mul-float/2addr v0, v3

    .line 1026
    cmpl-float v3, v0, v4

    if-lez v3, :cond_1b5

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v3

    if-eqz v3, :cond_1b5

    .line 1027
    iget-object v3, v1, Ldev/flexy/controlcenter/TileMenu;->node:Landroid/graphics/RenderNode;

    if-nez v3, :cond_15a

    .line 1028
    new-instance v3, Landroid/graphics/RenderNode;

    const-string v4, "cc-tile-menu"

    invoke-direct {v3, v4}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    iput-object v3, v1, Ldev/flexy/controlcenter/TileMenu;->node:Landroid/graphics/RenderNode;

    .line 1030
    :cond_15a
    iget-object v3, v1, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->floor(D)D

    move-result-wide v3

    double-to-int v3, v3

    .line 1031
    iget-object v4, v1, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->floor(D)D

    move-result-wide v4

    double-to-int v4, v4

    .line 1032
    iget-object v5, v1, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->right:F

    float-to-double v5, v5

    invoke-static {v5, v6}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v5

    double-to-int v5, v5

    .line 1033
    iget-object v6, v1, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->bottom:F

    float-to-double v6, v6

    invoke-static {v6, v7}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v6

    double-to-int v6, v6

    .line 1034
    iget-object v7, v1, Ldev/flexy/controlcenter/TileMenu;->node:Landroid/graphics/RenderNode;

    invoke-virtual {v7, v3, v4, v5, v6}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    .line 1035
    iget-object v5, v1, Ldev/flexy/controlcenter/TileMenu;->node:Landroid/graphics/RenderNode;

    invoke-virtual {v5}, Landroid/graphics/RenderNode;->beginRecording()Landroid/graphics/RecordingCanvas;

    move-result-object v5
    :try_end_18d
    .catchall {:try_start_131 .. :try_end_18d} :catchall_1b9

    .line 1037
    neg-int v3, v3

    int-to-float v3, v3

    neg-int v4, v4

    int-to-float v4, v4

    :try_start_191
    invoke-virtual {v5, v3, v4}, Landroid/graphics/RecordingCanvas;->translate(FF)V

    .line 1038
    invoke-direct {v1, v5, v11, v12}, Ldev/flexy/controlcenter/TileMenu;->paint(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    :try_end_197
    .catchall {:try_start_191 .. :try_end_197} :catchall_1ae

    .line 1040
    :try_start_197
    iget-object v3, v1, Ldev/flexy/controlcenter/TileMenu;->node:Landroid/graphics/RenderNode;

    invoke-virtual {v3}, Landroid/graphics/RenderNode;->endRecording()V

    .line 1041
    nop

    .line 1042
    iget-object v3, v1, Ldev/flexy/controlcenter/TileMenu;->node:Landroid/graphics/RenderNode;

    sget-object v4, Landroid/graphics/Shader$TileMode;->DECAL:Landroid/graphics/Shader$TileMode;

    invoke-static {v0, v0, v4}, Landroid/graphics/RenderEffect;->createBlurEffect(FFLandroid/graphics/Shader$TileMode;)Landroid/graphics/RenderEffect;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/graphics/RenderNode;->setRenderEffect(Landroid/graphics/RenderEffect;)Z

    .line 1043
    iget-object v0, v1, Ldev/flexy/controlcenter/TileMenu;->node:Landroid/graphics/RenderNode;

    invoke-virtual {v10, v0}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    .line 1044
    goto :goto_1bf

    .line 1040
    :catchall_1ae
    move-exception v0

    iget-object v1, v1, Ldev/flexy/controlcenter/TileMenu;->node:Landroid/graphics/RenderNode;

    invoke-virtual {v1}, Landroid/graphics/RenderNode;->endRecording()V

    .line 1041
    throw v0

    .line 1045
    :cond_1b5
    invoke-direct {v1, v10, v11, v12}, Ldev/flexy/controlcenter/TileMenu;->paint(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    :try_end_1b8
    .catchall {:try_start_197 .. :try_end_1b8} :catchall_1b9

    goto :goto_1bf

    .line 1047
    :catchall_1b9
    move-exception v0

    .line 1048
    :try_start_1ba
    const-string v1, "tile menu draw"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_1bf
    .catchall {:try_start_1ba .. :try_end_1bf} :catchall_1c4

    .line 1050
    :goto_1bf
    invoke-virtual {v10, v2}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 1051
    nop

    .line 1052
    return-void

    .line 1050
    :catchall_1c4
    move-exception v0

    invoke-virtual {v10, v2}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 1051
    throw v0

    .line 987
    :catchall_1c9
    move-exception v0

    goto :goto_1cd

    :catchall_1cb
    move-exception v0

    move v15, v9

    :goto_1cd
    sput-boolean v15, Ldev/flexy/controlcenter/Capsule;->exact:Z

    .line 988
    throw v0

    .line 969
    :cond_1d0
    :goto_1d0
    return-void
.end method

.method private static eq(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 2

    .line 552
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

    .line 485
    const/4 v0, 0x0

    move v1, v0

    .line 486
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

    .line 487
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 489
    :cond_1a
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 490
    move v3, v0

    :goto_20
    const/4 v4, 0x1

    if-ge v3, v1, :cond_39

    .line 491
    iget-object v5, p0, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v5, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ldev/flexy/controlcenter/TileMenu$R;

    .line 492
    iget v6, v5, Ldev/flexy/controlcenter/TileMenu$R;->kind:I

    if-ne v6, v4, :cond_36

    iget-object v4, v5, Ldev/flexy/controlcenter/TileMenu$R;->sub:Ljava/lang/String;

    if-eqz v4, :cond_36

    .line 493
    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 490
    :cond_36
    add-int/lit8 v3, v3, 0x1

    goto :goto_20

    .line 496
    :cond_39
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    if-gt v3, v4, :cond_40

    .line 497
    return-void

    .line 499
    :cond_40
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 500
    move v5, v0

    :goto_46
    const/4 v6, 0x3

    if-ge v5, v6, :cond_73

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v6

    const/4 v7, 0x5

    if-ge v6, v7, :cond_73

    .line 501
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_54
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_70

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ldev/flexy/controlcenter/TileMenu$R;

    .line 502
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v9

    if-ge v9, v7, :cond_6f

    invoke-static {v8}, Ldev/flexy/controlcenter/TileMenu;->rank(Ldev/flexy/controlcenter/TileMenu$R;)I

    move-result v9

    if-ne v9, v5, :cond_6f

    .line 503
    invoke-interface {v3, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 505
    :cond_6f
    goto :goto_54

    .line 500
    :cond_70
    add-int/lit8 v5, v5, 0x1

    goto :goto_46

    .line 507
    :cond_73
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 508
    move v5, v0

    :goto_79
    if-ge v5, v1, :cond_91

    .line 509
    iget-object v6, p0, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ldev/flexy/controlcenter/TileMenu$R;

    .line 510
    iget v7, v6, Ldev/flexy/controlcenter/TileMenu$R;->kind:I

    if-ne v7, v4, :cond_8b

    iget-object v7, v6, Ldev/flexy/controlcenter/TileMenu$R;->sub:Ljava/lang/String;

    if-nez v7, :cond_8e

    .line 511
    :cond_8b
    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 508
    :cond_8e
    add-int/lit8 v5, v5, 0x1

    goto :goto_79

    .line 514
    :cond_91
    invoke-interface {v2, v0, v3}, Ljava/util/List;->addAll(ILjava/util/Collection;)Z

    .line 515
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    iget-object v3, p0, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-interface {v0, v1, v3}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 516
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 517
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 518
    return-void
.end method

.method private fit(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;)V
    .registers 12

    .line 607
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/TileMenu;->unit(Ldev/flexy/controlcenter/CCView;)F

    move-result v0

    .line 608
    const/4 v1, 0x0

    move v2, v1

    .line 609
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

    .line 610
    nop

    .line 611
    const/4 v2, -0x1

    move v4, v1

    :goto_1e
    iget-object v5, p0, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_59

    .line 612
    iget-object v5, p0, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ldev/flexy/controlcenter/TileMenu$R;

    .line 613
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

    .line 614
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

    .line 615
    move v2, v4

    .line 611
    :cond_56
    add-int/lit8 v4, v4, 0x1

    goto :goto_1e

    .line 618
    :cond_59
    if-gez v2, :cond_5c

    .line 619
    goto :goto_66

    .line 621
    :cond_5c
    iget-object v4, p0, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v4, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 622
    invoke-direct {p0, p1, v1}, Ldev/flexy/controlcenter/TileMenu;->measure(Ldev/flexy/controlcenter/CCView;I)V

    .line 623
    move v2, v3

    goto :goto_6

    .line 624
    :cond_66
    :goto_66
    return-void
.end method

.method static forPart(Ljava/lang/String;)Ldev/flexy/controlcenter/ConnMenu;
    .registers 4

    .line 301
    :try_start_0
    const-string v0, "wifi"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_22

    .line 302
    new-instance v0, Ldev/flexy/controlcenter/TileMenu;

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$1;->lambdaFactory$()Ldev/flexy/controlcenter/ConnMenu$Model;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Ldev/flexy/controlcenter/TileMenu;-><init>(Ljava/lang/String;Ldev/flexy/controlcenter/ConnMenu$Model;)V

    .line 303
    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$2;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/TileMenu;->onOpen(Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu;

    move-result-object v0

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$3;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/ConnMenu;->onDismiss(Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu;

    move-result-object p0

    .line 302
    return-object p0

    .line 305
    :cond_22
    const-string v0, "bluetooth"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_44

    .line 306
    new-instance v0, Ldev/flexy/controlcenter/TileMenu;

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$4;->lambdaFactory$()Ldev/flexy/controlcenter/ConnMenu$Model;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Ldev/flexy/controlcenter/TileMenu;-><init>(Ljava/lang/String;Ldev/flexy/controlcenter/ConnMenu$Model;)V

    .line 307
    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$5;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/TileMenu;->onOpen(Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu;

    move-result-object v0

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$6;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/ConnMenu;->onDismiss(Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu;

    move-result-object p0

    .line 306
    return-object p0

    .line 309
    :cond_44
    const-string v0, "share"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5e

    .line 310
    new-instance v0, Ldev/flexy/controlcenter/TileMenu;

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$13;->lambdaFactory$()Ldev/flexy/controlcenter/ConnMenu$Model;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Ldev/flexy/controlcenter/TileMenu;-><init>(Ljava/lang/String;Ldev/flexy/controlcenter/ConnMenu$Model;)V

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$14;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/TileMenu;->onOpen(Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu;

    move-result-object p0

    return-object p0

    .line 313
    :cond_5e
    const-string v0, "cellular"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_70

    .line 314
    new-instance v0, Ldev/flexy/controlcenter/TileMenu;

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$7;->lambdaFactory$()Ldev/flexy/controlcenter/ConnMenu$Model;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Ldev/flexy/controlcenter/TileMenu;-><init>(Ljava/lang/String;Ldev/flexy/controlcenter/ConnMenu$Model;)V

    return-object v0

    .line 316
    :cond_70
    const-string v0, "hotspot"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8a

    .line 317
    new-instance v0, Ldev/flexy/controlcenter/TileMenu;

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$8;->lambdaFactory$()Ldev/flexy/controlcenter/ConnMenu$Model;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Ldev/flexy/controlcenter/TileMenu;-><init>(Ljava/lang/String;Ldev/flexy/controlcenter/ConnMenu$Model;)V

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$9;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/TileMenu;->onOpen(Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu;

    move-result-object p0

    return-object p0

    .line 319
    :cond_8a
    const-string v0, "vpn"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9c

    .line 320
    new-instance v0, Ldev/flexy/controlcenter/TileMenu;

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$10;->lambdaFactory$()Ldev/flexy/controlcenter/ConnMenu$Model;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Ldev/flexy/controlcenter/TileMenu;-><init>(Ljava/lang/String;Ldev/flexy/controlcenter/ConnMenu$Model;)V

    return-object v0

    .line 322
    :cond_9c
    const-string v0, "nfc"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ae

    .line 323
    new-instance v0, Ldev/flexy/controlcenter/TileMenu;

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$11;->lambdaFactory$()Ldev/flexy/controlcenter/ConnMenu$Model;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Ldev/flexy/controlcenter/TileMenu;-><init>(Ljava/lang/String;Ldev/flexy/controlcenter/ConnMenu$Model;)V

    return-object v0

    .line 325
    :cond_ae
    const-string v0, "airplane"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c0

    .line 326
    new-instance v0, Ldev/flexy/controlcenter/TileMenu;

    invoke-static {}, Ldev/flexy/controlcenter/ConnMenus$$Lambda$12;->lambdaFactory$()Ldev/flexy/controlcenter/ConnMenu$Model;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Ldev/flexy/controlcenter/TileMenu;-><init>(Ljava/lang/String;Ldev/flexy/controlcenter/ConnMenu$Model;)V
    :try_end_bf
    .catchall {:try_start_0 .. :try_end_bf} :catchall_c1

    return-object v0

    .line 330
    :cond_c0
    goto :goto_d8

    .line 328
    :catchall_c1
    move-exception v0

    .line 329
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

    .line 331
    :goto_d8
    invoke-static {p0}, Ldev/flexy/controlcenter/ConnMenus;->forPart(Ljava/lang/String;)Ldev/flexy/controlcenter/ConnMenu;

    move-result-object p0

    return-object p0
.end method

.method private ghost(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    .registers 23

    .line 1137
    move-object/from16 v0, p0

    invoke-virtual/range {p2 .. p2}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v1

    .line 1138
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

    .line 1139
    iget-object v3, v0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    iget-object v5, v0, Ldev/flexy/controlcenter/TileMenu;->rest:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    div-float/2addr v3, v5

    .line 1140
    iget v5, v0, Ldev/flexy/controlcenter/TileMenu;->kk:F

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v6

    mul-float v12, v5, v6

    .line 1143
    iget-boolean v5, v0, Ldev/flexy/controlcenter/TileMenu;->wide:Z

    const/high16 v6, 0x40000000    # 2.0f

    if-eqz v5, :cond_55

    iget-boolean v5, v0, Ldev/flexy/controlcenter/TileMenu;->page:Z

    if-nez v5, :cond_55

    .line 1145
    iget-object v5, v0, Ldev/flexy/controlcenter/TileMenu;->rest:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    div-float/2addr v5, v6

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    mul-float/2addr v5, v2

    .line 1146
    iget-object v2, v0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    add-float/2addr v2, v5

    .line 1147
    iget-object v3, v0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    add-float/2addr v3, v5

    .line 1148
    move v10, v2

    move v11, v3

    goto :goto_6c

    .line 1149
    :cond_55
    iget-object v5, v0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->left:F

    const/high16 v7, 0x420c0000    # 35.0f

    mul-float/2addr v7, v1

    iget v8, v0, Ldev/flexy/controlcenter/TileMenu;->kk:F

    mul-float/2addr v8, v7

    mul-float/2addr v8, v2

    add-float/2addr v5, v8

    .line 1150
    iget-object v2, v0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    iget v8, v0, Ldev/flexy/controlcenter/TileMenu;->kk:F

    mul-float/2addr v7, v8

    mul-float/2addr v7, v3

    add-float/2addr v2, v7

    move v11, v2

    move v10, v5

    .line 1152
    :goto_6c
    iget-object v2, v0, Ldev/flexy/controlcenter/TileMenu;->id:Ljava/lang/String;

    invoke-static {v2}, Ldev/flexy/controlcenter/ConnectivityModule;->on(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_76

    move v2, v4

    goto :goto_77

    :cond_76
    const/4 v2, 0x0

    .line 1153
    :goto_77
    iget-object v3, v0, Ldev/flexy/controlcenter/TileMenu;->id:Ljava/lang/String;

    invoke-static {v3}, Ldev/flexy/controlcenter/ConnectivityModule;->available(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_80

    goto :goto_83

    :cond_80
    const v4, 0x3f0ccccd    # 0.55f

    :goto_83
    mul-float v3, p3, v4

    .line 1154
    const/high16 v4, 0x42200000    # 40.0f

    mul-float/2addr v1, v4

    mul-float/2addr v1, v12

    div-float v17, v1, v6

    iget-object v1, v0, Ldev/flexy/controlcenter/TileMenu;->id:Ljava/lang/String;

    invoke-static {v1}, Ldev/flexy/controlcenter/ConnectivityModule;->onColor(Ljava/lang/String;)I

    move-result v1

    const v4, 0x28ffffff

    invoke-static {v4, v1, v2}, Ldev/flexy/controlcenter/Style;->mix(IIF)I

    move-result v1

    invoke-static {v1, v3}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v18

    move-object/from16 v13, p2

    move-object/from16 v14, p1

    move v15, v10

    move/from16 v16, v11

    invoke-virtual/range {v13 .. v18}, Ldev/flexy/controlcenter/CCView;->fillCircle(Landroid/graphics/Canvas;FFFI)V

    .line 1155
    iget-object v9, v0, Ldev/flexy/controlcenter/TileMenu;->id:Ljava/lang/String;

    move-object/from16 v7, p1

    move-object/from16 v8, p2

    move v13, v2

    move v14, v3

    invoke-static/range {v7 .. v14}, Ldev/flexy/controlcenter/ConnPageModule;->drawGlyph(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Ljava/lang/String;FFFFF)V

    .line 1156
    return-void
.end method

.method static handBack(Ldev/flexy/controlcenter/ConnMenu;)Z
    .registers 2

    .line 336
    instance-of v0, p0, Ldev/flexy/controlcenter/TileMenu;

    if-eqz v0, :cond_e

    .line 337
    const v0, 0x3e8a3d71    # 0.27f

    sput v0, Ldev/flexy/controlcenter/TileMenu;->backStart:F

    .line 338
    check-cast p0, Ldev/flexy/controlcenter/TileMenu;

    iget-boolean p0, p0, Ldev/flexy/controlcenter/TileMenu;->handing:Z

    return p0

    .line 340
    :cond_e
    const/4 p0, 0x0

    sput p0, Ldev/flexy/controlcenter/TileMenu;->backStart:F

    .line 341
    const/4 p0, 0x1

    return p0
.end method

.method static home(Ldev/flexy/controlcenter/ConnMenu;Landroid/graphics/RectF;F)V
    .registers 4

    .line 282
    instance-of v0, p0, Ldev/flexy/controlcenter/TileMenu;

    if-eqz v0, :cond_15

    if-eqz p1, :cond_15

    invoke-virtual {p1}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_15

    .line 283
    check-cast p0, Ldev/flexy/controlcenter/TileMenu;

    .line 284
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->home:Landroid/graphics/RectF;

    invoke-virtual {v0, p1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 285
    iput p2, p0, Ldev/flexy/controlcenter/TileMenu;->homeK:F

    .line 287
    :cond_15
    return-void
.end method

.method private iconX()F
    .registers 3

    .line 563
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

    .line 351
    instance-of p0, p0, Ldev/flexy/controlcenter/TileMenu;

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method private lensShare()F
    .registers 4

    .line 1058
    iget-boolean v0, p0, Ldev/flexy/controlcenter/TileMenu;->closing:Z

    if-nez v0, :cond_f

    .line 1059
    iget v0, p0, Ldev/flexy/controlcenter/TileMenu;->openT:F

    const v1, 0x3df5c28f    # 0.12f

    div-float/2addr v0, v1

    invoke-static {v0}, Ldev/flexy/controlcenter/TileMenu;->smooth(F)F

    move-result v0

    return v0

    .line 1061
    :cond_f
    iget-boolean v0, p0, Ldev/flexy/controlcenter/TileMenu;->quick:Z

    const/high16 v1, 0x3f800000    # 1.0f

    if-nez v0, :cond_2a

    iget v0, p0, Ldev/flexy/controlcenter/TileMenu;->closeT:F

    const/4 v2, 0x0

    cmpg-float v0, v0, v2

    if-gez v0, :cond_1d

    goto :goto_2a

    .line 1064
    :cond_1d
    iget v0, p0, Ldev/flexy/controlcenter/TileMenu;->closeT:F

    const v2, 0x3dcccccd    # 0.1f

    sub-float/2addr v0, v2

    div-float/2addr v0, v2

    invoke-static {v0}, Ldev/flexy/controlcenter/TileMenu;->smooth(F)F

    move-result v0

    sub-float/2addr v1, v0

    return v1

    .line 1062
    :cond_2a
    :goto_2a
    return v1
.end method

.method private static lerp(FFF)F
    .registers 3

    .line 724
    sub-float/2addr p1, p0

    mul-float/2addr p1, p2

    add-float/2addr p0, p1

    return p0
.end method

.method private static lerp(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;F)V
    .registers 8

    .line 728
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

    .line 729
    return-void
.end method

.method private letGo()V
    .registers 3

    .line 1286
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/TileMenu;->finger:Z

    .line 1287
    const/4 v0, 0x0

    iput-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->hit:Ldev/flexy/controlcenter/TileMenu$R;

    .line 1288
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->pillA:Ldev/flexy/controlcenter/TileMenu$Sp;

    const/4 v1, 0x0

    iput v1, v0, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 1289
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->sTop:Ldev/flexy/controlcenter/TileMenu$Sp;

    iput v1, v0, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 1290
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->sBottom:Ldev/flexy/controlcenter/TileMenu$Sp;

    iput v1, v0, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 1291
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->sSide:Ldev/flexy/controlcenter/TileMenu$Sp;

    iput v1, v0, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 1292
    return-void
.end method

.method private static loading(Z)Ldev/flexy/controlcenter/TileMenu$R;
    .registers 3

    .line 543
    new-instance v0, Ldev/flexy/controlcenter/TileMenu$R;

    invoke-direct {v0}, Ldev/flexy/controlcenter/TileMenu$R;-><init>()V

    .line 544
    const/4 v1, 0x3

    iput v1, v0, Ldev/flexy/controlcenter/TileMenu$R;->kind:I

    .line 545
    sget-object v1, Ldev/flexy/controlcenter/ConnText;->LOADING:Ljava/lang/String;

    iput-object v1, v0, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    .line 546
    const/4 v1, 0x1

    iput-boolean v1, v0, Ldev/flexy/controlcenter/TileMenu$R;->spinner:Z

    .line 547
    iput-boolean p0, v0, Ldev/flexy/controlcenter/TileMenu$R;->net:Z

    .line 548
    return-object v0
.end method

.method private measure(Ldev/flexy/controlcenter/CCView;I)V
    .registers 13

    .line 580
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/TileMenu;->unit(Ldev/flexy/controlcenter/CCView;)F

    move-result p2

    .line 581
    iget v0, p0, Ldev/flexy/controlcenter/TileMenu;->minW:F

    .line 582
    iget v1, p0, Ldev/flexy/controlcenter/TileMenu;->padTop:F

    .line 583
    nop

    .line 584
    const/4 v2, 0x0

    :goto_a
    iget-object v3, p0, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_99

    .line 585
    iget-object v3, p0, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldev/flexy/controlcenter/TileMenu$R;

    .line 586
    iget v4, v3, Ldev/flexy/controlcenter/TileMenu$R;->kind:I

    const/4 v5, 0x2

    if-eq v4, v5, :cond_7d

    .line 587
    const v4, 0x41633333    # 14.2f

    invoke-direct {p0, v4}, Ldev/flexy/controlcenter/TileMenu;->size(F)F

    move-result v4

    const/16 v6, 0x190

    const/4 v7, -0x1

    invoke-virtual {p1, v4, v6, v7}, Ldev/flexy/controlcenter/CCView;->text(FII)Landroid/text/TextPaint;

    move-result-object v4

    iget-object v8, v3, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    if-eqz v8, :cond_34

    iget-object v8, v3, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    goto :goto_36

    :cond_34
    const-string v8, ""

    :goto_36
    invoke-virtual {v4, v8}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v4

    div-float/2addr v4, p2

    .line 588
    iget-object v8, v3, Ldev/flexy/controlcenter/TileMenu$R;->sub:Ljava/lang/String;

    if-eqz v8, :cond_56

    .line 589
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

    .line 591
    :cond_56
    iget-object v8, v3, Ldev/flexy/controlcenter/TileMenu$R;->trail:Ljava/lang/String;

    if-eqz v8, :cond_71

    .line 592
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

    .line 594
    :cond_71
    invoke-direct {p0, v3}, Ldev/flexy/controlcenter/TileMenu;->textX(Ldev/flexy/controlcenter/TileMenu$R;)F

    move-result v6

    add-float/2addr v6, v4

    const/high16 v4, 0x42380000    # 46.0f

    add-float/2addr v6, v4

    invoke-static {v0, v6}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 596
    :cond_7d
    iput v1, v3, Ldev/flexy/controlcenter/TileMenu$R;->top:F

    .line 597
    iget v4, v3, Ldev/flexy/controlcenter/TileMenu$R;->kind:I

    if-ne v4, v5, :cond_86

    const/high16 v4, 0x41800000    # 16.0f

    goto :goto_8f

    :cond_86
    iget-object v4, v3, Ldev/flexy/controlcenter/TileMenu$R;->sub:Ljava/lang/String;

    if-eqz v4, :cond_8d

    const/high16 v4, 0x424c0000    # 51.0f

    goto :goto_8f

    :cond_8d
    iget v4, p0, Ldev/flexy/controlcenter/TileMenu;->rowH:F

    :goto_8f
    iput v4, v3, Ldev/flexy/controlcenter/TileMenu$R;->h:F

    .line 598
    iget v3, v3, Ldev/flexy/controlcenter/TileMenu$R;->h:F

    add-float/2addr v1, v3

    .line 599
    nop

    .line 584
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_a

    .line 601
    :cond_99
    const/high16 p1, 0x43820000    # 260.0f

    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    iput p1, p0, Ldev/flexy/controlcenter/TileMenu;->wPt:F

    .line 602
    iget p1, p0, Ldev/flexy/controlcenter/TileMenu;->padBottom:F

    add-float/2addr v1, p1

    iput v1, p0, Ldev/flexy/controlcenter/TileMenu;->hPt:F

    .line 603
    return-void
.end method

.method private paint(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    .registers 8

    .line 1120
    iget v0, p0, Ldev/flexy/controlcenter/TileMenu;->ghostA:F

    const v1, 0x3b03126f    # 0.002f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_f

    .line 1121
    iget v0, p0, Ldev/flexy/controlcenter/TileMenu;->ghostA:F

    mul-float/2addr v0, p3

    invoke-direct {p0, p1, p2, v0}, Ldev/flexy/controlcenter/TileMenu;->ghost(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V

    .line 1123
    :cond_f
    iget v0, p0, Ldev/flexy/controlcenter/TileMenu;->menuA:F

    mul-float/2addr p3, v0

    .line 1124
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/TileMenu;->spinning:Z

    .line 1125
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

    .line 1126
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v0

    .line 1127
    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    iget-object v2, p0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 1128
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

    .line 1129
    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    neg-float v1, v1

    iget-object v2, p0, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    neg-float v2, v2

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 1130
    invoke-direct {p0, p1, p2, p3}, Ldev/flexy/controlcenter/TileMenu;->rows(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V

    .line 1131
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 1133
    :cond_6e
    return-void
.end method

.method private place(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;)V
    .registers 9

    .line 693
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/TileMenu;->unit(Ldev/flexy/controlcenter/CCView;)F

    move-result v0

    .line 694
    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->tmp:Landroid/graphics/RectF;

    invoke-virtual {p1, v1}, Ldev/flexy/controlcenter/CCView;->contentArea(Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object v1

    .line 695
    invoke-direct {p0, p1, v1}, Ldev/flexy/controlcenter/TileMenu;->fit(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;)V

    .line 696
    iget p1, p0, Ldev/flexy/controlcenter/TileMenu;->wPt:F

    mul-float/2addr p1, v0

    .line 697
    iget v2, p0, Ldev/flexy/controlcenter/TileMenu;->hPt:F

    mul-float/2addr v2, v0

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 698
    iget-object v3, p0, Ldev/flexy/controlcenter/TileMenu;->rest:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    const/high16 v4, 0x40400000    # 3.0f

    mul-float/2addr v4, v0

    add-float/2addr v3, v4

    .line 699
    iget-object v4, p0, Ldev/flexy/controlcenter/TileMenu;->rest:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    const/high16 v5, 0x40200000    # 2.5f

    mul-float/2addr v0, v5

    sub-float/2addr v4, v0

    .line 700
    sub-float/2addr v3, p1

    .line 701
    iget v0, v1, Landroid/graphics/RectF;->left:F

    cmpg-float v0, v3, v0

    if-gez v0, :cond_34

    .line 702
    iget v3, v1, Landroid/graphics/RectF;->left:F

    .line 704
    :cond_34
    add-float v0, v3, p1

    iget v5, v1, Landroid/graphics/RectF;->right:F

    cmpl-float v0, v0, v5

    if-lez v0, :cond_45

    .line 705
    iget v0, v1, Landroid/graphics/RectF;->left:F

    iget v3, v1, Landroid/graphics/RectF;->right:F

    sub-float/2addr v3, p1

    invoke-static {v0, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 707
    :cond_45
    add-float v0, v4, v2

    iget v5, v1, Landroid/graphics/RectF;->bottom:F

    cmpl-float v0, v0, v5

    if-lez v0, :cond_51

    .line 708
    iget v0, v1, Landroid/graphics/RectF;->bottom:F

    sub-float v4, v0, v2

    .line 710
    :cond_51
    iget v0, v1, Landroid/graphics/RectF;->top:F

    cmpg-float v0, v4, v0

    if-gez v0, :cond_59

    .line 711
    iget v4, v1, Landroid/graphics/RectF;->top:F

    .line 713
    :cond_59
    add-float/2addr p1, v3

    add-float/2addr v2, v4

    invoke-virtual {p2, v3, v4, p1, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 714
    return-void
.end method

.method private static rank(Ldev/flexy/controlcenter/TileMenu$R;)I
    .registers 6

    .line 521
    iget-boolean v0, p0, Ldev/flexy/controlcenter/TileMenu$R;->check:Z

    if-nez v0, :cond_6f

    iget-boolean v0, p0, Ldev/flexy/controlcenter/TileMenu$R;->busy:Z

    if-eqz v0, :cond_9

    goto :goto_6f

    .line 524
    :cond_9
    nop

    .line 526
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

    .line 527
    if-eqz v2, :cond_2c

    iget-object v3, v2, Ldev/flexy/controlcenter/ConnBluetooth$Dev;->name:Ljava/lang/String;

    iget-object v4, p0, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    invoke-static {v3, v4}, Ldev/flexy/controlcenter/TileMenu;->eq(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2c

    .line 528
    iget-object v0, v2, Ldev/flexy/controlcenter/ConnBluetooth$Dev;->glyph:Ljava/lang/String;
    :try_end_2b
    .catchall {:try_start_b .. :try_end_2b} :catchall_2e

    .line 529
    goto :goto_2d

    .line 531
    :cond_2c
    goto :goto_11

    .line 534
    :cond_2d
    :goto_2d
    goto :goto_30

    .line 532
    :catchall_2e
    move-exception p0

    .line 533
    nop

    .line 535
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

    .line 536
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

    .line 539
    :cond_6b
    const/4 p0, 0x1

    return p0

    .line 537
    :cond_6d
    :goto_6d
    const/4 p0, 0x2

    return p0

    .line 522
    :cond_6f
    :goto_6f
    const/4 p0, 0x0

    return p0
.end method

.method private rebuild()V
    .registers 17

    .line 363
    move-object/from16 v1, p0

    sget v0, Ldev/flexy/controlcenter/ConnState;->version:I

    iput v0, v1, Ldev/flexy/controlcenter/TileMenu;->built:I

    .line 364
    iget-object v0, v1, Ldev/flexy/controlcenter/TileMenu;->rows:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 366
    :try_start_b
    iget-object v0, v1, Ldev/flexy/controlcenter/TileMenu;->model:Ldev/flexy/controlcenter/ConnMenu$Model;

    invoke-interface {v0, v1}, Ldev/flexy/controlcenter/ConnMenu$Model;->build(Ldev/flexy/controlcenter/ConnMenu;)V
    :try_end_10
    .catchall {:try_start_b .. :try_end_10} :catchall_11

    .line 369
    goto :goto_17

    .line 367
    :catchall_11
    move-exception v0

    .line 368
    const-string v2, "tile menu rows"

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 370
    :goto_17
    iget-object v0, v1, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 371
    const-string v0, "share"

    iget-object v2, v1, Ldev/flexy/controlcenter/TileMenu;->id:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 372
    const-string v0, "wifi"

    iget-object v3, v1, Ldev/flexy/controlcenter/TileMenu;->id:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    .line 373
    nop

    .line 374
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

    .line 375
    :goto_40
    nop

    .line 376
    nop

    .line 377
    move v9, v5

    move v10, v9

    move v11, v10

    const/4 v0, 0x0

    :goto_46
    iget-object v12, v1, Ldev/flexy/controlcenter/TileMenu;->rows:Ljava/util/List;

    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v12

    if-ge v9, v12, :cond_20c

    .line 378
    iget-object v12, v1, Ldev/flexy/controlcenter/TileMenu;->rows:Ljava/util/List;

    invoke-interface {v12, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ldev/flexy/controlcenter/ConnMenu$Row;

    .line 379
    iget v13, v12, Ldev/flexy/controlcenter/ConnMenu$Row;->kind:I

    if-nez v13, :cond_95

    .line 380
    if-eqz v7, :cond_208

    iget-object v13, v12, Ldev/flexy/controlcenter/ConnMenu$Row;->switchOn:Ldev/flexy/controlcenter/Fn$Bool;

    if-nez v13, :cond_62

    .line 381
    goto/16 :goto_208

    .line 384
    :cond_62
    new-instance v13, Ldev/flexy/controlcenter/TileMenu$R;

    invoke-direct {v13}, Ldev/flexy/controlcenter/TileMenu$R;-><init>()V

    .line 385
    iput v6, v13, Ldev/flexy/controlcenter/TileMenu$R;->kind:I

    .line 386
    iget-object v0, v12, Ldev/flexy/controlcenter/ConnMenu$Row;->title:Ljava/lang/String;

    iput-object v0, v13, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    .line 387
    iget-object v0, v12, Ldev/flexy/controlcenter/ConnMenu$Row;->action:Ljava/lang/Runnable;

    iput-object v0, v13, Ldev/flexy/controlcenter/TileMenu$R;->action:Ljava/lang/Runnable;

    .line 388
    iput-boolean v6, v13, Ldev/flexy/controlcenter/TileMenu$R;->stays:Z

    .line 389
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

    .line 391
    :try_start_80
    iget-object v0, v12, Ldev/flexy/controlcenter/ConnMenu$Row;->switchOn:Ldev/flexy/controlcenter/Fn$Bool;

    invoke-interface {v0}, Ldev/flexy/controlcenter/Fn$Bool;->get()Z

    move-result v0

    iput-boolean v0, v13, Ldev/flexy/controlcenter/TileMenu$R;->check:Z
    :try_end_88
    .catchall {:try_start_80 .. :try_end_88} :catchall_89

    .line 394
    goto :goto_8c

    .line 392
    :catchall_89
    move-exception v0

    .line 393
    iput-boolean v5, v13, Ldev/flexy/controlcenter/TileMenu$R;->check:Z

    .line 395
    :goto_8c
    iget-object v0, v1, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v0, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 396
    nop

    .line 397
    move-object v0, v13

    goto/16 :goto_208

    .line 399
    :cond_95
    const/4 v13, 0x3

    const/4 v14, 0x2

    if-eqz v0, :cond_cf

    .line 400
    nop

    .line 401
    nop

    .line 402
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

    .line 403
    invoke-virtual {v8, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_be

    .line 405
    iget-object v8, v12, Ldev/flexy/controlcenter/ConnMenu$Row;->title:Ljava/lang/String;

    iput-object v8, v0, Ldev/flexy/controlcenter/TileMenu$R;->sub:Ljava/lang/String;

    .line 406
    const/4 v0, 0x0

    goto/16 :goto_208

    .line 408
    :cond_be
    iget v0, v12, Ldev/flexy/controlcenter/ConnMenu$Row;->kind:I

    if-ne v0, v6, :cond_ce

    .line 410
    new-instance v0, Ldev/flexy/controlcenter/TileMenu$R;

    invoke-direct {v0}, Ldev/flexy/controlcenter/TileMenu$R;-><init>()V

    .line 411
    iput v14, v0, Ldev/flexy/controlcenter/TileMenu$R;->kind:I

    .line 412
    iget-object v8, v1, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v8, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 415
    :cond_ce
    const/4 v0, 0x0

    :cond_cf
    iget v8, v12, Ldev/flexy/controlcenter/ConnMenu$Row;->kind:I

    if-ne v8, v14, :cond_f8

    .line 416
    if-eqz v2, :cond_d7

    .line 417
    goto/16 :goto_20c

    .line 419
    :cond_d7
    if-eqz v3, :cond_e8

    sget-boolean v8, Ldev/flexy/controlcenter/ConnWifi;->waiting:Z

    if-eqz v8, :cond_e8

    if-lez v10, :cond_e8

    .line 420
    iget-object v8, v1, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-static {v6}, Ldev/flexy/controlcenter/TileMenu;->loading(Z)Ldev/flexy/controlcenter/TileMenu$R;

    move-result-object v11

    invoke-interface {v8, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 422
    :cond_e8
    new-instance v8, Ldev/flexy/controlcenter/TileMenu$R;

    invoke-direct {v8}, Ldev/flexy/controlcenter/TileMenu$R;-><init>()V

    .line 423
    iput v14, v8, Ldev/flexy/controlcenter/TileMenu$R;->kind:I

    .line 424
    iget-object v11, v1, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v11, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 425
    nop

    .line 426
    move v11, v6

    goto/16 :goto_208

    .line 428
    :cond_f8
    new-instance v8, Ldev/flexy/controlcenter/TileMenu$R;

    invoke-direct {v8}, Ldev/flexy/controlcenter/TileMenu$R;-><init>()V

    .line 429
    iget v14, v12, Ldev/flexy/controlcenter/ConnMenu$Row;->kind:I

    iput v14, v8, Ldev/flexy/controlcenter/TileMenu$R;->kind:I

    .line 430
    iget-object v14, v12, Ldev/flexy/controlcenter/ConnMenu$Row;->title:Ljava/lang/String;

    iput-object v14, v8, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    .line 431
    iget-object v14, v12, Ldev/flexy/controlcenter/ConnMenu$Row;->action:Ljava/lang/Runnable;

    iput-object v14, v8, Ldev/flexy/controlcenter/TileMenu$R;->action:Ljava/lang/Runnable;

    .line 432
    iget-boolean v14, v12, Ldev/flexy/controlcenter/ConnMenu$Row;->stays:Z

    iput-boolean v14, v8, Ldev/flexy/controlcenter/TileMenu$R;->stays:Z

    .line 433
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

    .line 434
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

    .line 435
    iget-object v14, v12, Ldev/flexy/controlcenter/ConnMenu$Row;->trailText:Ljava/lang/String;

    iput-object v14, v8, Ldev/flexy/controlcenter/TileMenu$R;->trail:Ljava/lang/String;

    .line 436
    iget v14, v12, Ldev/flexy/controlcenter/ConnMenu$Row;->kind:I

    if-ne v14, v6, :cond_15b

    iget v14, v12, Ldev/flexy/controlcenter/ConnMenu$Row;->wifiLevel:I

    if-ltz v14, :cond_15b

    .line 437
    iput-boolean v6, v8, Ldev/flexy/controlcenter/TileMenu$R;->net:Z

    .line 438
    iget v14, v12, Ldev/flexy/controlcenter/ConnMenu$Row;->wifiLevel:I

    iput v14, v8, Ldev/flexy/controlcenter/TileMenu$R;->level:I

    .line 439
    iget-boolean v14, v12, Ldev/flexy/controlcenter/ConnMenu$Row;->lock:Z

    iput-boolean v14, v8, Ldev/flexy/controlcenter/TileMenu$R;->lock:Z

    .line 440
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

    .line 441
    add-int/lit8 v10, v10, 0x1

    goto :goto_167

    .line 442
    :cond_15b
    iget v14, v12, Ldev/flexy/controlcenter/ConnMenu$Row;->kind:I

    if-ne v14, v6, :cond_167

    iget-object v14, v12, Ldev/flexy/controlcenter/ConnMenu$Row;->subtitle:Ljava/lang/String;

    if-eqz v14, :cond_167

    .line 443
    iget-object v14, v12, Ldev/flexy/controlcenter/ConnMenu$Row;->subtitle:Ljava/lang/String;

    iput-object v14, v8, Ldev/flexy/controlcenter/TileMenu$R;->sub:Ljava/lang/String;

    .line 445
    :cond_167
    :goto_167
    iget v14, v12, Ldev/flexy/controlcenter/ConnMenu$Row;->kind:I

    if-ne v14, v13, :cond_18c

    .line 446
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

    .line 447
    :goto_186
    if-eqz v12, :cond_18c

    .line 448
    invoke-static {v3}, Ldev/flexy/controlcenter/TileMenu;->loading(Z)Ldev/flexy/controlcenter/TileMenu$R;

    move-result-object v8

    .line 451
    :cond_18c
    if-eqz v2, :cond_1d0

    iget-object v12, v8, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    if-eqz v12, :cond_1d0

    .line 452
    iget-object v12, v8, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    sget-object v13, Ldev/flexy/controlcenter/ConnText;->QS_NOBODY:Ljava/lang/String;

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_1a7

    .line 453
    const-string v12, "\u041f\u0440\u0438\u0435\u043c \u0432\u044b\u043a\u043b."

    const-string v13, "Receiving Off"

    invoke-static {v12, v13}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    iput-object v12, v8, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    goto :goto_1d0

    .line 454
    :cond_1a7
    iget-object v12, v8, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    sget-object v13, Ldev/flexy/controlcenter/ConnText;->QS_CONTACTS:Ljava/lang/String;

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_1bc

    .line 455
    const-string v12, "\u0422\u043e\u043b\u044c\u043a\u043e \u0434\u043b\u044f \u043a\u043e\u043d\u0442\u0430\u043a\u0442\u043e\u0432"

    const-string v13, "Contacts Only"

    invoke-static {v12, v13}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    iput-object v12, v8, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    goto :goto_1d0

    .line 456
    :cond_1bc
    iget-object v12, v8, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    sget-object v13, Ldev/flexy/controlcenter/ConnText;->QS_EVERYONE:Ljava/lang/String;

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_1d0

    .line 457
    const-string v12, "\u0414\u043b\u044f \u0432\u0441\u0435\u0445 \u043d\u0430 10 \u043c\u0438\u043d\u0443\u0442"

    const-string v13, "Everyone for 10 Minutes"

    invoke-static {v12, v13}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    iput-object v12, v8, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    .line 460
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

    .line 461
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

    .line 463
    :cond_203
    iget-object v12, v1, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v12, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 377
    :cond_208
    :goto_208
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_46

    .line 465
    :cond_20c
    :goto_20c
    iget-object v0, v1, Ldev/flexy/controlcenter/TileMenu;->id:Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_217

    .line 466
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/TileMenu;->fewDevices()V

    .line 468
    :cond_217
    iput-boolean v5, v1, Ldev/flexy/controlcenter/TileMenu;->anyCheck:Z

    .line 469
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

    .line 470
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

    .line 471
    goto :goto_21f

    .line 472
    :cond_23d
    iget-object v0, v1, Ldev/flexy/controlcenter/TileMenu;->hit:Ldev/flexy/controlcenter/TileMenu$R;

    if-eqz v0, :cond_269

    .line 473
    nop

    .line 474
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

    .line 475
    iget-boolean v3, v2, Ldev/flexy/controlcenter/TileMenu$R;->enabled:Z

    if-eqz v3, :cond_266

    iget-object v3, v2, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    iget-object v4, v1, Ldev/flexy/controlcenter/TileMenu;->hit:Ldev/flexy/controlcenter/TileMenu$R;

    iget-object v4, v4, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    invoke-static {v3, v4}, Ldev/flexy/controlcenter/TileMenu;->eq(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_266

    .line 476
    move-object v8, v2

    .line 478
    :cond_266
    goto :goto_249

    .line 479
    :cond_267
    iput-object v8, v1, Ldev/flexy/controlcenter/TileMenu;->hit:Ldev/flexy/controlcenter/TileMenu$R;

    .line 481
    :cond_269
    return-void
.end method

.method private rows(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    .registers 32

    .line 1159
    move-object/from16 v6, p0

    move-object/from16 v15, p2

    move/from16 v14, p3

    invoke-direct {v6, v15}, Ldev/flexy/controlcenter/TileMenu;->unit(Ldev/flexy/controlcenter/CCView;)F

    move-result v17

    .line 1160
    iget-object v0, v6, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget v13, v0, Landroid/graphics/RectF;->left:F

    .line 1161
    iget-object v0, v6, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget v12, v0, Landroid/graphics/RectF;->top:F

    .line 1162
    iget-object v0, v6, Ldev/flexy/controlcenter/TileMenu;->pillA:Ldev/flexy/controlcenter/TileMenu$Sp;

    iget v0, v0, Ldev/flexy/controlcenter/TileMenu$Sp;->v:F

    mul-float/2addr v0, v14

    .line 1163
    const v1, 0x3b03126f    # 0.002f

    cmpl-float v1, v0, v1

    const/high16 v18, 0x40000000    # 2.0f

    if-lez v1, :cond_54

    .line 1164
    iget-object v1, v6, Ldev/flexy/controlcenter/TileMenu;->pillH:Ldev/flexy/controlcenter/TileMenu$Sp;

    iget v1, v1, Ldev/flexy/controlcenter/TileMenu$Sp;->v:F

    mul-float v1, v1, v17

    .line 1165
    iget-object v2, v6, Ldev/flexy/controlcenter/TileMenu;->pillY:Ldev/flexy/controlcenter/TileMenu$Sp;

    iget v2, v2, Ldev/flexy/controlcenter/TileMenu$Sp;->v:F

    mul-float v2, v2, v17

    add-float/2addr v2, v12

    .line 1166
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

    .line 1167
    iget-object v2, v6, Ldev/flexy/controlcenter/TileMenu;->pill:Landroid/graphics/RectF;

    const v1, 0x24ffffff

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v4

    const/4 v5, 0x0

    move-object/from16 v0, p2

    move-object/from16 v1, p1

    move v3, v7

    invoke-virtual/range {v0 .. v5}, Ldev/flexy/controlcenter/CCView;->fillRoundRect(Landroid/graphics/Canvas;Landroid/graphics/RectF;FIZ)V

    .line 1169
    :cond_54
    const/4 v11, -0x1

    invoke-static {v11, v14}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v19

    .line 1170
    const/4 v0, 0x0

    move v10, v0

    :goto_5b
    iget-object v0, v6, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v10, v0, :cond_291

    .line 1171
    iget-object v0, v6, Ldev/flexy/controlcenter/TileMenu;->list:Ljava/util/List;

    invoke-interface {v0, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Ldev/flexy/controlcenter/TileMenu$R;

    .line 1172
    iget v0, v9, Ldev/flexy/controlcenter/TileMenu$R;->top:F

    mul-float v0, v0, v17

    add-float v20, v12, v0

    .line 1173
    iget-object v0, v6, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    cmpl-float v0, v20, v0

    if-lez v0, :cond_7c

    .line 1174
    goto/16 :goto_291

    .line 1176
    :cond_7c
    iget v0, v9, Ldev/flexy/controlcenter/TileMenu$R;->kind:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_ba

    .line 1177
    iget v0, v9, Ldev/flexy/controlcenter/TileMenu$R;->h:F

    mul-float v0, v0, v17

    div-float v0, v0, v18

    add-float v20, v20, v0

    .line 1178
    const/high16 v0, 0x3f000000    # 0.5f

    div-float v1, v17, v18

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 1179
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

    .line 1180
    move/from16 v23, v10

    move/from16 v24, v12

    move/from16 v25, v13

    move v4, v14

    goto/16 :goto_285

    .line 1182
    :cond_ba
    iget v0, v9, Ldev/flexy/controlcenter/TileMenu$R;->kind:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_cc

    iget v0, v9, Ldev/flexy/controlcenter/TileMenu$R;->kind:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_c9

    iget-boolean v0, v9, Ldev/flexy/controlcenter/TileMenu$R;->enabled:Z

    if-nez v0, :cond_c9

    goto :goto_cc

    :cond_c9
    move/from16 v21, v19

    goto :goto_d5

    :cond_cc
    :goto_cc
    const v0, 0x73ffffff

    invoke-static {v0, v14}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v0

    move/from16 v21, v0

    .line 1183
    :goto_d5
    iget-object v0, v9, Ldev/flexy/controlcenter/TileMenu$R;->sub:Ljava/lang/String;

    const/high16 v22, 0x41b00000    # 22.0f

    if-eqz v0, :cond_de

    move/from16 v0, v22

    goto :goto_e0

    :cond_de
    iget v0, v6, Ldev/flexy/controlcenter/TileMenu;->baseY:F

    :goto_e0
    mul-float v0, v0, v17

    add-float v0, v20, v0

    const/high16 v1, 0x40900000    # 4.5f

    mul-float v7, v17, v1

    sub-float v8, v0, v7

    .line 1184
    iget-boolean v0, v9, Ldev/flexy/controlcenter/TileMenu$R;->busy:Z

    if-eqz v0, :cond_104

    .line 1185
    iget v0, v6, Ldev/flexy/controlcenter/TileMenu;->checkX:F

    mul-float v0, v0, v17

    add-float v2, v13, v0

    const v0, 0x3f4ccccd    # 0.8f

    mul-float v4, v17, v0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v8

    move/from16 v5, p3

    invoke-direct/range {v0 .. v5}, Ldev/flexy/controlcenter/TileMenu;->spinner(Landroid/graphics/Canvas;FFFF)V

    goto :goto_11a

    .line 1186
    :cond_104
    iget-boolean v0, v9, Ldev/flexy/controlcenter/TileMenu$R;->check:Z

    if-eqz v0, :cond_11a

    .line 1187
    iget v0, v6, Ldev/flexy/controlcenter/TileMenu;->checkX:F

    mul-float v0, v0, v17

    add-float v2, v13, v0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v8

    move/from16 v4, v17

    move/from16 v5, v19

    invoke-direct/range {v0 .. v5}, Ldev/flexy/controlcenter/TileMenu;->check(Landroid/graphics/Canvas;FFFI)V

    .line 1189
    :cond_11a
    :goto_11a
    iget-boolean v0, v9, Ldev/flexy/controlcenter/TileMenu$R;->net:Z

    if-eqz v0, :cond_182

    .line 1190
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/TileMenu;->iconX()F

    move-result v0

    mul-float v0, v0, v17

    add-float v16, v13, v0

    .line 1191
    iget-boolean v0, v9, Ldev/flexy/controlcenter/TileMenu$R;->spinner:Z

    if-eqz v0, :cond_141

    .line 1192
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, v16

    move v3, v8

    move/from16 v4, v17

    move/from16 v5, p3

    invoke-direct/range {v0 .. v5}, Ldev/flexy/controlcenter/TileMenu;->spinner(Landroid/graphics/Canvas;FFFF)V

    move-object v5, v9

    move/from16 v23, v10

    move v4, v11

    move/from16 v24, v12

    move/from16 v25, v13

    goto :goto_17f

    .line 1194
    :cond_141
    iget v4, v9, Ldev/flexy/controlcenter/TileMenu$R;->level:I

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move/from16 v2, v16

    move v3, v8

    move/from16 v5, p3

    invoke-static/range {v0 .. v5}, Ldev/flexy/controlcenter/ConnMenu;->drawWifiLevel(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FFIF)V

    .line 1195
    iget-boolean v0, v9, Ldev/flexy/controlcenter/TileMenu$R;->lock:Z

    if-eqz v0, :cond_177

    .line 1196
    const/high16 v0, 0x40e00000    # 7.0f

    mul-float v0, v0, v17

    add-float v0, v16, v0

    add-float v1, v8, v7

    const/high16 v2, 0x41080000    # 8.5f

    mul-float v2, v2, v17

    const-string v3, "conn.lock"

    move-object/from16 v7, p2

    move-object/from16 v8, p1

    move-object v5, v9

    move-object v9, v3

    move/from16 v23, v10

    move v10, v0

    move v4, v11

    move v11, v1

    move/from16 v24, v12

    move v12, v2

    move/from16 v25, v13

    move/from16 v13, v19

    invoke-virtual/range {v7 .. v13}, Ldev/flexy/controlcenter/CCView;->glyphPx(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    goto :goto_17f

    .line 1195
    :cond_177
    move-object v5, v9

    move/from16 v23, v10

    move v4, v11

    move/from16 v24, v12

    move/from16 v25, v13

    .line 1199
    :goto_17f
    move v13, v4

    move-object v12, v5

    goto :goto_1ac

    :cond_182
    move-object v5, v9

    move/from16 v23, v10

    move v4, v11

    move/from16 v24, v12

    move/from16 v25, v13

    iget-boolean v0, v5, Ldev/flexy/controlcenter/TileMenu$R;->spinner:Z

    if-eqz v0, :cond_1aa

    .line 1200
    iget-boolean v0, v6, Ldev/flexy/controlcenter/TileMenu;->anyCheck:Z

    if-eqz v0, :cond_195

    iget v0, v6, Ldev/flexy/controlcenter/TileMenu;->checkX:F

    goto :goto_197

    :cond_195
    const/high16 v0, 0x41d80000    # 27.0f

    :goto_197
    mul-float v0, v0, v17

    add-float v2, v25, v0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v3, v8

    move v13, v4

    move/from16 v4, v17

    move-object v12, v5

    move/from16 v5, p3

    invoke-direct/range {v0 .. v5}, Ldev/flexy/controlcenter/TileMenu;->spinner(Landroid/graphics/Canvas;FFFF)V

    goto :goto_1ac

    .line 1199
    :cond_1aa
    move v13, v4

    move-object v12, v5

    .line 1202
    :goto_1ac
    iget-boolean v0, v12, Ldev/flexy/controlcenter/TileMenu$R;->spinner:Z

    if-eqz v0, :cond_1be

    iget-boolean v0, v12, Ldev/flexy/controlcenter/TileMenu$R;->net:Z

    if-nez v0, :cond_1be

    iget-boolean v0, v6, Ldev/flexy/controlcenter/TileMenu;->anyCheck:Z

    if-eqz v0, :cond_1bb

    iget v0, v6, Ldev/flexy/controlcenter/TileMenu;->xCheck:F

    goto :goto_1c2

    :cond_1bb
    const/high16 v0, 0x421e0000    # 39.5f

    goto :goto_1c2

    :cond_1be
    invoke-direct {v6, v12}, Ldev/flexy/controlcenter/TileMenu;->textX(Ldev/flexy/controlcenter/TileMenu$R;)F

    move-result v0

    :goto_1c2
    mul-float v0, v0, v17

    add-float v0, v25, v0

    .line 1203
    iget-object v1, v6, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    const/high16 v2, 0x41800000    # 16.0f

    mul-float v2, v2, v17

    sub-float/2addr v1, v2

    .line 1204
    iget-object v2, v12, Ldev/flexy/controlcenter/TileMenu$R;->trail:Ljava/lang/String;

    const v3, -0x7a000001

    if-eqz v2, :cond_226

    .line 1205
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/TileMenu;->sub()F

    move-result v2

    invoke-direct {v6, v2}, Ldev/flexy/controlcenter/TileMenu;->size(F)F

    move-result v2

    const/16 v4, 0x190

    invoke-virtual {v15, v2, v4, v13}, Ldev/flexy/controlcenter/CCView;->text(FII)Landroid/text/TextPaint;

    move-result-object v2

    iget-object v4, v12, Ldev/flexy/controlcenter/TileMenu$R;->trail:Ljava/lang/String;

    invoke-virtual {v2, v4}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v2

    .line 1206
    iget-object v9, v12, Ldev/flexy/controlcenter/TileMenu$R;->trail:Ljava/lang/String;

    sub-float v10, v1, v2

    iget-object v4, v12, Ldev/flexy/controlcenter/TileMenu$R;->sub:Ljava/lang/String;

    if-eqz v4, :cond_1f5

    move/from16 v4, v22

    goto :goto_1f7

    :cond_1f5
    iget v4, v6, Ldev/flexy/controlcenter/TileMenu;->baseY:F

    :goto_1f7
    mul-float v4, v4, v17

    add-float v11, v20, v4

    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/TileMenu;->sub()F

    move-result v4

    invoke-direct {v6, v4}, Ldev/flexy/controlcenter/TileMenu;->size(F)F

    move-result v4

    .line 1207
    invoke-static {v3, v14}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v5

    .line 1206
    const/16 v16, 0x190

    const/16 v26, 0x0

    const/16 v27, 0x0

    move-object/from16 v7, p2

    move-object/from16 v8, p1

    move-object v3, v12

    move v12, v4

    move v4, v13

    move/from16 v13, v16

    move v4, v14

    move v14, v5

    move/from16 v15, v26

    move/from16 v16, v27

    invoke-virtual/range {v7 .. v16}, Ldev/flexy/controlcenter/CCView;->drawText(Landroid/graphics/Canvas;Ljava/lang/CharSequence;FFFIIFZ)F

    .line 1208
    const/high16 v5, 0x41000000    # 8.0f

    mul-float v5, v5, v17

    add-float/2addr v2, v5

    sub-float/2addr v1, v2

    goto :goto_228

    .line 1204
    :cond_226
    move-object v3, v12

    move v4, v14

    .line 1210
    :goto_228
    const/high16 v2, 0x3f800000    # 1.0f

    sub-float/2addr v1, v0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 1211
    iget-object v2, v3, Ldev/flexy/controlcenter/TileMenu$R;->sub:Ljava/lang/String;

    const v5, 0x41633333    # 14.2f

    if-eqz v2, :cond_26a

    .line 1212
    iget-object v9, v3, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    mul-float v22, v22, v17

    add-float v11, v20, v22

    invoke-direct {v6, v5}, Ldev/flexy/controlcenter/TileMenu;->size(F)F

    move-result v12

    const/16 v13, 0x190

    const/16 v16, 0x1

    move-object/from16 v7, p2

    move-object/from16 v8, p1

    move v10, v0

    move/from16 v14, v21

    move v15, v1

    invoke-virtual/range {v7 .. v16}, Ldev/flexy/controlcenter/CCView;->drawText(Landroid/graphics/Canvas;Ljava/lang/CharSequence;FFFIIFZ)F

    .line 1213
    iget-object v9, v3, Ldev/flexy/controlcenter/TileMenu$R;->sub:Ljava/lang/String;

    const/high16 v2, 0x42200000    # 40.0f

    mul-float v2, v2, v17

    add-float v11, v20, v2

    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/TileMenu;->sub()F

    move-result v2

    invoke-direct {v6, v2}, Ldev/flexy/controlcenter/TileMenu;->size(F)F

    move-result v12

    const v2, -0x7a000001

    invoke-static {v2, v4}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v14

    invoke-virtual/range {v7 .. v16}, Ldev/flexy/controlcenter/CCView;->drawText(Landroid/graphics/Canvas;Ljava/lang/CharSequence;FFFIIFZ)F

    goto :goto_285

    .line 1215
    :cond_26a
    iget-object v9, v3, Ldev/flexy/controlcenter/TileMenu$R;->title:Ljava/lang/String;

    iget v2, v6, Ldev/flexy/controlcenter/TileMenu;->baseY:F

    mul-float v2, v2, v17

    add-float v11, v20, v2

    invoke-direct {v6, v5}, Ldev/flexy/controlcenter/TileMenu;->size(F)F

    move-result v12

    const/16 v13, 0x190

    const/16 v16, 0x1

    move-object/from16 v7, p2

    move-object/from16 v8, p1

    move v10, v0

    move/from16 v14, v21

    move v15, v1

    invoke-virtual/range {v7 .. v16}, Ldev/flexy/controlcenter/CCView;->drawText(Landroid/graphics/Canvas;Ljava/lang/CharSequence;FFFIIFZ)F

    .line 1170
    :goto_285
    add-int/lit8 v10, v23, 0x1

    move-object/from16 v15, p2

    move v14, v4

    move/from16 v12, v24

    move/from16 v13, v25

    const/4 v11, -0x1

    goto/16 :goto_5b

    .line 1218
    :cond_291
    :goto_291
    return-void
.end method

.method private size(F)F
    .registers 3

    .line 567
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

    .line 719
    invoke-static {p0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result p0

    .line 720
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

    .line 1233
    const/4 v0, 0x1

    move-object v1, p0

    iput-boolean v0, v1, Ldev/flexy/controlcenter/TileMenu;->spinning:Z

    .line 1234
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x53

    div-long/2addr v0, v2

    const-wide/16 v2, 0x8

    rem-long/2addr v0, v2

    long-to-int v0, v0

    .line 1235
    sget-object v1, Ldev/flexy/controlcenter/TileMenu;->STROKE:Landroid/graphics/Paint;

    const v2, 0x3fcccccd    # 1.6f

    mul-float v2, v2, p4

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1236
    const/4 v1, 0x0

    :goto_1a
    const/16 v2, 0x8

    if-ge v1, v2, :cond_6f

    .line 1237
    sub-int v3, v0, v1

    add-int/2addr v3, v2

    rem-int/2addr v3, v2

    .line 1238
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

    .line 1239
    const-wide v2, 0x3fe921fb54442d18L    # 0.7853981633974483

    int-to-double v4, v1

    mul-double/2addr v4, v2

    const-wide v2, 0x3ff921fb54442d18L    # 1.5707963267948966

    sub-double/2addr v4, v2

    .line 1240
    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    double-to-float v2, v2

    .line 1241
    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    double-to-float v3, v3

    .line 1242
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

    .line 1236
    add-int/lit8 v1, v1, 0x1

    goto :goto_1a

    .line 1244
    :cond_6f
    return-void
.end method

.method private static spring(F)F
    .registers 9

    .line 741
    const/4 v0, 0x0

    cmpg-float v1, p0, v0

    if-gtz v1, :cond_6

    .line 742
    return v0

    .line 744
    :cond_6
    nop

    .line 745
    const-wide/high16 v0, 0x3fdc000000000000L    # 0.4375

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    const-wide v2, 0x40310a3d80000000L    # 17.040000915527344

    mul-double/2addr v0, v2

    .line 746
    const-wide v2, 0x400ae76d00000000L    # 3.3630008697509766

    div-double/2addr v2, v0

    .line 747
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

    .line 257
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    .line 258
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 259
    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 260
    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 261
    return-object v0
.end method

.method private sub()F
    .registers 2

    .line 576
    const/high16 v0, 0x41480000    # 12.5f

    return v0
.end method

.method private textX(Ldev/flexy/controlcenter/TileMenu$R;)F
    .registers 3

    .line 556
    iget-boolean p1, p1, Ldev/flexy/controlcenter/TileMenu$R;->net:Z

    if-eqz p1, :cond_10

    .line 557
    iget-boolean p1, p0, Ldev/flexy/controlcenter/TileMenu;->anyCheck:Z

    if-eqz p1, :cond_b

    const/high16 p1, 0x41880000    # 17.0f

    goto :goto_c

    :cond_b
    const/4 p1, 0x0

    :goto_c
    const/high16 v0, 0x423d0000    # 47.25f

    add-float/2addr p1, v0

    return p1

    .line 559
    :cond_10
    iget-boolean p1, p0, Ldev/flexy/controlcenter/TileMenu;->anyCheck:Z

    if-eqz p1, :cond_17

    iget p1, p0, Ldev/flexy/controlcenter/TileMenu;->xCheck:F

    goto :goto_19

    :cond_17
    const/high16 p1, 0x41a40000    # 20.5f

    :goto_19
    return p1
.end method

.method static tileGlass(Ldev/flexy/controlcenter/ConnMenu;)F
    .registers 3

    .line 292
    instance-of v0, p0, Ldev/flexy/controlcenter/TileMenu;

    const/high16 v1, 0x3f800000    # 1.0f

    if-eqz v0, :cond_7

    .line 293
    return v1

    .line 295
    :cond_7
    invoke-virtual {p0}, Ldev/flexy/controlcenter/ConnMenu;->progress()F

    move-result p0

    invoke-static {p0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result p0

    const/high16 v0, 0x40400000    # 3.0f

    mul-float/2addr p0, v0

    invoke-static {p0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result p0

    sub-float/2addr v1, p0

    return v1
.end method

.method private track(Ldev/flexy/controlcenter/CCView;FFZ)V
    .registers 11

    .line 1295
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/TileMenu;->unit(Ldev/flexy/controlcenter/CCView;)F

    move-result v0

    .line 1296
    nop

    .line 1297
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

    .line 1298
    iget-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget p2, p2, Landroid/graphics/RectF;->top:F

    sub-float p2, p3, p2

    div-float/2addr p2, v0

    .line 1299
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

    .line 1300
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

    .line 1301
    iget-boolean p2, v3, Ldev/flexy/controlcenter/TileMenu$R;->enabled:Z

    if-eqz p2, :cond_58

    move-object v2, v3

    .line 1302
    :cond_58
    goto :goto_5a

    .line 1304
    :cond_59
    goto :goto_33

    .line 1306
    :cond_5a
    :goto_5a
    iget-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->hit:Ldev/flexy/controlcenter/TileMenu$R;

    const/4 v1, 0x0

    if-eq v2, p2, :cond_9f

    .line 1307
    if-eqz v2, :cond_99

    .line 1308
    iget p2, v2, Ldev/flexy/controlcenter/TileMenu$R;->top:F

    iget v3, v2, Ldev/flexy/controlcenter/TileMenu$R;->h:F

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    add-float/2addr p2, v3

    .line 1309
    iget v3, v2, Ldev/flexy/controlcenter/TileMenu$R;->h:F

    const/high16 v4, 0x40b00000    # 5.5f

    sub-float/2addr v3, v4

    .line 1310
    iget-object v4, p0, Ldev/flexy/controlcenter/TileMenu;->pillA:Ldev/flexy/controlcenter/TileMenu$Sp;

    iget v4, v4, Ldev/flexy/controlcenter/TileMenu$Sp;->v:F

    const v5, 0x3d4ccccd    # 0.05f

    cmpg-float v4, v4, v5

    if-gez v4, :cond_84

    .line 1311
    iget-object v4, p0, Ldev/flexy/controlcenter/TileMenu;->pillY:Ldev/flexy/controlcenter/TileMenu$Sp;

    invoke-virtual {v4, p2}, Ldev/flexy/controlcenter/TileMenu$Sp;->snap(F)V

    .line 1312
    iget-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->pillH:Ldev/flexy/controlcenter/TileMenu$Sp;

    invoke-virtual {p2, v3}, Ldev/flexy/controlcenter/TileMenu$Sp;->snap(F)V

    goto :goto_8c

    .line 1314
    :cond_84
    iget-object v4, p0, Ldev/flexy/controlcenter/TileMenu;->pillY:Ldev/flexy/controlcenter/TileMenu$Sp;

    iput p2, v4, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 1315
    iget-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->pillH:Ldev/flexy/controlcenter/TileMenu$Sp;

    iput v3, p2, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 1317
    :goto_8c
    iget-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->pillA:Ldev/flexy/controlcenter/TileMenu$Sp;

    const/high16 v3, 0x3f800000    # 1.0f

    iput v3, p2, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 1318
    if-eqz p4, :cond_98

    .line 1319
    const/4 p2, 0x4

    invoke-virtual {p1, p2}, Ldev/flexy/controlcenter/CCView;->haptic(I)V

    .line 1321
    :cond_98
    goto :goto_9d

    .line 1322
    :cond_99
    iget-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->pillA:Ldev/flexy/controlcenter/TileMenu$Sp;

    iput v1, p1, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 1324
    :goto_9d
    iput-object v2, p0, Ldev/flexy/controlcenter/TileMenu;->hit:Ldev/flexy/controlcenter/TileMenu$R;

    .line 1326
    :cond_9f
    iget-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget p1, p1, Landroid/graphics/RectF;->top:F

    sub-float/2addr p1, p3

    div-float/2addr p1, v0

    .line 1327
    iget-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget p2, p2, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr p3, p2

    div-float/2addr p3, v0

    .line 1328
    cmpl-float p2, p1, v1

    const/high16 p4, 0x3fc00000    # 1.5f

    const-wide/high16 v2, 0x403e000000000000L    # 30.0

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    if-lez p2, :cond_d2

    .line 1329
    neg-float p1, p1

    float-to-double p1, p1

    div-double/2addr p1, v2

    invoke-static {p1, p2}, Ljava/lang/Math;->exp(D)D

    move-result-wide p1

    sub-double/2addr v4, p1

    double-to-float p1, v4

    .line 1330
    iget-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->sTop:Ldev/flexy/controlcenter/TileMenu$Sp;

    const/high16 p3, -0x3f500000    # -5.5f

    mul-float/2addr p3, p1

    iput p3, p2, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 1331
    iget-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->sBottom:Ldev/flexy/controlcenter/TileMenu$Sp;

    const/high16 p3, -0x3fc00000    # -3.0f

    mul-float/2addr p3, p1

    iput p3, p2, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 1332
    iget-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->sSide:Ldev/flexy/controlcenter/TileMenu$Sp;

    mul-float/2addr p1, p4

    iput p1, p2, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 1333
    goto :goto_fc

    :cond_d2
    cmpl-float p1, p3, v1

    if-lez p1, :cond_f0

    .line 1334
    neg-float p1, p3

    float-to-double p1, p1

    div-double/2addr p1, v2

    invoke-static {p1, p2}, Ljava/lang/Math;->exp(D)D

    move-result-wide p1

    sub-double/2addr v4, p1

    double-to-float p1, v4

    .line 1335
    iget-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->sTop:Ldev/flexy/controlcenter/TileMenu$Sp;

    mul-float/2addr p4, p1

    iput p4, p2, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 1336
    iget-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->sBottom:Ldev/flexy/controlcenter/TileMenu$Sp;

    const/high16 p3, 0x40800000    # 4.0f

    mul-float/2addr p1, p3

    iput p1, p2, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 1337
    iget-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->sSide:Ldev/flexy/controlcenter/TileMenu$Sp;

    iput p4, p1, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 1338
    goto :goto_fc

    .line 1339
    :cond_f0
    iget-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->sTop:Ldev/flexy/controlcenter/TileMenu$Sp;

    iput v1, p1, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 1340
    iget-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->sBottom:Ldev/flexy/controlcenter/TileMenu$Sp;

    iput v1, p1, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 1341
    iget-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->sSide:Ldev/flexy/controlcenter/TileMenu$Sp;

    iput v1, p1, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 1343
    :goto_fc
    return-void
.end method

.method private unit(Ldev/flexy/controlcenter/CCView;)F
    .registers 3

    .line 572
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

    .line 903
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    return p1
.end method

.method draw(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    .registers 5

    .line 910
    iput-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->view:Ldev/flexy/controlcenter/CCView;

    .line 911
    iput p3, p0, Ldev/flexy/controlcenter/TileMenu;->lastAlpha:F

    .line 912
    sget-boolean v0, Ldev/flexy/controlcenter/TileMenu;->deferring:Z

    if-eqz v0, :cond_10

    .line 914
    iput p3, p0, Ldev/flexy/controlcenter/TileMenu;->drawA:F

    .line 915
    sget-object p1, Ldev/flexy/controlcenter/TileMenu;->PENDING:Ljava/util/ArrayList;

    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 916
    return-void

    .line 918
    :cond_10
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, p3, v0}, Ldev/flexy/controlcenter/TileMenu;->drawMenu(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FZ)V

    .line 919
    return-void
.end method

.method layout(Ldev/flexy/controlcenter/CCView;)V
    .registers 16

    .line 630
    iput-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->view:Ldev/flexy/controlcenter/CCView;

    .line 631
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v0

    .line 632
    iget-boolean v1, p0, Ldev/flexy/controlcenter/TileMenu;->laid:Z

    const v2, 0x4317d99a    # 151.85f

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/high16 v6, 0x40000000    # 2.0f

    if-nez v1, :cond_6d

    .line 634
    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->source:Ldev/flexy/controlcenter/Module;

    if-eqz v1, :cond_19

    move v1, v4

    goto :goto_1a

    :cond_19
    move v1, v5

    :goto_1a
    iput-boolean v1, p0, Ldev/flexy/controlcenter/TileMenu;->page:Z

    .line 635
    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->opener:Ljava/lang/Runnable;

    if-eqz v1, :cond_2c

    .line 637
    :try_start_20
    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->opener:Ljava/lang/Runnable;

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V
    :try_end_25
    .catchall {:try_start_20 .. :try_end_25} :catchall_26

    .line 640
    goto :goto_2c

    .line 638
    :catchall_26
    move-exception v1

    .line 639
    const-string v7, "tile menu open"

    invoke-static {v7, v1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 642
    :cond_2c
    :goto_2c
    iget-boolean v1, p0, Ldev/flexy/controlcenter/TileMenu;->page:Z

    if-nez v1, :cond_4c

    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->home:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4c

    iget v1, p0, Ldev/flexy/controlcenter/TileMenu;->homeK:F

    const v7, 0x3e99999a    # 0.3f

    cmpl-float v1, v1, v7

    if-lez v1, :cond_4c

    iget v1, p0, Ldev/flexy/controlcenter/TileMenu;->homeK:F

    cmpg-float v1, v1, v6

    if-gez v1, :cond_4c

    .line 644
    iget v1, p0, Ldev/flexy/controlcenter/TileMenu;->homeK:F

    iput v1, p0, Ldev/flexy/controlcenter/TileMenu;->kk:F

    goto :goto_6a

    .line 645
    :cond_4c
    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->from:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_6a

    .line 646
    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->from:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    mul-float v7, v0, v2

    div-float/2addr v1, v7

    invoke-static {v3, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const v7, 0x3f19999a    # 0.6f

    invoke-static {v7, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, p0, Ldev/flexy/controlcenter/TileMenu;->kk:F

    .line 648
    :cond_6a
    :goto_6a
    invoke-direct {p0}, Ldev/flexy/controlcenter/TileMenu;->rebuild()V

    .line 650
    :cond_6d
    mul-float/2addr v2, v0

    iget v1, p0, Ldev/flexy/controlcenter/TileMenu;->kk:F

    mul-float/2addr v2, v1

    .line 653
    iget-boolean v1, p0, Ldev/flexy/controlcenter/TileMenu;->page:Z

    if-nez v1, :cond_80

    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->home:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_80

    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->home:Landroid/graphics/RectF;

    goto :goto_82

    :cond_80
    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->from:Landroid/graphics/RectF;

    .line 654
    :goto_82
    invoke-virtual {v1}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_8f

    iget-object v7, p0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    invoke-virtual {v7}, Landroid/graphics/RectF;->centerX()F

    move-result v7

    goto :goto_93

    :cond_8f
    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v7

    .line 655
    :goto_93
    invoke-virtual {v1}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_a0

    iget-object v8, p0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    invoke-virtual {v8}, Landroid/graphics/RectF;->centerY()F

    move-result v8

    goto :goto_a4

    :cond_a0
    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v8

    .line 657
    :goto_a4
    invoke-virtual {v1}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_bb

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v9

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v10

    const/high16 v11, 0x3fc00000    # 1.5f

    mul-float/2addr v10, v11

    cmpl-float v9, v9, v10

    if-lez v9, :cond_bb

    move v9, v4

    goto :goto_bc

    :cond_bb
    move v9, v5

    :goto_bc
    iput-boolean v9, p0, Ldev/flexy/controlcenter/TileMenu;->wide:Z

    .line 658
    iget-boolean v9, p0, Ldev/flexy/controlcenter/TileMenu;->page:Z

    if-eqz v9, :cond_d9

    iget-object v9, p0, Ldev/flexy/controlcenter/TileMenu;->from:Landroid/graphics/RectF;

    invoke-virtual {v9}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_d9

    .line 659
    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->rest:Landroid/graphics/RectF;

    iget-object v2, p0, Ldev/flexy/controlcenter/TileMenu;->from:Landroid/graphics/RectF;

    invoke-virtual {v1, v2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 660
    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->sqz:Landroid/graphics/RectF;

    iget-object v2, p0, Ldev/flexy/controlcenter/TileMenu;->from:Landroid/graphics/RectF;

    invoke-virtual {v1, v2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    goto :goto_13f

    .line 661
    :cond_d9
    iget-boolean v9, p0, Ldev/flexy/controlcenter/TileMenu;->wide:Z

    const v10, 0x3f59999a    # 0.85f

    if-eqz v9, :cond_fd

    .line 662
    iget-object v2, p0, Ldev/flexy/controlcenter/TileMenu;->rest:Landroid/graphics/RectF;

    invoke-virtual {v2, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 663
    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v2

    mul-float/2addr v2, v10

    div-float/2addr v2, v6

    .line 664
    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    mul-float/2addr v1, v10

    div-float/2addr v1, v6

    .line 665
    iget-object v6, p0, Ldev/flexy/controlcenter/TileMenu;->sqz:Landroid/graphics/RectF;

    sub-float v9, v7, v2

    sub-float v10, v8, v1

    add-float/2addr v7, v2

    add-float/2addr v8, v1

    invoke-virtual {v6, v9, v10, v7, v8}, Landroid/graphics/RectF;->set(FFFF)V

    .line 666
    goto :goto_13f

    :cond_fd
    iget-object v9, p0, Ldev/flexy/controlcenter/TileMenu;->home:Landroid/graphics/RectF;

    if-ne v1, v9, :cond_124

    .line 667
    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->rest:Landroid/graphics/RectF;

    iget-object v2, p0, Ldev/flexy/controlcenter/TileMenu;->home:Landroid/graphics/RectF;

    invoke-virtual {v1, v2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 668
    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->home:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    mul-float/2addr v1, v10

    div-float/2addr v1, v6

    .line 669
    iget-object v2, p0, Ldev/flexy/controlcenter/TileMenu;->home:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    mul-float/2addr v2, v10

    div-float/2addr v2, v6

    .line 670
    iget-object v6, p0, Ldev/flexy/controlcenter/TileMenu;->sqz:Landroid/graphics/RectF;

    sub-float v9, v7, v1

    sub-float v10, v8, v2

    add-float/2addr v7, v1

    add-float/2addr v8, v2

    invoke-virtual {v6, v9, v10, v7, v8}, Landroid/graphics/RectF;->set(FFFF)V

    .line 671
    goto :goto_13f

    .line 672
    :cond_124
    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->rest:Landroid/graphics/RectF;

    div-float v9, v2, v6

    sub-float v11, v7, v9

    sub-float v12, v8, v9

    add-float v13, v7, v9

    add-float/2addr v9, v8

    invoke-virtual {v1, v11, v12, v13, v9}, Landroid/graphics/RectF;->set(FFFF)V

    .line 673
    mul-float/2addr v2, v10

    div-float/2addr v2, v6

    .line 674
    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->sqz:Landroid/graphics/RectF;

    sub-float v6, v7, v2

    sub-float v9, v8, v2

    add-float/2addr v7, v2

    add-float/2addr v8, v2

    invoke-virtual {v1, v6, v9, v7, v8}, Landroid/graphics/RectF;->set(FFFF)V

    .line 676
    :goto_13f
    invoke-direct {p0, p1, v5}, Ldev/flexy/controlcenter/TileMenu;->measure(Ldev/flexy/controlcenter/CCView;I)V

    .line 677
    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->goal:Landroid/graphics/RectF;

    invoke-direct {p0, p1, v1}, Ldev/flexy/controlcenter/TileMenu;->place(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;)V

    .line 678
    iget-boolean p1, p0, Ldev/flexy/controlcenter/TileMenu;->laid:Z

    if-nez p1, :cond_15f

    .line 679
    iget-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->goal:Landroid/graphics/RectF;

    invoke-virtual {p1, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 680
    iget-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->old:Landroid/graphics/RectF;

    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->goal:Landroid/graphics/RectF;

    invoke-virtual {p1, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 681
    iget-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->resize:Ldev/flexy/controlcenter/TileMenu$Sp;

    invoke-virtual {p1, v3}, Ldev/flexy/controlcenter/TileMenu$Sp;->snap(F)V

    goto :goto_170

    .line 683
    :cond_15f
    iget-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->old:Landroid/graphics/RectF;

    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    invoke-virtual {p1, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 684
    iget-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->resize:Ldev/flexy/controlcenter/TileMenu$Sp;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Ldev/flexy/controlcenter/TileMenu$Sp;->snap(F)V

    .line 685
    iget-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->resize:Ldev/flexy/controlcenter/TileMenu$Sp;

    iput v3, p1, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    .line 687
    :goto_170
    iget-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->to:Landroid/graphics/RectF;

    iget-object v1, p0, Ldev/flexy/controlcenter/TileMenu;->goal:Landroid/graphics/RectF;

    invoke-virtual {p1, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 688
    const/high16 p1, 0x41d00000    # 26.0f

    mul-float/2addr v0, p1

    const p1, 0x3f88d4fe    # 1.069f

    mul-float/2addr v0, p1

    iget p1, p0, Ldev/flexy/controlcenter/TileMenu;->kk:F

    mul-float/2addr v0, p1

    iget p1, p0, Ldev/flexy/controlcenter/TileMenu;->zm:F

    mul-float/2addr v0, p1

    iput v0, p0, Ldev/flexy/controlcenter/TileMenu;->toRadius:F

    .line 689
    iput-boolean v4, p0, Ldev/flexy/controlcenter/TileMenu;->laid:Z

    .line 690
    return-void
.end method

.method onClosed(Ldev/flexy/controlcenter/CCView;)V
    .registers 3

    .line 1347
    invoke-direct {p0}, Ldev/flexy/controlcenter/TileMenu;->letGo()V

    .line 1348
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/TileMenu;->handing:Z

    .line 1349
    invoke-super {p0, p1}, Ldev/flexy/controlcenter/ConnMenu;->onClosed(Ldev/flexy/controlcenter/CCView;)V

    .line 1350
    return-void
.end method

.method onOpen(Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu;
    .registers 2

    .line 356
    iput-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->opener:Ljava/lang/Runnable;

    .line 357
    invoke-super {p0, p1}, Ldev/flexy/controlcenter/ConnMenu;->onOpen(Ljava/lang/Runnable;)Ldev/flexy/controlcenter/ConnMenu;

    move-result-object p1

    return-object p1
.end method

.method onTouch(Ldev/flexy/controlcenter/CCView;Landroid/view/MotionEvent;FF)V
    .registers 7

    .line 1250
    iput-object p1, p0, Ldev/flexy/controlcenter/TileMenu;->view:Ldev/flexy/controlcenter/CCView;

    .line 1251
    iget-boolean v0, p0, Ldev/flexy/controlcenter/TileMenu;->closing:Z

    if-eqz v0, :cond_7

    .line 1252
    return-void

    .line 1254
    :cond_7
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    packed-switch v0, :pswitch_data_60

    goto :goto_5c

    .line 1277
    :pswitch_f
    invoke-direct {p0}, Ldev/flexy/controlcenter/TileMenu;->letGo()V

    .line 1278
    goto :goto_5c

    .line 1261
    :pswitch_13
    iget-object p2, p0, Ldev/flexy/controlcenter/TileMenu;->hit:Ldev/flexy/controlcenter/TileMenu$R;

    .line 1262
    invoke-direct {p0}, Ldev/flexy/controlcenter/TileMenu;->letGo()V

    .line 1263
    if-eqz p2, :cond_5c

    iget-boolean p3, p2, Ldev/flexy/controlcenter/TileMenu$R;->enabled:Z

    if-eqz p3, :cond_5c

    iget-object p3, p2, Ldev/flexy/controlcenter/TileMenu$R;->action:Ljava/lang/Runnable;

    if-eqz p3, :cond_5c

    .line 1264
    iget-boolean p3, p2, Ldev/flexy/controlcenter/TileMenu$R;->stays:Z

    if-nez p3, :cond_29

    .line 1265
    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/TileMenu;->close(Ldev/flexy/controlcenter/CCView;)V

    .line 1268
    :cond_29
    :try_start_29
    iget-object p3, p2, Ldev/flexy/controlcenter/TileMenu$R;->action:Ljava/lang/Runnable;

    invoke-interface {p3}, Ljava/lang/Runnable;->run()V
    :try_end_2e
    .catchall {:try_start_29 .. :try_end_2e} :catchall_2f

    .line 1271
    goto :goto_48

    .line 1269
    :catchall_2f
    move-exception p3

    .line 1270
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

    .line 1272
    :goto_48
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->refreshAll()V

    goto :goto_5c

    .line 1257
    :pswitch_4c
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/flexy/controlcenter/TileMenu;->finger:Z

    .line 1258
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p2

    const/4 v1, 0x2

    if-ne p2, v1, :cond_57

    goto :goto_58

    :cond_57
    const/4 v0, 0x0

    :goto_58
    invoke-direct {p0, p1, p3, p4, v0}, Ldev/flexy/controlcenter/TileMenu;->track(Ldev/flexy/controlcenter/CCView;FFZ)V

    .line 1259
    nop

    .line 1282
    :cond_5c
    :goto_5c
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    .line 1283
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

    .line 898
    iget-object v0, p0, Ldev/flexy/controlcenter/TileMenu;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    iget v0, v0, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    return v0
.end method

.method step(Ldev/flexy/controlcenter/CCView;F)Z
    .registers 25

    .line 752
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iput-object v1, v0, Ldev/flexy/controlcenter/TileMenu;->view:Ldev/flexy/controlcenter/CCView;

    .line 754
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

    .line 755
    nop

    .line 756
    iget-boolean v5, v0, Ldev/flexy/controlcenter/TileMenu;->laid:Z

    if-eqz v5, :cond_3b

    iget-boolean v5, v0, Ldev/flexy/controlcenter/TileMenu;->closing:Z

    if-nez v5, :cond_3b

    iget v5, v0, Ldev/flexy/controlcenter/TileMenu;->built:I

    sget v6, Ldev/flexy/controlcenter/ConnState;->version:I

    if-eq v5, v6, :cond_3b

    iget-boolean v5, v0, Ldev/flexy/controlcenter/TileMenu;->finger:Z

    if-nez v5, :cond_3b

    .line 758
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/TileMenu;->rebuild()V

    .line 759
    invoke-virtual/range {p0 .. p1}, Ldev/flexy/controlcenter/TileMenu;->layout(Ldev/flexy/controlcenter/CCView;)V

    .line 761
    :cond_3b
    iget-object v5, v0, Ldev/flexy/controlcenter/TileMenu;->resize:Ldev/flexy/controlcenter/TileMenu$Sp;

    const v6, 0x3ea3d70a    # 0.32f

    const v7, 0x3f5c28f6    # 0.86f

    invoke-virtual {v5, v2, v6, v7}, Ldev/flexy/controlcenter/TileMenu$Sp;->step(FFF)Z

    move-result v5

    const/4 v6, 0x0

    or-int/2addr v5, v6

    .line 762
    iget-object v7, v0, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    iget-object v8, v0, Ldev/flexy/controlcenter/TileMenu;->old:Landroid/graphics/RectF;

    iget-object v9, v0, Ldev/flexy/controlcenter/TileMenu;->goal:Landroid/graphics/RectF;

    iget-object v10, v0, Ldev/flexy/controlcenter/TileMenu;->resize:Ldev/flexy/controlcenter/TileMenu$Sp;

    iget v10, v10, Ldev/flexy/controlcenter/TileMenu$Sp;->v:F

    invoke-static {v7, v8, v9, v10}, Ldev/flexy/controlcenter/TileMenu;->lerp(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;F)V

    .line 763
    iget-object v7, v0, Ldev/flexy/controlcenter/TileMenu;->to:Landroid/graphics/RectF;

    iget-object v8, v0, Ldev/flexy/controlcenter/TileMenu;->base:Landroid/graphics/RectF;

    invoke-virtual {v7, v8}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 764
    iget-object v7, v0, Ldev/flexy/controlcenter/TileMenu;->sTop:Ldev/flexy/controlcenter/TileMenu$Sp;

    const/high16 v8, 0x3e800000    # 0.25f

    const v9, 0x3f4ccccd    # 0.8f

    invoke-virtual {v7, v2, v8, v9}, Ldev/flexy/controlcenter/TileMenu$Sp;->step(FFF)Z

    move-result v7

    or-int/2addr v5, v7

    .line 765
    iget-object v7, v0, Ldev/flexy/controlcenter/TileMenu;->sBottom:Ldev/flexy/controlcenter/TileMenu$Sp;

    invoke-virtual {v7, v2, v8, v9}, Ldev/flexy/controlcenter/TileMenu$Sp;->step(FFF)Z

    move-result v7

    or-int/2addr v5, v7

    .line 766
    iget-object v7, v0, Ldev/flexy/controlcenter/TileMenu;->sSide:Ldev/flexy/controlcenter/TileMenu$Sp;

    invoke-virtual {v7, v2, v8, v9}, Ldev/flexy/controlcenter/TileMenu$Sp;->step(FFF)Z

    move-result v7

    or-int/2addr v5, v7

    .line 767
    iget-object v7, v0, Ldev/flexy/controlcenter/TileMenu;->pillY:Ldev/flexy/controlcenter/TileMenu$Sp;

    const v8, 0x3e4ccccd    # 0.2f

    const v9, 0x3f666666    # 0.9f

    invoke-virtual {v7, v2, v8, v9}, Ldev/flexy/controlcenter/TileMenu$Sp;->step(FFF)Z

    move-result v7

    or-int/2addr v5, v7

    .line 768
    iget-object v7, v0, Ldev/flexy/controlcenter/TileMenu;->pillH:Ldev/flexy/controlcenter/TileMenu$Sp;

    invoke-virtual {v7, v2, v8, v9}, Ldev/flexy/controlcenter/TileMenu$Sp;->step(FFF)Z

    move-result v7

    or-int/2addr v5, v7

    .line 769
    iget-object v7, v0, Ldev/flexy/controlcenter/TileMenu;->pillA:Ldev/flexy/controlcenter/TileMenu$Sp;

    const v9, 0x3e19999a    # 0.15f

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-virtual {v7, v2, v9, v10}, Ldev/flexy/controlcenter/TileMenu$Sp;->step(FFF)Z

    move-result v7

    or-int/2addr v5, v7

    .line 770
    invoke-direct/range {p0 .. p1}, Ldev/flexy/controlcenter/TileMenu;->unit(Ldev/flexy/controlcenter/CCView;)F

    move-result v7

    .line 771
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

    .line 772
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

    .line 773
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

    .line 774
    :goto_f3
    iget-boolean v12, v0, Ldev/flexy/controlcenter/TileMenu;->wide:Z

    if-eqz v12, :cond_fa

    const/high16 v12, 0x3f000000    # 0.5f

    goto :goto_fc

    :cond_fa
    const/high16 v12, 0x3ec00000    # 0.375f

    .line 775
    :goto_fc
    iget-boolean v14, v0, Ldev/flexy/controlcenter/TileMenu;->closing:Z

    const v16, 0x3d23d70a    # 0.04f

    const v17, 0x3df5c28f    # 0.12f

    const/high16 v18, 0x41600000    # 14.0f

    const v20, 0x3d4ccccd    # 0.05f

    const v21, 0x3dcccccd    # 0.1f

    if-nez v14, :cond_270

    .line 776
    iget v1, v0, Ldev/flexy/controlcenter/TileMenu;->openT:F

    add-float/2addr v1, v2

    iput v1, v0, Ldev/flexy/controlcenter/TileMenu;->openT:F

    .line 778
    iget-boolean v1, v0, Ldev/flexy/controlcenter/TileMenu;->page:Z

    if-eqz v1, :cond_11c

    iget v1, v0, Ldev/flexy/controlcenter/TileMenu;->openT:F

    add-float v1, v1, v20

    goto :goto_11e

    :cond_11c
    iget v1, v0, Ldev/flexy/controlcenter/TileMenu;->openT:F

    .line 779
    :goto_11e
    cmpg-float v2, v1, v20

    if-gez v2, :cond_15f

    .line 780
    div-float v1, v1, v20

    invoke-static {v1}, Ldev/flexy/controlcenter/TileMenu;->smooth(F)F

    move-result v1

    .line 781
    iget-object v4, v0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget-object v7, v0, Ldev/flexy/controlcenter/TileMenu;->from:Landroid/graphics/RectF;

    iget-object v9, v0, Ldev/flexy/controlcenter/TileMenu;->sqz:Landroid/graphics/RectF;

    invoke-static {v4, v7, v9, v1}, Ldev/flexy/controlcenter/TileMenu;->lerp(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;F)V

    .line 782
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

    .line 783
    iput v3, v0, Ldev/flexy/controlcenter/TileMenu;->menuA:F

    .line 784
    iput v10, v0, Ldev/flexy/controlcenter/TileMenu;->ghostA:F

    .line 785
    mul-float v1, v1, v18

    iput v1, v0, Ldev/flexy/controlcenter/TileMenu;->blurPt:F

    .line 786
    iput v3, v0, Ldev/flexy/controlcenter/TileMenu;->underA:F

    .line 787
    iget-object v1, v0, Ldev/flexy/controlcenter/TileMenu;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    iput v3, v1, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    .line 788
    goto/16 :goto_25e

    .line 789
    :cond_15f
    sub-float v1, v1, v20

    .line 790
    invoke-static {v1}, Ldev/flexy/controlcenter/TileMenu;->spring(F)F

    move-result v7

    .line 791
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

    .line 792
    iget-object v6, v0, Ldev/flexy/controlcenter/TileMenu;->rest:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->height()F

    move-result v6

    mul-float/2addr v6, v14

    div-float v13, v1, v20

    const v14, 0x3f333333    # 0.7f

    invoke-static {v13, v14}, Ldev/flexy/controlcenter/TileMenu;->bump(FF)F

    move-result v13

    mul-float/2addr v6, v13

    .line 793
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

    .line 794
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

    .line 793
    invoke-virtual {v13, v3, v14, v10, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 795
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

    .line 796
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

    .line 797
    const v3, 0x3c88ce70    # 0.0167f

    sub-float v3, v1, v3

    div-float v3, v3, v21

    invoke-static {v3}, Ldev/flexy/controlcenter/TileMenu;->smooth(F)F

    move-result v3

    iput v3, v0, Ldev/flexy/controlcenter/TileMenu;->menuA:F

    .line 798
    const v3, 0x3d889a02    # 0.0667f

    div-float v3, v1, v3

    invoke-static {v3}, Ldev/flexy/controlcenter/TileMenu;->smooth(F)F

    move-result v3

    const/high16 v4, 0x3f800000    # 1.0f

    sub-float v10, v4, v3

    iput v10, v0, Ldev/flexy/controlcenter/TileMenu;->ghostA:F

    .line 799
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

    .line 800
    const/high16 v3, 0x40400000    # 3.0f

    iput v3, v0, Ldev/flexy/controlcenter/TileMenu;->underBlur:F

    .line 801
    const v3, 0x3e6e978d    # 0.233f

    div-float v3, v1, v3

    invoke-static {v3}, Ldev/flexy/controlcenter/TileMenu;->smooth(F)F

    move-result v3

    sub-float v10, v4, v3

    mul-float v10, v10, v18

    iput v10, v0, Ldev/flexy/controlcenter/TileMenu;->blurPt:F

    .line 802
    iget-object v3, v0, Ldev/flexy/controlcenter/TileMenu;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    const/4 v6, 0x0

    invoke-static {v6, v7}, Ljava/lang/Math;->max(FF)F

    move-result v7

    invoke-static {v4, v7}, Ljava/lang/Math;->min(FF)F

    move-result v6

    iput v6, v3, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    .line 803
    const v3, 0x3f19999a    # 0.6f

    cmpg-float v1, v1, v3

    if-gez v1, :cond_24a

    .line 804
    const/4 v5, 0x1

    goto :goto_25e

    .line 806
    :cond_24a
    iget-object v1, v0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget-object v3, v0, Ldev/flexy/controlcenter/TileMenu;->cur:Landroid/graphics/RectF;

    invoke-virtual {v1, v3}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 807
    iget v1, v0, Ldev/flexy/controlcenter/TileMenu;->toRadius:F

    iput v1, v0, Ldev/flexy/controlcenter/TileMenu;->radius:F

    .line 808
    iget-object v1, v0, Ldev/flexy/controlcenter/TileMenu;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    const/high16 v3, 0x3f800000    # 1.0f

    iput v3, v1, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    .line 809
    const/4 v1, 0x0

    iput v1, v0, Ldev/flexy/controlcenter/TileMenu;->underA:F

    .line 812
    :goto_25e
    if-gez v2, :cond_262

    const/4 v1, 0x1

    goto :goto_263

    :cond_262
    const/4 v1, 0x0

    :goto_263
    or-int/2addr v1, v5

    .line 813
    const/high16 v2, 0x3f800000    # 1.0f

    iput v2, v0, Ldev/flexy/controlcenter/TileMenu;->glassA:F

    .line 814
    const/4 v2, 0x0

    iput-boolean v2, v0, Ldev/flexy/controlcenter/TileMenu;->handing:Z

    .line 815
    move v2, v1

    const/4 v1, 0x0

    const/4 v3, 0x0

    goto/16 :goto_455

    .line 816
    :cond_270
    iget v3, v0, Ldev/flexy/controlcenter/TileMenu;->closeT:F

    const/4 v4, 0x0

    cmpg-float v3, v3, v4

    if-gez v3, :cond_290

    .line 817
    iput v4, v0, Ldev/flexy/controlcenter/TileMenu;->closeT:F

    .line 818
    iget-object v2, v0, Ldev/flexy/controlcenter/TileMenu;->closeFrom:Landroid/graphics/RectF;

    iget-object v3, v0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    invoke-virtual {v2, v3}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 819
    iget v2, v0, Ldev/flexy/controlcenter/TileMenu;->radius:F

    iput v2, v0, Ldev/flexy/controlcenter/TileMenu;->closeFromR:F

    .line 820
    const/4 v2, 0x0

    iput-boolean v2, v0, Ldev/flexy/controlcenter/TileMenu;->finger:Z

    .line 821
    const/4 v2, 0x0

    iput-object v2, v0, Ldev/flexy/controlcenter/TileMenu;->hit:Ldev/flexy/controlcenter/TileMenu$R;

    .line 822
    iget-object v2, v0, Ldev/flexy/controlcenter/TileMenu;->pillA:Ldev/flexy/controlcenter/TileMenu$Sp;

    const/4 v3, 0x0

    iput v3, v2, Ldev/flexy/controlcenter/TileMenu$Sp;->target:F

    goto :goto_295

    .line 824
    :cond_290
    iget v3, v0, Ldev/flexy/controlcenter/TileMenu;->closeT:F

    add-float/2addr v3, v2

    iput v3, v0, Ldev/flexy/controlcenter/TileMenu;->closeT:F

    .line 826
    :goto_295
    iget v2, v0, Ldev/flexy/controlcenter/TileMenu;->closeT:F

    .line 827
    nop

    .line 829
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

    .line 830
    :cond_2b1
    const/4 v1, 0x1

    iput-boolean v1, v0, Ldev/flexy/controlcenter/TileMenu;->quick:Z

    .line 831
    const/4 v1, 0x0

    iput v1, v0, Ldev/flexy/controlcenter/TileMenu;->closeT:F

    .line 832
    nop

    .line 833
    iget-object v1, v0, Ldev/flexy/controlcenter/TileMenu;->closeFrom:Landroid/graphics/RectF;

    iget-object v2, v0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    invoke-virtual {v1, v2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 834
    iget v1, v0, Ldev/flexy/controlcenter/TileMenu;->radius:F

    iput v1, v0, Ldev/flexy/controlcenter/TileMenu;->closeFromR:F

    const/4 v2, 0x0

    .line 836
    :cond_2c4
    div-float v1, v2, v16

    invoke-static {v1}, Ldev/flexy/controlcenter/TileMenu;->smooth(F)F

    move-result v1

    const/high16 v3, 0x3f800000    # 1.0f

    sub-float v10, v3, v1

    iput v10, v0, Ldev/flexy/controlcenter/TileMenu;->menuA:F

    .line 837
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

    .line 839
    iget-boolean v1, v0, Ldev/flexy/controlcenter/TileMenu;->quick:Z

    if-eqz v1, :cond_2e8

    const/4 v1, 0x0

    goto :goto_303

    .line 840
    :cond_2e8
    const v1, 0x3cf5c28f    # 0.03f

    div-float v1, v2, v1

    .line 839
    invoke-static {v1}, Ldev/flexy/controlcenter/TileMenu;->smooth(F)F

    move-result v1

    const v3, 0x3f733333    # 0.95f

    mul-float/2addr v1, v3

    sub-float v3, v2, v21

    const/high16 v4, 0x3e000000    # 0.125f

    div-float/2addr v3, v4

    .line 840
    invoke-static {v3}, Ldev/flexy/controlcenter/TileMenu;->smooth(F)F

    move-result v3

    const/high16 v4, 0x3f800000    # 1.0f

    sub-float v10, v4, v3

    mul-float/2addr v1, v10

    :goto_303
    iput v1, v0, Ldev/flexy/controlcenter/TileMenu;->underA:F

    .line 841
    const/4 v1, 0x0

    iput v1, v0, Ldev/flexy/controlcenter/TileMenu;->underBlur:F

    .line 842
    iget-boolean v1, v0, Ldev/flexy/controlcenter/TileMenu;->quick:Z

    if-eqz v1, :cond_340

    .line 843
    div-float v2, v2, v17

    invoke-static {v2}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v1

    .line 844
    iget-object v2, v0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget-object v3, v0, Ldev/flexy/controlcenter/TileMenu;->closeFrom:Landroid/graphics/RectF;

    invoke-virtual {v2, v3}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 845
    iget v2, v0, Ldev/flexy/controlcenter/TileMenu;->closeFromR:F

    iput v2, v0, Ldev/flexy/controlcenter/TileMenu;->radius:F

    .line 846
    const/4 v2, 0x0

    iput v2, v0, Ldev/flexy/controlcenter/TileMenu;->blurPt:F

    .line 847
    const/4 v2, 0x1

    iput-boolean v2, v0, Ldev/flexy/controlcenter/TileMenu;->handing:Z

    .line 848
    invoke-static {v1}, Ldev/flexy/controlcenter/TileMenu;->smooth(F)F

    move-result v2

    const/high16 v3, 0x3f800000    # 1.0f

    sub-float v10, v3, v2

    iput v10, v0, Ldev/flexy/controlcenter/TileMenu;->glassA:F

    .line 849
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

    .line 850
    const/4 v1, 0x0

    const/4 v3, 0x0

    goto/16 :goto_450

    :cond_340
    iget-boolean v1, v0, Ldev/flexy/controlcenter/TileMenu;->page:Z

    if-eqz v1, :cond_388

    const v1, 0x3e4ccccd    # 0.2f

    cmpg-float v3, v2, v1

    if-gez v3, :cond_388

    .line 852
    div-float v1, v2, v1

    invoke-static {v1}, Ldev/flexy/controlcenter/TileMenu;->smooth(F)F

    move-result v1

    .line 853
    iget-object v3, v0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget-object v4, v0, Ldev/flexy/controlcenter/TileMenu;->closeFrom:Landroid/graphics/RectF;

    iget-object v5, v0, Ldev/flexy/controlcenter/TileMenu;->rest:Landroid/graphics/RectF;

    invoke-static {v3, v4, v5, v1}, Ldev/flexy/controlcenter/TileMenu;->lerp(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;F)V

    .line 854
    iget v3, v0, Ldev/flexy/controlcenter/TileMenu;->closeFromR:F

    invoke-static {v3, v11, v1}, Ldev/flexy/controlcenter/TileMenu;->lerp(FFF)F

    move-result v1

    iput v1, v0, Ldev/flexy/controlcenter/TileMenu;->radius:F

    .line 855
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

    .line 856
    iput v3, v0, Ldev/flexy/controlcenter/TileMenu;->glassA:F

    .line 857
    const/4 v1, 0x0

    iput-boolean v1, v0, Ldev/flexy/controlcenter/TileMenu;->handing:Z

    .line 858
    iget-object v1, v0, Ldev/flexy/controlcenter/TileMenu;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    const/high16 v2, 0x3f000000    # 0.5f

    iput v2, v1, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    .line 859
    const/4 v1, 0x0

    const/4 v3, 0x0

    goto/16 :goto_450

    :cond_388
    cmpg-float v1, v2, v21

    if-gez v1, :cond_3cf

    .line 860
    div-float v1, v2, v21

    invoke-static {v1}, Ldev/flexy/controlcenter/TileMenu;->smooth(F)F

    move-result v1

    .line 861
    iget-object v3, v0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget-object v4, v0, Ldev/flexy/controlcenter/TileMenu;->closeFrom:Landroid/graphics/RectF;

    iget-object v5, v0, Ldev/flexy/controlcenter/TileMenu;->sqz:Landroid/graphics/RectF;

    invoke-static {v3, v4, v5, v1}, Ldev/flexy/controlcenter/TileMenu;->lerp(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;F)V

    .line 862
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

    .line 863
    div-float v2, v2, v20

    invoke-static {v2}, Ldev/flexy/controlcenter/TileMenu;->smooth(F)F

    move-result v1

    mul-float v1, v1, v18

    iput v1, v0, Ldev/flexy/controlcenter/TileMenu;->blurPt:F

    .line 864
    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, v0, Ldev/flexy/controlcenter/TileMenu;->glassA:F

    .line 865
    const/4 v1, 0x0

    iput-boolean v1, v0, Ldev/flexy/controlcenter/TileMenu;->handing:Z

    .line 866
    iget-object v1, v0, Ldev/flexy/controlcenter/TileMenu;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    const/high16 v2, 0x3f000000    # 0.5f

    iput v2, v1, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    .line 867
    const/4 v1, 0x0

    const/4 v3, 0x0

    goto/16 :goto_450

    :cond_3cf
    const v1, 0x3e4ccccd    # 0.2f

    cmpg-float v1, v2, v1

    if-gez v1, :cond_419

    .line 868
    sub-float v2, v2, v21

    div-float v1, v2, v21

    invoke-static {v1}, Ldev/flexy/controlcenter/TileMenu;->smooth(F)F

    move-result v1

    .line 869
    iget-object v3, v0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget-object v4, v0, Ldev/flexy/controlcenter/TileMenu;->sqz:Landroid/graphics/RectF;

    iget-object v5, v0, Ldev/flexy/controlcenter/TileMenu;->rest:Landroid/graphics/RectF;

    invoke-static {v3, v4, v5, v1}, Ldev/flexy/controlcenter/TileMenu;->lerp(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;F)V

    .line 870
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

    .line 871
    div-float v2, v2, v17

    invoke-static {v2}, Ldev/flexy/controlcenter/TileMenu;->smooth(F)F

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float v10, v2, v1

    mul-float v10, v10, v18

    iput v10, v0, Ldev/flexy/controlcenter/TileMenu;->blurPt:F

    .line 872
    iput v2, v0, Ldev/flexy/controlcenter/TileMenu;->glassA:F

    .line 873
    const/4 v1, 0x0

    iput-boolean v1, v0, Ldev/flexy/controlcenter/TileMenu;->handing:Z

    .line 874
    iget-object v2, v0, Ldev/flexy/controlcenter/TileMenu;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    const/high16 v3, 0x3f000000    # 0.5f

    iput v3, v2, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    .line 875
    const/4 v3, 0x0

    goto :goto_450

    .line 876
    :cond_419
    const/4 v1, 0x0

    sub-float v2, v2, v21

    sub-float v2, v2, v21

    div-float v2, v2, v20

    invoke-static {v2}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v2

    .line 877
    iget-object v3, v0, Ldev/flexy/controlcenter/TileMenu;->rect:Landroid/graphics/RectF;

    iget-object v4, v0, Ldev/flexy/controlcenter/TileMenu;->rest:Landroid/graphics/RectF;

    invoke-virtual {v3, v4}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 878
    iget-boolean v3, v0, Ldev/flexy/controlcenter/TileMenu;->page:Z

    if-eqz v3, :cond_430

    move v7, v11

    :cond_430
    iput v7, v0, Ldev/flexy/controlcenter/TileMenu;->radius:F

    .line 879
    const/4 v3, 0x0

    iput v3, v0, Ldev/flexy/controlcenter/TileMenu;->blurPt:F

    .line 880
    const/4 v3, 0x1

    iput-boolean v3, v0, Ldev/flexy/controlcenter/TileMenu;->handing:Z

    .line 881
    const/high16 v3, 0x3f800000    # 1.0f

    sub-float v10, v3, v2

    iput v10, v0, Ldev/flexy/controlcenter/TileMenu;->glassA:F

    .line 882
    iget-object v4, v0, Ldev/flexy/controlcenter/TileMenu;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    const/high16 v5, 0x40400000    # 3.0f

    div-float/2addr v10, v5

    iput v10, v4, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    .line 883
    cmpl-float v2, v2, v3

    if-ltz v2, :cond_44f

    .line 884
    iget-object v2, v0, Ldev/flexy/controlcenter/TileMenu;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    const/4 v3, 0x0

    iput v3, v2, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    goto :goto_450

    .line 883
    :cond_44f
    const/4 v3, 0x0

    .line 887
    :goto_450
    iget-object v2, v0, Ldev/flexy/controlcenter/TileMenu;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    iput v3, v2, Ldev/flexy/controlcenter/Glass$Spring;->velocity:F

    const/4 v2, 0x1

    .line 889
    :goto_455
    iget-object v4, v0, Ldev/flexy/controlcenter/TileMenu;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    iput v3, v4, Ldev/flexy/controlcenter/Glass$Spring;->velocity:F

    .line 890
    iget v3, v0, Ldev/flexy/controlcenter/TileMenu;->underA:F

    const v4, 0x3b03126f    # 0.002f

    cmpl-float v3, v3, v4

    if-lez v3, :cond_469

    .line 891
    sget v3, Ldev/flexy/controlcenter/TileMenu;->wanted:I

    const/4 v4, 0x1

    add-int/2addr v3, v4

    sput v3, Ldev/flexy/controlcenter/TileMenu;->wanted:I

    goto :goto_46a

    .line 890
    :cond_469
    const/4 v4, 0x1

    .line 893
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
