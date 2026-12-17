.class final Ldev/flexy/controlcenter/LaunchPowerOff;
.super Ldev/flexy/controlcenter/Panel;
.source "LaunchPowerOff.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/flexy/controlcenter/LaunchPowerOff$Sp;,
        Ldev/flexy/controlcenter/LaunchPowerOff$PowerOff;
    }
.end annotation


# static fields
.field static final BAND:F = 160.0f

.field static final BUTTON_GROW:F = 0.55f

.field static final CANCEL_D:F = 80.0f

.field static final CANCEL_FILL:I = 0x23ffffff

.field static final CANCEL_FROM_BOTTOM:F = 152.5f

.field static final COMMIT:F = 0.9f

.field static final DIM:F = 0.93f

.field static final END_IN:F = 24.0f

.field static final GLOW:F = 0.1f

.field static final HOLD_MS:J = 0x1f4L

.field static final KNOB_D:F = 79.5f

.field static final KNOB_GROW:F = 0.25f

.field static final KNOB_INSET:F = 6.25f

.field static final POWER_HOLD_MS:J = 0x44cL

.field private static final RIM_AT:[F

.field private static final RIM_DRAG:[F

.field private static final RIM_REST:[F

.field static final RING_DOWN:F = 0.75f

.field static final RING_GAP:F = 42.0f

.field static final RING_LINE:F = 3.2f

.field static final RING_R:F = 14.4f

.field static final SHIMMER_MS:J = 0x9c4L

.field static final SIDE:F = 30.0f

.field static final STEM_BOTTOM:F = -1.6f

.field static final STEM_TOP:F = -14.9f

.field static final TEXT:F = 24.0f

.field static final TEXT_BASE:I = 0x5cffffff

.field static final TEXT_DOWN:F = 7.5f

.field static final TEXT_RIGHT:F = 18.0f

.field private static final TMP:Landroid/graphics/RectF;

.field static final TRACK:I = 0x11ffffff

.field static final TRACK_H:F = 92.0f

.field static final TRACK_TOP:F = 70.0f

.field static final TRACK_W:F = 379.5f

.field static final X_ARM:F = 9.75f

.field static final X_LINE:F = 3.0f

.field private static holdAt:J

.field static live:Ldev/flexy/controlcenter/LaunchPowerOff;


# instance fields
.field private final band:Landroid/graphics/LinearGradient;

.field private final bandMatrix:Landroid/graphics/Matrix;

.field private final button:Landroid/graphics/RectF;

.field private final cancel:Landroid/graphics/RectF;

.field private final cancelPress:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

.field private closeT:F

.field private committed:Z

.field private downCancel:Z

.field private downEmpty:Z

.field private downTrack:Z

.field private downX:F

.field private downY:F

.field private dragKnob:Z

.field private final fill:Landroid/graphics/Paint;

.field private final hold:Ljava/lang/Runnable;

.field private final knob:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

.field private final knobLook:Ldev/flexy/controlcenter/Glass$Look;

.field private final knobMixed:Ldev/flexy/controlcenter/Glass$Look;

.field private knobStart:F

.field private final label:Landroid/text/TextPaint;

.field private lastX:F

.field private lastY:F

.field private final lensLook:Ldev/flexy/controlcenter/Glass$Look;

.field private final line:Landroid/graphics/Paint;

.field private moved:Z

.field private openT:F

.field private owner:Ldev/flexy/controlcenter/CCView;

.field private final path:Landroid/graphics/Path;

.field private final press:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

.field private recorded:Z

.field private sc:F

.field private final shine:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

.field private shown:F

.field private final slop:F

.field private textSize:F

.field private textW:F

.field private textX:F

.field private final timeout:Ljava/lang/Runnable;

.field private final tmp:Landroid/graphics/RectF;

.field private final track:Landroid/graphics/RectF;

.field private u:F


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 73
    const/16 v0, 0xd

    new-array v1, v0, [F

    fill-array-data v1, :array_20

    sput-object v1, Ldev/flexy/controlcenter/LaunchPowerOff;->RIM_AT:[F

    .line 74
    new-array v1, v0, [F

    fill-array-data v1, :array_3e

    sput-object v1, Ldev/flexy/controlcenter/LaunchPowerOff;->RIM_REST:[F

    .line 75
    new-array v0, v0, [F

    fill-array-data v0, :array_5c

    sput-object v0, Ldev/flexy/controlcenter/LaunchPowerOff;->RIM_DRAG:[F

    .line 242
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/LaunchPowerOff;->TMP:Landroid/graphics/RectF;

    return-void

    nop

    :array_20
    .array-data 4
        0x0
        0x3daa9931    # 0.0833f
        0x3e2ab368    # 0.1667f
        0x3e800000    # 0.25f
        0x3eaaa64c    # 0.3333f
        0x3ed559b4    # 0.4167f
        0x3f000000    # 0.5f
        0x3f155326    # 0.5833f
        0x3f2aacda    # 0.6667f
        0x3f400000    # 0.75f
        0x3f555326    # 0.8333f
        0x3f6aacda    # 0.9167f
        0x3f800000    # 1.0f
    .end array-data

    :array_3e
    .array-data 4
        0x3dcccccd    # 0.1f
        0x3dd70a3d    # 0.105f
        0x3e28f5c3    # 0.165f
        0x3e99999a    # 0.3f
        0x3e051eb8    # 0.13f
        0x3d8f5c29    # 0.07f
        0x3c23d70a    # 0.01f
        0x3d75c28f    # 0.06f
        0x3df5c28f    # 0.12f
        0x3e851eb8    # 0.26f
        0x3e0f5c29    # 0.14f
        0x3db851ec    # 0.09f
        0x3dcccccd    # 0.1f
    .end array-data

    :array_5c
    .array-data 4
        0x3d75c28f    # 0.06f
        0x3d6147ae    # 0.055f
        0x3de147ae    # 0.11f
        0x3e800000    # 0.25f
        0x3dd70a3d    # 0.105f
        0x3d75c28f    # 0.06f
        0x3d75c28f    # 0.06f
        0x3d6147ae    # 0.055f
        0x3db851ec    # 0.09f
        0x3e6b851f    # 0.23f
        0x3dd70a3d    # 0.105f
        0x3d6147ae    # 0.055f
        0x3d75c28f    # 0.06f
    .end array-data
.end method

.method constructor <init>(Ldev/flexy/controlcenter/CCView;)V
    .registers 12

    .line 197
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/Panel;-><init>(I)V

    .line 82
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->track:Landroid/graphics/RectF;

    .line 83
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->cancel:Landroid/graphics/RectF;

    .line 84
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->button:Landroid/graphics/RectF;

    .line 85
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->tmp:Landroid/graphics/RectF;

    .line 86
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    iput-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->path:Landroid/graphics/Path;

    .line 87
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->fill:Landroid/graphics/Paint;

    .line 88
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->line:Landroid/graphics/Paint;

    .line 89
    new-instance v1, Landroid/text/TextPaint;

    invoke-direct {v1, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->label:Landroid/text/TextPaint;

    .line 91
    const/4 v1, 0x0

    invoke-static {v1}, Ldev/flexy/controlcenter/LaunchPowerOff;->knobLook(Z)Ldev/flexy/controlcenter/Glass$Look;

    move-result-object v2

    iput-object v2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->knobLook:Ldev/flexy/controlcenter/Glass$Look;

    .line 92
    invoke-static {v0}, Ldev/flexy/controlcenter/LaunchPowerOff;->knobLook(Z)Ldev/flexy/controlcenter/Glass$Look;

    move-result-object v0

    iput-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->lensLook:Ldev/flexy/controlcenter/Glass$Look;

    .line 93
    new-instance v0, Ldev/flexy/controlcenter/Glass$Look;

    invoke-direct {v0}, Ldev/flexy/controlcenter/Glass$Look;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->knobMixed:Ldev/flexy/controlcenter/Glass$Look;

    .line 94
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->bandMatrix:Landroid/graphics/Matrix;

    .line 95
    new-instance v0, Landroid/graphics/LinearGradient;

    const v2, 0xffffff

    const/4 v3, -0x1

    filled-new-array {v2, v3, v3, v2}, [I

    move-result-object v7

    const/4 v2, 0x4

    new-array v8, v2, [F

    fill-array-data v8, :array_da

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    move-object v2, v0

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->band:Landroid/graphics/LinearGradient;

    .line 97
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->u:F

    .line 98
    iput v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->sc:F

    .line 99
    const/high16 v2, 0x41c00000    # 24.0f

    iput v2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->textSize:F

    .line 104
    const/high16 v2, -0x40800000    # -1.0f

    iput v2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->closeT:F

    .line 107
    new-instance v2, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    invoke-direct {v2, v3}, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;-><init>(F)V

    iput-object v2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->knob:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    .line 108
    new-instance v2, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    invoke-direct {v2, v3}, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;-><init>(F)V

    iput-object v2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->press:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    .line 109
    new-instance v2, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    invoke-direct {v2, v3}, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;-><init>(F)V

    iput-object v2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->cancelPress:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    .line 110
    new-instance v2, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    invoke-direct {v2, v0}, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;-><init>(F)V

    iput-object v2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->shine:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    .line 122
    new-instance v0, Ldev/flexy/controlcenter/LaunchPowerOff$1;

    invoke-direct {v0, p0}, Ldev/flexy/controlcenter/LaunchPowerOff$1;-><init>(Ldev/flexy/controlcenter/LaunchPowerOff;)V

    iput-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->timeout:Ljava/lang/Runnable;

    .line 128
    new-instance v0, Ldev/flexy/controlcenter/LaunchPowerOff$2;

    invoke-direct {v0, p0}, Ldev/flexy/controlcenter/LaunchPowerOff$2;-><init>(Ldev/flexy/controlcenter/LaunchPowerOff;)V

    iput-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->hold:Ljava/lang/Runnable;

    .line 198
    nop

    .line 200
    :try_start_ad
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v0
    :try_end_b9
    .catchall {:try_start_ad .. :try_end_b9} :catchall_ba

    .line 202
    goto :goto_bd

    .line 201
    :catchall_ba
    move-exception v0

    const/16 v0, 0x8

    .line 203
    :goto_bd
    int-to-float v0, v0

    iput v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->slop:F

    .line 204
    iput-object p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->owner:Ldev/flexy/controlcenter/CCView;

    .line 205
    iput-boolean v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->continuous:Z

    .line 206
    iget-object p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->line:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 207
    iget-object p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->line:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 208
    iget-object p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->line:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 209
    return-void

    :array_da
    .array-data 4
        0x0
        0x3eb33333    # 0.35f
        0x3f266666    # 0.65f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method static synthetic access$000(Ldev/flexy/controlcenter/LaunchPowerOff;)V
    .registers 1

    .line 38
    invoke-direct {p0}, Ldev/flexy/controlcenter/LaunchPowerOff;->giveUp()V

    return-void
.end method

.method static synthetic access$100(Ldev/flexy/controlcenter/LaunchPowerOff;)V
    .registers 1

    .line 38
    invoke-direct {p0}, Ldev/flexy/controlcenter/LaunchPowerOff;->onHold()V

    return-void
.end method

.method private commit(Ldev/flexy/controlcenter/CCView;)V
    .registers 6

    .line 663
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->committed:Z

    .line 664
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->knob:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    const/high16 v1, 0x3e800000    # 0.25f

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2, v1, v2}, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->to(FFF)V

    .line 665
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->shine:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    const/4 v1, 0x0

    const v3, 0x3e99999a    # 0.3f

    invoke-virtual {v0, v1, v3, v2}, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->to(FFF)V

    .line 666
    const/16 v0, 0x10

    invoke-virtual {p1, v0}, Ldev/flexy/controlcenter/CCView;->haptic(I)V

    .line 668
    :try_start_1a
    invoke-static {}, Ldev/flexy/controlcenter/LaunchActions;->powerNeedsUnlock()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_30

    .line 669
    iput-boolean v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->committed:Z

    .line 670
    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/LaunchPowerOff;->close(Ldev/flexy/controlcenter/CCView;)V

    .line 671
    new-instance p1, Ldev/flexy/controlcenter/LaunchPowerOff$PowerOff;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Ldev/flexy/controlcenter/LaunchPowerOff$PowerOff;-><init>(Ldev/flexy/controlcenter/LaunchPowerOff$1;)V

    invoke-static {p1}, Ldev/flexy/controlcenter/Launch;->secured(Ljava/lang/Runnable;)V

    goto :goto_40

    .line 673
    :cond_30
    iget-object p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->timeout:Ljava/lang/Runnable;

    invoke-static {v1, p1}, Ldev/flexy/controlcenter/LaunchActions;->power(ZLjava/lang/Runnable;)V

    .line 674
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->handler()Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->timeout:Ljava/lang/Runnable;

    const-wide/16 v1, 0x1f40

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_40
    .catchall {:try_start_1a .. :try_end_40} :catchall_41

    .line 679
    :goto_40
    goto :goto_4a

    .line 676
    :catchall_41
    move-exception p1

    .line 677
    const-string v0, "launchers: power"

    invoke-static {v0, p1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 678
    invoke-direct {p0}, Ldev/flexy/controlcenter/LaunchPowerOff;->giveUp()V

    .line 680
    :goto_4a
    return-void
.end method

.method private drawButton(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    .registers 21

    .line 380
    move-object/from16 v0, p0

    iget v1, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->openT:F

    .line 382
    invoke-static {v1}, Ldev/flexy/controlcenter/LaunchPowerOff;->grow(F)F

    move-result v1

    .line 383
    iget-object v2, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->button:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    const v3, 0x3f0ccccd    # 0.55f

    mul-float/2addr v3, v1

    const/high16 v4, 0x3f800000    # 1.0f

    add-float/2addr v3, v4

    mul-float v9, v2, v3

    .line 384
    iget-object v2, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->button:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v13

    .line 385
    iget-object v2, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->button:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v14

    .line 386
    iget-object v2, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->tmp:Landroid/graphics/RectF;

    sub-float v3, v13, v9

    sub-float v5, v14, v9

    add-float v6, v13, v9

    add-float v7, v14, v9

    invoke-virtual {v2, v3, v5, v6, v7}, Landroid/graphics/RectF;->set(FFFF)V

    .line 387
    sget-object v7, Ldev/flexy/controlcenter/CCView;->LOOK_CHROME:Ldev/flexy/controlcenter/Glass$Look;

    iget-object v8, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->tmp:Landroid/graphics/RectF;

    const/4 v10, 0x0

    const/4 v12, 0x0

    move-object/from16 v5, p2

    move-object/from16 v6, p1

    move/from16 v11, p3

    invoke-virtual/range {v5 .. v12}, Ldev/flexy/controlcenter/CCView;->glass(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FZFLdev/flexy/controlcenter/Glass$Press;)V

    .line 388
    const v0, 0x3f333333    # 0.7f

    mul-float/2addr v1, v0

    add-float/2addr v1, v4

    const/high16 v0, 0x41980000    # 19.0f

    mul-float v15, v1, v0

    const/4 v0, -0x1

    move/from16 v1, p3

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v16

    const-string v12, "power"

    move-object/from16 v10, p2

    move-object/from16 v11, p1

    invoke-virtual/range {v10 .. v16}, Ldev/flexy/controlcenter/CCView;->glyphFitPt(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 389
    return-void
.end method

.method private drawCancel(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FF)V
    .registers 16

    .line 404
    iget-object p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->cancelPress:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    iget p2, p2, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->v:F

    const v0, 0x3d75c28f    # 0.06f

    mul-float/2addr p2, v0

    const/high16 v0, 0x3f800000    # 1.0f

    add-float/2addr p2, v0

    mul-float/2addr p4, p2

    .line 405
    iget-object p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->cancel:Landroid/graphics/RectF;

    invoke-virtual {p2}, Landroid/graphics/RectF;->centerX()F

    move-result p2

    .line 406
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->cancel:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v9

    .line 407
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->cancel:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    mul-float/2addr v0, p4

    .line 408
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->fill:Landroid/graphics/Paint;

    const/4 v10, 0x0

    invoke-virtual {v1, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 409
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->fill:Landroid/graphics/Paint;

    const v2, 0x23ffffff

    invoke-static {v2, p3}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 410
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v9, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 411
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->cancelPress:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    iget v1, v1, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->v:F

    const v2, 0x3a83126f    # 0.001f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_5a

    .line 412
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->fill:Landroid/graphics/Paint;

    iget-object v2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->cancelPress:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    iget v2, v2, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->v:F

    mul-float/2addr v2, p3

    const v3, 0x14ffffff

    invoke-static {v3, v2}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 413
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v9, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 415
    :cond_5a
    const/16 v1, 0x9

    new-array v6, v1, [F

    fill-array-data v6, :array_b8

    .line 416
    new-array v7, v1, [F

    fill-array-data v7, :array_ce

    .line 417
    const v1, 0x3f19999a    # 0.6f

    iget v2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->u:F

    mul-float/2addr v2, v1

    mul-float/2addr v2, p4

    sub-float v4, v0, v2

    const v0, 0x3f99999a    # 1.2f

    iget v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->u:F

    mul-float/2addr v1, v0

    mul-float v5, v1, p4

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, v9

    move v8, p3

    invoke-direct/range {v0 .. v8}, Ldev/flexy/controlcenter/LaunchPowerOff;->rim(Landroid/graphics/Canvas;FFFF[F[FF)V

    .line 418
    const/high16 v0, 0x411c0000    # 9.75f

    iget v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->u:F

    mul-float/2addr v1, v0

    mul-float/2addr v1, p4

    .line 419
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->line:Landroid/graphics/Paint;

    invoke-virtual {v0, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 420
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->line:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-static {v2, p3}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result p3

    invoke-virtual {v0, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 421
    iget-object p3, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->line:Landroid/graphics/Paint;

    const/high16 v0, 0x40400000    # 3.0f

    iget v2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->u:F

    mul-float/2addr v2, v0

    mul-float/2addr v2, p4

    invoke-virtual {p3, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 422
    sub-float p3, p2, v1

    sub-float p4, v9, v1

    add-float/2addr p2, v1

    add-float v0, v9, v1

    iget-object v8, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->line:Landroid/graphics/Paint;

    move-object v3, p1

    move v4, p3

    move v5, p4

    move v6, p2

    move v7, v0

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 423
    iget-object v8, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->line:Landroid/graphics/Paint;

    move v5, v0

    move v7, p4

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 424
    return-void

    :array_b8
    .array-data 4
        0x0
        0x3e000000    # 0.125f
        0x3e800000    # 0.25f
        0x3ec00000    # 0.375f
        0x3f000000    # 0.5f
        0x3f200000    # 0.625f
        0x3f400000    # 0.75f
        0x3f600000    # 0.875f
        0x3f800000    # 1.0f
    .end array-data

    :array_ce
    .array-data 4
        0x0
        0x3e4ccccd    # 0.2f
        0x3ee66666    # 0.45f
        0x3e4ccccd    # 0.2f
        0x0
        0x3e4ccccd    # 0.2f
        0x3ee66666    # 0.45f
        0x3e4ccccd    # 0.2f
        0x0
    .end array-data
.end method

.method private drawKnob(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FF)V
    .registers 32

    .line 467
    move-object/from16 v9, p0

    move-object/from16 v10, p1

    move/from16 v11, p3

    iget-object v0, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->press:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    iget v0, v0, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->v:F

    invoke-static {v0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v8

    .line 468
    move/from16 v0, p4

    invoke-direct {v9, v0}, Ldev/flexy/controlcenter/LaunchPowerOff;->knobX(F)F

    move-result v12

    .line 469
    iget-object v0, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->track:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v15

    .line 470
    const/high16 v0, 0x421f0000    # 39.75f

    iget v1, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->u:F

    mul-float/2addr v1, v0

    iget-object v0, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->press:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    iget v0, v0, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->v:F

    const/high16 v2, 0x3e800000    # 0.25f

    mul-float/2addr v0, v2

    const/high16 v21, 0x3f800000    # 1.0f

    add-float v0, v0, v21

    mul-float v14, v1, v0

    .line 471
    iget-object v0, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->tmp:Landroid/graphics/RectF;

    sub-float v13, v12, v14

    sub-float v7, v15, v14

    add-float v6, v12, v14

    add-float v5, v15, v14

    invoke-virtual {v0, v13, v7, v6, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 472
    const v0, 0x3a83126f    # 0.001f

    cmpl-float v22, v8, v0

    if-lez v22, :cond_4b

    iget-object v0, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->knobMixed:Ldev/flexy/controlcenter/Glass$Look;

    iget-object v1, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->knobLook:Ldev/flexy/controlcenter/Glass$Look;

    iget-object v2, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->lensLook:Ldev/flexy/controlcenter/Glass$Look;

    invoke-virtual {v0, v1, v2, v8}, Ldev/flexy/controlcenter/Glass$Look;->lerp(Ldev/flexy/controlcenter/Glass$Look;Ldev/flexy/controlcenter/Glass$Look;F)Ldev/flexy/controlcenter/Glass$Look;

    move-result-object v0

    goto :goto_4d

    :cond_4b
    iget-object v0, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->knobLook:Ldev/flexy/controlcenter/Glass$Look;

    :goto_4d
    move-object v2, v0

    iget-object v3, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->tmp:Landroid/graphics/RectF;

    const/16 v16, 0x0

    const/16 v17, 0x0

    move-object/from16 v0, p2

    move-object/from16 v1, p1

    move v4, v14

    move/from16 v23, v5

    move/from16 v5, v16

    move/from16 v16, v6

    move/from16 v6, p3

    move/from16 v24, v7

    move-object/from16 v7, v17

    invoke-virtual/range {v0 .. v7}, Ldev/flexy/controlcenter/CCView;->glass(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FZFLdev/flexy/controlcenter/Glass$Press;)V

    .line 474
    const v0, 0x3c23d70a    # 0.01f

    cmpl-float v0, v8, v0

    if-lez v0, :cond_a7

    .line 475
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v7

    .line 476
    iget-object v0, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 477
    iget-object v0, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->path:Landroid/graphics/Path;

    sget-object v1, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v12, v15, v14, v1}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 478
    iget-object v0, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->path:Landroid/graphics/Path;

    const v1, 0x3f6147ae    # 0.88f

    mul-float/2addr v1, v14

    sget-object v2, Landroid/graphics/Path$Direction;->CCW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v12, v15, v1, v2}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 479
    iget-object v0, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->path:Landroid/graphics/Path;

    invoke-virtual {v10, v0}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 480
    mul-float v0, v11, v8

    const v1, 0x3f59999a    # 0.85f

    mul-float v3, v0, v1

    const v4, 0x3f3851ec    # 0.72f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move v5, v12

    move v6, v15

    invoke-direct/range {v0 .. v6}, Ldev/flexy/controlcenter/LaunchPowerOff;->drawLabel(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FFFF)V

    .line 481
    invoke-virtual {v10, v7}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 484
    :cond_a7
    const v0, 0x3f7fbe77    # 0.999f

    cmpg-float v0, v8, v0

    const/high16 v25, 0x437f0000    # 255.0f

    const/4 v1, 0x3

    const/4 v7, 0x0

    const v2, 0x3e99999a    # 0.3f

    const/high16 v3, -0x1000000

    if-gez v0, :cond_f6

    .line 485
    iget-object v0, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->fill:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/LinearGradient;

    mul-float v5, v11, v2

    .line 486
    invoke-static {v3, v5}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v5

    const v6, 0x3da3d70a    # 0.08f

    mul-float/2addr v6, v11

    invoke-static {v3, v6}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v6

    filled-new-array {v5, v6, v7}, [I

    move-result-object v18

    new-array v5, v1, [F

    fill-array-data v5, :array_1e8

    sget-object v20, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v6, v13

    move-object v13, v4

    move v1, v14

    move v14, v6

    move v6, v15

    move/from16 v17, v6

    move-object/from16 v19, v5

    invoke-direct/range {v13 .. v20}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 485
    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 488
    iget-object v0, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->fill:Landroid/graphics/Paint;

    sub-float v4, v21, v8

    mul-float v4, v4, v25

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 489
    iget-object v0, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->fill:Landroid/graphics/Paint;

    invoke-virtual {v10, v12, v6, v1, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_f8

    .line 484
    :cond_f6
    move v1, v14

    move v6, v15

    .line 491
    :goto_f8
    if-lez v22, :cond_147

    .line 492
    iget-object v13, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->fill:Landroid/graphics/Paint;

    new-instance v14, Landroid/graphics/LinearGradient;

    const v0, 0x3eb33333    # 0.35f

    mul-float/2addr v0, v11

    .line 493
    invoke-static {v3, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v0

    const v4, 0x3d4ccccd    # 0.05f

    mul-float/2addr v4, v11

    invoke-static {v3, v4}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v4

    mul-float/2addr v2, v11

    invoke-static {v3, v2}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v2

    filled-new-array {v0, v4, v2}, [I

    move-result-object v5

    const/4 v0, 0x3

    new-array v15, v0, [F

    fill-array-data v15, :array_1f2

    sget-object v16, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v0, v14

    move v4, v1

    move v1, v12

    move/from16 v2, v24

    move v3, v12

    move v11, v4

    move/from16 v4, v23

    move/from16 v26, v6

    move-object v6, v15

    move v15, v7

    move-object/from16 v7, v16

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 492
    invoke-virtual {v13, v14}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 495
    iget-object v0, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->fill:Landroid/graphics/Paint;

    mul-float v25, v25, v8

    invoke-static/range {v25 .. v25}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 496
    iget-object v0, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->fill:Landroid/graphics/Paint;

    move/from16 v13, v26

    invoke-virtual {v10, v12, v13, v11, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_14a

    .line 491
    :cond_147
    move v11, v1

    move v13, v6

    move v15, v7

    .line 498
    :goto_14a
    iget-object v0, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->fill:Landroid/graphics/Paint;

    const/4 v14, 0x0

    invoke-virtual {v0, v14}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 499
    iget-object v0, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->fill:Landroid/graphics/Paint;

    const/16 v1, 0xff

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 500
    sget-object v0, Ldev/flexy/controlcenter/LaunchPowerOff;->RIM_REST:[F

    array-length v0, v0

    new-array v7, v0, [F

    .line 501
    nop

    :goto_15d
    if-ge v15, v0, :cond_173

    .line 502
    sget-object v1, Ldev/flexy/controlcenter/LaunchPowerOff;->RIM_REST:[F

    aget v1, v1, v15

    sget-object v2, Ldev/flexy/controlcenter/LaunchPowerOff;->RIM_DRAG:[F

    aget v2, v2, v15

    sget-object v3, Ldev/flexy/controlcenter/LaunchPowerOff;->RIM_REST:[F

    aget v3, v3, v15

    sub-float/2addr v2, v3

    mul-float/2addr v2, v8

    add-float/2addr v1, v2

    aput v1, v7, v15

    .line 501
    add-int/lit8 v15, v15, 0x1

    goto :goto_15d

    .line 504
    :cond_173
    iget v0, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->u:F

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v0, v1

    sub-float v4, v11, v0

    iget v0, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->u:F

    mul-float v5, v0, v21

    sget-object v6, Ldev/flexy/controlcenter/LaunchPowerOff;->RIM_AT:[F

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v12

    move v3, v13

    move/from16 v8, p3

    invoke-direct/range {v0 .. v8}, Ldev/flexy/controlcenter/LaunchPowerOff;->rim(Landroid/graphics/Canvas;FFFF[F[FF)V

    .line 506
    const/high16 v0, 0x3f400000    # 0.75f

    iget v1, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->u:F

    mul-float/2addr v1, v0

    add-float v15, v13, v1

    .line 507
    const v0, 0x41666666    # 14.4f

    iget v1, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->u:F

    mul-float/2addr v1, v0

    .line 508
    iget-object v0, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->line:Landroid/graphics/Paint;

    invoke-virtual {v0, v14}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 509
    iget-object v0, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->line:Landroid/graphics/Paint;

    const/4 v2, -0x1

    move/from16 v3, p3

    invoke-static {v2, v3}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 510
    iget-object v0, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->line:Landroid/graphics/Paint;

    const v2, 0x404ccccd    # 3.2f

    iget v3, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->u:F

    mul-float/2addr v3, v2

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 511
    iget-object v0, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->tmp:Landroid/graphics/RectF;

    sub-float v2, v12, v1

    sub-float v3, v15, v1

    add-float v4, v12, v1

    add-float/2addr v1, v15

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 512
    iget-object v1, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->tmp:Landroid/graphics/RectF;

    const/4 v4, 0x0

    iget-object v5, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->line:Landroid/graphics/Paint;

    const/high16 v2, -0x3dc00000    # -48.0f

    const/high16 v3, 0x438a0000    # 276.0f

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 513
    const v0, -0x3e91999a    # -14.9f

    iget v1, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->u:F

    mul-float/2addr v1, v0

    add-float v2, v15, v1

    const v0, -0x40333333    # -1.6f

    iget v1, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->u:F

    mul-float/2addr v1, v0

    add-float v4, v15, v1

    iget-object v5, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->line:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move v1, v12

    move v3, v12

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 514
    return-void

    :array_1e8
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data

    :array_1f2
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private drawLabel(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FFFF)V
    .registers 24

    .line 439
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p3

    move/from16 v3, p4

    invoke-virtual/range {p2 .. p2}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v4

    .line 440
    invoke-static {}, Ldev/flexy/controlcenter/LaunchPowerOff;->text()Ljava/lang/String;

    move-result-object v5

    .line 441
    iget-object v6, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->track:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->centerY()F

    move-result v6

    const/high16 v7, 0x40f00000    # 7.5f

    iget v8, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->u:F

    mul-float/2addr v8, v7

    add-float/2addr v6, v8

    .line 442
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v7

    .line 443
    const/high16 v8, 0x3f800000    # 1.0f

    cmpl-float v9, v3, v8

    if-eqz v9, :cond_2d

    .line 444
    move/from16 v9, p5

    move/from16 v10, p6

    invoke-virtual {v1, v3, v3, v9, v10}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 446
    :cond_2d
    iget-object v3, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->label:Landroid/text/TextPaint;

    iget v9, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->textSize:F

    mul-float/2addr v9, v4

    iget v10, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->textSize:F

    const v11, 0x5cffffff

    invoke-static {v11, v2}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v11

    const/16 v12, 0x190

    invoke-static {v3, v9, v10, v12, v11}, Ldev/flexy/controlcenter/Style;->text(Landroid/text/TextPaint;FFII)Landroid/text/TextPaint;

    .line 447
    iget-object v3, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->label:Landroid/text/TextPaint;

    const/4 v9, 0x0

    invoke-virtual {v3, v9}, Landroid/text/TextPaint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 448
    iget v3, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->textX:F

    iget-object v10, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->label:Landroid/text/TextPaint;

    invoke-virtual {v1, v5, v3, v6, v10}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 449
    iget-object v3, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->shine:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    iget v3, v3, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->v:F

    mul-float/2addr v3, v2

    .line 450
    const v2, 0x3b449ba6    # 0.003f

    cmpl-float v2, v3, v2

    if-lez v2, :cond_b2

    .line 451
    const/high16 v2, 0x43200000    # 160.0f

    iget v10, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->u:F

    mul-float/2addr v10, v2

    .line 452
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v13

    const-wide/16 v15, 0x9c4

    rem-long/2addr v13, v15

    long-to-float v2, v13

    const v11, 0x451c4000    # 2500.0f

    div-float/2addr v2, v11

    .line 453
    iget v11, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->textX:F

    sub-float/2addr v11, v10

    iget v13, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->textW:F

    add-float/2addr v13, v10

    mul-float/2addr v13, v2

    add-float/2addr v11, v13

    .line 454
    iget-object v2, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->bandMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v2, v10, v8}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 455
    iget-object v2, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->bandMatrix:Landroid/graphics/Matrix;

    const/4 v8, 0x0

    invoke-virtual {v2, v11, v8}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 456
    iget-object v2, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->band:Landroid/graphics/LinearGradient;

    iget-object v8, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->bandMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v2, v8}, Landroid/graphics/LinearGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 457
    iget-object v2, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->label:Landroid/text/TextPaint;

    iget v8, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->textSize:F

    mul-float/2addr v8, v4

    iget v4, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->textSize:F

    const/4 v10, -0x1

    invoke-static {v2, v8, v4, v12, v10}, Ldev/flexy/controlcenter/Style;->text(Landroid/text/TextPaint;FFII)Landroid/text/TextPaint;

    .line 458
    iget-object v2, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->label:Landroid/text/TextPaint;

    iget-object v4, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->band:Landroid/graphics/LinearGradient;

    invoke-virtual {v2, v4}, Landroid/text/TextPaint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 459
    iget-object v2, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->label:Landroid/text/TextPaint;

    const/high16 v4, 0x437f0000    # 255.0f

    invoke-static {v3}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v3

    mul-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setAlpha(I)V

    .line 460
    iget v2, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->textX:F

    iget-object v3, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->label:Landroid/text/TextPaint;

    invoke-virtual {v1, v5, v2, v6, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 461
    iget-object v0, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->label:Landroid/text/TextPaint;

    invoke-virtual {v0, v9}, Landroid/text/TextPaint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 463
    :cond_b2
    invoke-virtual {v1, v7}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 464
    return-void
.end method

.method private endTouch(Ldev/flexy/controlcenter/CCView;)V
    .registers 6

    .line 632
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->dragKnob:Z

    .line 633
    iput-boolean v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downCancel:Z

    .line 634
    iput-boolean v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downEmpty:Z

    .line 635
    iput-boolean v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downTrack:Z

    .line 636
    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/LaunchPowerOff;->postHold(Z)V

    .line 637
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->cancelPress:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    const v1, 0x3eb33333    # 0.35f

    const v2, 0x3f19999a    # 0.6f

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v1, v2}, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->to(FFF)V

    .line 638
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    .line 639
    return-void
.end method

.method private giveUp()V
    .registers 6

    .line 684
    :try_start_0
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->handler()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->timeout:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
    :try_end_9
    .catchall {:try_start_0 .. :try_end_9} :catchall_a

    .line 686
    goto :goto_b

    .line 685
    :catchall_a
    move-exception v0

    .line 687
    :goto_b
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->owner:Ldev/flexy/controlcenter/CCView;

    .line 688
    if-eqz v0, :cond_36

    iget-boolean v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->closing:Z

    if-nez v1, :cond_36

    .line 689
    const/4 v1, 0x0

    iput-boolean v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->committed:Z

    .line 690
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->knob:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    const v2, 0x3ee66666    # 0.45f

    const/high16 v3, 0x3f400000    # 0.75f

    const/4 v4, 0x0

    invoke-virtual {v1, v4, v2, v3}, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->to(FFF)V

    .line 691
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->press:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    const v2, 0x3f4ccccd    # 0.8f

    const v3, 0x3e99999a    # 0.3f

    invoke-virtual {v1, v4, v3, v2}, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->to(FFF)V

    .line 692
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->shine:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2, v3, v2}, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->to(FFF)V

    .line 693
    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/LaunchPowerOff;->close(Ldev/flexy/controlcenter/CCView;)V

    .line 695
    :cond_36
    return-void
.end method

.method private static grow(F)F
    .registers 11

    .line 392
    const/4 v0, 0x0

    cmpg-float v1, p0, v0

    if-gtz v1, :cond_6

    .line 393
    return v0

    .line 396
    :cond_6
    nop

    .line 397
    nop

    .line 398
    const-wide v0, 0x3fe051eb851eb852L    # 0.51

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    const-wide v2, 0x403921fb54442d18L    # 25.132741228718345

    mul-double/2addr v0, v2

    .line 399
    float-to-double v2, p0

    const-wide v4, -0x3fce68367836ad3cL    # -17.59291886010284

    mul-double/2addr v4, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->exp(D)D

    move-result-wide v4

    .line 400
    mul-double/2addr v2, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    const-wide v8, 0x403197c987c952c4L    # 17.59291886010284

    div-double/2addr v8, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    mul-double/2addr v8, v0

    add-double/2addr v6, v8

    mul-double/2addr v4, v6

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v0, v4

    double-to-float p0, v0

    return p0
.end method

.method static holdGlow(Ldev/flexy/controlcenter/CCView;Landroid/graphics/Canvas;)V
    .registers 11

    .line 222
    :try_start_0
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->powerPress()Ldev/flexy/controlcenter/Glass$Press;

    move-result-object v0

    .line 223
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->powerRect()Landroid/graphics/RectF;

    move-result-object v1

    .line 224
    if-eqz v0, :cond_22

    iget-object v2, v0, Ldev/flexy/controlcenter/Glass$Press;->progress:Ldev/flexy/controlcenter/Glass$Spring;

    iget v2, v2, Ldev/flexy/controlcenter/Glass$Spring;->target:F

    const/high16 v3, 0x3f000000    # 0.5f

    cmpl-float v2, v2, v3

    if-lez v2, :cond_22

    sget-object v2, Ldev/flexy/controlcenter/LaunchPowerOff;->live:Ldev/flexy/controlcenter/LaunchPowerOff;

    if-nez v2, :cond_22

    if-eqz v1, :cond_22

    invoke-virtual {v1}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_22

    const/4 v2, 0x1

    goto :goto_23

    :cond_22
    const/4 v2, 0x0

    .line 225
    :goto_23
    const-wide/16 v3, 0x0

    if-nez v2, :cond_2a

    .line 226
    sput-wide v3, Ldev/flexy/controlcenter/LaunchPowerOff;->holdAt:J

    .line 227
    return-void

    .line 229
    :cond_2a
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    .line 230
    sget-wide v7, Ldev/flexy/controlcenter/LaunchPowerOff;->holdAt:J

    cmp-long v2, v7, v3

    if-nez v2, :cond_36

    .line 231
    sput-wide v5, Ldev/flexy/controlcenter/LaunchPowerOff;->holdAt:J

    .line 233
    :cond_36
    sget-wide v2, Ldev/flexy/controlcenter/LaunchPowerOff;->holdAt:J

    sub-long/2addr v5, v2

    long-to-float v2, v5

    const v3, 0x44898000    # 1100.0f

    div-float/2addr v2, v3

    invoke-static {v2}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v2

    .line 234
    sget-object v3, Ldev/flexy/controlcenter/LaunchPowerOff;->TMP:Landroid/graphics/RectF;

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {v0, v1, v3, v4, v5}, Ldev/flexy/controlcenter/Glass$Press;->apply(Landroid/graphics/RectF;Landroid/graphics/RectF;F[F)V

    .line 235
    sget-object v0, Ldev/flexy/controlcenter/LaunchPowerOff;->TMP:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v5

    sget-object v0, Ldev/flexy/controlcenter/LaunchPowerOff;->TMP:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v6

    sget-object v0, Ldev/flexy/controlcenter/LaunchPowerOff;->TMP:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float v7, v0, v1

    const v0, 0x3dcccccd    # 0.1f

    mul-float/2addr v0, v2

    mul-float/2addr v0, v2

    const/4 v1, -0x1

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v8

    move-object v3, p0

    move-object v4, p1

    invoke-virtual/range {v3 .. v8}, Ldev/flexy/controlcenter/CCView;->fillCircle(Landroid/graphics/Canvas;FFFI)V

    .line 236
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->postInvalidateOnAnimation()V
    :try_end_74
    .catchall {:try_start_0 .. :try_end_74} :catchall_75

    .line 239
    goto :goto_7b

    .line 237
    :catchall_75
    move-exception p0

    .line 238
    const-string p1, "power hold glow"

    invoke-static {p1, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 240
    :goto_7b
    return-void
.end method

.method private static inflated(Landroid/graphics/RectF;FFF)Z
    .registers 5

    .line 545
    iget v0, p0, Landroid/graphics/RectF;->left:F

    sub-float/2addr v0, p1

    cmpl-float v0, p2, v0

    if-ltz v0, :cond_1e

    iget v0, p0, Landroid/graphics/RectF;->right:F

    add-float/2addr v0, p1

    cmpg-float p2, p2, v0

    if-gtz p2, :cond_1e

    iget p2, p0, Landroid/graphics/RectF;->top:F

    sub-float/2addr p2, p1

    cmpl-float p2, p3, p2

    if-ltz p2, :cond_1e

    iget p0, p0, Landroid/graphics/RectF;->bottom:F

    add-float/2addr p0, p1

    cmpg-float p0, p3, p0

    if-gtz p0, :cond_1e

    const/4 p0, 0x1

    goto :goto_1f

    :cond_1e
    const/4 p0, 0x0

    :goto_1f
    return p0
.end method

.method private static knobLook(Z)Ldev/flexy/controlcenter/Glass$Look;
    .registers 3

    .line 189
    sget-object v0, Ldev/flexy/controlcenter/CCView;->LOOK_CHROME:Ldev/flexy/controlcenter/Glass$Look;

    if-eqz v0, :cond_b

    sget-object v0, Ldev/flexy/controlcenter/CCView;->LOOK_CHROME:Ldev/flexy/controlcenter/Glass$Look;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/Glass$Look;->copy()Ldev/flexy/controlcenter/Glass$Look;

    move-result-object v0

    goto :goto_10

    :cond_b
    new-instance v0, Ldev/flexy/controlcenter/Glass$Look;

    invoke-direct {v0}, Ldev/flexy/controlcenter/Glass$Look;-><init>()V

    .line 190
    :goto_10
    if-eqz p0, :cond_16

    const v1, 0x3e23d70a    # 0.16f

    goto :goto_19

    :cond_16
    const v1, 0x3db851ec    # 0.09f

    :goto_19
    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->gain:F

    .line 191
    const/4 v1, 0x0

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->adapt:F

    .line 192
    if-eqz p0, :cond_24

    const p0, 0xaffffff

    goto :goto_27

    :cond_24
    const p0, 0x10ffffff

    :goto_27
    iput p0, v0, Ldev/flexy/controlcenter/Glass$Look;->surface:I

    .line 193
    return-object v0
.end method

.method private knobX(F)F
    .registers 6

    .line 292
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->track:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    const/high16 v1, 0x42380000    # 46.0f

    iget v2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->u:F

    mul-float/2addr v2, v1

    add-float/2addr v0, v2

    .line 293
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->track:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    const/high16 v2, 0x41c00000    # 24.0f

    iget v3, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->u:F

    mul-float/2addr v3, v2

    sub-float/2addr v1, v3

    .line 294
    sub-float/2addr v1, v0

    mul-float/2addr v1, p1

    add-float/2addr v0, v1

    return v0
.end method

.method private onHold()V
    .registers 3

    .line 653
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->owner:Ldev/flexy/controlcenter/CCView;

    .line 654
    iget-boolean v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downTrack:Z

    if-eqz v1, :cond_1c

    if-eqz v0, :cond_1c

    iget-boolean v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->committed:Z

    if-nez v1, :cond_1c

    iget-boolean v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->closing:Z

    if-nez v1, :cond_1c

    .line 655
    const/4 v1, 0x0

    iput-boolean v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downTrack:Z

    .line 656
    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/CCView;->haptic(I)V

    .line 657
    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/LaunchPowerOff;->close(Ldev/flexy/controlcenter/CCView;)V

    .line 658
    invoke-static {}, Ldev/flexy/controlcenter/LaunchActions;->onePowerMenu()V

    .line 660
    :cond_1c
    return-void
.end method

.method private onKnob(FF)Z
    .registers 5

    .line 538
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->knob:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    iget v0, v0, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->v:F

    invoke-static {v0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v0

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/LaunchPowerOff;->knobX(F)F

    move-result v0

    sub-float/2addr p1, v0

    .line 539
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->track:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v0

    sub-float/2addr p2, v0

    .line 540
    const/high16 v0, 0x424f0000    # 51.75f

    iget v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->u:F

    mul-float/2addr v1, v0

    .line 541
    mul-float/2addr p1, p1

    mul-float/2addr p2, p2

    add-float/2addr p1, p2

    mul-float/2addr v1, v1

    cmpg-float p1, p1, v1

    if-gtz p1, :cond_23

    const/4 p1, 0x1

    goto :goto_24

    :cond_23
    const/4 p1, 0x0

    :goto_24
    return p1
.end method

.method private paint(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    .registers 15

    .line 351
    nop

    .line 352
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->knob:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    iget v0, v0, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->v:F

    invoke-static {v0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v0

    .line 354
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->button:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_18

    iget-boolean v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->closing:Z

    if-nez v1, :cond_18

    .line 355
    invoke-direct {p0, p1, p2, p3}, Ldev/flexy/controlcenter/LaunchPowerOff;->drawButton(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V

    .line 357
    :cond_18
    iget v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->shown:F

    const v2, 0x3a83126f    # 0.001f

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_22

    .line 358
    return-void

    .line 360
    :cond_22
    invoke-virtual {p2}, Ldev/flexy/controlcenter/CCView;->getWidth()I

    move-result v1

    int-to-float v6, v1

    invoke-virtual {p2}, Ldev/flexy/controlcenter/CCView;->getHeight()I

    move-result v1

    int-to-float v7, v1

    const v1, 0x3f6e147b    # 0.93f

    iget v3, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->shown:F

    mul-float/2addr v3, v1

    mul-float/2addr v3, p3

    const/high16 v1, -0x1000000

    invoke-static {v1, v3}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v3

    invoke-virtual {p2, v3}, Ldev/flexy/controlcenter/CCView;->flat(I)Landroid/graphics/Paint;

    move-result-object v8

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v3, p1

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 361
    iget v3, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->shown:F

    mul-float/2addr v3, p3

    .line 362
    const p3, 0x3da3d70a    # 0.08f

    iget v4, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->shown:F

    mul-float/2addr v4, p3

    const p3, 0x3f6b851f    # 0.92f

    add-float/2addr v4, p3

    .line 364
    invoke-direct {p0, p1, p2, v3, v4}, Ldev/flexy/controlcenter/LaunchPowerOff;->drawCancel(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FF)V

    .line 365
    iget-boolean p3, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->committed:Z

    if-eqz p3, :cond_5a

    const/high16 p3, 0x3f800000    # 1.0f

    goto :goto_5b

    :cond_5a
    move p3, v0

    .line 366
    :goto_5b
    cmpl-float v2, p3, v2

    if-lez v2, :cond_78

    .line 367
    invoke-virtual {p2}, Ldev/flexy/controlcenter/CCView;->getWidth()I

    move-result v2

    int-to-float v8, v2

    invoke-virtual {p2}, Ldev/flexy/controlcenter/CCView;->getHeight()I

    move-result v2

    int-to-float v9, v2

    mul-float/2addr p3, v3

    invoke-static {v1, p3}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result p3

    invoke-virtual {p2, p3}, Ldev/flexy/controlcenter/CCView;->flat(I)Landroid/graphics/Paint;

    move-result-object v10

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v5, p1

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 369
    :cond_78
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result p3

    .line 370
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->track:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    iget-object v2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->track:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    invoke-virtual {p1, v4, v4, v1, v2}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 371
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->fill:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 372
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->fill:Landroid/graphics/Paint;

    const v2, 0x11ffffff

    invoke-static {v2, v3}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 373
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->track:Landroid/graphics/RectF;

    iget-object v2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->track:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v2, v4

    iget-object v5, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->track:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    div-float/2addr v5, v4

    iget-object v4, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v5, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 374
    const/4 v9, 0x0

    const/4 v10, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    move-object v4, p0

    move-object v5, p1

    move-object v6, p2

    move v7, v3

    invoke-direct/range {v4 .. v10}, Ldev/flexy/controlcenter/LaunchPowerOff;->drawLabel(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FFFF)V

    .line 375
    invoke-direct {p0, p1, p2, v3, v0}, Ldev/flexy/controlcenter/LaunchPowerOff;->drawKnob(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FF)V

    .line 376
    invoke-virtual {p1, p3}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 377
    return-void
.end method

.method private postHold(Z)V
    .registers 5

    .line 643
    :try_start_0
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->handler()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->hold:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 644
    if-eqz p1, :cond_16

    .line 645
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->handler()Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->hold:Ljava/lang/Runnable;

    const-wide/16 v1, 0x1f4

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_16
    .catchall {:try_start_0 .. :try_end_16} :catchall_17

    .line 649
    :cond_16
    goto :goto_1d

    .line 647
    :catchall_17
    move-exception p1

    .line 648
    const-string v0, "launchers: power hold timer"

    invoke-static {v0, p1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 650
    :goto_1d
    return-void
.end method

.method private rim(Landroid/graphics/Canvas;FFFF[F[FF)V
    .registers 13

    .line 427
    array-length v0, p7

    new-array v0, v0, [I

    .line 428
    const/4 v1, 0x0

    :goto_4
    array-length v2, p7

    if-ge v1, v2, :cond_18

    .line 429
    aget v2, p7, v1

    invoke-static {v2}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v2

    mul-float/2addr v2, p8

    const/4 v3, -0x1

    invoke-static {v3, v2}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v2

    aput v2, v0, v1

    .line 428
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 431
    :cond_18
    iget-object p7, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->line:Landroid/graphics/Paint;

    new-instance p8, Landroid/graphics/SweepGradient;

    invoke-direct {p8, p2, p3, v0, p6}, Landroid/graphics/SweepGradient;-><init>(FF[I[F)V

    invoke-virtual {p7, p8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 432
    iget-object p6, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->line:Landroid/graphics/Paint;

    invoke-virtual {p6, p5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 433
    iget-object p5, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->line:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, p5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 434
    iget-object p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->line:Landroid/graphics/Paint;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 435
    return-void
.end method

.method static skipChrome(Ljava/lang/String;)Z
    .registers 3

    .line 215
    sget-object v0, Ldev/flexy/controlcenter/LaunchPowerOff;->live:Ldev/flexy/controlcenter/LaunchPowerOff;

    .line 216
    const-string v1, "power"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_12

    if-eqz v0, :cond_12

    iget-boolean p0, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->closing:Z

    if-nez p0, :cond_12

    const/4 p0, 0x1

    goto :goto_13

    :cond_12
    const/4 p0, 0x0

    :goto_13
    return p0
.end method

.method private static smooth(F)F
    .registers 3

    .line 300
    invoke-static {p0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result p0

    .line 301
    mul-float v0, p0, p0

    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr p0, v1

    const/high16 v1, 0x40400000    # 3.0f

    sub-float/2addr v1, p0

    mul-float/2addr v0, v1

    return v0
.end method

.method private static text()Ljava/lang/String;
    .registers 2

    .line 288
    const-string v0, "\u0412\u044b\u043a\u043b\u044e\u0447\u0438\u0442\u0435"

    const-string v1, "slide to power off"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method closesOnOutsideTap()Z
    .registers 2

    .line 529
    const/4 v0, 0x0

    return v0
.end method

.method contains(FF)Z
    .registers 3

    .line 524
    const/4 p1, 0x1

    return p1
.end method

.method draw(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    .registers 4

    .line 342
    iput-object p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->owner:Ldev/flexy/controlcenter/CCView;

    .line 344
    :try_start_2
    invoke-direct {p0, p1, p2, p3}, Ldev/flexy/controlcenter/LaunchPowerOff;->paint(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    :try_end_5
    .catchall {:try_start_2 .. :try_end_5} :catchall_6

    .line 347
    goto :goto_c

    .line 345
    :catchall_6
    move-exception p1

    .line 346
    const-string p2, "power off draw"

    invoke-static {p2, p1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 348
    :goto_c
    return-void
.end method

.method drawContent(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    .registers 4

    .line 518
    return-void
.end method

.method keepsOnRotation()Z
    .registers 2

    .line 699
    const/4 v0, 0x1

    return v0
.end method

.method layout(Ldev/flexy/controlcenter/CCView;)V
    .registers 13

    .line 248
    iput-object p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->owner:Ldev/flexy/controlcenter/CCView;

    .line 249
    sput-object p0, Ldev/flexy/controlcenter/LaunchPowerOff;->live:Ldev/flexy/controlcenter/LaunchPowerOff;

    .line 250
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v0

    .line 251
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->screenWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v0

    .line 252
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->screenHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v0

    .line 253
    const/high16 v3, 0x42700000    # 60.0f

    sub-float v3, v1, v3

    const v4, 0x43bdc000    # 379.5f

    div-float/2addr v3, v4

    const/high16 v5, 0x3f000000    # 0.5f

    invoke-static {v5, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v6, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    iput v3, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->sc:F

    .line 254
    iget v3, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->sc:F

    mul-float/2addr v3, v0

    iput v3, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->u:F

    .line 255
    iget-object v3, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->to:Landroid/graphics/RectF;

    const/4 v6, 0x0

    invoke-virtual {p1, v6}, Ldev/flexy/controlcenter/CCView;->sx(F)F

    move-result v7

    invoke-virtual {p1, v6}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v8

    invoke-virtual {p1, v1}, Ldev/flexy/controlcenter/CCView;->sx(F)F

    move-result v9

    invoke-virtual {p1, v2}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v10

    invoke-virtual {v3, v7, v8, v9, v10}, Landroid/graphics/RectF;->set(FFFF)V

    .line 256
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->tablet()Z

    move-result v3

    if-eqz v3, :cond_5a

    .line 257
    iget-object v3, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->to:Landroid/graphics/RectF;

    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->getWidth()I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->getHeight()I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {v3, v6, v6, v7, v8}, Landroid/graphics/RectF;->set(FFFF)V

    .line 259
    :cond_5a
    iput v6, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->toRadius:F

    .line 260
    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v1, v3

    invoke-virtual {p1, v1}, Ldev/flexy/controlcenter/CCView;->sx(F)F

    move-result v1

    .line 261
    const/high16 v6, 0x428c0000    # 70.0f

    invoke-virtual {p1, v6}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v6

    .line 262
    iget-object v7, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->track:Landroid/graphics/RectF;

    iget v8, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->u:F

    mul-float/2addr v8, v4

    div-float/2addr v8, v3

    sub-float v8, v1, v8

    iget v9, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->u:F

    mul-float/2addr v9, v4

    div-float/2addr v9, v3

    add-float/2addr v9, v1

    const/high16 v4, 0x42b80000    # 92.0f

    iget v10, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->u:F

    mul-float/2addr v10, v4

    add-float/2addr v10, v6

    invoke-virtual {v7, v8, v6, v9, v10}, Landroid/graphics/RectF;->set(FFFF)V

    .line 263
    const v4, 0x43188000    # 152.5f

    iget v6, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->sc:F

    mul-float/2addr v6, v4

    sub-float/2addr v2, v6

    invoke-virtual {p1, v2}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v2

    .line 264
    const/high16 v4, 0x42a00000    # 80.0f

    iget v6, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->u:F

    mul-float/2addr v6, v4

    div-float/2addr v6, v3

    .line 265
    iget-object v4, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->cancel:Landroid/graphics/RectF;

    sub-float v7, v1, v6

    sub-float v8, v2, v6

    add-float/2addr v1, v6

    add-float/2addr v2, v6

    invoke-virtual {v4, v7, v8, v1, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 266
    invoke-static {}, Ldev/flexy/controlcenter/LaunchPowerOff;->text()Ljava/lang/String;

    move-result-object v1

    .line 267
    const v2, 0x4383e000    # 263.75f

    iget v4, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->u:F

    mul-float/2addr v4, v2

    .line 268
    const/high16 v2, 0x41c00000    # 24.0f

    iget v6, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->sc:F

    mul-float/2addr v6, v2

    iput v6, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->textSize:F

    .line 269
    iget-object v2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->label:Landroid/text/TextPaint;

    iget v6, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->textSize:F

    mul-float/2addr v6, v0

    iget v7, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->textSize:F

    const/16 v8, 0x190

    const/4 v9, -0x1

    invoke-static {v2, v6, v7, v8, v9}, Ldev/flexy/controlcenter/Style;->text(Landroid/text/TextPaint;FFII)Landroid/text/TextPaint;

    .line 270
    iget-object v2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->label:Landroid/text/TextPaint;

    invoke-virtual {v2, v1}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v2

    iput v2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->textW:F

    .line 271
    :goto_c1
    iget v2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->textW:F

    cmpl-float v2, v2, v4

    if-lez v2, :cond_e7

    iget v2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->textSize:F

    const/high16 v6, 0x41500000    # 13.0f

    cmpl-float v2, v2, v6

    if-lez v2, :cond_e7

    .line 272
    iget v2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->textSize:F

    sub-float/2addr v2, v5

    iput v2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->textSize:F

    .line 273
    iget-object v2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->label:Landroid/text/TextPaint;

    iget v6, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->textSize:F

    mul-float/2addr v6, v0

    iget v7, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->textSize:F

    invoke-static {v2, v6, v7, v8, v9}, Ldev/flexy/controlcenter/Style;->text(Landroid/text/TextPaint;FFII)Landroid/text/TextPaint;

    .line 274
    iget-object v2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->label:Landroid/text/TextPaint;

    invoke-virtual {v2, v1}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v2

    iput v2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->textW:F

    goto :goto_c1

    .line 276
    :cond_e7
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->track:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    const v1, 0x435fa000    # 223.625f

    iget v2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->u:F

    mul-float/2addr v2, v1

    add-float/2addr v0, v2

    iget v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->textW:F

    div-float/2addr v1, v3

    sub-float/2addr v0, v1

    iput v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->textX:F

    .line 277
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->powerRect()Landroid/graphics/RectF;

    move-result-object p1

    .line 278
    if-eqz p1, :cond_10a

    invoke-virtual {p1}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_10a

    .line 279
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->button:Landroid/graphics/RectF;

    invoke-virtual {v0, p1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    goto :goto_10f

    .line 281
    :cond_10a
    iget-object p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->button:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/RectF;->setEmpty()V

    .line 283
    :goto_10f
    iget-object p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->from:Landroid/graphics/RectF;

    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->button:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_11c

    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->track:Landroid/graphics/RectF;

    goto :goto_11e

    :cond_11c
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->button:Landroid/graphics/RectF;

    :goto_11e
    invoke-virtual {p1, v0}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 284
    iget-object p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->from:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result p1

    div-float/2addr p1, v3

    iput p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->fromRadius:F

    .line 285
    return-void
.end method

.method onBack(Ldev/flexy/controlcenter/CCView;)Z
    .registers 2

    .line 534
    iget-boolean p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->committed:Z

    return p1
.end method

.method onClosed(Ldev/flexy/controlcenter/CCView;)V
    .registers 3

    .line 722
    :try_start_0
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->handler()Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->timeout:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 723
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->handler()Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->hold:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
    :try_end_12
    .catchall {:try_start_0 .. :try_end_12} :catchall_13

    .line 725
    goto :goto_14

    .line 724
    :catchall_13
    move-exception p1

    .line 726
    :goto_14
    sget-object p1, Ldev/flexy/controlcenter/LaunchPowerOff;->live:Ldev/flexy/controlcenter/LaunchPowerOff;

    const/4 v0, 0x0

    if-ne p1, p0, :cond_1b

    .line 727
    sput-object v0, Ldev/flexy/controlcenter/LaunchPowerOff;->live:Ldev/flexy/controlcenter/LaunchPowerOff;

    .line 729
    :cond_1b
    iput-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->owner:Ldev/flexy/controlcenter/CCView;

    .line 730
    return-void
.end method

.method onOrientationChanged(Ldev/flexy/controlcenter/CCView;)V
    .registers 7

    .line 704
    iget-boolean v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->dragKnob:Z

    .line 705
    const/4 v1, 0x0

    iput-boolean v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->dragKnob:Z

    .line 706
    iput-boolean v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downCancel:Z

    .line 707
    iput-boolean v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downEmpty:Z

    .line 708
    iput-boolean v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downTrack:Z

    .line 709
    iput-boolean v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->moved:Z

    .line 710
    invoke-direct {p0, v1}, Ldev/flexy/controlcenter/LaunchPowerOff;->postHold(Z)V

    .line 711
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->cancelPress:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    const v2, 0x3eb33333    # 0.35f

    const v3, 0x3f19999a    # 0.6f

    const/4 v4, 0x0

    invoke-virtual {v1, v4, v2, v3}, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->to(FFF)V

    .line 712
    if-eqz v0, :cond_37

    iget-boolean v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->committed:Z

    if-nez v0, :cond_37

    .line 713
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->knob:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    const v1, 0x3ee66666    # 0.45f

    const/high16 v2, 0x3f400000    # 0.75f

    invoke-virtual {v0, v4, v1, v2}, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->to(FFF)V

    .line 714
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->press:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    const v1, 0x3e99999a    # 0.3f

    const v2, 0x3f4ccccd    # 0.8f

    invoke-virtual {v0, v4, v1, v2}, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->to(FFF)V

    .line 716
    :cond_37
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    .line 717
    return-void
.end method

.method onTouch(Ldev/flexy/controlcenter/CCView;Landroid/view/MotionEvent;FF)V
    .registers 16

    .line 550
    iput-object p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->owner:Ldev/flexy/controlcenter/CCView;

    .line 551
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p2

    .line 552
    const/4 v0, 0x6

    if-ne p2, v0, :cond_1b

    .line 553
    iget v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downX:F

    iget v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->lastX:F

    sub-float v1, p3, v1

    add-float/2addr v0, v1

    iput v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downX:F

    .line 554
    iget v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downY:F

    iget v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->lastY:F

    sub-float v1, p4, v1

    add-float/2addr v0, v1

    iput v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downY:F

    .line 556
    :cond_1b
    iput p3, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->lastX:F

    .line 557
    iput p4, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->lastY:F

    .line 558
    const/high16 v0, 0x41000000    # 8.0f

    const v1, 0x3e99999a    # 0.3f

    const/high16 v2, 0x3f400000    # 0.75f

    const v3, 0x3ee66666    # 0.45f

    const/high16 v4, 0x3f800000    # 1.0f

    const v5, 0x3f4ccccd    # 0.8f

    const/4 v6, 0x0

    const/4 v7, 0x1

    const/4 v8, 0x0

    packed-switch p2, :pswitch_data_166

    goto/16 :goto_165

    .line 620
    :pswitch_36
    iget-boolean p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->dragKnob:Z

    if-eqz p2, :cond_48

    iget-boolean p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->committed:Z

    if-nez p2, :cond_48

    .line 621
    iget-object p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->knob:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    invoke-virtual {p2, v6, v3, v2}, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->to(FFF)V

    .line 622
    iget-object p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->press:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    invoke-virtual {p2, v6, v1, v5}, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->to(FFF)V

    .line 624
    :cond_48
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/LaunchPowerOff;->endTouch(Ldev/flexy/controlcenter/CCView;)V

    .line 625
    goto/16 :goto_165

    .line 587
    :pswitch_4d
    iget-boolean p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->moved:Z

    if-nez p2, :cond_68

    iget p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downX:F

    sub-float p2, p3, p2

    float-to-double v1, p2

    iget p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downY:F

    sub-float p2, p4, p2

    float-to-double v9, p2

    invoke-static {v1, v2, v9, v10}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v1

    iget p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->slop:F

    float-to-double v9, p2

    cmpl-double p2, v1, v9

    if-lez p2, :cond_68

    .line 588
    iput-boolean v7, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->moved:Z

    .line 590
    :cond_68
    iget-boolean p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downTrack:Z

    if-eqz p2, :cond_75

    iget-boolean p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->moved:Z

    if-eqz p2, :cond_75

    .line 591
    iput-boolean v8, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downTrack:Z

    .line 592
    invoke-direct {p0, v8}, Ldev/flexy/controlcenter/LaunchPowerOff;->postHold(Z)V

    .line 594
    :cond_75
    iget-boolean p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->dragKnob:Z

    if-eqz p2, :cond_9e

    iget-boolean p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->committed:Z

    if-nez p2, :cond_9e

    .line 595
    invoke-direct {p0, v4}, Ldev/flexy/controlcenter/LaunchPowerOff;->knobX(F)F

    move-result p2

    invoke-direct {p0, v6}, Ldev/flexy/controlcenter/LaunchPowerOff;->knobX(F)F

    move-result p4

    sub-float/2addr p2, p4

    invoke-static {v4, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    .line 596
    iget-object p4, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->knob:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    iget v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->knobStart:F

    iget v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downX:F

    sub-float/2addr p3, v1

    div-float/2addr p3, p2

    add-float/2addr v0, p3

    invoke-static {v0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result p2

    invoke-virtual {p4, p2}, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->snap(F)V

    .line 597
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    goto :goto_bf

    .line 598
    :cond_9e
    iget-boolean p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downCancel:Z

    if-eqz p2, :cond_bf

    iget-object p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->cancel:Landroid/graphics/RectF;

    iget v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->u:F

    mul-float/2addr v1, v0

    invoke-static {p2, v1, p3, p4}, Ldev/flexy/controlcenter/LaunchPowerOff;->inflated(Landroid/graphics/RectF;FFF)Z

    move-result p2

    if-nez p2, :cond_bf

    .line 599
    iput-boolean v8, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downCancel:Z

    .line 600
    iget-object p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->cancelPress:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    const p3, 0x3eb33333    # 0.35f

    const p4, 0x3f19999a    # 0.6f

    invoke-virtual {p2, v6, p3, p4}, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->to(FFF)V

    .line 601
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    goto/16 :goto_165

    .line 598
    :cond_bf
    :goto_bf
    goto/16 :goto_165

    .line 605
    :pswitch_c1
    iget-boolean p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->dragKnob:Z

    if-eqz p2, :cond_e3

    iget-boolean p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->committed:Z

    if-nez p2, :cond_e3

    .line 606
    iget-object p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->knob:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    iget p2, p2, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->v:F

    const p3, 0x3f666666    # 0.9f

    cmpl-float p2, p2, p3

    if-ltz p2, :cond_d8

    .line 607
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/LaunchPowerOff;->commit(Ldev/flexy/controlcenter/CCView;)V

    goto :goto_fa

    .line 609
    :cond_d8
    iget-object p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->knob:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    invoke-virtual {p2, v6, v3, v2}, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->to(FFF)V

    .line 610
    iget-object p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->press:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    invoke-virtual {p2, v6, v1, v5}, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->to(FFF)V

    goto :goto_fa

    .line 612
    :cond_e3
    iget-boolean p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downCancel:Z

    if-eqz p2, :cond_eb

    .line 613
    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/LaunchPowerOff;->close(Ldev/flexy/controlcenter/CCView;)V

    goto :goto_fa

    .line 614
    :cond_eb
    iget-boolean p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downEmpty:Z

    if-eqz p2, :cond_fa

    iget-boolean p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->moved:Z

    if-nez p2, :cond_fa

    iget-boolean p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->committed:Z

    if-nez p2, :cond_fa

    .line 615
    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/LaunchPowerOff;->close(Ldev/flexy/controlcenter/CCView;)V

    .line 617
    :cond_fa
    :goto_fa
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/LaunchPowerOff;->endTouch(Ldev/flexy/controlcenter/CCView;)V

    .line 618
    goto :goto_165

    .line 560
    :pswitch_fe
    iput-boolean v8, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->dragKnob:Z

    .line 561
    iput-boolean v8, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downCancel:Z

    .line 562
    iput-boolean v8, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downEmpty:Z

    .line 563
    iput-boolean v8, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downTrack:Z

    .line 564
    iput-boolean v8, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->moved:Z

    .line 565
    iput p3, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downX:F

    .line 566
    iput p4, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downY:F

    .line 567
    iget-boolean p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->committed:Z

    if-nez p2, :cond_165

    iget-boolean p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->closing:Z

    if-eqz p2, :cond_115

    .line 568
    goto :goto_165

    .line 570
    :cond_115
    invoke-direct {p0, p3, p4}, Ldev/flexy/controlcenter/LaunchPowerOff;->onKnob(FF)Z

    move-result p2

    if-eqz p2, :cond_136

    .line 571
    iput-boolean v7, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->dragKnob:Z

    .line 572
    iget-object p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->knob:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    iget p2, p2, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->v:F

    invoke-static {p2}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result p2

    iput p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->knobStart:F

    .line 573
    iget-object p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->knob:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    iget p3, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->knobStart:F

    invoke-virtual {p2, p3}, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->snap(F)V

    .line 574
    iget-object p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->press:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    const/high16 p3, 0x3e800000    # 0.25f

    invoke-virtual {p2, v4, p3, v5}, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->to(FFF)V

    goto :goto_161

    .line 575
    :cond_136
    iget-object p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->cancel:Landroid/graphics/RectF;

    iget v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->u:F

    mul-float/2addr v1, v0

    invoke-static {p2, v1, p3, p4}, Ldev/flexy/controlcenter/LaunchPowerOff;->inflated(Landroid/graphics/RectF;FFF)Z

    move-result p2

    if-eqz p2, :cond_14c

    .line 576
    iput-boolean v7, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downCancel:Z

    .line 577
    iget-object p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->cancelPress:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    const p3, 0x3e4ccccd    # 0.2f

    invoke-virtual {p2, v4, p3, v5}, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->to(FFF)V

    goto :goto_161

    .line 578
    :cond_14c
    iget-object p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->track:Landroid/graphics/RectF;

    const/high16 v0, 0x40800000    # 4.0f

    iget v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->u:F

    mul-float/2addr v1, v0

    invoke-static {p2, v1, p3, p4}, Ldev/flexy/controlcenter/LaunchPowerOff;->inflated(Landroid/graphics/RectF;FFF)Z

    move-result p2

    if-nez p2, :cond_15c

    .line 579
    iput-boolean v7, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downEmpty:Z

    goto :goto_161

    .line 581
    :cond_15c
    iput-boolean v7, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downTrack:Z

    .line 582
    invoke-direct {p0, v7}, Ldev/flexy/controlcenter/LaunchPowerOff;->postHold(Z)V

    .line 584
    :goto_161
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    .line 585
    nop

    .line 629
    :cond_165
    :goto_165
    return-void

    :pswitch_data_166
    .packed-switch 0x0
        :pswitch_fe
        :pswitch_c1
        :pswitch_4d
        :pswitch_36
    .end packed-switch
.end method

.method step(Ldev/flexy/controlcenter/CCView;F)Z
    .registers 8

    .line 306
    iput-object p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->owner:Ldev/flexy/controlcenter/CCView;

    .line 307
    const v0, 0x3d4ccccd    # 0.05f

    invoke-static {p2, v0}, Ljava/lang/Math;->min(FF)F

    move-result p2

    const/4 v0, 0x0

    invoke-static {v0, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    .line 308
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->knob:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    invoke-virtual {v1, p2}, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->step(F)Z

    .line 309
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->press:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    invoke-virtual {v1, p2}, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->step(F)Z

    .line 310
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->cancelPress:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    invoke-virtual {v1, p2}, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->step(F)Z

    .line 311
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->shine:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    invoke-virtual {v1, p2}, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->step(F)Z

    .line 312
    iget-boolean v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->recorded:Z

    const/4 v2, 0x1

    if-nez v1, :cond_2c

    .line 314
    iput-boolean v2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->recorded:Z

    .line 315
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->refresh()V

    .line 317
    :cond_2c
    iget-boolean v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->closing:Z

    const v3, 0x3e99999a    # 0.3f

    if-nez v1, :cond_46

    .line 318
    iget p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->openT:F

    add-float/2addr p1, p2

    iput p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->openT:F

    .line 319
    iget p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->openT:F

    const p2, 0x3df5c28f    # 0.12f

    sub-float/2addr p1, p2

    div-float/2addr p1, v3

    invoke-static {p1}, Ldev/flexy/controlcenter/LaunchPowerOff;->smooth(F)F

    move-result p1

    iput p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->shown:F

    goto :goto_73

    .line 321
    :cond_46
    iget v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->closeT:F

    cmpg-float v1, v1, v0

    const/high16 v4, 0x3f800000    # 1.0f

    if-gez v1, :cond_5e

    .line 322
    iput v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->closeT:F

    .line 323
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->refresh()V

    .line 324
    iget-object p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->knob:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    invoke-virtual {p1, v0, v3, v4}, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->to(FFF)V

    .line 325
    iget-object p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->press:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    invoke-virtual {p1, v0, v3, v4}, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->to(FFF)V

    goto :goto_63

    .line 327
    :cond_5e
    iget p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->closeT:F

    add-float/2addr p1, p2

    iput p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->closeT:F

    .line 329
    :goto_63
    iget p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->shown:F

    iget p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->closeT:F

    div-float/2addr p2, v3

    invoke-static {p2}, Ldev/flexy/controlcenter/LaunchPowerOff;->smooth(F)F

    move-result p2

    sub-float/2addr v4, p2

    invoke-static {p1, v4}, Ljava/lang/Math;->min(FF)F

    move-result p1

    iput p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->shown:F

    .line 331
    :goto_73
    iget-object p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    iget-boolean p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->closing:Z

    if-eqz p2, :cond_7c

    iget p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->shown:F

    goto :goto_85

    :cond_7c
    const p2, 0x3ca3d70a    # 0.02f

    iget v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->shown:F

    invoke-static {p2, v1}, Ljava/lang/Math;->max(FF)F

    move-result p2

    :goto_85
    iput p2, p1, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    .line 332
    iget-object p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    iput v0, p1, Ldev/flexy/controlcenter/Glass$Spring;->velocity:F

    .line 333
    iget-object p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->rect:Landroid/graphics/RectF;

    iget-object p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->to:Landroid/graphics/RectF;

    invoke-virtual {p1, p2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 334
    iput v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->radius:F

    .line 335
    return v2
.end method
