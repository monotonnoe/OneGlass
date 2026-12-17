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

.field static final BUTTON_DARK:F = 0.58f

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

.field private knobStart:F

.field private final label:Landroid/text/TextPaint;

.field private lastX:F

.field private lastY:F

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

    .line 230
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
    .registers 11

    .line 185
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

    .line 90
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->bandMatrix:Landroid/graphics/Matrix;

    .line 91
    new-instance v0, Landroid/graphics/LinearGradient;

    const v1, 0xffffff

    const/4 v2, -0x1

    filled-new-array {v1, v2, v2, v1}, [I

    move-result-object v6

    const/4 v1, 0x4

    new-array v7, v1, [F

    fill-array-data v7, :array_c8

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->band:Landroid/graphics/LinearGradient;

    .line 93
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->u:F

    .line 94
    iput v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->sc:F

    .line 95
    const/high16 v1, 0x41c00000    # 24.0f

    iput v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->textSize:F

    .line 100
    const/high16 v1, -0x40800000    # -1.0f

    iput v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->closeT:F

    .line 103
    new-instance v1, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    invoke-direct {v1, v2}, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;-><init>(F)V

    iput-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->knob:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    .line 104
    new-instance v1, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    invoke-direct {v1, v2}, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;-><init>(F)V

    iput-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->press:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    .line 105
    new-instance v1, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    invoke-direct {v1, v2}, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;-><init>(F)V

    iput-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->cancelPress:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    .line 106
    new-instance v1, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    invoke-direct {v1, v0}, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;-><init>(F)V

    iput-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->shine:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    .line 118
    new-instance v0, Ldev/flexy/controlcenter/LaunchPowerOff$1;

    invoke-direct {v0, p0}, Ldev/flexy/controlcenter/LaunchPowerOff$1;-><init>(Ldev/flexy/controlcenter/LaunchPowerOff;)V

    iput-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->timeout:Ljava/lang/Runnable;

    .line 124
    new-instance v0, Ldev/flexy/controlcenter/LaunchPowerOff$2;

    invoke-direct {v0, p0}, Ldev/flexy/controlcenter/LaunchPowerOff$2;-><init>(Ldev/flexy/controlcenter/LaunchPowerOff;)V

    iput-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->hold:Ljava/lang/Runnable;

    .line 186
    nop

    .line 188
    :try_start_99
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v0
    :try_end_a5
    .catchall {:try_start_99 .. :try_end_a5} :catchall_a6

    .line 190
    goto :goto_a9

    .line 189
    :catchall_a6
    move-exception v0

    const/16 v0, 0x8

    .line 191
    :goto_a9
    int-to-float v0, v0

    iput v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->slop:F

    .line 192
    iput-object p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->owner:Ldev/flexy/controlcenter/CCView;

    .line 193
    const/4 p1, 0x0

    iput-boolean p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->continuous:Z

    .line 194
    iget-object p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->line:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 195
    iget-object p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->line:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 196
    iget-object p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->line:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 197
    return-void

    nop

    :array_c8
    .array-data 4
        0x0
        0x3eb33333    # 0.35f
        0x3f266666    # 0.65f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method static synthetic access$000(Ldev/flexy/controlcenter/LaunchPowerOff;)V
    .registers 1

    .line 37
    invoke-direct {p0}, Ldev/flexy/controlcenter/LaunchPowerOff;->giveUp()V

    return-void
.end method

.method static synthetic access$100(Ldev/flexy/controlcenter/LaunchPowerOff;)V
    .registers 1

    .line 37
    invoke-direct {p0}, Ldev/flexy/controlcenter/LaunchPowerOff;->onHold()V

    return-void
.end method

.method private commit(Ldev/flexy/controlcenter/CCView;)V
    .registers 6

    .line 655
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->committed:Z

    .line 656
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->knob:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    const/high16 v1, 0x3e800000    # 0.25f

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2, v1, v2}, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->to(FFF)V

    .line 657
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->shine:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    const/4 v1, 0x0

    const v3, 0x3e99999a    # 0.3f

    invoke-virtual {v0, v1, v3, v2}, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->to(FFF)V

    .line 658
    const/16 v0, 0x10

    invoke-virtual {p1, v0}, Ldev/flexy/controlcenter/CCView;->haptic(I)V

    .line 660
    :try_start_1a
    invoke-static {}, Ldev/flexy/controlcenter/LaunchActions;->powerNeedsUnlock()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_30

    .line 661
    iput-boolean v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->committed:Z

    .line 662
    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/LaunchPowerOff;->close(Ldev/flexy/controlcenter/CCView;)V

    .line 663
    new-instance p1, Ldev/flexy/controlcenter/LaunchPowerOff$PowerOff;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Ldev/flexy/controlcenter/LaunchPowerOff$PowerOff;-><init>(Ldev/flexy/controlcenter/LaunchPowerOff$1;)V

    invoke-static {p1}, Ldev/flexy/controlcenter/Launch;->secured(Ljava/lang/Runnable;)V

    goto :goto_40

    .line 665
    :cond_30
    iget-object p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->timeout:Ljava/lang/Runnable;

    invoke-static {v1, p1}, Ldev/flexy/controlcenter/LaunchActions;->power(ZLjava/lang/Runnable;)V

    .line 666
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->handler()Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->timeout:Ljava/lang/Runnable;

    const-wide/16 v1, 0x1f40

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_40
    .catchall {:try_start_1a .. :try_end_40} :catchall_41

    .line 671
    :goto_40
    goto :goto_4a

    .line 668
    :catchall_41
    move-exception p1

    .line 669
    const-string v0, "launchers: power"

    invoke-static {v0, p1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 670
    invoke-direct {p0}, Ldev/flexy/controlcenter/LaunchPowerOff;->giveUp()V

    .line 672
    :goto_4a
    return-void
.end method

.method private drawButton(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    .registers 20

    .line 368
    move-object/from16 v0, p0

    move/from16 v1, p3

    iget v2, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->openT:F

    .line 370
    invoke-static {v2}, Ldev/flexy/controlcenter/LaunchPowerOff;->grow(F)F

    move-result v3

    .line 371
    const v4, 0x3dcccccd    # 0.1f

    div-float/2addr v2, v4

    invoke-static {v2}, Ldev/flexy/controlcenter/LaunchPowerOff;->smooth(F)F

    move-result v2

    .line 372
    iget-object v4, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->button:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->height()F

    move-result v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    const v5, 0x3f0ccccd    # 0.55f

    mul-float/2addr v5, v3

    const/high16 v6, 0x3f800000    # 1.0f

    add-float/2addr v5, v6

    mul-float/2addr v4, v5

    .line 373
    iget-object v5, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->button:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->centerX()F

    move-result v5

    .line 374
    iget-object v7, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->button:Landroid/graphics/RectF;

    invoke-virtual {v7}, Landroid/graphics/RectF;->centerY()F

    move-result v15

    .line 375
    iget-object v7, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->tmp:Landroid/graphics/RectF;

    sub-float v8, v5, v4

    sub-float v9, v15, v4

    add-float v10, v5, v4

    add-float v11, v15, v4

    invoke-virtual {v7, v8, v9, v10, v11}, Landroid/graphics/RectF;->set(FFFF)V

    .line 376
    const v7, 0x3f7fbe77    # 0.999f

    cmpg-float v7, v2, v7

    if-gez v7, :cond_55

    .line 377
    sget-object v9, Ldev/flexy/controlcenter/CCView;->LOOK_CHROME:Ldev/flexy/controlcenter/Glass$Look;

    iget-object v10, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->tmp:Landroid/graphics/RectF;

    sub-float v7, v6, v2

    mul-float v13, v1, v7

    const/4 v14, 0x0

    const/4 v12, 0x0

    move-object/from16 v7, p2

    move-object/from16 v8, p1

    move v11, v4

    invoke-virtual/range {v7 .. v14}, Ldev/flexy/controlcenter/CCView;->glass(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FZFLdev/flexy/controlcenter/Glass$Press;)V

    .line 379
    :cond_55
    iget-object v7, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->fill:Landroid/graphics/Paint;

    const/4 v8, 0x0

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 380
    iget-object v7, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->fill:Landroid/graphics/Paint;

    const v8, 0x3f147ae1    # 0.58f

    mul-float/2addr v2, v8

    mul-float/2addr v2, v1

    const/high16 v8, -0x1000000

    invoke-static {v8, v2}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v2

    invoke-virtual {v7, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 381
    iget-object v0, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->fill:Landroid/graphics/Paint;

    move-object/from16 v2, p1

    invoke-virtual {v2, v5, v15, v4, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 382
    const v0, 0x3f333333    # 0.7f

    mul-float/2addr v3, v0

    add-float/2addr v3, v6

    const/high16 v0, 0x41980000    # 19.0f

    mul-float v12, v3, v0

    const/4 v0, -0x1

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v13

    const-string v9, "power"

    move-object/from16 v7, p2

    move-object/from16 v8, p1

    move v10, v5

    move v11, v15

    invoke-virtual/range {v7 .. v13}, Ldev/flexy/controlcenter/CCView;->glyphFitPt(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 383
    return-void
.end method

.method private drawCancel(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FF)V
    .registers 16

    .line 398
    iget-object p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->cancelPress:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    iget p2, p2, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->v:F

    const v0, 0x3d75c28f    # 0.06f

    mul-float/2addr p2, v0

    const/high16 v0, 0x3f800000    # 1.0f

    add-float/2addr p2, v0

    mul-float/2addr p4, p2

    .line 399
    iget-object p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->cancel:Landroid/graphics/RectF;

    invoke-virtual {p2}, Landroid/graphics/RectF;->centerX()F

    move-result p2

    .line 400
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->cancel:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v9

    .line 401
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->cancel:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    mul-float/2addr v0, p4

    .line 402
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->fill:Landroid/graphics/Paint;

    const/4 v10, 0x0

    invoke-virtual {v1, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 403
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->fill:Landroid/graphics/Paint;

    const v2, 0x23ffffff

    invoke-static {v2, p3}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 404
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v9, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 405
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->cancelPress:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    iget v1, v1, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->v:F

    const v2, 0x3a83126f    # 0.001f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_5a

    .line 406
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->fill:Landroid/graphics/Paint;

    iget-object v2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->cancelPress:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    iget v2, v2, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->v:F

    mul-float/2addr v2, p3

    const v3, 0x14ffffff

    invoke-static {v3, v2}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 407
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v9, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 409
    :cond_5a
    const/16 v1, 0x9

    new-array v6, v1, [F

    fill-array-data v6, :array_b8

    .line 410
    new-array v7, v1, [F

    fill-array-data v7, :array_ce

    .line 411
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

    .line 412
    const/high16 v0, 0x411c0000    # 9.75f

    iget v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->u:F

    mul-float/2addr v1, v0

    mul-float/2addr v1, p4

    .line 413
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->line:Landroid/graphics/Paint;

    invoke-virtual {v0, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 414
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->line:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-static {v2, p3}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result p3

    invoke-virtual {v0, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 415
    iget-object p3, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->line:Landroid/graphics/Paint;

    const/high16 v0, 0x40400000    # 3.0f

    iget v2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->u:F

    mul-float/2addr v2, v0

    mul-float/2addr v2, p4

    invoke-virtual {p3, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 416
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

    .line 417
    iget-object v8, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->line:Landroid/graphics/Paint;

    move v5, v0

    move v7, p4

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 418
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
    .registers 27

    .line 461
    move-object/from16 v9, p0

    move-object/from16 v10, p1

    move/from16 v11, p3

    iget-object v0, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->press:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    iget v0, v0, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->v:F

    invoke-static {v0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v7

    .line 462
    move/from16 v0, p4

    invoke-direct {v9, v0}, Ldev/flexy/controlcenter/LaunchPowerOff;->knobX(F)F

    move-result v8

    .line 463
    iget-object v0, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->track:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v15

    .line 464
    const/high16 v0, 0x421f0000    # 39.75f

    iget v1, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->u:F

    mul-float/2addr v1, v0

    iget-object v0, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->press:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    iget v0, v0, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->v:F

    const/high16 v2, 0x3e800000    # 0.25f

    mul-float/2addr v0, v2

    const/high16 v20, 0x3f800000    # 1.0f

    add-float v0, v0, v20

    mul-float v14, v1, v0

    .line 466
    const v0, 0x3c23d70a    # 0.01f

    cmpl-float v0, v7, v0

    if-lez v0, :cond_6b

    .line 467
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v12

    .line 468
    iget-object v0, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 469
    iget-object v0, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->path:Landroid/graphics/Path;

    sget-object v1, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v8, v15, v14, v1}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 470
    iget-object v0, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->path:Landroid/graphics/Path;

    const v1, 0x3f6147ae    # 0.88f

    mul-float/2addr v1, v14

    sget-object v2, Landroid/graphics/Path$Direction;->CCW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v8, v15, v1, v2}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 471
    iget-object v0, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->path:Landroid/graphics/Path;

    invoke-virtual {v10, v0}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 472
    mul-float v0, v11, v7

    const v1, 0x3f59999a    # 0.85f

    mul-float v3, v0, v1

    const v4, 0x3f3851ec    # 0.72f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move v5, v8

    move v6, v15

    invoke-direct/range {v0 .. v6}, Ldev/flexy/controlcenter/LaunchPowerOff;->drawLabel(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FFFF)V

    .line 473
    invoke-virtual {v10, v12}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 476
    :cond_6b
    const v0, 0x3f7fbe77    # 0.999f

    cmpg-float v0, v7, v0

    const/high16 v1, 0x437f0000    # 255.0f

    const/4 v2, 0x3

    const/4 v3, 0x0

    const v4, 0x3ee66666    # 0.45f

    const/high16 v5, -0x1000000

    if-gez v0, :cond_c2

    .line 477
    iget-object v0, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->fill:Landroid/graphics/Paint;

    new-instance v6, Landroid/graphics/LinearGradient;

    sub-float v13, v8, v14

    add-float v16, v8, v14

    mul-float v12, v11, v4

    .line 478
    invoke-static {v5, v12}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v12

    const v17, 0x3e0f5c29    # 0.14f

    mul-float v4, v11, v17

    invoke-static {v5, v4}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v4

    filled-new-array {v12, v4, v3}, [I

    move-result-object v17

    new-array v4, v2, [F

    fill-array-data v4, :array_1b2

    sget-object v19, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v12, v6

    move v3, v14

    move v14, v15

    move/from16 v21, v15

    move/from16 v15, v16

    move/from16 v16, v21

    move-object/from16 v18, v4

    invoke-direct/range {v12 .. v19}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 477
    invoke-virtual {v0, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 480
    iget-object v0, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->fill:Landroid/graphics/Paint;

    sub-float v4, v20, v7

    mul-float/2addr v4, v1

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 481
    iget-object v0, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->fill:Landroid/graphics/Paint;

    move/from16 v6, v21

    invoke-virtual {v10, v8, v6, v3, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_c4

    .line 476
    :cond_c2
    move v3, v14

    move v6, v15

    .line 483
    :goto_c4
    const v0, 0x3a83126f    # 0.001f

    cmpl-float v0, v7, v0

    const/high16 v4, 0x3f000000    # 0.5f

    if-lez v0, :cond_112

    .line 484
    iget-object v0, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->fill:Landroid/graphics/Paint;

    new-instance v15, Landroid/graphics/LinearGradient;

    sub-float v14, v6, v3

    add-float v16, v6, v3

    mul-float v12, v11, v4

    .line 485
    invoke-static {v5, v12}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v12

    const v13, 0x3e19999a    # 0.15f

    mul-float/2addr v13, v11

    invoke-static {v5, v13}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v13

    const v17, 0x3ee66666    # 0.45f

    mul-float v4, v11, v17

    invoke-static {v5, v4}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v4

    filled-new-array {v12, v13, v4}, [I

    move-result-object v17

    new-array v2, v2, [F

    fill-array-data v2, :array_1bc

    sget-object v19, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v12, v15

    move v13, v8

    move-object v4, v15

    move v15, v8

    move-object/from16 v18, v2

    invoke-direct/range {v12 .. v19}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 484
    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 487
    iget-object v0, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->fill:Landroid/graphics/Paint;

    mul-float/2addr v1, v7

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 488
    iget-object v0, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->fill:Landroid/graphics/Paint;

    invoke-virtual {v10, v8, v6, v3, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 490
    :cond_112
    iget-object v0, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->fill:Landroid/graphics/Paint;

    const/4 v12, 0x0

    invoke-virtual {v0, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 491
    iget-object v0, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->fill:Landroid/graphics/Paint;

    const/16 v1, 0xff

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 492
    sget-object v0, Ldev/flexy/controlcenter/LaunchPowerOff;->RIM_REST:[F

    array-length v0, v0

    new-array v13, v0, [F

    .line 493
    const/4 v1, 0x0

    :goto_125
    if-ge v1, v0, :cond_13b

    .line 494
    sget-object v2, Ldev/flexy/controlcenter/LaunchPowerOff;->RIM_REST:[F

    aget v2, v2, v1

    sget-object v4, Ldev/flexy/controlcenter/LaunchPowerOff;->RIM_DRAG:[F

    aget v4, v4, v1

    sget-object v5, Ldev/flexy/controlcenter/LaunchPowerOff;->RIM_REST:[F

    aget v5, v5, v1

    sub-float/2addr v4, v5

    mul-float/2addr v4, v7

    add-float/2addr v2, v4

    aput v2, v13, v1

    .line 493
    add-int/lit8 v1, v1, 0x1

    goto :goto_125

    .line 496
    :cond_13b
    iget v0, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->u:F

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v0, v1

    sub-float v4, v3, v0

    iget v0, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->u:F

    mul-float v5, v0, v20

    sget-object v7, Ldev/flexy/controlcenter/LaunchPowerOff;->RIM_AT:[F

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v8

    move v3, v6

    move v14, v6

    move-object v6, v7

    move-object v7, v13

    move v13, v8

    move/from16 v8, p3

    invoke-direct/range {v0 .. v8}, Ldev/flexy/controlcenter/LaunchPowerOff;->rim(Landroid/graphics/Canvas;FFFF[F[FF)V

    .line 498
    const/high16 v0, 0x3f400000    # 0.75f

    iget v1, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->u:F

    mul-float/2addr v1, v0

    add-float v15, v14, v1

    .line 499
    const v0, 0x41666666    # 14.4f

    iget v1, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->u:F

    mul-float/2addr v1, v0

    .line 500
    iget-object v0, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->line:Landroid/graphics/Paint;

    invoke-virtual {v0, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 501
    iget-object v0, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->line:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-static {v2, v11}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 502
    iget-object v0, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->line:Landroid/graphics/Paint;

    const v2, 0x404ccccd    # 3.2f

    iget v3, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->u:F

    mul-float/2addr v3, v2

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 503
    iget-object v0, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->tmp:Landroid/graphics/RectF;

    sub-float v8, v13, v1

    sub-float v2, v15, v1

    add-float v3, v13, v1

    add-float/2addr v1, v15

    invoke-virtual {v0, v8, v2, v3, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 504
    iget-object v1, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->tmp:Landroid/graphics/RectF;

    const/4 v4, 0x0

    iget-object v5, v9, Ldev/flexy/controlcenter/LaunchPowerOff;->line:Landroid/graphics/Paint;

    const/high16 v2, -0x3dc00000    # -48.0f

    const/high16 v3, 0x438a0000    # 276.0f

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 505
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

    move v1, v13

    move v3, v13

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 506
    return-void

    :array_1b2
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data

    :array_1bc
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private drawLabel(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FFFF)V
    .registers 24

    .line 433
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p3

    move/from16 v3, p4

    invoke-virtual/range {p2 .. p2}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v4

    .line 434
    invoke-static {}, Ldev/flexy/controlcenter/LaunchPowerOff;->text()Ljava/lang/String;

    move-result-object v5

    .line 435
    iget-object v6, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->track:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->centerY()F

    move-result v6

    const/high16 v7, 0x40f00000    # 7.5f

    iget v8, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->u:F

    mul-float/2addr v8, v7

    add-float/2addr v6, v8

    .line 436
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v7

    .line 437
    const/high16 v8, 0x3f800000    # 1.0f

    cmpl-float v9, v3, v8

    if-eqz v9, :cond_2d

    .line 438
    move/from16 v9, p5

    move/from16 v10, p6

    invoke-virtual {v1, v3, v3, v9, v10}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 440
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

    .line 441
    iget-object v3, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->label:Landroid/text/TextPaint;

    const/4 v9, 0x0

    invoke-virtual {v3, v9}, Landroid/text/TextPaint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 442
    iget v3, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->textX:F

    iget-object v10, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->label:Landroid/text/TextPaint;

    invoke-virtual {v1, v5, v3, v6, v10}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 443
    iget-object v3, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->shine:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    iget v3, v3, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->v:F

    mul-float/2addr v3, v2

    .line 444
    const v2, 0x3b449ba6    # 0.003f

    cmpl-float v2, v3, v2

    if-lez v2, :cond_b2

    .line 445
    const/high16 v2, 0x43200000    # 160.0f

    iget v10, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->u:F

    mul-float/2addr v10, v2

    .line 446
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v13

    const-wide/16 v15, 0x9c4

    rem-long/2addr v13, v15

    long-to-float v2, v13

    const v11, 0x451c4000    # 2500.0f

    div-float/2addr v2, v11

    .line 447
    iget v11, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->textX:F

    sub-float/2addr v11, v10

    iget v13, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->textW:F

    add-float/2addr v13, v10

    mul-float/2addr v13, v2

    add-float/2addr v11, v13

    .line 448
    iget-object v2, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->bandMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v2, v10, v8}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 449
    iget-object v2, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->bandMatrix:Landroid/graphics/Matrix;

    const/4 v8, 0x0

    invoke-virtual {v2, v11, v8}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 450
    iget-object v2, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->band:Landroid/graphics/LinearGradient;

    iget-object v8, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->bandMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v2, v8}, Landroid/graphics/LinearGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 451
    iget-object v2, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->label:Landroid/text/TextPaint;

    iget v8, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->textSize:F

    mul-float/2addr v8, v4

    iget v4, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->textSize:F

    const/4 v10, -0x1

    invoke-static {v2, v8, v4, v12, v10}, Ldev/flexy/controlcenter/Style;->text(Landroid/text/TextPaint;FFII)Landroid/text/TextPaint;

    .line 452
    iget-object v2, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->label:Landroid/text/TextPaint;

    iget-object v4, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->band:Landroid/graphics/LinearGradient;

    invoke-virtual {v2, v4}, Landroid/text/TextPaint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 453
    iget-object v2, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->label:Landroid/text/TextPaint;

    const/high16 v4, 0x437f0000    # 255.0f

    invoke-static {v3}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v3

    mul-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setAlpha(I)V

    .line 454
    iget v2, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->textX:F

    iget-object v3, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->label:Landroid/text/TextPaint;

    invoke-virtual {v1, v5, v2, v6, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 455
    iget-object v0, v0, Ldev/flexy/controlcenter/LaunchPowerOff;->label:Landroid/text/TextPaint;

    invoke-virtual {v0, v9}, Landroid/text/TextPaint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 457
    :cond_b2
    invoke-virtual {v1, v7}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 458
    return-void
.end method

.method private endTouch(Ldev/flexy/controlcenter/CCView;)V
    .registers 6

    .line 624
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->dragKnob:Z

    .line 625
    iput-boolean v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downCancel:Z

    .line 626
    iput-boolean v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downEmpty:Z

    .line 627
    iput-boolean v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downTrack:Z

    .line 628
    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/LaunchPowerOff;->postHold(Z)V

    .line 629
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->cancelPress:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    const v1, 0x3eb33333    # 0.35f

    const v2, 0x3f19999a    # 0.6f

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v1, v2}, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->to(FFF)V

    .line 630
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    .line 631
    return-void
.end method

.method private giveUp()V
    .registers 6

    .line 676
    :try_start_0
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->handler()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->timeout:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
    :try_end_9
    .catchall {:try_start_0 .. :try_end_9} :catchall_a

    .line 678
    goto :goto_b

    .line 677
    :catchall_a
    move-exception v0

    .line 679
    :goto_b
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->owner:Ldev/flexy/controlcenter/CCView;

    .line 680
    if-eqz v0, :cond_36

    iget-boolean v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->closing:Z

    if-nez v1, :cond_36

    .line 681
    const/4 v1, 0x0

    iput-boolean v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->committed:Z

    .line 682
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->knob:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    const v2, 0x3ee66666    # 0.45f

    const/high16 v3, 0x3f400000    # 0.75f

    const/4 v4, 0x0

    invoke-virtual {v1, v4, v2, v3}, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->to(FFF)V

    .line 683
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->press:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    const v2, 0x3f4ccccd    # 0.8f

    const v3, 0x3e99999a    # 0.3f

    invoke-virtual {v1, v4, v3, v2}, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->to(FFF)V

    .line 684
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->shine:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2, v3, v2}, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->to(FFF)V

    .line 685
    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/LaunchPowerOff;->close(Ldev/flexy/controlcenter/CCView;)V

    .line 687
    :cond_36
    return-void
.end method

.method private static grow(F)F
    .registers 11

    .line 386
    const/4 v0, 0x0

    cmpg-float v1, p0, v0

    if-gtz v1, :cond_6

    .line 387
    return v0

    .line 390
    :cond_6
    nop

    .line 391
    nop

    .line 392
    const-wide v0, 0x3fe051eb851eb852L    # 0.51

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    const-wide v2, 0x403921fb54442d18L    # 25.132741228718345

    mul-double/2addr v0, v2

    .line 393
    float-to-double v2, p0

    const-wide v4, -0x3fce68367836ad3cL    # -17.59291886010284

    mul-double/2addr v4, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->exp(D)D

    move-result-wide v4

    .line 394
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

    .line 210
    :try_start_0
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->powerPress()Ldev/flexy/controlcenter/Glass$Press;

    move-result-object v0

    .line 211
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->powerRect()Landroid/graphics/RectF;

    move-result-object v1

    .line 212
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

    .line 213
    :goto_23
    const-wide/16 v3, 0x0

    if-nez v2, :cond_2a

    .line 214
    sput-wide v3, Ldev/flexy/controlcenter/LaunchPowerOff;->holdAt:J

    .line 215
    return-void

    .line 217
    :cond_2a
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    .line 218
    sget-wide v7, Ldev/flexy/controlcenter/LaunchPowerOff;->holdAt:J

    cmp-long v2, v7, v3

    if-nez v2, :cond_36

    .line 219
    sput-wide v5, Ldev/flexy/controlcenter/LaunchPowerOff;->holdAt:J

    .line 221
    :cond_36
    sget-wide v2, Ldev/flexy/controlcenter/LaunchPowerOff;->holdAt:J

    sub-long/2addr v5, v2

    long-to-float v2, v5

    const v3, 0x44898000    # 1100.0f

    div-float/2addr v2, v3

    invoke-static {v2}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v2

    .line 222
    sget-object v3, Ldev/flexy/controlcenter/LaunchPowerOff;->TMP:Landroid/graphics/RectF;

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {v0, v1, v3, v4, v5}, Ldev/flexy/controlcenter/Glass$Press;->apply(Landroid/graphics/RectF;Landroid/graphics/RectF;F[F)V

    .line 223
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

    .line 224
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->postInvalidateOnAnimation()V
    :try_end_74
    .catchall {:try_start_0 .. :try_end_74} :catchall_75

    .line 227
    goto :goto_7b

    .line 225
    :catchall_75
    move-exception p0

    .line 226
    const-string p1, "power hold glow"

    invoke-static {p1, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 228
    :goto_7b
    return-void
.end method

.method private static inflated(Landroid/graphics/RectF;FFF)Z
    .registers 5

    .line 537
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

.method private knobX(F)F
    .registers 6

    .line 280
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->track:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    const/high16 v1, 0x42380000    # 46.0f

    iget v2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->u:F

    mul-float/2addr v2, v1

    add-float/2addr v0, v2

    .line 281
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->track:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    const/high16 v2, 0x41c00000    # 24.0f

    iget v3, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->u:F

    mul-float/2addr v3, v2

    sub-float/2addr v1, v3

    .line 282
    sub-float/2addr v1, v0

    mul-float/2addr v1, p1

    add-float/2addr v0, v1

    return v0
.end method

.method private onHold()V
    .registers 3

    .line 645
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->owner:Ldev/flexy/controlcenter/CCView;

    .line 646
    iget-boolean v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downTrack:Z

    if-eqz v1, :cond_1c

    if-eqz v0, :cond_1c

    iget-boolean v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->committed:Z

    if-nez v1, :cond_1c

    iget-boolean v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->closing:Z

    if-nez v1, :cond_1c

    .line 647
    const/4 v1, 0x0

    iput-boolean v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downTrack:Z

    .line 648
    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/CCView;->haptic(I)V

    .line 649
    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/LaunchPowerOff;->close(Ldev/flexy/controlcenter/CCView;)V

    .line 650
    invoke-static {}, Ldev/flexy/controlcenter/LaunchActions;->onePowerMenu()V

    .line 652
    :cond_1c
    return-void
.end method

.method private onKnob(FF)Z
    .registers 5

    .line 530
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->knob:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    iget v0, v0, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->v:F

    invoke-static {v0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v0

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/LaunchPowerOff;->knobX(F)F

    move-result v0

    sub-float/2addr p1, v0

    .line 531
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->track:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v0

    sub-float/2addr p2, v0

    .line 532
    const/high16 v0, 0x424f0000    # 51.75f

    iget v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->u:F

    mul-float/2addr v1, v0

    .line 533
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

    .line 339
    nop

    .line 340
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->knob:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    iget v0, v0, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->v:F

    invoke-static {v0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v0

    .line 342
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->button:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_18

    iget-boolean v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->closing:Z

    if-nez v1, :cond_18

    .line 343
    invoke-direct {p0, p1, p2, p3}, Ldev/flexy/controlcenter/LaunchPowerOff;->drawButton(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V

    .line 345
    :cond_18
    iget v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->shown:F

    const v2, 0x3a83126f    # 0.001f

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_22

    .line 346
    return-void

    .line 348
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

    .line 349
    iget v3, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->shown:F

    mul-float/2addr v3, p3

    .line 350
    const p3, 0x3da3d70a    # 0.08f

    iget v4, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->shown:F

    mul-float/2addr v4, p3

    const p3, 0x3f6b851f    # 0.92f

    add-float/2addr v4, p3

    .line 352
    invoke-direct {p0, p1, p2, v3, v4}, Ldev/flexy/controlcenter/LaunchPowerOff;->drawCancel(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FF)V

    .line 353
    iget-boolean p3, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->committed:Z

    if-eqz p3, :cond_5a

    const/high16 p3, 0x3f800000    # 1.0f

    goto :goto_5b

    :cond_5a
    move p3, v0

    .line 354
    :goto_5b
    cmpl-float v2, p3, v2

    if-lez v2, :cond_78

    .line 355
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

    .line 357
    :cond_78
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result p3

    .line 358
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->track:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    iget-object v2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->track:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    invoke-virtual {p1, v4, v4, v1, v2}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 359
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->fill:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 360
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->fill:Landroid/graphics/Paint;

    const v2, 0x11ffffff

    invoke-static {v2, v3}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 361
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

    .line 362
    const/4 v9, 0x0

    const/4 v10, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    move-object v4, p0

    move-object v5, p1

    move-object v6, p2

    move v7, v3

    invoke-direct/range {v4 .. v10}, Ldev/flexy/controlcenter/LaunchPowerOff;->drawLabel(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FFFF)V

    .line 363
    invoke-direct {p0, p1, p2, v3, v0}, Ldev/flexy/controlcenter/LaunchPowerOff;->drawKnob(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FF)V

    .line 364
    invoke-virtual {p1, p3}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 365
    return-void
.end method

.method private postHold(Z)V
    .registers 5

    .line 635
    :try_start_0
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->handler()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->hold:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 636
    if-eqz p1, :cond_16

    .line 637
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->handler()Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->hold:Ljava/lang/Runnable;

    const-wide/16 v1, 0x1f4

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_16
    .catchall {:try_start_0 .. :try_end_16} :catchall_17

    .line 641
    :cond_16
    goto :goto_1d

    .line 639
    :catchall_17
    move-exception p1

    .line 640
    const-string v0, "launchers: power hold timer"

    invoke-static {v0, p1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 642
    :goto_1d
    return-void
.end method

.method private rim(Landroid/graphics/Canvas;FFFF[F[FF)V
    .registers 13

    .line 421
    array-length v0, p7

    new-array v0, v0, [I

    .line 422
    const/4 v1, 0x0

    :goto_4
    array-length v2, p7

    if-ge v1, v2, :cond_18

    .line 423
    aget v2, p7, v1

    invoke-static {v2}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v2

    mul-float/2addr v2, p8

    const/4 v3, -0x1

    invoke-static {v3, v2}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v2

    aput v2, v0, v1

    .line 422
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 425
    :cond_18
    iget-object p7, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->line:Landroid/graphics/Paint;

    new-instance p8, Landroid/graphics/SweepGradient;

    invoke-direct {p8, p2, p3, v0, p6}, Landroid/graphics/SweepGradient;-><init>(FF[I[F)V

    invoke-virtual {p7, p8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 426
    iget-object p6, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->line:Landroid/graphics/Paint;

    invoke-virtual {p6, p5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 427
    iget-object p5, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->line:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, p5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 428
    iget-object p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->line:Landroid/graphics/Paint;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 429
    return-void
.end method

.method static skipChrome(Ljava/lang/String;)Z
    .registers 3

    .line 203
    sget-object v0, Ldev/flexy/controlcenter/LaunchPowerOff;->live:Ldev/flexy/controlcenter/LaunchPowerOff;

    .line 204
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

    .line 288
    invoke-static {p0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result p0

    .line 289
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

    .line 276
    const-string v0, "\u0412\u044b\u043a\u043b\u044e\u0447\u0438\u0442\u0435"

    const-string v1, "slide to power off"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method closesOnOutsideTap()Z
    .registers 2

    .line 521
    const/4 v0, 0x0

    return v0
.end method

.method contains(FF)Z
    .registers 3

    .line 516
    const/4 p1, 0x1

    return p1
.end method

.method draw(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    .registers 4

    .line 330
    iput-object p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->owner:Ldev/flexy/controlcenter/CCView;

    .line 332
    :try_start_2
    invoke-direct {p0, p1, p2, p3}, Ldev/flexy/controlcenter/LaunchPowerOff;->paint(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    :try_end_5
    .catchall {:try_start_2 .. :try_end_5} :catchall_6

    .line 335
    goto :goto_c

    .line 333
    :catchall_6
    move-exception p1

    .line 334
    const-string p2, "power off draw"

    invoke-static {p2, p1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 336
    :goto_c
    return-void
.end method

.method drawContent(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    .registers 4

    .line 510
    return-void
.end method

.method keepsOnRotation()Z
    .registers 2

    .line 691
    const/4 v0, 0x1

    return v0
.end method

.method layout(Ldev/flexy/controlcenter/CCView;)V
    .registers 13

    .line 236
    iput-object p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->owner:Ldev/flexy/controlcenter/CCView;

    .line 237
    sput-object p0, Ldev/flexy/controlcenter/LaunchPowerOff;->live:Ldev/flexy/controlcenter/LaunchPowerOff;

    .line 238
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v0

    .line 239
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->screenWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v0

    .line 240
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->screenHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v0

    .line 241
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

    .line 242
    iget v3, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->sc:F

    mul-float/2addr v3, v0

    iput v3, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->u:F

    .line 243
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

    .line 244
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->tablet()Z

    move-result v3

    if-eqz v3, :cond_5a

    .line 245
    iget-object v3, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->to:Landroid/graphics/RectF;

    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->getWidth()I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->getHeight()I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {v3, v6, v6, v7, v8}, Landroid/graphics/RectF;->set(FFFF)V

    .line 247
    :cond_5a
    iput v6, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->toRadius:F

    .line 248
    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v1, v3

    invoke-virtual {p1, v1}, Ldev/flexy/controlcenter/CCView;->sx(F)F

    move-result v1

    .line 249
    const/high16 v6, 0x428c0000    # 70.0f

    invoke-virtual {p1, v6}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v6

    .line 250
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

    .line 251
    const v4, 0x43188000    # 152.5f

    iget v6, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->sc:F

    mul-float/2addr v6, v4

    sub-float/2addr v2, v6

    invoke-virtual {p1, v2}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v2

    .line 252
    const/high16 v4, 0x42a00000    # 80.0f

    iget v6, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->u:F

    mul-float/2addr v6, v4

    div-float/2addr v6, v3

    .line 253
    iget-object v4, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->cancel:Landroid/graphics/RectF;

    sub-float v7, v1, v6

    sub-float v8, v2, v6

    add-float/2addr v1, v6

    add-float/2addr v2, v6

    invoke-virtual {v4, v7, v8, v1, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 254
    invoke-static {}, Ldev/flexy/controlcenter/LaunchPowerOff;->text()Ljava/lang/String;

    move-result-object v1

    .line 255
    const v2, 0x4383e000    # 263.75f

    iget v4, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->u:F

    mul-float/2addr v4, v2

    .line 256
    const/high16 v2, 0x41c00000    # 24.0f

    iget v6, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->sc:F

    mul-float/2addr v6, v2

    iput v6, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->textSize:F

    .line 257
    iget-object v2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->label:Landroid/text/TextPaint;

    iget v6, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->textSize:F

    mul-float/2addr v6, v0

    iget v7, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->textSize:F

    const/16 v8, 0x190

    const/4 v9, -0x1

    invoke-static {v2, v6, v7, v8, v9}, Ldev/flexy/controlcenter/Style;->text(Landroid/text/TextPaint;FFII)Landroid/text/TextPaint;

    .line 258
    iget-object v2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->label:Landroid/text/TextPaint;

    invoke-virtual {v2, v1}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v2

    iput v2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->textW:F

    .line 259
    :goto_c1
    iget v2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->textW:F

    cmpl-float v2, v2, v4

    if-lez v2, :cond_e7

    iget v2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->textSize:F

    const/high16 v6, 0x41500000    # 13.0f

    cmpl-float v2, v2, v6

    if-lez v2, :cond_e7

    .line 260
    iget v2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->textSize:F

    sub-float/2addr v2, v5

    iput v2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->textSize:F

    .line 261
    iget-object v2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->label:Landroid/text/TextPaint;

    iget v6, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->textSize:F

    mul-float/2addr v6, v0

    iget v7, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->textSize:F

    invoke-static {v2, v6, v7, v8, v9}, Ldev/flexy/controlcenter/Style;->text(Landroid/text/TextPaint;FFII)Landroid/text/TextPaint;

    .line 262
    iget-object v2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->label:Landroid/text/TextPaint;

    invoke-virtual {v2, v1}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v2

    iput v2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->textW:F

    goto :goto_c1

    .line 264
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

    .line 265
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->powerRect()Landroid/graphics/RectF;

    move-result-object p1

    .line 266
    if-eqz p1, :cond_10a

    invoke-virtual {p1}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_10a

    .line 267
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->button:Landroid/graphics/RectF;

    invoke-virtual {v0, p1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    goto :goto_10f

    .line 269
    :cond_10a
    iget-object p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->button:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/RectF;->setEmpty()V

    .line 271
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

    .line 272
    iget-object p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->from:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result p1

    div-float/2addr p1, v3

    iput p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->fromRadius:F

    .line 273
    return-void
.end method

.method onBack(Ldev/flexy/controlcenter/CCView;)Z
    .registers 2

    .line 526
    iget-boolean p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->committed:Z

    return p1
.end method

.method onClosed(Ldev/flexy/controlcenter/CCView;)V
    .registers 3

    .line 714
    :try_start_0
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->handler()Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->timeout:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 715
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->handler()Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->hold:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
    :try_end_12
    .catchall {:try_start_0 .. :try_end_12} :catchall_13

    .line 717
    goto :goto_14

    .line 716
    :catchall_13
    move-exception p1

    .line 718
    :goto_14
    sget-object p1, Ldev/flexy/controlcenter/LaunchPowerOff;->live:Ldev/flexy/controlcenter/LaunchPowerOff;

    const/4 v0, 0x0

    if-ne p1, p0, :cond_1b

    .line 719
    sput-object v0, Ldev/flexy/controlcenter/LaunchPowerOff;->live:Ldev/flexy/controlcenter/LaunchPowerOff;

    .line 721
    :cond_1b
    iput-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->owner:Ldev/flexy/controlcenter/CCView;

    .line 722
    return-void
.end method

.method onOrientationChanged(Ldev/flexy/controlcenter/CCView;)V
    .registers 7

    .line 696
    iget-boolean v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->dragKnob:Z

    .line 697
    const/4 v1, 0x0

    iput-boolean v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->dragKnob:Z

    .line 698
    iput-boolean v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downCancel:Z

    .line 699
    iput-boolean v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downEmpty:Z

    .line 700
    iput-boolean v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downTrack:Z

    .line 701
    iput-boolean v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->moved:Z

    .line 702
    invoke-direct {p0, v1}, Ldev/flexy/controlcenter/LaunchPowerOff;->postHold(Z)V

    .line 703
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->cancelPress:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    const v2, 0x3eb33333    # 0.35f

    const v3, 0x3f19999a    # 0.6f

    const/4 v4, 0x0

    invoke-virtual {v1, v4, v2, v3}, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->to(FFF)V

    .line 704
    if-eqz v0, :cond_37

    iget-boolean v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->committed:Z

    if-nez v0, :cond_37

    .line 705
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->knob:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    const v1, 0x3ee66666    # 0.45f

    const/high16 v2, 0x3f400000    # 0.75f

    invoke-virtual {v0, v4, v1, v2}, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->to(FFF)V

    .line 706
    iget-object v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->press:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    const v1, 0x3e99999a    # 0.3f

    const v2, 0x3f4ccccd    # 0.8f

    invoke-virtual {v0, v4, v1, v2}, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->to(FFF)V

    .line 708
    :cond_37
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    .line 709
    return-void
.end method

.method onTouch(Ldev/flexy/controlcenter/CCView;Landroid/view/MotionEvent;FF)V
    .registers 16

    .line 542
    iput-object p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->owner:Ldev/flexy/controlcenter/CCView;

    .line 543
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p2

    .line 544
    const/4 v0, 0x6

    if-ne p2, v0, :cond_1b

    .line 545
    iget v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downX:F

    iget v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->lastX:F

    sub-float v1, p3, v1

    add-float/2addr v0, v1

    iput v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downX:F

    .line 546
    iget v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downY:F

    iget v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->lastY:F

    sub-float v1, p4, v1

    add-float/2addr v0, v1

    iput v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downY:F

    .line 548
    :cond_1b
    iput p3, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->lastX:F

    .line 549
    iput p4, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->lastY:F

    .line 550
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

    .line 612
    :pswitch_36
    iget-boolean p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->dragKnob:Z

    if-eqz p2, :cond_48

    iget-boolean p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->committed:Z

    if-nez p2, :cond_48

    .line 613
    iget-object p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->knob:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    invoke-virtual {p2, v6, v3, v2}, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->to(FFF)V

    .line 614
    iget-object p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->press:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    invoke-virtual {p2, v6, v1, v5}, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->to(FFF)V

    .line 616
    :cond_48
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/LaunchPowerOff;->endTouch(Ldev/flexy/controlcenter/CCView;)V

    .line 617
    goto/16 :goto_165

    .line 579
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

    .line 580
    iput-boolean v7, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->moved:Z

    .line 582
    :cond_68
    iget-boolean p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downTrack:Z

    if-eqz p2, :cond_75

    iget-boolean p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->moved:Z

    if-eqz p2, :cond_75

    .line 583
    iput-boolean v8, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downTrack:Z

    .line 584
    invoke-direct {p0, v8}, Ldev/flexy/controlcenter/LaunchPowerOff;->postHold(Z)V

    .line 586
    :cond_75
    iget-boolean p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->dragKnob:Z

    if-eqz p2, :cond_9e

    iget-boolean p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->committed:Z

    if-nez p2, :cond_9e

    .line 587
    invoke-direct {p0, v4}, Ldev/flexy/controlcenter/LaunchPowerOff;->knobX(F)F

    move-result p2

    invoke-direct {p0, v6}, Ldev/flexy/controlcenter/LaunchPowerOff;->knobX(F)F

    move-result p4

    sub-float/2addr p2, p4

    invoke-static {v4, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    .line 588
    iget-object p4, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->knob:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    iget v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->knobStart:F

    iget v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downX:F

    sub-float/2addr p3, v1

    div-float/2addr p3, p2

    add-float/2addr v0, p3

    invoke-static {v0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result p2

    invoke-virtual {p4, p2}, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->snap(F)V

    .line 589
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    goto :goto_bf

    .line 590
    :cond_9e
    iget-boolean p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downCancel:Z

    if-eqz p2, :cond_bf

    iget-object p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->cancel:Landroid/graphics/RectF;

    iget v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->u:F

    mul-float/2addr v1, v0

    invoke-static {p2, v1, p3, p4}, Ldev/flexy/controlcenter/LaunchPowerOff;->inflated(Landroid/graphics/RectF;FFF)Z

    move-result p2

    if-nez p2, :cond_bf

    .line 591
    iput-boolean v8, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downCancel:Z

    .line 592
    iget-object p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->cancelPress:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    const p3, 0x3eb33333    # 0.35f

    const p4, 0x3f19999a    # 0.6f

    invoke-virtual {p2, v6, p3, p4}, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->to(FFF)V

    .line 593
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    goto/16 :goto_165

    .line 590
    :cond_bf
    :goto_bf
    goto/16 :goto_165

    .line 597
    :pswitch_c1
    iget-boolean p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->dragKnob:Z

    if-eqz p2, :cond_e3

    iget-boolean p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->committed:Z

    if-nez p2, :cond_e3

    .line 598
    iget-object p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->knob:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    iget p2, p2, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->v:F

    const p3, 0x3f666666    # 0.9f

    cmpl-float p2, p2, p3

    if-ltz p2, :cond_d8

    .line 599
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/LaunchPowerOff;->commit(Ldev/flexy/controlcenter/CCView;)V

    goto :goto_fa

    .line 601
    :cond_d8
    iget-object p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->knob:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    invoke-virtual {p2, v6, v3, v2}, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->to(FFF)V

    .line 602
    iget-object p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->press:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    invoke-virtual {p2, v6, v1, v5}, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->to(FFF)V

    goto :goto_fa

    .line 604
    :cond_e3
    iget-boolean p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downCancel:Z

    if-eqz p2, :cond_eb

    .line 605
    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/LaunchPowerOff;->close(Ldev/flexy/controlcenter/CCView;)V

    goto :goto_fa

    .line 606
    :cond_eb
    iget-boolean p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downEmpty:Z

    if-eqz p2, :cond_fa

    iget-boolean p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->moved:Z

    if-nez p2, :cond_fa

    iget-boolean p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->committed:Z

    if-nez p2, :cond_fa

    .line 607
    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/LaunchPowerOff;->close(Ldev/flexy/controlcenter/CCView;)V

    .line 609
    :cond_fa
    :goto_fa
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/LaunchPowerOff;->endTouch(Ldev/flexy/controlcenter/CCView;)V

    .line 610
    goto :goto_165

    .line 552
    :pswitch_fe
    iput-boolean v8, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->dragKnob:Z

    .line 553
    iput-boolean v8, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downCancel:Z

    .line 554
    iput-boolean v8, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downEmpty:Z

    .line 555
    iput-boolean v8, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downTrack:Z

    .line 556
    iput-boolean v8, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->moved:Z

    .line 557
    iput p3, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downX:F

    .line 558
    iput p4, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downY:F

    .line 559
    iget-boolean p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->committed:Z

    if-nez p2, :cond_165

    iget-boolean p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->closing:Z

    if-eqz p2, :cond_115

    .line 560
    goto :goto_165

    .line 562
    :cond_115
    invoke-direct {p0, p3, p4}, Ldev/flexy/controlcenter/LaunchPowerOff;->onKnob(FF)Z

    move-result p2

    if-eqz p2, :cond_136

    .line 563
    iput-boolean v7, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->dragKnob:Z

    .line 564
    iget-object p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->knob:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    iget p2, p2, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->v:F

    invoke-static {p2}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result p2

    iput p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->knobStart:F

    .line 565
    iget-object p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->knob:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    iget p3, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->knobStart:F

    invoke-virtual {p2, p3}, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->snap(F)V

    .line 566
    iget-object p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->press:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    const/high16 p3, 0x3e800000    # 0.25f

    invoke-virtual {p2, v4, p3, v5}, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->to(FFF)V

    goto :goto_161

    .line 567
    :cond_136
    iget-object p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->cancel:Landroid/graphics/RectF;

    iget v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->u:F

    mul-float/2addr v1, v0

    invoke-static {p2, v1, p3, p4}, Ldev/flexy/controlcenter/LaunchPowerOff;->inflated(Landroid/graphics/RectF;FFF)Z

    move-result p2

    if-eqz p2, :cond_14c

    .line 568
    iput-boolean v7, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downCancel:Z

    .line 569
    iget-object p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->cancelPress:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    const p3, 0x3e4ccccd    # 0.2f

    invoke-virtual {p2, v4, p3, v5}, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->to(FFF)V

    goto :goto_161

    .line 570
    :cond_14c
    iget-object p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->track:Landroid/graphics/RectF;

    const/high16 v0, 0x40800000    # 4.0f

    iget v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->u:F

    mul-float/2addr v1, v0

    invoke-static {p2, v1, p3, p4}, Ldev/flexy/controlcenter/LaunchPowerOff;->inflated(Landroid/graphics/RectF;FFF)Z

    move-result p2

    if-nez p2, :cond_15c

    .line 571
    iput-boolean v7, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downEmpty:Z

    goto :goto_161

    .line 573
    :cond_15c
    iput-boolean v7, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->downTrack:Z

    .line 574
    invoke-direct {p0, v7}, Ldev/flexy/controlcenter/LaunchPowerOff;->postHold(Z)V

    .line 576
    :goto_161
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    .line 577
    nop

    .line 621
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

    .line 294
    iput-object p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->owner:Ldev/flexy/controlcenter/CCView;

    .line 295
    const v0, 0x3d4ccccd    # 0.05f

    invoke-static {p2, v0}, Ljava/lang/Math;->min(FF)F

    move-result p2

    const/4 v0, 0x0

    invoke-static {v0, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    .line 296
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->knob:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    invoke-virtual {v1, p2}, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->step(F)Z

    .line 297
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->press:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    invoke-virtual {v1, p2}, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->step(F)Z

    .line 298
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->cancelPress:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    invoke-virtual {v1, p2}, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->step(F)Z

    .line 299
    iget-object v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->shine:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    invoke-virtual {v1, p2}, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->step(F)Z

    .line 300
    iget-boolean v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->recorded:Z

    const/4 v2, 0x1

    if-nez v1, :cond_2c

    .line 302
    iput-boolean v2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->recorded:Z

    .line 303
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->refresh()V

    .line 305
    :cond_2c
    iget-boolean v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->closing:Z

    const v3, 0x3e99999a    # 0.3f

    if-nez v1, :cond_46

    .line 306
    iget p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->openT:F

    add-float/2addr p1, p2

    iput p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->openT:F

    .line 307
    iget p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->openT:F

    const p2, 0x3df5c28f    # 0.12f

    sub-float/2addr p1, p2

    div-float/2addr p1, v3

    invoke-static {p1}, Ldev/flexy/controlcenter/LaunchPowerOff;->smooth(F)F

    move-result p1

    iput p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->shown:F

    goto :goto_73

    .line 309
    :cond_46
    iget v1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->closeT:F

    cmpg-float v1, v1, v0

    const/high16 v4, 0x3f800000    # 1.0f

    if-gez v1, :cond_5e

    .line 310
    iput v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->closeT:F

    .line 311
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->refresh()V

    .line 312
    iget-object p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->knob:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    invoke-virtual {p1, v0, v3, v4}, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->to(FFF)V

    .line 313
    iget-object p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->press:Ldev/flexy/controlcenter/LaunchPowerOff$Sp;

    invoke-virtual {p1, v0, v3, v4}, Ldev/flexy/controlcenter/LaunchPowerOff$Sp;->to(FFF)V

    goto :goto_63

    .line 315
    :cond_5e
    iget p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->closeT:F

    add-float/2addr p1, p2

    iput p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->closeT:F

    .line 317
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

    .line 319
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

    .line 320
    iget-object p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->morph:Ldev/flexy/controlcenter/Glass$Spring;

    iput v0, p1, Ldev/flexy/controlcenter/Glass$Spring;->velocity:F

    .line 321
    iget-object p1, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->rect:Landroid/graphics/RectF;

    iget-object p2, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->to:Landroid/graphics/RectF;

    invoke-virtual {p1, p2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 322
    iput v0, p0, Ldev/flexy/controlcenter/LaunchPowerOff;->radius:F

    .line 323
    return v2
.end method
