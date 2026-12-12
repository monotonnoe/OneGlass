.class final Ldev/flexy/controlcenter/EditMode;
.super Ljava/lang/Object;
.source "EditMode.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/flexy/controlcenter/EditMode$Anim;,
        Ldev/flexy/controlcenter/EditMode$Hit;
    }
.end annotation


# static fields
.field static final ADD_DELAY_MS:I = 0x46

.field static final ADD_FROM_BOTTOM:F = 66.5f

.field static final ADD_IN_S:F = 0.07f

.field static final ADD_OUT_S:F = 0.06f

.field static final ADD_PRESSED:F = 0.55f

.field private static final ANIMS:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ldev/flexy/controlcenter/EditMode$Anim;",
            ">;"
        }
    .end annotation
.end field

.field static final APPEAR_DELAY_MS:I = 0xb4

.field private static final BADGE:Ldev/flexy/controlcenter/Glass$Spring;

.field static final BADGE_D:F = 26.3f

.field static final BADGE_IN_DAMPING:F = 0.92f

.field static final BADGE_IN_RESPONSE:F = 0.2f

.field private static final BADGE_LOOK:Ldev/flexy/controlcenter/Glass$Look;

.field static final BADGE_OUT:F = 3.0f

.field static final BADGE_OUT_MS:I = 0x64

.field static final BADGE_SHEET_GONE:F = 0.7f

.field static final BAR_H:F = 2.0f

.field static final BAR_W:F = 11.4f

.field static final BOTTOM_ZONE:F = 64.0f

.field private static final BOX:Landroid/graphics/RectF;

.field static final COLUMN_MS:I = 0x15e

.field private static final CUT:Landroid/graphics/Path;

.field static final EDGE_MS:I = 0x226

.field private static final EDGE_RUN:Ljava/lang/Runnable;

.field private static final EXIT_RUN:Ljava/lang/Runnable;

.field private static final G_ADD:I = 0x4

.field private static final G_BADGE:I = 0x2

.field private static final G_BODY:I = 0x1

.field private static final G_NONE:I = 0x0

.field private static final G_RING:I = 0x5

.field private static final G_TAB:I = 0x3

.field private static final HIT:Ldev/flexy/controlcenter/EditMode$Hit;

.field static final JIGGLE:Z = false

.field static final LIFT:F = 1.05f

.field static final LIFT_HOLD_MS:I = 0x12c

.field private static final LIFT_RUN:Ljava/lang/Runnable;

.field private static final OCC:[Z

.field private static final PATH:Landroid/graphics/Path;

.field private static final PT:[F

.field static final REMOVE_MS:I = 0xc8

.field private static final RIM:Landroid/graphics/Paint;

.field private static final RING:Landroid/graphics/Paint;

.field static final RING_BAND:F = 3.4f

.field private static final RING_BOX:Landroid/graphics/RectF;

.field static final RING_HI:F = 0.3f

.field static final RING_HI_PLATTER:F = 0.39f

.field static final RING_LO:F = 0.08f

.field private static final RING_PATH:Landroid/graphics/Path;

.field static final SETTLE_MS:I = 0x6e

.field private static final SETTLE_RUN:Ljava/lang/Runnable;

.field private static final SHADOW:Landroid/graphics/Paint;

.field static final SLIDER_TABS:Z = false

.field static final SLOT:I = 0x1cffffff

.field static final TAB_IN:F = 4.0f

.field static final TAB_LEN:F = 34.0f

.field private static final TAB_LOOK:Ldev/flexy/controlcenter/Glass$Look;

.field static final TAB_OUT:F = 6.5f

.field static final TAB_RIM:I = -0x7f000001

.field static final TARGET_IN:F = 8.0f

.field private static final TMP:Landroid/graphics/RectF;

.field private static final TMP2:Landroid/graphics/RectF;

.field static final TOP_ZONE:F = 60.0f

.field static final TOUCH_R:F = 22.0f

.field private static addA:F

.field private static addDown:Z

.field private static badgeDown:Z

.field private static badgeInBody:Z

.field private static badgeOutFrom:F

.field private static badgeScale:F

.field private static density:F

.field private static downX:F

.field private static downY:F

.field private static enteredAt:J

.field private static fingerX:F

.field private static fingerY:F

.field private static gModule:Ldev/flexy/controlcenter/Module;

.field private static gPlacement:Ldev/flexy/controlcenter/Layout$Placement;

.field private static gesture:I

.field private static grabX:F

.field private static grabY:F

.field private static landingPl:Ldev/flexy/controlcenter/Layout$Placement;

.field private static lastStep:J

.field private static leftAt:J

.field private static lifted:Ldev/flexy/controlcenter/Module;

.field private static liftedPl:Ldev/flexy/controlcenter/Layout$Placement;

.field private static moved:Z

.field private static phase:F

.field private static shadowPt:F

.field private static slop:I

.field private static startBottom:F

.field private static startRight:F

.field private static targetCol:I

.field private static targetRow:I

.field private static tentCol:[I

.field private static tentList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ldev/flexy/controlcenter/Layout$Placement;",
            ">;"
        }
    .end annotation
.end field

.field private static tentRow:[I

.field private static view:Ldev/flexy/controlcenter/CCView;

.field private static wantCol:I

.field private static wantRow:I

.field private static zone:I


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .prologue
    const v6, 0x3f2e147b    # 0.68f

    const/high16 v3, 0x3f000000    # 0.5f

    const v2, 0x3e4ccccd    # 0.2f

    const/4 v5, 0x1

    const/4 v4, -0x1

    .line 130
    invoke-static {}, Ldev/flexy/controlcenter/Glass$Look;->module()Ldev/flexy/controlcenter/Glass$Look;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/EditMode;->BADGE_LOOK:Ldev/flexy/controlcenter/Glass$Look;

    .line 131
    invoke-static {}, Ldev/flexy/controlcenter/Glass$Look;->module()Ldev/flexy/controlcenter/Glass$Look;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/EditMode;->TAB_LOOK:Ldev/flexy/controlcenter/Glass$Look;

    .line 137
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->BADGE_LOOK:Ldev/flexy/controlcenter/Glass$Look;

    const v1, 0x46ffffff

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->surface:I

    .line 138
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->BADGE_LOOK:Ldev/flexy/controlcenter/Glass$Look;

    const/high16 v1, 0x3f400000    # 0.75f

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->rimAlpha:F

    .line 139
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->BADGE_LOOK:Ldev/flexy/controlcenter/Glass$Look;

    const v1, 0x3dcccccd    # 0.1f

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->glowAlpha:F

    .line 140
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->TAB_LOOK:Ldev/flexy/controlcenter/Glass$Look;

    const v1, 0x41ffffff    # 31.999998f

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->surface:I

    .line 141
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->TAB_LOOK:Ldev/flexy/controlcenter/Glass$Look;

    const v1, 0x3f333333    # 0.7f

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->rimAlpha:F

    .line 142
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->TAB_LOOK:Ldev/flexy/controlcenter/Glass$Look;

    iput v2, v0, Ldev/flexy/controlcenter/Glass$Look;->ringAlpha:F

    .line 145
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->BADGE_LOOK:Ldev/flexy/controlcenter/Glass$Look;

    iput v3, v0, Ldev/flexy/controlcenter/Glass$Look;->erase:F

    .line 146
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->BADGE_LOOK:Ldev/flexy/controlcenter/Glass$Look;

    iput v6, v0, Ldev/flexy/controlcenter/Glass$Look;->gain:F

    .line 147
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->TAB_LOOK:Ldev/flexy/controlcenter/Glass$Look;

    iput v3, v0, Ldev/flexy/controlcenter/Glass$Look;->erase:F

    .line 148
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->TAB_LOOK:Ldev/flexy/controlcenter/Glass$Look;

    iput v6, v0, Ldev/flexy/controlcenter/Glass$Look;->gain:F

    .line 171
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/EditMode;->ANIMS:Ljava/util/ArrayList;

    .line 173
    const/16 v0, 0x18

    sput v0, Ldev/flexy/controlcenter/EditMode;->slop:I

    .line 177
    new-instance v0, Ldev/flexy/controlcenter/Glass$Spring;

    const v1, 0x3f6b851f    # 0.92f

    .line 178
    invoke-static {v2}, Ldev/flexy/controlcenter/Style;->stiffness(F)F

    move-result v2

    const v3, 0x3a83126f    # 0.001f

    invoke-direct {v0, v1, v2, v3}, Ldev/flexy/controlcenter/Glass$Spring;-><init>(FFF)V

    sput-object v0, Ldev/flexy/controlcenter/EditMode;->BADGE:Ldev/flexy/controlcenter/Glass$Spring;

    .line 212
    const/high16 v0, 0x40400000    # 3.0f

    sput v0, Ldev/flexy/controlcenter/EditMode;->density:F

    .line 216
    sput v4, Ldev/flexy/controlcenter/EditMode;->targetCol:I

    .line 217
    sput v4, Ldev/flexy/controlcenter/EditMode;->targetRow:I

    .line 218
    const/4 v0, 0x0

    new-array v0, v0, [I

    sput-object v0, Ldev/flexy/controlcenter/EditMode;->tentCol:[I

    .line 219
    const/4 v0, 0x0

    new-array v0, v0, [I

    sput-object v0, Ldev/flexy/controlcenter/EditMode;->tentRow:[I

    .line 221
    sput v4, Ldev/flexy/controlcenter/EditMode;->wantCol:I

    .line 222
    sput v4, Ldev/flexy/controlcenter/EditMode;->wantRow:I

    .line 230
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/EditMode;->TMP:Landroid/graphics/RectF;

    .line 231
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/EditMode;->TMP2:Landroid/graphics/RectF;

    .line 232
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/EditMode;->BOX:Landroid/graphics/RectF;

    .line 233
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/EditMode;->PATH:Landroid/graphics/Path;

    .line 234
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v5}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Ldev/flexy/controlcenter/EditMode;->RIM:Landroid/graphics/Paint;

    .line 235
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v5}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Ldev/flexy/controlcenter/EditMode;->SHADOW:Landroid/graphics/Paint;

    .line 237
    const/4 v0, 0x2

    new-array v0, v0, [F

    sput-object v0, Ldev/flexy/controlcenter/EditMode;->PT:[F

    .line 238
    const/16 v0, 0x20

    new-array v0, v0, [Z

    sput-object v0, Ldev/flexy/controlcenter/EditMode;->OCC:[Z

    .line 239
    new-instance v0, Ldev/flexy/controlcenter/EditMode$Hit;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ldev/flexy/controlcenter/EditMode$Hit;-><init>(Ldev/flexy/controlcenter/EditMode$1;)V

    sput-object v0, Ldev/flexy/controlcenter/EditMode;->HIT:Ldev/flexy/controlcenter/EditMode$Hit;

    .line 242
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->RIM:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 693
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v5}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Ldev/flexy/controlcenter/EditMode;->RING:Landroid/graphics/Paint;

    .line 695
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/EditMode;->RING_PATH:Landroid/graphics/Path;

    .line 696
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/EditMode;->RING_BOX:Landroid/graphics/RectF;

    .line 698
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/EditMode;->CUT:Landroid/graphics/Path;

    .line 701
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->RING:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1092
    invoke-static {}, Ldev/flexy/controlcenter/EditMode$$Lambda$8;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/EditMode;->LIFT_RUN:Ljava/lang/Runnable;

    .line 1159
    invoke-static {}, Ldev/flexy/controlcenter/EditMode$$Lambda$9;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/EditMode;->SETTLE_RUN:Ljava/lang/Runnable;

    .line 1218
    invoke-static {}, Ldev/flexy/controlcenter/EditMode$$Lambda$10;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/EditMode;->EDGE_RUN:Ljava/lang/Runnable;

    .line 1639
    invoke-static {}, Ldev/flexy/controlcenter/EditMode$$Lambda$11;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/EditMode;->EXIT_RUN:Ljava/lang/Runnable;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 245
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 246
    return-void
.end method

.method static add(Ldev/flexy/controlcenter/CCView;Ljava/lang/String;II)V
    .registers 14

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 1479
    :try_start_2
    invoke-static {p1}, Ldev/flexy/controlcenter/Modules;->info(Ljava/lang/String;)Ldev/flexy/controlcenter/Modules$Info;

    move-result-object v2

    if-nez v2, :cond_9

    .line 1513
    :cond_8
    :goto_8
    return-void

    .line 1480
    :cond_9
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->layout()Ldev/flexy/controlcenter/Layout;

    move-result-object v9

    .line 1481
    const/4 v2, 0x0

    invoke-virtual {v9}, Ldev/flexy/controlcenter/Layout;->pageCount()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->page()I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 1482
    invoke-virtual {v9}, Ldev/flexy/controlcenter/Layout;->pageCount()I

    move-result v2

    if-lez v2, :cond_a8

    invoke-virtual {v9, v6, p2, p3}, Ldev/flexy/controlcenter/Layout;->firstFree(III)[I

    move-result-object v2

    move-object v8, v2

    .line 1483
    :goto_2b
    if-nez v8, :cond_ab

    move v7, v0

    .line 1484
    :goto_2e
    new-instance v0, Ldev/flexy/controlcenter/Layout$Placement;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v1, p1

    move v4, p2

    move v5, p3

    invoke-direct/range {v0 .. v5}, Ldev/flexy/controlcenter/Layout$Placement;-><init>(Ljava/lang/String;IIII)V

    .line 1485
    if-eqz v7, :cond_ad

    .line 1486
    const/4 v1, 0x4

    if-gt p2, v1, :cond_8

    const/16 v1, 0x8

    if-gt p3, v1, :cond_8

    .line 1491
    :goto_41
    if-eqz v7, :cond_b8

    const/4 v1, -0x1

    .line 1492
    :goto_44
    const/4 v2, 0x1

    new-array v2, v2, [I

    const/4 v3, 0x0

    aput v6, v2, v3

    .line 1493
    invoke-static {v1, v9, v2, v0}, Ldev/flexy/controlcenter/EditMode$$Lambda$7;->lambdaFactory$(ILdev/flexy/controlcenter/Layout;[ILdev/flexy/controlcenter/Layout$Placement;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-static {p0, v1}, Ldev/flexy/controlcenter/EditMode;->commit(Ldev/flexy/controlcenter/CCView;Ljava/lang/Runnable;)V

    .line 1499
    const/4 v1, 0x0

    aget v1, v2, v1

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->page()I

    move-result v3

    if-eq v1, v3, :cond_61

    const/4 v1, 0x0

    aget v1, v2, v1

    const/4 v3, 0x1

    invoke-virtual {p0, v1, v3}, Ldev/flexy/controlcenter/CCView;->goToPage(IZ)V

    .line 1500
    :cond_61
    const/4 v1, 0x0

    aget v1, v2, v1

    invoke-static {p0, v1, v0}, Ldev/flexy/controlcenter/EditMode;->moduleFor(Ldev/flexy/controlcenter/CCView;ILdev/flexy/controlcenter/Layout$Placement;)Ldev/flexy/controlcenter/Module;

    move-result-object v0

    .line 1501
    if-eqz v0, :cond_87

    .line 1502
    invoke-static {v0}, Ldev/flexy/controlcenter/EditMode;->anim(Ldev/flexy/controlcenter/Module;)Ldev/flexy/controlcenter/EditMode$Anim;

    move-result-object v1

    .line 1503
    iget-object v2, v1, Ldev/flexy/controlcenter/EditMode$Anim;->scale:Ldev/flexy/controlcenter/Glass$Spring;

    const v3, 0x3f19999a    # 0.6f

    invoke-virtual {v2, v3}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 1504
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    const-wide/16 v4, 0xb4

    add-long/2addr v2, v4

    iput-wide v2, v1, Ldev/flexy/controlcenter/EditMode$Anim;->appearAt:J

    .line 1505
    const v1, 0x3f19999a    # 0.6f

    iput v1, v0, Ldev/flexy/controlcenter/Module;->editScale:F

    .line 1506
    const/4 v1, 0x0

    iput v1, v0, Ldev/flexy/controlcenter/Module;->editAlpha:F

    .line 1508
    :cond_87
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->saveLayout()V

    .line 1509
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->invalidateSoon()V
    :try_end_8d
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_8d} :catch_8f

    goto/16 :goto_8

    .line 1510
    :catch_8f
    move-exception v0

    .line 1511
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "edit: add "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto/16 :goto_8

    .line 1482
    :cond_a8
    const/4 v2, 0x0

    move-object v8, v2

    goto :goto_2b

    :cond_ab
    move v7, v1

    .line 1483
    goto :goto_2e

    .line 1488
    :cond_ad
    const/4 v1, 0x0

    :try_start_ae
    aget v1, v8, v1

    iput v1, v0, Ldev/flexy/controlcenter/Layout$Placement;->col:I

    .line 1489
    const/4 v1, 0x1

    aget v1, v8, v1

    iput v1, v0, Ldev/flexy/controlcenter/Layout$Placement;->row:I
    :try_end_b7
    .catch Ljava/lang/Throwable; {:try_start_ae .. :try_end_b7} :catch_8f

    goto :goto_41

    :cond_b8
    move v1, v6

    .line 1491
    goto :goto_44
.end method

.method private static addRect(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;)Landroid/graphics/RectF;
    .registers 10

    .prologue
    const/high16 v7, 0x41100000    # 9.0f

    const/high16 v6, 0x40000000    # 2.0f

    .line 862
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v1

    .line 863
    const/high16 v0, 0x41700000    # 15.0f

    const/16 v2, 0x258

    const/4 v3, -0x1

    invoke-virtual {p0, v0, v2, v3}, Ldev/flexy/controlcenter/CCView;->text(FII)Landroid/text/TextPaint;

    move-result-object v0

    sget-object v2, Ldev/flexy/controlcenter/FeatureEdit$T;->ADD:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v0

    .line 864
    const/high16 v2, 0x41800000    # 16.0f

    mul-float/2addr v2, v1

    const/high16 v3, 0x40c00000    # 6.0f

    mul-float/2addr v3, v1

    add-float/2addr v2, v3

    add-float/2addr v2, v0

    .line 865
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->screenWidth()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v1

    div-float/2addr v0, v6

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/CCView;->sx(F)F

    move-result v3

    .line 866
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->tablet()Z

    move-result v0

    if-eqz v0, :cond_48

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gridBottom()F

    move-result v0

    const/high16 v4, 0x42440000    # 49.0f

    mul-float/2addr v4, v1

    add-float/2addr v0, v4

    .line 868
    :goto_38
    div-float v4, v2, v6

    sub-float v4, v3, v4

    mul-float v5, v7, v1

    sub-float v5, v0, v5

    div-float/2addr v2, v6

    add-float/2addr v2, v3

    mul-float/2addr v1, v7

    add-float/2addr v0, v1

    invoke-virtual {p1, v4, v5, v2, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 869
    return-object p1

    .line 867
    :cond_48
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->screenHeight()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v1

    const/high16 v4, 0x42850000    # 66.5f

    sub-float/2addr v0, v4

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v0

    goto :goto_38
.end method

.method private static anim(Ldev/flexy/controlcenter/Module;)Ldev/flexy/controlcenter/EditMode$Anim;
    .registers 3

    .prologue
    .line 1587
    const/4 v0, 0x0

    move v1, v0

    :goto_2
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->ANIMS:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v1, v0, :cond_23

    .line 1588
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->ANIMS:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/EditMode$Anim;

    iget-object v0, v0, Ldev/flexy/controlcenter/EditMode$Anim;->m:Ldev/flexy/controlcenter/Module;

    if-ne v0, p0, :cond_1f

    sget-object v0, Ldev/flexy/controlcenter/EditMode;->ANIMS:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/EditMode$Anim;

    .line 1592
    :goto_1e
    return-object v0

    .line 1587
    :cond_1f
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_2

    .line 1590
    :cond_23
    new-instance v0, Ldev/flexy/controlcenter/EditMode$Anim;

    invoke-direct {v0, p0}, Ldev/flexy/controlcenter/EditMode$Anim;-><init>(Ldev/flexy/controlcenter/Module;)V

    .line 1591
    sget-object v1, Ldev/flexy/controlcenter/EditMode;->ANIMS:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1e
.end method

.method private static animating(Ldev/flexy/controlcenter/Module;)Z
    .registers 4

    .prologue
    const/4 v2, 0x0

    .line 967
    move v1, v2

    :goto_2
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->ANIMS:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v1, v0, :cond_17

    .line 968
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->ANIMS:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/EditMode$Anim;

    iget-object v0, v0, Ldev/flexy/controlcenter/EditMode$Anim;->m:Ldev/flexy/controlcenter/Module;

    if-ne v0, p0, :cond_18

    const/4 v2, 0x1

    .line 970
    :cond_17
    return v2

    .line 967
    :cond_18
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_2
.end method

.method private static badgeCenter(Landroid/graphics/RectF;FF[F)V
    .registers 7

    .prologue
    .line 763
    const v0, 0x3e95f61a

    mul-float/2addr v0, p1

    const v1, 0x3f3504f3

    mul-float/2addr v1, p2

    sub-float/2addr v0, v1

    .line 764
    const/4 v1, 0x0

    iget v2, p0, Landroid/graphics/RectF;->left:F

    add-float/2addr v2, v0

    aput v2, p3, v1

    .line 765
    const/4 v1, 0x1

    iget v2, p0, Landroid/graphics/RectF;->top:F

    add-float/2addr v0, v2

    aput v0, p3, v1

    .line 766
    return-void
.end method

.method private static badgeDisc(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;FFZ)F
    .registers 8

    .prologue
    .line 770
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v0

    .line 772
    const/high16 v1, 0x40400000    # 3.0f

    mul-float/2addr v1, v0

    sget-object v2, Ldev/flexy/controlcenter/EditMode;->PT:[F

    invoke-static {p1, p2, v1, v2}, Ldev/flexy/controlcenter/EditMode;->badgeCenter(Landroid/graphics/RectF;FF[F)V

    .line 773
    const v1, 0x41d26666    # 26.3f

    mul-float/2addr v0, v1

    mul-float v1, v0, p3

    if-eqz p4, :cond_19

    const v0, 0x3f666666    # 0.9f

    :goto_17
    mul-float/2addr v0, v1

    return v0

    :cond_19
    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_17
.end method

.method private static badgeScaleNow()F
    .registers 6

    .prologue
    .line 534
    sget v0, Ldev/flexy/controlcenter/EditMode;->badgeScale:F

    .line 535
    invoke-static {}, Ldev/flexy/controlcenter/EditGallery;->sheetProgress()F

    move-result v1

    .line 536
    const/4 v2, 0x0

    cmpl-float v2, v1, v2

    if-lez v2, :cond_22

    .line 537
    const v2, 0x3f333333    # 0.7f

    div-float/2addr v1, v2

    invoke-static {v1}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v1

    .line 538
    const/high16 v2, 0x3f800000    # 1.0f

    mul-float v3, v1, v1

    const/high16 v4, 0x40400000    # 3.0f

    const/high16 v5, 0x40000000    # 2.0f

    mul-float/2addr v1, v5

    sub-float v1, v4, v1

    mul-float/2addr v1, v3

    sub-float v1, v2, v1

    mul-float/2addr v0, v1

    .line 540
    :cond_22
    return v0
.end method

.method static changed(Ldev/flexy/controlcenter/CCView;Z)V
    .registers 12

    .prologue
    const/4 v1, 0x1

    const/4 v3, 0x0

    const/4 v9, 0x0

    const/4 v8, 0x0

    .line 315
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    .line 316
    if-eqz p1, :cond_49

    .line 318
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->BADGE:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v0, v9}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 319
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->BADGE:Ldev/flexy/controlcenter/Glass$Spring;

    const/high16 v2, 0x3f800000    # 1.0f

    const v6, 0x3e4ccccd    # 0.2f

    const v7, 0x3f6b851f    # 0.92f

    invoke-virtual {v0, v2, v6, v7}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 320
    sput v9, Ldev/flexy/controlcenter/EditMode;->badgeScale:F

    .line 321
    sput-wide v4, Ldev/flexy/controlcenter/EditMode;->enteredAt:J

    .line 322
    sput v9, Ldev/flexy/controlcenter/EditMode;->addA:F

    .line 324
    invoke-static {}, Ldev/flexy/controlcenter/EditGallery;->forgetScroll()V

    .line 329
    :goto_25
    if-eqz p1, :cond_50

    .line 330
    sput-object p0, Ldev/flexy/controlcenter/EditMode;->view:Ldev/flexy/controlcenter/CCView;

    .line 332
    :try_start_29
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v0

    sput v0, Ldev/flexy/controlcenter/EditMode;->slop:I

    .line 333
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    sput v0, Ldev/flexy/controlcenter/EditMode;->density:F
    :try_end_43
    .catch Ljava/lang/Throwable; {:try_start_29 .. :try_end_43} :catch_121

    .line 336
    :goto_43
    sput-object v8, Ldev/flexy/controlcenter/EditMode;->landingPl:Ldev/flexy/controlcenter/Layout$Placement;

    .line 337
    invoke-static {p0}, Ldev/flexy/controlcenter/EditMode;->resetGesture(Ldev/flexy/controlcenter/CCView;)V

    .line 387
    :cond_48
    :goto_48
    return-void

    .line 326
    :cond_49
    sget v0, Ldev/flexy/controlcenter/EditMode;->badgeScale:F

    sput v0, Ldev/flexy/controlcenter/EditMode;->badgeOutFrom:F

    .line 327
    sput-wide v4, Ldev/flexy/controlcenter/EditMode;->leftAt:J

    goto :goto_25

    .line 341
    :cond_50
    :try_start_50
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->LIFT_RUN:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/CCView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 342
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->EDGE_RUN:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/CCView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 343
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->SETTLE_RUN:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/CCView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 344
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->EXIT_RUN:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/CCView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 347
    invoke-static {}, Ldev/flexy/controlcenter/EditSearch;->hide()V

    .line 348
    invoke-static {p0}, Ldev/flexy/controlcenter/EditGallery;->dismiss(Ldev/flexy/controlcenter/CCView;)V
    :try_end_6a
    .catch Ljava/lang/Throwable; {:try_start_50 .. :try_end_6a} :catch_9f

    .line 353
    :goto_6a
    :try_start_6a
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->lifted:Ldev/flexy/controlcenter/Module;

    if-eqz v0, :cond_71

    invoke-static {p0}, Ldev/flexy/controlcenter/EditMode;->drop(Ldev/flexy/controlcenter/CCView;)V

    .line 354
    :cond_71
    invoke-static {}, Ldev/flexy/controlcenter/EditSearch;->hide()V

    .line 356
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    move v2, v3

    .line 357
    :goto_7a
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->ANIMS:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v2, v0, :cond_a6

    .line 358
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->ANIMS:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/EditMode$Anim;

    iget-object v0, v0, Ldev/flexy/controlcenter/EditMode$Anim;->removing:Ldev/flexy/controlcenter/Layout$Placement;

    if-eqz v0, :cond_9b

    sget-object v0, Ldev/flexy/controlcenter/EditMode;->ANIMS:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/EditMode$Anim;

    iget-object v0, v0, Ldev/flexy/controlcenter/EditMode$Anim;->removing:Ldev/flexy/controlcenter/Layout$Placement;

    invoke-interface {v4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_9b
    .catch Ljava/lang/Throwable; {:try_start_6a .. :try_end_9b} :catch_c0

    .line 357
    :cond_9b
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_7a

    .line 349
    :catch_9f
    move-exception v0

    .line 350
    const-string v2, "edit: leave (gallery)"

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_6a

    .line 360
    :cond_a6
    :try_start_a6
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->ANIMS:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 361
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_af
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_c6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/Layout$Placement;

    const/4 v4, 0x0

    invoke-static {p0, v0, v4}, Ldev/flexy/controlcenter/EditMode;->removeNow(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Layout$Placement;Z)V
    :try_end_bf
    .catch Ljava/lang/Throwable; {:try_start_a6 .. :try_end_bf} :catch_c0

    goto :goto_af

    .line 362
    :catch_c0
    move-exception v0

    .line 363
    const-string v2, "edit: leave (drop)"

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 366
    :cond_c6
    :try_start_c6
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->ANIMS:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 367
    const/4 v0, 0x0

    sput-object v0, Ldev/flexy/controlcenter/EditMode;->landingPl:Ldev/flexy/controlcenter/Layout$Placement;

    .line 368
    invoke-static {p0}, Ldev/flexy/controlcenter/EditMode;->resetGesture(Ldev/flexy/controlcenter/CCView;)V

    .line 370
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->layout()Ldev/flexy/controlcenter/Layout;

    move-result-object v4

    .line 371
    invoke-virtual {v4}, Ldev/flexy/controlcenter/Layout;->pageCount()I

    move-result v0

    add-int/lit8 v2, v0, -0x1

    move v0, v3

    :goto_dc
    if-ltz v2, :cond_f5

    invoke-virtual {v4}, Ldev/flexy/controlcenter/Layout;->pageCount()I

    move-result v3

    if-le v3, v1, :cond_f5

    .line 372
    invoke-virtual {v4, v2}, Ldev/flexy/controlcenter/Layout;->page(I)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_f2

    .line 373
    invoke-virtual {v4, v2}, Ldev/flexy/controlcenter/Layout;->removePage(I)V

    move v0, v1

    .line 371
    :cond_f2
    add-int/lit8 v2, v2, -0x1

    goto :goto_dc

    .line 377
    :cond_f5
    if-eqz v0, :cond_fa

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->relayout()V

    .line 378
    :cond_fa
    invoke-static {p0}, Ldev/flexy/controlcenter/EditMode;->resetModules(Ldev/flexy/controlcenter/CCView;)V

    .line 379
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->saveLayout()V

    .line 381
    invoke-static {v4}, Ldev/flexy/controlcenter/EditTiles;->prune(Ldev/flexy/controlcenter/Layout;)V
    :try_end_103
    .catch Ljava/lang/Throwable; {:try_start_c6 .. :try_end_103} :catch_10b
    .catchall {:try_start_c6 .. :try_end_103} :catchall_119

    .line 385
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->view:Ldev/flexy/controlcenter/CCView;

    if-ne v0, p0, :cond_48

    sput-object v8, Ldev/flexy/controlcenter/EditMode;->view:Ldev/flexy/controlcenter/CCView;

    goto/16 :goto_48

    .line 382
    :catch_10b
    move-exception v0

    .line 383
    :try_start_10c
    const-string v1, "edit: leave"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_111
    .catchall {:try_start_10c .. :try_end_111} :catchall_119

    .line 385
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->view:Ldev/flexy/controlcenter/CCView;

    if-ne v0, p0, :cond_48

    sput-object v8, Ldev/flexy/controlcenter/EditMode;->view:Ldev/flexy/controlcenter/CCView;

    goto/16 :goto_48

    :catchall_119
    move-exception v0

    sget-object v1, Ldev/flexy/controlcenter/EditMode;->view:Ldev/flexy/controlcenter/CCView;

    if-ne v1, p0, :cond_120

    sput-object v8, Ldev/flexy/controlcenter/EditMode;->view:Ldev/flexy/controlcenter/CCView;

    .line 386
    :cond_120
    throw v0

    .line 334
    :catch_121
    move-exception v0

    goto/16 :goto_43
.end method

.method static commit(Ldev/flexy/controlcenter/CCView;Ljava/lang/Runnable;)V
    .registers 16

    .prologue
    .line 1522
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->layout()Ldev/flexy/controlcenter/Layout;

    move-result-object v3

    .line 1523
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 1524
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 1525
    const/4 v0, 0x0

    move v1, v0

    :goto_10
    invoke-virtual {v3}, Ldev/flexy/controlcenter/Layout;->pageCount()I

    move-result v0

    if-ge v1, v0, :cond_61

    .line 1526
    invoke-virtual {v3, v1}, Ldev/flexy/controlcenter/Layout;->page(I)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1e
    :goto_1e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/Layout$Placement;

    .line 1527
    invoke-static {p0, v1, v0}, Ldev/flexy/controlcenter/EditMode;->moduleFor(Ldev/flexy/controlcenter/CCView;ILdev/flexy/controlcenter/Layout$Placement;)Ldev/flexy/controlcenter/Module;

    move-result-object v6

    .line 1528
    if-eqz v6, :cond_1e

    .line 1529
    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1530
    const/4 v0, 0x4

    new-array v0, v0, [F

    const/4 v7, 0x0

    iget-object v8, v6, Ldev/flexy/controlcenter/Module;->bounds:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->left:F

    iget v9, v6, Ldev/flexy/controlcenter/Module;->editDx:F

    add-float/2addr v8, v9

    aput v8, v0, v7

    const/4 v7, 0x1

    iget-object v8, v6, Ldev/flexy/controlcenter/Module;->bounds:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->top:F

    iget v9, v6, Ldev/flexy/controlcenter/Module;->editDy:F

    add-float/2addr v8, v9

    .line 1531
    invoke-virtual {p0, v1}, Ldev/flexy/controlcenter/CCView;->pageOffset(I)F

    move-result v9

    add-float/2addr v8, v9

    aput v8, v0, v7

    const/4 v7, 0x2

    iget v8, v6, Ldev/flexy/controlcenter/Module;->editScale:F

    aput v8, v0, v7

    const/4 v7, 0x3

    iget v6, v6, Ldev/flexy/controlcenter/Module;->editAlpha:F

    aput v6, v0, v7

    .line 1530
    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1e

    .line 1525
    :cond_5d
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_10

    .line 1534
    :cond_61
    sget-object v6, Ldev/flexy/controlcenter/EditMode;->liftedPl:Ldev/flexy/controlcenter/Layout$Placement;

    .line 1535
    sget-object v7, Ldev/flexy/controlcenter/EditMode;->lifted:Ldev/flexy/controlcenter/Module;

    .line 1536
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 1537
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->relayout()V

    .line 1538
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->landscape()Z

    move-result v0

    if-eqz v0, :cond_7d

    .line 1542
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->ANIMS:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 1543
    invoke-static {p0}, Ldev/flexy/controlcenter/EditMode;->resetModules(Ldev/flexy/controlcenter/CCView;)V

    .line 1544
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->invalidateSoon()V

    .line 1582
    :goto_7c
    return-void

    .line 1548
    :cond_7d
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->ANIMS:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v1, v0

    :goto_86
    if-ltz v1, :cond_a9

    .line 1549
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->ANIMS:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/EditMode$Anim;

    .line 1550
    iget-object v2, v0, Ldev/flexy/controlcenter/EditMode$Anim;->m:Ldev/flexy/controlcenter/Module;

    iget v2, v2, Ldev/flexy/controlcenter/Module;->page:I

    invoke-virtual {p0, v2}, Ldev/flexy/controlcenter/CCView;->modules(I)Ljava/util/List;

    move-result-object v2

    iget-object v0, v0, Ldev/flexy/controlcenter/EditMode$Anim;->m:Ldev/flexy/controlcenter/Module;

    invoke-interface {v2, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a5

    sget-object v0, Ldev/flexy/controlcenter/EditMode;->ANIMS:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 1548
    :cond_a5
    add-int/lit8 v0, v1, -0x1

    move v1, v0

    goto :goto_86

    .line 1552
    :cond_a9
    const/4 v0, 0x0

    move v2, v0

    :goto_ab
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v2, v0, :cond_151

    .line 1553
    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/Layout$Placement;

    .line 1554
    invoke-static {v3, v0}, Ldev/flexy/controlcenter/EditMode;->pageOf(Ldev/flexy/controlcenter/Layout;Ldev/flexy/controlcenter/Layout$Placement;)I

    move-result v8

    .line 1555
    if-gez v8, :cond_c1

    .line 1552
    :cond_bd
    :goto_bd
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_ab

    .line 1556
    :cond_c1
    invoke-static {p0, v8, v0}, Ldev/flexy/controlcenter/EditMode;->moduleFor(Ldev/flexy/controlcenter/CCView;ILdev/flexy/controlcenter/Layout$Placement;)Ldev/flexy/controlcenter/Module;

    move-result-object v9

    .line 1557
    if-eqz v9, :cond_bd

    .line 1558
    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [F

    .line 1559
    const/4 v10, 0x0

    aget v10, v1, v10

    iget-object v11, v9, Ldev/flexy/controlcenter/Module;->bounds:Landroid/graphics/RectF;

    iget v11, v11, Landroid/graphics/RectF;->left:F

    sub-float/2addr v10, v11

    .line 1560
    const/4 v11, 0x1

    aget v11, v1, v11

    invoke-virtual {p0, v8}, Ldev/flexy/controlcenter/CCView;->pageOffset(I)F

    move-result v8

    sub-float v8, v11, v8

    iget-object v11, v9, Ldev/flexy/controlcenter/Module;->bounds:Landroid/graphics/RectF;

    iget v11, v11, Landroid/graphics/RectF;->top:F

    sub-float/2addr v8, v11

    .line 1561
    invoke-static {v9}, Ldev/flexy/controlcenter/EditMode;->anim(Ldev/flexy/controlcenter/Module;)Ldev/flexy/controlcenter/EditMode$Anim;

    move-result-object v11

    .line 1562
    iget-object v12, v11, Ldev/flexy/controlcenter/EditMode$Anim;->dx:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v12, v10}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 1563
    iget-object v12, v11, Ldev/flexy/controlcenter/EditMode$Anim;->dy:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v12, v8}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 1564
    iget-object v12, v11, Ldev/flexy/controlcenter/EditMode$Anim;->scale:Ldev/flexy/controlcenter/Glass$Spring;

    const/4 v13, 0x2

    aget v13, v1, v13

    invoke-virtual {v12, v13}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 1565
    iput v10, v9, Ldev/flexy/controlcenter/Module;->editDx:F

    .line 1566
    iput v8, v9, Ldev/flexy/controlcenter/Module;->editDy:F

    .line 1567
    const/4 v8, 0x2

    aget v8, v1, v8

    iput v8, v9, Ldev/flexy/controlcenter/Module;->editScale:F

    .line 1568
    const/4 v8, 0x3

    aget v8, v1, v8

    iput v8, v9, Ldev/flexy/controlcenter/Module;->editAlpha:F

    .line 1569
    if-ne v0, v6, :cond_11e

    if-eqz v7, :cond_11e

    .line 1571
    sput-object v9, Ldev/flexy/controlcenter/EditMode;->lifted:Ldev/flexy/controlcenter/Module;

    .line 1572
    const/4 v0, 0x1

    iput-boolean v0, v11, Ldev/flexy/controlcenter/EditMode$Anim;->follow:Z

    .line 1573
    iget-object v0, v11, Ldev/flexy/controlcenter/EditMode$Anim;->scale:Ldev/flexy/controlcenter/Glass$Spring;

    const v1, 0x3f866666    # 1.05f

    const/high16 v8, 0x3e800000    # 0.25f

    const v9, 0x3f4ccccd    # 0.8f

    invoke-virtual {v0, v1, v8, v9}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    goto :goto_bd

    .line 1575
    :cond_11e
    const/4 v0, 0x0

    iput-boolean v0, v11, Ldev/flexy/controlcenter/EditMode$Anim;->follow:Z

    .line 1576
    iget-object v0, v11, Ldev/flexy/controlcenter/EditMode$Anim;->dx:Ldev/flexy/controlcenter/Glass$Spring;

    const/4 v8, 0x0

    const v9, 0x3ec28f5c    # 0.38f

    const v10, 0x3f4ccccd    # 0.8f

    invoke-virtual {v0, v8, v9, v10}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 1577
    iget-object v0, v11, Ldev/flexy/controlcenter/EditMode$Anim;->dy:Ldev/flexy/controlcenter/Glass$Spring;

    const/4 v8, 0x0

    const v9, 0x3ec28f5c    # 0.38f

    const v10, 0x3f4ccccd    # 0.8f

    invoke-virtual {v0, v8, v9, v10}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 1578
    const/4 v0, 0x2

    aget v0, v1, v0

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_bd

    iget-object v0, v11, Ldev/flexy/controlcenter/EditMode$Anim;->scale:Ldev/flexy/controlcenter/Glass$Spring;

    const/high16 v1, 0x3f800000    # 1.0f

    const v8, 0x3eb33333    # 0.35f

    const v9, 0x3f333333    # 0.7f

    invoke-virtual {v0, v1, v8, v9}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    goto/16 :goto_bd

    .line 1581
    :cond_151
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->invalidateSoon()V

    goto/16 :goto_7c
.end method

.method private static dist(FF[F)F
    .registers 7

    .prologue
    .line 963
    const/4 v0, 0x0

    aget v0, p2, v0

    sub-float v0, p0, v0

    float-to-double v0, v0

    const/4 v2, 0x1

    aget v2, p2, v2

    sub-float v2, p1, v2

    float-to-double v2, v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v0

    double-to-float v0, v0

    return v0
.end method

.method private static dragMove(Ldev/flexy/controlcenter/CCView;FF)V
    .registers 10

    .prologue
    const/4 v0, 0x0

    .line 1125
    sget-object v1, Ldev/flexy/controlcenter/EditMode;->lifted:Ldev/flexy/controlcenter/Module;

    .line 1126
    if-nez v1, :cond_6

    .line 1157
    :cond_5
    :goto_5
    return-void

    .line 1128
    :cond_6
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->u()F

    move-result v2

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gap()F

    move-result v3

    add-float/2addr v2, v3

    .line 1129
    iget-object v3, v1, Ldev/flexy/controlcenter/Module;->bounds:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    sget v4, Ldev/flexy/controlcenter/EditMode;->fingerX:F

    sget v5, Ldev/flexy/controlcenter/EditMode;->grabX:F

    sub-float/2addr v4, v5

    iget-object v5, v1, Ldev/flexy/controlcenter/Module;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->centerX()F

    move-result v5

    sub-float/2addr v4, v5

    add-float/2addr v3, v4

    .line 1130
    iget-object v4, v1, Ldev/flexy/controlcenter/Module;->bounds:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    sget v5, Ldev/flexy/controlcenter/EditMode;->fingerY:F

    sget v6, Ldev/flexy/controlcenter/EditMode;->grabY:F

    sub-float/2addr v5, v6

    iget v6, v1, Ldev/flexy/controlcenter/Module;->page:I

    invoke-virtual {p0, v6}, Ldev/flexy/controlcenter/CCView;->pageOffset(I)F

    move-result v6

    sub-float/2addr v5, v6

    iget-object v1, v1, Ldev/flexy/controlcenter/Module;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    sub-float v1, v5, v1

    add-float/2addr v1, v4

    .line 1131
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gridLeft()F

    move-result v4

    sub-float/2addr v3, v4

    div-float/2addr v3, v2

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 1132
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gridTop()F

    move-result v4

    sub-float/2addr v1, v4

    div-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 1133
    sget-object v2, Ldev/flexy/controlcenter/EditMode;->liftedPl:Ldev/flexy/controlcenter/Layout$Placement;

    iget v2, v2, Ldev/flexy/controlcenter/Layout$Placement;->w:I

    rsub-int/lit8 v2, v2, 0x4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 1134
    sget-object v3, Ldev/flexy/controlcenter/EditMode;->liftedPl:Ldev/flexy/controlcenter/Layout$Placement;

    iget v3, v3, Ldev/flexy/controlcenter/Layout$Placement;->h:I

    rsub-int/lit8 v3, v3, 0x8

    invoke-static {v3, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 1135
    sget v3, Ldev/flexy/controlcenter/EditMode;->wantCol:I

    if-ne v2, v3, :cond_71

    sget v3, Ldev/flexy/controlcenter/EditMode;->wantRow:I

    if-eq v1, v3, :cond_81

    .line 1136
    :cond_71
    sput v2, Ldev/flexy/controlcenter/EditMode;->wantCol:I

    .line 1137
    sput v1, Ldev/flexy/controlcenter/EditMode;->wantRow:I

    .line 1138
    sget-object v1, Ldev/flexy/controlcenter/EditMode;->SETTLE_RUN:Ljava/lang/Runnable;

    invoke-virtual {p0, v1}, Ldev/flexy/controlcenter/CCView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 1139
    sget-object v1, Ldev/flexy/controlcenter/EditMode;->SETTLE_RUN:Ljava/lang/Runnable;

    const-wide/16 v2, 0x6e

    invoke-virtual {p0, v1, v2, v3}, Ldev/flexy/controlcenter/CCView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1142
    :cond_81
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v1

    .line 1144
    const/high16 v2, 0x42700000    # 60.0f

    invoke-virtual {p0, v2}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v2

    cmpg-float v2, p2, v2

    if-gez v2, :cond_aa

    .line 1145
    const/4 v0, -0x1

    .line 1152
    :cond_90
    :goto_90
    sget v1, Ldev/flexy/controlcenter/EditMode;->zone:I

    if-eq v0, v1, :cond_5

    .line 1153
    sput v0, Ldev/flexy/controlcenter/EditMode;->zone:I

    .line 1154
    sget-object v1, Ldev/flexy/controlcenter/EditMode;->EDGE_RUN:Ljava/lang/Runnable;

    invoke-virtual {p0, v1}, Ldev/flexy/controlcenter/CCView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 1155
    if-eqz v0, :cond_5

    sget-object v2, Ldev/flexy/controlcenter/EditMode;->EDGE_RUN:Ljava/lang/Runnable;

    const/16 v1, 0x64

    if-lt v0, v1, :cond_c7

    const-wide/16 v0, 0x15e

    :goto_a5
    invoke-virtual {p0, v2, v0, v1}, Ldev/flexy/controlcenter/CCView;->postDelayed(Ljava/lang/Runnable;J)Z

    goto/16 :goto_5

    .line 1146
    :cond_aa
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->screenHeight()I

    move-result v2

    int-to-float v2, v2

    div-float v1, v2, v1

    const/high16 v2, 0x42800000    # 64.0f

    sub-float/2addr v1, v2

    invoke-virtual {p0, v1}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v1

    cmpl-float v1, p2, v1

    if-lez v1, :cond_be

    .line 1147
    const/4 v0, 0x1

    goto :goto_90

    .line 1149
    :cond_be
    invoke-virtual {p0, p1, p2}, Ldev/flexy/controlcenter/CCView;->pageColumnAt(FF)I

    move-result v1

    .line 1150
    if-ltz v1, :cond_90

    add-int/lit8 v0, v1, 0x64

    goto :goto_90

    .line 1155
    :cond_c7
    const-wide/16 v0, 0x226

    goto :goto_a5
.end method

.method private static drawBadge(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;FFFZ)V
    .registers 16

    .prologue
    .line 778
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v8

    .line 779
    invoke-static {p1, p2, p3, p4, p6}, Ldev/flexy/controlcenter/EditMode;->badgeDisc(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;FFZ)F

    move-result v0

    .line 780
    const/high16 v1, 0x3f000000    # 0.5f

    cmpg-float v1, v0, v1

    if-gtz v1, :cond_f

    .line 787
    :goto_e
    return-void

    .line 781
    :cond_f
    sget-object v1, Ldev/flexy/controlcenter/EditMode;->BOX:Landroid/graphics/RectF;

    sget-object v2, Ldev/flexy/controlcenter/EditMode;->PT:[F

    const/4 v3, 0x0

    aget v2, v2, v3

    const/high16 v3, 0x40000000    # 2.0f

    div-float v3, v0, v3

    sub-float/2addr v2, v3

    sget-object v3, Ldev/flexy/controlcenter/EditMode;->PT:[F

    const/4 v4, 0x1

    aget v3, v3, v4

    const/high16 v4, 0x40000000    # 2.0f

    div-float v4, v0, v4

    sub-float/2addr v3, v4

    sget-object v4, Ldev/flexy/controlcenter/EditMode;->PT:[F

    const/4 v5, 0x0

    aget v4, v4, v5

    const/high16 v5, 0x40000000    # 2.0f

    div-float v5, v0, v5

    add-float/2addr v4, v5

    sget-object v5, Ldev/flexy/controlcenter/EditMode;->PT:[F

    const/4 v6, 0x1

    aget v5, v5, v6

    const/high16 v6, 0x40000000    # 2.0f

    div-float v6, v0, v6

    add-float/2addr v5, v6

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 782
    sget-object v2, Ldev/flexy/controlcenter/EditMode;->BADGE_LOOK:Ldev/flexy/controlcenter/Glass$Look;

    sget-object v3, Ldev/flexy/controlcenter/EditMode;->BOX:Landroid/graphics/RectF;

    const/high16 v1, 0x40000000    # 2.0f

    div-float v4, v0, v1

    const/4 v5, 0x0

    const/4 v7, 0x0

    move-object v0, p1

    move-object v1, p0

    move v6, p5

    invoke-virtual/range {v0 .. v7}, Ldev/flexy/controlcenter/CCView;->glass(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FZFLdev/flexy/controlcenter/Glass$Press;)V

    .line 783
    const v0, 0x41366666    # 11.4f

    mul-float/2addr v0, v8

    mul-float/2addr v0, p4

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    .line 784
    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr v1, v8

    mul-float/2addr v1, p4

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    .line 785
    sget-object v2, Ldev/flexy/controlcenter/EditMode;->TMP:Landroid/graphics/RectF;

    sget-object v3, Ldev/flexy/controlcenter/EditMode;->PT:[F

    const/4 v4, 0x0

    aget v3, v3, v4

    sub-float/2addr v3, v0

    sget-object v4, Ldev/flexy/controlcenter/EditMode;->PT:[F

    const/4 v5, 0x1

    aget v4, v4, v5

    sub-float/2addr v4, v1

    sget-object v5, Ldev/flexy/controlcenter/EditMode;->PT:[F

    const/4 v6, 0x0

    aget v5, v5, v6

    add-float/2addr v0, v5

    sget-object v5, Ldev/flexy/controlcenter/EditMode;->PT:[F

    const/4 v6, 0x1

    aget v5, v5, v6

    add-float/2addr v5, v1

    invoke-virtual {v2, v3, v4, v0, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 786
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->TMP:Landroid/graphics/RectF;

    const/4 v2, -0x1

    invoke-static {v2, p5}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v2

    invoke-virtual {p1, v2}, Ldev/flexy/controlcenter/CCView;->flat(I)Landroid/graphics/Paint;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v1, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    goto :goto_e
.end method

.method private static drawDecor(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;F)V
    .registers 18

    .prologue
    .line 653
    move-object/from16 v0, p2

    iget-boolean v1, v0, Ldev/flexy/controlcenter/Module;->hidden:Z

    if-eqz v1, :cond_7

    .line 677
    :cond_6
    :goto_6
    return-void

    .line 654
    :cond_7
    move-object/from16 v0, p2

    iget v1, v0, Ldev/flexy/controlcenter/Module;->editAlpha:F

    mul-float v1, v1, p3

    move-object/from16 v0, p2

    iget v2, v0, Ldev/flexy/controlcenter/Module;->panelAlpha:F

    mul-float v5, v1, v2

    .line 655
    const v1, 0x3a83126f    # 0.001f

    cmpg-float v1, v5, v1

    if-lez v1, :cond_6

    .line 656
    move-object/from16 v0, p2

    iget-object v1, v0, Ldev/flexy/controlcenter/Module;->shape:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_b4

    move-object/from16 v0, p2

    iget-object v3, v0, Ldev/flexy/controlcenter/Module;->bounds:Landroid/graphics/RectF;

    .line 657
    :goto_28
    move-object/from16 v0, p2

    invoke-virtual {v0, p1, v3}, Ldev/flexy/controlcenter/Module;->radius(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;)F

    move-result v4

    .line 658
    move-object/from16 v0, p2

    iget v13, v0, Ldev/flexy/controlcenter/Module;->editScale:F

    .line 659
    sget-boolean v1, Ldev/flexy/controlcenter/EditMode;->badgeDown:Z

    if-eqz v1, :cond_ba

    sget-object v1, Ldev/flexy/controlcenter/EditMode;->gModule:Ldev/flexy/controlcenter/Module;

    move-object/from16 v0, p2

    if-ne v1, v0, :cond_ba

    const/4 v12, 0x1

    .line 662
    :goto_3d
    invoke-static {}, Ldev/flexy/controlcenter/EditMode;->badgeScaleNow()F

    move-result v1

    mul-float v10, v13, v1

    .line 663
    move/from16 v0, p3

    invoke-static {p1, v0}, Ldev/flexy/controlcenter/EditMode;->ownAlpha(Ldev/flexy/controlcenter/CCView;F)F

    move-result v1

    move-object/from16 v0, p2

    iget v2, v0, Ldev/flexy/controlcenter/Module;->editAlpha:F

    mul-float/2addr v1, v2

    move-object/from16 v0, p2

    iget v2, v0, Ldev/flexy/controlcenter/Module;->panelAlpha:F

    mul-float v11, v1, v2

    .line 664
    invoke-static {p1, v3, v4, v10, v12}, Ldev/flexy/controlcenter/EditMode;->badgeDisc(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;FFZ)F

    move-result v1

    .line 665
    const/high16 v2, 0x3f000000    # 0.5f

    cmpl-float v2, v1, v2

    if-lez v2, :cond_bc

    .line 666
    invoke-virtual {p0}, Landroid/graphics/Canvas;->save()I

    move-result v7

    .line 667
    sget-object v2, Ldev/flexy/controlcenter/EditMode;->CUT:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->rewind()V

    .line 668
    sget-object v2, Ldev/flexy/controlcenter/EditMode;->CUT:Landroid/graphics/Path;

    sget-object v6, Ldev/flexy/controlcenter/EditMode;->PT:[F

    const/4 v8, 0x0

    aget v6, v6, v8

    sget-object v8, Ldev/flexy/controlcenter/EditMode;->PT:[F

    const/4 v9, 0x1

    aget v8, v8, v9

    const/high16 v9, 0x40000000    # 2.0f

    div-float/2addr v1, v9

    sget-object v9, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v2, v6, v8, v1, v9}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 669
    sget-object v1, Ldev/flexy/controlcenter/EditMode;->CUT:Landroid/graphics/Path;

    invoke-virtual {p0, v1}, Landroid/graphics/Canvas;->clipOutPath(Landroid/graphics/Path;)Z

    .line 670
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->editPulse()F

    move-result v6

    move-object v1, p0

    move-object v2, p1

    invoke-static/range {v1 .. v6}, Ldev/flexy/controlcenter/EditMode;->drawRing(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;FFF)V

    .line 671
    invoke-virtual {p0, v7}, Landroid/graphics/Canvas;->restoreToCount(I)V

    move-object v6, p0

    move-object v7, p1

    move-object v8, v3

    move v9, v4

    .line 672
    invoke-static/range {v6 .. v12}, Ldev/flexy/controlcenter/EditMode;->drawBadge(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;FFFZ)V

    .line 676
    :goto_93
    move-object/from16 v0, p2

    iget-object v1, v0, Ldev/flexy/controlcenter/Module;->info:Ldev/flexy/controlcenter/Modules$Info;

    invoke-static {v1}, Ldev/flexy/controlcenter/EditMode;->hasTab(Ldev/flexy/controlcenter/Modules$Info;)Z

    move-result v1

    if-eqz v1, :cond_6

    sget v1, Ldev/flexy/controlcenter/EditMode;->gesture:I

    const/4 v2, 0x3

    if-ne v1, v2, :cond_c6

    sget-object v1, Ldev/flexy/controlcenter/EditMode;->gModule:Ldev/flexy/controlcenter/Module;

    move-object/from16 v0, p2

    if-ne v1, v0, :cond_c6

    const/4 v12, 0x1

    :goto_a9
    move-object v6, p0

    move-object v7, p1

    move-object v8, v3

    move v9, v4

    move v10, v13

    move v11, v5

    invoke-static/range {v6 .. v12}, Ldev/flexy/controlcenter/EditMode;->drawTab(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;FFFZ)V

    goto/16 :goto_6

    .line 656
    :cond_b4
    move-object/from16 v0, p2

    iget-object v3, v0, Ldev/flexy/controlcenter/Module;->shape:Landroid/graphics/RectF;

    goto/16 :goto_28

    .line 659
    :cond_ba
    const/4 v12, 0x0

    goto :goto_3d

    .line 674
    :cond_bc
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->editPulse()F

    move-result v6

    move-object v1, p0

    move-object v2, p1

    invoke-static/range {v1 .. v6}, Ldev/flexy/controlcenter/EditMode;->drawRing(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;FFF)V

    goto :goto_93

    .line 676
    :cond_c6
    const/4 v12, 0x0

    goto :goto_a9
.end method

.method static drawOverlay(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;IF)V
    .registers 14

    .prologue
    .line 626
    const v0, 0x3a83126f    # 0.001f

    cmpg-float v0, p3, v0

    if-gtz v0, :cond_8

    .line 650
    :cond_7
    :goto_7
    return-void

    .line 627
    :cond_8
    invoke-virtual {p1, p2}, Ldev/flexy/controlcenter/CCView;->modules(I)Ljava/util/List;

    move-result-object v2

    .line 628
    const/4 v7, 0x0

    .line 629
    const/4 v0, 0x0

    move v1, v0

    :goto_f
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_28

    .line 630
    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/Module;

    .line 631
    sget-object v3, Ldev/flexy/controlcenter/EditMode;->lifted:Ldev/flexy/controlcenter/Module;

    if-ne v0, v3, :cond_23

    .line 629
    :goto_1f
    add-int/lit8 v1, v1, 0x1

    move-object v7, v0

    goto :goto_f

    .line 635
    :cond_23
    invoke-static {p0, p1, v0, p3}, Ldev/flexy/controlcenter/EditMode;->drawDecor(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;F)V

    move-object v0, v7

    goto :goto_1f

    .line 638
    :cond_28
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->layout()Ldev/flexy/controlcenter/Layout;

    move-result-object v0

    invoke-virtual {v0, p2}, Ldev/flexy/controlcenter/Layout;->page(I)Ljava/util/List;

    move-result-object v9

    .line 639
    const/4 v0, 0x0

    move v8, v0

    :goto_32
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v0

    if-ge v8, v0, :cond_b5

    .line 640
    invoke-interface {v9, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Ldev/flexy/controlcenter/Layout$Placement;

    .line 641
    invoke-static {p1, p2, v6}, Ldev/flexy/controlcenter/EditMode;->moduleFor(Ldev/flexy/controlcenter/CCView;ILdev/flexy/controlcenter/Layout$Placement;)Ldev/flexy/controlcenter/Module;

    move-result-object v0

    if-eqz v0, :cond_49

    .line 639
    :goto_45
    add-int/lit8 v0, v8, 0x1

    move v8, v0

    goto :goto_32

    .line 642
    :cond_49
    iget v1, v6, Ldev/flexy/controlcenter/Layout$Placement;->col:I

    iget v2, v6, Ldev/flexy/controlcenter/Layout$Placement;->row:I

    iget v3, v6, Ldev/flexy/controlcenter/Layout$Placement;->w:I

    iget v4, v6, Ldev/flexy/controlcenter/Layout$Placement;->h:I

    sget-object v5, Ldev/flexy/controlcenter/EditMode;->TMP2:Landroid/graphics/RectF;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Ldev/flexy/controlcenter/CCView;->cellRect(IIIILandroid/graphics/RectF;)Landroid/graphics/RectF;

    .line 643
    iget v0, v6, Ldev/flexy/controlcenter/Layout$Placement;->w:I

    const/4 v1, 0x2

    if-lt v0, v1, :cond_9c

    iget v0, v6, Ldev/flexy/controlcenter/Layout$Placement;->h:I

    const/4 v1, 0x2

    if-lt v0, v1, :cond_9c

    const v0, 0x41e2cccd    # 28.35f

    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v1

    mul-float v3, v0, v1

    .line 645
    :goto_6a
    sget-object v2, Ldev/flexy/controlcenter/EditMode;->TMP2:Landroid/graphics/RectF;

    const v0, 0x14ffffff

    invoke-static {v0, p3}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v4

    iget v0, v6, Ldev/flexy/controlcenter/Layout$Placement;->w:I

    const/4 v1, 0x2

    if-lt v0, v1, :cond_b1

    iget v0, v6, Ldev/flexy/controlcenter/Layout$Placement;->h:I

    const/4 v1, 0x2

    if-lt v0, v1, :cond_b1

    const/4 v5, 0x1

    :goto_7e
    move-object v0, p1

    move-object v1, p0

    invoke-virtual/range {v0 .. v5}, Ldev/flexy/controlcenter/CCView;->fillRoundRect(Landroid/graphics/Canvas;Landroid/graphics/RectF;FIZ)V

    .line 646
    sget-object v2, Ldev/flexy/controlcenter/EditMode;->TMP2:Landroid/graphics/RectF;

    invoke-static {}, Ldev/flexy/controlcenter/EditMode;->badgeScaleNow()F

    move-result v4

    invoke-static {p1, p3}, Ldev/flexy/controlcenter/EditMode;->ownAlpha(Ldev/flexy/controlcenter/CCView;F)F

    move-result v5

    sget-object v0, Ldev/flexy/controlcenter/EditMode;->gPlacement:Ldev/flexy/controlcenter/Layout$Placement;

    if-ne v6, v0, :cond_b3

    sget-boolean v0, Ldev/flexy/controlcenter/EditMode;->badgeDown:Z

    if-eqz v0, :cond_b3

    const/4 v6, 0x1

    :goto_96
    move-object v0, p0

    move-object v1, p1

    invoke-static/range {v0 .. v6}, Ldev/flexy/controlcenter/EditMode;->drawBadge(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;FFFZ)V

    goto :goto_45

    .line 644
    :cond_9c
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->TMP2:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    sget-object v1, Ldev/flexy/controlcenter/EditMode;->TMP2:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float v3, v0, v1

    goto :goto_6a

    .line 645
    :cond_b1
    const/4 v5, 0x0

    goto :goto_7e

    .line 646
    :cond_b3
    const/4 v6, 0x0

    goto :goto_96

    .line 649
    :cond_b5
    if-eqz v7, :cond_7

    invoke-static {p0, p1, v7, p3}, Ldev/flexy/controlcenter/EditMode;->drawDecor(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;F)V

    goto/16 :goto_7
.end method

.method static drawOverlayTop(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    .registers 15

    .prologue
    const/4 v11, -0x1

    const/high16 v10, 0x41000000    # 8.0f

    const/high16 v0, 0x3f800000    # 1.0f

    .line 842
    invoke-static {p1}, Ldev/flexy/controlcenter/EditMode;->frame(Ldev/flexy/controlcenter/CCView;)V

    .line 844
    invoke-static {p1, p2}, Ldev/flexy/controlcenter/EditMode;->ownAlpha(Ldev/flexy/controlcenter/CCView;F)F

    move-result v1

    sget v2, Ldev/flexy/controlcenter/EditMode;->addA:F

    mul-float/2addr v1, v2

    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->expandedProgress()F

    move-result v2

    sub-float v2, v0, v2

    mul-float v8, v1, v2

    .line 845
    const v1, 0x3a83126f    # 0.001f

    cmpg-float v1, v8, v1

    if-gtz v1, :cond_1f

    .line 854
    :goto_1e
    return-void

    .line 846
    :cond_1f
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v9

    .line 847
    sget-object v1, Ldev/flexy/controlcenter/EditMode;->TMP:Landroid/graphics/RectF;

    invoke-static {p1, v1}, Ldev/flexy/controlcenter/EditMode;->addRect(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;)Landroid/graphics/RectF;

    .line 848
    sget-object v1, Ldev/flexy/controlcenter/EditMode;->TMP:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    .line 849
    sget-object v1, Ldev/flexy/controlcenter/EditMode;->TMP:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    mul-float v2, v10, v9

    add-float v3, v1, v2

    .line 850
    sget-boolean v1, Ldev/flexy/controlcenter/EditMode;->addDown:Z

    if-eqz v1, :cond_6e

    const v0, 0x3f0ccccd    # 0.55f

    move v7, v0

    .line 851
    :goto_3e
    const-string v2, "plus.circle.fill"

    const/high16 v5, 0x41800000    # 16.0f

    mul-float v0, v8, v7

    invoke-static {v11, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v6

    move-object v0, p1

    move-object v1, p0

    invoke-virtual/range {v0 .. v6}, Ldev/flexy/controlcenter/CCView;->glyph(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 852
    sget-object v2, Ldev/flexy/controlcenter/FeatureEdit$T;->ADD:Ljava/lang/String;

    mul-float v0, v10, v9

    add-float/2addr v0, v3

    const/high16 v1, 0x40c00000    # 6.0f

    mul-float/2addr v1, v9

    add-float v3, v0, v1

    const v0, 0x40a9999a    # 5.3f

    mul-float/2addr v0, v9

    add-float/2addr v4, v0

    const/high16 v5, 0x41700000    # 15.0f

    const/16 v6, 0x258

    mul-float v0, v8, v7

    .line 853
    invoke-static {v11, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v7

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v0, p1

    move-object v1, p0

    .line 852
    invoke-virtual/range {v0 .. v9}, Ldev/flexy/controlcenter/CCView;->drawText(Landroid/graphics/Canvas;Ljava/lang/CharSequence;FFFIIFZ)F

    goto :goto_1e

    :cond_6e
    move v7, v0

    .line 850
    goto :goto_3e
.end method

.method private static drawRing(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;FFF)V
    .registers 13

    .prologue
    const/high16 v6, 0x40000000    # 2.0f

    const v5, 0x3da3d70a    # 0.08f

    .line 710
    const v0, 0x3b449ba6    # 0.003f

    cmpg-float v0, p4, v0

    if-gtz v0, :cond_d

    .line 718
    :goto_c
    return-void

    .line 711
    :cond_d
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v1

    .line 712
    invoke-static {p5}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v2

    .line 714
    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v0

    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result v3

    invoke-static {v0, v3}, Ljava/lang/Math;->min(FF)F

    move-result v0

    div-float/2addr v0, v6

    const/high16 v3, 0x3f000000    # 0.5f

    sub-float/2addr v0, v3

    cmpg-float v0, p3, v0

    if-gez v0, :cond_42

    const/4 v0, 0x1

    .line 715
    :goto_2a
    if-eqz v0, :cond_44

    const v0, 0x3ec7ae14    # 0.39f

    .line 716
    :goto_2f
    const v3, 0x4059999a    # 3.4f

    mul-float v4, v3, v1

    .line 717
    div-float v3, v4, v6

    sub-float/2addr v0, v5

    mul-float/2addr v0, v2

    add-float/2addr v0, v5

    mul-float v5, v0, p4

    move-object v0, p0

    move-object v1, p2

    move v2, p3

    invoke-static/range {v0 .. v5}, Ldev/flexy/controlcenter/EditMode;->ringStroke(Landroid/graphics/Canvas;Landroid/graphics/RectF;FFFF)V

    goto :goto_c

    .line 714
    :cond_42
    const/4 v0, 0x0

    goto :goto_2a

    .line 715
    :cond_44
    const v0, 0x3e99999a    # 0.3f

    goto :goto_2f
.end method

.method private static drawShadow(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;F)V
    .registers 9

    .prologue
    .line 602
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v0

    .line 603
    sget v1, Ldev/flexy/controlcenter/EditMode;->shadowPt:F

    cmpl-float v1, v1, v0

    if-eqz v1, :cond_1b

    .line 604
    sput v0, Ldev/flexy/controlcenter/EditMode;->shadowPt:F

    .line 605
    sget-object v1, Ldev/flexy/controlcenter/EditMode;->SHADOW:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/BlurMaskFilter;

    const/high16 v3, 0x41600000    # 14.0f

    mul-float/2addr v3, v0

    sget-object v4, Landroid/graphics/BlurMaskFilter$Blur;->NORMAL:Landroid/graphics/BlurMaskFilter$Blur;

    invoke-direct {v2, v3, v4}, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 607
    :cond_1b
    sget-object v1, Ldev/flexy/controlcenter/EditMode;->TMP:Landroid/graphics/RectF;

    invoke-static {p2, v1}, Ldev/flexy/controlcenter/EditMode;->visual(Ldev/flexy/controlcenter/Module;Landroid/graphics/RectF;)Landroid/graphics/RectF;

    .line 608
    sget-object v1, Ldev/flexy/controlcenter/EditMode;->TMP:Landroid/graphics/RectF;

    const/4 v2, 0x0

    const/high16 v3, 0x41000000    # 8.0f

    mul-float/2addr v0, v3

    invoke-virtual {v1, v2, v0}, Landroid/graphics/RectF;->offset(FF)V

    .line 609
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->TMP:Landroid/graphics/RectF;

    invoke-virtual {p2, p1, v0}, Ldev/flexy/controlcenter/Module;->radius(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;)F

    move-result v0

    .line 610
    sget-object v1, Ldev/flexy/controlcenter/EditMode;->SHADOW:Landroid/graphics/Paint;

    const/high16 v2, 0x59000000

    invoke-static {v2, p3}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 611
    sget-object v1, Ldev/flexy/controlcenter/EditMode;->TMP:Landroid/graphics/RectF;

    sget-object v2, Ldev/flexy/controlcenter/EditMode;->SHADOW:Landroid/graphics/Paint;

    invoke-virtual {p0, v1, v0, v0, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 612
    return-void
.end method

.method private static drawTab(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;FFFZ)V
    .registers 23

    .prologue
    .line 795
    invoke-virtual/range {p1 .. p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v10

    .line 796
    if-eqz p6, :cond_12c

    const v2, 0x3f8f5c29    # 1.12f

    :goto_9
    mul-float v2, v2, p4

    .line 797
    move-object/from16 v0, p2

    iget v3, v0, Landroid/graphics/RectF;->right:F

    sub-float v3, v3, p3

    .line 798
    move-object/from16 v0, p2

    iget v4, v0, Landroid/graphics/RectF;->bottom:F

    sub-float v4, v4, p3

    .line 799
    const/high16 v5, 0x3f800000    # 1.0f

    const/high16 v6, 0x40800000    # 4.0f

    mul-float/2addr v6, v10

    mul-float/2addr v6, v2

    sub-float v6, p3, v6

    invoke-static {v5, v6}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 800
    const/high16 v6, 0x40d00000    # 6.5f

    mul-float/2addr v6, v10

    mul-float/2addr v2, v6

    add-float v6, p3, v2

    .line 801
    add-float v2, v5, v6

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v2, v7

    .line 802
    const/high16 v7, 0x42080000    # 34.0f

    mul-float/2addr v7, v10

    mul-float v7, v7, p4

    const/high16 v8, 0x40000000    # 2.0f

    div-float/2addr v7, v8

    div-float/2addr v7, v2

    float-to-double v8, v7

    invoke-static {v8, v9}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v8

    double-to-float v7, v8

    .line 803
    const/high16 v8, 0x42200000    # 40.0f

    invoke-static {v8, v7}, Ljava/lang/Math;->min(FF)F

    move-result v7

    .line 804
    const/high16 v8, 0x42340000    # 45.0f

    sub-float/2addr v8, v7

    .line 805
    const/high16 v9, 0x40000000    # 2.0f

    mul-float/2addr v7, v9

    .line 806
    sub-float v9, v6, v5

    const/high16 v11, 0x40000000    # 2.0f

    div-float/2addr v9, v11

    .line 807
    sget-object v11, Ldev/flexy/controlcenter/EditMode;->PATH:Landroid/graphics/Path;

    invoke-virtual {v11}, Landroid/graphics/Path;->rewind()V

    .line 808
    sget-object v11, Ldev/flexy/controlcenter/EditMode;->BOX:Landroid/graphics/RectF;

    sub-float v12, v3, v6

    sub-float v13, v4, v6

    add-float v14, v3, v6

    add-float v15, v4, v6

    invoke-virtual {v11, v12, v13, v14, v15}, Landroid/graphics/RectF;->set(FFFF)V

    .line 809
    sget-object v11, Ldev/flexy/controlcenter/EditMode;->PATH:Landroid/graphics/Path;

    sget-object v12, Ldev/flexy/controlcenter/EditMode;->BOX:Landroid/graphics/RectF;

    const/4 v13, 0x1

    invoke-virtual {v11, v12, v8, v7, v13}, Landroid/graphics/Path;->arcTo(Landroid/graphics/RectF;FFZ)V

    .line 810
    add-float v11, v8, v7

    float-to-double v12, v11

    invoke-static {v12, v13}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v12

    .line 811
    invoke-static {v12, v13}, Ljava/lang/Math;->cos(D)D

    move-result-wide v14

    double-to-float v11, v14

    mul-float/2addr v11, v2

    add-float/2addr v11, v3

    .line 812
    invoke-static {v12, v13}, Ljava/lang/Math;->sin(D)D

    move-result-wide v12

    double-to-float v12, v12

    mul-float/2addr v12, v2

    add-float/2addr v12, v4

    .line 813
    sget-object v13, Ldev/flexy/controlcenter/EditMode;->BOX:Landroid/graphics/RectF;

    sub-float v14, v11, v9

    sub-float v15, v12, v9

    add-float/2addr v11, v9

    add-float/2addr v12, v9

    invoke-virtual {v13, v14, v15, v11, v12}, Landroid/graphics/RectF;->set(FFFF)V

    .line 814
    sget-object v11, Ldev/flexy/controlcenter/EditMode;->PATH:Landroid/graphics/Path;

    sget-object v12, Ldev/flexy/controlcenter/EditMode;->BOX:Landroid/graphics/RectF;

    add-float v13, v8, v7

    const/high16 v14, 0x43340000    # 180.0f

    const/4 v15, 0x0

    invoke-virtual {v11, v12, v13, v14, v15}, Landroid/graphics/Path;->arcTo(Landroid/graphics/RectF;FFZ)V

    .line 815
    sget-object v11, Ldev/flexy/controlcenter/EditMode;->BOX:Landroid/graphics/RectF;

    sub-float v12, v3, v5

    sub-float v13, v4, v5

    add-float v14, v3, v5

    add-float/2addr v5, v4

    invoke-virtual {v11, v12, v13, v14, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 816
    sget-object v5, Ldev/flexy/controlcenter/EditMode;->PATH:Landroid/graphics/Path;

    sget-object v11, Ldev/flexy/controlcenter/EditMode;->BOX:Landroid/graphics/RectF;

    add-float v12, v8, v7

    neg-float v7, v7

    const/4 v13, 0x0

    invoke-virtual {v5, v11, v12, v7, v13}, Landroid/graphics/Path;->arcTo(Landroid/graphics/RectF;FFZ)V

    .line 817
    float-to-double v12, v8

    invoke-static {v12, v13}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v12

    .line 818
    invoke-static {v12, v13}, Ljava/lang/Math;->cos(D)D

    move-result-wide v14

    double-to-float v5, v14

    mul-float/2addr v5, v2

    add-float/2addr v5, v3

    .line 819
    invoke-static {v12, v13}, Ljava/lang/Math;->sin(D)D

    move-result-wide v12

    double-to-float v7, v12

    mul-float/2addr v2, v7

    add-float/2addr v2, v4

    .line 820
    sget-object v7, Ldev/flexy/controlcenter/EditMode;->BOX:Landroid/graphics/RectF;

    sub-float v11, v5, v9

    sub-float v12, v2, v9

    add-float/2addr v5, v9

    add-float/2addr v2, v9

    invoke-virtual {v7, v11, v12, v5, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 821
    sget-object v2, Ldev/flexy/controlcenter/EditMode;->PATH:Landroid/graphics/Path;

    sget-object v5, Ldev/flexy/controlcenter/EditMode;->BOX:Landroid/graphics/RectF;

    const/high16 v7, 0x43340000    # 180.0f

    add-float/2addr v7, v8

    const/high16 v8, 0x43340000    # 180.0f

    const/4 v9, 0x0

    invoke-virtual {v2, v5, v7, v8, v9}, Landroid/graphics/Path;->arcTo(Landroid/graphics/RectF;FFZ)V

    .line 822
    sget-object v2, Ldev/flexy/controlcenter/EditMode;->PATH:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 823
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Canvas;->save()I

    move-result v11

    .line 824
    sget-object v2, Ldev/flexy/controlcenter/EditMode;->PATH:Landroid/graphics/Path;

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 825
    sget-object v2, Ldev/flexy/controlcenter/EditMode;->BOX:Landroid/graphics/RectF;

    sub-float v5, v3, v6

    sub-float v7, v4, v6

    add-float/2addr v3, v6

    add-float/2addr v4, v6

    invoke-virtual {v2, v5, v7, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 826
    sget-object v4, Ldev/flexy/controlcenter/EditMode;->TAB_LOOK:Ldev/flexy/controlcenter/Glass$Look;

    sget-object v5, Ldev/flexy/controlcenter/EditMode;->BOX:Landroid/graphics/RectF;

    const/4 v7, 0x0

    const/4 v9, 0x0

    move-object/from16 v2, p1

    move-object/from16 v3, p0

    move/from16 v8, p5

    invoke-virtual/range {v2 .. v9}, Ldev/flexy/controlcenter/CCView;->glass(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FZFLdev/flexy/controlcenter/Glass$Press;)V

    .line 827
    move-object/from16 v0, p0

    invoke-virtual {v0, v11}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 828
    sget-object v2, Ldev/flexy/controlcenter/EditMode;->RIM:Landroid/graphics/Paint;

    const/high16 v3, 0x3f800000    # 1.0f

    const v4, 0x3f19999a    # 0.6f

    mul-float/2addr v4, v10

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 829
    sget-object v2, Ldev/flexy/controlcenter/EditMode;->RIM:Landroid/graphics/Paint;

    const v3, -0x7f000001

    move/from16 v0, p5

    invoke-static {v3, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 830
    sget-object v2, Ldev/flexy/controlcenter/EditMode;->PATH:Landroid/graphics/Path;

    sget-object v3, Ldev/flexy/controlcenter/EditMode;->RIM:Landroid/graphics/Paint;

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 831
    return-void

    .line 796
    :cond_12c
    const/high16 v2, 0x3f800000    # 1.0f

    goto/16 :goto_9
.end method

.method static drawUnderlay(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;IF)V
    .registers 15

    .prologue
    const/4 v3, 0x1

    const/4 v10, 0x0

    .line 556
    invoke-static {p1}, Ldev/flexy/controlcenter/EditMode;->frame(Ldev/flexy/controlcenter/CCView;)V

    .line 557
    const v0, 0x3a83126f    # 0.001f

    cmpg-float v0, p3, v0

    if-gtz v0, :cond_d

    .line 581
    :cond_c
    :goto_c
    return-void

    .line 558
    :cond_d
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->layout()Ldev/flexy/controlcenter/Layout;

    move-result-object v0

    .line 559
    invoke-static {v0, p2}, Ldev/flexy/controlcenter/EditMode;->occupancy(Ldev/flexy/controlcenter/Layout;I)V

    .line 560
    const v0, 0x1cffffff

    invoke-static {v0, p3}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v9

    .line 561
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->u()F

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float v8, v0, v1

    move v2, v10

    .line 562
    :goto_24
    const/16 v0, 0x8

    if-ge v2, v0, :cond_54

    move v1, v10

    .line 563
    :goto_29
    const/4 v0, 0x4

    if-ge v1, v0, :cond_51

    .line 564
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->OCC:[Z

    mul-int/lit8 v4, v2, 0x4

    add-int/2addr v4, v1

    aget-boolean v0, v0, v4

    if-eqz v0, :cond_38

    .line 563
    :goto_35
    add-int/lit8 v1, v1, 0x1

    goto :goto_29

    .line 565
    :cond_38
    sget-object v5, Ldev/flexy/controlcenter/EditMode;->TMP:Landroid/graphics/RectF;

    move-object v0, p1

    move v4, v3

    invoke-virtual/range {v0 .. v5}, Ldev/flexy/controlcenter/CCView;->cellRect(IIIILandroid/graphics/RectF;)Landroid/graphics/RectF;

    .line 566
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->TMP:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v6

    sget-object v0, Ldev/flexy/controlcenter/EditMode;->TMP:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v7

    move-object v4, p1

    move-object v5, p0

    invoke-virtual/range {v4 .. v9}, Ldev/flexy/controlcenter/CCView;->fillCircle(Landroid/graphics/Canvas;FFFI)V

    goto :goto_35

    .line 562
    :cond_51
    add-int/lit8 v2, v2, 0x1

    goto :goto_24

    .line 569
    :cond_54
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->lifted:Ldev/flexy/controlcenter/Module;

    .line 571
    if-nez v0, :cond_65

    sget-object v1, Ldev/flexy/controlcenter/EditMode;->landingPl:Ldev/flexy/controlcenter/Layout$Placement;

    if-eqz v1, :cond_65

    .line 573
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->landingPl:Ldev/flexy/controlcenter/Layout$Placement;

    invoke-static {p1, p2, v0}, Ldev/flexy/controlcenter/EditMode;->moduleFor(Ldev/flexy/controlcenter/CCView;ILdev/flexy/controlcenter/Layout$Placement;)Ldev/flexy/controlcenter/Module;

    move-result-object v0

    .line 574
    if-eqz v0, :cond_88

    :goto_64
    move v10, v3

    .line 576
    :cond_65
    if-eqz v0, :cond_c

    iget v1, v0, Ldev/flexy/controlcenter/Module;->page:I

    if-ne v1, p2, :cond_c

    iget-boolean v1, v0, Ldev/flexy/controlcenter/Module;->hidden:Z

    if-nez v1, :cond_c

    .line 577
    iget v1, v0, Ldev/flexy/controlcenter/Module;->editScale:F

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float/2addr v1, v2

    const v2, 0x3d4cccc0    # 0.049999952f

    div-float/2addr v1, v2

    invoke-static {v1}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v1

    .line 578
    const v2, 0x3c23d70a    # 0.01f

    cmpl-float v2, v1, v2

    if-lez v2, :cond_8a

    mul-float/2addr v1, p3

    invoke-static {p0, p1, v0, v1}, Ldev/flexy/controlcenter/EditMode;->drawShadow(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;F)V

    goto :goto_c

    :cond_88
    move v3, v10

    .line 574
    goto :goto_64

    .line 579
    :cond_8a
    if-eqz v10, :cond_c

    const/4 v0, 0x0

    sput-object v0, Ldev/flexy/controlcenter/EditMode;->landingPl:Ldev/flexy/controlcenter/Layout$Placement;

    goto/16 :goto_c
.end method

.method private static drop(Ldev/flexy/controlcenter/CCView;)V
    .registers 12

    .prologue
    const/4 v8, 0x0

    const/4 v9, 0x0

    .line 1286
    sget-object v10, Ldev/flexy/controlcenter/EditMode;->lifted:Ldev/flexy/controlcenter/Module;

    .line 1287
    sget-object v2, Ldev/flexy/controlcenter/EditMode;->liftedPl:Ldev/flexy/controlcenter/Layout$Placement;

    .line 1288
    if-eqz v10, :cond_a

    if-nez v2, :cond_f

    .line 1289
    :cond_a
    sput-object v9, Ldev/flexy/controlcenter/EditMode;->lifted:Ldev/flexy/controlcenter/Module;

    .line 1290
    sput-object v9, Ldev/flexy/controlcenter/EditMode;->liftedPl:Ldev/flexy/controlcenter/Layout$Placement;

    .line 1363
    :goto_e
    return-void

    .line 1293
    :cond_f
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->layout()Ldev/flexy/controlcenter/Layout;

    move-result-object v1

    .line 1294
    invoke-static {v1, v2}, Ldev/flexy/controlcenter/EditMode;->pageOf(Ldev/flexy/controlcenter/Layout;Ldev/flexy/controlcenter/Layout$Placement;)I

    move-result v0

    .line 1296
    sget v3, Ldev/flexy/controlcenter/EditMode;->wantCol:I

    if-ltz v3, :cond_32

    sget v3, Ldev/flexy/controlcenter/EditMode;->wantCol:I

    sget v4, Ldev/flexy/controlcenter/EditMode;->targetCol:I

    if-ne v3, v4, :cond_2b

    sget v3, Ldev/flexy/controlcenter/EditMode;->wantRow:I

    sget v4, Ldev/flexy/controlcenter/EditMode;->targetRow:I

    if-ne v3, v4, :cond_2b

    sget-object v3, Ldev/flexy/controlcenter/EditMode;->tentList:Ljava/util/List;

    if-nez v3, :cond_32

    .line 1297
    :cond_2b
    sget v3, Ldev/flexy/controlcenter/EditMode;->wantCol:I

    sget v4, Ldev/flexy/controlcenter/EditMode;->wantRow:I

    invoke-static {p0, v3, v4}, Ldev/flexy/controlcenter/EditMode;->retarget(Ldev/flexy/controlcenter/CCView;II)V

    .line 1299
    :cond_32
    if-ltz v0, :cond_8d

    invoke-virtual {v1, v0}, Ldev/flexy/controlcenter/Layout;->page(I)Ljava/util/List;

    move-result-object v0

    .line 1301
    :goto_38
    if-eqz v0, :cond_8f

    sget-object v3, Ldev/flexy/controlcenter/EditMode;->tentList:Ljava/util/List;

    if-ne v3, v0, :cond_8f

    sget-object v3, Ldev/flexy/controlcenter/EditMode;->tentCol:[I

    array-length v3, v3

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    if-ne v3, v4, :cond_8f

    const/4 v3, 0x1

    .line 1302
    :goto_48
    sget-object v4, Ldev/flexy/controlcenter/EditMode;->tentCol:[I

    .line 1303
    sget-object v5, Ldev/flexy/controlcenter/EditMode;->tentRow:[I

    .line 1304
    sget v6, Ldev/flexy/controlcenter/EditMode;->targetCol:I

    if-ltz v6, :cond_91

    sget v6, Ldev/flexy/controlcenter/EditMode;->targetCol:I

    .line 1305
    :goto_52
    sget v7, Ldev/flexy/controlcenter/EditMode;->targetRow:I

    if-ltz v7, :cond_94

    sget v7, Ldev/flexy/controlcenter/EditMode;->targetRow:I

    .line 1306
    :goto_58
    invoke-static {v10}, Ldev/flexy/controlcenter/EditMode;->anim(Ldev/flexy/controlcenter/Module;)Ldev/flexy/controlcenter/EditMode$Anim;

    move-result-object v10

    .line 1307
    iput-boolean v8, v10, Ldev/flexy/controlcenter/EditMode$Anim;->follow:Z

    .line 1308
    sput-object v9, Ldev/flexy/controlcenter/EditMode;->lifted:Ldev/flexy/controlcenter/Module;

    .line 1309
    sput-object v9, Ldev/flexy/controlcenter/EditMode;->liftedPl:Ldev/flexy/controlcenter/Layout$Placement;

    .line 1310
    sput-object v9, Ldev/flexy/controlcenter/EditMode;->tentList:Ljava/util/List;

    move-object v8, p0

    .line 1311
    invoke-static/range {v0 .. v8}, Ldev/flexy/controlcenter/EditMode$$Lambda$4;->lambdaFactory$(Ljava/util/List;Ldev/flexy/controlcenter/Layout;Ldev/flexy/controlcenter/Layout$Placement;Z[I[IIILdev/flexy/controlcenter/CCView;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/EditMode;->commit(Ldev/flexy/controlcenter/CCView;Ljava/lang/Runnable;)V

    .line 1356
    invoke-static {v1, v2}, Ldev/flexy/controlcenter/EditMode;->pageOf(Ldev/flexy/controlcenter/Layout;Ldev/flexy/controlcenter/Layout$Placement;)I

    move-result v0

    invoke-static {p0, v0, v2}, Ldev/flexy/controlcenter/EditMode;->moduleFor(Ldev/flexy/controlcenter/CCView;ILdev/flexy/controlcenter/Layout$Placement;)Ldev/flexy/controlcenter/Module;

    move-result-object v0

    .line 1357
    if-eqz v0, :cond_89

    .line 1358
    invoke-static {v0}, Ldev/flexy/controlcenter/EditMode;->anim(Ldev/flexy/controlcenter/Module;)Ldev/flexy/controlcenter/EditMode$Anim;

    move-result-object v0

    iget-object v0, v0, Ldev/flexy/controlcenter/EditMode$Anim;->scale:Ldev/flexy/controlcenter/Glass$Spring;

    const/high16 v1, 0x3f800000    # 1.0f

    const v3, 0x3eb33333    # 0.35f

    const v4, 0x3f1eb852    # 0.62f

    invoke-virtual {v0, v1, v3, v4}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 1360
    sput-object v2, Ldev/flexy/controlcenter/EditMode;->landingPl:Ldev/flexy/controlcenter/Layout$Placement;

    .line 1362
    :cond_89
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->saveLayout()V

    goto :goto_e

    :cond_8d
    move-object v0, v9

    .line 1299
    goto :goto_38

    :cond_8f
    move v3, v8

    .line 1301
    goto :goto_48

    .line 1304
    :cond_91
    iget v6, v2, Ldev/flexy/controlcenter/Layout$Placement;->col:I

    goto :goto_52

    .line 1305
    :cond_94
    iget v7, v2, Ldev/flexy/controlcenter/Layout$Placement;->row:I

    goto :goto_58
.end method

.method private static edgeDwell(Ldev/flexy/controlcenter/CCView;)V
    .registers 9

    .prologue
    const/16 v7, 0x64

    const/4 v0, 0x0

    const/4 v2, -0x1

    const/4 v1, 0x1

    .line 1229
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->layout()Ldev/flexy/controlcenter/Layout;

    move-result-object v4

    .line 1230
    sget-object v3, Ldev/flexy/controlcenter/EditMode;->liftedPl:Ldev/flexy/controlcenter/Layout$Placement;

    invoke-static {v4, v3}, Ldev/flexy/controlcenter/EditMode;->pageOf(Ldev/flexy/controlcenter/Layout;Ldev/flexy/controlcenter/Layout$Placement;)I

    move-result v5

    .line 1233
    sget v3, Ldev/flexy/controlcenter/EditMode;->zone:I

    if-ne v3, v2, :cond_37

    .line 1234
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->page()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    move v2, v1

    .line 1246
    :cond_1a
    :goto_1a
    if-ltz v2, :cond_23

    if-nez v0, :cond_20

    if-eq v2, v5, :cond_23

    :cond_20
    invoke-static {p0, v2, v0}, Ldev/flexy/controlcenter/EditMode;->movePage(Ldev/flexy/controlcenter/CCView;IZ)V

    .line 1248
    :cond_23
    sget v0, Ldev/flexy/controlcenter/EditMode;->zone:I

    if-eqz v0, :cond_36

    sget-object v0, Ldev/flexy/controlcenter/EditMode;->lifted:Ldev/flexy/controlcenter/Module;

    if-eqz v0, :cond_36

    .line 1249
    sget-object v2, Ldev/flexy/controlcenter/EditMode;->EDGE_RUN:Ljava/lang/Runnable;

    sget v0, Ldev/flexy/controlcenter/EditMode;->zone:I

    if-lt v0, v7, :cond_73

    const-wide/16 v0, 0x41a

    :goto_33
    invoke-virtual {p0, v2, v0, v1}, Ldev/flexy/controlcenter/CCView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1251
    :cond_36
    return-void

    .line 1235
    :cond_37
    sget v3, Ldev/flexy/controlcenter/EditMode;->zone:I

    if-ne v3, v1, :cond_63

    .line 1236
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->page()I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    .line 1237
    invoke-virtual {v4}, Ldev/flexy/controlcenter/Layout;->pageCount()I

    move-result v6

    if-lt v3, v6, :cond_5f

    .line 1239
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->page()I

    move-result v6

    invoke-virtual {v4, v6}, Ldev/flexy/controlcenter/Layout;->page(I)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v6

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->page()I

    move-result v4

    if-ne v5, v4, :cond_61

    move v4, v1

    :goto_5a
    if-le v6, v4, :cond_5d

    move v0, v1

    .line 1240
    :cond_5d
    if-eqz v0, :cond_1a

    :cond_5f
    move v2, v3

    goto :goto_1a

    :cond_61
    move v4, v0

    .line 1239
    goto :goto_5a

    .line 1242
    :cond_63
    sget v3, Ldev/flexy/controlcenter/EditMode;->zone:I

    if-lt v3, v7, :cond_1a

    .line 1243
    sget v2, Ldev/flexy/controlcenter/EditMode;->zone:I

    add-int/lit8 v2, v2, -0x64

    .line 1244
    invoke-virtual {v4}, Ldev/flexy/controlcenter/Layout;->pageCount()I

    move-result v3

    if-lt v2, v3, :cond_1a

    move v0, v1

    goto :goto_1a

    .line 1249
    :cond_73
    const-wide/16 v0, 0x320

    goto :goto_33
.end method

.method static emptyTap(Ldev/flexy/controlcenter/CCView;J)V
    .registers 6

    .prologue
    .line 1634
    if-eqz p0, :cond_14

    const-wide/16 v0, 0x1f4

    cmp-long v0, p1, v0

    if-gez v0, :cond_14

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->isEditing()Z

    move-result v0

    if-eqz v0, :cond_14

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->hasPanel()Z

    move-result v0

    if-eqz v0, :cond_15

    .line 1637
    :cond_14
    :goto_14
    return-void

    .line 1635
    :cond_15
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->EXIT_RUN:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/CCView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 1636
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->EXIT_RUN:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/CCView;->post(Ljava/lang/Runnable;)Z

    goto :goto_14
.end method

.method static enter(Ldev/flexy/controlcenter/CCView;)Z
    .registers 10

    .prologue
    const/4 v1, 0x0

    const/4 v0, 0x1

    .line 256
    if-eqz p0, :cond_10

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->isEditing()Z

    move-result v2

    if-nez v2, :cond_10

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->landscape()Z

    move-result v2

    if-eqz v2, :cond_12

    :cond_10
    move v0, v1

    .line 282
    :goto_11
    return v0

    .line 257
    :cond_12
    invoke-static {}, Ldev/flexy/controlcenter/EditMode;->needsUnlock()Z

    move-result v2

    if-eqz v2, :cond_49

    .line 258
    sget-object v2, Ldev/flexy/controlcenter/Launch;->starter:Ljava/lang/Object;

    .line 259
    if-eqz v2, :cond_42

    .line 260
    invoke-static {}, Ldev/flexy/controlcenter/EditMode$$Lambda$1;->lambdaFactory$()Ljava/lang/Runnable;

    move-result-object v3

    .line 270
    :try_start_20
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "postQSRunnableDismissingKeyguard"

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/Class;

    const/4 v7, 0x0

    const-class v8, Ljava/lang/Runnable;

    aput-object v8, v6, v7

    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object v3, v5, v6

    .line 271
    invoke-virtual {v4, v2, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3b
    .catch Ljava/lang/Throwable; {:try_start_20 .. :try_end_3b} :catch_3c

    goto :goto_11

    .line 273
    :catch_3c
    move-exception v0

    .line 274
    const-string v2, "edit: unlock"

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 278
    :cond_42
    const-string v0, "edit mode: locked, no ActivityStarter to unlock with"

    invoke-static {v0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    move v0, v1

    .line 279
    goto :goto_11

    .line 281
    :cond_49
    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/CCView;->setEditing(Z)V

    goto :goto_11
.end method

.method static frame(Ldev/flexy/controlcenter/CCView;)V
    .registers 13

    .prologue
    .line 422
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    .line 423
    sget-wide v0, Ldev/flexy/controlcenter/EditMode;->lastStep:J

    cmp-long v0, v6, v0

    if-nez v0, :cond_b

    .line 500
    :goto_a
    return-void

    .line 424
    :cond_b
    sget-wide v0, Ldev/flexy/controlcenter/EditMode;->lastStep:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1d

    sget-wide v0, Ldev/flexy/controlcenter/EditMode;->lastStep:J

    sub-long v0, v6, v0

    const-wide/16 v2, 0x64

    cmp-long v0, v0, v2

    if-lez v0, :cond_7a

    :cond_1d
    const v0, 0x3c088889

    move v1, v0

    .line 425
    :goto_21
    sput-wide v6, Ldev/flexy/controlcenter/EditMode;->lastStep:J

    .line 426
    invoke-static {p0, v6, v7, v1}, Ldev/flexy/controlcenter/EditMode;->stepBadgesAndAdd(Ldev/flexy/controlcenter/CCView;JF)Z

    move-result v3

    .line 427
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->ANIMS:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v4, v0

    :goto_30
    if-ltz v4, :cond_155

    .line 428
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->ANIMS:Ljava/util/ArrayList;

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/EditMode$Anim;

    .line 429
    iget-object v5, v0, Ldev/flexy/controlcenter/EditMode$Anim;->m:Ldev/flexy/controlcenter/Module;

    .line 430
    iget-object v2, v0, Ldev/flexy/controlcenter/EditMode$Anim;->removing:Ldev/flexy/controlcenter/Layout$Placement;

    if-eqz v2, :cond_86

    .line 431
    iget-wide v8, v0, Ldev/flexy/controlcenter/EditMode$Anim;->removeAt:J

    sub-long v8, v6, v8

    long-to-float v2, v8

    const/high16 v8, 0x43480000    # 200.0f

    div-float/2addr v2, v8

    invoke-static {v2}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v2

    .line 432
    mul-float v8, v2, v2

    .line 433
    const/high16 v9, 0x3f800000    # 1.0f

    const v10, 0x3ecccccd    # 0.4f

    mul-float/2addr v8, v10

    sub-float v8, v9, v8

    iput v8, v5, Ldev/flexy/controlcenter/Module;->editScale:F

    .line 434
    const/high16 v8, 0x3f800000    # 1.0f

    sub-float/2addr v8, v2

    iput v8, v5, Ldev/flexy/controlcenter/Module;->editAlpha:F

    .line 435
    const/high16 v5, 0x3f800000    # 1.0f

    cmpl-float v2, v2, v5

    if-ltz v2, :cond_84

    .line 436
    iget-object v2, v0, Ldev/flexy/controlcenter/EditMode$Anim;->removing:Ldev/flexy/controlcenter/Layout$Placement;

    .line 437
    const/4 v5, 0x0

    iput-object v5, v0, Ldev/flexy/controlcenter/EditMode$Anim;->removing:Ldev/flexy/controlcenter/Layout$Placement;

    .line 438
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->ANIMS:Ljava/util/ArrayList;

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 440
    invoke-static {p0, v2}, Ldev/flexy/controlcenter/EditMode$$Lambda$2;->lambdaFactory$(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Layout$Placement;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/CCView;->post(Ljava/lang/Runnable;)Z

    move v0, v3

    .line 427
    :goto_75
    add-int/lit8 v2, v4, -0x1

    move v4, v2

    move v3, v0

    goto :goto_30

    .line 424
    :cond_7a
    sget-wide v0, Ldev/flexy/controlcenter/EditMode;->lastStep:J

    sub-long v0, v6, v0

    long-to-float v0, v0

    const/high16 v1, 0x447a0000    # 1000.0f

    div-float/2addr v0, v1

    move v1, v0

    goto :goto_21

    .line 448
    :cond_84
    const/4 v0, 0x1

    .line 450
    goto :goto_75

    .line 452
    :cond_86
    iget-object v2, v0, Ldev/flexy/controlcenter/EditMode$Anim;->scale:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v2, v1}, Ldev/flexy/controlcenter/Glass$Spring;->step(F)Z

    move-result v2

    .line 453
    iget-wide v8, v0, Ldev/flexy/controlcenter/EditMode$Anim;->appearAt:J

    const-wide/16 v10, 0x0

    cmp-long v8, v8, v10

    if-eqz v8, :cond_d0

    .line 454
    iget-wide v8, v0, Ldev/flexy/controlcenter/EditMode$Anim;->appearAt:J

    cmp-long v8, v6, v8

    if-gez v8, :cond_a4

    .line 455
    const/4 v0, 0x0

    iput v0, v5, Ldev/flexy/controlcenter/Module;->editAlpha:F

    .line 456
    const v0, 0x3f19999a    # 0.6f

    iput v0, v5, Ldev/flexy/controlcenter/Module;->editScale:F

    .line 457
    const/4 v0, 0x1

    .line 458
    goto :goto_75

    .line 460
    :cond_a4
    iget-object v8, v0, Ldev/flexy/controlcenter/EditMode$Anim;->scale:Ldev/flexy/controlcenter/Glass$Spring;

    iget v8, v8, Ldev/flexy/controlcenter/Glass$Spring;->target:F

    const/high16 v9, 0x3f800000    # 1.0f

    cmpl-float v8, v8, v9

    if-eqz v8, :cond_bb

    iget-object v8, v0, Ldev/flexy/controlcenter/EditMode$Anim;->scale:Ldev/flexy/controlcenter/Glass$Spring;

    const/high16 v9, 0x3f800000    # 1.0f

    const v10, 0x3ec28f5c    # 0.38f

    const v11, 0x3f1eb852    # 0.62f

    invoke-virtual {v8, v9, v10, v11}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 461
    :cond_bb
    iget-wide v8, v0, Ldev/flexy/controlcenter/EditMode$Anim;->appearAt:J

    sub-long v8, v6, v8

    long-to-float v8, v8

    const/high16 v9, 0x43480000    # 200.0f

    div-float/2addr v8, v9

    invoke-static {v8}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v8

    .line 462
    iput v8, v5, Ldev/flexy/controlcenter/Module;->editAlpha:F

    .line 463
    const/high16 v9, 0x3f800000    # 1.0f

    cmpg-float v8, v8, v9

    if-gez v8, :cond_135

    const/4 v2, 0x1

    .line 466
    :cond_d0
    :goto_d0
    iget-boolean v8, v0, Ldev/flexy/controlcenter/EditMode$Anim;->follow:Z

    if-eqz v8, :cond_13a

    .line 467
    sget v2, Ldev/flexy/controlcenter/EditMode;->fingerX:F

    sget v8, Ldev/flexy/controlcenter/EditMode;->grabX:F

    sub-float/2addr v2, v8

    iget-object v8, v5, Ldev/flexy/controlcenter/Module;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v8}, Landroid/graphics/RectF;->centerX()F

    move-result v8

    sub-float/2addr v2, v8

    iput v2, v5, Ldev/flexy/controlcenter/Module;->editDx:F

    .line 468
    sget v2, Ldev/flexy/controlcenter/EditMode;->fingerY:F

    sget v8, Ldev/flexy/controlcenter/EditMode;->grabY:F

    sub-float/2addr v2, v8

    iget v8, v5, Ldev/flexy/controlcenter/Module;->page:I

    invoke-virtual {p0, v8}, Ldev/flexy/controlcenter/CCView;->pageOffset(I)F

    move-result v8

    sub-float/2addr v2, v8

    iget-object v8, v5, Ldev/flexy/controlcenter/Module;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v8}, Landroid/graphics/RectF;->centerY()F

    move-result v8

    sub-float/2addr v2, v8

    iput v2, v5, Ldev/flexy/controlcenter/Module;->editDy:F

    .line 469
    const/4 v2, 0x1

    .line 476
    :goto_f8
    iget-object v8, v0, Ldev/flexy/controlcenter/EditMode$Anim;->scale:Ldev/flexy/controlcenter/Glass$Spring;

    iget v8, v8, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    iput v8, v5, Ldev/flexy/controlcenter/Module;->editScale:F

    .line 477
    if-nez v2, :cond_131

    iget-boolean v8, v0, Ldev/flexy/controlcenter/EditMode$Anim;->follow:Z

    if-nez v8, :cond_131

    iget-wide v8, v0, Ldev/flexy/controlcenter/EditMode$Anim;->appearAt:J

    const-wide/16 v10, 0x0

    cmp-long v8, v8, v10

    if-nez v8, :cond_131

    iget-object v8, v0, Ldev/flexy/controlcenter/EditMode$Anim;->dx:Ldev/flexy/controlcenter/Glass$Spring;

    iget v8, v8, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    const/4 v9, 0x0

    cmpl-float v8, v8, v9

    if-nez v8, :cond_131

    iget-object v8, v0, Ldev/flexy/controlcenter/EditMode$Anim;->dy:Ldev/flexy/controlcenter/Glass$Spring;

    iget v8, v8, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    const/4 v9, 0x0

    cmpl-float v8, v8, v9

    if-nez v8, :cond_131

    iget-object v0, v0, Ldev/flexy/controlcenter/EditMode$Anim;->scale:Ldev/flexy/controlcenter/Glass$Spring;

    iget v0, v0, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    const/high16 v8, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v8

    if-nez v0, :cond_131

    .line 479
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, v5, Ldev/flexy/controlcenter/Module;->editAlpha:F

    .line 480
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->ANIMS:Ljava/util/ArrayList;

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 482
    :cond_131
    or-int v0, v3, v2

    goto/16 :goto_75

    .line 464
    :cond_135
    const-wide/16 v8, 0x0

    iput-wide v8, v0, Ldev/flexy/controlcenter/EditMode$Anim;->appearAt:J

    goto :goto_d0

    .line 471
    :cond_13a
    iget-object v8, v0, Ldev/flexy/controlcenter/EditMode$Anim;->dx:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v8, v1}, Ldev/flexy/controlcenter/Glass$Spring;->step(F)Z

    move-result v8

    or-int/2addr v2, v8

    .line 472
    iget-object v8, v0, Ldev/flexy/controlcenter/EditMode$Anim;->dy:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v8, v1}, Ldev/flexy/controlcenter/Glass$Spring;->step(F)Z

    move-result v8

    or-int/2addr v2, v8

    .line 473
    iget-object v8, v0, Ldev/flexy/controlcenter/EditMode$Anim;->dx:Ldev/flexy/controlcenter/Glass$Spring;

    iget v8, v8, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    iput v8, v5, Ldev/flexy/controlcenter/Module;->editDx:F

    .line 474
    iget-object v8, v0, Ldev/flexy/controlcenter/EditMode$Anim;->dy:Ldev/flexy/controlcenter/Glass$Spring;

    iget v8, v8, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    iput v8, v5, Ldev/flexy/controlcenter/Module;->editDy:F

    goto :goto_f8

    .line 498
    :cond_155
    if-eqz v3, :cond_15c

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->invalidateSoon()V

    goto/16 :goto_a

    .line 499
    :cond_15c
    const-wide/16 v0, 0x0

    sput-wide v0, Ldev/flexy/controlcenter/EditMode;->lastStep:J

    goto/16 :goto_a
.end method

.method private static hasTab(Ldev/flexy/controlcenter/Modules$Info;)Z
    .registers 4

    .prologue
    const/4 v0, 0x0

    .line 739
    if-eqz p0, :cond_d

    iget-object v1, p0, Ldev/flexy/controlcenter/Modules$Info;->sizes:[[I

    if-eqz v1, :cond_d

    iget-object v1, p0, Ldev/flexy/controlcenter/Modules$Info;->sizes:[[I

    array-length v1, v1

    const/4 v2, 0x2

    if-ge v1, v2, :cond_e

    .line 741
    :cond_d
    :goto_d
    return v0

    :cond_e
    iget-object v1, p0, Ldev/flexy/controlcenter/Modules$Info;->sizes:[[I

    sget-object v2, Ldev/flexy/controlcenter/Modules;->SLIDER:[[I

    if-eq v1, v2, :cond_d

    const-string v1, "brightness"

    iget-object v2, p0, Ldev/flexy/controlcenter/Modules$Info;->kind:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_d

    const-string v1, "volume"

    iget-object v2, p0, Ldev/flexy/controlcenter/Modules$Info;->kind:Ljava/lang/String;

    .line 742
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_d

    const/4 v0, 0x1

    goto :goto_d
.end method

.method private static hit(Ldev/flexy/controlcenter/CCView;FF)Ldev/flexy/controlcenter/EditMode$Hit;
    .registers 21

    .prologue
    .line 884
    sget-object v10, Ldev/flexy/controlcenter/EditMode;->HIT:Ldev/flexy/controlcenter/EditMode$Hit;

    .line 885
    const/4 v2, 0x0

    iput v2, v10, Ldev/flexy/controlcenter/EditMode$Hit;->what:I

    .line 886
    const/4 v2, 0x0

    iput-object v2, v10, Ldev/flexy/controlcenter/EditMode$Hit;->m:Ldev/flexy/controlcenter/Module;

    .line 887
    const/4 v2, 0x0

    iput-object v2, v10, Ldev/flexy/controlcenter/EditMode$Hit;->p:Ldev/flexy/controlcenter/Layout$Placement;

    .line 888
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v11

    .line 889
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->page()I

    move-result v12

    .line 890
    iput v12, v10, Ldev/flexy/controlcenter/EditMode$Hit;->page:I

    .line 891
    move-object/from16 v0, p0

    move/from16 v1, p2

    invoke-virtual {v0, v12, v1}, Ldev/flexy/controlcenter/CCView;->toPageY(IF)F

    move-result v13

    .line 892
    const/high16 v2, 0x41b00000    # 22.0f

    mul-float v14, v2, v11

    .line 893
    const v2, 0x41726666    # 15.15f

    mul-float v4, v2, v11

    .line 894
    const/high16 v2, -0x3f000000    # -8.0f

    mul-float v5, v2, v11

    .line 895
    move-object/from16 v0, p0

    invoke-virtual {v0, v12}, Ldev/flexy/controlcenter/CCView;->modules(I)Ljava/util/List;

    move-result-object v15

    .line 896
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->layout()Ldev/flexy/controlcenter/Layout;

    move-result-object v16

    .line 899
    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    move v3, v2

    :goto_3b
    if-ltz v3, :cond_b8

    .line 900
    invoke-interface {v15, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/flexy/controlcenter/Module;

    .line 901
    iget-boolean v6, v2, Ldev/flexy/controlcenter/Module;->hidden:Z

    if-nez v6, :cond_4d

    invoke-static {v2}, Ldev/flexy/controlcenter/EditMode;->removingOf(Ldev/flexy/controlcenter/Module;)Z

    move-result v6

    if-eqz v6, :cond_51

    .line 899
    :cond_4d
    add-int/lit8 v2, v3, -0x1

    move v3, v2

    goto :goto_3b

    .line 902
    :cond_51
    iget-object v6, v2, Ldev/flexy/controlcenter/Module;->bounds:Landroid/graphics/RectF;

    .line 903
    move-object/from16 v0, p0

    invoke-virtual {v2, v0, v6}, Ldev/flexy/controlcenter/Module;->radius(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;)F

    move-result v7

    .line 904
    move/from16 v0, p1

    invoke-static {v6, v7, v0, v13}, Ldev/flexy/controlcenter/EditMode;->outlineDist(Landroid/graphics/RectF;FFF)F

    move-result v8

    .line 905
    const/high16 v9, 0x40400000    # 3.0f

    mul-float/2addr v9, v11

    sget-object v17, Ldev/flexy/controlcenter/EditMode;->PT:[F

    move-object/from16 v0, v17

    invoke-static {v6, v7, v9, v0}, Ldev/flexy/controlcenter/EditMode;->badgeCenter(Landroid/graphics/RectF;FF[F)V

    .line 906
    sget-object v9, Ldev/flexy/controlcenter/EditMode;->PT:[F

    move/from16 v0, p1

    invoke-static {v0, v13, v9}, Ldev/flexy/controlcenter/EditMode;->dist(FF[F)F

    move-result v9

    .line 907
    cmpg-float v17, v9, v4

    if-lez v17, :cond_7d

    cmpg-float v9, v9, v14

    if-gtz v9, :cond_8c

    cmpl-float v9, v8, v5

    if-ltz v9, :cond_8c

    .line 908
    :cond_7d
    const/4 v3, 0x2

    iput v3, v10, Ldev/flexy/controlcenter/EditMode$Hit;->what:I

    .line 909
    iput-object v2, v10, Ldev/flexy/controlcenter/EditMode$Hit;->m:Ldev/flexy/controlcenter/Module;

    .line 910
    move-object/from16 v0, v16

    invoke-static {v0, v12, v2}, Ldev/flexy/controlcenter/EditMode;->placementOf(Ldev/flexy/controlcenter/Layout;ILdev/flexy/controlcenter/Module;)Ldev/flexy/controlcenter/Layout$Placement;

    move-result-object v2

    iput-object v2, v10, Ldev/flexy/controlcenter/EditMode$Hit;->p:Ldev/flexy/controlcenter/Layout$Placement;

    move-object v2, v10

    .line 959
    :goto_8b
    return-object v2

    .line 913
    :cond_8c
    iget-object v9, v2, Ldev/flexy/controlcenter/Module;->info:Ldev/flexy/controlcenter/Modules$Info;

    invoke-static {v9}, Ldev/flexy/controlcenter/EditMode;->hasTab(Ldev/flexy/controlcenter/Modules$Info;)Z

    move-result v9

    if-eqz v9, :cond_4d

    .line 914
    sget-object v9, Ldev/flexy/controlcenter/EditMode;->PT:[F

    invoke-static {v6, v7, v9}, Ldev/flexy/controlcenter/EditMode;->tabCenter(Landroid/graphics/RectF;F[F)V

    .line 915
    sget-object v6, Ldev/flexy/controlcenter/EditMode;->PT:[F

    move/from16 v0, p1

    invoke-static {v0, v13, v6}, Ldev/flexy/controlcenter/EditMode;->dist(FF[F)F

    move-result v6

    cmpg-float v6, v6, v14

    if-gtz v6, :cond_4d

    cmpl-float v6, v8, v5

    if-ltz v6, :cond_4d

    .line 916
    const/4 v3, 0x3

    iput v3, v10, Ldev/flexy/controlcenter/EditMode$Hit;->what:I

    .line 917
    iput-object v2, v10, Ldev/flexy/controlcenter/EditMode$Hit;->m:Ldev/flexy/controlcenter/Module;

    .line 918
    move-object/from16 v0, v16

    invoke-static {v0, v12, v2}, Ldev/flexy/controlcenter/EditMode;->placementOf(Ldev/flexy/controlcenter/Layout;ILdev/flexy/controlcenter/Module;)Ldev/flexy/controlcenter/Layout$Placement;

    move-result-object v2

    iput-object v2, v10, Ldev/flexy/controlcenter/EditMode$Hit;->p:Ldev/flexy/controlcenter/Layout$Placement;

    move-object v2, v10

    .line 919
    goto :goto_8b

    .line 923
    :cond_b8
    move-object/from16 v0, v16

    invoke-virtual {v0, v12}, Ldev/flexy/controlcenter/Layout;->page(I)Ljava/util/List;

    move-result-object v17

    .line 924
    const/4 v2, 0x0

    move v9, v2

    :goto_c0
    invoke-interface/range {v17 .. v17}, Ljava/util/List;->size()I

    move-result v2

    if-ge v9, v2, :cond_12a

    .line 925
    move-object/from16 v0, v17

    invoke-interface {v0, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    move-object v8, v2

    check-cast v8, Ldev/flexy/controlcenter/Layout$Placement;

    .line 926
    move-object/from16 v0, p0

    invoke-static {v0, v12, v8}, Ldev/flexy/controlcenter/EditMode;->moduleFor(Ldev/flexy/controlcenter/CCView;ILdev/flexy/controlcenter/Layout$Placement;)Ldev/flexy/controlcenter/Module;

    move-result-object v2

    if-eqz v2, :cond_db

    .line 924
    :cond_d7
    add-int/lit8 v2, v9, 0x1

    move v9, v2

    goto :goto_c0

    .line 927
    :cond_db
    iget v3, v8, Ldev/flexy/controlcenter/Layout$Placement;->col:I

    iget v4, v8, Ldev/flexy/controlcenter/Layout$Placement;->row:I

    iget v5, v8, Ldev/flexy/controlcenter/Layout$Placement;->w:I

    iget v6, v8, Ldev/flexy/controlcenter/Layout$Placement;->h:I

    sget-object v7, Ldev/flexy/controlcenter/EditMode;->TMP2:Landroid/graphics/RectF;

    move-object/from16 v2, p0

    invoke-virtual/range {v2 .. v7}, Ldev/flexy/controlcenter/CCView;->cellRect(IIIILandroid/graphics/RectF;)Landroid/graphics/RectF;

    .line 928
    iget v2, v8, Ldev/flexy/controlcenter/Layout$Placement;->w:I

    const/4 v3, 0x2

    if-lt v2, v3, :cond_116

    iget v2, v8, Ldev/flexy/controlcenter/Layout$Placement;->h:I

    const/4 v3, 0x2

    if-lt v2, v3, :cond_116

    const v2, 0x41e2cccd    # 28.35f

    mul-float/2addr v2, v11

    .line 930
    :goto_f8
    sget-object v3, Ldev/flexy/controlcenter/EditMode;->TMP2:Landroid/graphics/RectF;

    const/high16 v4, 0x40400000    # 3.0f

    mul-float/2addr v4, v11

    sget-object v5, Ldev/flexy/controlcenter/EditMode;->PT:[F

    invoke-static {v3, v2, v4, v5}, Ldev/flexy/controlcenter/EditMode;->badgeCenter(Landroid/graphics/RectF;FF[F)V

    .line 931
    sget-object v2, Ldev/flexy/controlcenter/EditMode;->PT:[F

    move/from16 v0, p1

    invoke-static {v0, v13, v2}, Ldev/flexy/controlcenter/EditMode;->dist(FF[F)F

    move-result v2

    cmpg-float v2, v2, v14

    if-gtz v2, :cond_d7

    .line 932
    const/4 v2, 0x2

    iput v2, v10, Ldev/flexy/controlcenter/EditMode$Hit;->what:I

    .line 933
    iput-object v8, v10, Ldev/flexy/controlcenter/EditMode$Hit;->p:Ldev/flexy/controlcenter/Layout$Placement;

    move-object v2, v10

    .line 934
    goto/16 :goto_8b

    .line 929
    :cond_116
    sget-object v2, Ldev/flexy/controlcenter/EditMode;->TMP2:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    sget-object v3, Ldev/flexy/controlcenter/EditMode;->TMP2:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    goto :goto_f8

    .line 937
    :cond_12a
    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    move v3, v2

    :goto_131
    if-ltz v3, :cond_161

    .line 938
    invoke-interface {v15, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/flexy/controlcenter/Module;

    .line 939
    iget-boolean v4, v2, Ldev/flexy/controlcenter/Module;->hidden:Z

    if-nez v4, :cond_143

    invoke-static {v2}, Ldev/flexy/controlcenter/EditMode;->removingOf(Ldev/flexy/controlcenter/Module;)Z

    move-result v4

    if-eqz v4, :cond_147

    .line 937
    :cond_143
    add-int/lit8 v2, v3, -0x1

    move v3, v2

    goto :goto_131

    .line 940
    :cond_147
    iget-object v4, v2, Ldev/flexy/controlcenter/Module;->bounds:Landroid/graphics/RectF;

    move/from16 v0, p1

    invoke-virtual {v4, v0, v13}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v4

    if-eqz v4, :cond_143

    .line 941
    const/4 v3, 0x1

    iput v3, v10, Ldev/flexy/controlcenter/EditMode$Hit;->what:I

    .line 942
    iput-object v2, v10, Ldev/flexy/controlcenter/EditMode$Hit;->m:Ldev/flexy/controlcenter/Module;

    .line 943
    move-object/from16 v0, v16

    invoke-static {v0, v12, v2}, Ldev/flexy/controlcenter/EditMode;->placementOf(Ldev/flexy/controlcenter/Layout;ILdev/flexy/controlcenter/Module;)Ldev/flexy/controlcenter/Layout$Placement;

    move-result-object v2

    iput-object v2, v10, Ldev/flexy/controlcenter/EditMode$Hit;->p:Ldev/flexy/controlcenter/Layout$Placement;

    move-object v2, v10

    .line 944
    goto/16 :goto_8b

    .line 947
    :cond_161
    sget-object v2, Ldev/flexy/controlcenter/EditMode;->TMP:Landroid/graphics/RectF;

    move-object/from16 v0, p0

    invoke-static {v0, v2}, Ldev/flexy/controlcenter/EditMode;->addRect(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;)Landroid/graphics/RectF;

    .line 948
    sget-object v2, Ldev/flexy/controlcenter/EditMode;->TMP:Landroid/graphics/RectF;

    const/high16 v3, -0x3ea00000    # -14.0f

    mul-float/2addr v3, v11

    const/high16 v4, -0x3ec00000    # -12.0f

    mul-float/2addr v4, v11

    invoke-virtual {v2, v3, v4}, Landroid/graphics/RectF;->inset(FF)V

    .line 950
    sget-object v2, Ldev/flexy/controlcenter/EditMode;->TMP:Landroid/graphics/RectF;

    move/from16 v0, p1

    move/from16 v1, p2

    invoke-virtual {v2, v0, v1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v2

    if-eqz v2, :cond_197

    invoke-static {}, Ldev/flexy/controlcenter/EditGallery;->sheetProgress()F

    move-result v2

    const/4 v3, 0x0

    cmpg-float v2, v2, v3

    if-gtz v2, :cond_197

    .line 951
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->expandedProgress()F

    move-result v2

    const/4 v3, 0x0

    cmpg-float v2, v2, v3

    if-gtz v2, :cond_197

    .line 952
    const/4 v2, 0x4

    iput v2, v10, Ldev/flexy/controlcenter/EditMode$Hit;->what:I

    move-object v2, v10

    .line 953
    goto/16 :goto_8b

    .line 955
    :cond_197
    invoke-virtual/range {p0 .. p2}, Ldev/flexy/controlcenter/CCView;->pageColumnAt(FF)I

    move-result v2

    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->pageCount()I

    move-result v3

    if-ne v2, v3, :cond_1a7

    .line 956
    const/4 v2, 0x5

    iput v2, v10, Ldev/flexy/controlcenter/EditMode$Hit;->what:I

    move-object v2, v10

    .line 957
    goto/16 :goto_8b

    :cond_1a7
    move-object v2, v10

    .line 959
    goto/16 :goto_8b
.end method

.method static synthetic lambda$add$9(ILdev/flexy/controlcenter/Layout;[ILdev/flexy/controlcenter/Layout$Placement;)V
    .registers 5

    .prologue
    .line 1494
    .line 1495
    if-gez p0, :cond_6

    invoke-virtual {p1}, Ldev/flexy/controlcenter/Layout;->addPage()I

    move-result p0

    .line 1496
    :cond_6
    const/4 v0, 0x0

    aput p0, p2, v0

    .line 1497
    iget-object v0, p1, Ldev/flexy/controlcenter/Layout;->pages:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1498
    return-void
.end method

.method static synthetic lambda$drop$6(Ljava/util/List;Ldev/flexy/controlcenter/Layout;Ldev/flexy/controlcenter/Layout$Placement;Z[I[IIILdev/flexy/controlcenter/CCView;)V
    .registers 16

    .prologue
    .line 1312
    if-nez p0, :cond_3

    .line 1355
    :cond_2
    return-void

    .line 1313
    :cond_3
    invoke-static {p1, p2}, Ldev/flexy/controlcenter/EditMode;->pageOf(Ldev/flexy/controlcenter/Layout;Ldev/flexy/controlcenter/Layout$Placement;)I

    move-result v1

    .line 1314
    if-eqz p3, :cond_2e

    .line 1315
    const/4 v0, 0x0

    move v2, v0

    :goto_b
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v2, v0, :cond_2e

    .line 1316
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/Layout$Placement;

    .line 1317
    if-ne v0, p2, :cond_1d

    .line 1315
    :goto_19
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_b

    .line 1318
    :cond_1d
    iget v3, v0, Ldev/flexy/controlcenter/Layout$Placement;->col:I

    .line 1319
    iget v4, v0, Ldev/flexy/controlcenter/Layout$Placement;->row:I

    .line 1320
    aget v5, p4, v2

    iput v5, v0, Ldev/flexy/controlcenter/Layout$Placement;->col:I

    .line 1321
    aget v5, p5, v2

    iput v5, v0, Ldev/flexy/controlcenter/Layout$Placement;->row:I

    .line 1322
    aput v3, p4, v2

    .line 1323
    aput v4, p5, v2

    goto :goto_19

    .line 1326
    :cond_2e
    iget v4, p2, Ldev/flexy/controlcenter/Layout$Placement;->w:I

    iget v5, p2, Ldev/flexy/controlcenter/Layout$Placement;->h:I

    move-object v0, p1

    move v2, p6

    move v3, p7

    move-object v6, p2

    invoke-virtual/range {v0 .. v6}, Ldev/flexy/controlcenter/Layout;->fits(IIIIILdev/flexy/controlcenter/Layout$Placement;)Z

    move-result v0

    if-eqz v0, :cond_75

    .line 1327
    iput p6, p2, Ldev/flexy/controlcenter/Layout$Placement;->col:I

    .line 1328
    iput p7, p2, Ldev/flexy/controlcenter/Layout$Placement;->row:I

    .line 1349
    :cond_40
    :goto_40
    invoke-virtual {p1}, Ldev/flexy/controlcenter/Layout;->pageCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_46
    if-ltz v0, :cond_2

    invoke-virtual {p1}, Ldev/flexy/controlcenter/Layout;->pageCount()I

    move-result v1

    const/4 v2, 0x1

    if-le v1, v2, :cond_2

    .line 1350
    invoke-virtual {p8}, Ldev/flexy/controlcenter/CCView;->page()I

    move-result v1

    if-eq v0, v1, :cond_72

    invoke-virtual {p1, v0}, Ldev/flexy/controlcenter/Layout;->page(I)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_72

    .line 1351
    invoke-virtual {p1, v0}, Ldev/flexy/controlcenter/Layout;->removePage(I)V

    .line 1352
    invoke-virtual {p8}, Ldev/flexy/controlcenter/CCView;->page()I

    move-result v1

    if-ge v0, v1, :cond_72

    invoke-virtual {p8}, Ldev/flexy/controlcenter/CCView;->page()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    const/4 v2, 0x0

    invoke-virtual {p8, v1, v2}, Ldev/flexy/controlcenter/CCView;->goToPage(IZ)V

    .line 1349
    :cond_72
    add-int/lit8 v0, v0, -0x1

    goto :goto_46

    .line 1332
    :cond_75
    if-eqz p3, :cond_94

    .line 1333
    const/4 v0, 0x0

    move v2, v0

    :goto_79
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v2, v0, :cond_94

    .line 1334
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/Layout$Placement;

    .line 1335
    if-ne v0, p2, :cond_8b

    .line 1333
    :goto_87
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_79

    .line 1336
    :cond_8b
    aget v3, p4, v2

    iput v3, v0, Ldev/flexy/controlcenter/Layout$Placement;->col:I

    .line 1337
    aget v3, p5, v2

    iput v3, v0, Ldev/flexy/controlcenter/Layout$Placement;->row:I

    goto :goto_87

    .line 1340
    :cond_94
    iget v2, p2, Ldev/flexy/controlcenter/Layout$Placement;->col:I

    iget v3, p2, Ldev/flexy/controlcenter/Layout$Placement;->row:I

    iget v4, p2, Ldev/flexy/controlcenter/Layout$Placement;->w:I

    iget v5, p2, Ldev/flexy/controlcenter/Layout$Placement;->h:I

    move-object v0, p1

    move-object v6, p2

    invoke-virtual/range {v0 .. v6}, Ldev/flexy/controlcenter/Layout;->fits(IIIIILdev/flexy/controlcenter/Layout$Placement;)Z

    move-result v0

    if-nez v0, :cond_40

    .line 1341
    iget v2, p2, Ldev/flexy/controlcenter/Layout$Placement;->w:I

    iget v3, p2, Ldev/flexy/controlcenter/Layout$Placement;->h:I

    move-object v0, p0

    move-object v1, p2

    move v4, p6

    move v5, p7

    invoke-static/range {v0 .. v5}, Ldev/flexy/controlcenter/EditGrid;->nearestFree(Ljava/util/List;Ldev/flexy/controlcenter/Layout$Placement;IIII)[I

    move-result-object v0

    .line 1342
    if-eqz v0, :cond_40

    .line 1343
    const/4 v1, 0x0

    aget v1, v0, v1

    iput v1, p2, Ldev/flexy/controlcenter/Layout$Placement;->col:I

    .line 1344
    const/4 v1, 0x1

    aget v0, v0, v1

    iput v0, p2, Ldev/flexy/controlcenter/Layout$Placement;->row:I

    goto :goto_40
.end method

.method static synthetic lambda$enter$0()V
    .registers 2

    .prologue
    .line 262
    :try_start_0
    invoke-static {}, Ldev/flexy/controlcenter/ControlCenter;->current()Ldev/flexy/controlcenter/CCView;

    move-result-object v0

    .line 263
    if-eqz v0, :cond_16

    invoke-virtual {v0}, Ldev/flexy/controlcenter/CCView;->shown()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-virtual {v0}, Ldev/flexy/controlcenter/CCView;->isEditing()Z

    move-result v1

    if-nez v1, :cond_16

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/CCView;->setEditing(Z)V
    :try_end_16
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_16} :catch_17

    .line 267
    :cond_16
    :goto_16
    return-void

    .line 264
    :catch_17
    move-exception v0

    .line 265
    const-string v1, "edit after unlock"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_16
.end method

.method static synthetic lambda$frame$1(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Layout$Placement;)V
    .registers 4

    .prologue
    .line 442
    const/4 v0, 0x1

    :try_start_1
    invoke-static {p0, p1, v0}, Ldev/flexy/controlcenter/EditMode;->removeNow(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Layout$Placement;Z)V
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_4} :catch_5

    .line 446
    :goto_4
    return-void

    .line 443
    :catch_5
    move-exception v0

    .line 444
    const-string v1, "edit: remove"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_4
.end method

.method static synthetic lambda$movePage$5(Ldev/flexy/controlcenter/Layout;ILdev/flexy/controlcenter/Layout$Placement;[II)V
    .registers 6

    .prologue
    .line 1272
    iget-object v0, p0, Ldev/flexy/controlcenter/Layout;->pages:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 1273
    const/4 v0, 0x0

    aget v0, p3, v0

    iput v0, p2, Ldev/flexy/controlcenter/Layout$Placement;->col:I

    .line 1274
    const/4 v0, 0x1

    aget v0, p3, v0

    iput v0, p2, Ldev/flexy/controlcenter/Layout$Placement;->row:I

    .line 1275
    iget-object v0, p0, Ldev/flexy/controlcenter/Layout;->pages:Ljava/util/List;

    invoke-interface {v0, p4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1276
    return-void
.end method

.method static synthetic lambda$removeNow$7(Ljava/util/List;Ldev/flexy/controlcenter/Layout$Placement;Ldev/flexy/controlcenter/Layout;I)V
    .registers 6

    .prologue
    .line 1387
    invoke-interface {p0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 1388
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_13

    invoke-virtual {p2}, Ldev/flexy/controlcenter/Layout;->pageCount()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_13

    invoke-virtual {p2, p3}, Ldev/flexy/controlcenter/Layout;->removePage(I)V

    .line 1389
    :cond_13
    return-void
.end method

.method static synthetic lambda$resizeMove$8(Ldev/flexy/controlcenter/Layout$Placement;II)V
    .registers 3

    .prologue
    .line 1434
    iput p1, p0, Ldev/flexy/controlcenter/Layout$Placement;->w:I

    .line 1435
    iput p2, p0, Ldev/flexy/controlcenter/Layout$Placement;->h:I

    .line 1436
    return-void
.end method

.method static synthetic lambda$static$10()V
    .registers 2

    .prologue
    .line 1641
    :try_start_0
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->view:Ldev/flexy/controlcenter/CCView;

    .line 1642
    if-eqz v0, :cond_18

    invoke-virtual {v0}, Ldev/flexy/controlcenter/CCView;->isEditing()Z

    move-result v1

    if-eqz v1, :cond_18

    invoke-virtual {v0}, Ldev/flexy/controlcenter/CCView;->hasPanel()Z

    move-result v1

    if-nez v1, :cond_18

    sget-object v1, Ldev/flexy/controlcenter/EditMode;->lifted:Ldev/flexy/controlcenter/Module;

    if-nez v1, :cond_18

    .line 1643
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/CCView;->setEditing(Z)V
    :try_end_18
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_18} :catch_19

    .line 1648
    :cond_18
    :goto_18
    return-void

    .line 1645
    :catch_19
    move-exception v0

    .line 1646
    const-string v1, "edit: leave on tap"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_18
.end method

.method static synthetic lambda$static$2()V
    .registers 3

    .prologue
    const/4 v2, 0x1

    .line 1094
    :try_start_1
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->view:Ldev/flexy/controlcenter/CCView;

    .line 1095
    if-eqz v0, :cond_15

    sget v1, Ldev/flexy/controlcenter/EditMode;->gesture:I

    if-ne v1, v2, :cond_15

    sget-object v1, Ldev/flexy/controlcenter/EditMode;->lifted:Ldev/flexy/controlcenter/Module;

    if-nez v1, :cond_15

    sget-boolean v1, Ldev/flexy/controlcenter/EditMode;->moved:Z

    if-nez v1, :cond_15

    const/4 v1, 0x1

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/EditMode;->lift(Ldev/flexy/controlcenter/CCView;Z)V
    :try_end_15
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_15} :catch_16

    .line 1099
    :cond_15
    :goto_15
    return-void

    .line 1096
    :catch_16
    move-exception v0

    .line 1097
    const-string v1, "edit: lift"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_15
.end method

.method static synthetic lambda$static$3()V
    .registers 3

    .prologue
    .line 1161
    :try_start_0
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->view:Ldev/flexy/controlcenter/CCView;

    .line 1162
    if-eqz v0, :cond_f

    sget-object v1, Ldev/flexy/controlcenter/EditMode;->lifted:Ldev/flexy/controlcenter/Module;

    if-eqz v1, :cond_f

    sget v1, Ldev/flexy/controlcenter/EditMode;->wantCol:I

    sget v2, Ldev/flexy/controlcenter/EditMode;->wantRow:I

    invoke-static {v0, v1, v2}, Ldev/flexy/controlcenter/EditMode;->retarget(Ldev/flexy/controlcenter/CCView;II)V
    :try_end_f
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_f} :catch_10

    .line 1166
    :cond_f
    :goto_f
    return-void

    .line 1163
    :catch_10
    move-exception v0

    .line 1164
    const-string v1, "edit: target"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_f
.end method

.method static synthetic lambda$static$4()V
    .registers 2

    .prologue
    .line 1220
    :try_start_0
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->view:Ldev/flexy/controlcenter/CCView;

    .line 1221
    if-eqz v0, :cond_b

    sget-object v1, Ldev/flexy/controlcenter/EditMode;->lifted:Ldev/flexy/controlcenter/Module;

    if-eqz v1, :cond_b

    invoke-static {v0}, Ldev/flexy/controlcenter/EditMode;->edgeDwell(Ldev/flexy/controlcenter/CCView;)V
    :try_end_b
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_b} :catch_c

    .line 1225
    :cond_b
    :goto_b
    return-void

    .line 1222
    :catch_c
    move-exception v0

    .line 1223
    const-string v1, "edit: page"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_b
.end method

.method private static lift(Ldev/flexy/controlcenter/CCView;Z)V
    .registers 9

    .prologue
    const/4 v6, 0x0

    .line 1104
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->gModule:Ldev/flexy/controlcenter/Module;

    .line 1105
    sget-object v1, Ldev/flexy/controlcenter/EditMode;->gPlacement:Ldev/flexy/controlcenter/Layout$Placement;

    .line 1106
    if-eqz v0, :cond_9

    if-nez v1, :cond_a

    .line 1122
    :cond_9
    :goto_9
    return-void

    .line 1107
    :cond_a
    sput-object v0, Ldev/flexy/controlcenter/EditMode;->lifted:Ldev/flexy/controlcenter/Module;

    .line 1108
    sput-object v1, Ldev/flexy/controlcenter/EditMode;->liftedPl:Ldev/flexy/controlcenter/Layout$Placement;

    .line 1109
    sput-object v6, Ldev/flexy/controlcenter/EditMode;->landingPl:Ldev/flexy/controlcenter/Layout$Placement;

    .line 1110
    invoke-static {v0}, Ldev/flexy/controlcenter/EditMode;->anim(Ldev/flexy/controlcenter/Module;)Ldev/flexy/controlcenter/EditMode$Anim;

    move-result-object v2

    .line 1111
    const/4 v3, 0x1

    iput-boolean v3, v2, Ldev/flexy/controlcenter/EditMode$Anim;->follow:Z

    .line 1112
    iget-object v2, v2, Ldev/flexy/controlcenter/EditMode$Anim;->scale:Ldev/flexy/controlcenter/Glass$Spring;

    const v3, 0x3f866666    # 1.05f

    const/high16 v4, 0x3e800000    # 0.25f

    const v5, 0x3f4ccccd    # 0.8f

    invoke-virtual {v2, v3, v4, v5}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 1114
    sget v2, Ldev/flexy/controlcenter/EditMode;->downX:F

    iget-object v3, v0, Ldev/flexy/controlcenter/Module;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    iget v4, v0, Ldev/flexy/controlcenter/Module;->editDx:F

    add-float/2addr v3, v4

    sub-float/2addr v2, v3

    sput v2, Ldev/flexy/controlcenter/EditMode;->grabX:F

    .line 1115
    sget v2, Ldev/flexy/controlcenter/EditMode;->downY:F

    iget-object v3, v0, Ldev/flexy/controlcenter/Module;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    iget v4, v0, Ldev/flexy/controlcenter/Module;->editDy:F

    add-float/2addr v3, v4

    iget v0, v0, Ldev/flexy/controlcenter/Module;->page:I

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/CCView;->pageOffset(I)F

    move-result v0

    add-float/2addr v0, v3

    sub-float v0, v2, v0

    sput v0, Ldev/flexy/controlcenter/EditMode;->grabY:F

    .line 1116
    iget v0, v1, Ldev/flexy/controlcenter/Layout$Placement;->col:I

    sput v0, Ldev/flexy/controlcenter/EditMode;->targetCol:I

    .line 1117
    iget v0, v1, Ldev/flexy/controlcenter/Layout$Placement;->row:I

    sput v0, Ldev/flexy/controlcenter/EditMode;->targetRow:I

    .line 1118
    sput-object v6, Ldev/flexy/controlcenter/EditMode;->tentList:Ljava/util/List;

    .line 1119
    if-eqz p1, :cond_5f

    const/4 v0, 0x0

    :goto_55
    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/CCView;->haptic(I)V

    .line 1120
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->disallowShade()V

    .line 1121
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->invalidateSoon()V

    goto :goto_9

    .line 1119
    :cond_5f
    const/4 v0, 0x4

    goto :goto_55
.end method

.method static moduleFor(Ldev/flexy/controlcenter/CCView;ILdev/flexy/controlcenter/Layout$Placement;)Ldev/flexy/controlcenter/Module;
    .registers 9

    .prologue
    const/4 v2, 0x0

    .line 1597
    if-ltz p1, :cond_5

    if-nez p2, :cond_7

    :cond_5
    move-object v0, v2

    .line 1603
    :cond_6
    :goto_6
    return-object v0

    .line 1598
    :cond_7
    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/CCView;->modules(I)Ljava/util/List;

    move-result-object v3

    .line 1599
    const/4 v0, 0x0

    move v1, v0

    :goto_d
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_33

    .line 1600
    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/Module;

    .line 1601
    iget v4, v0, Ldev/flexy/controlcenter/Module;->col:I

    iget v5, p2, Ldev/flexy/controlcenter/Layout$Placement;->col:I

    if-ne v4, v5, :cond_2f

    iget v4, v0, Ldev/flexy/controlcenter/Module;->row:I

    iget v5, p2, Ldev/flexy/controlcenter/Layout$Placement;->row:I

    if-ne v4, v5, :cond_2f

    iget-object v4, v0, Ldev/flexy/controlcenter/Module;->id:Ljava/lang/String;

    iget-object v5, p2, Ldev/flexy/controlcenter/Layout$Placement;->id:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_6

    .line 1599
    :cond_2f
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_d

    :cond_33
    move-object v0, v2

    .line 1603
    goto :goto_6
.end method

.method private static movePage(Ldev/flexy/controlcenter/CCView;IZ)V
    .registers 8

    .prologue
    .line 1255
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->layout()Ldev/flexy/controlcenter/Layout;

    move-result-object v0

    .line 1256
    sget-object v1, Ldev/flexy/controlcenter/EditMode;->liftedPl:Ldev/flexy/controlcenter/Layout$Placement;

    .line 1257
    invoke-static {v0, v1}, Ldev/flexy/controlcenter/EditMode;->pageOf(Ldev/flexy/controlcenter/Layout;Ldev/flexy/controlcenter/Layout$Placement;)I

    move-result v2

    .line 1258
    if-gez v2, :cond_d

    .line 1282
    :cond_c
    :goto_c
    return-void

    .line 1259
    :cond_d
    if-eqz p2, :cond_28

    .line 1260
    invoke-virtual {v0}, Ldev/flexy/controlcenter/Layout;->addPage()I

    move-result p1

    .line 1264
    :cond_13
    iget v3, v1, Ldev/flexy/controlcenter/Layout$Placement;->w:I

    iget v4, v1, Ldev/flexy/controlcenter/Layout$Placement;->h:I

    invoke-virtual {v0, p1, v3, v4}, Ldev/flexy/controlcenter/Layout;->firstFree(III)[I

    move-result-object v3

    .line 1265
    if-nez v3, :cond_33

    .line 1266
    if-eqz p2, :cond_22

    invoke-virtual {v0, p1}, Ldev/flexy/controlcenter/Layout;->removePage(I)V

    .line 1267
    :cond_22
    const/16 v0, 0x11

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/CCView;->haptic(I)V

    goto :goto_c

    .line 1261
    :cond_28
    if-ltz p1, :cond_c

    invoke-virtual {v0}, Ldev/flexy/controlcenter/Layout;->pageCount()I

    move-result v3

    if-ge p1, v3, :cond_c

    if-ne p1, v2, :cond_13

    goto :goto_c

    .line 1271
    :cond_33
    invoke-static {v0, v2, v1, v3, p1}, Ldev/flexy/controlcenter/EditMode$$Lambda$3;->lambdaFactory$(Ldev/flexy/controlcenter/Layout;ILdev/flexy/controlcenter/Layout$Placement;[II)Ljava/lang/Runnable;

    move-result-object v0

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/EditMode;->commit(Ldev/flexy/controlcenter/CCView;Ljava/lang/Runnable;)V

    .line 1277
    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Ldev/flexy/controlcenter/CCView;->goToPage(IZ)V

    .line 1278
    const/4 v0, -0x1

    sput v0, Ldev/flexy/controlcenter/EditMode;->wantRow:I

    sput v0, Ldev/flexy/controlcenter/EditMode;->wantCol:I

    .line 1279
    iget v0, v1, Ldev/flexy/controlcenter/Layout$Placement;->col:I

    sput v0, Ldev/flexy/controlcenter/EditMode;->targetCol:I

    .line 1280
    iget v0, v1, Ldev/flexy/controlcenter/Layout$Placement;->row:I

    sput v0, Ldev/flexy/controlcenter/EditMode;->targetRow:I

    .line 1281
    const/4 v0, 0x0

    sput-object v0, Ldev/flexy/controlcenter/EditMode;->tentList:Ljava/util/List;

    goto :goto_c
.end method

.method private static needsUnlock()Z
    .registers 6

    .prologue
    const/4 v4, 0x0

    const/4 v3, 0x1

    .line 293
    :try_start_2
    invoke-static {}, Ldev/flexy/controlcenter/Sys;->keyguardState()Ljava/lang/Object;

    move-result-object v2

    .line 294
    if-eqz v2, :cond_33

    .line 295
    const-string v1, "mShowing"

    invoke-static {v2, v1}, Ldev/flexy/controlcenter/Sys;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 296
    const-string v5, "mCanDismissLockScreen"

    invoke-static {v2, v5}, Ldev/flexy/controlcenter/Sys;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 297
    instance-of v5, v1, Ljava/lang/Boolean;

    if-eqz v5, :cond_33

    instance-of v5, v2, Ljava/lang/Boolean;

    if-eqz v5, :cond_33

    .line 298
    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_31

    move-object v0, v2

    check-cast v0, Ljava/lang/Boolean;

    move-object v1, v0

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-nez v1, :cond_31

    move v1, v3

    :goto_2f
    move v3, v1

    .line 309
    :cond_30
    :goto_30
    return v3

    :cond_31
    move v1, v4

    .line 298
    goto :goto_2f

    .line 301
    :cond_33
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->context()Landroid/content/Context;

    move-result-object v1

    .line 302
    if-eqz v1, :cond_51

    .line 303
    const-class v2, Landroid/app/KeyguardManager;

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/KeyguardManager;

    .line 304
    :goto_41
    if-eqz v1, :cond_53

    invoke-virtual {v1}, Landroid/app/KeyguardManager;->isKeyguardLocked()Z

    move-result v2

    if-eqz v2, :cond_4f

    invoke-virtual {v1}, Landroid/app/KeyguardManager;->isDeviceLocked()Z

    move-result v1

    if-nez v1, :cond_30

    :cond_4f
    move v3, v4

    goto :goto_30

    .line 303
    :cond_51
    const/4 v1, 0x0

    goto :goto_41

    .line 305
    :cond_53
    invoke-static {}, Ldev/flexy/controlcenter/CCHost;->lockScreenUp()Z
    :try_end_56
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_56} :catch_58

    move-result v3

    goto :goto_30

    .line 306
    :catch_58
    move-exception v1

    .line 307
    const-string v2, "edit: keyguard"

    invoke-static {v2, v1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_30
.end method

.method private static newPage(Ldev/flexy/controlcenter/CCView;)V
    .registers 4

    .prologue
    .line 1460
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->layout()Ldev/flexy/controlcenter/Layout;

    move-result-object v1

    .line 1461
    invoke-virtual {v1}, Ldev/flexy/controlcenter/Layout;->pageCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .line 1463
    if-ltz v0, :cond_1b

    invoke-virtual {v1, v0}, Ldev/flexy/controlcenter/Layout;->page(I)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1b

    .line 1470
    :goto_16
    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Ldev/flexy/controlcenter/CCView;->goToPage(IZ)V

    .line 1471
    return-void

    .line 1466
    :cond_1b
    invoke-virtual {v1}, Ldev/flexy/controlcenter/Layout;->addPage()I

    move-result v0

    .line 1467
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->relayout()V

    .line 1468
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->saveLayout()V

    goto :goto_16
.end method

.method private static occupancy(Ldev/flexy/controlcenter/Layout;I)V
    .registers 13

    .prologue
    const/4 v2, 0x1

    const/4 v0, 0x0

    .line 585
    sget-object v1, Ldev/flexy/controlcenter/EditMode;->OCC:[Z

    invoke-static {v1, v0}, Ljava/util/Arrays;->fill([ZZ)V

    .line 586
    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/Layout;->page(I)Ljava/util/List;

    move-result-object v8

    .line 587
    sget-object v1, Ldev/flexy/controlcenter/EditMode;->tentList:Ljava/util/List;

    if-ne v1, v8, :cond_2e

    sget-object v1, Ldev/flexy/controlcenter/EditMode;->tentCol:[I

    array-length v1, v1

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v3

    if-ne v1, v3, :cond_2e

    move v1, v2

    :goto_19
    move v3, v0

    .line 588
    :goto_1a
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v0

    if-ge v3, v0, :cond_66

    .line 589
    invoke-interface {v8, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/Layout$Placement;

    .line 590
    sget-object v4, Ldev/flexy/controlcenter/EditMode;->liftedPl:Ldev/flexy/controlcenter/Layout$Placement;

    if-ne v0, v4, :cond_30

    .line 588
    :cond_2a
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_1a

    :cond_2e
    move v1, v0

    .line 587
    goto :goto_19

    .line 591
    :cond_30
    if-eqz v1, :cond_5d

    sget-object v4, Ldev/flexy/controlcenter/EditMode;->tentCol:[I

    aget v7, v4, v3

    .line 592
    :goto_36
    if-eqz v1, :cond_60

    sget-object v4, Ldev/flexy/controlcenter/EditMode;->tentRow:[I

    aget v4, v4, v3

    :goto_3c
    move v5, v4

    .line 593
    :goto_3d
    iget v6, v0, Ldev/flexy/controlcenter/Layout$Placement;->h:I

    add-int/2addr v6, v4

    if-ge v5, v6, :cond_2a

    const/16 v6, 0x8

    if-ge v5, v6, :cond_2a

    move v6, v7

    .line 594
    :goto_47
    iget v9, v0, Ldev/flexy/controlcenter/Layout$Placement;->w:I

    add-int/2addr v9, v7

    if-ge v6, v9, :cond_63

    const/4 v9, 0x4

    if-ge v6, v9, :cond_63

    .line 595
    if-ltz v5, :cond_5a

    if-ltz v6, :cond_5a

    sget-object v9, Ldev/flexy/controlcenter/EditMode;->OCC:[Z

    mul-int/lit8 v10, v5, 0x4

    add-int/2addr v10, v6

    aput-boolean v2, v9, v10

    .line 594
    :cond_5a
    add-int/lit8 v6, v6, 0x1

    goto :goto_47

    .line 591
    :cond_5d
    iget v7, v0, Ldev/flexy/controlcenter/Layout$Placement;->col:I

    goto :goto_36

    .line 592
    :cond_60
    iget v4, v0, Ldev/flexy/controlcenter/Layout$Placement;->row:I

    goto :goto_3c

    .line 593
    :cond_63
    add-int/lit8 v5, v5, 0x1

    goto :goto_3d

    .line 599
    :cond_66
    return-void
.end method

.method static onTouch(Ldev/flexy/controlcenter/CCView;Landroid/view/MotionEvent;FF)Z
    .registers 12

    .prologue
    const/4 v7, 0x2

    const/4 v6, 0x3

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 983
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    packed-switch v2, :pswitch_data_174

    .line 1088
    :goto_b
    :pswitch_b
    return v1

    .line 990
    :pswitch_c
    sget v0, Ldev/flexy/controlcenter/EditMode;->fingerX:F

    sub-float v0, p2, v0

    .line 991
    sget v2, Ldev/flexy/controlcenter/EditMode;->fingerY:F

    sub-float v2, p3, v2

    .line 992
    sget v3, Ldev/flexy/controlcenter/EditMode;->downX:F

    add-float/2addr v3, v0

    sput v3, Ldev/flexy/controlcenter/EditMode;->downX:F

    .line 993
    sget v3, Ldev/flexy/controlcenter/EditMode;->downY:F

    add-float/2addr v3, v2

    sput v3, Ldev/flexy/controlcenter/EditMode;->downY:F

    .line 994
    sget v3, Ldev/flexy/controlcenter/EditMode;->grabX:F

    add-float/2addr v0, v3

    sput v0, Ldev/flexy/controlcenter/EditMode;->grabX:F

    .line 995
    sget v0, Ldev/flexy/controlcenter/EditMode;->grabY:F

    add-float/2addr v0, v2

    sput v0, Ldev/flexy/controlcenter/EditMode;->grabY:F

    .line 996
    sput p2, Ldev/flexy/controlcenter/EditMode;->fingerX:F

    .line 997
    sput p3, Ldev/flexy/controlcenter/EditMode;->fingerY:F

    goto :goto_b

    .line 1001
    :pswitch_2d
    invoke-static {p0}, Ldev/flexy/controlcenter/EditMode;->resetGesture(Ldev/flexy/controlcenter/CCView;)V

    .line 1002
    invoke-static {p0, p2, p3}, Ldev/flexy/controlcenter/EditMode;->hit(Ldev/flexy/controlcenter/CCView;FF)Ldev/flexy/controlcenter/EditMode$Hit;

    move-result-object v2

    .line 1003
    iget v3, v2, Ldev/flexy/controlcenter/EditMode$Hit;->what:I

    if-nez v3, :cond_52

    .line 1007
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->page()I

    move-result v1

    if-lez v1, :cond_50

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x42400000    # 48.0f

    sget v3, Ldev/flexy/controlcenter/EditMode;->density:F

    mul-float/2addr v2, v3

    sub-float/2addr v1, v2

    cmpg-float v1, p3, v1

    if-gez v1, :cond_50

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->disallowShade()V

    :cond_50
    move v1, v0

    .line 1008
    goto :goto_b

    .line 1010
    :cond_52
    iget v3, v2, Ldev/flexy/controlcenter/EditMode$Hit;->what:I

    sput v3, Ldev/flexy/controlcenter/EditMode;->gesture:I

    .line 1011
    iget-object v3, v2, Ldev/flexy/controlcenter/EditMode$Hit;->m:Ldev/flexy/controlcenter/Module;

    sput-object v3, Ldev/flexy/controlcenter/EditMode;->gModule:Ldev/flexy/controlcenter/Module;

    .line 1012
    iget-object v3, v2, Ldev/flexy/controlcenter/EditMode$Hit;->p:Ldev/flexy/controlcenter/Layout$Placement;

    sput-object v3, Ldev/flexy/controlcenter/EditMode;->gPlacement:Ldev/flexy/controlcenter/Layout$Placement;

    .line 1013
    sput p2, Ldev/flexy/controlcenter/EditMode;->fingerX:F

    sput p2, Ldev/flexy/controlcenter/EditMode;->downX:F

    .line 1014
    sput p3, Ldev/flexy/controlcenter/EditMode;->fingerY:F

    sput p3, Ldev/flexy/controlcenter/EditMode;->downY:F

    .line 1015
    sput-boolean v0, Ldev/flexy/controlcenter/EditMode;->moved:Z

    .line 1016
    sget v3, Ldev/flexy/controlcenter/EditMode;->gesture:I

    packed-switch v3, :pswitch_data_186

    .line 1041
    :goto_6d
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    goto :goto_b

    .line 1018
    :pswitch_71
    sget-object v2, Ldev/flexy/controlcenter/EditMode;->gPlacement:Ldev/flexy/controlcenter/Layout$Placement;

    if-eqz v2, :cond_79

    sget-object v2, Ldev/flexy/controlcenter/EditMode;->gModule:Ldev/flexy/controlcenter/Module;

    if-nez v2, :cond_7c

    .line 1019
    :cond_79
    sput v0, Ldev/flexy/controlcenter/EditMode;->gesture:I

    goto :goto_b

    .line 1022
    :cond_7c
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->LIFT_RUN:Ljava/lang/Runnable;

    const-wide/16 v2, 0x12c

    invoke-virtual {p0, v0, v2, v3}, Ldev/flexy/controlcenter/CCView;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_6d

    .line 1025
    :pswitch_84
    sput-boolean v1, Ldev/flexy/controlcenter/EditMode;->badgeDown:Z

    .line 1027
    sget-object v3, Ldev/flexy/controlcenter/EditMode;->gModule:Ldev/flexy/controlcenter/Module;

    if-eqz v3, :cond_ac

    sget-object v3, Ldev/flexy/controlcenter/EditMode;->gPlacement:Ldev/flexy/controlcenter/Layout$Placement;

    if-eqz v3, :cond_ac

    sget-object v3, Ldev/flexy/controlcenter/EditMode;->gModule:Ldev/flexy/controlcenter/Module;

    iget-object v3, v3, Ldev/flexy/controlcenter/Module;->bounds:Landroid/graphics/RectF;

    sget-object v4, Ldev/flexy/controlcenter/EditMode;->gModule:Ldev/flexy/controlcenter/Module;

    sget-object v5, Ldev/flexy/controlcenter/EditMode;->gModule:Ldev/flexy/controlcenter/Module;

    iget-object v5, v5, Ldev/flexy/controlcenter/Module;->bounds:Landroid/graphics/RectF;

    .line 1028
    invoke-virtual {v4, p0, v5}, Ldev/flexy/controlcenter/Module;->radius(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;)F

    move-result v4

    iget v2, v2, Ldev/flexy/controlcenter/EditMode$Hit;->page:I

    .line 1029
    invoke-virtual {p0, v2, p3}, Ldev/flexy/controlcenter/CCView;->toPageY(IF)F

    move-result v2

    .line 1028
    invoke-static {v3, v4, p2, v2}, Ldev/flexy/controlcenter/EditMode;->outlineDist(Landroid/graphics/RectF;FFF)F

    move-result v2

    const/4 v3, 0x0

    cmpg-float v2, v2, v3

    if-gez v2, :cond_ac

    move v0, v1

    :cond_ac
    sput-boolean v0, Ldev/flexy/controlcenter/EditMode;->badgeInBody:Z

    goto :goto_6d

    .line 1032
    :pswitch_af
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->gModule:Ldev/flexy/controlcenter/Module;

    iget-object v0, v0, Ldev/flexy/controlcenter/Module;->bounds:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->right:F

    sput v0, Ldev/flexy/controlcenter/EditMode;->startRight:F

    .line 1033
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->gModule:Ldev/flexy/controlcenter/Module;

    iget-object v0, v0, Ldev/flexy/controlcenter/Module;->bounds:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    sput v0, Ldev/flexy/controlcenter/EditMode;->startBottom:F

    goto :goto_6d

    .line 1036
    :pswitch_c0
    sput-boolean v1, Ldev/flexy/controlcenter/EditMode;->addDown:Z

    goto :goto_6d

    .line 1045
    :pswitch_c3
    sput p2, Ldev/flexy/controlcenter/EditMode;->fingerX:F

    .line 1046
    sput p3, Ldev/flexy/controlcenter/EditMode;->fingerY:F

    .line 1047
    sget-boolean v2, Ldev/flexy/controlcenter/EditMode;->moved:Z

    if-nez v2, :cond_100

    sget v2, Ldev/flexy/controlcenter/EditMode;->downX:F

    sub-float v2, p2, v2

    float-to-double v2, v2

    sget v4, Ldev/flexy/controlcenter/EditMode;->downY:F

    sub-float v4, p3, v4

    float-to-double v4, v4

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v2

    sget v4, Ldev/flexy/controlcenter/EditMode;->slop:I

    int-to-double v4, v4

    cmpl-double v2, v2, v4

    if-lez v2, :cond_100

    .line 1048
    sput-boolean v1, Ldev/flexy/controlcenter/EditMode;->moved:Z

    .line 1049
    sput-boolean v0, Ldev/flexy/controlcenter/EditMode;->badgeDown:Z

    .line 1050
    sput-boolean v0, Ldev/flexy/controlcenter/EditMode;->addDown:Z

    .line 1051
    sget v2, Ldev/flexy/controlcenter/EditMode;->gesture:I

    if-ne v2, v7, :cond_f0

    sget-boolean v2, Ldev/flexy/controlcenter/EditMode;->badgeInBody:Z

    if-eqz v2, :cond_f0

    sput v1, Ldev/flexy/controlcenter/EditMode;->gesture:I

    .line 1052
    :cond_f0
    sget v2, Ldev/flexy/controlcenter/EditMode;->gesture:I

    if-ne v2, v1, :cond_100

    sget-object v2, Ldev/flexy/controlcenter/EditMode;->lifted:Ldev/flexy/controlcenter/Module;

    if-nez v2, :cond_100

    .line 1053
    sget-object v2, Ldev/flexy/controlcenter/EditMode;->LIFT_RUN:Ljava/lang/Runnable;

    invoke-virtual {p0, v2}, Ldev/flexy/controlcenter/CCView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 1054
    invoke-static {p0, v0}, Ldev/flexy/controlcenter/EditMode;->lift(Ldev/flexy/controlcenter/CCView;Z)V

    .line 1057
    :cond_100
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->lifted:Ldev/flexy/controlcenter/Module;

    if-eqz v0, :cond_10c

    invoke-static {p0, p2, p3}, Ldev/flexy/controlcenter/EditMode;->dragMove(Ldev/flexy/controlcenter/CCView;FF)V

    .line 1059
    :cond_107
    :goto_107
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    goto/16 :goto_b

    .line 1058
    :cond_10c
    sget v0, Ldev/flexy/controlcenter/EditMode;->gesture:I

    if-ne v0, v6, :cond_107

    invoke-static {p0, p2, p3}, Ldev/flexy/controlcenter/EditMode;->resizeMove(Ldev/flexy/controlcenter/CCView;FF)V

    goto :goto_107

    .line 1063
    :pswitch_114
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    if-ne v2, v6, :cond_11b

    move v0, v1

    .line 1064
    :cond_11b
    sget-object v2, Ldev/flexy/controlcenter/EditMode;->LIFT_RUN:Ljava/lang/Runnable;

    invoke-virtual {p0, v2}, Ldev/flexy/controlcenter/CCView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 1065
    sget-object v2, Ldev/flexy/controlcenter/EditMode;->EDGE_RUN:Ljava/lang/Runnable;

    invoke-virtual {p0, v2}, Ldev/flexy/controlcenter/CCView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 1066
    sget-object v2, Ldev/flexy/controlcenter/EditMode;->SETTLE_RUN:Ljava/lang/Runnable;

    invoke-virtual {p0, v2}, Ldev/flexy/controlcenter/CCView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 1068
    :try_start_12a
    sget-object v2, Ldev/flexy/controlcenter/EditMode;->lifted:Ldev/flexy/controlcenter/Module;

    if-eqz v2, :cond_144

    .line 1070
    invoke-static {p0}, Ldev/flexy/controlcenter/EditMode;->drop(Ldev/flexy/controlcenter/CCView;)V

    .line 1080
    :cond_131
    :goto_131
    sget v0, Ldev/flexy/controlcenter/EditMode;->gesture:I

    if-ne v0, v6, :cond_13c

    sget-object v0, Ldev/flexy/controlcenter/EditMode;->gPlacement:Ldev/flexy/controlcenter/Layout$Placement;

    if-eqz v0, :cond_13c

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->saveLayout()V
    :try_end_13c
    .catchall {:try_start_12a .. :try_end_13c} :catchall_15a

    .line 1082
    :cond_13c
    invoke-static {p0}, Ldev/flexy/controlcenter/EditMode;->resetGesture(Ldev/flexy/controlcenter/CCView;)V

    .line 1083
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    goto/16 :goto_b

    .line 1071
    :cond_144
    if-nez v0, :cond_131

    :try_start_146
    sget-boolean v0, Ldev/flexy/controlcenter/EditMode;->moved:Z

    if-nez v0, :cond_131

    .line 1072
    sget v0, Ldev/flexy/controlcenter/EditMode;->gesture:I

    if-ne v0, v7, :cond_162

    sget-object v0, Ldev/flexy/controlcenter/EditMode;->gPlacement:Ldev/flexy/controlcenter/Layout$Placement;

    if-eqz v0, :cond_162

    .line 1073
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->gModule:Ldev/flexy/controlcenter/Module;

    sget-object v2, Ldev/flexy/controlcenter/EditMode;->gPlacement:Ldev/flexy/controlcenter/Layout$Placement;

    invoke-static {p0, v0, v2}, Ldev/flexy/controlcenter/EditMode;->remove(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;Ldev/flexy/controlcenter/Layout$Placement;)V
    :try_end_159
    .catchall {:try_start_146 .. :try_end_159} :catchall_15a

    goto :goto_131

    .line 1082
    :catchall_15a
    move-exception v0

    invoke-static {p0}, Ldev/flexy/controlcenter/EditMode;->resetGesture(Ldev/flexy/controlcenter/CCView;)V

    .line 1083
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    .line 1084
    throw v0

    .line 1074
    :cond_162
    :try_start_162
    sget v0, Ldev/flexy/controlcenter/EditMode;->gesture:I

    const/4 v2, 0x4

    if-ne v0, v2, :cond_16b

    .line 1075
    invoke-static {p0}, Ldev/flexy/controlcenter/EditGallery;->open(Ldev/flexy/controlcenter/CCView;)V

    goto :goto_131

    .line 1076
    :cond_16b
    sget v0, Ldev/flexy/controlcenter/EditMode;->gesture:I

    const/4 v2, 0x5

    if-ne v0, v2, :cond_131

    .line 1077
    invoke-static {p0}, Ldev/flexy/controlcenter/EditMode;->newPage(Ldev/flexy/controlcenter/CCView;)V
    :try_end_173
    .catchall {:try_start_162 .. :try_end_173} :catchall_15a

    goto :goto_131

    .line 983
    :pswitch_data_174
    .packed-switch 0x0
        :pswitch_2d
        :pswitch_114
        :pswitch_c3
        :pswitch_114
        :pswitch_b
        :pswitch_b
        :pswitch_c
    .end packed-switch

    .line 1016
    :pswitch_data_186
    .packed-switch 0x1
        :pswitch_71
        :pswitch_84
        :pswitch_af
        :pswitch_c0
    .end packed-switch
.end method

.method private static outlineDist(Landroid/graphics/RectF;FFF)F
    .registers 13

    .prologue
    const/high16 v4, 0x40000000    # 2.0f

    const/4 v8, 0x0

    .line 750
    invoke-virtual {p0}, Landroid/graphics/RectF;->width()F

    move-result v0

    invoke-virtual {p0}, Landroid/graphics/RectF;->height()F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    div-float/2addr v0, v4

    invoke-static {p1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v8, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 751
    invoke-virtual {p0}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    sub-float v1, p2, v1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    invoke-virtual {p0}, Landroid/graphics/RectF;->width()F

    move-result v2

    div-float/2addr v2, v4

    sub-float/2addr v2, v0

    sub-float/2addr v1, v2

    .line 752
    invoke-virtual {p0}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    sub-float v2, p3, v2

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    invoke-virtual {p0}, Landroid/graphics/RectF;->height()F

    move-result v3

    div-float/2addr v3, v4

    sub-float/2addr v3, v0

    sub-float/2addr v2, v3

    .line 753
    invoke-static {v1, v8}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 754
    invoke-static {v2, v8}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 755
    float-to-double v6, v3

    float-to-double v4, v4

    invoke-static {v6, v7, v4, v5}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v4

    double-to-float v3, v4

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-static {v1, v8}, Ljava/lang/Math;->min(FF)F

    move-result v1

    add-float/2addr v1, v3

    sub-float v0, v1, v0

    return v0
.end method

.method private static ownAlpha(Ldev/flexy/controlcenter/CCView;F)F
    .registers 4

    .prologue
    .line 549
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->editProgress()F

    move-result v0

    .line 550
    const v1, 0x3ca3d70a    # 0.02f

    cmpg-float v1, v0, v1

    if-gez v1, :cond_c

    .line 551
    :goto_b
    return p1

    :cond_c
    const/high16 v1, 0x3f800000    # 1.0f

    div-float v0, p1, v0

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result p1

    goto :goto_b
.end method

.method static pageOf(Ldev/flexy/controlcenter/Layout;Ldev/flexy/controlcenter/Layout$Placement;)I
    .registers 7

    .prologue
    const/4 v2, 0x0

    .line 1616
    move v1, v2

    :goto_2
    invoke-virtual {p0}, Ldev/flexy/controlcenter/Layout;->pageCount()I

    move-result v0

    if-ge v1, v0, :cond_25

    .line 1617
    iget-object v0, p0, Ldev/flexy/controlcenter/Layout;->pages:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    move v3, v2

    .line 1618
    :goto_11
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_21

    .line 1619
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, p1, :cond_1e

    .line 1622
    :goto_1d
    return v1

    .line 1618
    :cond_1e
    add-int/lit8 v3, v3, 0x1

    goto :goto_11

    .line 1616
    :cond_21
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_2

    .line 1622
    :cond_25
    const/4 v1, -0x1

    goto :goto_1d
.end method

.method private static placementOf(Ldev/flexy/controlcenter/Layout;ILdev/flexy/controlcenter/Module;)Ldev/flexy/controlcenter/Layout$Placement;
    .registers 8

    .prologue
    .line 1607
    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/Layout;->page(I)Ljava/util/List;

    move-result-object v2

    .line 1608
    const/4 v0, 0x0

    move v1, v0

    :goto_6
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_2d

    .line 1609
    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/Layout$Placement;

    .line 1610
    iget v3, p2, Ldev/flexy/controlcenter/Module;->col:I

    iget v4, v0, Ldev/flexy/controlcenter/Layout$Placement;->col:I

    if-ne v3, v4, :cond_29

    iget v3, p2, Ldev/flexy/controlcenter/Module;->row:I

    iget v4, v0, Ldev/flexy/controlcenter/Layout$Placement;->row:I

    if-ne v3, v4, :cond_29

    iget-object v3, p2, Ldev/flexy/controlcenter/Module;->id:Ljava/lang/String;

    iget-object v4, v0, Ldev/flexy/controlcenter/Layout$Placement;->id:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_29

    .line 1612
    :goto_28
    return-object v0

    .line 1608
    :cond_29
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_6

    .line 1612
    :cond_2d
    const/4 v0, 0x0

    goto :goto_28
.end method

.method private static remove(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;Ldev/flexy/controlcenter/Layout$Placement;)V
    .registers 7

    .prologue
    .line 1368
    if-nez p1, :cond_7

    .line 1369
    const/4 v0, 0x1

    invoke-static {p0, p2, v0}, Ldev/flexy/controlcenter/EditMode;->removeNow(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Layout$Placement;Z)V

    .line 1378
    :cond_6
    :goto_6
    return-void

    .line 1372
    :cond_7
    invoke-static {p1}, Ldev/flexy/controlcenter/EditMode;->anim(Ldev/flexy/controlcenter/Module;)Ldev/flexy/controlcenter/EditMode$Anim;

    move-result-object v0

    .line 1373
    iget-object v1, v0, Ldev/flexy/controlcenter/EditMode$Anim;->removing:Ldev/flexy/controlcenter/Layout$Placement;

    if-nez v1, :cond_6

    .line 1374
    const/4 v1, 0x0

    iput-boolean v1, v0, Ldev/flexy/controlcenter/EditMode$Anim;->follow:Z

    .line 1375
    iput-object p2, v0, Ldev/flexy/controlcenter/EditMode$Anim;->removing:Ldev/flexy/controlcenter/Layout$Placement;

    .line 1376
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iput-wide v2, v0, Ldev/flexy/controlcenter/EditMode$Anim;->removeAt:J

    .line 1377
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->invalidateSoon()V

    goto :goto_6
.end method

.method private static removeNow(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Layout$Placement;Z)V
    .registers 6

    .prologue
    .line 1382
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->layout()Ldev/flexy/controlcenter/Layout;

    move-result-object v1

    .line 1383
    invoke-static {v1, p1}, Ldev/flexy/controlcenter/EditMode;->pageOf(Ldev/flexy/controlcenter/Layout;Ldev/flexy/controlcenter/Layout$Placement;)I

    move-result v2

    .line 1384
    if-gez v2, :cond_b

    .line 1397
    :cond_a
    :goto_a
    return-void

    .line 1385
    :cond_b
    iget-object v0, v1, Ldev/flexy/controlcenter/Layout;->pages:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 1386
    invoke-static {v0, p1, v1, v2}, Ldev/flexy/controlcenter/EditMode$$Lambda$5;->lambdaFactory$(Ljava/util/List;Ldev/flexy/controlcenter/Layout$Placement;Ldev/flexy/controlcenter/Layout;I)Ljava/lang/Runnable;

    move-result-object v1

    invoke-static {p0, v1}, Ldev/flexy/controlcenter/EditMode;->commit(Ldev/flexy/controlcenter/CCView;Ljava/lang/Runnable;)V

    .line 1390
    sget-object v1, Ldev/flexy/controlcenter/EditMode;->tentList:Ljava/util/List;

    if-ne v1, v0, :cond_30

    .line 1393
    const/4 v0, 0x0

    sput-object v0, Ldev/flexy/controlcenter/EditMode;->tentList:Ljava/util/List;

    .line 1394
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->lifted:Ldev/flexy/controlcenter/Module;

    if-eqz v0, :cond_30

    sget v0, Ldev/flexy/controlcenter/EditMode;->wantCol:I

    if-ltz v0, :cond_30

    sget v0, Ldev/flexy/controlcenter/EditMode;->wantCol:I

    sget v1, Ldev/flexy/controlcenter/EditMode;->wantRow:I

    invoke-static {p0, v0, v1}, Ldev/flexy/controlcenter/EditMode;->retarget(Ldev/flexy/controlcenter/CCView;II)V

    .line 1396
    :cond_30
    if-eqz p2, :cond_a

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->saveLayout()V

    goto :goto_a
.end method

.method private static removingOf(Ldev/flexy/controlcenter/Module;)Z
    .registers 5

    .prologue
    const/4 v2, 0x0

    .line 974
    move v1, v2

    :goto_2
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->ANIMS:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v1, v0, :cond_1b

    .line 975
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->ANIMS:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/EditMode$Anim;

    .line 976
    iget-object v3, v0, Ldev/flexy/controlcenter/EditMode$Anim;->m:Ldev/flexy/controlcenter/Module;

    if-ne v3, p0, :cond_1c

    iget-object v0, v0, Ldev/flexy/controlcenter/EditMode$Anim;->removing:Ldev/flexy/controlcenter/Layout$Placement;

    if-eqz v0, :cond_1c

    const/4 v2, 0x1

    .line 978
    :cond_1b
    return v2

    .line 974
    :cond_1c
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_2
.end method

.method private static resetGesture(Ldev/flexy/controlcenter/CCView;)V
    .registers 4

    .prologue
    const/4 v2, -0x1

    const/4 v1, 0x0

    const/4 v0, 0x0

    .line 390
    sput v0, Ldev/flexy/controlcenter/EditMode;->gesture:I

    .line 391
    sput-object v1, Ldev/flexy/controlcenter/EditMode;->gModule:Ldev/flexy/controlcenter/Module;

    .line 392
    sput-object v1, Ldev/flexy/controlcenter/EditMode;->gPlacement:Ldev/flexy/controlcenter/Layout$Placement;

    .line 393
    sput-object v1, Ldev/flexy/controlcenter/EditMode;->lifted:Ldev/flexy/controlcenter/Module;

    .line 394
    sput-object v1, Ldev/flexy/controlcenter/EditMode;->liftedPl:Ldev/flexy/controlcenter/Layout$Placement;

    .line 395
    sput-object v1, Ldev/flexy/controlcenter/EditMode;->tentList:Ljava/util/List;

    .line 396
    sput v2, Ldev/flexy/controlcenter/EditMode;->targetRow:I

    sput v2, Ldev/flexy/controlcenter/EditMode;->targetCol:I

    .line 397
    sput v2, Ldev/flexy/controlcenter/EditMode;->wantRow:I

    sput v2, Ldev/flexy/controlcenter/EditMode;->wantCol:I

    .line 398
    sput v0, Ldev/flexy/controlcenter/EditMode;->zone:I

    .line 399
    sput-boolean v0, Ldev/flexy/controlcenter/EditMode;->badgeDown:Z

    .line 400
    sput-boolean v0, Ldev/flexy/controlcenter/EditMode;->badgeInBody:Z

    .line 401
    sput-boolean v0, Ldev/flexy/controlcenter/EditMode;->addDown:Z

    .line 402
    return-void
.end method

.method private static resetModules(Ldev/flexy/controlcenter/CCView;)V
    .registers 8

    .prologue
    const/4 v2, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    .line 406
    move v1, v2

    :goto_5
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->pageCount()I

    move-result v0

    if-ge v1, v0, :cond_2c

    .line 407
    invoke-virtual {p0, v1}, Ldev/flexy/controlcenter/CCView;->modules(I)Ljava/util/List;

    move-result-object v4

    move v3, v2

    .line 408
    :goto_10
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v0

    if-ge v3, v0, :cond_28

    .line 409
    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/Module;

    .line 410
    iput v5, v0, Ldev/flexy/controlcenter/Module;->editDx:F

    .line 411
    iput v5, v0, Ldev/flexy/controlcenter/Module;->editDy:F

    .line 412
    iput v6, v0, Ldev/flexy/controlcenter/Module;->editScale:F

    .line 413
    iput v6, v0, Ldev/flexy/controlcenter/Module;->editAlpha:F

    .line 408
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_10

    .line 406
    :cond_28
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_5

    .line 416
    :cond_2c
    return-void
.end method

.method private static resizeMove(Ldev/flexy/controlcenter/CCView;FF)V
    .registers 24

    .prologue
    .line 1402
    sget-object v13, Ldev/flexy/controlcenter/EditMode;->gModule:Ldev/flexy/controlcenter/Module;

    .line 1403
    sget-object v8, Ldev/flexy/controlcenter/EditMode;->gPlacement:Ldev/flexy/controlcenter/Layout$Placement;

    .line 1404
    if-eqz v13, :cond_8

    if-nez v8, :cond_9

    .line 1454
    :cond_8
    :goto_8
    return-void

    .line 1405
    :cond_9
    iget-object v2, v8, Ldev/flexy/controlcenter/Layout$Placement;->id:Ljava/lang/String;

    invoke-static {v2}, Ldev/flexy/controlcenter/Modules;->info(Ljava/lang/String;)Ldev/flexy/controlcenter/Modules$Info;

    move-result-object v12

    .line 1406
    if-eqz v12, :cond_8

    iget-object v2, v12, Ldev/flexy/controlcenter/Modules$Info;->sizes:[[I

    if-eqz v2, :cond_8

    iget-object v2, v12, Ldev/flexy/controlcenter/Modules$Info;->sizes:[[I

    array-length v2, v2

    const/4 v3, 0x2

    if-lt v2, v3, :cond_8

    .line 1407
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->layout()Ldev/flexy/controlcenter/Layout;

    move-result-object v14

    .line 1408
    invoke-static {v14, v8}, Ldev/flexy/controlcenter/EditMode;->pageOf(Ldev/flexy/controlcenter/Layout;Ldev/flexy/controlcenter/Layout$Placement;)I

    move-result v15

    .line 1409
    if-ltz v15, :cond_8

    .line 1410
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->u()F

    move-result v2

    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->gap()F

    move-result v3

    add-float v9, v2, v3

    .line 1411
    iget v3, v8, Ldev/flexy/controlcenter/Layout$Placement;->col:I

    iget v4, v8, Ldev/flexy/controlcenter/Layout$Placement;->row:I

    const/4 v5, 0x1

    const/4 v6, 0x1

    sget-object v7, Ldev/flexy/controlcenter/EditMode;->TMP:Landroid/graphics/RectF;

    move-object/from16 v2, p0

    invoke-virtual/range {v2 .. v7}, Ldev/flexy/controlcenter/CCView;->cellRect(IIIILandroid/graphics/RectF;)Landroid/graphics/RectF;

    .line 1413
    sget v2, Ldev/flexy/controlcenter/EditMode;->startRight:F

    sget v3, Ldev/flexy/controlcenter/EditMode;->downX:F

    sub-float v3, p1, v3

    add-float/2addr v2, v3

    sget-object v3, Ldev/flexy/controlcenter/EditMode;->TMP:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    sub-float/2addr v2, v3

    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->gap()F

    move-result v3

    add-float/2addr v2, v3

    div-float v16, v2, v9

    .line 1414
    sget v2, Ldev/flexy/controlcenter/EditMode;->startBottom:F

    sget v3, Ldev/flexy/controlcenter/EditMode;->downY:F

    sub-float v3, p2, v3

    add-float/2addr v2, v3

    sget-object v3, Ldev/flexy/controlcenter/EditMode;->TMP:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    sub-float/2addr v2, v3

    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->gap()F

    move-result v3

    add-float/2addr v2, v3

    div-float v17, v2, v9

    .line 1415
    iget v11, v8, Ldev/flexy/controlcenter/Layout$Placement;->w:I

    .line 1416
    iget v10, v8, Ldev/flexy/controlcenter/Layout$Placement;->h:I

    .line 1417
    iget v2, v8, Ldev/flexy/controlcenter/Layout$Placement;->w:I

    int-to-float v2, v2

    sub-float v2, v2, v16

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    iget v3, v8, Ldev/flexy/controlcenter/Layout$Placement;->h:I

    int-to-float v3, v3

    sub-float v3, v3, v17

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    add-float/2addr v2, v3

    const v3, 0x3c23d70a    # 0.01f

    sub-float v9, v2, v3

    .line 1418
    iget-object v0, v12, Ldev/flexy/controlcenter/Modules$Info;->sizes:[[I

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    array-length v0, v0

    move/from16 v19, v0

    const/4 v2, 0x0

    move v12, v2

    :goto_89
    move/from16 v0, v19

    if-ge v12, v0, :cond_dd

    aget-object v20, v18, v12

    .line 1419
    const/4 v2, 0x0

    aget v2, v20, v2

    iget v3, v8, Ldev/flexy/controlcenter/Layout$Placement;->w:I

    if-ne v2, v3, :cond_a7

    const/4 v2, 0x1

    aget v2, v20, v2

    iget v3, v8, Ldev/flexy/controlcenter/Layout$Placement;->h:I

    if-ne v2, v3, :cond_a7

    move v2, v9

    move v3, v10

    move v4, v11

    .line 1418
    :goto_a0
    add-int/lit8 v5, v12, 0x1

    move v12, v5

    move v9, v2

    move v10, v3

    move v11, v4

    goto :goto_89

    .line 1420
    :cond_a7
    iget v4, v8, Ldev/flexy/controlcenter/Layout$Placement;->col:I

    iget v5, v8, Ldev/flexy/controlcenter/Layout$Placement;->row:I

    const/4 v2, 0x0

    aget v6, v20, v2

    const/4 v2, 0x1

    aget v7, v20, v2

    move-object v2, v14

    move v3, v15

    invoke-virtual/range {v2 .. v8}, Ldev/flexy/controlcenter/Layout;->fits(IIIIILdev/flexy/controlcenter/Layout$Placement;)Z

    move-result v2

    if-nez v2, :cond_bd

    move v2, v9

    move v3, v10

    move v4, v11

    goto :goto_a0

    .line 1421
    :cond_bd
    const/4 v2, 0x0

    aget v2, v20, v2

    int-to-float v2, v2

    sub-float v2, v2, v16

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const/4 v3, 0x1

    aget v3, v20, v3

    int-to-float v3, v3

    sub-float v3, v3, v17

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    add-float/2addr v2, v3

    .line 1422
    cmpg-float v3, v2, v9

    if-gez v3, :cond_18a

    .line 1424
    const/4 v3, 0x0

    aget v4, v20, v3

    .line 1425
    const/4 v3, 0x1

    aget v3, v20, v3

    goto :goto_a0

    .line 1428
    :cond_dd
    iget v2, v8, Ldev/flexy/controlcenter/Layout$Placement;->w:I

    if-ne v11, v2, :cond_e5

    iget v2, v8, Ldev/flexy/controlcenter/Layout$Placement;->h:I

    if-eq v10, v2, :cond_8

    .line 1429
    :cond_e5
    iget-object v2, v13, Ldev/flexy/controlcenter/Module;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    .line 1430
    iget-object v3, v13, Ldev/flexy/controlcenter/Module;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    .line 1433
    invoke-static {v8, v11, v10}, Ldev/flexy/controlcenter/EditMode$$Lambda$6;->lambdaFactory$(Ldev/flexy/controlcenter/Layout$Placement;II)Ljava/lang/Runnable;

    move-result-object v4

    move-object/from16 v0, p0

    invoke-static {v0, v4}, Ldev/flexy/controlcenter/EditMode;->commit(Ldev/flexy/controlcenter/CCView;Ljava/lang/Runnable;)V

    .line 1437
    move-object/from16 v0, p0

    invoke-static {v0, v15, v8}, Ldev/flexy/controlcenter/EditMode;->moduleFor(Ldev/flexy/controlcenter/CCView;ILdev/flexy/controlcenter/Layout$Placement;)Ldev/flexy/controlcenter/Module;

    move-result-object v4

    .line 1438
    if-eqz v4, :cond_17e

    .line 1439
    sput-object v4, Ldev/flexy/controlcenter/EditMode;->gModule:Ldev/flexy/controlcenter/Module;

    .line 1441
    mul-float/2addr v2, v3

    const/high16 v3, 0x3f800000    # 1.0f

    iget-object v5, v4, Ldev/flexy/controlcenter/Module;->bounds:Landroid/graphics/RectF;

    .line 1442
    invoke-virtual {v5}, Landroid/graphics/RectF;->width()F

    move-result v5

    iget-object v6, v4, Ldev/flexy/controlcenter/Module;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->height()F

    move-result v6

    mul-float/2addr v5, v6

    .line 1441
    invoke-static {v3, v5}, Ljava/lang/Math;->max(FF)F

    move-result v3

    div-float/2addr v2, v3

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    double-to-float v2, v2

    .line 1443
    const/high16 v3, 0x3f400000    # 0.75f

    const/high16 v5, 0x3fa00000    # 1.25f

    invoke-static {v5, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 1444
    invoke-static {v4}, Ldev/flexy/controlcenter/EditMode;->anim(Ldev/flexy/controlcenter/Module;)Ldev/flexy/controlcenter/EditMode$Anim;

    move-result-object v3

    .line 1445
    iget-object v5, v3, Ldev/flexy/controlcenter/EditMode$Anim;->scale:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v5, v2}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 1446
    iget-object v5, v3, Ldev/flexy/controlcenter/EditMode$Anim;->dx:Ldev/flexy/controlcenter/Glass$Spring;

    iget-object v6, v4, Ldev/flexy/controlcenter/Module;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->width()F

    move-result v6

    const/high16 v7, 0x3f800000    # 1.0f

    sub-float v7, v2, v7

    mul-float/2addr v6, v7

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v6, v7

    invoke-virtual {v5, v6}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 1447
    iget-object v5, v3, Ldev/flexy/controlcenter/EditMode$Anim;->dy:Ldev/flexy/controlcenter/Glass$Spring;

    iget-object v4, v4, Ldev/flexy/controlcenter/Module;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->height()F

    move-result v4

    const/high16 v6, 0x3f800000    # 1.0f

    sub-float/2addr v2, v6

    mul-float/2addr v2, v4

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v2, v4

    invoke-virtual {v5, v2}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 1448
    iget-object v2, v3, Ldev/flexy/controlcenter/EditMode$Anim;->scale:Ldev/flexy/controlcenter/Glass$Spring;

    const/high16 v4, 0x3f800000    # 1.0f

    const v5, 0x3ec28f5c    # 0.38f

    const v6, 0x3f28f5c3    # 0.66f

    invoke-virtual {v2, v4, v5, v6}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 1449
    iget-object v2, v3, Ldev/flexy/controlcenter/EditMode$Anim;->dx:Ldev/flexy/controlcenter/Glass$Spring;

    const/4 v4, 0x0

    const v5, 0x3ec28f5c    # 0.38f

    const v6, 0x3f28f5c3    # 0.66f

    invoke-virtual {v2, v4, v5, v6}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 1450
    iget-object v2, v3, Ldev/flexy/controlcenter/EditMode$Anim;->dy:Ldev/flexy/controlcenter/Glass$Spring;

    const/4 v3, 0x0

    const v4, 0x3ec28f5c    # 0.38f

    const v5, 0x3f28f5c3    # 0.66f

    invoke-virtual {v2, v3, v4, v5}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 1452
    :cond_17e
    const/16 v2, 0x1a

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Ldev/flexy/controlcenter/CCView;->haptic(I)V

    .line 1453
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->invalidateSoon()V

    goto/16 :goto_8

    :cond_18a
    move v2, v9

    move v3, v10

    move v4, v11

    goto/16 :goto_a0
.end method

.method private static retarget(Ldev/flexy/controlcenter/CCView;II)V
    .registers 20

    .prologue
    .line 1173
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->layout()Ldev/flexy/controlcenter/Layout;

    move-result-object v1

    .line 1174
    sget-object v2, Ldev/flexy/controlcenter/EditMode;->liftedPl:Ldev/flexy/controlcenter/Layout$Placement;

    .line 1175
    invoke-static {v1, v2}, Ldev/flexy/controlcenter/EditMode;->pageOf(Ldev/flexy/controlcenter/Layout;Ldev/flexy/controlcenter/Layout$Placement;)I

    move-result v14

    .line 1176
    if-gez v14, :cond_d

    .line 1216
    :cond_c
    :goto_c
    return-void

    .line 1177
    :cond_d
    invoke-virtual {v1, v14}, Ldev/flexy/controlcenter/Layout;->page(I)Ljava/util/List;

    move-result-object v1

    .line 1178
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v15

    .line 1179
    new-array v5, v15, [I

    .line 1180
    new-array v6, v15, [I

    move/from16 v3, p1

    move/from16 v4, p2

    .line 1181
    invoke-static/range {v1 .. v6}, Ldev/flexy/controlcenter/EditGrid;->arrange(Ljava/util/List;Ldev/flexy/controlcenter/Layout$Placement;II[I[I)Z

    move-result v3

    if-nez v3, :cond_62

    .line 1182
    iget v9, v2, Ldev/flexy/controlcenter/Layout$Placement;->w:I

    iget v10, v2, Ldev/flexy/controlcenter/Layout$Placement;->h:I

    move-object v7, v1

    move-object v8, v2

    move/from16 v11, p1

    move/from16 v12, p2

    invoke-static/range {v7 .. v12}, Ldev/flexy/controlcenter/EditGrid;->nearestFree(Ljava/util/List;Ldev/flexy/controlcenter/Layout$Placement;IIII)[I

    move-result-object v3

    .line 1183
    if-nez v3, :cond_40

    .line 1184
    const/4 v3, 0x2

    new-array v3, v3, [I

    const/4 v4, 0x0

    iget v7, v2, Ldev/flexy/controlcenter/Layout$Placement;->col:I

    aput v7, v3, v4

    const/4 v4, 0x1

    iget v7, v2, Ldev/flexy/controlcenter/Layout$Placement;->row:I

    aput v7, v3, v4

    .line 1186
    :cond_40
    const/4 v4, 0x0

    aget p1, v3, v4

    .line 1187
    const/4 v4, 0x1

    aget p2, v3, v4

    .line 1188
    const/4 v3, 0x0

    move v4, v3

    :goto_48
    if-ge v4, v15, :cond_62

    .line 1189
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldev/flexy/controlcenter/Layout$Placement;

    iget v3, v3, Ldev/flexy/controlcenter/Layout$Placement;->col:I

    aput v3, v5, v4

    .line 1190
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldev/flexy/controlcenter/Layout$Placement;

    iget v3, v3, Ldev/flexy/controlcenter/Layout$Placement;->row:I

    aput v3, v6, v4

    .line 1188
    add-int/lit8 v3, v4, 0x1

    move v4, v3

    goto :goto_48

    .line 1193
    :cond_62
    sput p1, Ldev/flexy/controlcenter/EditMode;->targetCol:I

    .line 1194
    sput p2, Ldev/flexy/controlcenter/EditMode;->targetRow:I

    .line 1195
    sput-object v1, Ldev/flexy/controlcenter/EditMode;->tentList:Ljava/util/List;

    .line 1196
    sput-object v5, Ldev/flexy/controlcenter/EditMode;->tentCol:[I

    .line 1197
    sput-object v6, Ldev/flexy/controlcenter/EditMode;->tentRow:[I

    .line 1199
    const/4 v4, 0x0

    .line 1200
    const/4 v3, 0x0

    move v13, v3

    :goto_6f
    if-ge v13, v15, :cond_da

    .line 1201
    invoke-interface {v1, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldev/flexy/controlcenter/Layout$Placement;

    .line 1202
    if-ne v3, v2, :cond_7f

    move v3, v4

    .line 1200
    :goto_7a
    add-int/lit8 v7, v13, 0x1

    move v13, v7

    move v4, v3

    goto :goto_6f

    .line 1203
    :cond_7f
    move-object/from16 v0, p0

    invoke-static {v0, v14, v3}, Ldev/flexy/controlcenter/EditMode;->moduleFor(Ldev/flexy/controlcenter/CCView;ILdev/flexy/controlcenter/Layout$Placement;)Ldev/flexy/controlcenter/Module;

    move-result-object v16

    .line 1204
    if-nez v16, :cond_89

    move v3, v4

    goto :goto_7a

    .line 1205
    :cond_89
    aget v8, v5, v13

    aget v9, v6, v13

    iget v10, v3, Ldev/flexy/controlcenter/Layout$Placement;->w:I

    iget v11, v3, Ldev/flexy/controlcenter/Layout$Placement;->h:I

    sget-object v12, Ldev/flexy/controlcenter/EditMode;->TMP:Landroid/graphics/RectF;

    move-object/from16 v7, p0

    invoke-virtual/range {v7 .. v12}, Ldev/flexy/controlcenter/CCView;->cellRect(IIIILandroid/graphics/RectF;)Landroid/graphics/RectF;

    .line 1206
    sget-object v3, Ldev/flexy/controlcenter/EditMode;->TMP:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    move-object/from16 v0, v16

    iget-object v7, v0, Ldev/flexy/controlcenter/Module;->bounds:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->left:F

    sub-float/2addr v3, v7

    .line 1207
    sget-object v7, Ldev/flexy/controlcenter/EditMode;->TMP:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->top:F

    move-object/from16 v0, v16

    iget-object v8, v0, Ldev/flexy/controlcenter/Module;->bounds:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->top:F

    sub-float/2addr v7, v8

    .line 1208
    invoke-static/range {v16 .. v16}, Ldev/flexy/controlcenter/EditMode;->anim(Ldev/flexy/controlcenter/Module;)Ldev/flexy/controlcenter/EditMode$Anim;

    move-result-object v8

    .line 1209
    iget-object v9, v8, Ldev/flexy/controlcenter/EditMode$Anim;->dx:Ldev/flexy/controlcenter/Glass$Spring;

    iget v9, v9, Ldev/flexy/controlcenter/Glass$Spring;->target:F

    cmpl-float v9, v9, v3

    if-nez v9, :cond_c2

    iget-object v9, v8, Ldev/flexy/controlcenter/EditMode$Anim;->dy:Ldev/flexy/controlcenter/Glass$Spring;

    iget v9, v9, Ldev/flexy/controlcenter/Glass$Spring;->target:F

    cmpl-float v9, v9, v7

    if-eqz v9, :cond_e1

    .line 1210
    :cond_c2
    iget-object v4, v8, Ldev/flexy/controlcenter/EditMode$Anim;->dx:Ldev/flexy/controlcenter/Glass$Spring;

    const v9, 0x3eb33333    # 0.35f

    const v10, 0x3f59999a    # 0.85f

    invoke-virtual {v4, v3, v9, v10}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 1211
    iget-object v3, v8, Ldev/flexy/controlcenter/EditMode$Anim;->dy:Ldev/flexy/controlcenter/Glass$Spring;

    const v4, 0x3eb33333    # 0.35f

    const v8, 0x3f59999a    # 0.85f

    invoke-virtual {v3, v7, v4, v8}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 1212
    const/4 v3, 0x1

    goto :goto_7a

    .line 1215
    :cond_da
    if-eqz v4, :cond_c

    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->invalidateSoon()V

    goto/16 :goto_c

    :cond_e1
    move v3, v4

    goto :goto_7a
.end method

.method private static ringStroke(Landroid/graphics/Canvas;Landroid/graphics/RectF;FFFF)V
    .registers 10

    .prologue
    const/high16 v3, 0x40000000    # 2.0f

    .line 721
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->RING:Landroid/graphics/Paint;

    invoke-virtual {v0, p4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 722
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->RING:Landroid/graphics/Paint;

    const/4 v1, -0x1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, p5}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v1, v2}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 723
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->RING_BOX:Landroid/graphics/RectF;

    invoke-virtual {v0, p1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 724
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->RING_BOX:Landroid/graphics/RectF;

    neg-float v1, p3

    neg-float v2, p3

    invoke-virtual {v0, v1, v2}, Landroid/graphics/RectF;->inset(FF)V

    .line 725
    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    div-float/2addr v0, v3

    .line 726
    const/high16 v1, 0x3f000000    # 0.5f

    sub-float/2addr v0, v1

    cmpl-float v0, p2, v0

    if-ltz v0, :cond_50

    .line 728
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->RING_BOX:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    sget-object v1, Ldev/flexy/controlcenter/EditMode;->RING_BOX:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    div-float/2addr v0, v3

    .line 729
    sget-object v1, Ldev/flexy/controlcenter/EditMode;->RING_BOX:Landroid/graphics/RectF;

    sget-object v2, Ldev/flexy/controlcenter/EditMode;->RING:Landroid/graphics/Paint;

    invoke-virtual {p0, v1, v0, v0, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 735
    :goto_4f
    return-void

    .line 731
    :cond_50
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->RING_PATH:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->rewind()V

    .line 732
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->RING_PATH:Landroid/graphics/Path;

    sget-object v1, Ldev/flexy/controlcenter/EditMode;->RING_BOX:Landroid/graphics/RectF;

    const/4 v2, 0x0

    add-float v3, p2, p3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-static {v0, v1, v2}, Ldev/flexy/controlcenter/ContinuousCorners;->path(Landroid/graphics/Path;Landroid/graphics/RectF;F)Landroid/graphics/Path;

    .line 733
    sget-object v0, Ldev/flexy/controlcenter/EditMode;->RING_PATH:Landroid/graphics/Path;

    sget-object v1, Ldev/flexy/controlcenter/EditMode;->RING:Landroid/graphics/Paint;

    invoke-virtual {p0, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto :goto_4f
.end method

.method private static stepBadgesAndAdd(Ldev/flexy/controlcenter/CCView;JF)Z
    .registers 11

    .prologue
    const/4 v1, 0x1

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    .line 508
    const/4 v0, 0x0

    .line 509
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->isEditing()Z

    move-result v2

    if-eqz v2, :cond_54

    .line 510
    sget-object v2, Ldev/flexy/controlcenter/EditMode;->BADGE:Ldev/flexy/controlcenter/Glass$Spring;

    iget v2, v2, Ldev/flexy/controlcenter/Glass$Spring;->target:F

    cmpl-float v2, v2, v6

    if-eqz v2, :cond_1e

    sget-object v2, Ldev/flexy/controlcenter/EditMode;->BADGE:Ldev/flexy/controlcenter/Glass$Spring;

    const v3, 0x3e4ccccd    # 0.2f

    const v4, 0x3f6b851f    # 0.92f

    invoke-virtual {v2, v6, v3, v4}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 511
    :cond_1e
    sget-object v2, Ldev/flexy/controlcenter/EditMode;->BADGE:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v2, p3}, Ldev/flexy/controlcenter/Glass$Spring;->step(F)Z

    move-result v2

    or-int/2addr v0, v2

    .line 512
    sget-object v2, Ldev/flexy/controlcenter/EditMode;->BADGE:Ldev/flexy/controlcenter/Glass$Spring;

    iget v2, v2, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    invoke-static {v5, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    sput v2, Ldev/flexy/controlcenter/EditMode;->badgeScale:F

    .line 513
    sget-wide v2, Ldev/flexy/controlcenter/EditMode;->enteredAt:J

    sub-long v2, p1, v2

    const-wide/16 v4, 0x46

    cmp-long v2, v2, v4

    if-ltz v2, :cond_4d

    sget v2, Ldev/flexy/controlcenter/EditMode;->addA:F

    cmpg-float v2, v2, v6

    if-gez v2, :cond_4d

    .line 514
    sget v2, Ldev/flexy/controlcenter/EditMode;->addA:F

    const v3, 0x3d8f5c29    # 0.07f

    div-float v3, p3, v3

    add-float/2addr v2, v3

    invoke-static {v6, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    sput v2, Ldev/flexy/controlcenter/EditMode;->addA:F

    .line 516
    :cond_4d
    sget v2, Ldev/flexy/controlcenter/EditMode;->addA:F

    cmpg-float v2, v2, v6

    if-gez v2, :cond_89

    .line 526
    :goto_53
    return v1

    .line 518
    :cond_54
    sget-wide v2, Ldev/flexy/controlcenter/EditMode;->leftAt:J

    sub-long v2, p1, v2

    long-to-float v2, v2

    const/high16 v3, 0x42c80000    # 100.0f

    div-float/2addr v2, v3

    invoke-static {v2}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v2

    .line 519
    sget v3, Ldev/flexy/controlcenter/EditMode;->badgeOutFrom:F

    mul-float v4, v2, v2

    sub-float v4, v6, v4

    mul-float/2addr v3, v4

    sput v3, Ldev/flexy/controlcenter/EditMode;->badgeScale:F

    .line 520
    cmpg-float v2, v2, v6

    if-gez v2, :cond_74

    sget v2, Ldev/flexy/controlcenter/EditMode;->badgeOutFrom:F

    cmpl-float v2, v2, v5

    if-lez v2, :cond_74

    move v0, v1

    .line 521
    :cond_74
    sget v2, Ldev/flexy/controlcenter/EditMode;->addA:F

    cmpl-float v2, v2, v5

    if-lez v2, :cond_89

    .line 522
    sget v0, Ldev/flexy/controlcenter/EditMode;->addA:F

    const v2, 0x3d75c28f    # 0.06f

    div-float v2, p3, v2

    sub-float/2addr v0, v2

    invoke-static {v5, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    sput v0, Ldev/flexy/controlcenter/EditMode;->addA:F

    goto :goto_53

    :cond_89
    move v1, v0

    goto :goto_53
.end method

.method private static tabCenter(Landroid/graphics/RectF;F[F)V
    .registers 6

    .prologue
    .line 835
    const v0, 0x3e95f61a

    mul-float/2addr v0, p1

    .line 836
    const/4 v1, 0x0

    iget v2, p0, Landroid/graphics/RectF;->right:F

    sub-float/2addr v2, v0

    aput v2, p2, v1

    .line 837
    const/4 v1, 0x1

    iget v2, p0, Landroid/graphics/RectF;->bottom:F

    sub-float v0, v2, v0

    aput v0, p2, v1

    .line 838
    return-void
.end method

.method private static visual(Ldev/flexy/controlcenter/Module;Landroid/graphics/RectF;)Landroid/graphics/RectF;
    .registers 8

    .prologue
    const/high16 v5, 0x40000000    # 2.0f

    .line 616
    iget-object v0, p0, Ldev/flexy/controlcenter/Module;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    iget v1, p0, Ldev/flexy/controlcenter/Module;->editDx:F

    add-float/2addr v0, v1

    .line 617
    iget-object v1, p0, Ldev/flexy/controlcenter/Module;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    iget v2, p0, Ldev/flexy/controlcenter/Module;->editDy:F

    add-float/2addr v1, v2

    .line 618
    iget-object v2, p0, Ldev/flexy/controlcenter/Module;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    iget v3, p0, Ldev/flexy/controlcenter/Module;->editScale:F

    mul-float/2addr v2, v3

    div-float/2addr v2, v5

    .line 619
    iget-object v3, p0, Ldev/flexy/controlcenter/Module;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    iget v4, p0, Ldev/flexy/controlcenter/Module;->editScale:F

    mul-float/2addr v3, v4

    div-float/2addr v3, v5

    .line 620
    sub-float v4, v0, v2

    sub-float v5, v1, v3

    add-float/2addr v0, v2

    add-float/2addr v1, v3

    invoke-virtual {p1, v4, v5, v0, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 621
    return-object p1
.end method
