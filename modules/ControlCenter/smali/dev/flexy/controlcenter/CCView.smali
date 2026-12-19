.class final Ldev/flexy/controlcenter/CCView;
.super Landroid/view/View;
.source "CCView.java"

# interfaces
.implements Ldev/flexy/controlcenter/Controls$Listener;
.implements Ldev/flexy/controlcenter/Backdrop$EdgeListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/flexy/controlcenter/CCView$JoinGroup;,
        Ldev/flexy/controlcenter/CCView$Cut;,
        Ldev/flexy/controlcenter/CCView$Fit;,
        Ldev/flexy/controlcenter/CCView$Wrap;
    }
.end annotation


# static fields
.field private static final BAND_SPREAD:F = 0.35f

.field static final BARS:[Ljava/lang/String;

.field static final BLUR_END:F = 0.3f

.field static final CATCH_TAU:F = 0.025f

.field static final CHROME_D:F = 28.3f

.field static final CHROME_FADE_FROM:F = 0.3f

.field static final CHROME_FADE_TAU:F = 0.012f

.field private static final CHROME_NODE:I = 0x8

.field static final CHROME_Y:F = 36.49f

.field static final COL_ACT_DAMPING:F = 0.6f

.field static final COL_ACT_RESPONSE:F = 0.68f

.field static final COL_DIM:F = 0.275f

.field static final COL_DIM_IN:F = 0.43f

.field static final COL_DIM_OUT:F = 0.4f

.field static final COL_DRIFT:F = 0.07f

.field static final COL_DRIFT_MAX:F = 4.0f

.field static final COL_FIRST_DAMPING:F = 0.87f

.field static final COL_FIRST_RESPONSE:F = 0.32f

.field static final COL_FOLLOW:F = 0.0f

.field static final COL_FOLLOW_MAX:F = 4.0f

.field static final COL_GROW_DAMPING:F = 0.52f

.field static final COL_GROW_RESPONSE:F = 0.27f

.field static final COL_HIDE_RESPONSE:F = 0.17f

.field static final COL_IN_DAMPING:F = 0.53f

.field static final COL_IN_RESPONSE:F = 0.45f

.field static final COL_IN_SCALE:F = 0.72f

.field static final COL_LEAVE:F = 0.04f

.field static final COL_LIT_RESPONSE:F = 0.07f

.field static final COL_MAG:F = 1.35f

.field static final COL_MAG_DAMPING:F = 0.7f

.field static final COL_MAG_DX:F = 31.5f

.field static final COL_MAG_K:F = 1.86f

.field static final COL_NB_K:F = 0.36f

.field static final COL_NB_MAG:F = 0.68f

.field static final COL_OV_DELAY_MS:J = 0x87L

.field static final COL_OV_SCALE:F = 0.81f

.field static final COL_PAGE_RELEASE:F = 0.54f

.field static final COL_PAGE_RELEASE_DAMPING:F = 0.82f

.field static final COL_RECENTER_MS:J = 0xdcL

.field static final COL_RELEASE_RESPONSE:F = 0.31f

.field static final COL_RUBBER_C:F = 0.55f

.field static final COL_RUBBER_LIMIT:F = 60.0f

.field static final COL_RUBBER_RESPONSE:F = 0.19f

.field static final COL_SETTLE_RESPONSE:F = 0.32f

.field static final COL_SHIFT_ALL:F = 0.0f

.field static final COL_SHOW_RESPONSE:F = 0.18f

.field static final COL_SLIDE:F = 8.0f

.field static final COL_SLIDE_DAMPING:F = 0.7f

.field static final COL_SLIDE_RESPONSE:F = 0.48f

.field static final COL_SWAP_RESPONSE:F = 0.12f

.field static final COL_UNLIT_RESPONSE:F = 0.29f

.field static final COL_ZOOM_RESPONSE:F = 0.12f

.field static final DIM_END:F = 0.65f

.field private static final EDGE_CAP:I = 0x30

.field private static final EDGE_SETTLE_MS:J = 0x96L

.field static final EDIT_CHROME_DELAY_MS:J = 0x3cL

.field static final EDIT_CHROME_IN:F = 0.1f

.field static final EDIT_CHROME_OUT:F = 0.05f

.field static final EDIT_IN_DAMPING:F = 0.94f

.field static final EDIT_IN_RESPONSE:F = 0.3f

.field static final EDIT_OUT_DAMPING:F = 1.0f

.field static final EDIT_OUT_RESPONSE:F = 0.24f

.field static final EDIT_PULSE_MS:J = 0x56eL

.field static final EDIT_PULSE_PEAK_MS:J = 0x1f4L

.field static final EDIT_ROW1:F = 83.57f

.field private static final EP_CLOSE:I = 0x2

.field private static final EP_NONE:I = 0x0

.field private static final EP_OPEN:I = 0x1

.field static final FADE_END:F = 0.8f

.field static final FADE_GAIN:F = 1.02f

.field static final FADE_LEAD:F = 0.018f

.field static final FADE_START:F = -0.2f

.field static final FADE_TAU:F = 0.073f

.field static final FOLLOW_TAU:F = 0.075f

.field static final GAP:F = 14.99f

.field static final GROUP_MAX:I = 0x5

.field private static final G_HIDDEN:I = 0x2

.field private static final G_MOTION:I = 0x1

.field private static final G_REST:I = 0x0

.field static final JOIN_BAND:F = 0.2f

.field private static final JOIN_CAP:I = 0x40

.field static final JOIN_FULL:F = 0.3f

.field static final JOIN_K:F = 1.5f

.field static final JOIN_MIN_ALPHA:F = 0.5f

.field static final JOIN_START:F = 0.85f

.field private static final LIQUID_FADE_MS:J = 0xb4L

.field private static final LOG_FRAMES:I = 0x5

.field static final LONG_PRESS_MS:I = 0x15e

.field static final LOOK_CHROME:Ldev/flexy/controlcenter/Glass$Look;

.field static final LOOK_MENU:Ldev/flexy/controlcenter/Glass$Look;

.field static final LOOK_MODULE:Ldev/flexy/controlcenter/Glass$Look;

.field static final LOOK_SEARCH:Ldev/flexy/controlcenter/Glass$Look;

.field static final LOOK_SELECTED:Ldev/flexy/controlcenter/Glass$Look;

.field static final L_BOTTOM:F = 29.725006f

.field private static final L_GRID_H:F = 318.69f

.field private static final L_GRID_W_ZONES:F = 736.57f

.field static final L_MAX_LIFT:F = 12.0f

.field static final L_NAV_CLEAR:F = 8.0f

.field static final L_PAGES_DX:F = 20.1f

.field static final L_ROW1:F = 44.585003f

.field static final L_SIDE_ZONE:F = 42.1f

.field static final L_STATUS_IN_L:F = 5.8f

.field static final L_STATUS_IN_R:F = 4.6f

.field static final L_STATUS_Y:F = 31.5f

.field static final MAX_GROUPS:I = 0x4

.field private static final NO_CUTOUT:Landroid/graphics/Rect;

.field static final OPEN_DROP:F = -46.0f

.field static final OPEN_SCALE:F = 1.0f

.field static final OPEN_TIMED_NS:J = 0x1ad27480L

.field static final PAGES_FADE_DELAY:F = 0.055f

.field static final PAGES_FADE_GAIN:F = 1.03f

.field static final PAGES_FADE_TAU:F = 0.095f

.field static final PAGES_SPACING:F = 38.03f

.field static final PAGES_SPREAD_END:F = 0.04f

.field static final PAGES_SPREAD_FROM:F = 0.23f

.field static final PAGES_SPREAD_TAU:F = 0.18f

.field static final PAGES_X:F = 374.23f

.field static final PAGE_DOT:F = 11.73f

.field static final PAGE_MUSIC_H:F = 16.3f

.field static final PAGE_MUSIC_W:F = 13.3f

.field static final PAGE_RING:F = 11.65f

.field static final PAGE_RING_STROKE:F = 1.74f

.field static final PLATTER_R:F = 29.9f

.field static final PLUS_X:F = 51.16f

.field static final POWER_HOLD_MS:I = 0x44c

.field static final POWER_X:F = 341.84f

.field static final RECORD_GAP_MS:J = 0x64L

.field private static final REC_ANIM:I = 0x9

.field private static final REC_ASKED:I = 0xa

.field private static final REC_BEHIND:I = 0xc

.field private static final REC_MODE_HIDDEN:I = 0x0

.field private static final REC_MODE_MOTION:I = 0x1

.field private static final REC_MODE_REST:I = 0x2

.field private static final REC_MOVED:I = 0xb

.field private static final REC_N:I = 0xd

.field private static final REC_NAMES:[Ljava/lang/String;

.field private static final REC_NEW:I = 0x8

.field private static final RIM:Landroid/graphics/LinearGradient;

.field static final ROW1:F = 129.14f

.field private static final ROWS_HIDDEN:I = 0x0

.field private static final ROWS_IDLE:I = 0x1

.field private static final ROWS_IDLE_MS:J = 0x96L

.field private static final ROWS_MAX:I = 0x8

.field private static final ROWS_MOTION:I = 0x2

.field private static final ROW_DAMPED:F

.field static final ROW_DAMPING:F = 0.72f

.field static final ROW_DROP:F = 27.0f

.field static final ROW_FADE_END:F = 0.8f

.field static final ROW_FADE_START:F = -0.2f

.field private static final ROW_NODES:I = 0xb

.field static final ROW_RESPONSE:F = 0.56f

.field static final ROW_RESPONSE_SPREAD:F = 0.0f

.field static final ROW_SCALE:F = 1.0f

.field private static final ROW_SETTLE:F = 0.002f

.field private static final ROW_SETTLE_V:F = 0.02f

.field private static final ROW_SPRINGS:I = 0x9

.field static final ROW_STAGGER:F = 0.0f

.field static final SCRIM:I = 0x61000000

.field private static final STATUS_DAMPED:F

.field static final STATUS_DAMPING:F = 0.7f

.field static final STATUS_DX:F = 15.0f

.field static final STATUS_DX_HOLD:F = 0.033f

.field static final STATUS_DX_TAU_L:F = 0.05f

.field static final STATUS_DX_TAU_R:F = 0.13f

.field static final STATUS_LEFT:F = 42.87f

.field private static final STATUS_L_NODE:I = 0x9

.field static final STATUS_RESPONSE:F = 0.4f

.field static final STATUS_RIGHT:F = 351.14f

.field private static final STATUS_ROW:I = 0x8

.field private static final STATUS_R_NODE:I = 0xa

.field static final STATUS_Y:F = 101.67f

.field private static final STRETCH_DAMPED:F

.field static final STRETCH_DAMPING:F = 0.7f

.field static final STRETCH_KICK:F = 0.0015f

.field static final STRETCH_KICK_MAX:F = 1.0f

.field static final STRETCH_RESPONSE:F = 0.5f

.field private static final STRETCH_SETTLE:F = 3.0E-4f

.field private static final STRETCH_SETTLE_V:F = 0.003f

.field static final STRETCH_SQUEEZE_X:F = 1.0f

.field static final T_BAND_FEATHER:F = 44.0f

.field private static final T_CHROME:I = 0x5

.field private static final T_EAT:I = 0x7

.field private static final T_EDIT:I = 0x2

.field private static final T_EMPTY:I = 0x4

.field private static final T_MODULE:I = 0x3

.field private static final T_NONE:I = 0x0

.field private static final T_PAGES:I = 0x6

.field private static final T_PANEL:I = 0x1

.field private static final T_SWIPE:I = 0x8

.field static final U:F = 68.43f

.field static final WHY_CONTROLS:I = 0x0

.field static final WHY_FADE:I = 0x6

.field static final WHY_GLASS:I = 0x4

.field static final WHY_LANGUAGE:I = 0x7

.field static final WHY_LAYOUT:I = 0x2

.field static final WHY_LIQUID:I = 0x5

.field private static final WHY_N:I = 0x8

.field static final WHY_REFRESH:I = 0x1

.field static final WHY_TOUCH:I = 0x3

.field private static edgeRefract:Z

.field private static iosMotion:Z

.field private static motionNow:Z

.field private static saidClose:J

.field private static saidCold:J

.field private static saidWarm:J


# instance fields
.field private activeId:I

.field private armed:Z

.field private final art:Landroid/graphics/Paint;

.field private final artMatrix:Landroid/graphics/Matrix;

.field private artOf:Landroid/graphics/Bitmap;

.field private artShader:Landroid/graphics/BitmapShader;

.field private final backdrop:Ldev/flexy/controlcenter/BackdropPainter;

.field private bdMode:I

.field private catchUp:Z

.field private closing:Z

.field private final colAct:Ldev/flexy/controlcenter/Glass$Spring;

.field private final colDim:Ldev/flexy/controlcenter/Glass$Spring;

.field private colDownMs:J

.field private colDownX:F

.field private final colDx:Ldev/flexy/controlcenter/Glass$Spring;

.field private colDy:[Ldev/flexy/controlcenter/Glass$Spring;

.field private colEmpty:Z

.field private colFingerX:F

.field private colFingerY:F

.field private final colHeld:Ldev/flexy/controlcenter/Glass$Spring;

.field private colLastNs:J

.field private colLit:[Ldev/flexy/controlcenter/Glass$Spring;

.field private colMag:[Ldev/flexy/controlcenter/Glass$Spring;

.field private final colMix:Ldev/flexy/controlcenter/Glass$Spring;

.field private final colOv:Ldev/flexy/controlcenter/Glass$Spring;

.field private colSwitches:I

.field private colTouch:Z

.field private contentNode:Landroid/graphics/RenderNode;

.field private contentRecs:I

.field private curSx:F

.field private curSy:F

.field private curTx:F

.field private curTy:F

.field private cutNext:I

.field private final cutout:Landroid/graphics/Rect;

.field private final cuts:[Ldev/flexy/controlcenter/CCView$Cut;

.field private density:F

.field private final dimPaint:Landroid/graphics/Paint;

.field private dispatching:Z

.field private downX:F

.field private downY:F

.field private dragging:Z

.field private drawFailed:Z

.field private final edgeA:[I

.field private edgeArmed:Z

.field private final edgeB:[I

.field private edgeCapRot:I

.field private final edgeCapture:Ljava/lang/Runnable;

.field private final edgeIn:[Z

.field private final edgeK:[F

.field private final edgeRect:Landroid/graphics/RectF;

.field private edges:I

.field private final editChrome:Ldev/flexy/controlcenter/Glass$Spring;

.field private editEnterMs:J

.field private editExitMs:J

.field private editPulseT0:J

.field private final editT:Ldev/flexy/controlcenter/Glass$Spring;

.field private editing:Z

.field private epAged:Z

.field private final epAtNs:[J

.field private epCaptures:I

.field private epClosedMs:J

.field private final epDrawMs:[F

.field private epFirstNs:J

.field private epFrames:I

.field private epHeld:Z

.field private epKind:I

.field private epLiquid:Z

.field private epMaxGapNs:J

.field private epMode:I

.field private epOver12:I

.field private epOver25:I

.field private epPrevNs:J

.field private epReadyAgoMs:J

.field private epReadyMode:I

.field private epReadyWhy:I

.field private epRecMaxNs:J

.field private epRecords:I

.field private epRows:Z

.field private final epWhy:[I

.field private expansion:F

.field private final fade:Landroid/graphics/LinearGradient;

.field private final fadeMatrix:Landroid/graphics/Matrix;

.field private final fit:Ldev/flexy/controlcenter/ScreenFit;

.field fitLastCenterY:F

.field fitLastWidth:F

.field fitMaxWidth:F

.field private fitNext:I

.field private final fits:[Ldev/flexy/controlcenter/CCView$Fit;

.field private final flat:Landroid/graphics/Paint;

.field private frameDirtyWhy:I

.field private frameH:F

.field private frameHeld:Z

.field private frameMotion:Z

.field private frameNs:J

.field private frameRateBoosted:Z

.field private frameRateResolved:Z

.field private frameRecAtBefore:J

.field private frameRecModeBefore:I

.field private frameRecNs:J

.field private frameRecWhy:I

.field private frameRest:Z

.field private frameRows:Z

.field private frameW:F

.field private frameX:F

.field private frameY:F

.field private fwd:Z

.field private final fwdAt:[F

.field private fwdLastX:F

.field private fwdLastY:F

.field private fwdX:F

.field private fwdY:F

.field private glass:Ldev/flexy/controlcenter/Glass;

.field private glassFading:Z

.field private glassFailed:Z

.field private glassOwnFadeAt:J

.field private glassSnap:Ldev/flexy/controlcenter/Backdrop$Snapshot;

.field private glassTarget:I

.field private gridS:F

.field private final groups:[Ldev/flexy/controlcenter/CCView$JoinGroup;

.field private groupsUsed:I

.field private handover:Z

.field private hiddenQueued:Z

.field private final hiddenRecord:Ljava/lang/Runnable;

.field private hostSizeLogged:Z

.field private insetsFailed:Z

.field private joinBaseK:F

.field private joinBaseTx:F

.field private joinBaseTy:F

.field private joinMeasure:Z

.field private final joinTmp:Landroid/graphics/RectF;

.field private laidEdit:F

.field private laidFrameH:F

.field private laidFrameX:F

.field private laidFrameY:F

.field private laidH:I

.field private laidInsetL:I

.field private laidInsetR:I

.field private laidLift:F

.field private laidNav:I

.field private laidOrientation:I

.field private laidPt:F

.field private laidS:F

.field private laidW:I

.field private landscape:Z

.field private lastDrawAt:J

.field private lastDrawnContent:Z

.field private lastFrame:J

.field private lastX:F

.field private lastY:F

.field private layout:Ldev/flexy/controlcenter/Layout;

.field private layoutFailed:Z

.field private lift:F

.field private liquidAt:J

.field private liquidT:F

.field private final loc:[I

.field private loggedH:I

.field private final loggedInsets:Landroid/graphics/Rect;

.field private loggedNav:I

.field private loggedOrientation:I

.field private loggedW:I

.field private longDone:Z

.field private final longPress:Ljava/lang/Runnable;

.field private lpX:F

.field private lpY:F

.field private moduleAlpha:F

.field private moved:Z

.field private navBottom:I

.field private noDrag:Z

.field private nodeFailed:Z

.field private notifMode:Z

.field private openShowNs:J

.field private orientationSerial:I

.field private originX:F

.field private originY:F

.field private overPull:F

.field private page:I

.field private final pageDy:Ldev/flexy/controlcenter/Glass$Spring;

.field private pageStart:F

.field private final pageZ:Ldev/flexy/controlcenter/Glass$Spring;

.field private final pageZa:Ldev/flexy/controlcenter/Glass$Spring;

.field private final pages:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/util/List",
            "<",
            "Ldev/flexy/controlcenter/Module;",
            ">;>;"
        }
    .end annotation
.end field

.field paging:Z

.field private pageFresh:Z

.field private final panels:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ldev/flexy/controlcenter/Panel;",
            ">;"
        }
    .end annotation
.end field

.field private panelsMoved:Z

.field private final path:Landroid/graphics/Path;

.field private final path2:Landroid/graphics/Path;

.field private peakHz:F

.field private pfHidden:I

.field private pfHiddenMaxNs:J

.field private pfMotion:I

.field private pfMotionMaxNs:J

.field private pfRest:I

.field private final pfWhy:[I

.field private pivotX:F

.field private pivotY:F

.field private final plusPress:Ldev/flexy/controlcenter/Glass$Press;

.field private final plusR:Landroid/graphics/RectF;

.field private final powerPress:Ldev/flexy/controlcenter/Glass$Press;

.field private final powerR:Landroid/graphics/RectF;

.field private presentedF:F

.field private final prewarm:Ljava/lang/Runnable;

.field private prog:F

.field private progAt:J

.field private progV:F

.field private pt:F

.field private pullDir:I

.field private pullFinger:Z

.field private pullFromNs:J

.field private pullMs:J

.field private pullNew:Z

.field private pullUpdates:I

.field private pushSx:F

.field private pushSy:F

.field private pushTx:F

.field private pushTy:F

.field private recAnim:Z

.field private recAtMs:J

.field private recAtNs:J

.field private recEdit:F

.field private recExpanded:F

.field private recH:I

.field private recMode:I

.field private recScroll:F

.field private recSerial:I

.field private recSoon:I

.field private recTurn:I

.field private recW:I

.field private final recordLater:Ljava/lang/Runnable;

.field private recordLaterQueued:Z

.field private restSlotEnd:J

.field private final rim:Landroid/graphics/Paint;

.field private final rimMatrix:Landroid/graphics/Matrix;

.field private final ringPaint:Landroid/graphics/Paint;

.field private final rowA:[F

.field private rowCanvas:[Landroid/graphics/Canvas;

.field private final rowCanvases:[Landroid/graphics/Canvas;

.field private final rowNodes:[Landroid/graphics/RenderNode;

.field private rowRecAnim:Z

.field private rowRecAtMs:J

.field private rowRecAtNs:J

.field private rowRecContent:I

.field private rowRecEdit:F

.field private rowRecExpanded:F

.field private rowRecH:I

.field private rowRecMode:I

.field private rowRecScroll:F

.field private rowRecSerial:I

.field private rowRecSoon:I

.field private rowRecTurn:I

.field private rowRecW:I

.field private final rowSave:[I

.field private final rowUsed:[Z

.field private final rowV:[F

.field private final rowX:[F

.field private rowsAt:J

.field private rowsCatch:Z

.field private rowsFailed:Z

.field private final rowsIdle:Ljava/lang/Runnable;

.field private rowsIdleQueued:Z

.field private rowsSettled:Z

.field private rowsTracked:Z

.field private rowsUrgent:Z

.field private rowsUrgentWhy:I

.field private rowsValid:Z

.field private final safeInsets:Landroid/graphics/Rect;

.field private screenH:I

.field private screenW:I

.field private final scrim:Landroid/graphics/Paint;

.field private final scroll:Ldev/flexy/controlcenter/Glass$Spring;

.field private segAt:J

.field private segFrom:F

.field private segIntervalNs:J

.field private segLastAt:J

.field private segTo:F

.field private serial:I

.field private serialUrgent:Z

.field private serialWhy:I

.field private setFrameRateM:Ljava/lang/reflect/Method;

.field private shownFrames:I

.field private slide:F

.field private soonCount:I

.field private statusInset:I

.field private final statusRow:Ldev/flexy/controlcenter/StatusRow;

.field private statusTwo:Z

.field private stretch:F

.field private stretchV:F

.field private final swipe:Ldev/flexy/controlcenter/Glass$Spring;

.field private swipeAsked:Z

.field private final swipeBack:Ljava/lang/Runnable;

.field private swipeSign:F

.field private swipeTaken:Z

.field private final switchNow:Ljava/lang/Runnable;

.field private switchPending:Z

.field private tModule:Ldev/flexy/controlcenter/Module;

.field private tPage:I

.field private tPanel:Ldev/flexy/controlcenter/Panel;

.field private tPart:Ljava/lang/String;

.field private tPower:Z

.field private tablet:Z

.field private target:I

.field private final text:Landroid/text/TextPaint;

.field private final tmp:Landroid/graphics/RectF;

.field private final tmp2:Landroid/graphics/RectF;

.field private final touchSlop:I

.field private tracking:Z

.field private final ufGroup:[I

.field private final ufParent:[I

.field private final ufPlaced:[Z

.field private final ufSize:[I

.field private final ui:Landroid/os/Handler;

.field private urgentWhy:I

.field private velocity:Landroid/view/VelocityTracker;

.field private vsyncNs:J

.field private final warmTiles:Ljava/lang/Runnable;

.field private wasRest:Z

.field private wide:Z

.field private wideColumnX:F

.field private final wrapFm:Landroid/graphics/Paint$FontMetrics;

.field private wrapNext:I

.field private final wraps:[Ldev/flexy/controlcenter/CCView$Wrap;

.field private final xf:[F


# direct methods
# The black this view drew over the whole screen in its last frame (0..1); the notification
# center sliding in on top of it adds only what is missing.
.field static shownDim:F

.method static constructor <clinit>()V
    .registers 11

    .prologue
    const/4 v10, 0x1

    const/4 v9, 0x0

    const/4 v1, 0x0

    const-wide v4, 0x3fe051eb8e147ae0L    # 0.5100000166893004

    const/4 v8, 0x4

    .line 104
    invoke-static {}, Ldev/flexy/controlcenter/Glass$Look;->module()Ldev/flexy/controlcenter/Glass$Look;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/CCView;->LOOK_MODULE:Ldev/flexy/controlcenter/Glass$Look;

    .line 105
    invoke-static {}, Ldev/flexy/controlcenter/Glass$Look;->selectedWhite()Ldev/flexy/controlcenter/Glass$Look;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/CCView;->LOOK_SELECTED:Ldev/flexy/controlcenter/Glass$Look;

    .line 106
    invoke-static {}, Ldev/flexy/controlcenter/Glass$Look;->menu()Ldev/flexy/controlcenter/Glass$Look;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/CCView;->LOOK_MENU:Ldev/flexy/controlcenter/Glass$Look;

    .line 107
    invoke-static {}, Ldev/flexy/controlcenter/Glass$Look;->chrome()Ldev/flexy/controlcenter/Glass$Look;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/CCView;->LOOK_CHROME:Ldev/flexy/controlcenter/Glass$Look;

    .line 109
    invoke-static {}, Ldev/flexy/controlcenter/Glass$Look;->searchField()Ldev/flexy/controlcenter/Glass$Look;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/CCView;->LOOK_SEARCH:Ldev/flexy/controlcenter/Glass$Look;

    .line 420
    sput-boolean v9, Ldev/flexy/controlcenter/CCView;->edgeRefract:Z

    .line 460
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/CCView;->NO_CUTOUT:Landroid/graphics/Rect;

    .line 684
    sput-boolean v10, Ldev/flexy/controlcenter/CCView;->iosMotion:Z

    .line 812
    const-wide v2, 0x3fded288ce703afcL    # 1 - 0.72^2

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    double-to-float v0, v2

    sput v0, Ldev/flexy/controlcenter/CCView;->ROW_DAMPED:F

    .line 814
    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    double-to-float v0, v2

    sput v0, Ldev/flexy/controlcenter/CCView;->STATUS_DAMPED:F

    .line 816
    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    double-to-float v0, v2

    sput v0, Ldev/flexy/controlcenter/CCView;->STRETCH_DAMPED:F

    .line 923
    const/16 v0, 0xd

    new-array v0, v0, [Ljava/lang/String;

    const-string v2, "controls"

    aput-object v2, v0, v9

    const-string v2, "refresh"

    aput-object v2, v0, v10

    const/4 v2, 0x2

    const-string v3, "layout"

    aput-object v3, v0, v2

    const/4 v2, 0x3

    const-string v3, "touch"

    aput-object v3, v0, v2

    const-string v2, "glass input"

    aput-object v2, v0, v8

    const/4 v2, 0x5

    const-string v3, "glass liquid"

    aput-object v3, v0, v2

    const/4 v2, 0x6

    const-string v3, "glass fade"

    aput-object v3, v0, v2

    const/4 v2, 0x7

    const-string v3, "language"

    aput-object v3, v0, v2

    const/16 v2, 0x8

    const-string v3, "new or resized"

    aput-object v3, v0, v2

    const/16 v2, 0x9

    const-string v3, "own animation"

    aput-object v3, v0, v2

    const/16 v2, 0xa

    const-string v3, "asked for frames"

    aput-object v3, v0, v2

    const/16 v2, 0xb

    const-string v3, "pages, edit or panel moved"

    aput-object v3, v0, v2

    const/16 v2, 0xc

    const-string v3, "rows behind the content at rest"

    aput-object v3, v0, v2

    sput-object v0, Ldev/flexy/controlcenter/CCView;->REC_NAMES:[Ljava/lang/String;

    .line 981
    const-wide/high16 v2, -0x4000000000000000L    # -2.0

    sput-wide v2, Ldev/flexy/controlcenter/CCView;->saidCold:J

    .line 982
    const-wide/high16 v2, -0x4000000000000000L    # -2.0

    sput-wide v2, Ldev/flexy/controlcenter/CCView;->saidWarm:J

    .line 983
    const-wide/high16 v2, -0x4000000000000000L    # -2.0

    sput-wide v2, Ldev/flexy/controlcenter/CCView;->saidClose:J

    .line 1051
    new-instance v0, Landroid/graphics/LinearGradient;

    const/high16 v4, 0x3f800000    # 1.0f

    new-array v5, v8, [I

    fill-array-data v5, :array_ca

    new-array v6, v8, [F

    fill-array-data v6, :array_d6

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v2, v1

    move v3, v1

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    sput-object v0, Ldev/flexy/controlcenter/CCView;->RIM:Landroid/graphics/LinearGradient;

    .line 5026
    new-array v0, v8, [Ljava/lang/String;

    const-string v1, "cellular.bar1"

    aput-object v1, v0, v9

    const-string v1, "cellular.bar2"

    aput-object v1, v0, v10

    const/4 v1, 0x2

    const-string v2, "cellular.bar3"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "cellular.bar4"

    aput-object v2, v0, v1

    sput-object v0, Ldev/flexy/controlcenter/CCView;->BARS:[Ljava/lang/String;

    return-void

    .line 1051
    :array_ca
    .array-data 4
        -0x4c000001
        0x26ffffff
        0x14ffffff
        -0x7f000001
    .end array-data

    :array_d6
    .array-data 4
        0x0
        0x3e6147ae    # 0.22f
        0x3f47ae14    # 0.78f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method constructor <init>(Landroid/content/Context;)V
    .registers 12

    .prologue
    const v9, 0x3b03126f    # 0.002f

    const/4 v6, 0x0

    const/4 v8, 0x1

    const/4 v5, -0x1

    const/high16 v3, 0x3f800000    # 1.0f

    .line 1175
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 392
    const/4 v0, 0x2

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->bdMode:I

    .line 393
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->dimPaint:Landroid/graphics/Paint;

    .line 394
    new-instance v0, Ldev/flexy/controlcenter/BackdropPainter;

    invoke-static {p0}, Ldev/flexy/controlcenter/CCView$$Lambda$1;->lambdaFactory$(Ldev/flexy/controlcenter/CCView;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-static {p0}, Ldev/flexy/controlcenter/CCView$$Lambda$2;->lambdaFactory$(Ldev/flexy/controlcenter/CCView;)Ljava/lang/Runnable;

    move-result-object v2

    invoke-direct {v0, p0, v1, v2}, Ldev/flexy/controlcenter/BackdropPainter;-><init>(Landroid/view/View;Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->backdrop:Ldev/flexy/controlcenter/BackdropPainter;

    .line 424
    iput v5, p0, Ldev/flexy/controlcenter/CCView;->edgeCapRot:I

    .line 426
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->edgeRect:Landroid/graphics/RectF;

    .line 430
    invoke-static {p0}, Ldev/flexy/controlcenter/CCView$$Lambda$3;->lambdaFactory$(Ldev/flexy/controlcenter/CCView;)Ljava/lang/Runnable;

    move-result-object v0

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->edgeCapture:Ljava/lang/Runnable;

    .line 432
    invoke-static {p0}, Ldev/flexy/controlcenter/CCView$$Lambda$4;->lambdaFactory$(Ldev/flexy/controlcenter/CCView;)Ljava/lang/Runnable;

    move-result-object v0

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->prewarm:Ljava/lang/Runnable;

    .line 434
    const/16 v0, 0x1c

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->glassTarget:I

    .line 437
    const v0, 0x402fdf3b    # 2.748f

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->pt:F

    .line 439
    const/16 v0, 0x438

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->screenW:I

    .line 440
    const/16 v0, 0x924

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->screenH:I

    .line 449
    const/high16 v0, 0x44870000    # 1080.0f

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->frameW:F

    .line 450
    const v0, 0x45124000    # 2340.0f

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->frameH:F

    .line 453
    new-instance v0, Ldev/flexy/controlcenter/ScreenFit;

    invoke-direct {v0}, Ldev/flexy/controlcenter/ScreenFit;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->fit:Ldev/flexy/controlcenter/ScreenFit;

    .line 466
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->cutout:Landroid/graphics/Rect;

    .line 467
    iput v5, p0, Ldev/flexy/controlcenter/CCView;->laidW:I

    .line 468
    iput v5, p0, Ldev/flexy/controlcenter/CCView;->laidH:I

    .line 469
    const/4 v0, 0x2

    new-array v0, v0, [I

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->loc:[I

    .line 474
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->safeInsets:Landroid/graphics/Rect;

    .line 478
    iput v3, p0, Ldev/flexy/controlcenter/CCView;->gridS:F

    .line 480
    iput v5, p0, Ldev/flexy/controlcenter/CCView;->laidOrientation:I

    .line 483
    iput v3, p0, Ldev/flexy/controlcenter/CCView;->laidS:F

    .line 488
    iput v5, p0, Ldev/flexy/controlcenter/CCView;->loggedOrientation:I

    .line 491
    iput v5, p0, Ldev/flexy/controlcenter/CCView;->loggedNav:I

    .line 492
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->loggedInsets:Landroid/graphics/Rect;

    .line 497
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->pages:Ljava/util/List;

    .line 498
    new-instance v0, Ldev/flexy/controlcenter/Glass$Spring;

    const v1, 0x3f3851ec    # 0.72f

    const v2, 0x3ee66666    # 0.45f

    invoke-static {v2}, Ldev/flexy/controlcenter/Style;->stiffness(F)F

    move-result v2

    const/high16 v4, 0x3f000000    # 0.5f

    invoke-direct {v0, v1, v2, v4}, Ldev/flexy/controlcenter/Glass$Spring;-><init>(FFF)V

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    .line 500
    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->laidEdit:F

    .line 514
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->panels:Ljava/util/List;

    .line 516
    new-instance v0, Ldev/flexy/controlcenter/Glass$Spring;

    const v1, 0x3eb33333    # 0.35f

    invoke-static {v1}, Ldev/flexy/controlcenter/Style;->stiffness(F)F

    move-result v1

    invoke-direct {v0, v3, v1, v9}, Ldev/flexy/controlcenter/Glass$Spring;-><init>(FFF)V

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->editT:Ldev/flexy/controlcenter/Glass$Spring;

    .line 520
    iput v3, p0, Ldev/flexy/controlcenter/CCView;->expansion:F

    .line 525
    iput-boolean v8, p0, Ldev/flexy/controlcenter/CCView;->tracking:Z

    .line 528
    iput v3, p0, Ldev/flexy/controlcenter/CCView;->moduleAlpha:F

    .line 605
    const-wide/32 v0, 0xfe502b

    iput-wide v0, p0, Ldev/flexy/controlcenter/CCView;->segIntervalNs:J

    .line 609
    const-wide/32 v0, 0x7f2815

    iput-wide v0, p0, Ldev/flexy/controlcenter/CCView;->vsyncNs:J

    .line 617
    const/high16 v0, 0x42f00000    # 120.0f

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->peakHz:F

    .line 640
    const/high16 v0, -0x80000000

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->recSerial:I

    .line 648
    iput v5, p0, Ldev/flexy/controlcenter/CCView;->recTurn:I

    .line 652
    iput v5, p0, Ldev/flexy/controlcenter/CCView;->recMode:I

    .line 654
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Ldev/flexy/controlcenter/CCView;->restSlotEnd:J

    .line 661
    invoke-static {p0}, Ldev/flexy/controlcenter/CCView$$Lambda$5;->lambdaFactory$(Ldev/flexy/controlcenter/CCView;)Ljava/lang/Runnable;

    move-result-object v0

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->recordLater:Ljava/lang/Runnable;

    .line 667
    invoke-static {p0}, Ldev/flexy/controlcenter/CCView$$Lambda$6;->lambdaFactory$(Ldev/flexy/controlcenter/CCView;)Ljava/lang/Runnable;

    move-result-object v0

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->hiddenRecord:Ljava/lang/Runnable;

    .line 669
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->ui:Landroid/os/Handler;

    .line 842
    const/16 v0, 0x9

    new-array v0, v0, [F

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->rowX:[F

    .line 843
    const/16 v0, 0x9

    new-array v0, v0, [F

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->rowV:[F

    .line 848
    iput-boolean v8, p0, Ldev/flexy/controlcenter/CCView;->rowsTracked:Z

    .line 857
    iput-boolean v8, p0, Ldev/flexy/controlcenter/CCView;->rowsSettled:Z

    .line 863
    const/16 v0, 0xb

    new-array v0, v0, [Landroid/graphics/RenderNode;

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->rowNodes:[Landroid/graphics/RenderNode;

    .line 866
    const/16 v0, 0xb

    new-array v0, v0, [Landroid/graphics/Canvas;

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->rowCanvases:[Landroid/graphics/Canvas;

    .line 867
    const/16 v0, 0xb

    new-array v0, v0, [I

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->rowSave:[I

    .line 869
    const/16 v0, 0xb

    new-array v0, v0, [Z

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->rowUsed:[Z

    .line 871
    const/16 v0, 0xb

    new-array v0, v0, [F

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->rowA:[F

    .line 877
    const/high16 v0, -0x80000000

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->rowRecSerial:I

    .line 885
    iput v5, p0, Ldev/flexy/controlcenter/CCView;->rowRecTurn:I

    .line 888
    iput v5, p0, Ldev/flexy/controlcenter/CCView;->rowRecMode:I

    .line 890
    iput-boolean v8, p0, Ldev/flexy/controlcenter/CCView;->rowsUrgent:Z

    .line 891
    const/4 v0, 0x2

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->rowsUrgentWhy:I

    .line 903
    invoke-static {p0}, Ldev/flexy/controlcenter/CCView$$Lambda$7;->lambdaFactory$(Ldev/flexy/controlcenter/CCView;)Ljava/lang/Runnable;

    move-result-object v0

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->rowsIdle:Ljava/lang/Runnable;

    .line 932
    const/4 v0, 0x2

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->serialWhy:I

    .line 939
    iput-boolean v8, p0, Ldev/flexy/controlcenter/CCView;->serialUrgent:Z

    .line 940
    const/4 v0, 0x2

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->urgentWhy:I

    .line 945
    const/16 v0, 0xd

    new-array v0, v0, [I

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->pfWhy:[I

    .line 965
    const/4 v0, 0x5

    new-array v0, v0, [F

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->epDrawMs:[F

    .line 966
    const/4 v0, 0x5

    new-array v0, v0, [J

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->epAtNs:[J

    .line 968
    const/16 v0, 0xd

    new-array v0, v0, [I

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->epWhy:[I

    .line 988
    iput v5, p0, Ldev/flexy/controlcenter/CCView;->frameRecWhy:I

    .line 990
    iput v5, p0, Ldev/flexy/controlcenter/CCView;->frameDirtyWhy:I

    .line 1004
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Ldev/flexy/controlcenter/CCView;->pullMs:J

    .line 1009
    new-instance v0, Ldev/flexy/controlcenter/Glass$Spring;

    const v1, 0x3eb33333    # 0.35f

    invoke-static {v1}, Ldev/flexy/controlcenter/Style;->stiffness(F)F

    move-result v1

    const/high16 v2, 0x3f000000    # 0.5f

    invoke-direct {v0, v3, v1, v2}, Ldev/flexy/controlcenter/Glass$Spring;-><init>(FFF)V

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->swipe:Ldev/flexy/controlcenter/Glass$Spring;

    .line 1015
    iput v3, p0, Ldev/flexy/controlcenter/CCView;->swipeSign:F

    .line 1025
    const/4 v0, 0x2

    new-array v0, v0, [F

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->fwdAt:[F

    .line 1028
    invoke-static {p0}, Ldev/flexy/controlcenter/CCView$$Lambda$8;->lambdaFactory$(Ldev/flexy/controlcenter/CCView;)Ljava/lang/Runnable;

    move-result-object v0

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->switchNow:Ljava/lang/Runnable;

    .line 1038
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->plusR:Landroid/graphics/RectF;

    .line 1039
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->powerR:Landroid/graphics/RectF;

    .line 1040
    new-instance v0, Ldev/flexy/controlcenter/Glass$Press;

    invoke-direct {v0}, Ldev/flexy/controlcenter/Glass$Press;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->plusPress:Ldev/flexy/controlcenter/Glass$Press;

    .line 1041
    new-instance v0, Ldev/flexy/controlcenter/Glass$Press;

    invoke-direct {v0}, Ldev/flexy/controlcenter/Glass$Press;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->powerPress:Ldev/flexy/controlcenter/Glass$Press;

    .line 1044
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->tmp:Landroid/graphics/RectF;

    .line 1045
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->tmp2:Landroid/graphics/RectF;

    .line 1046
    const/4 v0, 0x4

    new-array v0, v0, [F

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->xf:[F

    .line 1047
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v8}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->flat:Landroid/graphics/Paint;

    .line 1048
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->scrim:Landroid/graphics/Paint;

    .line 1049
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v8}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->rim:Landroid/graphics/Paint;

    .line 1050
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->rimMatrix:Landroid/graphics/Matrix;

    .line 1054
    new-instance v0, Landroid/text/TextPaint;

    invoke-direct {v0, v8}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->text:Landroid/text/TextPaint;

    .line 1055
    new-instance v0, Landroid/graphics/LinearGradient;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v4, 0x0

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->fade:Landroid/graphics/LinearGradient;

    .line 1057
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->fadeMatrix:Landroid/graphics/Matrix;

    .line 1058
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->path:Landroid/graphics/Path;

    .line 1059
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->path2:Landroid/graphics/Path;

    .line 1060
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->art:Landroid/graphics/Paint;

    .line 1061
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->artMatrix:Landroid/graphics/Matrix;

    .line 1084
    new-instance v0, Ldev/flexy/controlcenter/Glass$Spring;

    const v1, 0x3df5c28f    # 0.12f

    invoke-static {v1}, Ldev/flexy/controlcenter/Style;->stiffness(F)F

    move-result v1

    const v2, 0x3a03126f    # 5.0E-4f

    invoke-direct {v0, v3, v1, v2}, Ldev/flexy/controlcenter/Glass$Spring;-><init>(FFF)V

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->pageZ:Ldev/flexy/controlcenter/Glass$Spring;

    .line 1085
    new-instance v0, Ldev/flexy/controlcenter/Glass$Spring;

    const v1, 0x3dcccccd    # 0.1f

    invoke-static {v1}, Ldev/flexy/controlcenter/Style;->stiffness(F)F

    move-result v1

    invoke-direct {v0, v3, v1, v9}, Ldev/flexy/controlcenter/Glass$Spring;-><init>(FFF)V

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->pageZa:Ldev/flexy/controlcenter/Glass$Spring;

    .line 1086
    new-instance v0, Ldev/flexy/controlcenter/Glass$Spring;

    const v1, 0x3df5c28f    # 0.12f

    invoke-static {v1}, Ldev/flexy/controlcenter/Style;->stiffness(F)F

    move-result v1

    invoke-direct {v0, v3, v1, v9}, Ldev/flexy/controlcenter/Glass$Spring;-><init>(FFF)V

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->colOv:Ldev/flexy/controlcenter/Glass$Spring;

    .line 1089
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->pageZ:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v0, v3}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 1090
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->pageZa:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v0, v3}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 1107
    new-instance v0, Ldev/flexy/controlcenter/Glass$Spring;

    const v1, 0x3f333333    # 0.7f

    const v2, 0x3ef5c28f    # 0.48f

    .line 1108
    invoke-static {v2}, Ldev/flexy/controlcenter/Style;->stiffness(F)F

    move-result v2

    const v4, 0x3d4ccccd    # 0.05f

    invoke-direct {v0, v1, v2, v4}, Ldev/flexy/controlcenter/Glass$Spring;-><init>(FFF)V

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->pageDy:Ldev/flexy/controlcenter/Glass$Spring;

    .line 1110
    new-instance v0, Ldev/flexy/controlcenter/Glass$Spring;

    const v1, 0x3d4ccccd    # 0.05f

    invoke-static {v1}, Ldev/flexy/controlcenter/Style;->stiffness(F)F

    move-result v1

    invoke-direct {v0, v3, v1, v9}, Ldev/flexy/controlcenter/Glass$Spring;-><init>(FFF)V

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->editChrome:Ldev/flexy/controlcenter/Glass$Spring;

    .line 1116
    new-instance v0, Ldev/flexy/controlcenter/Glass$Spring;

    const v1, 0x3e4ccccd    # 0.2f

    invoke-static {v1}, Ldev/flexy/controlcenter/Style;->stiffness(F)F

    move-result v1

    invoke-direct {v0, v3, v1, v9}, Ldev/flexy/controlcenter/Glass$Spring;-><init>(FFF)V

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->colHeld:Ldev/flexy/controlcenter/Glass$Spring;

    .line 1118
    new-instance v0, Ldev/flexy/controlcenter/Glass$Spring;

    const v1, 0x3edc28f6    # 0.43f

    invoke-static {v1}, Ldev/flexy/controlcenter/Style;->stiffness(F)F

    move-result v1

    invoke-direct {v0, v3, v1, v9}, Ldev/flexy/controlcenter/Glass$Spring;-><init>(FFF)V

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->colDim:Ldev/flexy/controlcenter/Glass$Spring;

    .line 1120
    new-instance v0, Ldev/flexy/controlcenter/Glass$Spring;

    const v1, 0x3f19999a    # 0.6f

    const v2, 0x3f2e147b    # 0.68f

    .line 1121
    invoke-static {v2}, Ldev/flexy/controlcenter/Style;->stiffness(F)F

    move-result v2

    invoke-direct {v0, v1, v2, v9}, Ldev/flexy/controlcenter/Glass$Spring;-><init>(FFF)V

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->colAct:Ldev/flexy/controlcenter/Glass$Spring;

    .line 1124
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->colAct:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v0, v3}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 1128
    new-instance v0, Ldev/flexy/controlcenter/Glass$Spring;

    const v1, 0x3f333333    # 0.7f

    const v2, 0x3e8a3d71    # 0.27f

    .line 1129
    invoke-static {v2}, Ldev/flexy/controlcenter/Style;->stiffness(F)F

    move-result v2

    const v4, 0x3d4ccccd    # 0.05f

    invoke-direct {v0, v1, v2, v4}, Ldev/flexy/controlcenter/Glass$Spring;-><init>(FFF)V

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->colDx:Ldev/flexy/controlcenter/Glass$Spring;

    .line 1131
    new-array v0, v6, [Ldev/flexy/controlcenter/Glass$Spring;

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->colMag:[Ldev/flexy/controlcenter/Glass$Spring;

    .line 1132
    new-array v0, v6, [Ldev/flexy/controlcenter/Glass$Spring;

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->colLit:[Ldev/flexy/controlcenter/Glass$Spring;

    .line 1134
    new-array v0, v6, [Ldev/flexy/controlcenter/Glass$Spring;

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->colDy:[Ldev/flexy/controlcenter/Glass$Spring;

    .line 1136
    new-instance v0, Ldev/flexy/controlcenter/Glass$Spring;

    const v1, 0x3dcccccd    # 0.1f

    invoke-static {v1}, Ldev/flexy/controlcenter/Style;->stiffness(F)F

    move-result v1

    invoke-direct {v0, v3, v1, v9}, Ldev/flexy/controlcenter/Glass$Spring;-><init>(FFF)V

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->colMix:Ldev/flexy/controlcenter/Glass$Spring;

    .line 1143
    iput v6, p0, Ldev/flexy/controlcenter/CCView;->target:I

    .line 1172
    invoke-static {p0}, Ldev/flexy/controlcenter/CCView$$Lambda$9;->lambdaFactory$(Ldev/flexy/controlcenter/CCView;)Ljava/lang/Runnable;

    move-result-object v0

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->longPress:Ljava/lang/Runnable;

    .line 1260
    invoke-static {p0}, Ldev/flexy/controlcenter/CCView$$Lambda$10;->lambdaFactory$(Ldev/flexy/controlcenter/CCView;)Ljava/lang/Runnable;

    move-result-object v0

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->warmTiles:Ljava/lang/Runnable;

    .line 3043
    iput v5, p0, Ldev/flexy/controlcenter/CCView;->frameRecModeBefore:I

    .line 4504
    iput v3, p0, Ldev/flexy/controlcenter/CCView;->curSx:F

    .line 4505
    iput v3, p0, Ldev/flexy/controlcenter/CCView;->curSy:F

    .line 4552
    iput v3, p0, Ldev/flexy/controlcenter/CCView;->joinBaseK:F

    .line 4556
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->joinTmp:Landroid/graphics/RectF;

    .line 4570
    invoke-static {}, Ldev/flexy/controlcenter/CCView;->makeGroups()[Ldev/flexy/controlcenter/CCView$JoinGroup;

    move-result-object v0

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->groups:[Ldev/flexy/controlcenter/CCView$JoinGroup;

    .line 4580
    const/16 v0, 0x40

    new-array v0, v0, [I

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->ufParent:[I

    .line 4581
    const/16 v0, 0x40

    new-array v0, v0, [I

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->ufSize:[I

    .line 4582
    const/16 v0, 0x40

    new-array v0, v0, [I

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->ufGroup:[I

    .line 4583
    const/16 v0, 0x40

    new-array v0, v0, [Z

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->ufPlaced:[Z

    .line 4584
    const/16 v0, 0x30

    new-array v0, v0, [I

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->edgeA:[I

    .line 4585
    const/16 v0, 0x30

    new-array v0, v0, [I

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->edgeB:[I

    .line 4586
    const/16 v0, 0x30

    new-array v0, v0, [F

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->edgeK:[F

    .line 4587
    const/16 v0, 0x30

    new-array v0, v0, [Z

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->edgeIn:[Z

    .line 5014
    new-instance v0, Ldev/flexy/controlcenter/StatusRow;

    invoke-direct {v0}, Ldev/flexy/controlcenter/StatusRow;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->statusRow:Ldev/flexy/controlcenter/StatusRow;

    .line 5331
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v8}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->ringPaint:Landroid/graphics/Paint;

    .line 5334
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->ringPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 5492
    iput v3, p0, Ldev/flexy/controlcenter/CCView;->pushSx:F

    .line 5493
    iput v3, p0, Ldev/flexy/controlcenter/CCView;->pushSy:F

    .line 5639
    const/16 v0, 0x10

    new-array v0, v0, [Ldev/flexy/controlcenter/CCView$Cut;

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->cuts:[Ldev/flexy/controlcenter/CCView$Cut;

    .line 5692
    const/16 v0, 0x18

    new-array v0, v0, [Ldev/flexy/controlcenter/CCView$Fit;

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->fits:[Ldev/flexy/controlcenter/CCView$Fit;

    .line 5783
    const/16 v0, 0x20

    new-array v0, v0, [Ldev/flexy/controlcenter/CCView$Wrap;

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->wraps:[Ldev/flexy/controlcenter/CCView$Wrap;

    .line 5785
    new-instance v0, Landroid/graphics/Paint$FontMetrics;

    invoke-direct {v0}, Landroid/graphics/Paint$FontMetrics;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->wrapFm:Landroid/graphics/Paint$FontMetrics;

    .line 6443
    invoke-static {p0}, Ldev/flexy/controlcenter/CCView$$Lambda$11;->lambdaFactory$(Ldev/flexy/controlcenter/CCView;)Ljava/lang/Runnable;

    move-result-object v0

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->swipeBack:Ljava/lang/Runnable;

    .line 1176
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->density:F

    .line 1177
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->density:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_34d

    const/high16 v0, 0x40280000    # 2.625f

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->density:F

    .line 1178
    :cond_34d
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->touchSlop:I

    .line 1179
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->rim:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1180
    invoke-virtual {p0, v6}, Ldev/flexy/controlcenter/CCView;->setWillNotDraw(Z)V

    .line 1181
    invoke-virtual {p0, v8}, Ldev/flexy/controlcenter/CCView;->setClickable(Z)V

    .line 1182
    invoke-virtual {p0, v8}, Ldev/flexy/controlcenter/CCView;->setHapticFeedbackEnabled(Z)V

    .line 1184
    :try_start_367
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 1185
    iget v1, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    iput v1, p0, Ldev/flexy/controlcenter/CCView;->screenW:I

    .line 1186
    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->screenH:I

    .line 1188
    iget v1, p0, Ldev/flexy/controlcenter/CCView;->screenW:I

    iget v2, p0, Ldev/flexy/controlcenter/CCView;->screenH:I

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Ldev/flexy/controlcenter/CCView;->applyFit(IIIIIII)V

    .line 1189
    new-instance v0, Ldev/flexy/controlcenter/Glass;

    iget v1, p0, Ldev/flexy/controlcenter/CCView;->pt:F

    invoke-direct {v0, v1}, Ldev/flexy/controlcenter/Glass;-><init>(F)V

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;
    :try_end_38d
    .catch Ljava/lang/Throwable; {:try_start_367 .. :try_end_38d} :catch_3a6

    .line 1195
    :goto_38d
    invoke-static {}, Ldev/flexy/controlcenter/Modules;->ensureRegistered()V

    .line 1196
    invoke-static {p1}, Ldev/flexy/controlcenter/Layout;->load(Landroid/content/Context;)Ldev/flexy/controlcenter/Layout;

    move-result-object v0

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->layout:Ldev/flexy/controlcenter/Layout;

    .line 1197
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->buildModules()V

    .line 1198
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 1199
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->editT:Ldev/flexy/controlcenter/Glass$Spring;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 1200
    invoke-static {p0}, Ldev/flexy/controlcenter/PageTick;->attach(Landroid/view/View;)V

    return-void

    .line 1190
    :catch_3a6
    move-exception v0

    .line 1191
    const/4 v1, 0x0

    iput-object v1, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    .line 1192
    iput-boolean v8, p0, Ldev/flexy/controlcenter/CCView;->glassFailed:Z

    .line 1193
    const-string v1, "glass shader: the flat look instead"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_38d
.end method

.method private addEdge(IIF)V
    .registers 8

    .prologue
    const/16 v0, 0x2f

    .line 4725
    iget v1, p0, Ldev/flexy/controlcenter/CCView;->edges:I

    .line 4726
    const/16 v2, 0x30

    if-lt v1, v2, :cond_11

    .line 4727
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->edgeK:[F

    aget v1, v1, v0

    cmpg-float v1, p3, v1

    if-gtz v1, :cond_18

    .line 4741
    :goto_10
    return-void

    .line 4730
    :cond_11
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->edges:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->edges:I

    move v0, v1

    .line 4732
    :cond_18
    :goto_18
    if-lez v0, :cond_45

    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->edgeK:[F

    add-int/lit8 v2, v0, -0x1

    aget v1, v1, v2

    cmpg-float v1, v1, p3

    if-gez v1, :cond_45

    .line 4733
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->edgeA:[I

    iget-object v2, p0, Ldev/flexy/controlcenter/CCView;->edgeA:[I

    add-int/lit8 v3, v0, -0x1

    aget v2, v2, v3

    aput v2, v1, v0

    .line 4734
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->edgeB:[I

    iget-object v2, p0, Ldev/flexy/controlcenter/CCView;->edgeB:[I

    add-int/lit8 v3, v0, -0x1

    aget v2, v2, v3

    aput v2, v1, v0

    .line 4735
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->edgeK:[F

    iget-object v2, p0, Ldev/flexy/controlcenter/CCView;->edgeK:[F

    add-int/lit8 v3, v0, -0x1

    aget v2, v2, v3

    aput v2, v1, v0

    .line 4736
    add-int/lit8 v0, v0, -0x1

    goto :goto_18

    .line 4738
    :cond_45
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->edgeA:[I

    aput p1, v1, v0

    .line 4739
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->edgeB:[I

    aput p2, v1, v0

    .line 4740
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->edgeK:[F

    aput p3, v1, v0

    goto :goto_10
.end method

.method private addMember(Ldev/flexy/controlcenter/CCView$JoinGroup;ILdev/flexy/controlcenter/Module;FLdev/flexy/controlcenter/Module;)V
    .registers 8

    .prologue
    .line 4715
    iget v0, p1, Ldev/flexy/controlcenter/CCView$JoinGroup;->n:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p1, Ldev/flexy/controlcenter/CCView$JoinGroup;->n:I

    .line 4716
    iget-object v1, p1, Ldev/flexy/controlcenter/CCView$JoinGroup;->members:[Ldev/flexy/controlcenter/Module;

    aput-object p3, v1, v0

    .line 4717
    iget-object v1, p1, Ldev/flexy/controlcenter/CCView$JoinGroup;->k:[F

    aput p4, v1, v0

    .line 4718
    iget v1, p1, Ldev/flexy/controlcenter/CCView$JoinGroup;->kMax:F

    invoke-static {v1, p4}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, p1, Ldev/flexy/controlcenter/CCView$JoinGroup;->kMax:F

    .line 4719
    if-ne p3, p5, :cond_1a

    iput v0, p1, Ldev/flexy/controlcenter/CCView$JoinGroup;->top:I

    .line 4720
    :cond_1a
    iput p2, p3, Ldev/flexy/controlcenter/Module;->joinGroup:I

    .line 4721
    return-void
.end method

.method private static appendWhy(Ljava/lang/StringBuilder;[IIJ)V
    .registers 12

    .prologue
    const/4 v1, 0x0

    .line 1655
    if-nez p2, :cond_4

    .line 1665
    :goto_3
    return-void

    .line 1656
    :cond_4
    const-string v0, " ("

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1657
    const/4 v0, 0x1

    move v2, v1

    .line 1658
    :goto_b
    const/16 v3, 0xd

    if-ge v2, v3, :cond_36

    .line 1659
    aget v3, p1, v2

    if-nez v3, :cond_16

    .line 1658
    :goto_13
    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    .line 1660
    :cond_16
    if-eqz v0, :cond_33

    const-string v0, ""

    :goto_1a
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v3, Ldev/flexy/controlcenter/CCView;->REC_NAMES:[Ljava/lang/String;

    aget-object v3, v3, v2

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v3, 0x20

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    aget v3, p1, v2

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move v0, v1

    .line 1661
    goto :goto_13

    .line 1660
    :cond_33
    const-string v0, ", "

    goto :goto_1a

    .line 1663
    :cond_36
    if-eqz v0, :cond_5d

    const-string v0, ""

    :goto_3a
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "slowest "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    long-to-double v2, p3

    const-wide v4, 0x40f86a0000000000L    # 100000.0

    div-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    long-to-float v1, v2

    const/high16 v2, 0x41200000    # 10.0f

    div-float/2addr v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ms)"

    .line 1664
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3

    .line 1663
    :cond_5d
    const-string v0, "; "

    goto :goto_3a
.end method

.method private applyFit(IIIIIII)V
    .registers 17

    .prologue
    .line 2886
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->fit:Ldev/flexy/controlcenter/ScreenFit;

    iget v3, p0, Ldev/flexy/controlcenter/CCView;->density:F

    move v1, p1

    move v2, p2

    move v4, p3

    move v5, p4

    move v6, p5

    move v7, p6

    move/from16 v8, p7

    invoke-virtual/range {v0 .. v8}, Ldev/flexy/controlcenter/ScreenFit;->fit(IIFIIIII)V

    .line 2887
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->fit:Ldev/flexy/controlcenter/ScreenFit;

    iget v0, v0, Ldev/flexy/controlcenter/ScreenFit;->pt:F

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->pt:F

    .line 2888
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->fit:Ldev/flexy/controlcenter/ScreenFit;

    iget v0, v0, Ldev/flexy/controlcenter/ScreenFit;->frameX:F

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->frameX:F

    .line 2889
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->fit:Ldev/flexy/controlcenter/ScreenFit;

    iget v0, v0, Ldev/flexy/controlcenter/ScreenFit;->frameY:F

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->frameY:F

    .line 2890
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->fit:Ldev/flexy/controlcenter/ScreenFit;

    iget v0, v0, Ldev/flexy/controlcenter/ScreenFit;->frameW:F

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->frameW:F

    .line 2891
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->fit:Ldev/flexy/controlcenter/ScreenFit;

    iget v0, v0, Ldev/flexy/controlcenter/ScreenFit;->frameH:F

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->frameH:F

    .line 2892
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->fit:Ldev/flexy/controlcenter/ScreenFit;

    iget-boolean v0, v0, Ldev/flexy/controlcenter/ScreenFit;->tablet:Z

    iput-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->tablet:Z

    .line 2893
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->fit:Ldev/flexy/controlcenter/ScreenFit;

    iget-boolean v0, v0, Ldev/flexy/controlcenter/ScreenFit;->landscape:Z

    iput-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->landscape:Z

    .line 2894
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->fit:Ldev/flexy/controlcenter/ScreenFit;

    iget-boolean v0, v0, Ldev/flexy/controlcenter/ScreenFit;->wide:Z

    iput-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->wide:Z

    .line 2895
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->fit:Ldev/flexy/controlcenter/ScreenFit;

    iget v0, v0, Ldev/flexy/controlcenter/ScreenFit;->columnX:F

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->wideColumnX:F

    .line 2896
    return-void
.end method

.method private static band(Ldev/flexy/controlcenter/Module;FFFF)F
    .registers 8

    .prologue
    const v2, 0x3eb33333    # 0.35f

    const/4 v0, 0x0

    .line 4514
    cmpl-float v1, p1, v0

    if-lez v1, :cond_16

    mul-float v0, p1, v2

    iget-object v1, p0, Ldev/flexy/controlcenter/Module;->bounds:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    sub-float/2addr v1, p3

    div-float/2addr v1, p4

    invoke-static {v1}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v1

    mul-float/2addr v0, v1

    .line 4519
    :cond_15
    :goto_15
    return v0

    .line 4515
    :cond_16
    cmpl-float v1, p2, v0

    if-lez v1, :cond_15

    .line 4516
    neg-float v0, p2

    mul-float/2addr v0, v2

    add-float v1, p3, p4

    iget-object v2, p0, Ldev/flexy/controlcenter/Module;->bounds:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v1, v2

    div-float/2addr v1, p4

    .line 4517
    invoke-static {v1}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v1

    mul-float/2addr v0, v1

    .line 4516
    goto :goto_15
.end method

.method private beginEpisode(J)V
    .registers 14

    .prologue
    const-wide/16 v4, -0x1

    const/4 v1, 0x1

    const-wide/16 v8, 0x0

    const/4 v6, 0x0

    .line 3101
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->wasRest:Z

    if-eqz v0, :cond_62

    const/4 v0, 0x2

    :goto_b
    iput v0, p0, Ldev/flexy/controlcenter/CCView;->epKind:I

    .line 3102
    iput v6, p0, Ldev/flexy/controlcenter/CCView;->epFrames:I

    .line 3103
    iput-wide v8, p0, Ldev/flexy/controlcenter/CCView;->epMaxGapNs:J

    .line 3104
    iput v6, p0, Ldev/flexy/controlcenter/CCView;->epOver12:I

    .line 3105
    iput v6, p0, Ldev/flexy/controlcenter/CCView;->epOver25:I

    .line 3106
    iput v6, p0, Ldev/flexy/controlcenter/CCView;->epRecords:I

    .line 3107
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->epWhy:[I

    invoke-static {v0, v6}, Ljava/util/Arrays;->fill([II)V

    .line 3108
    iput-wide v8, p0, Ldev/flexy/controlcenter/CCView;->epRecMaxNs:J

    .line 3109
    iput-boolean v6, p0, Ldev/flexy/controlcenter/CCView;->epHeld:Z

    .line 3110
    iget-wide v2, p0, Ldev/flexy/controlcenter/CCView;->lastDrawAt:J

    cmp-long v0, v2, v8

    if-nez v0, :cond_64

    move-wide v2, v4

    :goto_27
    iput-wide v2, p0, Ldev/flexy/controlcenter/CCView;->epClosedMs:J

    .line 3111
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->frameRecWhy:I

    if-ltz v0, :cond_69

    iget v0, p0, Ldev/flexy/controlcenter/CCView;->frameRecWhy:I

    :goto_2f
    iput v0, p0, Ldev/flexy/controlcenter/CCView;->epReadyWhy:I

    .line 3112
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->frameRecModeBefore:I

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->epReadyMode:I

    .line 3113
    iget-wide v2, p0, Ldev/flexy/controlcenter/CCView;->frameRecAtBefore:J

    cmp-long v0, v2, v8

    if-nez v0, :cond_6c

    :goto_3b
    iput-wide v4, p0, Ldev/flexy/controlcenter/CCView;->epReadyAgoMs:J

    .line 3114
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->glassSnap:Ldev/flexy/controlcenter/Backdrop$Snapshot;

    if-eqz v0, :cond_71

    iget v0, p0, Ldev/flexy/controlcenter/CCView;->liquidT:F

    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v2

    if-ltz v0, :cond_71

    :goto_49
    iput-boolean v1, p0, Ldev/flexy/controlcenter/CCView;->epLiquid:Z

    .line 3115
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->glassSnap:Ldev/flexy/controlcenter/Backdrop$Snapshot;

    invoke-static {v0}, Ldev/flexy/controlcenter/Backdrop;->aged(Ldev/flexy/controlcenter/Backdrop$Snapshot;)Z

    move-result v0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->epAged:Z

    .line 3116
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->bdMode:I

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->epMode:I

    .line 3117
    invoke-static {}, Ldev/flexy/controlcenter/Backdrop;->captures()I

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->epCaptures:I

    .line 3118
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->frameRows:Z

    iput-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->epRows:Z

    .line 3119
    return-void

    :cond_62
    move v0, v1

    .line 3101
    goto :goto_b

    .line 3110
    :cond_64
    iget-wide v2, p0, Ldev/flexy/controlcenter/CCView;->lastDrawAt:J

    sub-long v2, p1, v2

    goto :goto_27

    .line 3111
    :cond_69
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->frameDirtyWhy:I

    goto :goto_2f

    .line 3113
    :cond_6c
    iget-wide v2, p0, Ldev/flexy/controlcenter/CCView;->frameRecAtBefore:J

    sub-long v4, p1, v2

    goto :goto_3b

    :cond_71
    move v1, v6

    .line 3114
    goto :goto_49
.end method

.method private boostFrameRate(Z)V
    .registers 8

    .prologue
    const/4 v5, 0x0

    const/4 v1, 0x1

    .line 1893
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->frameRateBoosted:Z

    if-ne p1, v0, :cond_7

    .line 1911
    :cond_6
    :goto_6
    return-void

    .line 1894
    :cond_7
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->frameRateResolved:Z

    if-nez v0, :cond_1f

    .line 1895
    iput-boolean v1, p0, Ldev/flexy/controlcenter/CCView;->frameRateResolved:Z

    .line 1897
    :try_start_d
    const-class v0, Landroid/view/View;

    const-string v1, "setRequestedFrameRate"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    const/4 v3, 0x0

    sget-object v4, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v4, v2, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->setFrameRateM:Ljava/lang/reflect/Method;
    :try_end_1f
    .catch Ljava/lang/Throwable; {:try_start_d .. :try_end_1f} :catch_3d

    .line 1903
    :cond_1f
    :goto_1f
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->setFrameRateM:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_6

    .line 1904
    iput-boolean p1, p0, Ldev/flexy/controlcenter/CCView;->frameRateBoosted:Z

    .line 1907
    :try_start_25
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->setFrameRateM:Ljava/lang/reflect/Method;

    const/4 v0, 0x1

    new-array v2, v0, [Ljava/lang/Object;

    const/4 v3, 0x0

    if-eqz p1, :cond_41

    iget v0, p0, Ldev/flexy/controlcenter/CCView;->peakHz:F

    :goto_2f
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    aput-object v0, v2, v3

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_38
    .catch Ljava/lang/Throwable; {:try_start_25 .. :try_end_38} :catch_39

    goto :goto_6

    .line 1908
    :catch_39
    move-exception v0

    .line 1909
    iput-object v5, p0, Ldev/flexy/controlcenter/CCView;->setFrameRateM:Ljava/lang/reflect/Method;

    goto :goto_6

    .line 1899
    :catch_3d
    move-exception v0

    .line 1900
    iput-object v5, p0, Ldev/flexy/controlcenter/CCView;->setFrameRateM:Ljava/lang/reflect/Method;

    goto :goto_1f

    .line 1907
    :cond_41
    const/4 v0, 0x0

    goto :goto_2f
.end method

.method private buildModules()V
    .registers 9

    .prologue
    const/4 v2, 0x0

    .line 2340
    new-instance v4, Ljava/util/ArrayList;

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->pages:Ljava/util/List;

    invoke-direct {v4, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 2341
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->pages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    move v1, v2

    .line 2342
    :goto_e
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->layout:Ldev/flexy/controlcenter/Layout;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/Layout;->pageCount()I

    move-result v0

    if-ge v1, v0, :cond_5e

    .line 2343
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 2344
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->layout:Ldev/flexy/controlcenter/Layout;

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/Layout;->page(I)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_25
    :goto_25
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_55

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/Layout$Placement;

    .line 2345
    invoke-static {v4, v0, v1}, Ldev/flexy/controlcenter/CCView;->reuse(Ljava/util/List;Ldev/flexy/controlcenter/Layout$Placement;I)Ldev/flexy/controlcenter/Module;

    move-result-object v3

    .line 2346
    if-nez v3, :cond_3d

    iget-object v3, v0, Ldev/flexy/controlcenter/Layout$Placement;->id:Ljava/lang/String;

    invoke-static {v3}, Ldev/flexy/controlcenter/Modules;->create(Ljava/lang/String;)Ldev/flexy/controlcenter/Module;

    move-result-object v3

    .line 2347
    :cond_3d
    if-eqz v3, :cond_25

    .line 2348
    iput v1, v3, Ldev/flexy/controlcenter/Module;->page:I

    .line 2349
    iget v7, v0, Ldev/flexy/controlcenter/Layout$Placement;->col:I

    iput v7, v3, Ldev/flexy/controlcenter/Module;->col:I

    .line 2350
    iget v7, v0, Ldev/flexy/controlcenter/Layout$Placement;->row:I

    iput v7, v3, Ldev/flexy/controlcenter/Module;->row:I

    .line 2351
    iget v7, v0, Ldev/flexy/controlcenter/Layout$Placement;->w:I

    iput v7, v3, Ldev/flexy/controlcenter/Module;->w:I

    .line 2352
    iget v0, v0, Ldev/flexy/controlcenter/Layout$Placement;->h:I

    iput v0, v3, Ldev/flexy/controlcenter/Module;->h:I

    .line 2353
    invoke-interface {v5, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_25

    .line 2355
    :cond_55
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->pages:Ljava/util/List;

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2342
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_e

    .line 2357
    :cond_5e
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->pages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_70

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->pages:Ljava/util/List;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2358
    :cond_70
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->page:I

    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->pages:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->page:I

    .line 2359
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->computeSpots()V

    .line 2360
    return-void
.end method

.method private bumpSerial(I)V
    .registers 4

    .prologue
    const/4 v1, 0x1

    .line 1621
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->serial:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->serial:I

    .line 1622
    iput p1, p0, Ldev/flexy/controlcenter/CCView;->serialWhy:I

    .line 1623
    if-eqz p1, :cond_15

    if-eq p1, v1, :cond_15

    .line 1624
    iput-boolean v1, p0, Ldev/flexy/controlcenter/CCView;->serialUrgent:Z

    .line 1625
    iput p1, p0, Ldev/flexy/controlcenter/CCView;->urgentWhy:I

    .line 1626
    iput-boolean v1, p0, Ldev/flexy/controlcenter/CCView;->rowsUrgent:Z

    .line 1627
    iput p1, p0, Ldev/flexy/controlcenter/CCView;->rowsUrgentWhy:I

    .line 1629
    :cond_15
    return-void
.end method

.method private canGroup()Z
    .registers 4

    .prologue
    const/4 v0, 0x0

    .line 4756
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    if-eqz v1, :cond_d

    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    invoke-virtual {v1}, Ldev/flexy/controlcenter/Glass;->groupReady()Z

    move-result v1

    if-nez v1, :cond_e

    .line 4758
    :cond_d
    :goto_d
    return v0

    .line 4757
    :cond_e
    iget v1, p0, Ldev/flexy/controlcenter/CCView;->bdMode:I

    const/4 v2, 0x2

    if-eq v1, v2, :cond_18

    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->liveGlass()Z

    move-result v0

    goto :goto_d

    .line 4758
    :cond_18
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    invoke-virtual {v1}, Ldev/flexy/controlcenter/Glass;->hasBackdrop()Z

    move-result v1

    if-eqz v1, :cond_d

    iget v1, p0, Ldev/flexy/controlcenter/CCView;->liquidT:F

    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_d

    const/4 v0, 0x1

    goto :goto_d
.end method

.method private canPage(F)Z
    .registers 6

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 6553
    iget-object v2, p0, Ldev/flexy/controlcenter/CCView;->pages:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x2

    if-ge v2, v3, :cond_d

    move v0, v1

    .line 6555
    :cond_c
    :goto_c
    return v0

    .line 6554
    :cond_d
    const/4 v2, 0x0

    cmpl-float v2, p1, v2

    if-gtz v2, :cond_c

    .line 6555
    iget v2, p0, Ldev/flexy/controlcenter/CCView;->page:I

    if-gtz v2, :cond_c

    move v0, v1

    goto :goto_c
.end method

.method private canSwipe(FF)Z
    .registers 7

    .prologue
    const/4 v3, 0x0

    .line 6327
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v0

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v2, 0x3f99999a    # 1.2f

    mul-float/2addr v1, v2

    cmpl-float v0, v0, v1

    if-lez v0, :cond_40

    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->editing:Z

    if-nez v0, :cond_40

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->editProgress()F

    move-result v0

    cmpg-float v0, v0, v3

    if-gtz v0, :cond_40

    .line 6328
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->hasPanel()Z

    move-result v0

    if-nez v0, :cond_40

    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->longDone:Z

    if-nez v0, :cond_40

    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->closing:Z

    if-nez v0, :cond_40

    iget v0, p0, Ldev/flexy/controlcenter/CCView;->expansion:F

    const v1, 0x3f7d70a4    # 0.99f

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_40

    iget v0, p0, Ldev/flexy/controlcenter/CCView;->slide:F

    cmpg-float v0, v0, v3

    if-gtz v0, :cond_40

    sget v0, Ldev/flexy/controlcenter/ControlCenter;->splitState:I

    if-nez v0, :cond_40

    const/4 v0, 0x1

    .line 6327
    :goto_3f
    return v0

    .line 6328
    :cond_40
    const/4 v0, 0x0

    goto :goto_3f
.end method

.method private clearGesture()V
    .registers 5

    .prologue
    const/4 v3, 0x0

    const/4 v2, 0x0

    .line 6785
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->colTouch:Z

    if-eqz v0, :cond_21

    .line 6787
    iput-boolean v2, p0, Ldev/flexy/controlcenter/CCView;->colTouch:Z

    .line 6788
    iput v2, p0, Ldev/flexy/controlcenter/CCView;->colSwitches:I

    .line 6789
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->colEmpty:Z

    if-eqz v0, :cond_1e

    .line 6791
    iput-boolean v2, p0, Ldev/flexy/controlcenter/CCView;->colEmpty:Z

    .line 6792
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->pageZ:Ldev/flexy/controlcenter/Glass$Spring;

    const v1, 0x3f3851ec    # 0.72f

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 6793
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->pageZa:Ldev/flexy/controlcenter/Glass$Spring;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 6795
    :cond_1e
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    .line 6797
    :cond_21
    iput v2, p0, Ldev/flexy/controlcenter/CCView;->target:I

    .line 6798
    iput-object v3, p0, Ldev/flexy/controlcenter/CCView;->tModule:Ldev/flexy/controlcenter/Module;

    .line 6799
    iput-object v3, p0, Ldev/flexy/controlcenter/CCView;->tPart:Ljava/lang/String;

    .line 6800
    iput-object v3, p0, Ldev/flexy/controlcenter/CCView;->tPanel:Ldev/flexy/controlcenter/Panel;

    .line 6801
    iput-boolean v2, p0, Ldev/flexy/controlcenter/CCView;->dragging:Z

    .line 6802
    iput-boolean v2, p0, Ldev/flexy/controlcenter/CCView;->noDrag:Z

    .line 6803
    iput-boolean v2, p0, Ldev/flexy/controlcenter/CCView;->paging:Z

    .line 6804
    iput-boolean v2, p0, Ldev/flexy/controlcenter/CCView;->handover:Z

    .line 6805
    iput-boolean v2, p0, Ldev/flexy/controlcenter/CCView;->armed:Z

    .line 6806
    iput-boolean v2, p0, Ldev/flexy/controlcenter/CCView;->swipeTaken:Z

    .line 6809
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->velocity:Landroid/view/VelocityTracker;

    .line 6810
    iput-object v3, p0, Ldev/flexy/controlcenter/CCView;->velocity:Landroid/view/VelocityTracker;

    .line 6811
    if-eqz v0, :cond_3e

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    .line 6812
    :cond_3e
    return-void
.end method

.method private collapseIfSwipedUp(FF)V
    .registers 5

    .prologue
    .line 6539
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->page:I

    if-nez v0, :cond_29

    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->closing:Z

    if-nez v0, :cond_29

    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->editing:Z

    if-nez v0, :cond_29

    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->longDone:Z

    if-nez v0, :cond_29

    const/high16 v0, -0x3f400000    # -6.0f

    iget v1, p0, Ldev/flexy/controlcenter/CCView;->touchSlop:I

    int-to-float v1, v1

    mul-float/2addr v0, v1

    cmpg-float v0, p2, v0

    if-gez v0, :cond_29

    neg-float v0, p2

    .line 6540
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpl-float v0, v0, v1

    if-lez v0, :cond_29

    .line 6541
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->closing:Z

    .line 6542
    invoke-static {}, Ldev/flexy/controlcenter/Launch;->collapse()V

    .line 6544
    :cond_29
    return-void
.end method

.method private columnDown(FF)V
    .registers 9

    .prologue
    const/4 v3, 0x1

    const/4 v1, 0x0

    .line 6771
    move v0, v1

    move v2, v3

    .line 6772
    :goto_4
    iget-object v4, p0, Ldev/flexy/controlcenter/CCView;->colMag:[Ldev/flexy/controlcenter/Glass$Spring;

    array-length v4, v4

    if-ge v0, v4, :cond_21

    .line 6773
    iget-object v4, p0, Ldev/flexy/controlcenter/CCView;->colMag:[Ldev/flexy/controlcenter/Glass$Spring;

    aget-object v4, v4, v0

    iget v4, v4, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    const/high16 v5, 0x3f800000    # 1.0f

    sub-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const v5, 0x3c23d70a    # 0.01f

    cmpl-float v4, v4, v5

    if-lez v4, :cond_1e

    move v2, v1

    .line 6772
    :cond_1e
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 6775
    :cond_21
    if-eqz v2, :cond_29

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->colAct:Ldev/flexy/controlcenter/Glass$Spring;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 6776
    :cond_29
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Ldev/flexy/controlcenter/CCView;->colDownMs:J

    .line 6777
    iput-boolean v3, p0, Ldev/flexy/controlcenter/CCView;->colTouch:Z

    .line 6778
    iput p2, p0, Ldev/flexy/controlcenter/CCView;->colFingerY:F

    .line 6779
    iput p1, p0, Ldev/flexy/controlcenter/CCView;->colFingerX:F

    .line 6780
    iput p1, p0, Ldev/flexy/controlcenter/CCView;->colDownX:F

    .line 6781
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    .line 6782
    return-void
.end method

.method private columnMid()F
    .registers 4

    .prologue
    const/high16 v2, 0x40000000    # 2.0f

    .line 5093
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->tablet:Z

    if-eqz v0, :cond_11

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gridTop()F

    move-result v0

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gridBottom()F

    move-result v1

    add-float/2addr v0, v1

    div-float/2addr v0, v2

    .line 5094
    :goto_10
    return v0

    :cond_11
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v2

    goto :goto_10
.end method

.method private columnPage(I)V
    .registers 10

    .prologue
    const/4 v7, 0x4

    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 6737
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->pages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 6738
    iget-boolean v3, p0, Ldev/flexy/controlcenter/CCView;->colEmpty:Z

    if-eqz v3, :cond_4a

    move v3, v0

    .line 6740
    :goto_e
    if-lt p1, v0, :cond_4f

    .line 6743
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->colEmpty:Z

    if-nez v0, :cond_4d

    move v0, v2

    .line 6744
    :goto_15
    if-eqz v0, :cond_1a

    invoke-static {p0}, Ldev/flexy/controlcenter/PageTick;->tick(Landroid/view/View;)V

    .line 6745
    :cond_1a
    iput-boolean v2, p0, Ldev/flexy/controlcenter/CCView;->colEmpty:Z

    .line 6753
    :goto_1c
    if-eqz v0, :cond_46

    .line 6754
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->colSwitches:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->colSwitches:I

    .line 6758
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->colSwitches:I

    if-le v0, v2, :cond_46

    .line 6759
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->pageZ:Ldev/flexy/controlcenter/Glass$Spring;

    const v1, 0x3f3851ec    # 0.72f

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 6760
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->pageZa:Ldev/flexy/controlcenter/Glass$Spring;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 6761
    if-le p1, v3, :cond_7e

    const/high16 v0, 0x3f800000    # 1.0f

    .line 6762
    :goto_3a
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->pageDy:Ldev/flexy/controlcenter/Glass$Spring;

    neg-float v0, v0

    const/high16 v2, 0x41000000    # 8.0f

    mul-float/2addr v0, v2

    iget v2, p0, Ldev/flexy/controlcenter/CCView;->pt:F

    mul-float/2addr v0, v2

    invoke-virtual {v1, v0}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 6765
    :cond_46
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    .line 6766
    return-void

    .line 6738
    :cond_4a
    iget v3, p0, Ldev/flexy/controlcenter/CCView;->page:I

    goto :goto_e

    :cond_4d
    move v0, v1

    .line 6743
    goto :goto_15

    .line 6747
    :cond_4f
    iget-boolean v4, p0, Ldev/flexy/controlcenter/CCView;->colEmpty:Z

    .line 6748
    if-nez v4, :cond_6c

    iget v0, p0, Ldev/flexy/controlcenter/CCView;->page:I

    if-ne p1, v0, :cond_6c

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    iget v0, v0, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    int-to-float v5, p1

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->pageHeight()F

    move-result v6

    mul-float/2addr v5, v6

    sub-float/2addr v0, v5

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v5, 0x3f000000    # 0.5f

    cmpl-float v0, v0, v5

    if-lez v0, :cond_7c

    :cond_6c
    move v0, v2

    .line 6749
    :goto_6d
    iput-boolean v1, p0, Ldev/flexy/controlcenter/CCView;->colEmpty:Z

    .line 6750
    if-eqz v4, :cond_78

    iget v4, p0, Ldev/flexy/controlcenter/CCView;->page:I

    if-ne p1, v4, :cond_78

    invoke-static {p0}, Ldev/flexy/controlcenter/PageTick;->tick(Landroid/view/View;)V

    .line 6751
    :cond_78
    invoke-virtual {p0, p1, v1}, Ldev/flexy/controlcenter/CCView;->goToPage(IZ)V

    goto :goto_1c

    :cond_7c
    move v0, v1

    .line 6748
    goto :goto_6d

    .line 6761
    :cond_7e
    const/high16 v0, -0x40800000    # -1.0f

    goto :goto_3a
.end method

.method private computeSpots()V
    .registers 14

    .prologue
    const/4 v10, 0x0

    const/4 v9, 0x0

    .line 2368
    move v8, v9

    :goto_3
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->pages:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v8, v1, :cond_82

    .line 2369
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->pages:Ljava/util/List;

    invoke-interface {v1, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Ljava/util/List;

    .line 2372
    :try_start_14
    new-instance v12, Ljava/util/ArrayList;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v12, v1}, Ljava/util/ArrayList;-><init>(I)V

    move v11, v9

    .line 2373
    :goto_1e
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v1

    if-ge v11, v1, :cond_42

    .line 2374
    invoke-interface {v7, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v0, v1

    check-cast v0, Ldev/flexy/controlcenter/Module;

    move-object v6, v0

    .line 2375
    new-instance v1, Ldev/flexy/controlcenter/Layout$Placement;

    iget-object v2, v6, Ldev/flexy/controlcenter/Module;->id:Ljava/lang/String;

    iget v3, v6, Ldev/flexy/controlcenter/Module;->col:I

    iget v4, v6, Ldev/flexy/controlcenter/Module;->row:I

    iget v5, v6, Ldev/flexy/controlcenter/Module;->w:I

    iget v6, v6, Ldev/flexy/controlcenter/Module;->h:I

    invoke-direct/range {v1 .. v6}, Ldev/flexy/controlcenter/Layout$Placement;-><init>(Ljava/lang/String;IIII)V

    invoke-interface {v12, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2373
    add-int/lit8 v1, v11, 0x1

    move v11, v1

    goto :goto_1e

    .line 2377
    :cond_42
    invoke-static {v12}, Ldev/flexy/controlcenter/Layout;->landscape(Ljava/util/List;)[Ldev/flexy/controlcenter/Layout$Spot;
    :try_end_45
    .catch Ljava/lang/Throwable; {:try_start_14 .. :try_end_45} :catch_61

    move-result-object v1

    move-object v2, v1

    :goto_47
    move v3, v9

    .line 2381
    :goto_48
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v1

    if-ge v3, v1, :cond_7e

    .line 2382
    invoke-interface {v7, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/flexy/controlcenter/Module;

    .line 2383
    if-eqz v2, :cond_7c

    array-length v4, v2

    if-ge v3, v4, :cond_7c

    aget-object v4, v2, v3

    :goto_5b
    iput-object v4, v1, Ldev/flexy/controlcenter/Module;->spot:Ldev/flexy/controlcenter/Layout$Spot;

    .line 2381
    add-int/lit8 v1, v3, 0x1

    move v3, v1

    goto :goto_48

    .line 2378
    :catch_61
    move-exception v1

    .line 2379
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "landscape spots, page "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    add-int/lit8 v3, v8, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    move-object v2, v10

    goto :goto_47

    :cond_7c
    move-object v4, v10

    .line 2383
    goto :goto_5b

    .line 2368
    :cond_7e
    add-int/lit8 v1, v8, 0x1

    move v8, v1

    goto :goto_3

    .line 2389
    :cond_82
    return-void
.end method

.method private cut(Ljava/lang/CharSequence;Landroid/text/TextPaint;IFI)Ljava/lang/CharSequence;
    .registers 11

    .prologue
    .line 5644
    invoke-virtual {p2}, Landroid/text/TextPaint;->getTextSize()F

    move-result v1

    .line 5645
    invoke-virtual {p2}, Landroid/text/TextPaint;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v2

    .line 5646
    const/4 v0, 0x0

    :goto_9
    iget-object v3, p0, Ldev/flexy/controlcenter/CCView;->cuts:[Ldev/flexy/controlcenter/CCView$Cut;

    array-length v3, v3

    if-ge v0, v3, :cond_3a

    .line 5647
    iget-object v3, p0, Ldev/flexy/controlcenter/CCView;->cuts:[Ldev/flexy/controlcenter/CCView$Cut;

    aget-object v3, v3, v0

    .line 5648
    if-eqz v3, :cond_37

    iget v4, v3, Ldev/flexy/controlcenter/CCView$Cut;->maxWidth:I

    if-ne v4, p3, :cond_37

    iget v4, v3, Ldev/flexy/controlcenter/CCView$Cut;->size:F

    cmpl-float v4, v4, p4

    if-nez v4, :cond_37

    iget v4, v3, Ldev/flexy/controlcenter/CCView$Cut;->weight:I

    if-ne v4, p5, :cond_37

    iget v4, v3, Ldev/flexy/controlcenter/CCView$Cut;->sizePx:F

    cmpl-float v4, v4, v1

    if-nez v4, :cond_37

    iget-object v4, v3, Ldev/flexy/controlcenter/CCView$Cut;->face:Landroid/graphics/Typeface;

    if-ne v4, v2, :cond_37

    iget-object v4, v3, Ldev/flexy/controlcenter/CCView$Cut;->text:Ljava/lang/String;

    .line 5650
    invoke-static {v4, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_37

    .line 5651
    iget-object v0, v3, Ldev/flexy/controlcenter/CCView$Cut;->cut:Ljava/lang/CharSequence;

    .line 5665
    :goto_36
    return-object v0

    .line 5646
    :cond_37
    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    .line 5654
    :cond_3a
    new-instance v0, Ldev/flexy/controlcenter/CCView$Cut;

    const/4 v3, 0x0

    invoke-direct {v0, v3}, Ldev/flexy/controlcenter/CCView$Cut;-><init>(Ldev/flexy/controlcenter/CCView$1;)V

    .line 5655
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Ldev/flexy/controlcenter/CCView$Cut;->text:Ljava/lang/String;

    .line 5656
    iput p3, v0, Ldev/flexy/controlcenter/CCView$Cut;->maxWidth:I

    .line 5657
    iput p4, v0, Ldev/flexy/controlcenter/CCView$Cut;->size:F

    .line 5658
    iput v1, v0, Ldev/flexy/controlcenter/CCView$Cut;->sizePx:F

    .line 5659
    iput p5, v0, Ldev/flexy/controlcenter/CCView$Cut;->weight:I

    .line 5660
    iput-object v2, v0, Ldev/flexy/controlcenter/CCView$Cut;->face:Landroid/graphics/Typeface;

    .line 5661
    iget-object v1, v0, Ldev/flexy/controlcenter/CCView$Cut;->text:Ljava/lang/String;

    int-to-float v2, p3

    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v1, p2, v2, v3}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v1

    .line 5662
    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Ldev/flexy/controlcenter/CCView$Cut;->cut:Ljava/lang/CharSequence;

    .line 5663
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->cuts:[Ldev/flexy/controlcenter/CCView$Cut;

    iget v2, p0, Ldev/flexy/controlcenter/CCView;->cutNext:I

    aput-object v0, v1, v2

    .line 5664
    iget v1, p0, Ldev/flexy/controlcenter/CCView;->cutNext:I

    add-int/lit8 v1, v1, 0x1

    iget-object v2, p0, Ldev/flexy/controlcenter/CCView;->cuts:[Ldev/flexy/controlcenter/CCView$Cut;

    array-length v2, v2

    rem-int/2addr v1, v2

    iput v1, p0, Ldev/flexy/controlcenter/CCView;->cutNext:I

    .line 5665
    iget-object v0, v0, Ldev/flexy/controlcenter/CCView$Cut;->cut:Ljava/lang/CharSequence;

    goto :goto_36
.end method

.method private discardRows()V
    .registers 3

    .prologue
    const/4 v0, 0x0

    .line 4052
    iput-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->rowsValid:Z

    .line 4053
    const/high16 v1, -0x80000000

    iput v1, p0, Ldev/flexy/controlcenter/CCView;->rowRecSerial:I

    .line 4054
    :goto_7
    const/16 v1, 0xb

    if-ge v0, v1, :cond_1a

    .line 4055
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->rowNodes:[Landroid/graphics/RenderNode;

    aget-object v1, v1, v0

    .line 4056
    if-nez v1, :cond_14

    .line 4054
    :goto_11
    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    .line 4058
    :cond_14
    :try_start_14
    invoke-virtual {v1}, Landroid/graphics/RenderNode;->discardDisplayList()V
    :try_end_17
    .catch Ljava/lang/Throwable; {:try_start_14 .. :try_end_17} :catch_18

    goto :goto_11

    .line 4059
    :catch_18
    move-exception v1

    goto :goto_11

    .line 4062
    :cond_1a
    return-void
.end method

.method private down(Landroid/view/MotionEvent;FF)Z
    .registers 12

    .prologue
    const-wide/16 v6, 0x15e

    const/4 v3, 0x6

    const/4 v2, 0x4

    const/4 v5, 0x1

    .line 6112
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->topPanel()Ldev/flexy/controlcenter/Panel;

    move-result-object v0

    .line 6113
    if-eqz v0, :cond_2c

    .line 6114
    invoke-virtual {v0, p2, p3}, Ldev/flexy/controlcenter/Panel;->contains(FF)Z

    move-result v1

    if-eqz v1, :cond_1c

    .line 6115
    iput v5, p0, Ldev/flexy/controlcenter/CCView;->target:I

    .line 6116
    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->tPanel:Ldev/flexy/controlcenter/Panel;

    .line 6117
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->disallowShade()V

    .line 6118
    invoke-virtual {v0, p0, p1, p2, p3}, Ldev/flexy/controlcenter/Panel;->onTouch(Ldev/flexy/controlcenter/CCView;Landroid/view/MotionEvent;FF)V

    .line 6198
    :cond_1b
    :goto_1b
    return v5

    .line 6122
    :cond_1c
    const/4 v1, 0x7

    iput v1, p0, Ldev/flexy/controlcenter/CCView;->target:I

    .line 6123
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->disallowShade()V

    .line 6124
    invoke-virtual {v0}, Ldev/flexy/controlcenter/Panel;->closesOnOutsideTap()Z

    move-result v1

    if-eqz v1, :cond_1b

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/CCView;->close(Ldev/flexy/controlcenter/Panel;)V

    goto :goto_1b

    .line 6128
    :cond_2c
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->editing:Z

    if-eqz v0, :cond_60

    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->landscape:Z

    if-nez v0, :cond_60

    .line 6129
    invoke-static {p0, p1, p2, p3}, Ldev/flexy/controlcenter/FeatureEdit;->onTouch(Ldev/flexy/controlcenter/CCView;Landroid/view/MotionEvent;FF)Z

    move-result v0

    if-eqz v0, :cond_41

    .line 6130
    const/4 v0, 0x2

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->target:I

    .line 6131
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->disallowShade()V

    goto :goto_1b

    .line 6136
    :cond_41
    invoke-virtual {p0, p2, p3}, Ldev/flexy/controlcenter/CCView;->pageColumnAt(FF)I

    move-result v0

    .line 6137
    if-ltz v0, :cond_5d

    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->pages:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-gt v0, v1, :cond_5d

    .line 6138
    iput v3, p0, Ldev/flexy/controlcenter/CCView;->target:I

    .line 6139
    iput v0, p0, Ldev/flexy/controlcenter/CCView;->tPage:I

    .line 6140
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->disallowShade()V

    .line 6141
    invoke-static {p0}, Ldev/flexy/controlcenter/PageTick;->touch(Landroid/view/View;)V

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/CCView;->columnPage(I)V

    .line 6142
    invoke-direct {p0, p2, p3}, Ldev/flexy/controlcenter/CCView;->columnDown(FF)V

    goto :goto_1b

    .line 6145
    :cond_5d
    iput v2, p0, Ldev/flexy/controlcenter/CCView;->target:I

    goto :goto_1b

    .line 6148
    :cond_60
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->plusR:Landroid/graphics/RectF;

    invoke-static {v0, p2, p3}, Ldev/flexy/controlcenter/CCView;->inflate(Landroid/graphics/RectF;FF)Z

    move-result v0

    if-nez v0, :cond_70

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->powerR:Landroid/graphics/RectF;

    invoke-static {v0, p2, p3}, Ldev/flexy/controlcenter/CCView;->inflate(Landroid/graphics/RectF;FF)Z

    move-result v0

    if-eqz v0, :cond_99

    .line 6149
    :cond_70
    const/4 v0, 0x5

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->target:I

    .line 6150
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->powerR:Landroid/graphics/RectF;

    invoke-static {v0, p2, p3}, Ldev/flexy/controlcenter/CCView;->inflate(Landroid/graphics/RectF;FF)Z

    move-result v0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->tPower:Z

    .line 6151
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->tPower:Z

    if-eqz v0, :cond_96

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->powerPress:Ldev/flexy/controlcenter/Glass$Press;

    :goto_81
    invoke-virtual {v0, p2, p3}, Ldev/flexy/controlcenter/Glass$Press;->down(FF)V

    .line 6152
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->disallowShade()V

    .line 6155
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->tPower:Z

    if-eqz v0, :cond_92

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->longPress:Ljava/lang/Runnable;

    const-wide/16 v2, 0x44c

    invoke-virtual {p0, v0, v2, v3}, Ldev/flexy/controlcenter/CCView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 6156
    :cond_92
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    goto :goto_1b

    .line 6151
    :cond_96
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->plusPress:Ldev/flexy/controlcenter/Glass$Press;

    goto :goto_81

    .line 6161
    :cond_99
    invoke-virtual {p0, p2, p3}, Ldev/flexy/controlcenter/CCView;->moduleAt(FF)Ldev/flexy/controlcenter/Module;

    move-result-object v1

    .line 6162
    if-eqz v1, :cond_f2

    .line 6163
    const/4 v0, 0x3

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->target:I

    .line 6164
    iput-object v1, p0, Ldev/flexy/controlcenter/CCView;->tModule:Ldev/flexy/controlcenter/Module;

    .line 6165
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->page:I

    invoke-virtual {p0, v0, p3}, Ldev/flexy/controlcenter/CCView;->toPageY(IF)F

    move-result v2

    .line 6166
    invoke-virtual {v1, p2, v2}, Ldev/flexy/controlcenter/Module;->hit(FF)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->tPart:Ljava/lang/String;

    .line 6167
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->tPart:Ljava/lang/String;

    if-eqz v0, :cond_ea

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->tPart:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ldev/flexy/controlcenter/Module;->part(Ljava/lang/String;)Ldev/flexy/controlcenter/Module$Part;

    move-result-object v0

    .line 6168
    :goto_ba
    if-eqz v0, :cond_ec

    .line 6169
    iput-boolean v5, v0, Ldev/flexy/controlcenter/Module$Part;->down:Z

    .line 6170
    iget-object v0, v0, Ldev/flexy/controlcenter/Module$Part;->press:Ldev/flexy/controlcenter/Glass$Spring;

    const/high16 v2, 0x3f800000    # 1.0f

    const v3, 0x3e4ccccd    # 0.2f

    const v4, 0x3f4ccccd    # 0.8f

    invoke-virtual {v0, v2, v3, v4}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 6178
    :goto_cb
    invoke-virtual {v1}, Ldev/flexy/controlcenter/Module;->draggable()Z

    move-result v0

    if-nez v0, :cond_d5

    iget v0, p0, Ldev/flexy/controlcenter/CCView;->page:I

    if-lez v0, :cond_d8

    :cond_d5
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->disallowShade()V

    .line 6179
    :cond_d8
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->tPart:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ldev/flexy/controlcenter/Module;->longPressable(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_e5

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->longPress:Ljava/lang/Runnable;

    invoke-virtual {p0, v0, v6, v7}, Ldev/flexy/controlcenter/CCView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 6180
    :cond_e5
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    goto/16 :goto_1b

    .line 6167
    :cond_ea
    const/4 v0, 0x0

    goto :goto_ba

    .line 6172
    :cond_ec
    iget-object v0, v1, Ldev/flexy/controlcenter/Module;->press:Ldev/flexy/controlcenter/Glass$Press;

    invoke-virtual {v0, p2, v2}, Ldev/flexy/controlcenter/Glass$Press;->down(FF)V

    goto :goto_cb

    .line 6183
    :cond_f2
    invoke-virtual {p0, p2, p3}, Ldev/flexy/controlcenter/CCView;->pageColumnAt(FF)I

    move-result v0

    .line 6184
    if-ltz v0, :cond_10f

    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->pages:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_10f

    .line 6185
    iput v3, p0, Ldev/flexy/controlcenter/CCView;->target:I

    .line 6186
    iput v0, p0, Ldev/flexy/controlcenter/CCView;->tPage:I

    .line 6187
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->disallowShade()V

    .line 6188
    invoke-static {p0}, Ldev/flexy/controlcenter/PageTick;->touch(Landroid/view/View;)V

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/CCView;->columnPage(I)V

    .line 6189
    invoke-direct {p0, p2, p3}, Ldev/flexy/controlcenter/CCView;->columnDown(FF)V

    goto/16 :goto_1b

    .line 6192
    :cond_10f
    iput v2, p0, Ldev/flexy/controlcenter/CCView;->target:I

    .line 6194
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->page:I

    if-lez v0, :cond_127

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x42400000    # 48.0f

    iget v2, p0, Ldev/flexy/controlcenter/CCView;->density:F

    mul-float/2addr v1, v2

    sub-float/2addr v0, v1

    cmpg-float v0, p3, v0

    if-gez v0, :cond_127

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->disallowShade()V

    .line 6197
    :cond_127
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->landscape:Z

    if-nez v0, :cond_1b

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->longPress:Ljava/lang/Runnable;

    invoke-virtual {p0, v0, v6, v7}, Ldev/flexy/controlcenter/CCView;->postDelayed(Ljava/lang/Runnable;J)Z

    goto/16 :goto_1b
.end method

.method private static dragsAlong(Ldev/flexy/controlcenter/Module;FF)Z
    .registers 5

    .prologue
    .line 6312
    :try_start_0
    invoke-virtual {p0, p1, p2}, Ldev/flexy/controlcenter/Module;->dragsAlong(FF)Z
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3} :catch_5

    move-result v0

    .line 6315
    :goto_4
    return v0

    .line 6313
    :catch_5
    move-exception v0

    .line 6314
    const-string v1, "module dragsAlong"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Features;->failed(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 6315
    const/4 v0, 0x1

    goto :goto_4
.end method

.method private drawChromeButton(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ldev/flexy/controlcenter/Glass$Press;Ljava/lang/String;F)V
    .registers 14

    .prologue
    invoke-static {p4}, Ldev/flexy/controlcenter/LaunchPowerOff;->skipChrome(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :chrome_go

    return-void

    :chrome_go
    .line 5006
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->tmp:Landroid/graphics/RectF;

    iget v1, p0, Ldev/flexy/controlcenter/CCView;->pt:F

    iget-object v2, p0, Ldev/flexy/controlcenter/CCView;->xf:[F

    invoke-virtual {p3, p2, v0, v1, v2}, Ldev/flexy/controlcenter/Glass$Press;->apply(Landroid/graphics/RectF;Landroid/graphics/RectF;F[F)V

    .line 5007
    sget-object v2, Ldev/flexy/controlcenter/CCView;->LOOK_CHROME:Ldev/flexy/controlcenter/Glass$Look;

    iget-object v3, p0, Ldev/flexy/controlcenter/CCView;->tmp:Landroid/graphics/RectF;

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->tmp:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float v4, v0, v1

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move v6, p5

    move-object v7, p3

    invoke-virtual/range {v0 .. v7}, Ldev/flexy/controlcenter/CCView;->glass(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FZFLdev/flexy/controlcenter/Glass$Press;)V

    .line 5008
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->tmp:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->tmp:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    const/high16 v5, 0x41980000    # 19.0f

    const/4 v0, -0x1

    invoke-static {v0, p5}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v6

    move-object v0, p0

    move-object v1, p1

    move-object v2, p4

    invoke-virtual/range {v0 .. v6}, Ldev/flexy/controlcenter/CCView;->glyphFitPt(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 5009
    return-void
.end method

.method private drawContent(Landroid/graphics/Canvas;FFFFFJF)Z
    .registers 49

    .prologue
    .line 4212
    const/4 v8, 0x0

    .line 4214
    move-object/from16 v0, p0

    iget-boolean v6, v0, Ldev/flexy/controlcenter/CCView;->landscape:Z

    if-nez v6, :cond_222

    move-object/from16 v0, p0

    iget-boolean v6, v0, Ldev/flexy/controlcenter/CCView;->editing:Z

    if-nez v6, :cond_16

    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->editProgress()F

    move-result v6

    const/4 v7, 0x0

    cmpl-float v6, v6, v7

    if-lez v6, :cond_222

    :cond_16
    const/4 v6, 0x1

    move/from16 v16, v6

    .line 4215
    :goto_19
    const/high16 v6, 0x3f800000    # 1.0f

    sub-float v6, v6, p9

    mul-float v30, p2, v6

    .line 4216
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->pageHeight()F

    move-result v31

    .line 4219
    move-object/from16 v0, p0

    iget-object v6, v0, Ldev/flexy/controlcenter/CCView;->pages:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    add-int/lit8 v6, v6, -0x1

    int-to-float v6, v6

    mul-float v7, v6, v31

    .line 4220
    move-object/from16 v0, p0

    iget-object v6, v0, Ldev/flexy/controlcenter/CCView;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    iget v6, v6, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    const/4 v9, 0x0

    cmpg-float v6, v6, v9

    if-gez v6, :cond_227

    move-object/from16 v0, p0

    iget-object v6, v0, Ldev/flexy/controlcenter/CCView;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    iget v6, v6, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    neg-float v6, v6

    move/from16 v17, v6

    .line 4221
    :goto_44
    move-object/from16 v0, p0

    iget-object v6, v0, Ldev/flexy/controlcenter/CCView;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    iget v6, v6, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    cmpl-float v6, v6, v7

    if-lez v6, :cond_22c

    move-object/from16 v0, p0

    iget-object v6, v0, Ldev/flexy/controlcenter/CCView;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    iget v6, v6, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    sub-float/2addr v6, v7

    move/from16 v18, v6

    .line 4222
    :goto_57
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->gridTop()F

    move-result v32

    .line 4223
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->gridRows()I

    move-result v6

    .line 4224
    const/high16 v7, 0x3f800000    # 1.0f

    int-to-float v9, v6

    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->u()F

    move-result v10

    mul-float/2addr v9, v10

    add-int/lit8 v6, v6, -0x1

    int-to-float v6, v6

    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->gap()F

    move-result v10

    mul-float/2addr v6, v10

    add-float/2addr v6, v9

    invoke-static {v7, v6}, Ljava/lang/Math;->max(FF)F

    move-result v33

    .line 4225
    const/4 v6, 0x0

    move-object/from16 v0, p0

    iput v6, v0, Ldev/flexy/controlcenter/CCView;->groupsUsed:I

    .line 4229
    move-object/from16 v0, p0

    iget-object v0, v0, Ldev/flexy/controlcenter/CCView;->rowCanvas:[Landroid/graphics/Canvas;

    move-object/from16 v34, v0

    .line 4231
    move-object/from16 v0, p0

    iget-object v6, v0, Ldev/flexy/controlcenter/CCView;->pageZ:Ldev/flexy/controlcenter/Glass$Spring;

    iget v0, v6, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    move/from16 v28, v0

    .line 4232
    move-object/from16 v0, p0

    iget-object v6, v0, Ldev/flexy/controlcenter/CCView;->pageZa:Ldev/flexy/controlcenter/Glass$Spring;

    iget v6, v6, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    invoke-static {v6}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v35

    .line 4234
    move-object/from16 v0, p0

    iget-object v6, v0, Ldev/flexy/controlcenter/CCView;->pageDy:Ldev/flexy/controlcenter/Glass$Spring;

    iget v0, v6, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    move/from16 v27, v0

    .line 4235
    const/high16 v6, 0x3f800000    # 1.0f

    sub-float v6, v28, v6

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    const v7, 0x3a03126f    # 5.0E-4f

    cmpl-float v6, v6, v7

    if-gtz v6, :cond_ba

    const v6, 0x3f7fbe77    # 0.999f

    cmpg-float v6, v35, v6

    if-ltz v6, :cond_ba

    invoke-static/range {v27 .. v27}, Ljava/lang/Math;->abs(F)F

    move-result v6

    const v7, 0x3d4ccccd    # 0.05f

    cmpl-float v6, v6, v7

    if-lez v6, :cond_231

    :cond_ba
    const/4 v6, 0x1

    move/from16 v19, v6

    .line 4239
    :goto_bd
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->getWidth()I

    move-result v6

    int-to-float v6, v6

    const/high16 v7, 0x40000000    # 2.0f

    div-float v7, v6, v7

    .line 4240
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->getHeight()I

    move-result v6

    int-to-float v6, v6

    const/high16 v9, 0x40000000    # 2.0f

    div-float/2addr v6, v9

    .line 4241
    move-object/from16 v0, p0

    iget-boolean v9, v0, Ldev/flexy/controlcenter/CCView;->tablet:Z

    if-eqz v9, :cond_4f5

    .line 4243
    const v6, 0x43448000    # 196.5f

    move-object/from16 v0, p0

    invoke-virtual {v0, v6}, Ldev/flexy/controlcenter/CCView;->sx(F)F

    move-result v7

    .line 4244
    move-object/from16 v0, p0

    iget v6, v0, Ldev/flexy/controlcenter/CCView;->frameH:F

    move-object/from16 v0, p0

    iget v9, v0, Ldev/flexy/controlcenter/CCView;->pt:F

    div-float/2addr v6, v9

    const/high16 v9, 0x40000000    # 2.0f

    div-float/2addr v6, v9

    move-object/from16 v0, p0

    invoke-virtual {v0, v6}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v6

    move/from16 v20, v6

    move/from16 v21, v7

    .line 4248
    :goto_f3
    const/high16 v6, 0x3f800000    # 1.0f

    const v7, 0x3e8ccccd    # 0.275f

    move-object/from16 v0, p0

    iget-object v9, v0, Ldev/flexy/controlcenter/CCView;->colDim:Ldev/flexy/controlcenter/Glass$Spring;

    iget v9, v9, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    invoke-static {v9}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v9

    mul-float/2addr v7, v9

    sub-float/2addr v6, v7

    mul-float v29, v30, v6

    .line 4250
    if-eqz v16, :cond_4f2

    move-object/from16 v0, p0

    iget-boolean v6, v0, Ldev/flexy/controlcenter/CCView;->editing:Z

    if-eqz v6, :cond_4f2

    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->shown()Z

    move-result v6

    if-eqz v6, :cond_4f2

    const/4 v6, 0x1

    .line 4251
    :goto_115
    const/4 v7, 0x0

    move/from16 v22, v7

    move v8, v6

    :goto_119
    move-object/from16 v0, p0

    iget-object v6, v0, Ldev/flexy/controlcenter/CCView;->pages:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    move/from16 v0, v22

    if-ge v0, v6, :cond_12b

    .line 4253
    move-object/from16 v0, p0

    iget-boolean v6, v0, Ldev/flexy/controlcenter/CCView;->colEmpty:Z

    if-eqz v6, :cond_236

    .line 4373
    :cond_12b
    move-object/from16 v0, p0

    move/from16 v1, p3

    move/from16 v2, p3

    move/from16 v3, p4

    move/from16 v4, p5

    invoke-direct {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/CCView;->setGlassTransform(FFFF)V

    .line 4374
    move-object/from16 v0, p0

    iget-object v6, v0, Ldev/flexy/controlcenter/CCView;->plusPress:Ldev/flexy/controlcenter/Glass$Press;

    move-wide/from16 v0, p7

    invoke-virtual {v6, v0, v1}, Ldev/flexy/controlcenter/Glass$Press;->step(J)Z

    move-result v6

    or-int/2addr v6, v8

    .line 4375
    move-object/from16 v0, p0

    iget-object v7, v0, Ldev/flexy/controlcenter/CCView;->powerPress:Ldev/flexy/controlcenter/Glass$Press;

    move-wide/from16 v0, p7

    invoke-virtual {v7, v0, v1}, Ldev/flexy/controlcenter/Glass$Press;->step(J)Z

    move-result v7

    or-int/2addr v6, v7

    .line 4376
    move-object/from16 v0, p0

    move-wide/from16 v1, p7

    invoke-direct {v0, v1, v2}, Ldev/flexy/controlcenter/CCView;->stepPageColumn(J)Z

    move-result v7

    or-int v12, v6, v7

    .line 4379
    const/high16 v6, 0x3f800000    # 1.0f

    move-object/from16 v0, p0

    iget-object v7, v0, Ldev/flexy/controlcenter/CCView;->colOv:Ldev/flexy/controlcenter/Glass$Spring;

    iget v7, v7, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    invoke-static {v7}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v7

    sub-float/2addr v6, v7

    .line 4380
    const/high16 v7, 0x3f800000    # 1.0f

    move-object/from16 v0, p0

    iget-object v8, v0, Ldev/flexy/controlcenter/CCView;->editChrome:Ldev/flexy/controlcenter/Glass$Spring;

    iget v8, v8, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    invoke-static {v8}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v8

    sub-float/2addr v7, v8

    mul-float v7, v7, v30

    mul-float v11, v7, v6

    .line 4381
    const/high16 v7, 0x3f800000    # 1.0f

    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->editProgress()F

    move-result v8

    sub-float/2addr v7, v8

    mul-float v7, v7, v30

    mul-float v13, v7, v6

    # 3.60: the top row gives way to the state caption (Caption)
    invoke-static {}, Ldev/flexy/controlcenter/Caption;->header()F

    move-result v7

    mul-float/2addr v11, v7

    mul-float/2addr v13, v7

    .line 4382
    const v6, 0x3a83126f    # 0.001f

    cmpl-float v6, v11, v6

    if-lez v6, :cond_1b0

    move-object/from16 v0, p0

    iget-boolean v6, v0, Ldev/flexy/controlcenter/CCView;->landscape:Z

    if-nez v6, :cond_1b0

    .line 4383
    move-object/from16 v0, p0

    iget-object v8, v0, Ldev/flexy/controlcenter/CCView;->plusR:Landroid/graphics/RectF;

    move-object/from16 v0, p0

    iget-object v9, v0, Ldev/flexy/controlcenter/CCView;->plusPress:Ldev/flexy/controlcenter/Glass$Press;

    const-string v10, "plus"

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    invoke-direct/range {v6 .. v11}, Ldev/flexy/controlcenter/CCView;->drawChromeButton(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ldev/flexy/controlcenter/Glass$Press;Ljava/lang/String;F)V

    .line 4384
    move-object/from16 v0, p0

    iget-object v8, v0, Ldev/flexy/controlcenter/CCView;->powerR:Landroid/graphics/RectF;

    move-object/from16 v0, p0

    iget-object v9, v0, Ldev/flexy/controlcenter/CCView;->powerPress:Ldev/flexy/controlcenter/Glass$Press;

    const-string v10, "power"

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    invoke-direct/range {v6 .. v11}, Ldev/flexy/controlcenter/CCView;->drawChromeButton(Landroid/graphics/Canvas;Landroid/graphics/RectF;Ldev/flexy/controlcenter/Glass$Press;Ljava/lang/String;F)V

    # 3.33: the privacy item (the app using the camera, microphone or location) between the buttons
    # 3.34: on the status row's layer (9) when the rows are layers, so it moves with the content, not with the buttons
    move-object v8, v7

    if-eqz v34, :cond_privacy_canvas

    const/16 v9, 0x9

    aget-object v9, v34, v9

    if-eqz v9, :cond_privacy_canvas

    move-object v8, v9

    :cond_privacy_canvas
    invoke-static {v6, v8, v11}, Ldev/flexy/controlcenter/Privacy;->drawRow(Ldev/flexy/controlcenter/CCView;Landroid/graphics/Canvas;F)V

    .line 4386
    :cond_1b0
    const v6, 0x3a83126f    # 0.001f

    cmpl-float v6, v13, v6

    if-lez v6, :cond_1ed

    .line 4388
    if-eqz v34, :cond_4c0

    const/16 v6, 0x9

    aget-object v6, v34, v6

    move-object v8, v6

    .line 4389
    :goto_1be
    if-eqz v34, :cond_4c4

    const/16 v6, 0xa

    aget-object v6, v34, v6

    move-object v7, v6

    .line 4390
    :goto_1c5
    if-eqz v16, :cond_4c8

    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->gridTop()F

    move-result v6

    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->gridRestTop()F

    move-result v9

    sub-float/2addr v6, v9

    .line 4391
    :goto_1d0
    const/4 v9, 0x0

    cmpl-float v9, v6, v9

    if-eqz v9, :cond_4d2

    .line 4392
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v7

    .line 4394
    const/4 v8, 0x0

    :try_start_1da
    move-object/from16 v0, p1

    invoke-virtual {v0, v8, v6}, Landroid/graphics/Canvas;->translate(FF)V

    .line 4395
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p1

    invoke-direct {v0, v1, v2, v13}, Ldev/flexy/controlcenter/CCView;->drawStatusRow(Landroid/graphics/Canvas;Landroid/graphics/Canvas;F)V
    :try_end_1e8
    .catchall {:try_start_1da .. :try_end_1e8} :catchall_4cb

    .line 4397
    move-object/from16 v0, p1

    invoke-virtual {v0, v7}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 4404
    :cond_1ed
    :goto_1ed
    # 3.60: the state caption on the status row's line (Caption)
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, v34

    move/from16 v6, v30

    invoke-static {v0, v1, v2, v6}, Ldev/flexy/controlcenter/Caption;->draw(Ldev/flexy/controlcenter/CCView;Landroid/graphics/Canvas;[Landroid/graphics/Canvas;F)V

    const v6, 0x3a83126f    # 0.001f

    cmpl-float v6, v30, v6

    if-lez v6, :cond_207

    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->pageColumnShown()Z

    move-result v6

    if-eqz v6, :cond_207

    if-nez v34, :cond_207

    .line 4405
    const/high16 v6, 0x3f800000    # 1.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, v30

    invoke-direct {v0, v1, v2, v6}, Ldev/flexy/controlcenter/CCView;->drawPageColumn(Landroid/graphics/Canvas;FF)V

    .line 4407
    :cond_207
    if-eqz v16, :cond_216

    .line 4409
    :try_start_209
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->editProgress()F

    move-result v6

    mul-float v6, v6, p2

    move-object/from16 v0, p1

    move-object/from16 v1, p0

    invoke-static {v0, v1, v6}, Ldev/flexy/controlcenter/FeatureEdit;->drawOverlayTop(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    :try_end_216
    .catch Ljava/lang/Throwable; {:try_start_209 .. :try_end_216} :catch_4d9

    .line 4414
    :cond_216
    :goto_216
    const/high16 v6, 0x3f800000    # 1.0f

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object/from16 v0, p0

    invoke-direct {v0, v6, v7, v8, v9}, Ldev/flexy/controlcenter/CCView;->setGlassTransform(FFFF)V

    .line 4415
    return v12

    .line 4214
    :cond_222
    const/4 v6, 0x0

    move/from16 v16, v6

    goto/16 :goto_19

    .line 4220
    :cond_227
    const/4 v6, 0x0

    move/from16 v17, v6

    goto/16 :goto_44

    .line 4221
    :cond_22c
    const/4 v6, 0x0

    move/from16 v18, v6

    goto/16 :goto_57

    .line 4235
    :cond_231
    const/4 v6, 0x0

    move/from16 v19, v6

    goto/16 :goto_bd

    .line 4254
    :cond_236
    move-object/from16 v0, p0

    move/from16 v1, v22

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/CCView;->pageOffset(I)F

    move-result v13

    .line 4255
    move/from16 v0, v31

    neg-float v6, v0

    cmpg-float v6, v13, v6

    if-lez v6, :cond_4e1

    cmpl-float v6, v13, v31

    if-ltz v6, :cond_251

    move v7, v8

    .line 4251
    :goto_24a
    add-int/lit8 v6, v22, 0x1

    move/from16 v22, v6

    move v8, v7

    goto/16 :goto_119

    .line 4256
    :cond_251
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v36

    .line 4257
    const/4 v6, 0x0

    move-object/from16 v0, p1

    invoke-virtual {v0, v6, v13}, Landroid/graphics/Canvas;->translate(FF)V

    .line 4258
    const/high16 v9, 0x3f800000    # 1.0f

    .line 4259
    const/4 v6, 0x0

    .line 4261
    if-eqz v19, :cond_4ec

    invoke-static {v13}, Ljava/lang/Math;->abs(F)F

    move-result v7

    const/high16 v10, 0x3f000000    # 0.5f

    cmpg-float v7, v7, v10

    if-gez v7, :cond_4ec

    .line 4264
    mul-float v10, v29, v35

    .line 4265
    const/high16 v6, 0x3f800000    # 1.0f

    sub-float v6, v6, v28

    mul-float v6, v6, v21

    const/high16 v7, 0x3f800000    # 1.0f

    sub-float v7, v7, v28

    mul-float v7, v7, v20

    add-float v7, v7, v27

    move-object/from16 v0, p1

    invoke-virtual {v0, v6, v7}, Landroid/graphics/Canvas;->translate(FF)V

    .line 4266
    move-object/from16 v0, p1

    move/from16 v1, v28

    move/from16 v2, v28

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Canvas;->scale(FF)V

    move/from16 v7, v27

    move/from16 v12, v28

    .line 4268
    :goto_28c
    if-eqz v34, :cond_2c8

    .line 4269
    const/4 v6, 0x0

    :goto_28f
    const/16 v9, 0x8

    if-ge v6, v9, :cond_2c8

    .line 4270
    move-object/from16 v0, p0

    iget-object v9, v0, Ldev/flexy/controlcenter/CCView;->rowSave:[I

    aget-object v11, v34, v6

    invoke-virtual {v11}, Landroid/graphics/Canvas;->save()I

    move-result v11

    aput v11, v9, v6

    .line 4271
    aget-object v9, v34, v6

    const/4 v11, 0x0

    invoke-virtual {v9, v11, v13}, Landroid/graphics/Canvas;->translate(FF)V

    .line 4272
    const/high16 v9, 0x3f800000    # 1.0f

    cmpl-float v9, v12, v9

    if-nez v9, :cond_2b0

    const/4 v9, 0x0

    cmpl-float v9, v7, v9

    if-eqz v9, :cond_2c5

    .line 4273
    :cond_2b0
    aget-object v9, v34, v6

    const/high16 v11, 0x3f800000    # 1.0f

    sub-float/2addr v11, v12

    mul-float v11, v11, v21

    const/high16 v14, 0x3f800000    # 1.0f

    sub-float/2addr v14, v12

    mul-float v14, v14, v20

    add-float/2addr v14, v7

    invoke-virtual {v9, v11, v14}, Landroid/graphics/Canvas;->translate(FF)V

    .line 4274
    aget-object v9, v34, v6

    invoke-virtual {v9, v12, v12}, Landroid/graphics/Canvas;->scale(FF)V

    .line 4269
    :cond_2c5
    add-int/lit8 v6, v6, 0x1

    goto :goto_28f

    .line 4278
    :cond_2c8
    move-object/from16 v6, p0

    move-object/from16 v9, p1

    move-object/from16 v14, v34

    invoke-static {v6, v9, v14}, Ldev/flexy/controlcenter/PageFlex;->page(Ldev/flexy/controlcenter/CCView;Landroid/graphics/Canvas;[Landroid/graphics/Canvas;)V

    mul-float v6, p3, v21

    const/high16 v9, 0x3f800000    # 1.0f

    sub-float/2addr v9, v12

    mul-float v14, v6, v9

    .line 4279
    const/high16 v6, 0x3f800000    # 1.0f

    sub-float/2addr v6, v12

    mul-float v6, v6, v20

    add-float/2addr v6, v7

    mul-float v15, p3, v6

    .line 4280
    mul-float v6, p3, v12

    mul-float v7, p3, v12

    add-float v9, p4, v14

    mul-float v11, p3, v13

    add-float v11, v11, p5

    add-float/2addr v11, v15

    move-object/from16 v0, p0

    invoke-static {v0, v6, v9}, Ldev/flexy/controlcenter/PageFlex;->gx(Ldev/flexy/controlcenter/CCView;FF)F

    move-result v9

    invoke-static {v0, v7, v11}, Ldev/flexy/controlcenter/PageFlex;->gy(Ldev/flexy/controlcenter/CCView;FF)F

    move-result v11

    invoke-static {v6}, Ldev/flexy/controlcenter/PageFlex;->sx(F)F

    move-result v6

    invoke-static {v7}, Ldev/flexy/controlcenter/PageFlex;->sy(F)F

    move-result v7

    invoke-direct {v0, v6, v7, v9, v11}, Ldev/flexy/controlcenter/CCView;->setGlassTransform(FFFF)V

    .line 4281
    if-eqz v16, :cond_2f7

    .line 4283
    :try_start_2e9
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->editProgress()F

    move-result v6

    mul-float/2addr v6, v10

    move-object/from16 v0, p1

    move-object/from16 v1, p0

    move/from16 v2, v22

    invoke-static {v0, v1, v2, v6}, Ldev/flexy/controlcenter/FeatureEdit;->drawUnderlay(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;IF)V
    :try_end_2f7
    .catch Ljava/lang/Throwable; {:try_start_2e9 .. :try_end_2f7} :catch_35b

    .line 4288
    :cond_2f7
    :goto_2f7
    move-object/from16 v0, p0

    iget-object v6, v0, Ldev/flexy/controlcenter/CCView;->pages:Ljava/util/List;

    move/from16 v0, v22

    invoke-interface {v6, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    .line 4289
    const/4 v11, 0x0

    .line 4290
    const/4 v7, 0x0

    move v9, v7

    :goto_306
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v7

    if-ge v9, v7, :cond_4e8

    .line 4291
    invoke-interface {v6, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ldev/flexy/controlcenter/Module;

    .line 4292
    iget v0, v7, Ldev/flexy/controlcenter/Module;->editScale:F

    move/from16 v23, v0

    const v24, 0x3f8020c5    # 1.001f

    cmpl-float v23, v23, v24

    if-lez v23, :cond_362

    move-object/from16 v23, v7

    .line 4302
    :goto_31f
    # 3.65: a held slider (or pressed tile) is drawn over its neighbours
    move-object/from16 v7, v23

    invoke-static {v6, v7}, Ldev/flexy/controlcenter/TileAnim;->top(Ljava/util/List;Ldev/flexy/controlcenter/Module;)Ldev/flexy/controlcenter/Module;

    move-result-object v7

    move-object/from16 v23, v7

    mul-float v7, p3, v12

    move-object/from16 v0, p0

    iput v7, v0, Ldev/flexy/controlcenter/CCView;->joinBaseK:F

    .line 4303
    add-float v7, p4, v14

    move-object/from16 v0, p0

    iput v7, v0, Ldev/flexy/controlcenter/CCView;->joinBaseTx:F

    .line 4304
    mul-float v7, p3, v13

    add-float v7, v7, p5

    add-float/2addr v7, v15

    move-object/from16 v0, p0

    iput v7, v0, Ldev/flexy/controlcenter/CCView;->joinBaseTy:F

    .line 4305
    const/4 v7, 0x1

    move-object/from16 v0, p0

    iput-boolean v7, v0, Ldev/flexy/controlcenter/CCView;->joinMeasure:Z

    .line 4307
    const/4 v7, 0x0

    move/from16 v25, v7

    move/from16 v24, v8

    :goto_33e
    :try_start_33e
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v7

    move/from16 v0, v25

    if-ge v0, v7, :cond_382

    .line 4308
    move/from16 v0, v25

    invoke-interface {v6, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ldev/flexy/controlcenter/Module;
    :try_end_34e
    .catchall {:try_start_33e .. :try_end_34e} :catchall_3d9

    .line 4309
    move-object/from16 v0, v23

    if-ne v9, v0, :cond_366

    move/from16 v7, v24

    .line 4307
    :goto_354
    add-int/lit8 v8, v25, 0x1

    move/from16 v25, v8

    move/from16 v24, v7

    goto :goto_33e

    .line 4284
    :catch_35b
    move-exception v6

    .line 4285
    const-string v7, "edit underlay"

    invoke-static {v7, v6}, Ldev/flexy/controlcenter/Features;->failed(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_2f7

    .line 4290
    :cond_362
    add-int/lit8 v7, v9, 0x1

    move v9, v7

    goto :goto_306

    .line 4311
    :cond_366
    :try_start_366
    move/from16 v0, v17

    move/from16 v1, v18

    move/from16 v2, v32

    move/from16 v3, v33

    invoke-static {v9, v0, v1, v2, v3}, Ldev/flexy/controlcenter/CCView;->band(Ldev/flexy/controlcenter/Module;FFFF)F

    move-result v14

    const/4 v15, 0x0

    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move/from16 v11, p6

    move-wide/from16 v12, p7

    .line 4310
    invoke-direct/range {v7 .. v15}, Ldev/flexy/controlcenter/CCView;->drawModule(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Module;FFJFZ)Z

    move-result v7

    or-int v7, v7, v24

    goto :goto_354

    .line 4313
    :cond_382
    if-eqz v23, :cond_3a3

    .line 4315
    move-object/from16 v0, v23

    move/from16 v1, v17

    move/from16 v2, v18

    move/from16 v3, v32

    move/from16 v4, v33

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/CCView;->band(Ldev/flexy/controlcenter/Module;FFFF)F

    move-result v14

    const/4 v15, 0x0

    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move-object/from16 v9, v23

    move/from16 v11, p6

    move-wide/from16 v12, p7

    .line 4314
    invoke-direct/range {v7 .. v15}, Ldev/flexy/controlcenter/CCView;->drawModule(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Module;FFJFZ)Z
    :try_end_3a0
    .catchall {:try_start_366 .. :try_end_3a0} :catchall_3d9

    move-result v7

    or-int v24, v24, v7

    .line 4318
    :cond_3a3
    const/4 v7, 0x0

    move-object/from16 v0, p0

    iput-boolean v7, v0, Ldev/flexy/controlcenter/CCView;->joinMeasure:Z

    .line 4320
    move-object/from16 v0, p0

    iget v0, v0, Ldev/flexy/controlcenter/CCView;->groupsUsed:I

    move/from16 v26, v0

    .line 4323
    if-nez v34, :cond_3b7

    :try_start_3b0
    move-object/from16 v0, p0

    move-object/from16 v1, v23

    invoke-direct {v0, v6, v1}, Ldev/flexy/controlcenter/CCView;->findJoins(Ljava/util/List;Ldev/flexy/controlcenter/Module;)V
    :try_end_3b7
    .catch Ljava/lang/Throwable; {:try_start_3b0 .. :try_end_3b7} :catch_3e0

    .line 4330
    :cond_3b7
    move-object/from16 v0, p0

    iget v0, v0, Ldev/flexy/controlcenter/CCView;->groupsUsed:I

    move/from16 v37, v0

    .line 4331
    const/4 v7, 0x0

    move/from16 v25, v7

    :goto_3c0
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v7

    move/from16 v0, v25

    if-ge v0, v7, :cond_42e

    .line 4332
    move/from16 v0, v25

    invoke-interface {v6, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ldev/flexy/controlcenter/Module;

    .line 4334
    move-object/from16 v0, v23

    if-ne v9, v0, :cond_401

    .line 4331
    :goto_3d4
    add-int/lit8 v7, v25, 0x1

    move/from16 v25, v7

    goto :goto_3c0

    .line 4318
    :catchall_3d9
    move-exception v6

    const/4 v7, 0x0

    move-object/from16 v0, p0

    iput-boolean v7, v0, Ldev/flexy/controlcenter/CCView;->joinMeasure:Z

    .line 4319
    throw v6

    .line 4324
    :catch_3e0
    move-exception v7

    .line 4326
    const-string v8, "joins"

    invoke-static {v8, v7}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 4327
    move/from16 v0, v26

    move-object/from16 v1, p0

    iput v0, v1, Ldev/flexy/controlcenter/CCView;->groupsUsed:I

    .line 4328
    const/4 v7, 0x0

    move v8, v7

    :goto_3ee
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v7

    if-ge v8, v7, :cond_3b7

    invoke-interface {v6, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ldev/flexy/controlcenter/Module;

    const/4 v9, -0x1

    iput v9, v7, Ldev/flexy/controlcenter/Module;->joinGroup:I

    add-int/lit8 v7, v8, 0x1

    move v8, v7

    goto :goto_3ee

    .line 4335
    :cond_401
    iget v7, v9, Ldev/flexy/controlcenter/Module;->joinGroup:I

    if-ltz v7, :cond_409

    .line 4336
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->glassSkip()V

    goto :goto_3d4

    .line 4339
    :cond_409
    if-eqz v34, :cond_42b

    move-object/from16 v0, p0

    invoke-direct {v0, v9}, Ldev/flexy/controlcenter/CCView;->rowCanvasOf(Ldev/flexy/controlcenter/Module;)Landroid/graphics/Canvas;

    move-result-object v8

    .line 4340
    :goto_411
    move/from16 v0, v17

    move/from16 v1, v18

    move/from16 v2, v32

    move/from16 v3, v33

    invoke-static {v9, v0, v1, v2, v3}, Ldev/flexy/controlcenter/CCView;->band(Ldev/flexy/controlcenter/Module;FFFF)F

    move-result v14

    const/4 v15, 0x1

    move-object/from16 v7, p0

    move/from16 v11, p6

    move-wide/from16 v12, p7

    .line 4339
    invoke-direct/range {v7 .. v15}, Ldev/flexy/controlcenter/CCView;->drawModule(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Module;FFJFZ)Z

    move-result v7

    or-int v24, v24, v7

    goto :goto_3d4

    :cond_42b
    move-object/from16 v8, p1

    goto :goto_411

    :cond_42e
    move/from16 v7, v26

    .line 4345
    :goto_430
    move/from16 v0, v37

    if-ge v7, v0, :cond_448

    .line 4346
    move-object/from16 v0, p0

    iget-object v8, v0, Ldev/flexy/controlcenter/CCView;->groups:[Ldev/flexy/controlcenter/CCView$JoinGroup;

    aget-object v8, v8, v7

    iget v8, v8, Ldev/flexy/controlcenter/CCView$JoinGroup;->top:I

    if-gez v8, :cond_445

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct {v0, v1, v6, v7, v10}, Ldev/flexy/controlcenter/CCView;->drawJoinGroup(Landroid/graphics/Canvas;Ljava/util/List;IF)V

    .line 4345
    :cond_445
    add-int/lit8 v7, v7, 0x1

    goto :goto_430

    .line 4348
    :cond_448
    if-eqz v23, :cond_4e4

    .line 4349
    move-object/from16 v0, v23

    iget v7, v0, Ldev/flexy/controlcenter/Module;->joinGroup:I

    if-ltz v7, :cond_48c

    .line 4350
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->glassSkip()V

    .line 4351
    move-object/from16 v0, v23

    iget v7, v0, Ldev/flexy/controlcenter/Module;->joinGroup:I

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct {v0, v1, v6, v7, v10}, Ldev/flexy/controlcenter/CCView;->drawJoinGroup(Landroid/graphics/Canvas;Ljava/util/List;IF)V

    move/from16 v8, v24

    .line 4358
    :goto_460
    if-eqz v16, :cond_470

    .line 4360
    :try_start_462
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->editProgress()F

    move-result v6

    mul-float/2addr v6, v10

    move-object/from16 v0, p1

    move-object/from16 v1, p0

    move/from16 v2, v22

    invoke-static {v0, v1, v2, v6}, Ldev/flexy/controlcenter/FeatureEdit;->drawOverlay(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;IF)V
    :try_end_470
    .catch Ljava/lang/Throwable; {:try_start_462 .. :try_end_470} :catch_4b9

    .line 4365
    :cond_470
    :goto_470
    move-object/from16 v0, p1

    move/from16 v1, v36

    invoke-virtual {v0, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 4366
    if-eqz v34, :cond_4e1

    .line 4367
    const/4 v6, 0x0

    :goto_47a
    const/16 v7, 0x8

    if-ge v6, v7, :cond_4e1

    aget-object v7, v34, v6

    move-object/from16 v0, p0

    iget-object v9, v0, Ldev/flexy/controlcenter/CCView;->rowSave:[I

    aget v9, v9, v6

    invoke-virtual {v7, v9}, Landroid/graphics/Canvas;->restoreToCount(I)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_47a

    .line 4353
    :cond_48c
    if-eqz v34, :cond_4b6

    move-object/from16 v0, p0

    move-object/from16 v1, v23

    invoke-direct {v0, v1}, Ldev/flexy/controlcenter/CCView;->rowCanvasOf(Ldev/flexy/controlcenter/Module;)Landroid/graphics/Canvas;

    move-result-object v8

    .line 4354
    :goto_496
    move-object/from16 v0, v23

    move/from16 v1, v17

    move/from16 v2, v18

    move/from16 v3, v32

    move/from16 v4, v33

    invoke-static {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/CCView;->band(Ldev/flexy/controlcenter/Module;FFFF)F

    move-result v14

    const/4 v15, 0x1

    move-object/from16 v7, p0

    move-object/from16 v9, v23

    move/from16 v11, p6

    move-wide/from16 v12, p7

    .line 4353
    invoke-direct/range {v7 .. v15}, Ldev/flexy/controlcenter/CCView;->drawModule(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Module;FFJFZ)Z

    move-result v6

    or-int v24, v24, v6

    move/from16 v8, v24

    goto :goto_460

    :cond_4b6
    move-object/from16 v8, p1

    goto :goto_496

    .line 4361
    :catch_4b9
    move-exception v6

    .line 4362
    const-string v7, "edit overlay"

    invoke-static {v7, v6}, Ldev/flexy/controlcenter/Features;->failed(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_470

    :cond_4c0
    move-object/from16 v8, p1

    .line 4388
    goto/16 :goto_1be

    :cond_4c4
    move-object/from16 v7, p1

    .line 4389
    goto/16 :goto_1c5

    .line 4390
    :cond_4c8
    const/4 v6, 0x0

    goto/16 :goto_1d0

    .line 4397
    :catchall_4cb
    move-exception v6

    move-object/from16 v0, p1

    invoke-virtual {v0, v7}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 4398
    throw v6

    .line 4400
    :cond_4d2
    move-object/from16 v0, p0

    invoke-direct {v0, v8, v7, v13}, Ldev/flexy/controlcenter/CCView;->drawStatusRow(Landroid/graphics/Canvas;Landroid/graphics/Canvas;F)V

    goto/16 :goto_1ed

    .line 4410
    :catch_4d9
    move-exception v6

    .line 4411
    const-string v7, "edit overlay top"

    invoke-static {v7, v6}, Ldev/flexy/controlcenter/Features;->failed(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto/16 :goto_216

    :cond_4e1
    move v7, v8

    goto/16 :goto_24a

    :cond_4e4
    move/from16 v8, v24

    goto/16 :goto_460

    :cond_4e8
    move-object/from16 v23, v11

    goto/16 :goto_31f

    :cond_4ec
    move v7, v6

    move v12, v9

    move/from16 v10, v29

    goto/16 :goto_28c

    :cond_4f2
    move v6, v8

    goto/16 :goto_115

    :cond_4f5
    move/from16 v20, v6

    move/from16 v21, v7

    goto/16 :goto_f3
.end method

.method private drawContentLayer(Landroid/graphics/Canvas;ZFFFFFJF)Z
    .registers 25

    .prologue
    .line 3405
    iget-boolean v2, p0, Ldev/flexy/controlcenter/CCView;->nodeFailed:Z

    if-nez v2, :cond_c2

    invoke-virtual {p1}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v2

    if-eqz v2, :cond_c2

    .line 3407
    :try_start_a
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->node()Landroid/graphics/RenderNode;

    move-result-object v4

    .line 3408
    const/4 v3, 0x0

    .line 3409
    const/4 v2, 0x0

    .line 3410
    if-eqz p2, :cond_79

    .line 3411
    const v5, 0x3a83126f    # 0.001f

    cmpl-float v5, p3, v5

    if-lez v5, :cond_2a

    .line 3412
    const/4 v5, 0x2

    const/4 v6, -0x1

    move-object v3, p0

    move/from16 v7, p7

    move-wide/from16 v8, p8

    move/from16 v10, p10

    move/from16 v11, p5

    invoke-direct/range {v3 .. v11}, Ldev/flexy/controlcenter/CCView;->record(Landroid/graphics/RenderNode;IIFJFF)V

    .line 3413
    const/4 v3, 0x1

    .line 3414
    iget-boolean v2, p0, Ldev/flexy/controlcenter/CCView;->recAnim:Z

    .line 3435
    :cond_2a
    :goto_2a
    const v5, 0x3a83126f    # 0.001f

    cmpl-float v5, p3, v5

    if-lez v5, :cond_63

    invoke-virtual {v4}, Landroid/graphics/RenderNode;->hasDisplayList()Z

    move-result v5

    if-eqz v5, :cond_63

    .line 3436
    iget v5, p0, Ldev/flexy/controlcenter/CCView;->pivotX:F

    invoke-virtual {v4, v5}, Landroid/graphics/RenderNode;->setPivotX(F)Z

    .line 3437
    iget v5, p0, Ldev/flexy/controlcenter/CCView;->pivotY:F

    invoke-virtual {v4, v5}, Landroid/graphics/RenderNode;->setPivotY(F)Z

    .line 3438
    move/from16 v0, p4

    invoke-virtual {v4, v0}, Landroid/graphics/RenderNode;->setScaleX(F)Z

    .line 3439
    move/from16 v0, p4

    invoke-virtual {v4, v0}, Landroid/graphics/RenderNode;->setScaleY(F)Z

    iget-object v5, p0, Ldev/flexy/controlcenter/CCView;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    iget v5, v5, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->pageHeight()F

    move-result v0

    invoke-static {p0, v4, v5, v0}, Ldev/flexy/controlcenter/PageFlex;->apply(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RenderNode;FF)V

    .line 3440
    move/from16 v0, p5

    invoke-virtual {v4, v0}, Landroid/graphics/RenderNode;->setTranslationX(F)Z

    .line 3441
    move/from16 v0, p6

    invoke-virtual {v4, v0}, Landroid/graphics/RenderNode;->setTranslationY(F)Z

    .line 3442
    const/high16 v5, 0x3f800000    # 1.0f

    move/from16 v0, p3

    invoke-static {v5, v0}, Ljava/lang/Math;->min(FF)F

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/RenderNode;->setAlpha(F)Z

    .line 3443
    invoke-virtual {p1, v4}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    .line 3446
    :cond_63
    if-nez v3, :cond_78

    iget-object v3, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    if-eqz v3, :cond_78

    iget-wide v4, p0, Ldev/flexy/controlcenter/CCView;->restSlotEnd:J

    const-wide/16 v6, 0x0

    cmp-long v3, v4, v6

    if-ltz v3, :cond_78

    iget-object v3, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    iget-wide v4, p0, Ldev/flexy/controlcenter/CCView;->restSlotEnd:J

    invoke-virtual {v3, v4, v5}, Ldev/flexy/controlcenter/Glass;->seek(J)V

    .line 3458
    :cond_78
    :goto_78
    return v2

    .line 3417
    :cond_79
    const/4 v5, 0x1

    move/from16 v0, p10

    invoke-direct {p0, v4, v0, v5}, Ldev/flexy/controlcenter/CCView;->recordWhy(Landroid/graphics/RenderNode;FZ)I

    move-result v6

    .line 3419
    if-ltz v6, :cond_2a

    const v5, 0x3a83126f    # 0.001f

    cmpl-float v5, p3, v5

    if-lez v5, :cond_2a

    .line 3420
    iget-wide v8, p0, Ldev/flexy/controlcenter/CCView;->recAtNs:J

    sub-long v8, p8, v8

    const-wide/32 v10, 0xf4240

    div-long/2addr v8, v10

    .line 3421
    const/16 v5, 0x8

    if-eq v6, v5, :cond_9b

    const-wide/16 v10, 0x64

    cmp-long v5, v8, v10

    if-ltz v5, :cond_e3

    .line 3422
    :cond_9b
    iget-wide v8, p0, Ldev/flexy/controlcenter/CCView;->recAtNs:J

    const-wide/16 v10, 0x0

    cmp-long v3, v8, v10

    if-nez v3, :cond_cb

    move/from16 v7, p7

    .line 3425
    :goto_a5
    const/4 v5, 0x1

    move-object v3, p0

    move-wide/from16 v8, p8

    move/from16 v10, p10

    move/from16 v11, p5

    invoke-direct/range {v3 .. v11}, Ldev/flexy/controlcenter/CCView;->record(Landroid/graphics/RenderNode;IIFJFF)V

    .line 3426
    const/4 v3, 0x1

    .line 3429
    iget-boolean v5, p0, Ldev/flexy/controlcenter/CCView;->recAnim:Z

    if-eqz v5, :cond_2a

    const-wide/16 v6, 0x64

    invoke-direct {p0, v6, v7}, Ldev/flexy/controlcenter/CCView;->recordAfter(J)V
    :try_end_ba
    .catch Ljava/lang/Throwable; {:try_start_a .. :try_end_ba} :catch_bc

    goto/16 :goto_2a

    .line 3448
    :catch_bc
    move-exception v2

    .line 3449
    const-string v3, "content node"

    invoke-direct {p0, v3, v2}, Ldev/flexy/controlcenter/CCView;->failNode(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 3452
    :cond_c2
    const v2, 0x3a83126f    # 0.001f

    cmpg-float v2, p3, v2

    if-gtz v2, :cond_f1

    const/4 v2, 0x0

    goto :goto_78

    .line 3423
    :cond_cb
    const v3, 0x3a83126f    # 0.001f

    const v5, 0x3d888889

    :try_start_d1
    iget-wide v8, p0, Ldev/flexy/controlcenter/CCView;->recAtNs:J

    sub-long v8, p8, v8

    long-to-float v7, v8

    const v8, 0x4e6e6b28    # 1.0E9f

    div-float/2addr v7, v8

    invoke-static {v5, v7}, Ljava/lang/Math;->min(FF)F

    move-result v5

    invoke-static {v3, v5}, Ljava/lang/Math;->max(FF)F

    move-result v7

    goto :goto_a5

    .line 3431
    :cond_e3
    const-wide/16 v6, 0x64

    const-wide/16 v10, 0x0

    invoke-static {v10, v11, v8, v9}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v8

    sub-long/2addr v6, v8

    invoke-direct {p0, v6, v7}, Ldev/flexy/controlcenter/CCView;->recordAfter(J)V
    :try_end_ef
    .catch Ljava/lang/Throwable; {:try_start_d1 .. :try_end_ef} :catch_bc

    goto/16 :goto_2a

    .line 3454
    :cond_f1
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v13

    .line 3456
    :try_start_f5
    move/from16 v0, p5

    move/from16 v1, p6

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 3457
    iget v2, p0, Ldev/flexy/controlcenter/CCView;->pivotX:F

    iget v3, p0, Ldev/flexy/controlcenter/CCView;->pivotY:F

    move/from16 v0, p4

    move/from16 v1, p4

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 3458
    iget v2, p0, Ldev/flexy/controlcenter/CCView;->pivotX:F

    const/high16 v3, 0x3f800000    # 1.0f

    sub-float v3, v3, p4

    mul-float/2addr v2, v3

    add-float v7, p5, v2

    iget v2, p0, Ldev/flexy/controlcenter/CCView;->pivotY:F

    const/high16 v3, 0x3f800000    # 1.0f

    sub-float v3, v3, p4

    mul-float/2addr v2, v3

    add-float v8, p6, v2

    move-object v3, p0

    move-object v4, p1

    move/from16 v5, p3

    move/from16 v6, p4

    move/from16 v9, p7

    move-wide/from16 v10, p8

    move/from16 v12, p10

    invoke-direct/range {v3 .. v12}, Ldev/flexy/controlcenter/CCView;->drawContent(Landroid/graphics/Canvas;FFFFFJF)Z
    :try_end_128
    .catchall {:try_start_f5 .. :try_end_128} :catchall_137

    move-result v2

    .line 3461
    invoke-virtual {p1, v13}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 3462
    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-direct {p0, v3, v4, v5, v6}, Ldev/flexy/controlcenter/CCView;->setGlassTransform(FFFF)V

    goto/16 :goto_78

    .line 3461
    :catchall_137
    move-exception v2

    invoke-virtual {p1, v13}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 3462
    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-direct {p0, v3, v4, v5, v6}, Ldev/flexy/controlcenter/CCView;->setGlassTransform(FFFF)V

    .line 3463
    throw v2
.end method

.method private drawContentOn(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Module;FFFFF)V
    .registers 19

    .prologue
    .line 4870
    iget-object v2, p2, Ldev/flexy/controlcenter/Module;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    .line 4871
    iget-object v3, p2, Ldev/flexy/controlcenter/Module;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    .line 4872
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v4

    .line 4873
    move/from16 v0, p6

    move/from16 v1, p7

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 4874
    move/from16 v0, p5

    invoke-virtual {p1, p4, v0, v2, v3}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 4875
    iget v5, p0, Ldev/flexy/controlcenter/CCView;->curSx:F

    .line 4876
    iget v6, p0, Ldev/flexy/controlcenter/CCView;->curSy:F

    .line 4877
    iget v7, p0, Ldev/flexy/controlcenter/CCView;->curTx:F

    .line 4878
    iget v8, p0, Ldev/flexy/controlcenter/CCView;->curTy:F

    .line 4880
    const/high16 v9, 0x3f800000    # 1.0f

    sub-float/2addr v9, p4

    mul-float/2addr v2, v9

    add-float v2, v2, p6

    .line 4881
    const/high16 v9, 0x3f800000    # 1.0f

    sub-float v9, v9, p5

    mul-float/2addr v3, v9

    add-float v3, v3, p7

    .line 4882
    mul-float v9, v5, p4

    mul-float v10, v6, p5

    mul-float/2addr v2, v5

    add-float/2addr v2, v7

    mul-float/2addr v3, v6

    add-float/2addr v3, v8

    invoke-direct {p0, v9, v10, v2, v3}, Ldev/flexy/controlcenter/CCView;->setGlassTransform(FFFF)V

    .line 4884
    :try_start_3c
    invoke-virtual {p2, p1, p0, p3}, Ldev/flexy/controlcenter/Module;->drawContent(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    :try_end_3f
    .catchall {:try_start_3c .. :try_end_3f} :catchall_46

    .line 4886
    invoke-direct {p0, v5, v6, v7, v8}, Ldev/flexy/controlcenter/CCView;->setGlassTransform(FFFF)V

    .line 4887
    invoke-virtual {p1, v4}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 4889
    return-void

    .line 4886
    :catchall_46
    move-exception v2

    invoke-direct {p0, v5, v6, v7, v8}, Ldev/flexy/controlcenter/CCView;->setGlassTransform(FFFF)V

    .line 4887
    invoke-virtual {p1, v4}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 4888
    throw v2
.end method

.method private drawJoinGroup(Landroid/graphics/Canvas;Ljava/util/List;IF)V
    .registers 25
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Canvas;",
            "Ljava/util/List",
            "<",
            "Ldev/flexy/controlcenter/Module;",
            ">;IF)V"
        }
    .end annotation

    .prologue
    .line 4920
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/CCView;->groups:[Ldev/flexy/controlcenter/CCView$JoinGroup;

    aget-object v15, v2, p3

    .line 4921
    iget v0, v15, Ldev/flexy/controlcenter/CCView$JoinGroup;->n:I

    move/from16 v16, v0

    .line 4922
    move-object/from16 v0, p0

    iget v0, v0, Ldev/flexy/controlcenter/CCView;->curSx:F

    move/from16 v17, v0

    .line 4923
    move-object/from16 v0, p0

    iget v0, v0, Ldev/flexy/controlcenter/CCView;->curSy:F

    move/from16 v18, v0

    .line 4924
    const/4 v12, -0x1

    .line 4925
    const/4 v13, 0x0

    .line 4926
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    if-eqz v2, :cond_187

    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->canGroup()Z

    move-result v2

    if-eqz v2, :cond_187

    const v2, 0x3c23d70a    # 0.01f

    cmpl-float v2, v17, v2

    if-lez v2, :cond_187

    const v2, 0x3c23d70a    # 0.01f

    cmpl-float v2, v18, v2

    if-lez v2, :cond_187

    .line 4927
    invoke-static/range {v17 .. v18}, Ljava/lang/Math;->min(FF)F

    move-result v19

    .line 4929
    :try_start_36
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    invoke-virtual {v2}, Ldev/flexy/controlcenter/Glass;->groupBegin()V

    .line 4930
    const/4 v11, 0x0

    .line 4931
    const/4 v2, 0x0

    move v14, v2

    :goto_40
    move/from16 v0, v16

    if-ge v14, v0, :cond_a9

    .line 4932
    iget-object v2, v15, Ldev/flexy/controlcenter/CCView$JoinGroup;->members:[Ldev/flexy/controlcenter/Module;

    aget-object v9, v2, v14

    .line 4933
    iget-object v2, v9, Ldev/flexy/controlcenter/Module;->joinRect:Landroid/graphics/RectF;

    .line 4934
    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/CCView;->joinTmp:Landroid/graphics/RectF;

    iget v4, v2, Landroid/graphics/RectF;->left:F

    move-object/from16 v0, p0

    iget v5, v0, Ldev/flexy/controlcenter/CCView;->curTx:F

    sub-float/2addr v4, v5

    div-float v4, v4, v17

    iget v5, v2, Landroid/graphics/RectF;->top:F

    move-object/from16 v0, p0

    iget v6, v0, Ldev/flexy/controlcenter/CCView;->curTy:F

    sub-float/2addr v5, v6

    div-float v5, v5, v18

    iget v6, v2, Landroid/graphics/RectF;->right:F

    move-object/from16 v0, p0

    iget v7, v0, Ldev/flexy/controlcenter/CCView;->curTx:F

    sub-float/2addr v6, v7

    div-float v6, v6, v17

    iget v2, v2, Landroid/graphics/RectF;->bottom:F

    move-object/from16 v0, p0

    iget v7, v0, Ldev/flexy/controlcenter/CCView;->curTy:F

    sub-float/2addr v2, v7

    div-float v2, v2, v18

    invoke-virtual {v3, v4, v5, v6, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 4936
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    move-object/from16 v0, p0

    invoke-virtual {v9, v0}, Ldev/flexy/controlcenter/Module;->look(Ldev/flexy/controlcenter/CCView;)Ldev/flexy/controlcenter/Glass$Look;

    move-result-object v3

    move-object/from16 v0, p0

    iget-object v4, v0, Ldev/flexy/controlcenter/CCView;->joinTmp:Landroid/graphics/RectF;

    iget v5, v9, Ldev/flexy/controlcenter/Module;->joinRadius:F

    div-float v5, v5, v19

    invoke-virtual {v9}, Ldev/flexy/controlcenter/Module;->continuous()Z

    move-result v6

    iget-object v7, v15, Ldev/flexy/controlcenter/CCView$JoinGroup;->k:[F

    aget v7, v7, v14

    div-float v7, v7, v19

    iget v8, v9, Ldev/flexy/controlcenter/Module;->joinAlpha:F

    iget-object v9, v9, Ldev/flexy/controlcenter/Module;->press:Ldev/flexy/controlcenter/Glass$Press;

    iget v10, v15, Ldev/flexy/controlcenter/CCView$JoinGroup;->top:I

    if-ne v14, v10, :cond_a7

    const/4 v10, 0x1

    :goto_9a
    invoke-virtual/range {v2 .. v10}, Ldev/flexy/controlcenter/Glass;->groupAdd(Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FZFFLdev/flexy/controlcenter/Glass$Press;Z)Z

    move-result v2

    if-eqz v2, :cond_184

    .line 4938
    add-int/lit8 v2, v11, 0x1

    .line 4931
    :goto_a2
    add-int/lit8 v3, v14, 0x1

    move v14, v3

    move v11, v2

    goto :goto_40

    .line 4936
    :cond_a7
    const/4 v10, 0x0

    goto :goto_9a

    .line 4941
    :cond_a9
    iget v2, v15, Ldev/flexy/controlcenter/CCView$JoinGroup;->top:I

    if-ltz v2, :cond_f4

    move-object/from16 v0, p0

    invoke-direct {v0, v15}, Ldev/flexy/controlcenter/CCView;->topOverlaps(Ldev/flexy/controlcenter/CCView$JoinGroup;)Z
    :try_end_b2
    .catch Ljava/lang/Throwable; {:try_start_36 .. :try_end_b2} :catch_f6

    move-result v2

    if-eqz v2, :cond_f4

    const/4 v3, 0x1

    .line 4942
    :goto_b6
    move/from16 v0, v16

    if-ne v11, v0, :cond_181

    :try_start_ba
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    const v4, 0x3e4ccccd    # 0.2f

    iget v5, v15, Ldev/flexy/controlcenter/CCView$JoinGroup;->kMax:F

    mul-float/2addr v4, v5

    div-float v4, v4, v19

    move-object/from16 v0, p1

    invoke-virtual {v2, v0, v4, v3}, Ldev/flexy/controlcenter/Glass;->drawGroup(Landroid/graphics/Canvas;FZ)I
    :try_end_cb
    .catch Ljava/lang/Throwable; {:try_start_ba .. :try_end_cb} :catch_17d

    move-result v2

    :goto_cc
    move v12, v2

    .line 4948
    :goto_cd
    iget v2, v15, Ldev/flexy/controlcenter/CCView$JoinGroup;->top:I

    if-ltz v2, :cond_109

    iget-object v2, v15, Ldev/flexy/controlcenter/CCView$JoinGroup;->members:[Ldev/flexy/controlcenter/Module;

    iget v4, v15, Ldev/flexy/controlcenter/CCView$JoinGroup;->top:I

    aget-object v2, v2, v4

    move-object v13, v2

    .line 4949
    :goto_d8
    if-gez v12, :cond_12f

    .line 4951
    const/4 v2, 0x0

    :goto_db
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_11c

    .line 4952
    move-object/from16 v0, p2

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ldev/flexy/controlcenter/Module;

    .line 4953
    iget v3, v5, Ldev/flexy/controlcenter/Module;->joinGroup:I

    move/from16 v0, p3

    if-ne v3, v0, :cond_f1

    if-ne v5, v13, :cond_10c

    .line 4951
    :cond_f1
    :goto_f1
    add-int/lit8 v2, v2, 0x1

    goto :goto_db

    .line 4941
    :cond_f4
    const/4 v3, 0x0

    goto :goto_b6

    .line 4943
    :catch_f6
    move-exception v3

    move-object v4, v3

    move v2, v13

    .line 4944
    :goto_f9
    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    if-eqz v3, :cond_106

    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    invoke-virtual {v3, v4}, Ldev/flexy/controlcenter/Glass;->groupFailed(Ljava/lang/Throwable;)V

    .line 4945
    :cond_106
    const/4 v12, -0x1

    move v3, v2

    goto :goto_cd

    .line 4948
    :cond_109
    const/4 v2, 0x0

    move-object v13, v2

    goto :goto_d8

    .line 4954
    :cond_10c
    const/4 v7, 0x0

    const-wide/16 v8, 0x0

    iget v10, v5, Ldev/flexy/controlcenter/Module;->joinExtraTy:F

    const/4 v11, 0x1

    move-object/from16 v3, p0

    move-object/from16 v4, p1

    move/from16 v6, p4

    invoke-direct/range {v3 .. v11}, Ldev/flexy/controlcenter/CCView;->drawModule(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Module;FFJFZ)Z

    goto :goto_f1

    .line 4956
    :cond_11c
    if-eqz v13, :cond_12e

    const/4 v7, 0x0

    const-wide/16 v8, 0x0

    iget v10, v13, Ldev/flexy/controlcenter/Module;->joinExtraTy:F

    const/4 v11, 0x1

    move-object/from16 v3, p0

    move-object/from16 v4, p1

    move-object v5, v13

    move/from16 v6, p4

    invoke-direct/range {v3 .. v11}, Ldev/flexy/controlcenter/CCView;->drawModule(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Module;FFJFZ)Z

    .line 4972
    :cond_12e
    :goto_12e
    return-void

    .line 4959
    :cond_12f
    const/4 v2, 0x0

    move v4, v2

    :goto_131
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v4, v2, :cond_153

    .line 4960
    move-object/from16 v0, p2

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/flexy/controlcenter/Module;

    .line 4961
    iget v5, v2, Ldev/flexy/controlcenter/Module;->joinGroup:I

    move/from16 v0, p3

    if-ne v5, v0, :cond_147

    if-ne v2, v13, :cond_14b

    .line 4959
    :cond_147
    :goto_147
    add-int/lit8 v2, v4, 0x1

    move v4, v2

    goto :goto_131

    .line 4962
    :cond_14b
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct {v0, v1, v2}, Ldev/flexy/controlcenter/CCView;->drawJoinedContent(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Module;)V

    goto :goto_147

    .line 4964
    :cond_153
    if-eqz v13, :cond_12e

    .line 4966
    if-eqz v3, :cond_166

    :try_start_157
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    if-eqz v2, :cond_166

    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    move-object/from16 v0, p1

    invoke-virtual {v2, v0, v12}, Ldev/flexy/controlcenter/Glass;->drawGroupCover(Landroid/graphics/Canvas;I)V
    :try_end_166
    .catch Ljava/lang/Throwable; {:try_start_157 .. :try_end_166} :catch_16e

    .line 4970
    :cond_166
    :goto_166
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct {v0, v1, v13}, Ldev/flexy/controlcenter/CCView;->drawJoinedContent(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Module;)V

    goto :goto_12e

    .line 4967
    :catch_16e
    move-exception v2

    .line 4968
    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    if-eqz v3, :cond_166

    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    invoke-virtual {v3, v2}, Ldev/flexy/controlcenter/Glass;->groupFailed(Ljava/lang/Throwable;)V

    goto :goto_166

    .line 4943
    :catch_17d
    move-exception v4

    move v2, v3

    goto/16 :goto_f9

    :cond_181
    move v2, v12

    goto/16 :goto_cc

    :cond_184
    move v2, v11

    goto/16 :goto_a2

    :cond_187
    move v3, v13

    goto/16 :goto_cd
.end method

.method private drawJoinedContent(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Module;)V
    .registers 12

    .prologue
    const/4 v8, 0x1

    .line 4977
    :try_start_1
    iget v0, p2, Ldev/flexy/controlcenter/Module;->joinExtraTy:F

    invoke-direct {p0, p2, v0}, Ldev/flexy/controlcenter/CCView;->placeShape(Ldev/flexy/controlcenter/Module;F)Z

    move-result v0

    if-nez v0, :cond_a

    .line 4985
    :cond_9
    :goto_9
    return-void

    .line 4978
    :cond_a
    iget v3, p2, Ldev/flexy/controlcenter/Module;->joinAlpha:F

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->xf:[F

    const/4 v1, 0x0

    aget v4, v0, v1

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->xf:[F

    const/4 v1, 0x1

    aget v5, v0, v1

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->xf:[F

    const/4 v1, 0x2

    aget v6, v0, v1

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->xf:[F

    const/4 v1, 0x3

    aget v7, v0, v1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    invoke-direct/range {v0 .. v7}, Ldev/flexy/controlcenter/CCView;->drawContentOn(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Module;FFFFF)V
    :try_end_26
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_26} :catch_27

    goto :goto_9

    .line 4979
    :catch_27
    move-exception v0

    .line 4980
    iget-boolean v1, p2, Ldev/flexy/controlcenter/Module;->drawLogged:Z

    if-nez v1, :cond_9

    .line 4981
    iput-boolean v8, p2, Ldev/flexy/controlcenter/Module;->drawLogged:Z

    .line 4982
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "module draw "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p2, Ldev/flexy/controlcenter/Module;->id:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_9
.end method

.method private drawModule(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Module;FFJFZ)Z
    .registers 28

    .prologue
    .line 4824
    if-eqz p8, :cond_17

    const/4 v5, 0x0

    move/from16 v16, v5

    .line 4825
    :goto_5
    move-object/from16 v0, p0

    iget-boolean v5, v0, Ldev/flexy/controlcenter/CCView;->joinMeasure:Z

    if-eqz v5, :cond_2d

    .line 4827
    :try_start_b
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move/from16 v2, p3

    move/from16 v3, p7

    invoke-direct {v0, v1, v2, v3}, Ldev/flexy/controlcenter/CCView;->measureJoin(Ldev/flexy/controlcenter/Module;FF)V
    :try_end_16
    .catch Ljava/lang/Throwable; {:try_start_b .. :try_end_16} :catch_26

    .line 4861
    :cond_16
    :goto_16
    return v16

    .line 4824
    :cond_17
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move/from16 v2, p4

    move-wide/from16 v3, p5

    invoke-direct {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/CCView;->stepModule(Ldev/flexy/controlcenter/Module;FJ)Z

    move-result v5

    move/from16 v16, v5

    goto :goto_5

    .line 4828
    :catch_26
    move-exception v5

    .line 4829
    const/4 v5, 0x0

    move-object/from16 v0, p2

    iput-boolean v5, v0, Ldev/flexy/controlcenter/Module;->joinOk:Z

    goto :goto_16

    .line 4833
    :cond_2d
    move-object/from16 v0, p2

    iget-boolean v5, v0, Ldev/flexy/controlcenter/Module;->hidden:Z

    if-nez v5, :cond_16

    move-object/from16 v0, p2

    iget-boolean v5, v0, Ldev/flexy/controlcenter/Module;->offGrid:Z

    if-nez v5, :cond_16

    .line 4834
    move-object/from16 v0, p2

    iget v5, v0, Ldev/flexy/controlcenter/Module;->editAlpha:F

    mul-float v5, v5, p3

    move-object/from16 v0, p2

    iget v6, v0, Ldev/flexy/controlcenter/Module;->panelAlpha:F

    mul-float v11, v5, v6

    .line 4835
    const v5, 0x3a83126f    # 0.001f

    cmpg-float v5, v11, v5

    if-lez v5, :cond_16

    .line 4838
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move/from16 v2, p7

    invoke-direct {v0, v1, v2}, Ldev/flexy/controlcenter/CCView;->placeShape(Ldev/flexy/controlcenter/Module;F)Z

    .line 4839
    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/CCView;->xf:[F

    const/4 v6, 0x0

    aget v18, v5, v6

    .line 4840
    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/CCView;->xf:[F

    const/4 v6, 0x1

    aget v13, v5, v6

    .line 4841
    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/CCView;->xf:[F

    const/4 v6, 0x2

    aget v14, v5, v6

    .line 4842
    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/CCView;->xf:[F

    const/4 v6, 0x3

    aget v15, v5, v6

    .line 4845
    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    if-eqz v5, :cond_e0

    move-object/from16 v0, p0

    iget v5, v0, Ldev/flexy/controlcenter/CCView;->bdMode:I

    const/4 v6, 0x2

    if-eq v5, v6, :cond_e0

    move-object/from16 v0, p2

    iget v5, v0, Ldev/flexy/controlcenter/Module;->editScale:F

    const v6, 0x3f8020c5    # 1.001f

    cmpl-float v5, v5, v6

    if-lez v5, :cond_e0

    const/4 v5, 0x1

    move/from16 v17, v5

    .line 4846
    :goto_8c
    if-eqz v17, :cond_96

    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    const/4 v6, 0x2

    invoke-virtual {v5, v6}, Ldev/flexy/controlcenter/Glass;->setCover(I)V

    .line 4848
    :cond_96
    :try_start_96
    invoke-virtual/range {p2 .. p2}, Ldev/flexy/controlcenter/Module;->drawsOwnGlass()Z

    move-result v5

    if-nez v5, :cond_c3

    .line 4849
    move-object/from16 v0, p2

    move-object/from16 v1, p0

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/Module;->look(Ldev/flexy/controlcenter/CCView;)Ldev/flexy/controlcenter/Glass$Look;

    move-result-object v7

    move-object/from16 v0, p2

    iget-object v8, v0, Ldev/flexy/controlcenter/Module;->shape:Landroid/graphics/RectF;

    move-object/from16 v0, p2

    iget-object v5, v0, Ldev/flexy/controlcenter/Module;->shape:Landroid/graphics/RectF;

    move-object/from16 v0, p2

    move-object/from16 v1, p0

    invoke-virtual {v0, v1, v5}, Ldev/flexy/controlcenter/Module;->radius(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;)F

    move-result v9

    invoke-virtual/range {p2 .. p2}, Ldev/flexy/controlcenter/Module;->continuous()Z

    move-result v10

    move-object/from16 v0, p2

    iget-object v12, v0, Ldev/flexy/controlcenter/Module;->press:Ldev/flexy/controlcenter/Glass$Press;

    move-object/from16 v5, p0

    move-object/from16 v6, p1

    invoke-virtual/range {v5 .. v12}, Ldev/flexy/controlcenter/CCView;->glass(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FZFLdev/flexy/controlcenter/Glass$Press;)V

    :cond_c3
    move-object/from16 v8, p0

    move-object/from16 v9, p1

    move-object/from16 v10, p2

    move/from16 v12, v18

    .line 4852
    invoke-direct/range {v8 .. v15}, Ldev/flexy/controlcenter/CCView;->drawContentOn(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Module;FFFFF)V
    :try_end_ce
    .catch Ljava/lang/Throwable; {:try_start_96 .. :try_end_ce} :catch_e4

    .line 4860
    :cond_ce
    :goto_ce
    if-eqz v17, :cond_16

    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    if-eqz v5, :cond_16

    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Ldev/flexy/controlcenter/Glass;->setCover(I)V

    goto/16 :goto_16

    .line 4845
    :cond_e0
    const/4 v5, 0x0

    move/from16 v17, v5

    goto :goto_8c

    .line 4853
    :catch_e4
    move-exception v5

    .line 4855
    move-object/from16 v0, p2

    iget-boolean v6, v0, Ldev/flexy/controlcenter/Module;->drawLogged:Z

    if-nez v6, :cond_ce

    .line 4856
    const/4 v6, 0x1

    move-object/from16 v0, p2

    iput-boolean v6, v0, Ldev/flexy/controlcenter/Module;->drawLogged:Z

    .line 4857
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "module draw "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    move-object/from16 v0, p2

    iget-object v7, v0, Ldev/flexy/controlcenter/Module;->id:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v5}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_ce
.end method

.method private drawNotifBand(Landroid/graphics/Canvas;)V
    .registers 15

    .prologue
    const/high16 v9, 0x61000000

    const/high16 v8, 0x3f800000    # 1.0f

    const v6, 0x3ee66666    # 0.45f

    const v5, 0x3e99999a    # 0.3f

    const/4 v1, 0x0

    .line 6482
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->followMode()Z

    .line 6483
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->bdMode:I

    const/4 v2, 0x2

    if-eq v0, v2, :cond_14

    .line 6502
    :cond_13
    :goto_13
    return-void

    .line 6484
    :cond_14
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->expansion:F

    invoke-static {v0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v0

    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->in()F

    move-result v2

    invoke-static {v2}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v2

    mul-float/2addr v2, v0

    .line 6485
    cmpg-float v0, v2, v1

    if-lez v0, :cond_13

    .line 6486
    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->columnRight()F

    move-result v0

    .line 6487
    iget-object v3, p0, Ldev/flexy/controlcenter/CCView;->loc:[I

    invoke-virtual {p0, v3}, Ldev/flexy/controlcenter/CCView;->getLocationOnScreen([I)V

    .line 6488
    cmpg-float v3, v0, v1

    if-gez v3, :cond_a6

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, v6

    move v7, v0

    .line 6489
    :goto_3b
    div-float v0, v2, v5

    invoke-static {v0}, Ldev/flexy/controlcenter/Style;->easeOut(F)F

    move-result v0

    .line 6490
    div-float v3, v0, v6

    invoke-static {v3}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v11

    .line 6491
    sub-float/2addr v0, v5

    const v3, 0x3f333333    # 0.7f

    div-float/2addr v0, v3

    invoke-static {v0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v12

    .line 6492
    const v0, 0x3f266666    # 0.65f

    div-float v0, v2, v0

    invoke-static {v0}, Ldev/flexy/controlcenter/Style;->easeOut(F)F

    move-result v6

    .line 6493
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->backdrop:Ldev/flexy/controlcenter/BackdropPainter;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/BackdropPainter;->appear()F

    move-result v0

    .line 6494
    cmpg-float v3, v0, v8

    if-gez v3, :cond_90

    .line 6495
    iget-object v3, p0, Ldev/flexy/controlcenter/CCView;->scrim:Landroid/graphics/Paint;

    invoke-virtual {v3, v9}, Landroid/graphics/Paint;->setColor(I)V

    .line 6496
    iget-object v3, p0, Ldev/flexy/controlcenter/CCView;->scrim:Landroid/graphics/Paint;

    invoke-static {v9}, Landroid/graphics/Color;->alpha(I)I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v2, v5

    invoke-static {v2}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v2

    mul-float/2addr v2, v4

    sub-float v0, v8, v0

    mul-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {v3, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 6498
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getWidth()I

    move-result v0

    int-to-float v3, v0

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getHeight()I

    move-result v0

    int-to-float v4, v0

    iget-object v5, p0, Ldev/flexy/controlcenter/CCView;->scrim:Landroid/graphics/Paint;

    move-object v0, p1

    move v2, v1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 6500
    :cond_90
    iget-object v2, p0, Ldev/flexy/controlcenter/CCView;->backdrop:Ldev/flexy/controlcenter/BackdropPainter;

    invoke-static {v1, v7}, Ljava/lang/Math;->max(FF)F

    move-result v8

    const/high16 v0, 0x42300000    # 44.0f

    iget v3, p0, Ldev/flexy/controlcenter/CCView;->pt:F

    mul-float v9, v0, v3

    const/4 v10, 0x1

    move-object v3, p1

    move v4, v11

    move v5, v12

    move v7, v1

    invoke-virtual/range {v2 .. v10}, Ldev/flexy/controlcenter/BackdropPainter;->drawBand(Landroid/graphics/Canvas;FFFFFFZ)Z

    goto/16 :goto_13

    .line 6488
    :cond_a6
    iget-object v3, p0, Ldev/flexy/controlcenter/CCView;->loc:[I

    const/4 v4, 0x0

    aget v3, v3, v4

    int-to-float v3, v3

    sub-float/2addr v0, v3

    const/high16 v3, 0x41a00000    # 20.0f

    iget v4, p0, Ldev/flexy/controlcenter/CCView;->pt:F

    mul-float/2addr v3, v4

    add-float/2addr v0, v3

    move v7, v0

    goto :goto_3b
.end method

.method private drawPageColumn(Landroid/graphics/Canvas;FF)V
    .registers 27

    .prologue
    .line 5270
    move-object/from16 v0, p0

    iget-object v1, v0, Ldev/flexy/controlcenter/CCView;->pages:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v16

    .line 5271
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->pageColumnExtra()I

    move-result v17

    .line 5272
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->pageColumnX()F

    move-result v18

    .line 5273
    move-object/from16 v0, p0

    iget-object v1, v0, Ldev/flexy/controlcenter/CCView;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    iget v1, v1, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->pageHeight()F

    move-result v2

    div-float v19, v1, v2

    .line 5274
    move-object/from16 v0, p0

    iget-object v1, v0, Ldev/flexy/controlcenter/CCView;->colMix:Ldev/flexy/controlcenter/Glass$Spring;

    iget v1, v1, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    invoke-static {v1}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v20

    .line 5275
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->columnMid()F

    move-result v21

    .line 5277
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->pageColumnTop()F

    move-result v14

    .line 5278
    const/4 v1, 0x0

    move v15, v1

    :goto_30
    move/from16 v0, v16

    if-ge v15, v0, :cond_15c

    .line 5279
    const/high16 v1, 0x3f800000    # 1.0f

    int-to-float v2, v15

    sub-float v2, v19, v2

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    sub-float/2addr v1, v2

    invoke-static {v1}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v1

    .line 5282
    const/4 v2, 0x0

    cmpl-float v2, v20, v2

    if-lez v2, :cond_5e

    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/CCView;->colLit:[Ldev/flexy/controlcenter/Glass$Spring;

    array-length v2, v2

    if-ge v15, v2, :cond_5e

    .line 5283
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/CCView;->colLit:[Ldev/flexy/controlcenter/Glass$Spring;

    aget-object v2, v2, v15

    iget v2, v2, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    invoke-static {v2}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v2

    sub-float/2addr v2, v1

    mul-float v2, v2, v20

    add-float/2addr v1, v2

    .line 5285
    :cond_5e
    const v2, 0x57ffffff

    const/4 v3, -0x1

    invoke-static {v2, v3, v1}, Ldev/flexy/controlcenter/Style;->mix(IIF)I

    move-result v1

    move/from16 v0, p2

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v6

    .line 5286
    move-object/from16 v0, p0

    invoke-virtual {v0, v15}, Ldev/flexy/controlcenter/CCView;->pageGlyph(I)Ljava/lang/String;

    move-result-object v2

    .line 5287
    invoke-static {v2}, Ldev/flexy/controlcenter/CCView;->pageGlyphH(Ljava/lang/String;)F

    move-result v1

    move-object/from16 v0, p0

    iget v3, v0, Ldev/flexy/controlcenter/CCView;->pt:F

    mul-float v22, v1, v3

    .line 5288
    const/high16 v1, 0x40000000    # 2.0f

    div-float v1, v22, v1

    add-float v3, v14, v1

    move-object/from16 v0, p0

    iget-object v1, v0, Ldev/flexy/controlcenter/CCView;->colDy:[Ldev/flexy/controlcenter/Glass$Spring;

    array-length v1, v1

    if-ge v15, v1, :cond_115

    move-object/from16 v0, p0

    iget-object v1, v0, Ldev/flexy/controlcenter/CCView;->colDy:[Ldev/flexy/controlcenter/Glass$Spring;

    aget-object v1, v1, v15

    iget v1, v1, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    :goto_91
    add-float v4, v3, v1

    .line 5289
    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v1, p3, v1

    if-eqz v1, :cond_9f

    sub-float v1, v4, v21

    mul-float v1, v1, p3

    add-float v4, v21, v1

    .line 5290
    :cond_9f
    move-object/from16 v0, p0

    iget-object v1, v0, Ldev/flexy/controlcenter/CCView;->colMag:[Ldev/flexy/controlcenter/Glass$Spring;

    array-length v1, v1

    if-ge v15, v1, :cond_118

    const/high16 v1, 0x3f000000    # 0.5f

    move-object/from16 v0, p0

    iget-object v3, v0, Ldev/flexy/controlcenter/CCView;->colMag:[Ldev/flexy/controlcenter/Glass$Spring;

    aget-object v3, v3, v15

    iget v3, v3, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    invoke-static {v1, v3}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 5292
    :goto_b4
    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v5, 0x3f800000    # 1.0f

    sub-float/2addr v1, v5

    const/4 v5, 0x0

    move-object/from16 v0, p0

    iget-object v7, v0, Ldev/flexy/controlcenter/CCView;->colAct:Ldev/flexy/controlcenter/Glass$Spring;

    iget v7, v7, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    invoke-static {v5, v7}, Ljava/lang/Math;->max(FF)F

    move-result v5

    mul-float/2addr v1, v5

    add-float/2addr v1, v3

    .line 5293
    const/high16 v3, 0x3f800000    # 1.0f

    sub-float v3, v1, v3

    const/high16 v5, 0x41fc0000    # 31.5f

    mul-float/2addr v3, v5

    move-object/from16 v0, p0

    iget v5, v0, Ldev/flexy/controlcenter/CCView;->pt:F

    mul-float/2addr v3, v5

    sub-float v3, v18, v3

    const/4 v5, 0x0

    move-object/from16 v0, p0

    iget v7, v0, Ldev/flexy/controlcenter/CCView;->pt:F

    mul-float/2addr v5, v7

    move-object/from16 v0, p0

    iget-object v7, v0, Ldev/flexy/controlcenter/CCView;->colHeld:Ldev/flexy/controlcenter/Glass$Spring;

    iget v7, v7, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    mul-float/2addr v5, v7

    sub-float/2addr v3, v5

    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/CCView;->colDx:Ldev/flexy/controlcenter/Glass$Spring;

    iget v5, v5, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    add-float/2addr v3, v5

    .line 5295
    const-string v5, "circle.fill"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_11b

    .line 5297
    const v2, 0x413bae14    # 11.73f

    move-object/from16 v0, p0

    iget v5, v0, Ldev/flexy/controlcenter/CCView;->pt:F

    mul-float/2addr v2, v5

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v2, v5

    mul-float v5, v2, v1

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    invoke-virtual/range {v1 .. v6}, Ldev/flexy/controlcenter/CCView;->fillCircle(Landroid/graphics/Canvas;FFFI)V

    .line 5306
    :goto_105
    const v1, 0x42181eb8    # 38.03f

    move-object/from16 v0, p0

    iget v2, v0, Ldev/flexy/controlcenter/CCView;->pt:F

    mul-float/2addr v1, v2

    add-float v1, v1, v22

    add-float/2addr v14, v1

    .line 5278
    add-int/lit8 v1, v15, 0x1

    move v15, v1

    goto/16 :goto_30

    .line 5288
    :cond_115
    const/4 v1, 0x0

    goto/16 :goto_91

    .line 5290
    :cond_118
    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_b4

    .line 5298
    :cond_11b
    const-string v5, "music.notes"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_12b

    const-string v5, "music"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_14a

    .line 5301
    :cond_12b
    const-string v8, "page.music"

    const v2, 0x4154cccd    # 13.3f

    move-object/from16 v0, p0

    iget v5, v0, Ldev/flexy/controlcenter/CCView;->pt:F

    mul-float/2addr v2, v5

    mul-float v11, v2, v1

    const v2, 0x41826666    # 16.3f

    move-object/from16 v0, p0

    iget v5, v0, Ldev/flexy/controlcenter/CCView;->pt:F

    mul-float/2addr v2, v5

    mul-float v12, v2, v1

    move-object/from16 v7, p1

    move v9, v3

    move v10, v4

    move v13, v6

    invoke-static/range {v7 .. v13}, Ldev/flexy/controlcenter/Glyphs;->drawInkFit(Landroid/graphics/Canvas;Ljava/lang/String;FFFFI)V

    goto :goto_105

    .line 5304
    :cond_14a
    const/high16 v5, 0x41880000    # 17.0f

    invoke-static {v2, v5}, Ldev/flexy/controlcenter/Glyphs;->boxPt(Ljava/lang/String;F)F

    move-result v5

    move-object/from16 v0, p0

    iget v7, v0, Ldev/flexy/controlcenter/CCView;->pt:F

    mul-float/2addr v5, v7

    mul-float/2addr v5, v1

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v6}, Ldev/flexy/controlcenter/Glyphs;->drawFit(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    goto :goto_105

    .line 5311
    :cond_15c
    move-object/from16 v0, p0

    iget-boolean v1, v0, Ldev/flexy/controlcenter/CCView;->editing:Z

    if-eqz v1, :cond_248

    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->colExtraT()F

    move-result v1

    mul-float v1, v1, p2

    move v5, v1

    .line 5312
    :goto_169
    if-lez v17, :cond_256

    const v1, 0x3a83126f    # 0.001f

    cmpl-float v1, v5, v1

    if-lez v1, :cond_256

    .line 5313
    const/4 v1, 0x0

    move v3, v1

    move v4, v14

    :goto_175
    move/from16 v0, v17

    if-ge v3, v0, :cond_256

    .line 5314
    add-int v2, v16, v3

    .line 5315
    move-object/from16 v0, p0

    iget-object v1, v0, Ldev/flexy/controlcenter/CCView;->colMag:[Ldev/flexy/controlcenter/Glass$Spring;

    array-length v1, v1

    if-ge v2, v1, :cond_24c

    const/high16 v1, 0x3f000000    # 0.5f

    move-object/from16 v0, p0

    iget-object v6, v0, Ldev/flexy/controlcenter/CCView;->colMag:[Ldev/flexy/controlcenter/Glass$Spring;

    aget-object v6, v6, v2

    iget v6, v6, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    invoke-static {v1, v6}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 5316
    :goto_190
    const/high16 v6, 0x3f800000    # 1.0f

    const/high16 v7, 0x3f800000    # 1.0f

    sub-float/2addr v1, v7

    const/4 v7, 0x0

    move-object/from16 v0, p0

    iget-object v8, v0, Ldev/flexy/controlcenter/CCView;->colAct:Ldev/flexy/controlcenter/Glass$Spring;

    iget v8, v8, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    invoke-static {v7, v8}, Ljava/lang/Math;->max(FF)F

    move-result v7

    mul-float/2addr v1, v7

    add-float/2addr v6, v1

    .line 5317
    move-object/from16 v0, p0

    iget-object v1, v0, Ldev/flexy/controlcenter/CCView;->colLit:[Ldev/flexy/controlcenter/Glass$Spring;

    array-length v1, v1

    if-ge v2, v1, :cond_250

    move-object/from16 v0, p0

    iget-object v1, v0, Ldev/flexy/controlcenter/CCView;->colLit:[Ldev/flexy/controlcenter/Glass$Spring;

    aget-object v1, v1, v2

    iget v1, v1, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    invoke-static {v1}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v1

    .line 5318
    :goto_1b5
    const v7, 0x413a6666    # 11.65f

    move-object/from16 v0, p0

    iget v8, v0, Ldev/flexy/controlcenter/CCView;->pt:F

    mul-float/2addr v7, v8

    const/high16 v8, 0x40000000    # 2.0f

    div-float/2addr v7, v8

    add-float/2addr v7, v4

    move-object/from16 v0, p0

    iget-object v8, v0, Ldev/flexy/controlcenter/CCView;->colDy:[Ldev/flexy/controlcenter/Glass$Spring;

    array-length v8, v8

    if-ge v2, v8, :cond_253

    move-object/from16 v0, p0

    iget-object v8, v0, Ldev/flexy/controlcenter/CCView;->colDy:[Ldev/flexy/controlcenter/Glass$Spring;

    aget-object v2, v8, v2

    iget v2, v2, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    :goto_1d0
    add-float/2addr v2, v7

    .line 5319
    const/high16 v7, 0x3f800000    # 1.0f

    cmpl-float v7, p3, v7

    if-eqz v7, :cond_1dd

    sub-float v2, v2, v21

    mul-float v2, v2, p3

    add-float v2, v2, v21

    .line 5320
    :cond_1dd
    const/high16 v7, 0x3f800000    # 1.0f

    sub-float v7, v6, v7

    const/high16 v8, 0x41fc0000    # 31.5f

    mul-float/2addr v7, v8

    move-object/from16 v0, p0

    iget v8, v0, Ldev/flexy/controlcenter/CCView;->pt:F

    mul-float/2addr v7, v8

    sub-float v7, v18, v7

    const/4 v8, 0x0

    move-object/from16 v0, p0

    iget v9, v0, Ldev/flexy/controlcenter/CCView;->pt:F

    mul-float/2addr v8, v9

    move-object/from16 v0, p0

    iget-object v9, v0, Ldev/flexy/controlcenter/CCView;->colHeld:Ldev/flexy/controlcenter/Glass$Spring;

    iget v9, v9, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    mul-float/2addr v8, v9

    sub-float/2addr v7, v8

    move-object/from16 v0, p0

    iget-object v8, v0, Ldev/flexy/controlcenter/CCView;->colDx:Ldev/flexy/controlcenter/Glass$Spring;

    iget v8, v8, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    add-float/2addr v7, v8

    .line 5322
    move-object/from16 v0, p0

    iget-object v8, v0, Ldev/flexy/controlcenter/CCView;->ringPaint:Landroid/graphics/Paint;

    const v9, 0x3fdeb852    # 1.74f

    move-object/from16 v0, p0

    iget v10, v0, Ldev/flexy/controlcenter/CCView;->pt:F

    mul-float/2addr v9, v10

    mul-float/2addr v9, v6

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 5323
    move-object/from16 v0, p0

    iget-object v8, v0, Ldev/flexy/controlcenter/CCView;->ringPaint:Landroid/graphics/Paint;

    const v9, -0x66000001

    const/4 v10, -0x1

    invoke-static {v9, v10, v1}, Ldev/flexy/controlcenter/Style;->mix(IIF)I

    move-result v1

    invoke-static {v1, v5}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v1

    invoke-virtual {v8, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 5325
    const v1, 0x411e8f5c    # 9.91f

    move-object/from16 v0, p0

    iget v8, v0, Ldev/flexy/controlcenter/CCView;->pt:F

    mul-float/2addr v1, v8

    const/high16 v8, 0x40000000    # 2.0f

    div-float/2addr v1, v8

    mul-float/2addr v1, v6

    move-object/from16 v0, p0

    iget-object v6, v0, Ldev/flexy/controlcenter/CCView;->ringPaint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v7, v2, v1, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 5326
    const v1, 0x4246b852    # 49.68f

    move-object/from16 v0, p0

    iget v2, v0, Ldev/flexy/controlcenter/CCView;->pt:F

    mul-float/2addr v1, v2

    add-float v2, v4, v1

    .line 5313
    add-int/lit8 v1, v3, 0x1

    move v3, v1

    move v4, v2

    goto/16 :goto_175

    .line 5311
    :cond_248
    const/4 v1, 0x0

    move v5, v1

    goto/16 :goto_169

    .line 5315
    :cond_24c
    const/high16 v1, 0x3f800000    # 1.0f

    goto/16 :goto_190

    .line 5317
    :cond_250
    const/4 v1, 0x0

    goto/16 :goto_1b5

    .line 5318
    :cond_253
    const/4 v2, 0x0

    goto/16 :goto_1d0

    .line 5329
    :cond_256
    return-void
.end method

.method private drawRowsLayer(Landroid/graphics/Canvas;ZFFFJF)I
    .registers 31

    .prologue
    .line 3814
    move-object/from16 v0, p0

    iget-boolean v4, v0, Ldev/flexy/controlcenter/CCView;->rowsFailed:Z

    if-nez v4, :cond_12

    move-object/from16 v0, p0

    iget-boolean v4, v0, Ldev/flexy/controlcenter/CCView;->nodeFailed:Z

    if-nez v4, :cond_12

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v4

    if-nez v4, :cond_14

    :cond_12
    const/4 v4, -0x1

    .line 3916
    :goto_13
    return v4

    .line 3816
    :cond_14
    const/4 v4, 0x1

    const/16 v5, 0x8

    :try_start_17
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->gridRows()I

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v14

    .line 3817
    move-object/from16 v0, p0

    move-wide/from16 v1, p6

    invoke-direct {v0, v1, v2}, Ldev/flexy/controlcenter/CCView;->openSeconds(J)F

    move-result v15

    .line 3818
    const/high16 v4, 0x3f800000    # 1.0f

    sub-float v16, v4, p4

    .line 3819
    const/high16 v4, 0x3f800000    # 1.0f

    const v5, 0x3f333333    # 0.7f

    neg-float v6, v15

    const v7, 0x3c449ba6    # 0.012f

    div-float/2addr v6, v7

    float-to-double v6, v6

    invoke-static {v6, v7}, Ljava/lang/Math;->exp(D)D

    move-result-wide v6

    double-to-float v6, v6

    mul-float/2addr v5, v6

    sub-float v6, v4, v5

    .line 3820
    const/4 v12, 0x0

    .line 3821
    const/4 v4, 0x0

    move v5, v4

    :goto_45
    const/16 v4, 0xb

    if-ge v5, v4, :cond_88

    .line 3823
    const/16 v4, 0x8

    if-ge v5, v4, :cond_67

    .line 3824
    move-object/from16 v0, p0

    invoke-direct {v0, v5, v14}, Ldev/flexy/controlcenter/CCView;->rowQ(II)F

    move-result v4

    invoke-static {v15, v4}, Ldev/flexy/controlcenter/CCView;->openAlpha(FF)F

    move-result v4

    .line 3830
    :goto_57
    mul-float v4, v4, v16

    .line 3831
    move-object/from16 v0, p0

    iget-object v7, v0, Ldev/flexy/controlcenter/CCView;->rowA:[F

    aput v4, v7, v5

    .line 3832
    cmpl-float v7, v4, v12

    if-lez v7, :cond_2fd

    .line 3821
    :goto_63
    add-int/lit8 v5, v5, 0x1

    move v12, v4

    goto :goto_45

    .line 3825
    :cond_67
    const/16 v4, 0x8

    if-ne v5, v4, :cond_7b

    .line 3826
    move-object/from16 v0, p0

    iget-object v4, v0, Ldev/flexy/controlcenter/CCView;->rowX:[F

    const/4 v7, 0x0

    aget v4, v4, v7

    invoke-static {v4}, Ldev/flexy/controlcenter/CCView;->fadeQ(F)F

    move-result v4

    invoke-static {v6, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    goto :goto_57

    .line 3828
    :cond_7b
    move-object/from16 v0, p0

    iget-object v4, v0, Ldev/flexy/controlcenter/CCView;->rowX:[F

    const/16 v7, 0x8

    aget v4, v4, v7

    invoke-static {v15, v4}, Ldev/flexy/controlcenter/CCView;->openAlpha(FF)F

    move-result v4

    goto :goto_57

    .line 3834
    :cond_88
    const/4 v4, 0x0

    .line 3835
    const/4 v13, 0x0

    .line 3836
    const/4 v5, 0x2

    move-object/from16 v0, p0

    move/from16 v1, p8

    invoke-direct {v0, v1, v5}, Ldev/flexy/controlcenter/CCView;->rowsWhy(FI)I

    move-result v6

    .line 3838
    if-ltz v6, :cond_164

    const v5, 0x3a83126f    # 0.001f

    cmpl-float v5, v12, v5

    if-lez v5, :cond_164

    .line 3839
    move-object/from16 v0, p0

    iget-wide v8, v0, Ldev/flexy/controlcenter/CCView;->rowRecAtNs:J

    sub-long v8, p6, v8

    const-wide/32 v10, 0xf4240

    div-long/2addr v8, v10

    .line 3840
    const/16 v5, 0x8

    if-eq v6, v5, :cond_b6

    const/16 v5, 0xc

    if-eq v6, v5, :cond_b6

    if-nez p2, :cond_b6

    const-wide/16 v10, 0x64

    cmp-long v5, v8, v10

    if-ltz v5, :cond_156

    .line 3841
    :cond_b6
    move-object/from16 v0, p0

    iget-wide v4, v0, Ldev/flexy/controlcenter/CCView;->rowRecAtNs:J

    const-wide/16 v8, 0x0

    cmp-long v4, v4, v8

    if-nez v4, :cond_132

    move/from16 v7, p5

    .line 3843
    :goto_c2
    const/4 v5, 0x1

    move-object/from16 v4, p0

    move-wide/from16 v8, p6

    move/from16 v10, p8

    move/from16 v11, p3

    invoke-direct/range {v4 .. v11}, Ldev/flexy/controlcenter/CCView;->recordRows(IIFJFF)V

    .line 3844
    const/4 v5, 0x1

    .line 3847
    move-object/from16 v0, p0

    iget-boolean v4, v0, Ldev/flexy/controlcenter/CCView;->rowRecAnim:Z

    if-eqz v4, :cond_154

    .line 3848
    if-eqz p2, :cond_14d

    const/4 v4, 0x1

    :goto_d8
    move v13, v4

    move v7, v5

    .line 3855
    :goto_da
    move-object/from16 v0, p0

    iget-boolean v4, v0, Ldev/flexy/controlcenter/CCView;->rowsValid:Z

    if-eqz v4, :cond_2d1

    const v4, 0x3a83126f    # 0.001f

    cmpl-float v4, v12, v4

    if-lez v4, :cond_2d1

    .line 3856
    const/4 v4, 0x0

    move-object/from16 v0, p0

    iput-boolean v4, v0, Ldev/flexy/controlcenter/CCView;->lastDrawnContent:Z

    .line 3857
    move-object/from16 v0, p0

    iget v8, v0, Ldev/flexy/controlcenter/CCView;->stretch:F

    .line 3858
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->gridLeft()F

    move-result v4

    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->gridRight()F

    move-result v5

    add-float/2addr v4, v5

    const/high16 v5, 0x40000000    # 2.0f

    div-float v9, v4, v5

    .line 3859
    move-object/from16 v0, p0

    iget v4, v0, Ldev/flexy/controlcenter/CCView;->swipeSign:F

    const/4 v5, 0x0

    cmpl-float v4, v4, v5

    if-lez v4, :cond_167

    const/high16 v4, 0x3f800000    # 1.0f

    move v6, v4

    .line 3860
    :goto_109
    const/4 v4, 0x0

    const v5, 0x3d072b02    # 0.033f

    sub-float v5, v15, v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v10

    .line 3861
    const/4 v4, 0x0

    move v5, v4

    :goto_115
    const/16 v4, 0xb

    if-ge v5, v4, :cond_25b

    .line 3862
    move-object/from16 v0, p0

    iget-object v4, v0, Ldev/flexy/controlcenter/CCView;->rowA:[F

    aget v11, v4, v5

    .line 3863
    move-object/from16 v0, p0

    iget-object v4, v0, Ldev/flexy/controlcenter/CCView;->rowUsed:[Z

    aget-boolean v4, v4, v5

    if-eqz v4, :cond_12e

    const v4, 0x3a83126f    # 0.001f

    cmpg-float v4, v11, v4

    if-gtz v4, :cond_16b

    .line 3861
    :cond_12e
    :goto_12e
    add-int/lit8 v4, v5, 0x1

    move v5, v4

    goto :goto_115

    .line 3842
    :cond_132
    const v4, 0x3a83126f    # 0.001f

    const v5, 0x3d888889

    move-object/from16 v0, p0

    iget-wide v8, v0, Ldev/flexy/controlcenter/CCView;->rowRecAtNs:J

    sub-long v8, p6, v8

    long-to-float v7, v8

    const v8, 0x4e6e6b28    # 1.0E9f

    div-float/2addr v7, v8

    invoke-static {v5, v7}, Ljava/lang/Math;->min(FF)F

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v7

    goto/16 :goto_c2

    .line 3849
    :cond_14d
    const-wide/16 v6, 0x64

    move-object/from16 v0, p0

    invoke-direct {v0, v6, v7}, Ldev/flexy/controlcenter/CCView;->recordAfter(J)V

    :cond_154
    move v4, v13

    goto :goto_d8

    .line 3852
    :cond_156
    const-wide/16 v6, 0x64

    const-wide/16 v10, 0x0

    invoke-static {v10, v11, v8, v9}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v8

    sub-long/2addr v6, v8

    move-object/from16 v0, p0

    invoke-direct {v0, v6, v7}, Ldev/flexy/controlcenter/CCView;->recordAfter(J)V

    :cond_164
    move v7, v4

    goto/16 :goto_da

    .line 3859
    :cond_167
    const/high16 v4, -0x40800000    # -1.0f

    move v6, v4

    goto :goto_109

    .line 3864
    :cond_16b
    move-object/from16 v0, p0

    iget-object v4, v0, Ldev/flexy/controlcenter/CCView;->rowNodes:[Landroid/graphics/RenderNode;

    aget-object v12, v4, v5

    .line 3865
    const/16 v4, 0x8

    if-ge v5, v4, :cond_1e7

    .line 3866
    move-object/from16 v0, p0

    invoke-direct {v0, v5, v14}, Ldev/flexy/controlcenter/CCView;->rowQ(II)F

    move-result v4

    .line 3867
    invoke-static {v4}, Ldev/flexy/controlcenter/OpenRise;->scale(F)F

    move-result v17

    .line 3868
    invoke-virtual {v12, v9}, Landroid/graphics/RenderNode;->setPivotX(F)Z

    .line 3869
    move-object/from16 v0, p0

    iget v0, v0, Ldev/flexy/controlcenter/CCView;->pivotY:F

    move/from16 v18, v0

    move/from16 v0, v18

    invoke-virtual {v12, v0}, Landroid/graphics/RenderNode;->setPivotY(F)Z

    .line 3870
    const/high16 v18, 0x3f800000    # 1.0f

    const v19, 0x3f800000    # 1.0f

    mul-float v19, v19, v8

    sub-float v18, v18, v19

    mul-float v18, v18, v17

    move/from16 v0, v18

    invoke-virtual {v12, v0}, Landroid/graphics/RenderNode;->setScaleX(F)Z

    .line 3871
    const/high16 v18, 0x3f800000    # 1.0f

    add-float v18, v18, v8

    mul-float v17, v17, v18

    move/from16 v0, v17

    invoke-virtual {v12, v0}, Landroid/graphics/RenderNode;->setScaleY(F)Z

    .line 3872
    move-object/from16 v17, p0
    move/from16 v18, v4
    move/from16 v19, v15
    mul-int/lit8 v20, v5, 0x10
    add-int v20, v20, v14
    move-object/from16 v0, p0
    iget v0, v0, Ldev/flexy/controlcenter/CCView;->prog:F
    move/from16 v21, v0
    invoke-static/range {v17 .. v21}, Ldev/flexy/controlcenter/OpenRise;->dy(Ldev/flexy/controlcenter/CCView;FFIF)F
    move-result v17
    move/from16 v0, v17
    invoke-virtual {v12, v0}, Landroid/graphics/RenderNode;->setTranslationY(F)Z
    move-object/from16 v17, p0
    move/from16 v18, v4
    move/from16 v19, v9
    invoke-static/range {v17 .. v19}, Ldev/flexy/controlcenter/OpenRise;->dx(Ldev/flexy/controlcenter/CCView;FF)F
    move-result v17
    add-float v17, v17, p3
    move/from16 v0, v17
    invoke-virtual {v12, v0}, Landroid/graphics/RenderNode;->setTranslationX(F)Z

    .line 3887
    :goto_1cc
    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v4, v11}, Ljava/lang/Math;->min(FF)F

    move-result v4

    invoke-virtual {v12, v4}, Landroid/graphics/RenderNode;->setAlpha(F)Z

    .line 3888
    move-object/from16 v0, p1

    invoke-virtual {v0, v12}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V
    :try_end_1da
    .catch Ljava/lang/Throwable; {:try_start_17 .. :try_end_1da} :catch_1dc

    goto/16 :goto_12e

    .line 3914
    :catch_1dc
    move-exception v4

    .line 3915
    const-string v5, "content rows"

    move-object/from16 v0, p0

    invoke-direct {v0, v5, v4}, Ldev/flexy/controlcenter/CCView;->failRows(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 3916
    const/4 v4, -0x1

    goto/16 :goto_13

    .line 3874
    :cond_1e7
    const/16 v4, 0x8

    if-ne v5, v4, :cond_1ff

    .line 3875
    const/high16 v4, 0x3f800000    # 1.0f

    :try_start_1ed
    invoke-virtual {v12, v4}, Landroid/graphics/RenderNode;->setScaleX(F)Z

    .line 3876
    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v12, v4}, Landroid/graphics/RenderNode;->setScaleY(F)Z

    .line 3877
    const/4 v4, 0x0

    invoke-virtual {v12, v4}, Landroid/graphics/RenderNode;->setTranslationY(F)Z

    .line 3878
    move/from16 v0, p3

    invoke-virtual {v12, v0}, Landroid/graphics/RenderNode;->setTranslationX(F)Z

    goto :goto_1cc

    .line 3880
    :cond_1ff
    const/16 v4, 0x9

    if-ne v5, v4, :cond_257

    const v4, 0x3d4ccccd    # 0.05f

    .line 3881
    :goto_206
    const/high16 v17, 0x41700000    # 15.0f

    mul-float v17, v17, v6

    move-object/from16 v0, p0

    iget v0, v0, Ldev/flexy/controlcenter/CCView;->pt:F

    move/from16 v18, v0

    mul-float v17, v17, v18

    neg-float v0, v10

    move/from16 v18, v0

    div-float v4, v18, v4

    float-to-double v0, v4

    move-wide/from16 v18, v0

    invoke-static/range {v18 .. v19}, Ljava/lang/Math;->exp(D)D

    move-result-wide v18

    move-wide/from16 v0, v18

    double-to-float v4, v0

    mul-float v4, v4, v17

    .line 3882
    const/high16 v17, 0x3f800000    # 1.0f

    move/from16 v0, v17

    invoke-virtual {v12, v0}, Landroid/graphics/RenderNode;->setScaleX(F)Z

    .line 3883
    const/high16 v17, 0x3f800000    # 1.0f

    move/from16 v0, v17

    invoke-virtual {v12, v0}, Landroid/graphics/RenderNode;->setScaleY(F)Z

    .line 3884
    move-object/from16 v0, p0
    iget-object v0, v0, Ldev/flexy/controlcenter/CCView;->rowX:[F
    const/16 v18, 0x8
    aget v18, v0, v18
    move-object/from16 v17, p0
    move/from16 v19, v15
    const/16 v20, -0x1
    move-object/from16 v0, p0
    iget v0, v0, Ldev/flexy/controlcenter/CCView;->prog:F
    move/from16 v21, v0
    invoke-static/range {v17 .. v21}, Ldev/flexy/controlcenter/OpenRise;->dy(Ldev/flexy/controlcenter/CCView;FFIF)F
    move-result v17
    move/from16 v0, v17
    invoke-virtual {v12, v0}, Landroid/graphics/RenderNode;->setTranslationY(F)Z

    .line 3885
    add-float v4, v4, p3

    invoke-virtual {v12, v4}, Landroid/graphics/RenderNode;->setTranslationX(F)Z

    goto/16 :goto_1cc

    .line 3880
    :cond_257
    const v4, 0x3e051eb8    # 0.13f

    goto :goto_206

    .line 3891
    :cond_25b
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->pageColumnShown()Z

    move-result v4

    if-eqz v4, :cond_2d1

    .line 3892
    const/high16 v4, 0x3f800000    # 1.0f

    const v5, 0x3d6147ae    # 0.055f

    sub-float v5, v15, v5

    neg-float v5, v5

    const v6, 0x3dc28f5c    # 0.095f

    div-float/2addr v5, v6

    float-to-double v8, v5

    invoke-static {v8, v9}, Ljava/lang/Math;->exp(D)D

    move-result-wide v8

    double-to-float v5, v8

    sub-float/2addr v4, v5

    const v5, 0x3f83d70a    # 1.03f

    mul-float/2addr v4, v5

    invoke-static {v4}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v4

    .line 3894
    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/CCView;->rowX:[F

    const/4 v6, 0x0

    aget v5, v5, v6

    invoke-static {v5}, Ldev/flexy/controlcenter/CCView;->fadeQ(F)F

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    mul-float v4, v4, v16

    const/high16 v5, 0x3f800000    # 1.0f

    sub-float v5, v5, p8

    mul-float/2addr v4, v5

    .line 3895
    const v5, 0x3a83126f    # 0.001f

    cmpl-float v5, v4, v5

    if-lez v5, :cond_2d1

    .line 3898
    neg-float v5, v15

    const v6, 0x3e3851ec    # 0.18f

    div-float/2addr v5, v6

    float-to-double v8, v5

    invoke-static {v8, v9}, Ljava/lang/Math;->exp(D)D

    move-result-wide v8

    double-to-float v5, v8

    const v6, 0x3d23d70a    # 0.04f

    sub-float/2addr v5, v6

    const v6, 0x3f75c28f    # 0.96f

    div-float/2addr v5, v6

    .line 3900
    const/high16 v6, 0x3f800000    # 1.0f

    const v8, 0x3e6b851f    # 0.23f

    const/4 v9, 0x0

    invoke-static {v9, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    mul-float/2addr v5, v8

    sub-float v5, v6, v5

    .line 3901
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I
    :try_end_2bc
    .catch Ljava/lang/Throwable; {:try_start_1ed .. :try_end_2bc} :catch_1dc

    move-result v6

    .line 3903
    const/4 v8, 0x0

    :try_start_2be
    move-object/from16 v0, p1

    move/from16 v1, p3

    invoke-virtual {v0, v1, v8}, Landroid/graphics/Canvas;->translate(FF)V

    .line 3904
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct {v0, v1, v4, v5}, Ldev/flexy/controlcenter/CCView;->drawPageColumn(Landroid/graphics/Canvas;FF)V
    :try_end_2cc
    .catchall {:try_start_2be .. :try_end_2cc} :catchall_2f3

    .line 3906
    :try_start_2cc
    move-object/from16 v0, p1

    invoke-virtual {v0, v6}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 3912
    :cond_2d1
    if-nez v7, :cond_2ee

    move-object/from16 v0, p0

    iget-object v4, v0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    if-eqz v4, :cond_2ee

    move-object/from16 v0, p0

    iget-wide v4, v0, Ldev/flexy/controlcenter/CCView;->restSlotEnd:J

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    if-ltz v4, :cond_2ee

    move-object/from16 v0, p0

    iget-object v4, v0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    move-object/from16 v0, p0

    iget-wide v6, v0, Ldev/flexy/controlcenter/CCView;->restSlotEnd:J

    invoke-virtual {v4, v6, v7}, Ldev/flexy/controlcenter/Glass;->seek(J)V

    .line 3913
    :cond_2ee
    if-eqz v13, :cond_2fa

    const/4 v4, 0x1

    goto/16 :goto_13

    .line 3906
    :catchall_2f3
    move-exception v4

    move-object/from16 v0, p1

    invoke-virtual {v0, v6}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 3907
    throw v4
    :try_end_2fa
    .catch Ljava/lang/Throwable; {:try_start_2cc .. :try_end_2fa} :catch_1dc

    .line 3913
    :cond_2fa
    const/4 v4, 0x0

    goto/16 :goto_13

    :cond_2fd
    move v4, v12

    goto/16 :goto_63
.end method

# 3.33: how far the Control Center is open (0 while editing, in landscape or closed), for Privacy
.method privacyShown()F
    .registers 3

    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->editing:Z

    if-nez v0, :closed

    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->landscape:Z

    if-nez v0, :closed

    iget v0, p0, Ldev/flexy/controlcenter/CCView;->expansion:F

    iget v1, p0, Ldev/flexy/controlcenter/CCView;->prog:F

    mul-float/2addr v0, v1

    return v0

    :closed
    const/4 v0, 0x0

    return v0
.end method

.method drawSafely(Landroid/graphics/Canvas;)V
    .registers 28

    .prologue
    .line 3203
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->getWidth()I

    move-result v7

    .line 3204
    if-gtz v7, :cond_7

    .line 3391
    :cond_6
    :goto_6
    return-void

    .line 3205
    :cond_7
    move-object/from16 v0, p0

    iget-boolean v4, v0, Ldev/flexy/controlcenter/CCView;->notifMode:Z

    if-eqz v4, :cond_17

    .line 3207
    const-wide/16 v4, 0x0

    move-object/from16 v0, p0

    iput-wide v4, v0, Ldev/flexy/controlcenter/CCView;->lastFrame:J

    .line 3208
    invoke-direct/range {p0 .. p1}, Ldev/flexy/controlcenter/CCView;->drawNotifBand(Landroid/graphics/Canvas;)V

    goto :goto_6

    .line 3211
    :cond_17
    invoke-static {}, Ldev/flexy/controlcenter/CCView;->frameTime()J

    move-result-wide v22

    .line 3213
    move-object/from16 v0, p0

    iget-wide v4, v0, Ldev/flexy/controlcenter/CCView;->lastFrame:J

    const-wide/16 v8, 0x0

    cmp-long v4, v4, v8

    if-nez v4, :cond_2d3

    const v21, 0x3c088889

    .line 3215
    :goto_28
    move-wide/from16 v0, v22

    move-object/from16 v2, p0

    iput-wide v0, v2, Ldev/flexy/controlcenter/CCView;->lastFrame:J

    .line 3216
    move-object/from16 v0, p0

    iget v4, v0, Ldev/flexy/controlcenter/CCView;->shownFrames:I

    add-int/lit8 v4, v4, 0x1

    move-object/from16 v0, p0

    iput v4, v0, Ldev/flexy/controlcenter/CCView;->shownFrames:I

    .line 3217
    const/4 v4, 0x0

    .line 3220
    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/CCView;->loc:[I

    move-object/from16 v0, p0

    invoke-virtual {v0, v5}, Ldev/flexy/controlcenter/CCView;->getLocationOnScreen([I)V

    .line 3221
    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/CCView;->loc:[I

    const/4 v6, 0x0

    aget v5, v5, v6

    int-to-float v5, v5

    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->getTranslationX()F

    move-result v6

    sub-float/2addr v5, v6

    .line 3222
    move-object/from16 v0, p0

    iget-object v6, v0, Ldev/flexy/controlcenter/CCView;->loc:[I

    const/4 v8, 0x1

    aget v6, v6, v8

    int-to-float v6, v6

    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->getTranslationY()F

    move-result v8

    sub-float/2addr v6, v8

    .line 3223
    move-object/from16 v0, p0

    iget v8, v0, Ldev/flexy/controlcenter/CCView;->originX:F

    cmpl-float v8, v5, v8

    if-nez v8, :cond_6c

    move-object/from16 v0, p0

    iget v8, v0, Ldev/flexy/controlcenter/CCView;->originY:F

    cmpl-float v8, v6, v8

    if-eqz v8, :cond_77

    .line 3224
    :cond_6c
    move-object/from16 v0, p0

    iput v5, v0, Ldev/flexy/controlcenter/CCView;->originX:F

    .line 3225
    move-object/from16 v0, p0

    iput v6, v0, Ldev/flexy/controlcenter/CCView;->originY:F

    .line 3228
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->layoutModules()V

    .line 3230
    :cond_77
    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/CCView;->editT:Ldev/flexy/controlcenter/Glass$Spring;

    move/from16 v0, v21

    invoke-virtual {v5, v0}, Ldev/flexy/controlcenter/Glass$Spring;->step(F)Z

    move-result v5

    or-int v8, v4, v5

    .line 3231
    move-object/from16 v0, p0

    iget-object v4, v0, Ldev/flexy/controlcenter/CCView;->editT:Ldev/flexy/controlcenter/Glass$Spring;

    iget v4, v4, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    move-object/from16 v0, p0

    iget v5, v0, Ldev/flexy/controlcenter/CCView;->laidEdit:F

    sub-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const v5, 0x38d1b717    # 1.0E-4f

    cmpl-float v4, v4, v5

    if-lez v4, :cond_9c

    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->layoutModules()V

    .line 3234
    :cond_9c
    move-object/from16 v0, p0

    iget-boolean v4, v0, Ldev/flexy/controlcenter/CCView;->editing:Z

    if-nez v4, :cond_bb

    move-object/from16 v0, p0

    iget-wide v4, v0, Ldev/flexy/controlcenter/CCView;->editExitMs:J

    const-wide/16 v10, 0x0

    cmp-long v4, v4, v10

    if-eqz v4, :cond_2ee

    .line 3235
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    move-object/from16 v0, p0

    iget-wide v10, v0, Ldev/flexy/controlcenter/CCView;->editExitMs:J

    sub-long/2addr v4, v10

    const-wide/16 v10, 0x3c

    cmp-long v4, v4, v10

    if-gez v4, :cond_2ee

    :cond_bb
    const/4 v4, 0x1

    .line 3236
    :goto_bc
    move-object/from16 v0, p0

    iget-object v9, v0, Ldev/flexy/controlcenter/CCView;->editChrome:Ldev/flexy/controlcenter/Glass$Spring;

    if-eqz v4, :cond_2f1

    const/high16 v5, 0x3f800000    # 1.0f

    move v6, v5

    :goto_c5
    if-eqz v4, :cond_2f5

    const v5, 0x3d4ccccd    # 0.05f

    :goto_ca
    const/high16 v10, 0x3f800000    # 1.0f

    invoke-virtual {v9, v6, v5, v10}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 3238
    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/CCView;->editChrome:Ldev/flexy/controlcenter/Glass$Spring;

    move/from16 v0, v21

    invoke-virtual {v5, v0}, Ldev/flexy/controlcenter/Glass$Spring;->step(F)Z

    move-result v5

    or-int/2addr v5, v8

    .line 3239
    if-eqz v4, :cond_47c

    move-object/from16 v0, p0

    iget-boolean v4, v0, Ldev/flexy/controlcenter/CCView;->editing:Z

    if-nez v4, :cond_47c

    const/4 v4, 0x1

    .line 3240
    :goto_e3
    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/CCView;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    move/from16 v0, v21

    invoke-virtual {v5, v0}, Ldev/flexy/controlcenter/Glass$Spring;->step(F)Z

    move-result v5

    or-int/2addr v4, v5

    .line 3241
    move-object/from16 v0, p0

    move/from16 v1, v21

    invoke-direct {v0, v1}, Ldev/flexy/controlcenter/CCView;->stepSwipe(F)Z

    move-result v5

    or-int/2addr v4, v5

    .line 3242
    move-object/from16 v0, p0

    move-wide/from16 v1, v22

    invoke-direct {v0, v1, v2}, Ldev/flexy/controlcenter/CCView;->stepProgress(J)Z

    move-result v5

    or-int v6, v4, v5

    .line 3245
    move-object/from16 v0, p0

    iget v4, v0, Ldev/flexy/controlcenter/CCView;->expansion:F

    const/4 v5, 0x0

    cmpg-float v4, v4, v5

    if-lez v4, :cond_113

    move-object/from16 v0, p0

    iget v4, v0, Ldev/flexy/controlcenter/CCView;->prog:F

    const/4 v5, 0x0

    cmpg-float v4, v4, v5

    if-gtz v4, :cond_2fa

    .line 3246
    :cond_113
    const-wide/16 v4, 0x0

    move-object/from16 v0, p0

    iput-wide v4, v0, Ldev/flexy/controlcenter/CCView;->openShowNs:J

    .line 3250
    :cond_119
    :goto_119
    move-object/from16 v0, p0

    iget-wide v4, v0, Ldev/flexy/controlcenter/CCView;->openShowNs:J

    const-wide/16 v8, 0x0

    cmp-long v4, v4, v8

    if-eqz v4, :cond_479

    move-object/from16 v0, p0

    iget-wide v4, v0, Ldev/flexy/controlcenter/CCView;->openShowNs:J

    sub-long v4, v22, v4

    const-wide/32 v8, 0x1ad27480

    cmp-long v4, v4, v8

    if-gez v4, :cond_479

    const/4 v4, 0x1

    .line 3252
    :goto_131
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->rowsWanted()Z

    move-result v25

    .line 3253
    move-object/from16 v0, p0

    move-wide/from16 v1, v22

    move/from16 v3, v25

    invoke-direct {v0, v1, v2, v3}, Ldev/flexy/controlcenter/CCView;->stepRows(JZ)Z

    move-result v5

    or-int v10, v4, v5

    .line 3256
    move-object/from16 v0, p0

    iget v14, v0, Ldev/flexy/controlcenter/CCView;->prog:F

    .line 3258
    if-eqz v25, :cond_31d

    move-object/from16 v0, p0

    iget-boolean v4, v0, Ldev/flexy/controlcenter/CCView;->rowsSettled:Z

    if-nez v4, :cond_31d

    const/4 v4, 0x1

    .line 3259
    :goto_14e
    const/high16 v5, 0x3f800000    # 1.0f

    cmpl-float v5, v14, v5

    if-ltz v5, :cond_320

    if-nez v4, :cond_320

    const/16 v16, 0x1

    .line 3260
    :goto_158
    if-nez v16, :cond_324

    move-object/from16 v0, p0

    iget v4, v0, Ldev/flexy/controlcenter/CCView;->expansion:F

    const/4 v5, 0x0

    cmpl-float v4, v4, v5

    if-lez v4, :cond_324

    const/4 v4, 0x1

    .line 3266
    :goto_164
    sput-boolean v4, Ldev/flexy/controlcenter/CCView;->motionNow:Z

    .line 3269
    move-object/from16 v0, p0

    iget-object v4, v0, Ldev/flexy/controlcenter/CCView;->swipe:Ldev/flexy/controlcenter/Glass$Spring;

    iget v4, v4, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    move-object/from16 v0, p0

    iget v5, v0, Ldev/flexy/controlcenter/CCView;->swipeSign:F

    mul-float/2addr v4, v5

    const/high16 v5, 0x3f800000    # 1.0f

    int-to-float v6, v7

    invoke-static {v5, v6}, Ljava/lang/Math;->max(FF)F

    move-result v5

    div-float/2addr v4, v5

    invoke-static {v4}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v4

    .line 3270
    move-object/from16 v0, p0

    iget v5, v0, Ldev/flexy/controlcenter/CCView;->slide:F

    invoke-static {v5, v4}, Ljava/lang/Math;->max(FF)F

    move-result v15

    .line 3271
    move-object/from16 v0, p0

    iget-object v4, v0, Ldev/flexy/controlcenter/CCView;->swipe:Ldev/flexy/controlcenter/Glass$Spring;

    iget v4, v4, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    move-object/from16 v0, p0

    iget v5, v0, Ldev/flexy/controlcenter/CCView;->slide:F

    int-to-float v6, v7

    mul-float/2addr v5, v6

    move-object/from16 v0, p0

    iget v6, v0, Ldev/flexy/controlcenter/CCView;->swipeSign:F

    mul-float/2addr v5, v6

    add-float v19, v4, v5

    .line 3274
    move-object/from16 v0, p0

    move-wide/from16 v1, v22

    invoke-direct {v0, v1, v2}, Ldev/flexy/controlcenter/CCView;->openSeconds(J)F

    move-result v4

    invoke-static {v4, v14}, Ldev/flexy/controlcenter/CCView;->openAlpha(FF)F

    move-result v4

    .line 3275
    const/high16 v5, 0x3f800000    # 1.0f

    sub-float/2addr v5, v15

    mul-float/2addr v4, v5

    move-object/from16 v0, p0

    iput v4, v0, Ldev/flexy/controlcenter/CCView;->moduleAlpha:F

    .line 3276
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->expandedProgress()F

    move-result v12

    .line 3279
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->pageShare()F

    move-result v4

    .line 3280
    const v5, 0x3e99999a    # 0.3f

    div-float v5, v14, v5

    invoke-static {v5}, Ldev/flexy/controlcenter/Style;->easeOut(F)F

    move-result v5

    .line 3281
    const v6, 0x3ee66666    # 0.45f

    div-float v6, v5, v6

    invoke-static {v6}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v6

    mul-float v17, v6, v4

    .line 3282
    const v6, 0x3e99999a    # 0.3f

    sub-float/2addr v5, v6

    const v6, 0x3f333333    # 0.7f

    div-float/2addr v5, v6

    invoke-static {v5}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v5

    mul-float v18, v5, v4

    .line 3283
    invoke-static {v14}, Ldev/flexy/controlcenter/SystemBlur;->dimDrive(F)F

    move-result v5

    invoke-static {v4}, Ldev/flexy/controlcenter/NotifCenter;->dimShare(F)F

    move-result v6

    mul-float v20, v5, v6

    .line 3284
    const v5, 0x3e99999a    # 0.3f

    div-float v5, v14, v5

    invoke-static {v5}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v5

    mul-float/2addr v5, v4

    .line 3286
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->followMode()Z

    .line 3287
    move-object/from16 v0, p0

    iget v4, v0, Ldev/flexy/controlcenter/CCView;->bdMode:I

    const/4 v6, 0x2

    if-eq v4, v6, :cond_32c

    .line 3291
    move-object/from16 v0, p0

    iget-object v4, v0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    if-eqz v4, :cond_204

    move-object/from16 v0, p0

    iget-object v4, v0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    move-object/from16 v0, p0

    invoke-virtual {v4, v0}, Ldev/flexy/controlcenter/Glass;->beginFrame(Landroid/view/View;)V

    .line 3292
    :cond_204
    move-object/from16 v0, p0

    iget v4, v0, Ldev/flexy/controlcenter/CCView;->bdMode:I

    if-nez v4, :cond_327

    const/high16 v4, 0x3f000000    # 0.5f

    :goto_20c
    mul-float v4, v4, v20

    invoke-static {v4}, Ldev/flexy/controlcenter/CCView;->noteDim(F)V

    .line 3294
    const v5, 0x3b03126f    # 0.002f

    cmpl-float v5, v4, v5

    if-lez v5, :cond_243

    .line 3295
    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/CCView;->dimPaint:Landroid/graphics/Paint;

    const/high16 v6, -0x1000000

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 3296
    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/CCView;->dimPaint:Landroid/graphics/Paint;

    const/high16 v6, 0x437f0000    # 255.0f

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-static {v8, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    mul-float/2addr v4, v6

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-virtual {v5, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 3297
    const/4 v5, 0x0

    const/4 v6, 0x0

    int-to-float v7, v7

    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->getHeight()I

    move-result v4

    int-to-float v8, v4

    move-object/from16 v0, p0

    iget-object v9, v0, Ldev/flexy/controlcenter/CCView;->dimPaint:Landroid/graphics/Paint;

    move-object/from16 v4, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    :cond_243
    move v13, v10

    .line 3325
    :goto_244
    move-object/from16 v0, p0

    move/from16 v1, v16

    invoke-direct {v0, v1, v15}, Ldev/flexy/controlcenter/CCView;->updateEdge(ZF)V

    .line 3329
    move-object/from16 v0, p0

    iget v4, v0, Ldev/flexy/controlcenter/CCView;->swipeSign:F

    const/4 v5, 0x0

    cmpl-float v4, v4, v5

    if-lez v4, :cond_3cd

    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->gridRight()F

    move-result v4

    :goto_258
    move-object/from16 v0, p0

    iput v4, v0, Ldev/flexy/controlcenter/CCView;->pivotX:F

    .line 3330
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->gridRestTop()F

    move-result v4

    move-object/from16 v0, p0

    iput v4, v0, Ldev/flexy/controlcenter/CCView;->pivotY:F

    .line 3333
    if-eqz v25, :cond_3d6

    if-nez v16, :cond_3d6

    .line 3334
    const/high16 v4, 0x3f800000    # 1.0f

    cmpl-float v4, v14, v4

    if-ltz v4, :cond_3d3

    const/4 v6, 0x1

    :goto_26f
    move-object/from16 v4, p0

    move-object/from16 v5, p1

    move/from16 v7, v19

    move v8, v15

    move/from16 v9, v21

    move-wide/from16 v10, v22

    invoke-direct/range {v4 .. v12}, Ldev/flexy/controlcenter/CCView;->drawRowsLayer(Landroid/graphics/Canvas;ZFFFJF)I

    move-result v4

    .line 3335
    :goto_27e
    if-ltz v4, :cond_3dc

    .line 3336
    if-lez v4, :cond_3d9

    const/4 v4, 0x1

    :goto_283
    or-int/2addr v4, v13

    move v5, v4

    .line 3347
    :goto_285
    const/4 v7, 0x0

    .line 3348
    move-object/from16 v0, p0

    iget-object v4, v0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    if-eqz v4, :cond_29e

    .line 3349
    move-object/from16 v0, p0

    iget-object v6, v0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    move-object/from16 v0, p0

    iget-object v4, v0, Ldev/flexy/controlcenter/CCView;->panels:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_407

    const/4 v4, 0x0

    :goto_29b
    invoke-virtual {v6, v4}, Ldev/flexy/controlcenter/Glass;->setCover(I)V

    .line 3351
    :cond_29e
    const/4 v4, 0x0

    move v6, v4

    :goto_2a0
    move-object/from16 v0, p0

    iget-object v4, v0, Ldev/flexy/controlcenter/CCView;->panels:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-ge v6, v4, :cond_433

    .line 3352
    move-object/from16 v0, p0

    iget-object v4, v0, Ldev/flexy/controlcenter/CCView;->panels:Ljava/util/List;

    invoke-interface {v4, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ldev/flexy/controlcenter/Panel;

    .line 3354
    :try_start_2b4
    move-object/from16 v0, p0

    move/from16 v1, v21

    invoke-virtual {v4, v0, v1}, Ldev/flexy/controlcenter/Panel;->step(Ldev/flexy/controlcenter/CCView;F)Z

    move-result v8

    or-int/2addr v7, v8

    .line 3355
    iget-boolean v8, v4, Ldev/flexy/controlcenter/Panel;->closing:Z

    if-eqz v8, :cond_40a

    invoke-virtual {v4}, Ldev/flexy/controlcenter/Panel;->closed()Z

    move-result v8

    if-eqz v8, :cond_40a

    .line 3356
    move-object/from16 v0, p0

    invoke-direct {v0, v4}, Ldev/flexy/controlcenter/CCView;->removePanel(Ldev/flexy/controlcenter/Panel;)V
    :try_end_2cc
    .catch Ljava/lang/Throwable; {:try_start_2b4 .. :try_end_2cc} :catch_417

    .line 3357
    const/4 v7, 0x1

    .line 3358
    add-int/lit8 v6, v6, -0x1

    .line 3351
    :cond_2cf
    :goto_2cf
    add-int/lit8 v4, v6, 0x1

    move v6, v4

    goto :goto_2a0

    .line 3214
    :cond_2d3
    const v4, 0x3a83126f    # 0.001f

    const v5, 0x3d888889

    move-object/from16 v0, p0

    iget-wide v8, v0, Ldev/flexy/controlcenter/CCView;->lastFrame:J

    sub-long v8, v22, v8

    long-to-float v6, v8

    const v8, 0x4e6e6b28    # 1.0E9f

    div-float/2addr v6, v8

    invoke-static {v5, v6}, Ljava/lang/Math;->min(FF)F

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v21

    goto/16 :goto_28

    .line 3235
    :cond_2ee
    const/4 v4, 0x0

    goto/16 :goto_bc

    .line 3236
    :cond_2f1
    const/4 v5, 0x0

    move v6, v5

    goto/16 :goto_c5

    :cond_2f5
    const v5, 0x3dcccccd    # 0.1f

    goto/16 :goto_ca

    .line 3247
    :cond_2fa
    move-object/from16 v0, p0

    iget-wide v4, v0, Ldev/flexy/controlcenter/CCView;->openShowNs:J

    const-wide/16 v8, 0x0

    cmp-long v4, v4, v8

    if-nez v4, :cond_119

    .line 3248
    move-object/from16 v0, p0

    iget v4, v0, Ldev/flexy/controlcenter/CCView;->prog:F

    const v5, 0x3f7d70a4    # 0.99f

    cmpl-float v4, v4, v5

    if-ltz v4, :cond_31a

    const-wide/32 v4, 0x1ad27480

    sub-long v4, v22, v4

    :goto_314
    move-object/from16 v0, p0

    iput-wide v4, v0, Ldev/flexy/controlcenter/CCView;->openShowNs:J

    goto/16 :goto_119

    :cond_31a
    move-wide/from16 v4, v22

    goto :goto_314

    .line 3258
    :cond_31d
    const/4 v4, 0x0

    goto/16 :goto_14e

    .line 3259
    :cond_320
    const/16 v16, 0x0

    goto/16 :goto_158

    .line 3260
    :cond_324
    const/4 v4, 0x0

    goto/16 :goto_164

    .line 3292
    :cond_327
    const v4, 0x3f5c28f6    # 0.86f

    goto/16 :goto_20c

    .line 3301
    :cond_32c
    invoke-static {}, Ldev/flexy/controlcenter/CCView;->noteNoDim()V

    move-object/from16 v0, p0

    iget-object v4, v0, Ldev/flexy/controlcenter/CCView;->backdrop:Ldev/flexy/controlcenter/BackdropPainter;

    invoke-virtual {v4}, Ldev/flexy/controlcenter/BackdropPainter;->usable()Ldev/flexy/controlcenter/Backdrop$Snapshot;

    move-result-object v6

    .line 3302
    move-object/from16 v0, p0

    iget-object v4, v0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    if-eqz v4, :cond_476

    .line 3303
    if-eqz v16, :cond_3ba

    const/4 v4, 0x0

    :goto_33d
    move-object/from16 v0, p0

    invoke-direct {v0, v6, v4}, Ldev/flexy/controlcenter/CCView;->glassInput(Ldev/flexy/controlcenter/Backdrop$Snapshot;I)Z

    move-result v4

    or-int/2addr v4, v10

    .line 3304
    move-object/from16 v0, p0

    iget-object v6, v0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    move-object/from16 v0, p0

    invoke-virtual {v6, v0}, Ldev/flexy/controlcenter/Glass;->beginFrame(Landroid/view/View;)V

    move v13, v4

    .line 3308
    :goto_34e
    move-object/from16 v0, p0

    iget-object v4, v0, Ldev/flexy/controlcenter/CCView;->backdrop:Ldev/flexy/controlcenter/BackdropPainter;

    invoke-virtual {v4}, Ldev/flexy/controlcenter/BackdropPainter;->appear()F

    move-result v4

    .line 3309
    const/high16 v6, 0x3f800000    # 1.0f

    cmpg-float v6, v4, v6

    if-gez v6, :cond_393

    const/4 v6, 0x0

    cmpl-float v6, v5, v6

    if-lez v6, :cond_393

    .line 3310
    move-object/from16 v0, p0

    iget-object v6, v0, Ldev/flexy/controlcenter/CCView;->scrim:Landroid/graphics/Paint;

    const/high16 v8, 0x61000000

    invoke-virtual {v6, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 3311
    move-object/from16 v0, p0

    iget-object v6, v0, Ldev/flexy/controlcenter/CCView;->scrim:Landroid/graphics/Paint;

    const/high16 v8, 0x61000000

    invoke-static {v8}, Landroid/graphics/Color;->alpha(I)I

    move-result v8

    int-to-float v8, v8

    mul-float/2addr v5, v8

    const/high16 v8, 0x3f800000    # 1.0f

    sub-float v4, v8, v4

    mul-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-virtual {v6, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 3312
    const/4 v5, 0x0

    const/4 v6, 0x0

    int-to-float v7, v7

    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->getHeight()I

    move-result v4

    int-to-float v8, v4

    move-object/from16 v0, p0

    iget-object v9, v0, Ldev/flexy/controlcenter/CCView;->scrim:Landroid/graphics/Paint;

    move-object/from16 v4, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 3314
    :cond_393
    move-object/from16 v0, p0

    iget-boolean v4, v0, Ldev/flexy/controlcenter/CCView;->tablet:Z

    if-eqz v4, :cond_3bc

    .line 3316
    move-object/from16 v0, p0

    iget-object v4, v0, Ldev/flexy/controlcenter/CCView;->backdrop:Ldev/flexy/controlcenter/BackdropPainter;

    const/4 v5, 0x0

    move-object/from16 v0, p0

    invoke-virtual {v0, v5}, Ldev/flexy/controlcenter/CCView;->sx(F)F

    move-result v9

    const/high16 v5, 0x42300000    # 44.0f

    move-object/from16 v0, p0

    iget v6, v0, Ldev/flexy/controlcenter/CCView;->pt:F

    mul-float v10, v5, v6

    const/4 v11, 0x1

    move-object/from16 v5, p1

    move/from16 v6, v17

    move/from16 v7, v18

    move/from16 v8, v20

    invoke-virtual/range {v4 .. v11}, Ldev/flexy/controlcenter/BackdropPainter;->drawBand(Landroid/graphics/Canvas;FFFFFZ)Z

    goto/16 :goto_244

    .line 3303
    :cond_3ba
    const/4 v4, 0x1

    goto :goto_33d

    .line 3318
    :cond_3bc
    move-object/from16 v0, p0

    iget-object v4, v0, Ldev/flexy/controlcenter/CCView;->backdrop:Ldev/flexy/controlcenter/BackdropPainter;

    move-object/from16 v0, p1

    move/from16 v1, v17

    move/from16 v2, v18

    move/from16 v3, v20

    invoke-virtual {v4, v0, v1, v2, v3}, Ldev/flexy/controlcenter/BackdropPainter;->drawBackground(Landroid/graphics/Canvas;FFF)Z

    goto/16 :goto_244

    .line 3329
    :cond_3cd
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->gridLeft()F

    move-result v4

    goto/16 :goto_258

    .line 3334
    :cond_3d3
    const/4 v6, 0x0

    goto/16 :goto_26f

    :cond_3d6
    const/4 v4, -0x1

    goto/16 :goto_27e

    .line 3336
    :cond_3d9
    const/4 v4, 0x0

    goto/16 :goto_283

    .line 3338
    :cond_3dc
    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    mul-float/2addr v5, v14

    add-float v18, v4, v5

    .line 3339
    const/high16 v4, -0x3dc80000    # -46.0f

    move-object/from16 v0, p0

    iget v5, v0, Ldev/flexy/controlcenter/CCView;->pt:F

    mul-float/2addr v4, v5

    const/high16 v5, 0x3f800000    # 1.0f

    sub-float/2addr v5, v14

    mul-float v20, v4, v5

    .line 3340
    move-object/from16 v0, p0

    iget v0, v0, Ldev/flexy/controlcenter/CCView;->moduleAlpha:F

    move/from16 v17, v0

    move-object/from16 v14, p0

    move-object/from16 v15, p1

    move/from16 v24, v12

    invoke-direct/range {v14 .. v24}, Ldev/flexy/controlcenter/CCView;->drawContentLayer(Landroid/graphics/Canvas;ZFFFFFJF)Z

    move-result v4

    or-int/2addr v4, v13

    .line 3342
    const/4 v5, 0x1

    move-object/from16 v0, p0

    iput-boolean v5, v0, Ldev/flexy/controlcenter/CCView;->lastDrawnContent:Z

    move v5, v4

    goto/16 :goto_285

    .line 3349
    :cond_407
    const/4 v4, 0x1

    goto/16 :goto_29b

    .line 3361
    :cond_40a
    :try_start_40a
    move-object/from16 v0, p0

    iget v8, v0, Ldev/flexy/controlcenter/CCView;->moduleAlpha:F

    move-object/from16 v0, p1

    move-object/from16 v1, p0

    invoke-virtual {v4, v0, v1, v8}, Ldev/flexy/controlcenter/Panel;->draw(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    :try_end_415
    .catch Ljava/lang/Throwable; {:try_start_40a .. :try_end_415} :catch_417

    goto/16 :goto_2cf

    .line 3362
    :catch_417
    move-exception v8

    .line 3364
    const-string v9, "panel"

    invoke-static {v9, v8}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 3365
    move-object/from16 v0, p0

    iget-object v8, v0, Ldev/flexy/controlcenter/CCView;->panels:Ljava/util/List;

    invoke-interface {v8, v4}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2cf

    .line 3366
    add-int/lit8 v6, v6, -0x1

    .line 3368
    :try_start_429
    move-object/from16 v0, p0

    invoke-virtual {v4, v0}, Ldev/flexy/controlcenter/Panel;->detach(Ldev/flexy/controlcenter/CCView;)V
    :try_end_42e
    .catch Ljava/lang/Throwable; {:try_start_429 .. :try_end_42e} :catch_430

    goto/16 :goto_2cf

    .line 3369
    :catch_430
    move-exception v4

    goto/16 :goto_2cf

    .line 3374
    :cond_433
    move-object/from16 v0, p0

    iget-object v4, v0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    if-eqz v4, :cond_441

    move-object/from16 v0, p0

    iget-object v4, v0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    const/4 v6, 0x0

    invoke-virtual {v4, v6}, Ldev/flexy/controlcenter/Glass;->setCover(I)V

    .line 3375
    :cond_441
    move-object/from16 v0, p0

    iput-boolean v7, v0, Ldev/flexy/controlcenter/CCView;->panelsMoved:Z

    .line 3376
    or-int v4, v5, v7

    .line 3378
    const/4 v5, 0x1

    invoke-static {v5}, Ldev/flexy/controlcenter/SystemBlur;->update(Z)V

    .line 3379
    if-eqz v4, :cond_458

    .line 3380
    const/4 v4, 0x1

    move-object/from16 v0, p0

    invoke-direct {v0, v4}, Ldev/flexy/controlcenter/CCView;->boostFrameRate(Z)V

    .line 3381
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->postInvalidateOnAnimation()V

    goto/16 :goto_6

    .line 3384
    :cond_458
    const/4 v4, 0x0

    move-object/from16 v0, p0

    invoke-direct {v0, v4}, Ldev/flexy/controlcenter/CCView;->boostFrameRate(Z)V

    .line 3386
    const-wide/16 v4, 0x0

    move-object/from16 v0, p0

    iput-wide v4, v0, Ldev/flexy/controlcenter/CCView;->lastFrame:J

    .line 3389
    if-eqz v16, :cond_6

    if-eqz v25, :cond_6

    move-object/from16 v0, p0

    iget v4, v0, Ldev/flexy/controlcenter/CCView;->expansion:F

    const/4 v5, 0x0

    cmpl-float v4, v4, v5

    if-lez v4, :cond_6

    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->scheduleRowsIdle()V

    goto/16 :goto_6

    :cond_476
    move v13, v10

    goto/16 :goto_34e

    :cond_479
    move v4, v6

    goto/16 :goto_131

    :cond_47c
    move v4, v5

    goto/16 :goto_e3
.end method

.method private drawStatusRow(Landroid/graphics/Canvas;Landroid/graphics/Canvas;F)V
    .registers 6

    .prologue
    .line 5019
    :try_start_0
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->statusRow:Ldev/flexy/controlcenter/StatusRow;

    invoke-virtual {v0, p1, p2, p0, p3}, Ldev/flexy/controlcenter/StatusRow;->draw(Landroid/graphics/Canvas;Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;F)V
    :try_end_5
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_5} :catch_6

    .line 5023
    :goto_5
    return-void

    .line 5020
    :catch_6
    move-exception v0

    .line 5021
    const-string v1, "status row"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Features;->failed(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_5
.end method

.method private dropEdge(Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 3573
    const/4 v0, 0x0

    :try_start_1
    iput-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->edgeArmed:Z

    .line 3574
    const/4 v0, -0x1

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->edgeCapRot:I

    .line 3575
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->edgeCapture:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/CCView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 3576
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    if-eqz v0, :cond_1a

    .line 3577
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/Glass;->setEdgeStrength(F)V

    .line 3578
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/Glass;->clearEdgeBackdrop()V

    .line 3580
    :cond_1a
    invoke-static {p1}, Ldev/flexy/controlcenter/Backdrop;->dropEdge(Ljava/lang/String;)V
    :try_end_1d
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1d} :catch_1e

    .line 3584
    :goto_1d
    return-void

    .line 3581
    :catch_1e
    move-exception v0

    .line 3582
    const-string v1, "edge drop"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_1d
.end method

.method private edgeCaptureNow()V
    .registers 3

    .prologue
    .line 3558
    :try_start_0
    sget-boolean v0, Ldev/flexy/controlcenter/CCView;->edgeRefract:Z

    if-eqz v0, :cond_8

    iget v0, p0, Ldev/flexy/controlcenter/CCView;->bdMode:I

    if-eqz v0, :cond_9

    .line 3564
    :cond_8
    :goto_8
    return-void

    .line 3559
    :cond_9
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->shown()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-static {}, Ldev/flexy/controlcenter/CCView;->inMotion()Z

    move-result v0

    if-nez v0, :cond_8

    iget v0, p0, Ldev/flexy/controlcenter/CCView;->prog:F

    const/high16 v1, 0x3f800000    # 1.0f

    cmpg-float v0, v0, v1

    if-ltz v0, :cond_8

    .line 3560
    const-string v0, "edge refraction"

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/Backdrop;->requestEdge(Landroid/view/View;Ljava/lang/String;)V
    :try_end_22
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_22} :catch_23

    goto :goto_8

    .line 3561
    :catch_23
    move-exception v0

    .line 3562
    const-string v1, "edge capture"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_8
.end method

.method static edgeRefractOn()Z
    .registers 1

    .prologue
    .line 3518
    sget-boolean v0, Ldev/flexy/controlcenter/CCView;->edgeRefract:Z

    return v0
.end method

.method private endEpisode(JZ)V
    .registers 13

    .prologue
    .line 3123
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->epKind:I

    .line 3124
    const/4 v1, 0x0

    iput v1, p0, Ldev/flexy/controlcenter/CCView;->epKind:I

    .line 3125
    iget v1, p0, Ldev/flexy/controlcenter/CCView;->epFrames:I

    if-nez v1, :cond_a

    .line 3193
    :cond_9
    :goto_9
    return-void

    .line 3126
    :cond_a
    const/4 v1, 0x1

    if-ne v0, v1, :cond_14a

    const/4 v0, 0x1

    move v3, v0

    .line 3127
    :goto_f
    if-eqz v3, :cond_14e

    iget-wide v0, p0, Ldev/flexy/controlcenter/CCView;->epClosedMs:J

    const-wide/16 v4, 0x0

    cmp-long v0, v0, v4

    if-ltz v0, :cond_21

    iget-wide v0, p0, Ldev/flexy/controlcenter/CCView;->epClosedMs:J

    const-wide/16 v4, 0x2710

    cmp-long v0, v0, v4

    if-ltz v0, :cond_14e

    :cond_21
    const/4 v0, 0x1

    move v2, v0

    .line 3128
    :goto_23
    if-nez v3, :cond_152

    sget-wide v0, Ldev/flexy/controlcenter/CCView;->saidClose:J

    .line 3129
    :goto_27
    sub-long v0, p1, v0

    const-wide/32 v4, 0xea60

    cmp-long v0, v0, v4

    if-ltz v0, :cond_9

    .line 3130
    if-nez v3, :cond_15c

    sput-wide p1, Ldev/flexy/controlcenter/CCView;->saidClose:J

    .line 3133
    :goto_34
    new-instance v1, Ljava/lang/StringBuilder;

    const/16 v0, 0x1e0

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 3134
    if-eqz v3, :cond_18f

    .line 3135
    const-string v0, "open ("

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    if-eqz v2, :cond_166

    const-string v0, "cold"

    :goto_47
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", closed "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3136
    iget-wide v4, p0, Ldev/flexy/controlcenter/CCView;->epClosedMs:J

    const-wide/16 v6, 0x0

    cmp-long v0, v4, v6

    if-gez v0, :cond_16a

    const-string v0, "since attach"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3139
    :goto_5d
    if-eqz p3, :cond_64

    const-string v0, ", closed again before it was open"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3143
    :cond_64
    :goto_64
    const-string v0, "; content "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3144
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->epReadyWhy:I

    if-gez v0, :cond_1ae

    .line 3145
    const-string v0, "ready (recorded "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v0, p0, Ldev/flexy/controlcenter/CCView;->epReadyMode:I

    if-nez v0, :cond_1a1

    const-string v0, "while hidden"

    :goto_79
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3147
    iget-wide v4, p0, Ldev/flexy/controlcenter/CCView;->epReadyAgoMs:J

    const-wide/16 v6, 0x0

    cmp-long v0, v4, v6

    if-ltz v0, :cond_95

    const/16 v0, 0x20

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v4, p0, Ldev/flexy/controlcenter/CCView;->epReadyAgoMs:J

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " ms before"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3148
    :cond_95
    const/16 v0, 0x29

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 3154
    :goto_9a
    const-string v0, "; backdrop "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Ldev/flexy/controlcenter/CCView;->epMode:I

    invoke-static {v2}, Ldev/flexy/controlcenter/SystemBlur;->name(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", captures "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 3155
    invoke-static {}, Ldev/flexy/controlcenter/Backdrop;->captures()I

    move-result v2

    iget v4, p0, Ldev/flexy/controlcenter/CCView;->epCaptures:I

    sub-int/2addr v2, v4

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "; glass "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3156
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->epMode:I

    const/4 v2, 0x2

    if-eq v0, v2, :cond_1cd

    .line 3157
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->liveGlass()Z

    move-result v0

    if-eqz v0, :cond_1c9

    iget v0, p0, Ldev/flexy/controlcenter/CCView;->epMode:I

    const/4 v2, 0x1

    if-ne v0, v2, :cond_1c5

    const-string v0, "solid"

    :goto_d2
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3162
    :goto_d5
    const-string v0, "; motion "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->epRows:Z

    if-eqz v0, :cond_1ec

    const-string v0, "iOS (rows)"

    :goto_e1
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3163
    const-string v0, "): "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Ldev/flexy/controlcenter/CCView;->epFrames:I

    .line 3164
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " frames over "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3165
    iget-wide v4, p0, Ldev/flexy/controlcenter/CCView;->epPrevNs:J

    iget-wide v6, p0, Ldev/flexy/controlcenter/CCView;->epFirstNs:J

    sub-long/2addr v4, v6

    invoke-static {v1, v4, v5}, Ldev/flexy/controlcenter/CCView;->ms(Ljava/lang/StringBuilder;J)V

    .line 3166
    const-string v0, " ms, longest gap "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3167
    iget-wide v4, p0, Ldev/flexy/controlcenter/CCView;->epMaxGapNs:J

    invoke-static {v1, v4, v5}, Ldev/flexy/controlcenter/CCView;->ms(Ljava/lang/StringBuilder;J)V

    .line 3168
    const-string v0, " ms, "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Ldev/flexy/controlcenter/CCView;->epOver12:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " gaps over 12.5 ms, "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Ldev/flexy/controlcenter/CCView;->epOver25:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " over 25 ms; first frames drawn in "

    .line 3169
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3170
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->epFrames:I

    const/4 v2, 0x5

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 3171
    const/4 v0, 0x0

    :goto_12c
    if-ge v0, v2, :cond_1f0

    .line 3172
    if-lez v0, :cond_135

    const-string v4, ", "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3173
    :cond_135
    iget-object v4, p0, Ldev/flexy/controlcenter/CCView;->epDrawMs:[F

    aget v4, v4, v0

    const/high16 v5, 0x41200000    # 10.0f

    mul-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    int-to-float v4, v4

    const/high16 v5, 0x41200000    # 10.0f

    div-float/2addr v4, v5

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    .line 3171
    add-int/lit8 v0, v0, 0x1

    goto :goto_12c

    .line 3126
    :cond_14a
    const/4 v0, 0x0

    move v3, v0

    goto/16 :goto_f

    .line 3127
    :cond_14e
    const/4 v0, 0x0

    move v2, v0

    goto/16 :goto_23

    .line 3128
    :cond_152
    if-eqz v2, :cond_158

    sget-wide v0, Ldev/flexy/controlcenter/CCView;->saidCold:J

    goto/16 :goto_27

    :cond_158
    sget-wide v0, Ldev/flexy/controlcenter/CCView;->saidWarm:J

    goto/16 :goto_27

    .line 3131
    :cond_15c
    if-eqz v2, :cond_162

    sput-wide p1, Ldev/flexy/controlcenter/CCView;->saidCold:J

    goto/16 :goto_34

    .line 3132
    :cond_162
    sput-wide p1, Ldev/flexy/controlcenter/CCView;->saidWarm:J

    goto/16 :goto_34

    .line 3135
    :cond_166
    const-string v0, "warm"

    goto/16 :goto_47

    .line 3137
    :cond_16a
    iget-wide v4, p0, Ldev/flexy/controlcenter/CCView;->epClosedMs:J

    const-wide/16 v6, 0x2710

    cmp-long v0, v4, v6

    if-ltz v0, :cond_182

    iget-wide v4, p0, Ldev/flexy/controlcenter/CCView;->epClosedMs:J

    const-wide/16 v6, 0x3e8

    div-long/2addr v4, v6

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " s"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_5d

    .line 3138
    :cond_182
    iget-wide v4, p0, Ldev/flexy/controlcenter/CCView;->epClosedMs:J

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " ms"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_5d

    .line 3141
    :cond_18f
    const-string v0, "close ("

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-eqz p3, :cond_19e

    const-string v0, "closed"

    :goto_199
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_64

    :cond_19e
    const-string v0, "back to open"

    goto :goto_199

    .line 3146
    :cond_1a1
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->epReadyMode:I

    const/4 v4, 0x2

    if-ne v0, v4, :cond_1aa

    const-string v0, "at rest"

    goto/16 :goto_79

    :cond_1aa
    const-string v0, "in a motion"

    goto/16 :goto_79

    .line 3150
    :cond_1ae
    const-string v0, "not ready ("

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Ldev/flexy/controlcenter/CCView;->REC_NAMES:[Ljava/lang/String;

    iget v4, p0, Ldev/flexy/controlcenter/CCView;->epReadyWhy:I

    aget-object v2, v2, v4

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v2, 0x29

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto/16 :goto_9a

    .line 3157
    :cond_1c5
    const-string v0, "live"

    goto/16 :goto_d2

    :cond_1c9
    const-string v0, "flat"

    goto/16 :goto_d2

    .line 3159
    :cond_1cd
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->epLiquid:Z

    if-eqz v0, :cond_1e6

    const-string v0, "liquid"

    :goto_1d3
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 3160
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->epLiquid:Z

    if-eqz v0, :cond_1e9

    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->epAged:Z

    if-eqz v0, :cond_1e9

    const-string v0, " (kept capture)"

    :goto_1e1
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_d5

    .line 3159
    :cond_1e6
    const-string v0, "flat"

    goto :goto_1d3

    .line 3160
    :cond_1e9
    const-string v0, ""

    goto :goto_1e1

    .line 3162
    :cond_1ec
    const-string v0, "simple"

    goto/16 :goto_e1

    .line 3175
    :cond_1f0
    const-string v0, " ms"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3176
    const/4 v0, 0x1

    if-le v2, v0, :cond_21e

    .line 3177
    const-string v0, ", "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3178
    const/4 v0, 0x1

    :goto_1fe
    if-ge v0, v2, :cond_219

    .line 3179
    const/4 v4, 0x1

    if-le v0, v4, :cond_208

    const-string v4, ", "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3180
    :cond_208
    iget-object v4, p0, Ldev/flexy/controlcenter/CCView;->epAtNs:[J

    aget-wide v4, v4, v0

    iget-object v6, p0, Ldev/flexy/controlcenter/CCView;->epAtNs:[J

    add-int/lit8 v7, v0, -0x1

    aget-wide v6, v6, v7

    sub-long/2addr v4, v6

    invoke-static {v1, v4, v5}, Ldev/flexy/controlcenter/CCView;->ms(Ljava/lang/StringBuilder;J)V

    .line 3178
    add-int/lit8 v0, v0, 0x1

    goto :goto_1fe

    .line 3182
    :cond_219
    const-string v0, " ms apart"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3184
    :cond_21e
    const-string v0, "; content recorded in the motion "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Ldev/flexy/controlcenter/CCView;->epRecords:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 3185
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->epWhy:[I

    iget v2, p0, Ldev/flexy/controlcenter/CCView;->epRecords:I

    iget-wide v4, p0, Ldev/flexy/controlcenter/CCView;->epRecMaxNs:J

    invoke-static {v1, v0, v2, v4, v5}, Ldev/flexy/controlcenter/CCView;->appendWhy(Ljava/lang/StringBuilder;[IIJ)V

    .line 3186
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->epHeld:Z

    if-eqz v0, :cond_23b

    const-string v0, ", Controls or a refresh held for rest"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3187
    :cond_23b
    iget-wide v4, p0, Ldev/flexy/controlcenter/CCView;->pullMs:J

    const-wide/16 v6, 0x0

    cmp-long v0, v4, v6

    if-ltz v0, :cond_27e

    if-eqz v3, :cond_287

    iget v0, p0, Ldev/flexy/controlcenter/CCView;->pullDir:I

    if-lez v0, :cond_27e

    .line 3188
    :goto_249
    const-string v0, "; One UI\'s pull "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-eqz v3, :cond_28c

    const-string v0, "0 -> 1"

    :goto_253
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " in "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v2, p0, Ldev/flexy/controlcenter/CCView;->pullMs:J

    .line 3189
    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " ms, "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Ldev/flexy/controlcenter/CCView;->pullUpdates:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " updates, finger "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 3190
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->pullFinger:Z

    if-eqz v0, :cond_28f

    const-string v0, "on"

    :goto_27b
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3192
    :cond_27e
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/XLog;->debug(Ljava/lang/String;)V

    goto/16 :goto_9

    .line 3187
    :cond_287
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->pullDir:I

    if-gez v0, :cond_27e

    goto :goto_249

    .line 3188
    :cond_28c
    const-string v0, "1 -> 0"

    goto :goto_253

    .line 3190
    :cond_28f
    const-string v0, "up"

    goto :goto_27b
.end method

.method private endForward()V
    .registers 5

    .prologue
    const/4 v3, 0x0

    .line 6521
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->swipeAsked:Z

    .line 6522
    iput-boolean v3, p0, Ldev/flexy/controlcenter/CCView;->swipeAsked:Z

    .line 6523
    iget-boolean v1, p0, Ldev/flexy/controlcenter/CCView;->fwd:Z

    if-nez v1, :cond_c

    if-nez v0, :cond_c

    .line 6532
    :goto_b
    return-void

    .line 6524
    :cond_c
    iget-boolean v2, p0, Ldev/flexy/controlcenter/CCView;->fwd:Z

    .line 6525
    iput-boolean v3, p0, Ldev/flexy/controlcenter/CCView;->fwd:Z

    .line 6527
    if-eqz v2, :cond_24

    :try_start_12
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->fwdLastX:F

    move v1, v0

    .line 6528
    :goto_15
    if-eqz v2, :cond_2b

    iget v0, p0, Ldev/flexy/controlcenter/CCView;->fwdLastY:F

    .line 6527
    :goto_19
    invoke-static {v2, v1, v0}, Ldev/flexy/controlcenter/PanelSwitch;->cancel(ZFF)V
    :try_end_1c
    .catch Ljava/lang/Throwable; {:try_start_12 .. :try_end_1c} :catch_1d

    goto :goto_b

    .line 6529
    :catch_1d
    move-exception v0

    .line 6530
    const-string v1, "panel switch cancel"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_b

    .line 6527
    :cond_24
    :try_start_24
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->lastX:F

    iget v1, p0, Ldev/flexy/controlcenter/CCView;->fwdX:F

    add-float/2addr v0, v1

    move v1, v0

    goto :goto_15

    .line 6528
    :cond_2b
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->lastY:F

    iget v3, p0, Ldev/flexy/controlcenter/CCView;->fwdY:F
    :try_end_2f
    .catch Ljava/lang/Throwable; {:try_start_24 .. :try_end_2f} :catch_1d

    add-float/2addr v0, v3

    goto :goto_19
.end method

.method private endGesture(Z)V
    .registers 11

    .prologue
    const/4 v1, 0x3

    const/4 v8, 0x1

    .line 6688
    :try_start_2
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->longPress:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/CCView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 6689
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->target:I

    if-ne v0, v1, :cond_1e

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->tModule:Ldev/flexy/controlcenter/Module;
    :try_end_d
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_d} :catch_94
    .catchall {:try_start_2 .. :try_end_d} :catchall_b0

    if-eqz v0, :cond_1e

    .line 6691
    :try_start_f
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->dragging:Z

    if-eqz v0, :cond_19

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->tModule:Ldev/flexy/controlcenter/Module;

    const/4 v1, 0x1

    invoke-virtual {v0, p0, v1}, Ldev/flexy/controlcenter/Module;->onDragEnd(Ldev/flexy/controlcenter/CCView;Z)V
    :try_end_19
    .catch Ljava/lang/Throwable; {:try_start_f .. :try_end_19} :catch_8d
    .catchall {:try_start_f .. :try_end_19} :catchall_b0

    .line 6695
    :cond_19
    :goto_19
    :try_start_19
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->tModule:Ldev/flexy/controlcenter/Module;

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/CCView;->release(Ldev/flexy/controlcenter/Module;)V

    .line 6697
    :cond_1e
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->dispatching:Z

    if-nez v0, :cond_56

    iget v0, p0, Ldev/flexy/controlcenter/CCView;->target:I

    if-ne v0, v8, :cond_32

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->tPanel:Ldev/flexy/controlcenter/Panel;

    if-eqz v0, :cond_32

    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->handover:Z

    if-eqz v0, :cond_37

    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->armed:Z

    if-nez v0, :cond_37

    :cond_32
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->target:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_56

    .line 6701
    :cond_37
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 6702
    const/4 v4, 0x3

    iget v5, p0, Ldev/flexy/controlcenter/CCView;->lastX:F

    iget v6, p0, Ldev/flexy/controlcenter/CCView;->lastY:F

    const/4 v7, 0x0

    move-wide v2, v0

    invoke-static/range {v0 .. v7}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;
    :try_end_45
    .catch Ljava/lang/Throwable; {:try_start_19 .. :try_end_45} :catch_94
    .catchall {:try_start_19 .. :try_end_45} :catchall_b0

    move-result-object v1

    .line 6705
    :try_start_46
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->target:I

    if-ne v0, v8, :cond_9e

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->tPanel:Ldev/flexy/controlcenter/Panel;

    iget v2, p0, Ldev/flexy/controlcenter/CCView;->lastX:F

    iget v3, p0, Ldev/flexy/controlcenter/CCView;->lastY:F

    invoke-virtual {v0, p0, v1, v2, v3}, Ldev/flexy/controlcenter/Panel;->onTouch(Ldev/flexy/controlcenter/CCView;Landroid/view/MotionEvent;FF)V
    :try_end_53
    .catch Ljava/lang/Throwable; {:try_start_46 .. :try_end_53} :catch_a6
    .catchall {:try_start_46 .. :try_end_53} :catchall_b5

    .line 6710
    :goto_53
    :try_start_53
    invoke-virtual {v1}, Landroid/view/MotionEvent;->recycle()V

    .line 6713
    :cond_56
    :goto_56
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->paging:Z

    if-eqz v0, :cond_5d

    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->settlePages()V

    .line 6714
    :cond_5d
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->target:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_6c

    .line 6715
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->plusPress:Ldev/flexy/controlcenter/Glass$Press;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/Glass$Press;->up()V

    .line 6716
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->powerPress:Ldev/flexy/controlcenter/Glass$Press;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/Glass$Press;->up()V

    .line 6718
    :cond_6c
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->target:I

    const/16 v1, 0x8

    if-ne v0, v1, :cond_89

    .line 6722
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->swipeTaken:Z

    if-nez v0, :cond_82

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->swipe:Ldev/flexy/controlcenter/Glass$Spring;

    const/4 v1, 0x0

    const v2, 0x3ed70a3d    # 0.42f

    const v3, 0x3f51eb85    # 0.82f

    invoke-virtual {v0, v1, v2, v3}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 6723
    :cond_82
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->dispatching:Z

    if-nez v0, :cond_89

    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->endForward()V
    :try_end_89
    .catch Ljava/lang/Throwable; {:try_start_53 .. :try_end_89} :catch_94
    .catchall {:try_start_53 .. :try_end_89} :catchall_b0

    .line 6728
    :cond_89
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->clearGesture()V

    .line 6730
    :goto_8c
    return-void

    .line 6692
    :catch_8d
    move-exception v0

    .line 6693
    :try_start_8e
    const-string v1, "module drag end"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Features;->failed(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_93
    .catch Ljava/lang/Throwable; {:try_start_8e .. :try_end_93} :catch_94
    .catchall {:try_start_8e .. :try_end_93} :catchall_b0

    goto :goto_19

    .line 6725
    :catch_94
    move-exception v0

    .line 6726
    :try_start_95
    const-string v1, "end gesture"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Features;->failed(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_9a
    .catchall {:try_start_95 .. :try_end_9a} :catchall_b0

    .line 6728
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->clearGesture()V

    goto :goto_8c

    .line 6706
    :cond_9e
    :try_start_9e
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->lastX:F

    iget v2, p0, Ldev/flexy/controlcenter/CCView;->lastY:F

    invoke-static {p0, v1, v0, v2}, Ldev/flexy/controlcenter/FeatureEdit;->onTouch(Ldev/flexy/controlcenter/CCView;Landroid/view/MotionEvent;FF)Z
    :try_end_a5
    .catch Ljava/lang/Throwable; {:try_start_9e .. :try_end_a5} :catch_a6
    .catchall {:try_start_9e .. :try_end_a5} :catchall_b5

    goto :goto_53

    .line 6707
    :catch_a6
    move-exception v0

    .line 6708
    :try_start_a7
    const-string v2, "cancel gesture"

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_ac
    .catchall {:try_start_a7 .. :try_end_ac} :catchall_b5

    .line 6710
    :try_start_ac
    invoke-virtual {v1}, Landroid/view/MotionEvent;->recycle()V
    :try_end_af
    .catch Ljava/lang/Throwable; {:try_start_ac .. :try_end_af} :catch_94
    .catchall {:try_start_ac .. :try_end_af} :catchall_b0

    goto :goto_56

    .line 6728
    :catchall_b0
    move-exception v0

    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->clearGesture()V

    .line 6729
    throw v0

    .line 6710
    :catchall_b5
    move-exception v0

    :try_start_b6
    invoke-virtual {v1}, Landroid/view/MotionEvent;->recycle()V

    .line 6711
    throw v0
    :try_end_ba
    .catch Ljava/lang/Throwable; {:try_start_b6 .. :try_end_ba} :catch_94
    .catchall {:try_start_b6 .. :try_end_ba} :catchall_b0
.end method

.method private endSwipe(Landroid/view/MotionEvent;FZ)V
    .registers 12

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    const/high16 v7, 0x40400000    # 3.0f

    const/4 v1, 0x0

    .line 6386
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->swipeTaken:Z

    if-eqz v0, :cond_f

    .line 6387
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->swipe:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 6413
    :goto_e
    return-void

    .line 6390
    :cond_f
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->swipeAsked:Z

    if-eqz v0, :cond_1c

    .line 6392
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->fwdX:F

    iget v4, p0, Ldev/flexy/controlcenter/CCView;->fwdY:F

    invoke-static {p1, v0, v4}, Ldev/flexy/controlcenter/PanelSwitch;->intercept(Landroid/view/MotionEvent;FF)Z

    .line 6393
    iput-boolean v2, p0, Ldev/flexy/controlcenter/CCView;->swipeAsked:Z

    .line 6396
    :cond_1c
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->velocity:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_91

    .line 6397
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->velocity:Landroid/view/VelocityTracker;

    const/16 v4, 0x3e8

    invoke-virtual {v0, v4}, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V

    .line 6398
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->velocity:Landroid/view/VelocityTracker;

    iget v4, p0, Ldev/flexy/controlcenter/CCView;->activeId:I

    invoke-virtual {v0, v4}, Landroid/view/VelocityTracker;->getXVelocity(I)F

    move-result v0

    .line 6400
    :goto_2f
    iget v4, p0, Ldev/flexy/controlcenter/CCView;->downX:F

    sub-float v4, p2, v4

    iget v5, p0, Ldev/flexy/controlcenter/CCView;->swipeSign:F

    mul-float/2addr v4, v5

    .line 6401
    iget v5, p0, Ldev/flexy/controlcenter/CCView;->swipeSign:F

    mul-float/2addr v5, v0

    .line 6402
    if-nez p3, :cond_67

    iget v6, p0, Ldev/flexy/controlcenter/CCView;->touchSlop:I

    int-to-float v6, v6

    mul-float/2addr v6, v7

    cmpl-float v6, v4, v6

    if-lez v6, :cond_67

    .line 6403
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getWidth()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v6, v7

    cmpl-float v4, v4, v6

    if-gtz v4, :cond_57

    const v4, 0x44228000    # 650.0f

    iget v6, p0, Ldev/flexy/controlcenter/CCView;->density:F

    mul-float/2addr v4, v6

    cmpl-float v4, v5, v4

    if-lez v4, :cond_67

    :cond_57
    const/high16 v4, -0x3cb80000    # -200.0f

    iget v6, p0, Ldev/flexy/controlcenter/CCView;->density:F

    mul-float/2addr v4, v6

    cmpl-float v4, v5, v4

    if-lez v4, :cond_67

    .line 6404
    invoke-static {}, Ldev/flexy/controlcenter/PanelSwitch;->canJump()Z

    move-result v4

    if-eqz v4, :cond_67

    move v2, v3

    .line 6405
    :cond_67
    iget-object v4, p0, Ldev/flexy/controlcenter/CCView;->swipe:Ldev/flexy/controlcenter/Glass$Spring;

    iput v0, v4, Ldev/flexy/controlcenter/Glass$Spring;->velocity:F

    .line 6406
    if-eqz v2, :cond_85

    .line 6407
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->swipe:Ldev/flexy/controlcenter/Glass$Spring;

    iget v1, p0, Ldev/flexy/controlcenter/CCView;->swipeSign:F

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v1, v2

    const v2, 0x3ea3d70a    # 0.32f

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1, v2, v4}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 6408
    iput-boolean v3, p0, Ldev/flexy/controlcenter/CCView;->switchPending:Z

    .line 6412
    :goto_81
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    goto :goto_e

    .line 6410
    :cond_85
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->swipe:Ldev/flexy/controlcenter/Glass$Spring;

    const v2, 0x3ed70a3d    # 0.42f

    const v3, 0x3f51eb85    # 0.82f

    invoke-virtual {v0, v1, v2, v3}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    goto :goto_81

    :cond_91
    move v0, v1

    goto :goto_2f
.end method

.method private ensureColSprings(I)V
    .registers 13

    .prologue
    const/high16 v10, 0x3f800000    # 1.0f

    const v9, 0x3f333333    # 0.7f

    const v8, 0x3e8a3d71    # 0.27f

    const/4 v7, 0x0

    .line 5109
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->colMag:[Ldev/flexy/controlcenter/Glass$Spring;

    array-length v0, v0

    if-lt v0, p1, :cond_f

    .line 5132
    :goto_e
    return-void

    .line 5110
    :cond_f
    new-array v1, p1, [Ldev/flexy/controlcenter/Glass$Spring;

    .line 5111
    new-array v2, p1, [Ldev/flexy/controlcenter/Glass$Spring;

    .line 5112
    new-array v3, p1, [Ldev/flexy/controlcenter/Glass$Spring;

    .line 5113
    const/4 v0, 0x0

    :goto_16
    if-ge v0, p1, :cond_6f

    .line 5114
    iget-object v4, p0, Ldev/flexy/controlcenter/CCView;->colMag:[Ldev/flexy/controlcenter/Glass$Spring;

    array-length v4, v4

    if-ge v0, v4, :cond_32

    .line 5115
    iget-object v4, p0, Ldev/flexy/controlcenter/CCView;->colMag:[Ldev/flexy/controlcenter/Glass$Spring;

    aget-object v4, v4, v0

    aput-object v4, v1, v0

    .line 5116
    iget-object v4, p0, Ldev/flexy/controlcenter/CCView;->colLit:[Ldev/flexy/controlcenter/Glass$Spring;

    aget-object v4, v4, v0

    aput-object v4, v2, v0

    .line 5117
    iget-object v4, p0, Ldev/flexy/controlcenter/CCView;->colDy:[Ldev/flexy/controlcenter/Glass$Spring;

    aget-object v4, v4, v0

    aput-object v4, v3, v0

    .line 5113
    :goto_2f
    add-int/lit8 v0, v0, 0x1

    goto :goto_16

    .line 5119
    :cond_32
    new-instance v4, Ldev/flexy/controlcenter/Glass$Spring;

    invoke-static {v8}, Ldev/flexy/controlcenter/Style;->stiffness(F)F

    move-result v5

    const v6, 0x3a83126f    # 0.001f

    invoke-direct {v4, v9, v5, v6}, Ldev/flexy/controlcenter/Glass$Spring;-><init>(FFF)V

    aput-object v4, v1, v0

    .line 5121
    aget-object v4, v1, v0

    invoke-virtual {v4, v10}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 5122
    new-instance v4, Ldev/flexy/controlcenter/Glass$Spring;

    const v5, 0x3d8f5c29    # 0.07f

    invoke-static {v5}, Ldev/flexy/controlcenter/Style;->stiffness(F)F

    move-result v5

    const v6, 0x3b03126f    # 0.002f

    invoke-direct {v4, v10, v5, v6}, Ldev/flexy/controlcenter/Glass$Spring;-><init>(FFF)V

    aput-object v4, v2, v0

    .line 5123
    aget-object v4, v2, v0

    invoke-virtual {v4, v7}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 5124
    new-instance v4, Ldev/flexy/controlcenter/Glass$Spring;

    invoke-static {v8}, Ldev/flexy/controlcenter/Style;->stiffness(F)F

    move-result v5

    const v6, 0x3d4ccccd    # 0.05f

    invoke-direct {v4, v9, v5, v6}, Ldev/flexy/controlcenter/Glass$Spring;-><init>(FFF)V

    aput-object v4, v3, v0

    .line 5126
    aget-object v4, v3, v0

    invoke-virtual {v4, v7}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    goto :goto_2f

    .line 5129
    :cond_6f
    iput-object v1, p0, Ldev/flexy/controlcenter/CCView;->colMag:[Ldev/flexy/controlcenter/Glass$Spring;

    .line 5130
    iput-object v2, p0, Ldev/flexy/controlcenter/CCView;->colLit:[Ldev/flexy/controlcenter/Glass$Spring;

    .line 5131
    iput-object v3, p0, Ldev/flexy/controlcenter/CCView;->colDy:[Ldev/flexy/controlcenter/Glass$Spring;

    goto :goto_e
.end method

.method private static fadeQ(F)F
    .registers 3

    .prologue
    .line 3634
    const v0, -0x41b33333    # -0.2f

    sub-float v0, p0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    div-float/2addr v0, v1

    invoke-static {v0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v0

    return v0
.end method

.method private failNode(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 5

    .prologue
    .line 3481
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->nodeFailed:Z

    if-nez v0, :cond_1a

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": drawn directly from now on"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p2}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 3482
    :cond_1a
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->nodeFailed:Z

    .line 3484
    :try_start_1d
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->contentNode:Landroid/graphics/RenderNode;

    if-eqz v0, :cond_26

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->contentNode:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->discardDisplayList()V
    :try_end_26
    .catch Ljava/lang/Throwable; {:try_start_1d .. :try_end_26} :catch_27

    .line 3487
    :cond_26
    :goto_26
    return-void

    .line 3485
    :catch_27
    move-exception v0

    goto :goto_26
.end method

.method private failRows(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 5

    .prologue
    .line 4066
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->rowsFailed:Z

    if-nez v0, :cond_1a

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": the simple open motion from now on"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p2}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 4067
    :cond_1a
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->rowsFailed:Z

    .line 4068
    const/4 v0, 0x0

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->rowCanvas:[Landroid/graphics/Canvas;

    .line 4069
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->discardRows()V

    .line 4071
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->scheduleHidden()V

    .line 4072
    return-void
.end method

.method private findJoins(Ljava/util/List;Ldev/flexy/controlcenter/Module;)V
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Ldev/flexy/controlcenter/Module;",
            ">;",
            "Ldev/flexy/controlcenter/Module;",
            ")V"
        }
    .end annotation

    # 3.62: no liquid joining between modules
    return-void


    .prologue
    .line 4640
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->groupsUsed:I

    const/4 v1, 0x4

    if-ge v0, v1, :cond_b

    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->canGroup()Z

    move-result v0

    if-nez v0, :cond_c

    .line 4712
    :cond_b
    return-void

    .line 4641
    :cond_c
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0x40

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v8

    .line 4642
    const/4 v0, 0x0

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->edges:I

    .line 4643
    const/4 v0, 0x0

    move v3, v0

    :goto_1b
    if-ge v3, v8, :cond_57

    .line 4644
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/Module;

    .line 4645
    iget-boolean v1, v0, Ldev/flexy/controlcenter/Module;->joinOk:Z

    if-eqz v1, :cond_2b

    iget-boolean v1, v0, Ldev/flexy/controlcenter/Module;->joinMoved:Z

    if-nez v1, :cond_2f

    .line 4643
    :cond_2b
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_1b

    .line 4646
    :cond_2f
    const/4 v1, 0x0

    move v2, v1

    :goto_31
    if-ge v2, v8, :cond_2b

    .line 4647
    if-ne v2, v3, :cond_39

    .line 4646
    :cond_35
    :goto_35
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_31

    .line 4648
    :cond_39
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/flexy/controlcenter/Module;

    .line 4650
    iget-boolean v4, v1, Ldev/flexy/controlcenter/Module;->joinOk:Z

    if-eqz v4, :cond_35

    iget-boolean v4, v1, Ldev/flexy/controlcenter/Module;->joinMoved:Z

    if-eqz v4, :cond_49

    if-lt v2, v3, :cond_35

    .line 4651
    :cond_49
    invoke-direct {p0, v0, v1}, Ldev/flexy/controlcenter/CCView;->joinK(Ldev/flexy/controlcenter/Module;Ldev/flexy/controlcenter/Module;)F

    move-result v1

    .line 4652
    const/high16 v4, 0x3f000000    # 0.5f

    cmpl-float v4, v1, v4

    if-lez v4, :cond_35

    invoke-direct {p0, v3, v2, v1}, Ldev/flexy/controlcenter/CCView;->addEdge(IIF)V

    goto :goto_35

    .line 4655
    :cond_57
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->edges:I

    if-eqz v0, :cond_b

    .line 4656
    const/4 v0, 0x0

    :goto_5c
    if-ge v0, v8, :cond_74

    .line 4657
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->ufParent:[I

    aput v0, v1, v0

    .line 4658
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->ufSize:[I

    const/4 v2, 0x1

    aput v2, v1, v0

    .line 4659
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->ufGroup:[I

    const/4 v2, -0x1

    aput v2, v1, v0

    .line 4660
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->ufPlaced:[Z

    const/4 v2, 0x0

    aput-boolean v2, v1, v0

    .line 4656
    add-int/lit8 v0, v0, 0x1

    goto :goto_5c

    .line 4662
    :cond_74
    const/4 v0, 0x0

    :goto_75
    iget v1, p0, Ldev/flexy/controlcenter/CCView;->edges:I

    if-ge v0, v1, :cond_c5

    .line 4663
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->edgeA:[I

    aget v1, v1, v0

    invoke-direct {p0, v1}, Ldev/flexy/controlcenter/CCView;->ufFind(I)I

    move-result v2

    .line 4664
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->edgeB:[I

    aget v1, v1, v0

    invoke-direct {p0, v1}, Ldev/flexy/controlcenter/CCView;->ufFind(I)I

    move-result v3

    .line 4665
    iget-object v4, p0, Ldev/flexy/controlcenter/CCView;->edgeIn:[Z

    if-eq v2, v3, :cond_99

    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->ufSize:[I

    aget v1, v1, v2

    iget-object v5, p0, Ldev/flexy/controlcenter/CCView;->ufSize:[I

    aget v5, v5, v3

    add-int/2addr v1, v5

    const/4 v5, 0x5

    if-gt v1, v5, :cond_a7

    :cond_99
    const/4 v1, 0x1

    :goto_9a
    aput-boolean v1, v4, v0

    .line 4666
    if-eq v2, v3, :cond_a4

    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->edgeIn:[Z

    aget-boolean v1, v1, v0

    if-nez v1, :cond_a9

    .line 4662
    :cond_a4
    :goto_a4
    add-int/lit8 v0, v0, 0x1

    goto :goto_75

    .line 4665
    :cond_a7
    const/4 v1, 0x0

    goto :goto_9a

    .line 4667
    :cond_a9
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->ufSize:[I

    aget v1, v1, v2

    iget-object v4, p0, Ldev/flexy/controlcenter/CCView;->ufSize:[I

    aget v4, v4, v3

    if-ge v1, v4, :cond_179

    move v1, v2

    move v4, v3

    .line 4672
    :goto_b5
    iget-object v2, p0, Ldev/flexy/controlcenter/CCView;->ufParent:[I

    aput v4, v2, v1

    .line 4673
    iget-object v2, p0, Ldev/flexy/controlcenter/CCView;->ufSize:[I

    aget v3, v2, v4

    iget-object v5, p0, Ldev/flexy/controlcenter/CCView;->ufSize:[I

    aget v1, v5, v1

    add-int/2addr v1, v3

    aput v1, v2, v4

    goto :goto_a4

    .line 4675
    :cond_c5
    const/4 v0, 0x0

    move v7, v0

    :goto_c7
    if-ge v7, v8, :cond_b

    iget v0, p0, Ldev/flexy/controlcenter/CCView;->groupsUsed:I

    const/4 v1, 0x4

    if-ge v0, v1, :cond_b

    .line 4676
    invoke-direct {p0, v7}, Ldev/flexy/controlcenter/CCView;->ufFind(I)I

    move-result v9

    .line 4677
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->ufSize:[I

    aget v0, v0, v9

    const/4 v1, 0x2

    if-lt v0, v1, :cond_df

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->ufGroup:[I

    aget v0, v0, v9

    if-ltz v0, :cond_e3

    .line 4675
    :cond_df
    :goto_df
    add-int/lit8 v0, v7, 0x1

    move v7, v0

    goto :goto_c7

    .line 4678
    :cond_e3
    iget v2, p0, Ldev/flexy/controlcenter/CCView;->groupsUsed:I

    add-int/lit8 v0, v2, 0x1

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->groupsUsed:I

    .line 4679
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->ufGroup:[I

    aput v2, v0, v9

    .line 4680
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->groups:[Ldev/flexy/controlcenter/CCView$JoinGroup;

    aget-object v1, v0, v2

    .line 4681
    const/4 v0, 0x0

    iput v0, v1, Ldev/flexy/controlcenter/CCView$JoinGroup;->n:I

    .line 4682
    const/4 v0, -0x1

    iput v0, v1, Ldev/flexy/controlcenter/CCView$JoinGroup;->top:I

    .line 4683
    const/4 v0, 0x0

    iput v0, v1, Ldev/flexy/controlcenter/CCView$JoinGroup;->kMax:F

    .line 4684
    invoke-interface {p1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldev/flexy/controlcenter/Module;

    const/4 v4, 0x0

    move-object v0, p0

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Ldev/flexy/controlcenter/CCView;->addMember(Ldev/flexy/controlcenter/CCView$JoinGroup;ILdev/flexy/controlcenter/Module;FLdev/flexy/controlcenter/Module;)V

    .line 4685
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->ufPlaced:[Z

    const/4 v3, 0x1

    aput-boolean v3, v0, v7

    .line 4686
    :goto_10b
    iget v0, v1, Ldev/flexy/controlcenter/CCView$JoinGroup;->n:I

    iget-object v3, p0, Ldev/flexy/controlcenter/CCView;->ufSize:[I

    aget v3, v3, v9

    if-ge v0, v3, :cond_147

    .line 4689
    const/4 v6, -0x1

    .line 4690
    const/4 v5, 0x0

    .line 4691
    const/4 v0, 0x0

    :goto_116
    iget v3, p0, Ldev/flexy/controlcenter/CCView;->edges:I

    if-ge v0, v3, :cond_176

    .line 4692
    iget-object v3, p0, Ldev/flexy/controlcenter/CCView;->edgeIn:[Z

    aget-boolean v3, v3, v0

    if-nez v3, :cond_123

    .line 4691
    :cond_120
    add-int/lit8 v0, v0, 0x1

    goto :goto_116

    .line 4693
    :cond_123
    iget-object v3, p0, Ldev/flexy/controlcenter/CCView;->edgeA:[I

    aget v4, v3, v0

    .line 4694
    iget-object v3, p0, Ldev/flexy/controlcenter/CCView;->edgeB:[I

    aget v3, v3, v0

    .line 4695
    iget-object v10, p0, Ldev/flexy/controlcenter/CCView;->ufPlaced:[Z

    aget-boolean v10, v10, v4

    iget-object v11, p0, Ldev/flexy/controlcenter/CCView;->ufPlaced:[Z

    aget-boolean v11, v11, v3

    if-eq v10, v11, :cond_120

    .line 4696
    iget-object v10, p0, Ldev/flexy/controlcenter/CCView;->ufPlaced:[Z

    aget-boolean v10, v10, v4

    if-eqz v10, :cond_15b

    .line 4697
    :goto_13b
    invoke-direct {p0, v3}, Ldev/flexy/controlcenter/CCView;->ufFind(I)I

    move-result v4

    if-ne v4, v9, :cond_120

    .line 4699
    iget-object v4, p0, Ldev/flexy/controlcenter/CCView;->edgeK:[F

    aget v4, v4, v0

    .line 4702
    :goto_145
    if-gez v3, :cond_15d

    .line 4706
    :cond_147
    iget v0, v1, Ldev/flexy/controlcenter/CCView$JoinGroup;->n:I

    const/4 v2, 0x2

    if-ge v0, v2, :cond_df

    .line 4708
    const/4 v0, 0x0

    :goto_14d
    iget v2, v1, Ldev/flexy/controlcenter/CCView$JoinGroup;->n:I

    if-ge v0, v2, :cond_16e

    iget-object v2, v1, Ldev/flexy/controlcenter/CCView$JoinGroup;->members:[Ldev/flexy/controlcenter/Module;

    aget-object v2, v2, v0

    const/4 v3, -0x1

    iput v3, v2, Ldev/flexy/controlcenter/Module;->joinGroup:I

    add-int/lit8 v0, v0, 0x1

    goto :goto_14d

    :cond_15b
    move v3, v4

    .line 4696
    goto :goto_13b

    .line 4703
    :cond_15d
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->ufPlaced:[Z

    const/4 v5, 0x1

    aput-boolean v5, v0, v3

    .line 4704
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldev/flexy/controlcenter/Module;

    move-object v0, p0

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Ldev/flexy/controlcenter/CCView;->addMember(Ldev/flexy/controlcenter/CCView$JoinGroup;ILdev/flexy/controlcenter/Module;FLdev/flexy/controlcenter/Module;)V

    goto :goto_10b

    .line 4709
    :cond_16e
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->groupsUsed:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->groupsUsed:I

    goto/16 :goto_df

    :cond_176
    move v4, v5

    move v3, v6

    goto :goto_145

    :cond_179
    move v1, v3

    move v4, v2

    goto/16 :goto_b5
.end method

.method private fitLayout(Ljava/lang/CharSequence;IFILandroid/text/TextPaint;)Landroid/text/StaticLayout;
    .registers 14

    .prologue
    const/4 v7, 0x2

    const/4 v1, 0x0

    .line 5697
    invoke-virtual {p5}, Landroid/text/TextPaint;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v2

    .line 5698
    iget-object v3, p0, Ldev/flexy/controlcenter/CCView;->fits:[Ldev/flexy/controlcenter/CCView$Fit;

    array-length v4, v3

    move v0, v1

    :goto_a
    if-ge v0, v4, :cond_30

    aget-object v5, v3, v0

    .line 5699
    if-eqz v5, :cond_2d

    iget v6, v5, Ldev/flexy/controlcenter/CCView$Fit;->maxWidth:I

    if-ne v6, p2, :cond_2d

    iget v6, v5, Ldev/flexy/controlcenter/CCView$Fit;->size:F

    cmpl-float v6, v6, p3

    if-nez v6, :cond_2d

    iget v6, v5, Ldev/flexy/controlcenter/CCView$Fit;->weight:I

    if-ne v6, p4, :cond_2d

    iget-object v6, v5, Ldev/flexy/controlcenter/CCView$Fit;->face:Landroid/graphics/Typeface;

    if-ne v6, v2, :cond_2d

    iget-object v6, v5, Ldev/flexy/controlcenter/CCView$Fit;->text:Ljava/lang/CharSequence;

    .line 5700
    invoke-static {v6, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_2d

    .line 5701
    iget-object v0, v5, Ldev/flexy/controlcenter/CCView$Fit;->layout:Landroid/text/StaticLayout;

    .line 5722
    :goto_2c
    return-object v0

    .line 5698
    :cond_2d
    add-int/lit8 v0, v0, 0x1

    goto :goto_a

    .line 5704
    :cond_30
    new-instance v0, Ldev/flexy/controlcenter/CCView$Fit;

    const/4 v3, 0x0

    invoke-direct {v0, v3}, Ldev/flexy/controlcenter/CCView$Fit;-><init>(Ldev/flexy/controlcenter/CCView$1;)V

    .line 5705
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Ldev/flexy/controlcenter/CCView$Fit;->text:Ljava/lang/CharSequence;

    .line 5706
    iput p2, v0, Ldev/flexy/controlcenter/CCView$Fit;->maxWidth:I

    .line 5707
    iput p3, v0, Ldev/flexy/controlcenter/CCView$Fit;->size:F

    .line 5708
    iput p4, v0, Ldev/flexy/controlcenter/CCView$Fit;->weight:I

    .line 5709
    iput-object v2, v0, Ldev/flexy/controlcenter/CCView$Fit;->face:Landroid/graphics/Typeface;

    .line 5710
    new-instance v2, Landroid/text/TextPaint;

    invoke-direct {v2, p5}, Landroid/text/TextPaint;-><init>(Landroid/graphics/Paint;)V

    .line 5711
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v3

    const/4 v4, 0x1

    .line 5712
    invoke-static {v4, p2}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 5711
    invoke-static {p1, v1, v3, v2, v4}, Landroid/text/StaticLayout$Builder;->obtain(Ljava/lang/CharSequence;IILandroid/text/TextPaint;I)Landroid/text/StaticLayout$Builder;

    move-result-object v2

    .line 5713
    invoke-static {p1}, Ldev/flexy/controlcenter/CCView;->leftAligned(Ljava/lang/CharSequence;)Landroid/text/Layout$Alignment;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/text/StaticLayout$Builder;->setAlignment(Landroid/text/Layout$Alignment;)Landroid/text/StaticLayout$Builder;

    move-result-object v2

    .line 5714
    invoke-virtual {v2, v7}, Landroid/text/StaticLayout$Builder;->setMaxLines(I)Landroid/text/StaticLayout$Builder;

    move-result-object v2

    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    .line 5715
    invoke-virtual {v2, v3}, Landroid/text/StaticLayout$Builder;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)Landroid/text/StaticLayout$Builder;

    move-result-object v2

    .line 5716
    invoke-virtual {v2, v7}, Landroid/text/StaticLayout$Builder;->setHyphenationFrequency(I)Landroid/text/StaticLayout$Builder;

    move-result-object v2

    .line 5717
    invoke-virtual {v2, v1}, Landroid/text/StaticLayout$Builder;->setIncludePad(Z)Landroid/text/StaticLayout$Builder;

    move-result-object v1

    const/4 v2, 0x0

    const v3, 0x3f6b851f    # 0.92f

    .line 5718
    invoke-virtual {v1, v2, v3}, Landroid/text/StaticLayout$Builder;->setLineSpacing(FF)Landroid/text/StaticLayout$Builder;

    move-result-object v1

    .line 5719
    invoke-virtual {v1}, Landroid/text/StaticLayout$Builder;->build()Landroid/text/StaticLayout;

    move-result-object v1

    iput-object v1, v0, Ldev/flexy/controlcenter/CCView$Fit;->layout:Landroid/text/StaticLayout;

    .line 5720
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->fits:[Ldev/flexy/controlcenter/CCView$Fit;

    iget v2, p0, Ldev/flexy/controlcenter/CCView;->fitNext:I

    aput-object v0, v1, v2

    .line 5721
    iget v1, p0, Ldev/flexy/controlcenter/CCView;->fitNext:I

    add-int/lit8 v1, v1, 0x1

    iget-object v2, p0, Ldev/flexy/controlcenter/CCView;->fits:[Ldev/flexy/controlcenter/CCView$Fit;

    array-length v2, v2

    rem-int/2addr v1, v2

    iput v1, p0, Ldev/flexy/controlcenter/CCView;->fitNext:I

    .line 5722
    iget-object v0, v0, Ldev/flexy/controlcenter/CCView$Fit;->layout:Landroid/text/StaticLayout;

    goto :goto_2c
.end method

.method private flatGlass(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FZF)V
    .registers 16

    .prologue
    const/4 v8, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v7, 0x40000000    # 2.0f

    .line 5535
    iget v0, p2, Ldev/flexy/controlcenter/Glass$Look;->surface:I

    invoke-static {v0}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    const/16 v1, 0x80

    if-lt v0, v1, :cond_a4

    iget v0, p2, Ldev/flexy/controlcenter/Glass$Look;->surface:I

    .line 5541
    :goto_11
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->flat:Landroid/graphics/Paint;

    invoke-virtual {v1, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 5542
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->flat:Landroid/graphics/Paint;

    invoke-static {v0, p6}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 5543
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->density:F

    const v1, 0x3f666666    # 0.9f

    mul-float/2addr v0, v1

    invoke-static {v3, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 5544
    if-eqz p5, :cond_cf

    .line 5545
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->path:Landroid/graphics/Path;

    invoke-static {v1, p3, p4}, Ldev/flexy/controlcenter/Capsule;->path(Landroid/graphics/Path;Landroid/graphics/RectF;F)Landroid/graphics/Path;

    .line 5546
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->path:Landroid/graphics/Path;

    iget-object v2, p0, Ldev/flexy/controlcenter/CCView;->flat:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 5550
    :goto_37
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->rimMatrix:Landroid/graphics/Matrix;

    invoke-virtual {p3}, Landroid/graphics/RectF;->height()F

    move-result v2

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-virtual {v1, v3, v2}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 5551
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->rimMatrix:Landroid/graphics/Matrix;

    const/4 v2, 0x0

    iget v3, p3, Landroid/graphics/RectF;->top:F

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 5552
    sget-object v1, Ldev/flexy/controlcenter/CCView;->RIM:Landroid/graphics/LinearGradient;

    iget-object v2, p0, Ldev/flexy/controlcenter/CCView;->rimMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v1, v2}, Landroid/graphics/LinearGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 5553
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->rim:Landroid/graphics/Paint;

    sget-object v2, Ldev/flexy/controlcenter/CCView;->RIM:Landroid/graphics/LinearGradient;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 5554
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->rim:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 5555
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->rim:Landroid/graphics/Paint;

    const/high16 v2, 0x437f0000    # 255.0f

    mul-float/2addr v2, p6

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 5556
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->tmp2:Landroid/graphics/RectF;

    iget v2, p3, Landroid/graphics/RectF;->left:F

    div-float v3, v0, v7

    add-float/2addr v2, v3

    iget v3, p3, Landroid/graphics/RectF;->top:F

    div-float v4, v0, v7

    add-float/2addr v3, v4

    iget v4, p3, Landroid/graphics/RectF;->right:F

    div-float v5, v0, v7

    sub-float/2addr v4, v5

    iget v5, p3, Landroid/graphics/RectF;->bottom:F

    div-float v6, v0, v7

    sub-float/2addr v5, v6

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 5557
    if-eqz p5, :cond_d6

    .line 5558
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->path:Landroid/graphics/Path;

    iget-object v2, p0, Ldev/flexy/controlcenter/CCView;->tmp2:Landroid/graphics/RectF;

    div-float/2addr v0, v7

    sub-float v0, p4, v0

    invoke-static {v1, v2, v0}, Ldev/flexy/controlcenter/Capsule;->path(Landroid/graphics/Path;Landroid/graphics/RectF;F)Landroid/graphics/Path;

    .line 5559
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->path:Landroid/graphics/Path;

    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->rim:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 5563
    :goto_97
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->rim:Landroid/graphics/Paint;

    invoke-virtual {v0, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 5564
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->rim:Landroid/graphics/Paint;

    const/16 v1, 0xff

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 5565
    return-void

    .line 5536
    :cond_a4
    iget v0, p2, Ldev/flexy/controlcenter/Glass$Look;->tint:I

    invoke-static {v0}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    if-lez v0, :cond_b7

    iget v0, p2, Ldev/flexy/controlcenter/Glass$Look;->tint:I

    const v1, 0x3f59999a    # 0.85f

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v0

    goto/16 :goto_11

    .line 5539
    :cond_b7
    iget v0, p2, Ldev/flexy/controlcenter/Glass$Look;->veil:I

    if-nez v0, :cond_c5

    iget v0, p2, Ldev/flexy/controlcenter/Glass$Look;->surface:I

    invoke-static {v0}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    const/16 v1, 0x3f

    if-le v0, v1, :cond_ca

    :cond_c5
    const v0, 0x52ffffff

    goto/16 :goto_11

    .line 5540
    :cond_ca
    const v0, 0x3dffffff    # 0.12499999f

    goto/16 :goto_11

    .line 5548
    :cond_cf
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->flat:Landroid/graphics/Paint;

    invoke-virtual {p1, p3, p4, p4, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    goto/16 :goto_37

    .line 5561
    :cond_d6
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->tmp2:Landroid/graphics/RectF;

    div-float v2, v0, v7

    sub-float v2, p4, v2

    div-float/2addr v0, v7

    sub-float v0, p4, v0

    iget-object v3, p0, Ldev/flexy/controlcenter/CCView;->rim:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v0, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    goto :goto_97
.end method

.method private followMode()Z
    .registers 7

    .prologue
    const/4 v2, 0x2

    const/4 v1, 0x1

    const/4 v3, 0x0

    .line 1392
    invoke-static {}, Ldev/flexy/controlcenter/SystemBlur;->mode()I

    move-result v4

    .line 1393
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->bdMode:I

    if-ne v4, v0, :cond_c

    .line 1415
    :goto_b
    return v3

    .line 1394
    :cond_c
    iput v4, p0, Ldev/flexy/controlcenter/CCView;->bdMode:I

    .line 1397
    const-string v0, "mode change"

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/CCView;->dropEdge(Ljava/lang/String;)V

    .line 1398
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    if-eqz v0, :cond_44

    .line 1399
    iget-object v5, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    if-nez v4, :cond_4a

    move v0, v1

    :goto_1c
    invoke-virtual {v5, v0}, Ldev/flexy/controlcenter/Glass;->setMode(I)V

    .line 1401
    if-eq v4, v2, :cond_32

    .line 1403
    const/4 v0, 0x0

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->glassSnap:Ldev/flexy/controlcenter/Backdrop$Snapshot;

    .line 1404
    iput-boolean v3, p0, Ldev/flexy/controlcenter/CCView;->glassFading:Z

    .line 1405
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Ldev/flexy/controlcenter/CCView;->glassOwnFadeAt:J

    .line 1406
    const/4 v0, 0x0

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->liquidT:F

    .line 1407
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/Glass;->clearBackdrop()V

    .line 1409
    :cond_32
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_44

    .line 1410
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->prewarm:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/CCView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 1411
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->prewarm:Ljava/lang/Runnable;

    const-wide/16 v2, 0x10

    invoke-virtual {p0, v0, v2, v3}, Ldev/flexy/controlcenter/CCView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1414
    :cond_44
    const/4 v0, 0x4

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/CCView;->bumpSerial(I)V

    move v3, v1

    .line 1415
    goto :goto_b

    .line 1400
    :cond_4a
    if-ne v4, v1, :cond_4e

    move v0, v2

    goto :goto_1c

    :cond_4e
    move v0, v3

    goto :goto_1c
.end method

.method private forward(Landroid/view/MotionEvent;I)V
    .registers 6

    .prologue
    const/4 v2, 0x2

    .line 6506
    if-eq p2, v2, :cond_a

    const/4 v0, 0x1

    if-eq p2, v0, :cond_a

    const/4 v0, 0x3

    if-eq p2, v0, :cond_a

    .line 6514
    :goto_9
    return-void

    .line 6510
    :cond_a
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v1, p0, Ldev/flexy/controlcenter/CCView;->fwdX:F

    add-float/2addr v0, v1

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->fwdLastX:F

    .line 6511
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iget v1, p0, Ldev/flexy/controlcenter/CCView;->fwdY:F

    add-float/2addr v0, v1

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->fwdLastY:F

    .line 6512
    if-eq p2, v2, :cond_21

    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->fwd:Z

    .line 6513
    :cond_21
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->fwdX:F

    iget v1, p0, Ldev/flexy/controlcenter/CCView;->fwdY:F

    # 3.03: the release springs the panels to their end or back (PanelSpring)
    invoke-static {p1, v0, v1}, Ldev/flexy/controlcenter/PanelSpring;->touch(Landroid/view/MotionEvent;FF)V

    goto :goto_9
.end method

.method private frameDone(J)V
    .registers 14

    .prologue
    const-wide/16 v8, 0x0

    .line 3067
    iget-wide v0, p0, Ldev/flexy/controlcenter/CCView;->frameNs:J

    cmp-long v0, v0, v8

    if-nez v0, :cond_9

    .line 3098
    :goto_8
    return-void

    .line 3068
    :cond_9
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 3069
    iget-boolean v2, p0, Ldev/flexy/controlcenter/CCView;->frameMotion:Z

    if-eqz v2, :cond_18

    iget v2, p0, Ldev/flexy/controlcenter/CCView;->epKind:I

    if-nez v2, :cond_18

    invoke-direct {p0, v0, v1}, Ldev/flexy/controlcenter/CCView;->beginEpisode(J)V

    .line 3070
    :cond_18
    iget v2, p0, Ldev/flexy/controlcenter/CCView;->epKind:I

    if-eqz v2, :cond_7a

    .line 3071
    iget v2, p0, Ldev/flexy/controlcenter/CCView;->epFrames:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Ldev/flexy/controlcenter/CCView;->epFrames:I

    .line 3072
    if-nez v2, :cond_81

    .line 3073
    iget-wide v4, p0, Ldev/flexy/controlcenter/CCView;->frameNs:J

    iput-wide v4, p0, Ldev/flexy/controlcenter/CCView;->epFirstNs:J

    .line 3083
    :cond_28
    :goto_28
    iget-wide v4, p0, Ldev/flexy/controlcenter/CCView;->frameNs:J

    iput-wide v4, p0, Ldev/flexy/controlcenter/CCView;->epPrevNs:J

    .line 3084
    const/4 v3, 0x5

    if-ge v2, v3, :cond_43

    .line 3085
    iget-object v3, p0, Ldev/flexy/controlcenter/CCView;->epAtNs:[J

    iget-wide v4, p0, Ldev/flexy/controlcenter/CCView;->frameNs:J

    aput-wide v4, v3, v2

    .line 3086
    iget-object v3, p0, Ldev/flexy/controlcenter/CCView;->epDrawMs:[F

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    sub-long/2addr v4, p1

    long-to-float v4, v4

    const v5, 0x49742400    # 1000000.0f

    div-float/2addr v4, v5

    aput v4, v3, v2

    .line 3088
    :cond_43
    iget-boolean v2, p0, Ldev/flexy/controlcenter/CCView;->frameMotion:Z

    if-eqz v2, :cond_4e

    iget-boolean v2, p0, Ldev/flexy/controlcenter/CCView;->frameHeld:Z

    if-eqz v2, :cond_4e

    const/4 v2, 0x1

    iput-boolean v2, p0, Ldev/flexy/controlcenter/CCView;->epHeld:Z

    .line 3089
    :cond_4e
    iget-boolean v2, p0, Ldev/flexy/controlcenter/CCView;->frameMotion:Z

    if-eqz v2, :cond_72

    iget v2, p0, Ldev/flexy/controlcenter/CCView;->frameRecWhy:I

    if-ltz v2, :cond_72

    .line 3090
    iget v2, p0, Ldev/flexy/controlcenter/CCView;->epRecords:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Ldev/flexy/controlcenter/CCView;->epRecords:I

    .line 3091
    iget-object v2, p0, Ldev/flexy/controlcenter/CCView;->epWhy:[I

    iget v3, p0, Ldev/flexy/controlcenter/CCView;->frameRecWhy:I

    aget v4, v2, v3

    add-int/lit8 v4, v4, 0x1

    aput v4, v2, v3

    .line 3092
    iget-wide v2, p0, Ldev/flexy/controlcenter/CCView;->frameRecNs:J

    iget-wide v4, p0, Ldev/flexy/controlcenter/CCView;->epRecMaxNs:J

    cmp-long v2, v2, v4

    if-lez v2, :cond_72

    iget-wide v2, p0, Ldev/flexy/controlcenter/CCView;->frameRecNs:J

    iput-wide v2, p0, Ldev/flexy/controlcenter/CCView;->epRecMaxNs:J

    .line 3094
    :cond_72
    iget-boolean v2, p0, Ldev/flexy/controlcenter/CCView;->frameRest:Z

    if-eqz v2, :cond_7a

    const/4 v2, 0x0

    invoke-direct {p0, v0, v1, v2}, Ldev/flexy/controlcenter/CCView;->endEpisode(JZ)V

    .line 3096
    :cond_7a
    iget-boolean v2, p0, Ldev/flexy/controlcenter/CCView;->frameRest:Z

    iput-boolean v2, p0, Ldev/flexy/controlcenter/CCView;->wasRest:Z

    .line 3097
    iput-wide v0, p0, Ldev/flexy/controlcenter/CCView;->lastDrawAt:J

    goto :goto_8

    .line 3075
    :cond_81
    iget-wide v4, p0, Ldev/flexy/controlcenter/CCView;->frameNs:J

    iget-wide v6, p0, Ldev/flexy/controlcenter/CCView;->epPrevNs:J

    sub-long/2addr v4, v6

    .line 3077
    cmp-long v3, v4, v8

    if-lez v3, :cond_28

    const-wide/32 v6, 0xee6b280

    cmp-long v3, v4, v6

    if-gez v3, :cond_28

    .line 3078
    iget-wide v6, p0, Ldev/flexy/controlcenter/CCView;->epMaxGapNs:J

    cmp-long v3, v4, v6

    if-lez v3, :cond_99

    iput-wide v4, p0, Ldev/flexy/controlcenter/CCView;->epMaxGapNs:J

    .line 3079
    :cond_99
    const-wide/32 v6, 0xbebc20

    cmp-long v3, v4, v6

    if-lez v3, :cond_a6

    iget v3, p0, Ldev/flexy/controlcenter/CCView;->epOver12:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Ldev/flexy/controlcenter/CCView;->epOver12:I

    .line 3080
    :cond_a6
    const-wide/32 v6, 0x17d7840

    cmp-long v3, v4, v6

    if-lez v3, :cond_28

    iget v3, p0, Ldev/flexy/controlcenter/CCView;->epOver25:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Ldev/flexy/controlcenter/CCView;->epOver25:I

    goto/16 :goto_28
.end method

.method private static frameTime()J
    .registers 2

    .prologue
    .line 3052
    :try_start_0
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Choreographer;->getFrameTimeNanos()J
    :try_end_7
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_7} :catch_9

    move-result-wide v0

    .line 3054
    :goto_8
    return-wide v0

    .line 3053
    :catch_9
    move-exception v0

    .line 3054
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    goto :goto_8
.end method

.method private glassDied(Ljava/lang/Throwable;)V
    .registers 3

    .prologue
    .line 5419
    const/4 v0, 0x0

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    .line 5420
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->glassFailed:Z

    .line 5421
    const-string v0, "glass draw: the flat look from now on"

    invoke-static {v0, p1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 5422
    return-void
.end method

.method private glassInput(Ldev/flexy/controlcenter/Backdrop$Snapshot;I)Z
    .registers 15

    .prologue
    const-wide/16 v10, 0x0

    const/4 v9, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    .line 4440
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    if-nez v0, :cond_c

    .line 4492
    :cond_b
    :goto_b
    return v4

    .line 4442
    :cond_c
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->glassSnap:Ldev/flexy/controlcenter/Backdrop$Snapshot;

    .line 4443
    if-ne p2, v3, :cond_be

    if-eqz p1, :cond_be

    if-eqz v1, :cond_be

    if-eq p1, v1, :cond_be

    iget-boolean v0, p1, Ldev/flexy/controlcenter/Backdrop$Snapshot;->wallpaper:Z

    iget-boolean v2, v1, Ldev/flexy/controlcenter/Backdrop$Snapshot;->wallpaper:Z

    if-ne v0, v2, :cond_be

    iget v0, p1, Ldev/flexy/controlcenter/Backdrop$Snapshot;->rotation:I

    iget v2, v1, Ldev/flexy/controlcenter/Backdrop$Snapshot;->rotation:I

    if-ne v0, v2, :cond_be

    move v0, v3

    .line 4445
    :goto_23
    if-eq p1, v1, :cond_87

    if-nez v0, :cond_87

    .line 4446
    if-eqz p1, :cond_c7

    .line 4447
    const/4 v0, 0x0

    .line 4448
    iput-wide v10, p0, Ldev/flexy/controlcenter/CCView;->glassOwnFadeAt:J

    .line 4449
    if-nez p2, :cond_4b

    .line 4450
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->backdrop:Ldev/flexy/controlcenter/BackdropPainter;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/BackdropPainter;->fadingFrom()Ldev/flexy/controlcenter/Backdrop$Snapshot;

    move-result-object v0

    .line 4451
    if-nez v0, :cond_4b

    if-eqz v1, :cond_4b

    iget-boolean v2, v1, Ldev/flexy/controlcenter/Backdrop$Snapshot;->wallpaper:Z

    iget-boolean v6, p1, Ldev/flexy/controlcenter/Backdrop$Snapshot;->wallpaper:Z

    if-ne v2, v6, :cond_4b

    iget v2, v1, Ldev/flexy/controlcenter/Backdrop$Snapshot;->rotation:I

    iget v6, p1, Ldev/flexy/controlcenter/Backdrop$Snapshot;->rotation:I

    if-ne v2, v6, :cond_4b

    .line 4455
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    iput-wide v6, p0, Ldev/flexy/controlcenter/CCView;->glassOwnFadeAt:J

    move-object v0, v1

    .line 4458
    :cond_4b
    iget-object v2, p0, Ldev/flexy/controlcenter/CCView;->tmp:Landroid/graphics/RectF;

    iget v6, p1, Ldev/flexy/controlcenter/Backdrop$Snapshot;->screenW:I

    int-to-float v6, v6

    iget v7, p1, Ldev/flexy/controlcenter/Backdrop$Snapshot;->screenH:I

    int-to-float v7, v7

    invoke-virtual {v2, v9, v9, v6, v7}, Landroid/graphics/RectF;->set(FFFF)V

    .line 4459
    iget-object v6, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    iget-object v7, p1, Ldev/flexy/controlcenter/Backdrop$Snapshot;->blurred:Landroid/graphics/Bitmap;

    iget-object v8, p0, Ldev/flexy/controlcenter/CCView;->tmp:Landroid/graphics/RectF;

    if-eqz v0, :cond_c1

    iget-object v2, v0, Ldev/flexy/controlcenter/Backdrop$Snapshot;->blurred:Landroid/graphics/Bitmap;

    :goto_60
    invoke-virtual {v6, v7, v8, v2}, Ldev/flexy/controlcenter/Glass;->setBackdrop(Landroid/graphics/Bitmap;Landroid/graphics/RectF;Landroid/graphics/Bitmap;)V

    .line 4460
    iget-object v6, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    iget-object v7, p1, Ldev/flexy/controlcenter/Backdrop$Snapshot;->luma:Ldev/flexy/controlcenter/Glass$Luma;

    if-eqz v0, :cond_c3

    iget-object v2, v0, Ldev/flexy/controlcenter/Backdrop$Snapshot;->luma:Ldev/flexy/controlcenter/Glass$Luma;

    :goto_6b
    invoke-virtual {v6, v7, v2}, Ldev/flexy/controlcenter/Glass;->setLuma(Ldev/flexy/controlcenter/Glass$Luma;Ldev/flexy/controlcenter/Glass$Luma;)V

    .line 4461
    if-eqz v0, :cond_c5

    move v0, v3

    :goto_71
    iput-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->glassFading:Z

    .line 4462
    if-nez v1, :cond_81

    iget v0, p0, Ldev/flexy/controlcenter/CCView;->liquidT:F

    cmpg-float v0, v0, v9

    if-gtz v0, :cond_81

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Ldev/flexy/controlcenter/CCView;->liquidAt:J

    .line 4469
    :cond_81
    :goto_81
    iput-object p1, p0, Ldev/flexy/controlcenter/CCView;->glassSnap:Ldev/flexy/controlcenter/Backdrop$Snapshot;

    .line 4470
    const/4 v0, 0x4

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/CCView;->bumpSerial(I)V

    .line 4472
    :cond_87
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->glassFading:Z

    if-eqz v0, :cond_a2

    if-eqz p1, :cond_a2

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->glassSnap:Ldev/flexy/controlcenter/Backdrop$Snapshot;

    if-ne p1, v0, :cond_a2

    .line 4473
    if-eqz p2, :cond_d3

    move v0, v5

    .line 4477
    :goto_94
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    invoke-virtual {v1, v0}, Ldev/flexy/controlcenter/Glass;->setFade(F)V

    .line 4478
    const/4 v1, 0x6

    invoke-direct {p0, v1}, Ldev/flexy/controlcenter/CCView;->bumpSerial(I)V

    .line 4479
    cmpg-float v0, v0, v5

    if-gez v0, :cond_fa

    move v4, v3

    .line 4486
    :cond_a2
    :goto_a2
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->glassSnap:Ldev/flexy/controlcenter/Backdrop$Snapshot;

    if-eqz v0, :cond_b

    iget v0, p0, Ldev/flexy/controlcenter/CCView;->liquidT:F

    cmpg-float v0, v0, v5

    if-gez v0, :cond_b

    .line 4487
    if-eqz p2, :cond_ff

    move v0, v5

    :goto_af
    iput v0, p0, Ldev/flexy/controlcenter/CCView;->liquidT:F

    .line 4489
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->liquidT:F

    cmpg-float v0, v0, v5

    if-gez v0, :cond_10f

    .line 4490
    :goto_b7
    const/4 v0, 0x5

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/CCView;->bumpSerial(I)V

    move v4, v3

    goto/16 :goto_b

    :cond_be
    move v0, v4

    .line 4443
    goto/16 :goto_23

    .line 4459
    :cond_c1
    const/4 v2, 0x0

    goto :goto_60

    .line 4460
    :cond_c3
    const/4 v2, 0x0

    goto :goto_6b

    :cond_c5
    move v0, v4

    .line 4461
    goto :goto_71

    .line 4464
    :cond_c7
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/Glass;->clearBackdrop()V

    .line 4465
    iput v9, p0, Ldev/flexy/controlcenter/CCView;->liquidT:F

    .line 4466
    iput-boolean v4, p0, Ldev/flexy/controlcenter/CCView;->glassFading:Z

    .line 4467
    iput-wide v10, p0, Ldev/flexy/controlcenter/CCView;->glassOwnFadeAt:J

    goto :goto_81

    .line 4474
    :cond_d3
    iget-wide v0, p0, Ldev/flexy/controlcenter/CCView;->glassOwnFadeAt:J

    cmp-long v0, v0, v10

    if-eqz v0, :cond_e9

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v6, p0, Ldev/flexy/controlcenter/CCView;->glassOwnFadeAt:J

    sub-long/2addr v0, v6

    long-to-float v0, v0

    const/high16 v1, 0x43340000    # 180.0f

    div-float/2addr v0, v1

    invoke-static {v0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v0

    goto :goto_94

    .line 4476
    :cond_e9
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->backdrop:Ldev/flexy/controlcenter/BackdropPainter;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/BackdropPainter;->fadingFrom()Ldev/flexy/controlcenter/Backdrop$Snapshot;

    move-result-object v0

    if-eqz v0, :cond_f8

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->backdrop:Ldev/flexy/controlcenter/BackdropPainter;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/BackdropPainter;->fade()F

    move-result v0

    goto :goto_94

    :cond_f8
    move v0, v5

    goto :goto_94

    .line 4482
    :cond_fa
    iput-boolean v4, p0, Ldev/flexy/controlcenter/CCView;->glassFading:Z

    .line 4483
    iput-wide v10, p0, Ldev/flexy/controlcenter/CCView;->glassOwnFadeAt:J

    goto :goto_a2

    .line 4487
    :cond_ff
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v6, p0, Ldev/flexy/controlcenter/CCView;->liquidAt:J

    sub-long/2addr v0, v6

    long-to-float v0, v0

    const/high16 v1, 0x43340000    # 180.0f

    div-float/2addr v0, v1

    invoke-static {v0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v0

    goto :goto_af

    :cond_10f
    move v3, v4

    goto :goto_b7
.end method

.method private glassNeed()I
    .registers 3

    .prologue
    .line 1288
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/CCView;->glassNeed(Z)I

    move-result v0

    const/4 v1, 0x1

    invoke-direct {p0, v1}, Ldev/flexy/controlcenter/CCView;->glassNeed(Z)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->glassNeedLandscape()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method private glassNeed(Z)I
    .registers 13

    .prologue
    const/4 v8, 0x1

    const/4 v3, 0x0

    .line 1320
    move v2, v3

    move v4, v3

    move v6, v3

    .line 1322
    :goto_5
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->pages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v2, v0, :cond_55

    .line 1323
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->pages:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    move v7, v3

    move v5, v3

    .line 1325
    :goto_17
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-ge v7, v1, :cond_49

    .line 1326
    invoke-interface {v0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/flexy/controlcenter/Module;

    .line 1329
    const/4 v9, 0x1

    :try_start_24
    invoke-virtual {v1}, Ldev/flexy/controlcenter/Module;->glassCount()I

    move-result v10

    invoke-static {v9, v10}, Ljava/lang/Math;->max(II)I
    :try_end_2b
    .catch Ljava/lang/Throwable; {:try_start_24 .. :try_end_2b} :catch_3f

    move-result v9

    .line 1333
    :goto_2c
    add-int/2addr v5, v9

    .line 1334
    if-eqz p1, :cond_3b

    iget-object v1, v1, Ldev/flexy/controlcenter/Module;->info:Ldev/flexy/controlcenter/Modules$Info;

    invoke-static {v1}, Ldev/flexy/controlcenter/CCView;->hasEditTab(Ldev/flexy/controlcenter/Modules$Info;)Z

    move-result v1

    if-eqz v1, :cond_47

    move v1, v8

    :goto_38
    add-int/lit8 v1, v1, 0x1

    add-int/2addr v5, v1

    .line 1325
    :cond_3b
    add-int/lit8 v1, v7, 0x1

    move v7, v1

    goto :goto_17

    .line 1330
    :catch_3f
    move-exception v9

    .line 1331
    const-string v10, "module glass count"

    invoke-static {v10, v9}, Ldev/flexy/controlcenter/Features;->failed(Ljava/lang/String;Ljava/lang/Throwable;)V

    move v9, v8

    goto :goto_2c

    :cond_47
    move v1, v3

    .line 1334
    goto :goto_38

    .line 1336
    :cond_49
    add-int v0, v4, v5

    invoke-static {v6, v0}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 1322
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    move v4, v5

    move v6, v1

    goto :goto_5

    .line 1339
    :cond_55
    add-int/lit8 v1, v6, 0x2

    if-eqz p1, :cond_5c

    const/4 v0, 0x4

    :goto_5a
    add-int/2addr v0, v1

    return v0

    :cond_5c
    const/16 v0, 0xe

    goto :goto_5a
.end method

.method private glassNeedLandscape()I
    .registers 11

    .prologue
    const/4 v8, 0x1

    const/4 v3, 0x0

    .line 1297
    move v2, v3

    move v4, v3

    move v6, v3

    .line 1299
    :goto_5
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->pages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v2, v0, :cond_50

    .line 1300
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->pages:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    move v7, v3

    move v5, v3

    .line 1302
    :goto_17
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-ge v7, v1, :cond_44

    .line 1303
    invoke-interface {v0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/flexy/controlcenter/Module;

    .line 1304
    iget-object v9, v1, Ldev/flexy/controlcenter/Module;->spot:Ldev/flexy/controlcenter/Layout$Spot;

    if-eqz v9, :cond_2d

    iget-object v9, v1, Ldev/flexy/controlcenter/Module;->spot:Ldev/flexy/controlcenter/Layout$Spot;

    iget-boolean v9, v9, Ldev/flexy/controlcenter/Layout$Spot;->hidden:Z

    if-eqz v9, :cond_31

    .line 1302
    :cond_2d
    :goto_2d
    add-int/lit8 v1, v7, 0x1

    move v7, v1

    goto :goto_17

    .line 1307
    :cond_31
    const/4 v9, 0x1

    :try_start_32
    invoke-virtual {v1}, Ldev/flexy/controlcenter/Module;->glassCount()I

    move-result v1

    invoke-static {v9, v1}, Ljava/lang/Math;->max(II)I
    :try_end_39
    .catch Ljava/lang/Throwable; {:try_start_32 .. :try_end_39} :catch_3c

    move-result v1

    .line 1311
    :goto_3a
    add-int/2addr v5, v1

    goto :goto_2d

    .line 1308
    :catch_3c
    move-exception v1

    .line 1309
    const-string v9, "module glass count"

    invoke-static {v9, v1}, Ldev/flexy/controlcenter/Features;->failed(Ljava/lang/String;Ljava/lang/Throwable;)V

    move v1, v8

    goto :goto_3a

    .line 1313
    :cond_44
    add-int v0, v4, v5

    invoke-static {v6, v0}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 1299
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    move v4, v5

    move v6, v1

    goto :goto_5

    .line 1316
    :cond_50
    add-int/lit8 v0, v6, 0xe

    return v0
.end method

.method private glassSkip()V
    .registers 3

    .prologue
    .line 4897
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    if-nez v0, :cond_5

    .line 4907
    :cond_4
    :goto_4
    return-void

    .line 4899
    :cond_5
    :try_start_5
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->bdMode:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1b

    .line 4900
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->liveGlass()Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/Glass;->skip()V
    :try_end_15
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_15} :catch_16

    goto :goto_4

    .line 4904
    :catch_16
    move-exception v0

    .line 4905
    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/CCView;->glassDied(Ljava/lang/Throwable;)V

    goto :goto_4

    .line 4901
    :cond_1b
    :try_start_1b
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/Glass;->hasBackdrop()Z

    move-result v0

    if-eqz v0, :cond_4

    iget v0, p0, Ldev/flexy/controlcenter/CCView;->liquidT:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_4

    .line 4902
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/Glass;->skip()V
    :try_end_2f
    .catch Ljava/lang/Throwable; {:try_start_1b .. :try_end_2f} :catch_16

    goto :goto_4
.end method

.method private static hasEditTab(Ldev/flexy/controlcenter/Modules$Info;)Z
    .registers 4

    .prologue
    const/4 v0, 0x1

    .line 1344
    if-eqz p0, :cond_13

    iget-object v1, p0, Ldev/flexy/controlcenter/Modules$Info;->sizes:[[I

    if-eqz v1, :cond_13

    iget-object v1, p0, Ldev/flexy/controlcenter/Modules$Info;->sizes:[[I

    array-length v1, v1

    if-le v1, v0, :cond_13

    iget-object v1, p0, Ldev/flexy/controlcenter/Modules$Info;->sizes:[[I

    sget-object v2, Ldev/flexy/controlcenter/Modules;->SLIDER:[[I

    if-eq v1, v2, :cond_13

    :goto_12
    return v0

    :cond_13
    const/4 v0, 0x0

    goto :goto_12
.end method

.method private hiddenNow()Z
    .registers 3

    .prologue
    .line 1474
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_11

    iget v0, p0, Ldev/flexy/controlcenter/CCView;->expansion:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-lez v0, :cond_11

    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->notifMode:Z

    if-eqz v0, :cond_13

    :cond_11
    const/4 v0, 0x1

    :goto_12
    return v0

    :cond_13
    const/4 v0, 0x0

    goto :goto_12
.end method

.method static inMotion()Z
    .registers 1

    .prologue
    .line 2018
    sget-boolean v0, Ldev/flexy/controlcenter/CCView;->motionNow:Z

    return v0
.end method

.method private static inflate(Landroid/graphics/RectF;FF)Z
    .registers 6

    .prologue
    const/4 v0, 0x0

    .line 6203
    invoke-virtual {p0}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_8

    .line 6205
    :cond_7
    :goto_7
    return v0

    .line 6204
    :cond_8
    invoke-virtual {p0}, Landroid/graphics/RectF;->width()F

    move-result v1

    const v2, 0x3eb33333    # 0.35f

    mul-float/2addr v1, v2

    .line 6205
    iget v2, p0, Landroid/graphics/RectF;->left:F

    sub-float/2addr v2, v1

    cmpl-float v2, p1, v2

    if-ltz v2, :cond_7

    iget v2, p0, Landroid/graphics/RectF;->right:F

    add-float/2addr v2, v1

    cmpg-float v2, p1, v2

    if-gtz v2, :cond_7

    iget v2, p0, Landroid/graphics/RectF;->top:F

    sub-float/2addr v2, v1

    cmpl-float v2, p2, v2

    if-ltz v2, :cond_7

    iget v2, p0, Landroid/graphics/RectF;->bottom:F

    add-float/2addr v1, v2

    cmpg-float v1, p2, v1

    if-gtz v1, :cond_7

    const/4 v0, 0x1

    goto :goto_7
.end method

.method static iosMotion()Z
    .registers 1

    .prologue
    .line 3501
    sget-boolean v0, Ldev/flexy/controlcenter/CCView;->iosMotion:Z

    return v0
.end method

.method private joinK(Ldev/flexy/controlcenter/Module;Ldev/flexy/controlcenter/Module;)F
    .registers 11

    .prologue
    const/4 v0, 0x0

    .line 4767
    const/high16 v1, 0x3f000000    # 0.5f

    iget v2, p1, Ldev/flexy/controlcenter/Module;->joinSx:F

    iget v3, p1, Ldev/flexy/controlcenter/Module;->joinSy:F

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    iget v3, p2, Ldev/flexy/controlcenter/Module;->joinSx:F

    iget v4, p2, Ldev/flexy/controlcenter/Module;->joinSy:F

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    add-float/2addr v2, v3

    mul-float/2addr v1, v2

    .line 4768
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gap()F

    move-result v2

    mul-float/2addr v1, v2

    .line 4769
    cmpl-float v2, v1, v0

    if-gtz v2, :cond_1f

    .line 4781
    :cond_1e
    :goto_1e
    return v0

    .line 4770
    :cond_1f
    const v2, 0x3f59999a    # 0.85f

    mul-float/2addr v2, v1

    .line 4771
    iget-object v3, p1, Ldev/flexy/controlcenter/Module;->joinRect:Landroid/graphics/RectF;

    .line 4772
    iget-object v4, p2, Ldev/flexy/controlcenter/Module;->joinRect:Landroid/graphics/RectF;

    .line 4773
    iget v5, v4, Landroid/graphics/RectF;->left:F

    iget v6, v3, Landroid/graphics/RectF;->right:F

    sub-float/2addr v5, v6

    iget v6, v3, Landroid/graphics/RectF;->left:F

    iget v7, v4, Landroid/graphics/RectF;->right:F

    sub-float/2addr v6, v7

    invoke-static {v5, v6}, Ljava/lang/Math;->max(FF)F

    move-result v5

    invoke-static {v0, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 4774
    cmpl-float v6, v5, v2

    if-gez v6, :cond_1e

    .line 4775
    iget v6, v4, Landroid/graphics/RectF;->top:F

    iget v7, v3, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v6, v7

    iget v3, v3, Landroid/graphics/RectF;->top:F

    iget v4, v4, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v3, v4

    invoke-static {v6, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-static {v0, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 4776
    cmpl-float v4, v3, v2

    if-gez v4, :cond_1e

    .line 4777
    mul-float v4, v5, v5

    mul-float/2addr v3, v3

    add-float/2addr v3, v4

    .line 4778
    mul-float v4, v2, v2

    cmpl-float v4, v3, v4

    if-gez v4, :cond_1e

    .line 4779
    float-to-double v4, v3

    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    double-to-float v0, v4

    .line 4780
    const v3, 0x3e99999a    # 0.3f

    mul-float/2addr v3, v1

    .line 4781
    const/high16 v4, 0x3fc00000    # 1.5f

    mul-float/2addr v1, v4

    sub-float v0, v2, v0

    const v4, 0x3a83126f    # 0.001f

    sub-float/2addr v2, v3

    invoke-static {v4, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    div-float/2addr v0, v2

    invoke-static {v0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v0

    mul-float/2addr v0, v1

    goto :goto_1e
.end method

.method static synthetic lambda$new$0(Ldev/flexy/controlcenter/CCView;)V
    .registers 1

    .prologue
    .line 395
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->onBackdropDropped()V

    return-void
.end method

.method static synthetic lambda$new$1(Ldev/flexy/controlcenter/CCView;)V
    .registers 1

    .prologue
    .line 395
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->onBackdropArrived()V

    return-void
.end method

.method static synthetic lambda$new$10(Ldev/flexy/controlcenter/CCView;)V
    .registers 5

    .prologue
    const/4 v3, 0x0

    .line 6444
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->swipe:Ldev/flexy/controlcenter/Glass$Spring;

    iget v0, v0, Ldev/flexy/controlcenter/Glass$Spring;->target:F

    cmpl-float v0, v0, v3

    if-nez v0, :cond_11

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->swipe:Ldev/flexy/controlcenter/Glass$Spring;

    iget v0, v0, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    cmpl-float v0, v0, v3

    if-eqz v0, :cond_1f

    .line 6445
    :cond_11
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->swipe:Ldev/flexy/controlcenter/Glass$Spring;

    const v1, 0x3ed70a3d    # 0.42f

    const v2, 0x3f51eb85    # 0.82f

    invoke-virtual {v0, v3, v1, v2}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 6446
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    .line 6448
    :cond_1f
    return-void
.end method

.method static synthetic lambda$new$2(Ldev/flexy/controlcenter/CCView;)V
    .registers 1

    .prologue
    .line 430
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->edgeCaptureNow()V

    return-void
.end method

.method static synthetic lambda$new$3(Ldev/flexy/controlcenter/CCView;)V
    .registers 1

    .prologue
    .line 432
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->prewarmGlass()V

    return-void
.end method

.method static synthetic lambda$new$4(Ldev/flexy/controlcenter/CCView;)V
    .registers 2

    .prologue
    .line 662
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->recordLaterQueued:Z

    .line 663
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    .line 664
    return-void
.end method

.method static synthetic lambda$new$5(Ldev/flexy/controlcenter/CCView;)V
    .registers 1

    .prologue
    .line 667
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->recordHidden()V

    return-void
.end method

.method static synthetic lambda$new$6(Ldev/flexy/controlcenter/CCView;)V
    .registers 1

    .prologue
    .line 903
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->recordRowsIdle()V

    return-void
.end method

.method static synthetic lambda$new$7(Ldev/flexy/controlcenter/CCView;)V
    .registers 1

    .prologue
    .line 1028
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->switchToNotifications()V

    return-void
.end method

.method static synthetic lambda$new$8(Ldev/flexy/controlcenter/CCView;)V
    .registers 1

    .prologue
    .line 1172
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->onLongPressSafely()V

    return-void
.end method

.method static synthetic lambda$new$9(Ldev/flexy/controlcenter/CCView;)V
    .registers 7

    .prologue
    const/4 v3, 0x0

    .line 1261
    move v4, v3

    .line 1263
    :goto_2
    :try_start_2
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->pages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v4, v0, :cond_38

    .line 1264
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->pages:Ljava/util/List;

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    move v2, v3

    .line 1265
    :goto_13
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-ge v2, v1, :cond_2e

    .line 1266
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/flexy/controlcenter/Module;

    .line 1267
    instance-of v5, v1, Ldev/flexy/controlcenter/EditTileModule;

    if-eqz v5, :cond_2a

    check-cast v1, Ldev/flexy/controlcenter/EditTileModule;

    iget-object v1, v1, Ldev/flexy/controlcenter/EditTileModule;->mirror:Ldev/flexy/controlcenter/EditTiles$Mirror;

    invoke-static {v1}, Ldev/flexy/controlcenter/EditTiles;->warm(Ldev/flexy/controlcenter/EditTiles$Mirror;)V
    :try_end_2a
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2a} :catch_32
    .catchall {:try_start_2 .. :try_end_2a} :catchall_39

    .line 1265
    :cond_2a
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_13

    .line 1263
    :cond_2e
    add-int/lit8 v0, v4, 0x1

    move v4, v0

    goto :goto_2

    .line 1270
    :catch_32
    move-exception v0

    .line 1271
    :try_start_33
    const-string v1, "tiles warm"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_38
    .catchall {:try_start_33 .. :try_end_38} :catchall_39

    .line 1275
    :cond_38
    return-void

    .line 1273
    :catchall_39
    move-exception v0

    .line 1274
    throw v0
.end method

.method private landGeometry()V
    .registers 9

    .prologue
    const v6, 0x41edccd0

    const/high16 v1, 0x3f000000    # 0.5f

    const/4 v7, 0x0

    const/high16 v0, 0x3f800000    # 1.0f

    .line 2904
    iget-boolean v2, p0, Ldev/flexy/controlcenter/CCView;->landscape:Z

    if-nez v2, :cond_11

    .line 2905
    iput v7, p0, Ldev/flexy/controlcenter/CCView;->lift:F

    .line 2906
    iput v0, p0, Ldev/flexy/controlcenter/CCView;->gridS:F

    .line 2921
    :goto_10
    return-void

    .line 2909
    :cond_11
    iget v2, p0, Ldev/flexy/controlcenter/CCView;->screenW:I

    int-to-float v2, v2

    iget v3, p0, Ldev/flexy/controlcenter/CCView;->pt:F

    div-float/2addr v2, v3

    .line 2910
    iget v3, p0, Ldev/flexy/controlcenter/CCView;->screenH:I

    int-to-float v3, v3

    iget v4, p0, Ldev/flexy/controlcenter/CCView;->pt:F

    div-float/2addr v3, v4

    .line 2911
    iget v4, p0, Ldev/flexy/controlcenter/CCView;->navBottom:I

    int-to-float v4, v4

    iget v5, p0, Ldev/flexy/controlcenter/CCView;->pt:F

    div-float/2addr v4, v5

    const/high16 v5, 0x41000000    # 8.0f

    add-float/2addr v4, v5

    invoke-static {v6, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 2912
    const/high16 v5, 0x41400000    # 12.0f

    sub-float v6, v4, v6

    invoke-static {v5, v6}, Ljava/lang/Math;->min(FF)F

    move-result v5

    invoke-static {v7, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    iput v5, p0, Ldev/flexy/controlcenter/CCView;->lift:F

    .line 2913
    const v5, 0x4232570b

    iget v6, p0, Ldev/flexy/controlcenter/CCView;->lift:F

    sub-float/2addr v5, v6

    .line 2914
    iget-object v6, p0, Ldev/flexy/controlcenter/CCView;->safeInsets:Landroid/graphics/Rect;

    iget v6, v6, Landroid/graphics/Rect;->left:I

    iget-object v7, p0, Ldev/flexy/controlcenter/CCView;->safeInsets:Landroid/graphics/Rect;

    iget v7, v7, Landroid/graphics/Rect;->right:I

    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I

    move-result v6

    int-to-float v6, v6

    iget v7, p0, Ldev/flexy/controlcenter/CCView;->pt:F

    div-float/2addr v6, v7

    .line 2915
    sub-float/2addr v3, v4

    sub-float/2addr v3, v5

    const v4, 0x439f5852    # 318.69f

    div-float/2addr v3, v4

    invoke-static {v0, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    .line 2916
    const/high16 v4, 0x40000000    # 2.0f

    mul-float/2addr v4, v6

    sub-float/2addr v2, v4

    const v4, 0x4438247b    # 736.57f

    div-float/2addr v2, v4

    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 2918
    const v3, 0x3f7fdf3b    # 0.9995f

    cmpl-float v3, v2, v3

    if-lez v3, :cond_74

    .line 2920
    :goto_6b
    cmpl-float v2, v0, v1

    if-ltz v2, :cond_72

    :goto_6f
    iput v0, p0, Ldev/flexy/controlcenter/CCView;->gridS:F

    goto :goto_10

    :cond_72
    move v0, v1

    goto :goto_6f

    :cond_74
    move v0, v2

    goto :goto_6b
.end method

.method private layoutModules()V
    .registers 12

    .prologue
    .line 2925
    const/4 v0, 0x2

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/CCView;->bumpSerial(I)V

    .line 2927
    sget-object v0, Ldev/flexy/controlcenter/Controls;->now:Ldev/flexy/controlcenter/Controls$State;

    invoke-static {v0}, Ldev/flexy/controlcenter/StatusRow;->twoLines(Ldev/flexy/controlcenter/Controls$State;)Z

    move-result v0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->statusTwo:Z

    .line 2928
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->editT:Ldev/flexy/controlcenter/Glass$Spring;

    iget v0, v0, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->laidEdit:F

    .line 2929
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->lift:F

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->laidLift:F

    .line 2930
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->gridS:F

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->laidS:F

    .line 2931
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->safeInsets:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->laidInsetL:I

    .line 2932
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->safeInsets:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->right:I

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->laidInsetR:I

    .line 2933
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->navBottom:I

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->laidNav:I

    .line 2934
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->pt:F

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->laidPt:F

    .line 2935
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->frameX:F

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->laidFrameX:F

    .line 2936
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->frameY:F

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->laidFrameY:F

    .line 2937
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->frameH:F

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->laidFrameH:F

    .line 2938
    iget-boolean v10, p0, Ldev/flexy/controlcenter/CCView;->landscape:Z

    .line 2941
    const/4 v0, 0x0

    move v8, v0

    :goto_3e
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->pages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v8, v0, :cond_e4

    .line 2942
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->pages:Ljava/util/List;

    invoke-interface {v0, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Ljava/util/List;

    .line 2943
    const/4 v0, 0x0

    move v9, v0

    :goto_51
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v0

    if-ge v9, v0, :cond_df

    .line 2944
    invoke-interface {v6, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Ldev/flexy/controlcenter/Module;

    .line 2945
    iget-object v0, v7, Ldev/flexy/controlcenter/Module;->spot:Ldev/flexy/controlcenter/Layout$Spot;

    .line 2946
    if-nez v10, :cond_8a

    .line 2947
    iget v0, v7, Ldev/flexy/controlcenter/Module;->col:I

    iput v0, v7, Ldev/flexy/controlcenter/Module;->dcol:I

    .line 2948
    iget v0, v7, Ldev/flexy/controlcenter/Module;->row:I

    iput v0, v7, Ldev/flexy/controlcenter/Module;->drow:I

    .line 2949
    iget v0, v7, Ldev/flexy/controlcenter/Module;->w:I

    iput v0, v7, Ldev/flexy/controlcenter/Module;->dw:I

    .line 2950
    iget v0, v7, Ldev/flexy/controlcenter/Module;->h:I

    iput v0, v7, Ldev/flexy/controlcenter/Module;->dh:I

    .line 2951
    const/4 v0, 0x0

    iput-boolean v0, v7, Ldev/flexy/controlcenter/Module;->landFull:Z

    .line 2952
    const/4 v0, 0x0

    iput-boolean v0, v7, Ldev/flexy/controlcenter/Module;->offGrid:Z

    .line 2964
    :goto_78
    iget-boolean v0, v7, Ldev/flexy/controlcenter/Module;->offGrid:Z

    if-eqz v0, :cond_ac

    .line 2966
    iget-object v0, v7, Ldev/flexy/controlcenter/Module;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->setEmpty()V

    .line 2967
    iget-object v0, v7, Ldev/flexy/controlcenter/Module;->shape:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->setEmpty()V

    .line 2943
    :cond_86
    :goto_86
    add-int/lit8 v0, v9, 0x1

    move v9, v0

    goto :goto_51

    .line 2953
    :cond_8a
    if-eqz v0, :cond_a5

    .line 2954
    iget v1, v0, Ldev/flexy/controlcenter/Layout$Spot;->col:I

    iput v1, v7, Ldev/flexy/controlcenter/Module;->dcol:I

    .line 2955
    iget v1, v0, Ldev/flexy/controlcenter/Layout$Spot;->row:I

    iput v1, v7, Ldev/flexy/controlcenter/Module;->drow:I

    .line 2956
    iget v1, v0, Ldev/flexy/controlcenter/Layout$Spot;->w:I

    iput v1, v7, Ldev/flexy/controlcenter/Module;->dw:I

    .line 2957
    iget v1, v0, Ldev/flexy/controlcenter/Layout$Spot;->h:I

    iput v1, v7, Ldev/flexy/controlcenter/Module;->dh:I

    .line 2958
    iget-boolean v1, v0, Ldev/flexy/controlcenter/Layout$Spot;->full:Z

    iput-boolean v1, v7, Ldev/flexy/controlcenter/Module;->landFull:Z

    .line 2959
    iget-boolean v0, v0, Ldev/flexy/controlcenter/Layout$Spot;->hidden:Z

    iput-boolean v0, v7, Ldev/flexy/controlcenter/Module;->offGrid:Z

    goto :goto_78

    .line 2961
    :cond_a5
    const/4 v0, 0x1

    iput-boolean v0, v7, Ldev/flexy/controlcenter/Module;->offGrid:Z

    .line 2962
    const/4 v0, 0x0

    iput-boolean v0, v7, Ldev/flexy/controlcenter/Module;->landFull:Z

    goto :goto_78

    .line 2970
    :cond_ac
    iget v1, v7, Ldev/flexy/controlcenter/Module;->dcol:I

    iget v2, v7, Ldev/flexy/controlcenter/Module;->drow:I

    iget v3, v7, Ldev/flexy/controlcenter/Module;->dw:I

    iget v4, v7, Ldev/flexy/controlcenter/Module;->dh:I

    iget-object v5, v7, Ldev/flexy/controlcenter/Module;->bounds:Landroid/graphics/RectF;

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Ldev/flexy/controlcenter/CCView;->cellRect(IIIILandroid/graphics/RectF;)Landroid/graphics/RectF;

    .line 2972
    :try_start_ba
    invoke-virtual {v7, p0}, Ldev/flexy/controlcenter/Module;->layout(Ldev/flexy/controlcenter/CCView;)V
    :try_end_bd
    .catch Ljava/lang/Throwable; {:try_start_ba .. :try_end_bd} :catch_be

    goto :goto_86

    .line 2973
    :catch_be
    move-exception v0

    .line 2974
    iget-boolean v1, v7, Ldev/flexy/controlcenter/Module;->layoutLogged:Z

    if-nez v1, :cond_86

    .line 2975
    const/4 v1, 0x1

    iput-boolean v1, v7, Ldev/flexy/controlcenter/Module;->layoutLogged:Z

    .line 2976
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "module layout "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, v7, Ldev/flexy/controlcenter/Module;->id:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_86

    .line 2941
    :cond_df
    add-int/lit8 v0, v8, 0x1

    move v8, v0

    goto/16 :goto_3e

    .line 2981
    :cond_e4
    if-eqz v10, :cond_10a

    .line 2983
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->plusR:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->setEmpty()V

    .line 2984
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->powerR:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->setEmpty()V

    .line 2993
    :goto_f0
    const/4 v0, 0x0

    move v1, v0

    :goto_f2
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->panels:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_186

    .line 2994
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->panels:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/Panel;

    .line 2995
    iget-boolean v2, v0, Ldev/flexy/controlcenter/Panel;->closing:Z

    if-eqz v2, :cond_17b

    .line 2993
    :goto_106
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_f2

    .line 2986
    :cond_10a
    const v0, 0x41e26666    # 28.3f

    iget v1, p0, Ldev/flexy/controlcenter/CCView;->pt:F

    mul-float/2addr v0, v1

    .line 2987
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->plusR:Landroid/graphics/RectF;

    const v2, 0x424ca3d7    # 51.16f

    invoke-virtual {p0, v2}, Ldev/flexy/controlcenter/CCView;->sx(F)F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float v3, v0, v3

    sub-float/2addr v2, v3

    const v3, 0x4211f5c3    # 36.49f

    invoke-virtual {p0, v3}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float v4, v0, v4

    sub-float/2addr v3, v4

    const v4, 0x424ca3d7    # 51.16f

    invoke-virtual {p0, v4}, Ldev/flexy/controlcenter/CCView;->sx(F)F

    move-result v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float v5, v0, v5

    add-float/2addr v4, v5

    const v5, 0x4211f5c3    # 36.49f

    .line 2988
    invoke-virtual {p0, v5}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float v6, v0, v6

    add-float/2addr v5, v6

    .line 2987
    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 2989
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->powerR:Landroid/graphics/RectF;

    const v2, 0x43aaeb85    # 341.84f

    invoke-virtual {p0, v2}, Ldev/flexy/controlcenter/CCView;->sx(F)F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float v3, v0, v3

    sub-float/2addr v2, v3

    const v3, 0x4211f5c3    # 36.49f

    invoke-virtual {p0, v3}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float v4, v0, v4

    sub-float/2addr v3, v4

    const v4, 0x43aaeb85    # 341.84f

    invoke-virtual {p0, v4}, Ldev/flexy/controlcenter/CCView;->sx(F)F

    move-result v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float v5, v0, v5

    add-float/2addr v4, v5

    const v5, 0x4211f5c3    # 36.49f

    .line 2990
    invoke-virtual {p0, v5}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v0, v6

    add-float/2addr v0, v5

    .line 2989
    invoke-virtual {v1, v2, v3, v4, v0}, Landroid/graphics/RectF;->set(FFFF)V

    goto/16 :goto_f0

    .line 2997
    :cond_17b
    :try_start_17b
    invoke-virtual {v0, p0}, Ldev/flexy/controlcenter/Panel;->relayout(Ldev/flexy/controlcenter/CCView;)V
    :try_end_17e
    .catch Ljava/lang/Throwable; {:try_start_17b .. :try_end_17e} :catch_17f

    goto :goto_106

    .line 2998
    :catch_17f
    move-exception v0

    .line 2999
    const-string v2, "panel layout"

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_106

    .line 3003
    :cond_186
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->scheduleHidden()V

    .line 3004
    return-void
.end method

.method private layoutSafely(ZIIII)V
    .registers 13

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 2683
    invoke-super/range {p0 .. p5}, Landroid/view/View;->onLayout(ZIIII)V

    .line 2685
    :try_start_5
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->measureScreen()V

    .line 2688
    iget-boolean v2, p0, Ldev/flexy/controlcenter/CCView;->landscape:Z

    if-eqz v2, :cond_ad

    move v3, v1

    :goto_d
    iget-boolean v2, p0, Ldev/flexy/controlcenter/CCView;->tablet:Z

    if-eqz v2, :cond_b0

    const/4 v2, 0x2

    :goto_12
    add-int v4, v3, v2

    .line 2689
    iget v2, p0, Ldev/flexy/controlcenter/CCView;->laidOrientation:I

    if-ltz v2, :cond_b3

    iget v2, p0, Ldev/flexy/controlcenter/CCView;->laidOrientation:I

    if-eq v4, v2, :cond_b3

    move v3, v1

    .line 2692
    :goto_1d
    iget-boolean v2, p0, Ldev/flexy/controlcenter/CCView;->landscape:Z

    if-eqz v2, :cond_b6

    iget v2, p0, Ldev/flexy/controlcenter/CCView;->lift:F

    iget v5, p0, Ldev/flexy/controlcenter/CCView;->laidLift:F

    cmpl-float v2, v2, v5

    if-nez v2, :cond_47

    iget v2, p0, Ldev/flexy/controlcenter/CCView;->gridS:F

    iget v5, p0, Ldev/flexy/controlcenter/CCView;->laidS:F

    cmpl-float v2, v2, v5

    if-nez v2, :cond_47

    iget-object v2, p0, Ldev/flexy/controlcenter/CCView;->safeInsets:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->left:I

    iget v5, p0, Ldev/flexy/controlcenter/CCView;->laidInsetL:I

    if-ne v2, v5, :cond_47

    iget-object v2, p0, Ldev/flexy/controlcenter/CCView;->safeInsets:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->right:I

    iget v5, p0, Ldev/flexy/controlcenter/CCView;->laidInsetR:I

    if-ne v2, v5, :cond_47

    iget v2, p0, Ldev/flexy/controlcenter/CCView;->navBottom:I

    iget v5, p0, Ldev/flexy/controlcenter/CCView;->laidNav:I

    if-eq v2, v5, :cond_b6

    :cond_47
    move v2, v1

    .line 2696
    :goto_48
    iget v5, p0, Ldev/flexy/controlcenter/CCView;->pt:F

    iget v6, p0, Ldev/flexy/controlcenter/CCView;->laidPt:F

    cmpl-float v5, v5, v6

    if-nez v5, :cond_68

    iget v5, p0, Ldev/flexy/controlcenter/CCView;->frameX:F

    iget v6, p0, Ldev/flexy/controlcenter/CCView;->laidFrameX:F

    cmpl-float v5, v5, v6

    if-nez v5, :cond_68

    iget v5, p0, Ldev/flexy/controlcenter/CCView;->frameY:F

    iget v6, p0, Ldev/flexy/controlcenter/CCView;->laidFrameY:F

    cmpl-float v5, v5, v6

    if-nez v5, :cond_68

    iget v5, p0, Ldev/flexy/controlcenter/CCView;->frameH:F

    iget v6, p0, Ldev/flexy/controlcenter/CCView;->laidFrameH:F

    cmpl-float v5, v5, v6

    if-eqz v5, :cond_69

    :cond_68
    move v0, v1

    .line 2698
    :cond_69
    if-nez v3, :cond_7f

    iget v5, p0, Ldev/flexy/controlcenter/CCView;->laidOrientation:I

    if-ltz v5, :cond_7f

    if-nez v2, :cond_7f

    if-nez v0, :cond_7f

    sub-int v0, p4, p2

    iget v2, p0, Ldev/flexy/controlcenter/CCView;->laidW:I

    if-ne v0, v2, :cond_7f

    sub-int v0, p5, p3

    iget v2, p0, Ldev/flexy/controlcenter/CCView;->laidH:I

    if-eq v0, v2, :cond_ac

    .line 2700
    :cond_7f
    if-eqz v3, :cond_84

    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->rotateBegin()V

    .line 2702
    :cond_84
    iput v4, p0, Ldev/flexy/controlcenter/CCView;->laidOrientation:I

    .line 2703
    sub-int v0, p4, p2

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->laidW:I

    .line 2704
    sub-int v0, p5, p3

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->laidH:I

    .line 2707
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    iget v2, p0, Ldev/flexy/controlcenter/CCView;->page:I

    int-to-float v2, v2

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->pageHeight()F

    move-result v4

    mul-float/2addr v2, v4

    invoke-virtual {v0, v2}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 2708
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->layoutModules()V

    .line 2709
    if-eqz v3, :cond_a3

    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->rotateEnd()V

    .line 2719
    :cond_a3
    if-eqz v3, :cond_ac

    iget v0, p0, Ldev/flexy/controlcenter/CCView;->shownFrames:I
    :try_end_a7
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_a7} :catch_bf

    if-lez v0, :cond_ac

    .line 2721
    :try_start_a9
    invoke-static {}, Ldev/flexy/controlcenter/CCHost;->rotated()V
    :try_end_ac
    .catch Ljava/lang/Throwable; {:try_start_a9 .. :try_end_ac} :catch_b8

    .line 2733
    :cond_ac
    :goto_ac
    return-void

    :cond_ad
    move v3, v0

    .line 2688
    goto/16 :goto_d

    :cond_b0
    move v2, v0

    goto/16 :goto_12

    :cond_b3
    move v3, v0

    .line 2689
    goto/16 :goto_1d

    :cond_b6
    move v2, v0

    .line 2692
    goto :goto_48

    .line 2722
    :catch_b8
    move-exception v0

    .line 2723
    :try_start_b9
    const-string v2, "rotated"

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_be
    .catch Ljava/lang/Throwable; {:try_start_b9 .. :try_end_be} :catch_bf

    goto :goto_ac

    .line 2727
    :catch_bf
    move-exception v0

    .line 2728
    iget-boolean v2, p0, Ldev/flexy/controlcenter/CCView;->layoutFailed:Z

    if-nez v2, :cond_ac

    .line 2729
    iput-boolean v1, p0, Ldev/flexy/controlcenter/CCView;->layoutFailed:Z

    .line 2730
    const-string v1, "layout"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_ac
.end method

.method static leftAligned(Ljava/lang/CharSequence;)Landroid/text/Layout$Alignment;
    .registers 2

    .prologue
    .line 5674
    invoke-static {p0}, Ldev/flexy/controlcenter/Lang;->rtlText(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_9

    sget-object v0, Landroid/text/Layout$Alignment;->ALIGN_OPPOSITE:Landroid/text/Layout$Alignment;

    :goto_8
    return-object v0

    .line 5675
    :cond_9
    sget-object v0, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;

    goto :goto_8
.end method

.method private liveGlass()Z
    .registers 2

    .prologue
    .line 5414
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    if-eqz v0, :cond_e

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/Glass;->nativeReady()Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    :goto_d
    return v0

    :cond_e
    const/4 v0, 0x0

    goto :goto_d
.end method

.method private static makeGroups()[Ldev/flexy/controlcenter/CCView$JoinGroup;
    .registers 4

    .prologue
    .line 4573
    const/4 v0, 0x4

    new-array v1, v0, [Ldev/flexy/controlcenter/CCView$JoinGroup;

    .line 4574
    const/4 v0, 0x0

    :goto_4
    array-length v2, v1

    if-ge v0, v2, :cond_12

    new-instance v2, Ldev/flexy/controlcenter/CCView$JoinGroup;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Ldev/flexy/controlcenter/CCView$JoinGroup;-><init>(Ldev/flexy/controlcenter/CCView$1;)V

    aput-object v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 4575
    :cond_12
    return-object v1
.end method

.method private measureJoin(Ldev/flexy/controlcenter/Module;FF)V
    .registers 14

    .prologue
    .line 4595
    const/4 v0, -0x1

    iput v0, p1, Ldev/flexy/controlcenter/Module;->joinGroup:I

    .line 4596
    const/4 v0, 0x0

    iput-boolean v0, p1, Ldev/flexy/controlcenter/Module;->joinOk:Z

    .line 4597
    const/4 v0, 0x0

    iput-boolean v0, p1, Ldev/flexy/controlcenter/Module;->joinMoved:Z

    .line 4598
    iput p3, p1, Ldev/flexy/controlcenter/Module;->joinExtraTy:F

    .line 4599
    iget-boolean v0, p1, Ldev/flexy/controlcenter/Module;->hidden:Z

    if-nez v0, :cond_19

    iget-boolean v0, p1, Ldev/flexy/controlcenter/Module;->offGrid:Z

    if-nez v0, :cond_19

    invoke-virtual {p1}, Ldev/flexy/controlcenter/Module;->drawsOwnGlass()Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 4626
    :cond_19
    :goto_19
    return-void

    .line 4602
    :cond_1a
    iget v0, p1, Ldev/flexy/controlcenter/Module;->editAlpha:F

    mul-float/2addr v0, p2

    iget v1, p1, Ldev/flexy/controlcenter/Module;->panelAlpha:F

    mul-float/2addr v0, v1

    .line 4603
    iput v0, p1, Ldev/flexy/controlcenter/Module;->joinAlpha:F

    .line 4604
    const/high16 v1, 0x3f000000    # 0.5f

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_19

    .line 4605
    invoke-direct {p0, p1, p3}, Ldev/flexy/controlcenter/CCView;->placeShape(Ldev/flexy/controlcenter/Module;F)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 4606
    iget-object v0, p1, Ldev/flexy/controlcenter/Module;->shape:Landroid/graphics/RectF;

    .line 4607
    iget v1, p0, Ldev/flexy/controlcenter/CCView;->curSx:F

    .line 4608
    iget v2, p0, Ldev/flexy/controlcenter/CCView;->curSy:F

    .line 4609
    iget v3, p0, Ldev/flexy/controlcenter/CCView;->curTx:F

    .line 4610
    iget v4, p0, Ldev/flexy/controlcenter/CCView;->curTy:F

    .line 4611
    const v5, 0x3c23d70a    # 0.01f

    cmpl-float v5, v1, v5

    if-lez v5, :cond_19

    const v5, 0x3c23d70a    # 0.01f

    cmpl-float v5, v2, v5

    if-lez v5, :cond_19

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v5

    const/4 v6, 0x0

    cmpl-float v5, v5, v6

    if-lez v5, :cond_19

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v5

    const/4 v6, 0x0

    cmpl-float v5, v5, v6

    if-lez v5, :cond_19

    .line 4612
    iget-object v5, p1, Ldev/flexy/controlcenter/Module;->joinRect:Landroid/graphics/RectF;

    iget v6, v0, Landroid/graphics/RectF;->left:F

    mul-float/2addr v6, v1

    add-float/2addr v6, v3

    iget v7, v0, Landroid/graphics/RectF;->top:F

    mul-float/2addr v7, v2

    add-float/2addr v7, v4

    iget v8, v0, Landroid/graphics/RectF;->right:F

    mul-float/2addr v8, v1

    add-float/2addr v8, v3

    iget v9, v0, Landroid/graphics/RectF;->bottom:F

    mul-float/2addr v9, v2

    add-float/2addr v9, v4

    invoke-virtual {v5, v6, v7, v8, v9}, Landroid/graphics/RectF;->set(FFFF)V

    .line 4614
    invoke-virtual {p1, p0, v0}, Ldev/flexy/controlcenter/Module;->radius(Ldev/flexy/controlcenter/CCView;Landroid/graphics/RectF;)F

    move-result v5

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v6

    mul-float/2addr v5, v6

    iput v5, p1, Ldev/flexy/controlcenter/Module;->joinRadius:F

    .line 4615
    iput v1, p1, Ldev/flexy/controlcenter/Module;->joinSx:F

    .line 4616
    iput v2, p1, Ldev/flexy/controlcenter/Module;->joinSy:F

    .line 4617
    iput v3, p1, Ldev/flexy/controlcenter/Module;->joinTx:F

    .line 4618
    iput v4, p1, Ldev/flexy/controlcenter/Module;->joinTy:F

    .line 4619
    iget-object v5, p1, Ldev/flexy/controlcenter/Module;->bounds:Landroid/graphics/RectF;

    .line 4620
    const/high16 v6, 0x3f000000    # 0.5f

    .line 4621
    iget v7, p0, Ldev/flexy/controlcenter/CCView;->joinBaseK:F

    sub-float/2addr v1, v7

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v7, 0x3a03126f    # 5.0E-4f

    cmpl-float v1, v1, v7

    if-gtz v1, :cond_ed

    iget v1, p0, Ldev/flexy/controlcenter/CCView;->joinBaseK:F

    sub-float v1, v2, v1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v2, 0x3a03126f    # 5.0E-4f

    cmpl-float v1, v1, v2

    if-gtz v1, :cond_ed

    iget v1, p0, Ldev/flexy/controlcenter/CCView;->joinBaseTx:F

    sub-float v1, v3, v1

    .line 4622
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpl-float v1, v1, v6

    if-gtz v1, :cond_ed

    iget v1, p0, Ldev/flexy/controlcenter/CCView;->joinBaseTy:F

    sub-float v1, v4, v1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpl-float v1, v1, v6

    if-gtz v1, :cond_ed

    iget v1, v0, Landroid/graphics/RectF;->left:F

    iget v2, v5, Landroid/graphics/RectF;->left:F

    sub-float/2addr v1, v2

    .line 4623
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpl-float v1, v1, v6

    if-gtz v1, :cond_ed

    iget v1, v0, Landroid/graphics/RectF;->top:F

    iget v2, v5, Landroid/graphics/RectF;->top:F

    sub-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpl-float v1, v1, v6

    if-gtz v1, :cond_ed

    iget v1, v0, Landroid/graphics/RectF;->right:F

    iget v2, v5, Landroid/graphics/RectF;->right:F

    sub-float/2addr v1, v2

    .line 4624
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpl-float v1, v1, v6

    if-gtz v1, :cond_ed

    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    iget v1, v5, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpl-float v0, v0, v6

    if-lez v0, :cond_f5

    :cond_ed
    const/4 v0, 0x1

    :goto_ee
    iput-boolean v0, p1, Ldev/flexy/controlcenter/Module;->joinMoved:Z

    .line 4625
    const/4 v0, 0x1

    iput-boolean v0, p1, Ldev/flexy/controlcenter/Module;->joinOk:Z

    goto/16 :goto_19

    .line 4624
    :cond_f5
    const/4 v0, 0x0

    goto :goto_ee
.end method

.method private measureScreen()V
    .registers 13

    .prologue
    const/4 v11, 0x1

    const/4 v0, 0x0

    .line 2802
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getRootView()Landroid/view/View;

    move-result-object v2

    .line 2803
    if-eqz v2, :cond_a9

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v1

    if-lez v1, :cond_a9

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v1

    .line 2804
    :goto_12
    if-eqz v2, :cond_ad

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v3

    if-lez v3, :cond_ad

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v2

    .line 2805
    :goto_1e
    iput v1, p0, Ldev/flexy/controlcenter/CCView;->screenW:I

    .line 2806
    iput v2, p0, Ldev/flexy/controlcenter/CCView;->screenH:I

    .line 2809
    :try_start_22
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    .line 2810
    const/4 v4, 0x0

    cmpl-float v4, v3, v4

    if-lez v4, :cond_33

    iput v3, p0, Ldev/flexy/controlcenter/CCView;->density:F
    :try_end_33
    .catch Ljava/lang/Throwable; {:try_start_22 .. :try_end_33} :catch_18e

    .line 2814
    :cond_33
    :goto_33
    iget-object v3, p0, Ldev/flexy/controlcenter/CCView;->loc:[I

    invoke-virtual {p0, v3}, Ldev/flexy/controlcenter/CCView;->getLocationOnScreen([I)V

    .line 2815
    iget-object v3, p0, Ldev/flexy/controlcenter/CCView;->loc:[I

    aget v3, v3, v0

    int-to-float v3, v3

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getTranslationX()F

    move-result v4

    sub-float/2addr v3, v4

    iput v3, p0, Ldev/flexy/controlcenter/CCView;->originX:F

    .line 2816
    iget-object v3, p0, Ldev/flexy/controlcenter/CCView;->loc:[I

    aget v3, v3, v11

    int-to-float v3, v3

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getTranslationY()F

    move-result v4

    sub-float/2addr v3, v4

    iput v3, p0, Ldev/flexy/controlcenter/CCView;->originY:F

    .line 2821
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object v8

    .line 2822
    if-eqz v8, :cond_196

    .line 2823
    invoke-static {}, Landroid/view/WindowInsets$Type;->statusBars()I

    move-result v3

    invoke-virtual {v8, v3}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object v3

    iget v3, v3, Landroid/graphics/Insets;->top:I

    iput v3, p0, Ldev/flexy/controlcenter/CCView;->statusInset:I

    .line 2824
    invoke-virtual {v8}, Landroid/view/WindowInsets;->getDisplayCutout()Landroid/view/DisplayCutout;

    move-result-object v3

    .line 2825
    iget-object v4, p0, Ldev/flexy/controlcenter/CCView;->cutout:Landroid/graphics/Rect;

    invoke-virtual {v4}, Landroid/graphics/Rect;->setEmpty()V

    .line 2826
    if-eqz v3, :cond_191

    .line 2827
    invoke-virtual {v3}, Landroid/view/DisplayCutout;->getBoundingRects()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    move v3, v0

    move v4, v0

    move v5, v0

    :goto_78
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_b1

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Rect;

    .line 2828
    iget v7, v0, Landroid/graphics/Rect;->top:I

    if-gtz v7, :cond_a6

    .line 2829
    iget v5, v0, Landroid/graphics/Rect;->left:I

    .line 2830
    iget v4, v0, Landroid/graphics/Rect;->right:I

    .line 2831
    iget v3, v0, Landroid/graphics/Rect;->bottom:I

    .line 2832
    iget-object v7, p0, Ldev/flexy/controlcenter/CCView;->cutout:Landroid/graphics/Rect;

    invoke-virtual {v7, v0}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 2833
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->cutout:Landroid/graphics/Rect;

    iget v7, p0, Ldev/flexy/controlcenter/CCView;->originX:F

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    neg-int v7, v7

    iget v9, p0, Ldev/flexy/controlcenter/CCView;->originY:F

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    neg-int v9, v9

    invoke-virtual {v0, v7, v9}, Landroid/graphics/Rect;->offset(II)V

    :cond_a6
    move v0, v3

    move v3, v0

    .line 2835
    goto :goto_78

    .line 2803
    :cond_a9
    iget v1, p0, Ldev/flexy/controlcenter/CCView;->screenW:I

    goto/16 :goto_12

    .line 2804
    :cond_ad
    iget v2, p0, Ldev/flexy/controlcenter/CCView;->screenH:I

    goto/16 :goto_1e

    :cond_b1
    move v7, v3

    move v6, v4

    .line 2840
    :goto_b3
    :try_start_b3
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result v0

    invoke-static {}, Landroid/view/WindowInsets$Type;->displayCutout()I

    move-result v3

    or-int/2addr v0, v3

    .line 2839
    invoke-virtual {v8, v0}, Landroid/view/WindowInsets;->getInsetsIgnoringVisibility(I)Landroid/graphics/Insets;

    move-result-object v0

    .line 2841
    iget-object v3, p0, Ldev/flexy/controlcenter/CCView;->safeInsets:Landroid/graphics/Rect;

    iget v4, v0, Landroid/graphics/Insets;->left:I

    iget v9, v0, Landroid/graphics/Insets;->top:I

    iget v10, v0, Landroid/graphics/Insets;->right:I

    iget v0, v0, Landroid/graphics/Insets;->bottom:I

    invoke-virtual {v3, v4, v9, v10, v0}, Landroid/graphics/Rect;->set(IIII)V

    .line 2843
    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v0

    .line 2842
    invoke-virtual {v8, v0}, Landroid/view/WindowInsets;->getInsetsIgnoringVisibility(I)Landroid/graphics/Insets;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Insets;->bottom:I

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->navBottom:I
    :try_end_d9
    .catch Ljava/lang/Throwable; {:try_start_b3 .. :try_end_d9} :catch_180

    .line 2853
    :cond_d9
    :goto_d9
    iget v3, p0, Ldev/flexy/controlcenter/CCView;->navBottom:I

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->safeInsets:Landroid/graphics/Rect;

    iget v4, v0, Landroid/graphics/Rect;->right:I

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Ldev/flexy/controlcenter/CCView;->applyFit(IIIIIII)V

    .line 2854
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    if-eqz v0, :cond_ee

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    iget v3, p0, Ldev/flexy/controlcenter/CCView;->pt:F

    invoke-virtual {v0, v3}, Ldev/flexy/controlcenter/Glass;->setPointScale(F)V

    .line 2856
    :cond_ee
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->pt:F

    invoke-static {v0}, Ldev/flexy/controlcenter/Backdrop;->setPointScale(F)V

    .line 2857
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->pt:F

    invoke-static {v0}, Ldev/flexy/controlcenter/SystemBlur;->setPointScale(F)V

    .line 2858
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->landGeometry()V

    .line 2860
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->hostSizeLogged:Z

    if-nez v0, :cond_17f

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getWidth()I

    move-result v0

    if-lez v0, :cond_17f

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getHeight()I

    move-result v0

    if-lez v0, :cond_17f

    .line 2861
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getWidth()I

    move-result v0

    add-int/lit8 v3, v1, -0x1

    if-lt v0, v3, :cond_11b

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getHeight()I

    move-result v0

    add-int/lit8 v3, v2, -0x1

    if-ge v0, v3, :cond_17f

    .line 2862
    :cond_11b
    iput-boolean v11, p0, Ldev/flexy/controlcenter/CCView;->hostSizeLogged:Z

    .line 2863
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "host "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getWidth()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "x"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getHeight()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " at "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v3, p0, Ldev/flexy/controlcenter/CCView;->originX:F

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ","

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v3, p0, Ldev/flexy/controlcenter/CCView;->originY:F

    .line 2864
    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " on a "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " screen: the Control Center is clipped to it"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2863
    invoke-static {v0}, Ldev/flexy/controlcenter/XLog;->i(Ljava/lang/String;)V

    .line 2882
    :cond_17f
    return-void

    .line 2844
    :catch_180
    move-exception v0

    .line 2845
    iget-boolean v3, p0, Ldev/flexy/controlcenter/CCView;->insetsFailed:Z

    if-nez v3, :cond_d9

    .line 2846
    iput-boolean v11, p0, Ldev/flexy/controlcenter/CCView;->insetsFailed:Z

    .line 2847
    const-string v3, "insets"

    invoke-static {v3, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto/16 :goto_d9

    .line 2811
    :catch_18e
    move-exception v3

    goto/16 :goto_33

    :cond_191
    move v7, v0

    move v6, v0

    move v5, v0

    goto/16 :goto_b3

    :cond_196
    move v7, v0

    move v6, v0

    move v5, v0

    goto/16 :goto_d9
.end method

.method private move(Landroid/view/MotionEvent;FFFFZ)V
    .registers 12

    .prologue
    const/4 v4, 0x1

    .line 6209
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->target:I

    packed-switch v0, :pswitch_data_15a

    .line 6307
    :cond_6
    :goto_6
    :pswitch_6
    return-void

    .line 6211
    :pswitch_7
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->tPanel:Ldev/flexy/controlcenter/Panel;

    if-eqz v0, :cond_6

    .line 6212
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->handover:Z

    if-eqz v0, :cond_2a

    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->armed:Z

    if-nez v0, :cond_2a

    .line 6214
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->lpX:F

    sub-float v0, p2, v0

    float-to-double v0, v0

    iget v2, p0, Ldev/flexy/controlcenter/CCView;->lpY:F

    sub-float v2, p3, v2

    float-to-double v2, v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v0

    iget v2, p0, Ldev/flexy/controlcenter/CCView;->touchSlop:I

    int-to-double v2, v2

    cmpg-double v0, v0, v2

    if-lez v0, :cond_6

    .line 6215
    iput-boolean v4, p0, Ldev/flexy/controlcenter/CCView;->armed:Z

    .line 6217
    :cond_2a
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->tPanel:Ldev/flexy/controlcenter/Panel;

    invoke-virtual {v0, p0, p1, p2, p3}, Ldev/flexy/controlcenter/Panel;->onTouch(Ldev/flexy/controlcenter/CCView;Landroid/view/MotionEvent;FF)V

    goto :goto_6

    .line 6220
    :pswitch_30
    invoke-static {p0, p1, p2, p3}, Ldev/flexy/controlcenter/FeatureEdit;->onTouch(Ldev/flexy/controlcenter/CCView;Landroid/view/MotionEvent;FF)Z

    goto :goto_6

    .line 6223
    :pswitch_34
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->tModule:Ldev/flexy/controlcenter/Module;

    .line 6224
    if-eqz v0, :cond_6

    .line 6226
    iget-boolean v1, p0, Ldev/flexy/controlcenter/CCView;->longDone:Z

    if-nez v1, :cond_6

    .line 6227
    iget-boolean v1, p0, Ldev/flexy/controlcenter/CCView;->paging:Z

    if-eqz v1, :cond_44

    .line 6228
    invoke-direct {p0, p5}, Ldev/flexy/controlcenter/CCView;->pageDrag(F)V

    goto :goto_6

    .line 6231
    :cond_44
    iget-boolean v1, p0, Ldev/flexy/controlcenter/CCView;->noDrag:Z

    if-nez v1, :cond_84

    invoke-virtual {v0}, Ldev/flexy/controlcenter/Module;->draggable()Z

    move-result v1

    if-eqz v1, :cond_84

    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->tPart:Ljava/lang/String;

    if-nez v1, :cond_84

    .line 6232
    iget-boolean v1, p0, Ldev/flexy/controlcenter/CCView;->dragging:Z

    if-nez v1, :cond_6b

    if-eqz p6, :cond_6b

    .line 6233
    invoke-static {v0, p4, p5}, Ldev/flexy/controlcenter/CCView;->dragsAlong(Ldev/flexy/controlcenter/Module;FF)Z

    move-result v1

    if-eqz v1, :cond_b2

    .line 6234
    iput-boolean v4, p0, Ldev/flexy/controlcenter/CCView;->dragging:Z

    .line 6235
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->longPress:Ljava/lang/Runnable;

    invoke-virtual {p0, v1}, Ldev/flexy/controlcenter/CCView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 6236
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->disallowShade()V

    .line 6237
    invoke-virtual {v0, p0}, Ldev/flexy/controlcenter/Module;->onDragStart(Ldev/flexy/controlcenter/CCView;)V

    .line 6244
    :cond_6b
    :goto_6b
    iget-boolean v1, p0, Ldev/flexy/controlcenter/CCView;->dragging:Z

    if-eqz v1, :cond_80

    .line 6245
    iget-object v1, v0, Ldev/flexy/controlcenter/Module;->press:Ldev/flexy/controlcenter/Glass$Press;

    iget v2, p0, Ldev/flexy/controlcenter/CCView;->page:I

    invoke-virtual {p0, v2, p3}, Ldev/flexy/controlcenter/CCView;->toPageY(IF)F

    move-result v2

    invoke-virtual {v1, p2, v2}, Ldev/flexy/controlcenter/Glass$Press;->move(FF)V

    .line 6246
    invoke-virtual {v0, p0, p4, p5}, Ldev/flexy/controlcenter/Module;->onDrag(Ldev/flexy/controlcenter/CCView;FF)V

    .line 6247
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    .line 6249
    :cond_80
    iget-boolean v1, p0, Ldev/flexy/controlcenter/CCView;->noDrag:Z

    if-eqz v1, :cond_6

    .line 6251
    :cond_84
    iget-boolean v1, p0, Ldev/flexy/controlcenter/CCView;->moved:Z

    if-nez v1, :cond_a9

    if-eqz p6, :cond_a9

    .line 6252
    iput-boolean v4, p0, Ldev/flexy/controlcenter/CCView;->moved:Z

    .line 6253
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->longPress:Ljava/lang/Runnable;

    invoke-virtual {p0, v1}, Ldev/flexy/controlcenter/CCView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 6254
    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/CCView;->release(Ldev/flexy/controlcenter/Module;)V

    .line 6255
    invoke-static {p5}, Ljava/lang/Math;->abs(F)F

    move-result v0

    invoke-static {p4}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpl-float v0, v0, v1

    if-lez v0, :cond_b5

    invoke-direct {p0, p5}, Ldev/flexy/controlcenter/CCView;->canPage(F)Z

    move-result v0

    if-eqz v0, :cond_b5

    .line 6256
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->startPaging()V

    .line 6262
    :cond_a9
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->paging:Z

    if-nez v0, :cond_6

    invoke-direct {p0, p4, p5}, Ldev/flexy/controlcenter/CCView;->collapseIfSwipedUp(FF)V

    goto/16 :goto_6

    .line 6241
    :cond_b2
    iput-boolean v4, p0, Ldev/flexy/controlcenter/CCView;->noDrag:Z

    goto :goto_6b

    .line 6257
    :cond_b5
    invoke-direct {p0, p4, p5}, Ldev/flexy/controlcenter/CCView;->canSwipe(FF)Z

    move-result v0

    if-eqz v0, :cond_a9

    .line 6258
    invoke-direct {p0, p1, p4}, Ldev/flexy/controlcenter/CCView;->startSwipe(Landroid/view/MotionEvent;F)V

    goto/16 :goto_6

    .line 6266
    :pswitch_c0
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->moved:Z

    if-nez v0, :cond_e2

    if-eqz p6, :cond_e2

    .line 6267
    iput-boolean v4, p0, Ldev/flexy/controlcenter/CCView;->moved:Z

    .line 6268
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->longPress:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/CCView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 6269
    invoke-static {p5}, Ljava/lang/Math;->abs(F)F

    move-result v0

    invoke-static {p4}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpl-float v0, v0, v1

    if-lez v0, :cond_eb

    invoke-direct {p0, p5}, Ldev/flexy/controlcenter/CCView;->canPage(F)Z

    move-result v0

    if-eqz v0, :cond_eb

    .line 6270
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->startPaging()V

    .line 6276
    :cond_e2
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->paging:Z

    if-eqz v0, :cond_f6

    invoke-direct {p0, p5}, Ldev/flexy/controlcenter/CCView;->pageDrag(F)V

    goto/16 :goto_6

    .line 6271
    :cond_eb
    invoke-direct {p0, p4, p5}, Ldev/flexy/controlcenter/CCView;->canSwipe(FF)Z

    move-result v0

    if-eqz v0, :cond_e2

    .line 6272
    invoke-direct {p0, p1, p4}, Ldev/flexy/controlcenter/CCView;->startSwipe(Landroid/view/MotionEvent;F)V

    goto/16 :goto_6

    .line 6277
    :cond_f6
    invoke-direct {p0, p4, p5}, Ldev/flexy/controlcenter/CCView;->collapseIfSwipedUp(FF)V

    goto/16 :goto_6

    .line 6280
    :pswitch_fb
    invoke-direct {p0, p1, p4}, Ldev/flexy/controlcenter/CCView;->swipeMove(Landroid/view/MotionEvent;F)V

    goto/16 :goto_6

    .line 6283
    :pswitch_100
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->moved:Z

    if-nez v0, :cond_6

    if-eqz p6, :cond_6

    .line 6284
    iput-boolean v4, p0, Ldev/flexy/controlcenter/CCView;->moved:Z

    .line 6285
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->longPress:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/CCView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 6286
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->tPower:Z

    if-eqz v0, :cond_11b

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->powerPress:Ldev/flexy/controlcenter/Glass$Press;

    :goto_113
    invoke-virtual {v0}, Ldev/flexy/controlcenter/Glass$Press;->up()V

    .line 6287
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    goto/16 :goto_6

    .line 6286
    :cond_11b
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->plusPress:Ldev/flexy/controlcenter/Glass$Press;

    goto :goto_113

    .line 6292
    :pswitch_11e
    iput p3, p0, Ldev/flexy/controlcenter/CCView;->colFingerY:F

    .line 6293
    iput p2, p0, Ldev/flexy/controlcenter/CCView;->colFingerX:F

    .line 6294
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    .line 6295
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->pageColumnX()F

    move-result v0

    invoke-virtual {p0, v0, p3}, Ldev/flexy/controlcenter/CCView;->pageColumnAt(FF)I

    move-result v1

    .line 6297
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->editing:Z

    if-eqz v0, :cond_150

    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->landscape:Z

    if-nez v0, :cond_150

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->pageColumnExtra()I

    move-result v0

    if-lez v0, :cond_150

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->pages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 6299
    :goto_141
    if-ltz v1, :cond_6

    if-gt v1, v0, :cond_6

    iget v0, p0, Ldev/flexy/controlcenter/CCView;->tPage:I

    if-eq v1, v0, :cond_6

    .line 6300
    iput v1, p0, Ldev/flexy/controlcenter/CCView;->tPage:I

    .line 6301
    invoke-direct {p0, v1}, Ldev/flexy/controlcenter/CCView;->columnPage(I)V

    goto/16 :goto_6

    .line 6298
    :cond_150
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->pages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    goto :goto_141

    .line 6209
    nop

    :pswitch_data_15a
    .packed-switch 0x1
        :pswitch_7
        :pswitch_30
        :pswitch_34
        :pswitch_c0
        :pswitch_100
        :pswitch_11e
        :pswitch_6
        :pswitch_fb
    .end packed-switch
.end method

.method private static ms(Ljava/lang/StringBuilder;J)V
    .registers 10

    .prologue
    const-wide/16 v4, 0xa

    const-wide/16 v0, 0x0

    .line 3197
    cmp-long v2, p1, v0

    if-gez v2, :cond_9

    move-wide p1, v0

    .line 3198
    :cond_9
    const-wide/32 v0, 0xc350

    add-long/2addr v0, p1

    const-wide/32 v2, 0x186a0

    div-long/2addr v0, v2

    .line 3199
    div-long v2, v0, v4

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0x2e

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    rem-long/2addr v0, v4

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 3200
    return-void
.end method

.method private node()Landroid/graphics/RenderNode;
    .registers 4

    .prologue
    const/4 v2, 0x0

    .line 3468
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->contentNode:Landroid/graphics/RenderNode;

    .line 3469
    if-nez v0, :cond_14

    .line 3470
    new-instance v0, Landroid/graphics/RenderNode;

    const-string v1, "ControlCenterContent"

    invoke-direct {v0, v1}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    .line 3472
    invoke-virtual {v0, v2}, Landroid/graphics/RenderNode;->setHasOverlappingRendering(Z)Z

    .line 3473
    invoke-virtual {v0, v2}, Landroid/graphics/RenderNode;->setClipToBounds(Z)Z

    .line 3474
    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->contentNode:Landroid/graphics/RenderNode;

    .line 3476
    :cond_14
    return-object v0
.end method

.method private onBackdropArrived()V
    .registers 1

    .prologue
    .line 1383
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->scheduleHidden()V

    .line 1384
    return-void
.end method

.method private onBackdropDropped()V
    .registers 3

    .prologue
    .line 1370
    const/4 v0, 0x0

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->glassSnap:Ldev/flexy/controlcenter/Backdrop$Snapshot;

    .line 1371
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->glassFading:Z

    .line 1372
    const/4 v0, 0x0

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->liquidT:F

    .line 1373
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    if-eqz v0, :cond_12

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/Glass;->clearBackdrop()V

    .line 1375
    :cond_12
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->bdMode:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_18

    .line 1379
    :goto_17
    return-void

    .line 1377
    :cond_18
    const/4 v0, 0x4

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/CCView;->bumpSerial(I)V

    .line 1378
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->scheduleHidden()V

    goto :goto_17
.end method

.method private onClosed()V
    .registers 8

    .prologue
    const/4 v1, 0x1

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    .line 1931
    const/4 v0, 0x1

    :try_start_5
    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/CCView;->endGesture(Z)V

    .line 1935
    const-string v0, "closed"

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/CCView;->dropEdge(Ljava/lang/String;)V

    .line 1936
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->panels:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v3, v0

    :goto_16
    if-ltz v3, :cond_27

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->panels:Ljava/util/List;

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/Panel;

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/CCView;->removePanel(Ldev/flexy/controlcenter/Panel;)V

    add-int/lit8 v0, v3, -0x1

    move v3, v0

    goto :goto_16

    .line 1937
    :cond_27
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->editing:Z

    if-eqz v0, :cond_2f

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/CCView;->setEditing(Z)V

    .line 1938
    :cond_2f
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->editT:Ldev/flexy/controlcenter/Glass$Spring;

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 1939
    const/4 v0, 0x0

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->page:I

    .line 1940
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 1942
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->colTouch:Z

    move v0, v2

    .line 1943
    :goto_42
    iget-object v3, p0, Ldev/flexy/controlcenter/CCView;->colMag:[Ldev/flexy/controlcenter/Glass$Spring;

    array-length v3, v3

    if-ge v0, v3, :cond_63

    .line 1944
    iget-object v3, p0, Ldev/flexy/controlcenter/CCView;->colMag:[Ldev/flexy/controlcenter/Glass$Spring;

    aget-object v3, v3, v0

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v3, v4}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 1945
    iget-object v3, p0, Ldev/flexy/controlcenter/CCView;->colLit:[Ldev/flexy/controlcenter/Glass$Spring;

    aget-object v3, v3, v0

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 1946
    iget-object v3, p0, Ldev/flexy/controlcenter/CCView;->colDy:[Ldev/flexy/controlcenter/Glass$Spring;

    aget-object v3, v3, v0

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 1943
    add-int/lit8 v0, v0, 0x1

    goto :goto_42

    .line 1948
    :cond_63
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->colMix:Ldev/flexy/controlcenter/Glass$Spring;

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 1949
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->colDx:Ldev/flexy/controlcenter/Glass$Spring;

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 1950
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->pageZ:Ldev/flexy/controlcenter/Glass$Spring;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v0, v3}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 1951
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->pageZa:Ldev/flexy/controlcenter/Glass$Spring;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v0, v3}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 1952
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->colOv:Ldev/flexy/controlcenter/Glass$Spring;

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 1953
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->colHeld:Ldev/flexy/controlcenter/Glass$Spring;

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 1954
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->colAct:Ldev/flexy/controlcenter/Glass$Spring;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v0, v3}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 1955
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->colDim:Ldev/flexy/controlcenter/Glass$Spring;

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 1956
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->pageDy:Ldev/flexy/controlcenter/Glass$Spring;

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 1957
    const/4 v0, 0x0

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->colSwitches:I

    .line 1958
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->colEmpty:Z

    .line 1959
    const-wide/16 v4, 0x0

    iput-wide v4, p0, Ldev/flexy/controlcenter/CCView;->colLastNs:J

    .line 1960
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->editChrome:Ldev/flexy/controlcenter/Glass$Spring;

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 1961
    const-wide/16 v4, 0x0

    iput-wide v4, p0, Ldev/flexy/controlcenter/CCView;->editExitMs:J

    .line 1962
    const-wide/16 v4, 0x0

    iput-wide v4, p0, Ldev/flexy/controlcenter/CCView;->openShowNs:J

    .line 1965
    const/4 v0, 0x0

    iget v3, p0, Ldev/flexy/controlcenter/CCView;->expansion:F

    invoke-static {v0, v3}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->prog:F

    .line 1966
    const/4 v0, 0x0

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->progV:F

    .line 1967
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->catchUp:Z

    .line 1968
    const-wide/16 v4, 0x0

    iput-wide v4, p0, Ldev/flexy/controlcenter/CCView;->progAt:J

    .line 1969
    const-wide/16 v4, 0x0

    iput-wide v4, p0, Ldev/flexy/controlcenter/CCView;->segAt:J

    .line 1970
    const-wide/16 v4, 0x0

    iput-wide v4, p0, Ldev/flexy/controlcenter/CCView;->segLastAt:J

    .line 1971
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->pullNew:Z

    move v0, v2

    .line 1973
    :goto_d3
    const/16 v3, 0x9

    if-ge v0, v3, :cond_e5

    .line 1974
    iget-object v3, p0, Ldev/flexy/controlcenter/CCView;->rowX:[F

    iget v4, p0, Ldev/flexy/controlcenter/CCView;->prog:F

    aput v4, v3, v0

    .line 1975
    iget-object v3, p0, Ldev/flexy/controlcenter/CCView;->rowV:[F

    const/4 v4, 0x0

    aput v4, v3, v0

    .line 1973
    add-int/lit8 v0, v0, 0x1

    goto :goto_d3

    .line 1977
    :cond_e5
    const/4 v0, 0x0

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->stretch:F

    .line 1978
    const/4 v0, 0x0

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->stretchV:F

    .line 1979
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->rowsTracked:Z

    .line 1980
    const-wide/16 v4, 0x0

    iput-wide v4, p0, Ldev/flexy/controlcenter/CCView;->rowsAt:J

    .line 1981
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->prog:F

    cmpl-float v0, v0, v6

    if-ltz v0, :cond_131

    move v0, v1

    :goto_f9
    iput-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->rowsSettled:Z

    .line 1982
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->rowsCatch:Z

    .line 1984
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->lastDrawnContent:Z

    .line 1985
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->ui:Landroid/os/Handler;

    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->rowsIdle:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1986
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->rowsIdleQueued:Z

    .line 1987
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->panelsMoved:Z

    .line 1988
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->swipe:Ldev/flexy/controlcenter/Glass$Spring;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 1989
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->switchPending:Z

    .line 1990
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->switchNow:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/CCView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 1991
    const/4 v0, 0x0

    sput-boolean v0, Ldev/flexy/controlcenter/CCView;->motionNow:Z

    .line 1993
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Ldev/flexy/controlcenter/CCView;->lastFrame:J

    .line 1995
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->wasRest:Z

    .line 1996
    const/4 v0, 0x0

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->shownFrames:I

    .line 1998
    const/4 v0, 0x2

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/CCView;->bumpSerial(I)V

    .line 1999
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->scheduleHidden()V
    :try_end_130
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_130} :catch_133

    .line 2003
    :goto_130
    return-void

    :cond_131
    move v0, v2

    .line 1981
    goto :goto_f9

    .line 2000
    :catch_133
    move-exception v0

    .line 2001
    const-string v1, "closed"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_130
.end method

.method private static onContent(I)Z
    .registers 2

    .prologue
    .line 6014
    const/4 v0, 0x3

    if-eq p0, v0, :cond_c

    const/4 v0, 0x5

    if-eq p0, v0, :cond_c

    const/4 v0, 0x2

    if-eq p0, v0, :cond_c

    const/4 v0, 0x6

    if-ne p0, v0, :cond_e

    :cond_c
    const/4 v0, 0x1

    :goto_d
    return v0

    :cond_e
    const/4 v0, 0x0

    goto :goto_d
.end method

.method private onLongPress()V
    .registers 7

    .prologue
    const/4 v5, 0x0

    const/4 v4, 0x0

    const/4 v3, 0x1

    .line 6823
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->moved:Z

    if-nez v0, :cond_f

    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->dragging:Z

    if-nez v0, :cond_f

    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->paging:Z

    if-eqz v0, :cond_10

    .line 6872
    :cond_f
    :goto_f
    return-void

    .line 6824
    :cond_10
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->target:I

    packed-switch v0, :pswitch_data_7c

    .line 6871
    :cond_15
    :goto_15
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    goto :goto_f

    .line 6826
    :pswitch_19
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->tModule:Ldev/flexy/controlcenter/Module;

    .line 6827
    if-eqz v0, :cond_f

    .line 6828
    iput-boolean v3, p0, Ldev/flexy/controlcenter/CCView;->longDone:Z

    .line 6829
    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/CCView;->release(Ldev/flexy/controlcenter/Module;)V

    .line 6830
    invoke-virtual {p0, v4}, Ldev/flexy/controlcenter/CCView;->haptic(I)V

    .line 6832
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->disallowShade()V

    .line 6833
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->topPanel()Ldev/flexy/controlcenter/Panel;

    move-result-object v1

    .line 6834
    iget-object v2, p0, Ldev/flexy/controlcenter/CCView;->tPart:Ljava/lang/String;

    invoke-virtual {v0, p0, v2}, Ldev/flexy/controlcenter/Module;->onLongPress(Ldev/flexy/controlcenter/CCView;Ljava/lang/String;)V

    .line 6835
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->topPanel()Ldev/flexy/controlcenter/Panel;

    move-result-object v0

    .line 6836
    if-eqz v0, :cond_15

    if-eq v0, v1, :cond_15

    .line 6839
    iput v3, p0, Ldev/flexy/controlcenter/CCView;->target:I

    .line 6840
    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->tPanel:Ldev/flexy/controlcenter/Panel;

    .line 6841
    iput-object v5, p0, Ldev/flexy/controlcenter/CCView;->tModule:Ldev/flexy/controlcenter/Module;

    .line 6842
    iput-object v5, p0, Ldev/flexy/controlcenter/CCView;->tPart:Ljava/lang/String;

    .line 6843
    iput-boolean v3, p0, Ldev/flexy/controlcenter/CCView;->handover:Z

    .line 6844
    iput-boolean v4, p0, Ldev/flexy/controlcenter/CCView;->armed:Z

    .line 6845
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->lastX:F

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->lpX:F

    .line 6846
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->lastY:F

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->lpY:F

    goto :goto_15

    .line 6851
    :pswitch_4e
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->tPower:Z

    if-eqz v0, :cond_15

    .line 6852
    iput-boolean v3, p0, Ldev/flexy/controlcenter/CCView;->longDone:Z

    .line 6853
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->powerPress:Ldev/flexy/controlcenter/Glass$Press;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/Glass$Press;->up()V

    .line 6854
    invoke-virtual {p0, v4}, Ldev/flexy/controlcenter/CCView;->haptic(I)V

    .line 6856
    :try_start_5c
    invoke-static {p0}, Ldev/flexy/controlcenter/FeatureLaunchers;->onPowerLongPress(Ldev/flexy/controlcenter/CCView;)V
    :try_end_5f
    .catch Ljava/lang/Throwable; {:try_start_5c .. :try_end_5f} :catch_60

    goto :goto_15

    .line 6857
    :catch_60
    move-exception v0

    .line 6858
    const-string v1, "power hold"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Features;->failed(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_15

    .line 6862
    :pswitch_67
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->landscape:Z

    if-nez v0, :cond_15

    .line 6863
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->downX:F

    iget v1, p0, Ldev/flexy/controlcenter/CCView;->downY:F

    invoke-static {p0, v0, v1}, Ldev/flexy/controlcenter/FeatureEdit;->onLongPressEmpty(Ldev/flexy/controlcenter/CCView;FF)Z

    move-result v0

    if-eqz v0, :cond_15

    .line 6864
    iput-boolean v3, p0, Ldev/flexy/controlcenter/CCView;->longDone:Z

    .line 6865
    invoke-virtual {p0, v4}, Ldev/flexy/controlcenter/CCView;->haptic(I)V

    goto :goto_15

    .line 6824
    nop

    :pswitch_data_7c
    .packed-switch 0x3
        :pswitch_19
        :pswitch_67
        :pswitch_4e
    .end packed-switch
.end method

.method private onLongPressSafely()V
    .registers 3

    .prologue
    .line 6816
    :try_start_0
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->onLongPress()V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3} :catch_4

    .line 6820
    :goto_3
    return-void

    .line 6817
    :catch_4
    move-exception v0

    .line 6818
    const-string v1, "long press"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_3
.end method

.method private static openAlpha(FF)F
    .registers 6

    .prologue
    .line 3643
    const/high16 v0, 0x3f800000    # 1.0f

    const v1, 0x3c9374bc    # 0.018f

    add-float/2addr v1, p0

    neg-float v1, v1

    const v2, 0x3dcccccd    # 0.1f

    div-float/2addr v1, v2

    float-to-double v2, v1

    invoke-static {v2, v3}, Ljava/lang/Math;->exp(D)D

    move-result-wide v2

    double-to-float v1, v2

    sub-float/2addr v0, v1

    const v1, 0x3f828f5c    # 1.02f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v0

    .line 3647
    const v1, 0x4e6e6b28    # 1.0E9f

    mul-float/2addr v1, p0

    const v2, 0x4dd693a4    # 4.5E8f

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_33

    const v1, 0x3f4ccccd    # 0.8f

    div-float v1, p1, v1

    invoke-static {v1}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 3648
    :goto_32
    return v0

    :cond_33
    invoke-static {p1}, Ldev/flexy/controlcenter/CCView;->fadeQ(F)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    goto :goto_32
.end method

.method private openSeconds(J)F
    .registers 10

    .prologue
    const/4 v0, 0x0

    .line 3629
    iget-wide v2, p0, Ldev/flexy/controlcenter/CCView;->openShowNs:J

    const-wide/16 v4, 0x0

    cmp-long v1, v2, v4

    if-nez v1, :cond_a

    :goto_9
    return v0

    :cond_a
    iget-wide v2, p0, Ldev/flexy/controlcenter/CCView;->openShowNs:J

    sub-long v2, p1, v2

    long-to-float v1, v2

    const v2, 0x4e6e6b28    # 1.0E9f

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    goto :goto_9
.end method

.method private pageColumnItems()I
    .registers 3

    .prologue
    .line 5053
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->pages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->editing:Z

    if-eqz v0, :cond_10

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->pageColumnExtra()I

    move-result v0

    :goto_e
    add-int/2addr v0, v1

    return v0

    :cond_10
    const/4 v0, 0x0

    goto :goto_e
.end method

.method private pageColumnShown()Z
    .registers 3

    .prologue
    const/4 v0, 0x1

    .line 5048
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->pages:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-gt v1, v0, :cond_13

    iget-boolean v1, p0, Ldev/flexy/controlcenter/CCView;->editing:Z

    if-eqz v1, :cond_14

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->pageColumnExtra()I

    move-result v1

    if-lez v1, :cond_14

    :cond_13
    :goto_13
    return v0

    :cond_14
    const/4 v0, 0x0

    goto :goto_13
.end method

.method private pageColumnTop()F
    .registers 5

    .prologue
    const/4 v0, 0x0

    .line 5080
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->pages:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    .line 5081
    add-int/lit8 v1, v2, -0x1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float v1, v1

    const v3, 0x42181eb8    # 38.03f

    mul-float/2addr v1, v3

    .line 5082
    :goto_12
    if-ge v0, v2, :cond_1c

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/CCView;->pageItemH(I)F

    move-result v3

    add-float/2addr v1, v3

    add-int/lit8 v0, v0, 0x1

    goto :goto_12

    .line 5083
    :cond_1c
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->pageColumnExtra()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->colExtraT()F

    move-result v2

    mul-float/2addr v0, v2

    const v2, 0x4246b852    # 49.68f

    mul-float/2addr v0, v2

    add-float/2addr v0, v1

    .line 5084
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->columnMid()F

    move-result v1

    iget v2, p0, Ldev/flexy/controlcenter/CCView;->pt:F

    mul-float/2addr v0, v2

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v0, v2

    sub-float v0, v1, v0

    return v0
.end method

.method private pageDrag(F)V
    .registers 8

    .prologue
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->pageFresh:Z

    if-eqz v0, :cond_page_go

    iget v0, p0, Ldev/flexy/controlcenter/CCView;->pageStart:F

    add-float/2addr v0, p1

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->pageStart:F

    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->pageFresh:Z

    :cond_page_go
    const/high16 v5, 0x3f000000    # 0.5f

    const/4 v1, 0x0

    .line 6568
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->pageHeight()F

    move-result v3

    .line 6569
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->pages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    int-to-float v0, v0

    mul-float v4, v0, v3

    .line 6570
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->pageStart:F

    sub-float v2, v0, p1

    .line 6572
    cmpg-float v0, v2, v1

    if-gez v0, :cond_30

    neg-float v0, v2

    :goto_1b
    iput v0, p0, Ldev/flexy/controlcenter/CCView;->overPull:F

    .line 6573
    cmpg-float v0, v2, v1

    if-gez v0, :cond_32

    mul-float v0, v3, v5

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/Glass;->rubberBand(FF)F

    move-result v0

    .line 6575
    :goto_27
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v1, v0}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 6576
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    .line 6577
    return-void

    :cond_30
    move v0, v1

    .line 6572
    goto :goto_1b

    .line 6574
    :cond_32
    cmpl-float v0, v2, v4

    if-lez v0, :cond_40

    sub-float v0, v2, v4

    mul-float v1, v3, v5

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Glass;->rubberBand(FF)F

    move-result v0

    add-float/2addr v0, v4

    goto :goto_27

    :cond_40
    move v0, v2

    goto :goto_27
.end method

.method private static pageGlyphH(Ljava/lang/String;)F
    .registers 2

    .prologue
    .line 5062
    if-eqz p0, :cond_a

    const-string v0, "circle.fill"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    :cond_a
    const v0, 0x413bae14    # 11.73f

    .line 5066
    :goto_d
    return v0

    .line 5063
    :cond_e
    const-string v0, "music.notes"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1e

    const-string v0, "music"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_22

    :cond_1e
    const v0, 0x41826666    # 16.3f

    goto :goto_d

    .line 5064
    :cond_22
    const-string v0, "antenna"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2e

    const v0, 0x4164cccd    # 14.3f

    goto :goto_d

    .line 5066
    :cond_2e
    const v0, 0x4169999a    # 14.6f

    goto :goto_d
.end method

.method private pageItemH(I)F
    .registers 3

    .prologue
    .line 5071
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->pages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_11

    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/CCView;->pageGlyph(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/CCView;->pageGlyphH(Ljava/lang/String;)F

    move-result v0

    :goto_10
    return v0

    :cond_11
    const v0, 0x413a6666    # 11.65f

    goto :goto_10
.end method

.method private placeShape(Ldev/flexy/controlcenter/Module;F)Z
    .registers 14

    .prologue
    .line 4798
    iget-boolean v0, p1, Ldev/flexy/controlcenter/Module;->hidden:Z

    if-nez v0, :cond_8

    iget-boolean v0, p1, Ldev/flexy/controlcenter/Module;->offGrid:Z

    if-eqz v0, :cond_a

    :cond_8
    const/4 v0, 0x0

    .line 4818
    :goto_9
    return v0

    .line 4799
    :cond_a
    # 3.60: the 1x1 modules' press (TileAnim)
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/TileAnim;->press(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;)V

    iget-object v0, p1, Ldev/flexy/controlcenter/Module;->press:Ldev/flexy/controlcenter/Glass$Press;

    iget-object v1, p1, Ldev/flexy/controlcenter/Module;->bounds:Landroid/graphics/RectF;

    iget-object v2, p1, Ldev/flexy/controlcenter/Module;->shape:Landroid/graphics/RectF;

    iget v3, p0, Ldev/flexy/controlcenter/CCView;->pt:F

    iget-object v4, p0, Ldev/flexy/controlcenter/CCView;->xf:[F

    invoke-virtual {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Glass$Press;->apply(Landroid/graphics/RectF;Landroid/graphics/RectF;F[F)V

    .line 4800
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->xf:[F

    const/4 v1, 0x0

    aget v0, v0, v1

    iget v1, p1, Ldev/flexy/controlcenter/Module;->editScale:F

    mul-float/2addr v0, v1

    iget v1, p1, Ldev/flexy/controlcenter/Module;->stretchX:F

    mul-float v2, v0, v1

    .line 4801
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->xf:[F

    const/4 v1, 0x1

    aget v0, v0, v1

    iget v1, p1, Ldev/flexy/controlcenter/Module;->editScale:F

    mul-float/2addr v0, v1

    iget v1, p1, Ldev/flexy/controlcenter/Module;->stretchY:F

    mul-float v3, v0, v1

    .line 4802
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->xf:[F

    const/4 v1, 0x2

    aget v0, v0, v1

    iget v1, p1, Ldev/flexy/controlcenter/Module;->editDx:F

    add-float v4, v0, v1

    .line 4803
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->xf:[F

    const/4 v1, 0x3

    aget v0, v0, v1

    iget v1, p1, Ldev/flexy/controlcenter/Module;->editDy:F

    add-float/2addr v0, v1

    add-float v1, v0, p2

    .line 4804
    iget v0, p1, Ldev/flexy/controlcenter/Module;->stretchY:F

    const/high16 v5, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v5

    if-eqz v0, :cond_a5

    .line 4806
    iget-object v0, p1, Ldev/flexy/controlcenter/Module;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    iget v5, p1, Ldev/flexy/controlcenter/Module;->stretchY:F

    const/high16 v6, 0x3f800000    # 1.0f

    sub-float/2addr v5, v6

    mul-float/2addr v0, v5

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v0, v5

    .line 4807
    iget-boolean v5, p1, Ldev/flexy/controlcenter/Module;->stretchAnchorBottom:Z

    if-eqz v5, :cond_5e

    neg-float v0, v0

    :cond_5e
    add-float/2addr v0, v1

    .line 4809
    :goto_5f
    iget-object v1, p1, Ldev/flexy/controlcenter/Module;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    .line 4810
    iget-object v5, p1, Ldev/flexy/controlcenter/Module;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->centerY()F

    move-result v5

    .line 4811
    iget-object v6, p1, Ldev/flexy/controlcenter/Module;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->width()F

    move-result v6

    mul-float/2addr v6, v2

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v6, v7

    .line 4812
    iget-object v7, p1, Ldev/flexy/controlcenter/Module;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v7}, Landroid/graphics/RectF;->height()F

    move-result v7

    mul-float/2addr v7, v3

    const/high16 v8, 0x40000000    # 2.0f

    div-float/2addr v7, v8

    .line 4813
    iget-object v8, p1, Ldev/flexy/controlcenter/Module;->shape:Landroid/graphics/RectF;

    add-float v9, v1, v4

    sub-float/2addr v9, v6

    add-float v10, v5, v0

    sub-float/2addr v10, v7

    add-float/2addr v1, v4

    add-float/2addr v1, v6

    add-float/2addr v5, v0

    add-float/2addr v5, v7

    invoke-virtual {v8, v9, v10, v1, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 4814
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->xf:[F

    const/4 v5, 0x0

    aput v2, v1, v5

    .line 4815
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->xf:[F

    const/4 v2, 0x1

    aput v3, v1, v2

    .line 4816
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->xf:[F

    const/4 v2, 0x2

    aput v4, v1, v2

    .line 4817
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->xf:[F

    const/4 v2, 0x3

    aput v0, v1, v2

    .line 4818
    const/4 v0, 0x1

    goto/16 :goto_9

    :cond_a5
    move v0, v1

    goto :goto_5f
.end method

.method private presentedPull(J)F
    .registers 12

    .prologue
    const-wide/16 v6, 0x0

    .line 1837
    iget v1, p0, Ldev/flexy/controlcenter/CCView;->expansion:F

    .line 1838
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->pullNew:Z

    if-eqz v0, :cond_41

    .line 1839
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->pullNew:Z

    .line 1840
    iget-wide v2, p0, Ldev/flexy/controlcenter/CCView;->segAt:J

    cmp-long v0, v2, v6

    if-nez v0, :cond_49

    const/4 v0, 0x0

    iget v2, p0, Ldev/flexy/controlcenter/CCView;->prog:F

    invoke-static {v2, v1}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 1841
    :goto_1c
    iget-wide v2, p0, Ldev/flexy/controlcenter/CCView;->segLastAt:J

    cmp-long v2, v2, v6

    if-eqz v2, :cond_39

    .line 1842
    iget-wide v2, p0, Ldev/flexy/controlcenter/CCView;->segLastAt:J

    sub-long v2, p1, v2

    .line 1844
    cmp-long v4, v2, v6

    if-lez v4, :cond_39

    const-wide/32 v4, 0x2faf080

    cmp-long v4, v2, v4

    if-gtz v4, :cond_39

    .line 1845
    iget-wide v4, p0, Ldev/flexy/controlcenter/CCView;->segIntervalNs:J

    add-long/2addr v2, v4

    const-wide/16 v4, 0x2

    div-long/2addr v2, v4

    iput-wide v2, p0, Ldev/flexy/controlcenter/CCView;->segIntervalNs:J

    .line 1848
    :cond_39
    iput-wide p1, p0, Ldev/flexy/controlcenter/CCView;->segLastAt:J

    .line 1849
    iput v0, p0, Ldev/flexy/controlcenter/CCView;->segFrom:F

    .line 1850
    iput v1, p0, Ldev/flexy/controlcenter/CCView;->segTo:F

    .line 1851
    iput-wide p1, p0, Ldev/flexy/controlcenter/CCView;->segAt:J

    .line 1853
    :cond_41
    iget-wide v2, p0, Ldev/flexy/controlcenter/CCView;->segAt:J

    cmp-long v0, v2, v6

    if-nez v0, :cond_4e

    move v0, v1

    .line 1854
    :goto_48
    return v0

    .line 1840
    :cond_49
    invoke-direct {p0, p1, p2}, Ldev/flexy/controlcenter/CCView;->rampAt(J)F

    move-result v0

    goto :goto_1c

    .line 1854
    :cond_4e
    invoke-direct {p0, p1, p2}, Ldev/flexy/controlcenter/CCView;->rampAt(J)F

    move-result v0

    goto :goto_48
.end method

.method private prewarmGlass()V
    .registers 5

    .prologue
    .line 1240
    .line 1242
    :try_start_0
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    if-nez v0, :cond_5

    .line 1257
    :cond_4
    :goto_4
    return-void

    .line 1245
    :cond_5
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->followMode()Z

    move-result v0

    if-nez v0, :cond_4

    .line 1247
    sget-boolean v0, Ldev/flexy/controlcenter/CCView;->motionNow:Z

    if-eqz v0, :cond_20

    .line 1248
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->prewarm:Ljava/lang/Runnable;

    const-wide/16 v2, 0x64

    invoke-virtual {p0, v0, v2, v3}, Ldev/flexy/controlcenter/CCView;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_16
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_16} :catch_17
    .catchall {:try_start_0 .. :try_end_16} :catchall_1e

    goto :goto_4

    .line 1252
    :catch_17
    move-exception v0

    .line 1253
    :try_start_18
    const-string v1, "glass prewarm"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_1d
    .catchall {:try_start_18 .. :try_end_1d} :catchall_1e

    goto :goto_4

    .line 1255
    :catchall_1e
    move-exception v0

    .line 1256
    throw v0

    .line 1251
    :cond_20
    :try_start_20
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    iget v1, p0, Ldev/flexy/controlcenter/CCView;->glassTarget:I

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/Glass;->prewarm(I)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->prewarm:Ljava/lang/Runnable;

    const-wide/16 v2, 0x10

    invoke-virtual {p0, v0, v2, v3}, Ldev/flexy/controlcenter/CCView;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_31
    .catch Ljava/lang/Throwable; {:try_start_20 .. :try_end_31} :catch_17
    .catchall {:try_start_20 .. :try_end_31} :catchall_1e

    goto :goto_4
.end method

.method private rampAt(J)F
    .registers 10

    .prologue
    .line 1859
    iget-wide v0, p0, Ldev/flexy/controlcenter/CCView;->segAt:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_10

    iget v0, p0, Ldev/flexy/controlcenter/CCView;->segTo:F

    iget v1, p0, Ldev/flexy/controlcenter/CCView;->segFrom:F

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_13

    :cond_10
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->segTo:F

    .line 1864
    :goto_12
    return v0

    .line 1860
    :cond_13
    iget-wide v0, p0, Ldev/flexy/controlcenter/CCView;->vsyncNs:J

    const-wide/16 v2, 0x4

    iget-wide v4, p0, Ldev/flexy/controlcenter/CCView;->vsyncNs:J

    mul-long/2addr v2, v4

    iget-wide v4, p0, Ldev/flexy/controlcenter/CCView;->segIntervalNs:J

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    .line 1861
    iget-wide v2, p0, Ldev/flexy/controlcenter/CCView;->segAt:J

    sub-long v2, p1, v2

    iget-wide v4, p0, Ldev/flexy/controlcenter/CCView;->vsyncNs:J

    add-long/2addr v2, v4

    long-to-float v2, v2

    long-to-float v0, v0

    div-float v0, v2, v0

    .line 1862
    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v1, v0, v1

    if-ltz v1, :cond_38

    iget v0, p0, Ldev/flexy/controlcenter/CCView;->segTo:F

    goto :goto_12

    .line 1863
    :cond_38
    const/4 v1, 0x0

    cmpg-float v1, v0, v1

    if-gtz v1, :cond_40

    iget v0, p0, Ldev/flexy/controlcenter/CCView;->segFrom:F

    goto :goto_12

    .line 1864
    :cond_40
    iget v1, p0, Ldev/flexy/controlcenter/CCView;->segFrom:F

    iget v2, p0, Ldev/flexy/controlcenter/CCView;->segTo:F

    iget v3, p0, Ldev/flexy/controlcenter/CCView;->segFrom:F

    sub-float/2addr v2, v3

    mul-float/2addr v0, v2

    add-float/2addr v0, v1

    goto :goto_12
.end method

.method private rampRunning(J)Z
    .registers 8

    .prologue
    .line 1869
    iget-wide v0, p0, Ldev/flexy/controlcenter/CCView;->segAt:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1c

    iget v0, p0, Ldev/flexy/controlcenter/CCView;->segTo:F

    iget v1, p0, Ldev/flexy/controlcenter/CCView;->segFrom:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1c

    invoke-direct {p0, p1, p2}, Ldev/flexy/controlcenter/CCView;->rampAt(J)F

    move-result v0

    iget v1, p0, Ldev/flexy/controlcenter/CCView;->segTo:F

    cmpg-float v0, v0, v1

    if-gez v0, :cond_1c

    const/4 v0, 0x1

    :goto_1b
    return v0

    :cond_1c
    const/4 v0, 0x0

    goto :goto_1b
.end method

.method private readPeakHz()V
    .registers 7

    .prologue
    .line 1916
    :try_start_0
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getDisplay()Landroid/view/Display;

    move-result-object v1

    .line 1917
    if-nez v1, :cond_7

    .line 1926
    :cond_6
    :goto_6
    return-void

    .line 1918
    :cond_7
    const/4 v0, 0x0

    .line 1919
    invoke-virtual {v1}, Landroid/view/Display;->getSupportedModes()[Landroid/view/Display$Mode;

    move-result-object v2

    array-length v3, v2

    const/4 v1, 0x0

    :goto_e
    if-ge v1, v3, :cond_21

    aget-object v4, v2, v1

    .line 1920
    invoke-virtual {v4}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v5

    cmpl-float v5, v5, v0

    if-lez v5, :cond_1e

    invoke-virtual {v4}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v0

    .line 1919
    :cond_1e
    add-int/lit8 v1, v1, 0x1

    goto :goto_e

    .line 1922
    :cond_21
    const/high16 v1, 0x42700000    # 60.0f

    cmpl-float v1, v0, v1

    if-ltz v1, :cond_6

    const/high16 v1, 0x43700000    # 240.0f

    cmpg-float v1, v0, v1

    if-gtz v1, :cond_6

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->peakHz:F
    :try_end_2f
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_2f} :catch_30

    goto :goto_6

    .line 1923
    :catch_30
    move-exception v0

    goto :goto_6
.end method

.method private readVsync()V
    .registers 5

    .prologue
    .line 1878
    :try_start_0
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Choreographer;->getFrameIntervalNanos()J

    move-result-wide v0

    .line 1879
    const-wide/32 v2, 0x3d0900

    cmp-long v2, v0, v2

    if-ltz v2, :cond_18

    const-wide/32 v2, 0x206cc80

    cmp-long v2, v0, v2

    if-gtz v2, :cond_18

    iput-wide v0, p0, Ldev/flexy/controlcenter/CCView;->vsyncNs:J
    :try_end_18
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_18} :catch_19

    .line 1883
    :cond_18
    :goto_18
    return-void

    .line 1880
    :catch_19
    move-exception v0

    goto :goto_18
.end method

.method private record(Landroid/graphics/RenderNode;IIFJFF)V
    .registers 24

    .prologue
    .line 4158
    .line 4159
    const/4 v2, 0x1

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getWidth()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 4160
    const/4 v3, 0x1

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getHeight()I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 4161
    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object/from16 v0, p1

    invoke-virtual {v0, v4, v5, v2, v3}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    .line 4162
    iget v13, p0, Ldev/flexy/controlcenter/CCView;->soonCount:I

    .line 4164
    iget v4, p0, Ldev/flexy/controlcenter/CCView;->contentRecs:I

    add-int/lit8 v4, v4, 0x1

    iput v4, p0, Ldev/flexy/controlcenter/CCView;->contentRecs:I

    .line 4165
    move-object/from16 v0, p1

    invoke-static {v0, v2, v3}, Ldev/flexy/controlcenter/NodeCanvas;->begin(Landroid/graphics/RenderNode;II)Landroid/graphics/Canvas;

    move-result-object v4

    .line 4167
    const/high16 v5, 0x3f800000    # 1.0f

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v8, 0x0

    move-object v3, p0

    move/from16 v7, p8

    move/from16 v9, p4

    move-wide/from16 v10, p5

    move/from16 v12, p7

    :try_start_35
    invoke-direct/range {v3 .. v12}, Ldev/flexy/controlcenter/CCView;->drawContent(Landroid/graphics/Canvas;FFFFFJF)Z
    :try_end_38
    .catchall {:try_start_35 .. :try_end_38} :catchall_96

    move-result v2

    .line 4169
    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-direct {p0, v3, v4, v5, v6}, Ldev/flexy/controlcenter/CCView;->setGlassTransform(FFFF)V

    .line 4170
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/RenderNode;->endRecording()V

    .line 4172
    iget-object v3, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    if-eqz v3, :cond_51

    iget-object v3, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    invoke-virtual {v3}, Ldev/flexy/controlcenter/Glass;->mark()J

    move-result-wide v4

    iput-wide v4, p0, Ldev/flexy/controlcenter/CCView;->restSlotEnd:J

    .line 4174
    :cond_51
    if-eqz p2, :cond_a4

    if-nez v2, :cond_59

    iget v2, p0, Ldev/flexy/controlcenter/CCView;->soonCount:I

    if-eq v2, v13, :cond_a4

    :cond_59
    const/4 v2, 0x1

    :goto_5a
    iput-boolean v2, p0, Ldev/flexy/controlcenter/CCView;->recAnim:Z

    .line 4175
    iget v2, p0, Ldev/flexy/controlcenter/CCView;->soonCount:I

    iput v2, p0, Ldev/flexy/controlcenter/CCView;->recSoon:I

    .line 4176
    iget v2, p0, Ldev/flexy/controlcenter/CCView;->serial:I

    iput v2, p0, Ldev/flexy/controlcenter/CCView;->recSerial:I

    .line 4177
    const/4 v2, 0x0

    iput-boolean v2, p0, Ldev/flexy/controlcenter/CCView;->serialUrgent:Z

    .line 4178
    iget-object v2, p0, Ldev/flexy/controlcenter/CCView;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    iget v2, v2, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    iput v2, p0, Ldev/flexy/controlcenter/CCView;->recScroll:F

    .line 4179
    iget-object v2, p0, Ldev/flexy/controlcenter/CCView;->editT:Ldev/flexy/controlcenter/Glass$Spring;

    iget v2, v2, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    iput v2, p0, Ldev/flexy/controlcenter/CCView;->recEdit:F

    .line 4180
    move/from16 v0, p7

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->recExpanded:F

    .line 4181
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getWidth()I

    move-result v2

    iput v2, p0, Ldev/flexy/controlcenter/CCView;->recW:I

    .line 4182
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getHeight()I

    move-result v2

    iput v2, p0, Ldev/flexy/controlcenter/CCView;->recH:I

    .line 4183
    iget v2, p0, Ldev/flexy/controlcenter/CCView;->orientationSerial:I

    iput v2, p0, Ldev/flexy/controlcenter/CCView;->recTurn:I

    .line 4184
    move-wide/from16 v0, p5

    iput-wide v0, p0, Ldev/flexy/controlcenter/CCView;->recAtNs:J

    .line 4185
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Ldev/flexy/controlcenter/CCView;->recAtMs:J

    .line 4186
    move/from16 v0, p2

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->recMode:I

    .line 4187
    return-void

    .line 4169
    :catchall_96
    move-exception v2

    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-direct {p0, v3, v4, v5, v6}, Ldev/flexy/controlcenter/CCView;->setGlassTransform(FFFF)V

    .line 4170
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/RenderNode;->endRecording()V

    .line 4171
    throw v2

    .line 4174
    :cond_a4
    const/4 v2, 0x0

    goto :goto_5a
.end method

.method private recordAfter(J)V
    .registers 8

    .prologue
    .line 4144
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->recordLaterQueued:Z

    if-eqz v0, :cond_5

    .line 4147
    :goto_4
    return-void

    .line 4145
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->recordLaterQueued:Z

    .line 4146
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->recordLater:Ljava/lang/Runnable;

    const-wide/16 v2, 0x1

    invoke-static {v2, v3, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    invoke-virtual {p0, v0, v2, v3}, Ldev/flexy/controlcenter/CCView;->postOnAnimationDelayed(Ljava/lang/Runnable;J)V

    goto :goto_4
.end method

.method private recordHidden()V
    .registers 19

    .prologue
    .line 1500
    const/4 v2, 0x0

    move-object/from16 v0, p0

    iput-boolean v2, v0, Ldev/flexy/controlcenter/CCView;->hiddenQueued:Z

    .line 1503
    :try_start_5
    move-object/from16 v0, p0

    iget-boolean v2, v0, Ldev/flexy/controlcenter/CCView;->nodeFailed:Z

    if-nez v2, :cond_33

    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->isAttachedToWindow()Z

    move-result v2

    if-eqz v2, :cond_33

    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->getWidth()I

    move-result v2

    if-lez v2, :cond_33

    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->hiddenNow()Z

    move-result v2

    if-eqz v2, :cond_33

    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/CCView;->pages:Ljava/util/List;

    .line 1504
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_33

    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->isHardwareAccelerated()Z

    move-result v2

    if-eqz v2, :cond_33

    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->turnPending()Z

    move-result v2

    if-eqz v2, :cond_34

    .line 1541
    :cond_33
    :goto_33
    return-void

    .line 1507
    :cond_34
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->followMode()Z

    .line 1508
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    if-eqz v2, :cond_5b

    .line 1509
    move-object/from16 v0, p0

    iget v2, v0, Ldev/flexy/controlcenter/CCView;->bdMode:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_52

    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/CCView;->backdrop:Ldev/flexy/controlcenter/BackdropPainter;

    invoke-virtual {v2}, Ldev/flexy/controlcenter/BackdropPainter;->usable()Ldev/flexy/controlcenter/Backdrop$Snapshot;

    move-result-object v2

    const/4 v3, 0x2

    move-object/from16 v0, p0

    invoke-direct {v0, v2, v3}, Ldev/flexy/controlcenter/CCView;->glassInput(Ldev/flexy/controlcenter/Backdrop$Snapshot;I)Z

    .line 1510
    :cond_52
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    move-object/from16 v0, p0

    invoke-virtual {v2, v0}, Ldev/flexy/controlcenter/Glass;->beginFrame(Landroid/view/View;)V

    .line 1512
    :cond_5b
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->node()Landroid/graphics/RenderNode;

    move-result-object v10

    .line 1513
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->expandedProgress()F

    move-result v8

    .line 1515
    sget-boolean v2, Ldev/flexy/controlcenter/CCView;->iosMotion:Z

    if-nez v2, :cond_70

    move-object/from16 v0, p0

    iget-boolean v2, v0, Ldev/flexy/controlcenter/CCView;->rowsValid:Z

    if-eqz v2, :cond_70

    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->discardRows()V

    .line 1518
    :cond_70
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->rowsWanted()Z
    :try_end_73
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_73} :catch_c7
    .catchall {:try_start_5 .. :try_end_73} :catchall_d1

    move-result v2

    if-eqz v2, :cond_a8

    .line 1520
    const/4 v2, 0x0

    :try_start_77
    move-object/from16 v0, p0

    invoke-direct {v0, v8, v2}, Ldev/flexy/controlcenter/CCView;->rowsWhy(FI)I

    move-result v4

    .line 1521
    if-ltz v4, :cond_33

    .line 1522
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->settleShown()V

    .line 1523
    const/4 v3, 0x0

    const v5, 0x3c088889

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v6

    const/4 v9, 0x0

    move-object/from16 v2, p0

    invoke-direct/range {v2 .. v9}, Ldev/flexy/controlcenter/CCView;->recordRows(IIFJFF)V
    :try_end_90
    .catch Ljava/lang/Throwable; {:try_start_77 .. :try_end_90} :catch_91
    .catchall {:try_start_77 .. :try_end_90} :catchall_d1

    goto :goto_33

    .line 1526
    :catch_91
    move-exception v2

    .line 1527
    :try_start_92
    const-string v3, "content rows: hidden record"

    move-object/from16 v0, p0

    invoke-direct {v0, v3, v2}, Ldev/flexy/controlcenter/CCView;->failRows(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1529
    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    if-eqz v2, :cond_a8

    move-object/from16 v0, p0

    iget-object v2, v0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    move-object/from16 v0, p0

    invoke-virtual {v2, v0}, Ldev/flexy/controlcenter/Glass;->beginFrame(Landroid/view/View;)V

    .line 1532
    :cond_a8
    const/4 v2, 0x0

    move-object/from16 v0, p0

    invoke-direct {v0, v10, v8, v2}, Ldev/flexy/controlcenter/CCView;->recordWhy(Landroid/graphics/RenderNode;FZ)I

    move-result v12

    .line 1533
    if-ltz v12, :cond_33

    .line 1534
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->settleShown()V

    .line 1535
    const/4 v11, 0x0

    const v13, 0x3c088889

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v14

    const/16 v17, 0x0

    move-object/from16 v9, p0

    move/from16 v16, v8

    invoke-direct/range {v9 .. v17}, Ldev/flexy/controlcenter/CCView;->record(Landroid/graphics/RenderNode;IIFJFF)V
    :try_end_c5
    .catch Ljava/lang/Throwable; {:try_start_92 .. :try_end_c5} :catch_c7
    .catchall {:try_start_92 .. :try_end_c5} :catchall_d1

    goto/16 :goto_33

    .line 1536
    :catch_c7
    move-exception v2

    .line 1537
    :try_start_c8
    const-string v3, "content: hidden record"

    move-object/from16 v0, p0

    invoke-direct {v0, v3, v2}, Ldev/flexy/controlcenter/CCView;->failNode(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_cf
    .catchall {:try_start_c8 .. :try_end_cf} :catchall_d1

    goto/16 :goto_33

    .line 1539
    :catchall_d1
    move-exception v2

    .line 1540
    throw v2
.end method

.method private recordRows(IIFJFF)V
    .registers 26

    .prologue
    .line 3969
    .line 3970
    const/4 v4, 0x1

    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->getWidth()I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v7

    .line 3971
    const/4 v4, 0x1

    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->getHeight()I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v8

    .line 3972
    const/4 v4, 0x0

    move-object/from16 v0, p0

    iput-boolean v4, v0, Ldev/flexy/controlcenter/CCView;->rowsValid:Z

    .line 3973
    move-object/from16 v0, p0

    iget v0, v0, Ldev/flexy/controlcenter/CCView;->soonCount:I

    move/from16 v16, v0

    .line 3975
    const/4 v5, 0x0

    .line 3977
    const/4 v4, 0x0

    move v6, v4

    move v15, v5

    :goto_21
    const/16 v4, 0xb

    if-ge v6, v4, :cond_74

    .line 3978
    :try_start_25
    move-object/from16 v0, p0

    iget-object v4, v0, Ldev/flexy/controlcenter/CCView;->rowNodes:[Landroid/graphics/RenderNode;

    aget-object v4, v4, v6

    .line 3979
    if-nez v4, :cond_18a

    .line 3980
    new-instance v4, Landroid/graphics/RenderNode;

    const/16 v5, 0x8

    if-ne v6, v5, :cond_68

    const-string v5, "ControlCenterChrome"

    .line 3981
    :goto_35
    invoke-direct {v4, v5}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    .line 3983
    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/graphics/RenderNode;->setHasOverlappingRendering(Z)Z

    .line 3984
    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/graphics/RenderNode;->setClipToBounds(Z)Z

    .line 3985
    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/CCView;->rowNodes:[Landroid/graphics/RenderNode;

    aput-object v4, v5, v6

    move-object v5, v4

    .line 3987
    :goto_47
    const/4 v4, 0x0

    const/4 v9, 0x0

    invoke-virtual {v5, v4, v9, v7, v8}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    .line 3989
    move-object/from16 v0, p0

    iget-object v9, v0, Ldev/flexy/controlcenter/CCView;->rowUsed:[Z

    const/16 v4, 0x8

    if-lt v6, v4, :cond_72

    const/4 v4, 0x1

    :goto_55
    aput-boolean v4, v9, v6

    .line 3990
    move-object/from16 v0, p0

    iget-object v4, v0, Ldev/flexy/controlcenter/CCView;->rowCanvases:[Landroid/graphics/Canvas;

    invoke-static {v5, v7, v8}, Ldev/flexy/controlcenter/NodeCanvas;->begin(Landroid/graphics/RenderNode;II)Landroid/graphics/Canvas;

    move-result-object v5

    aput-object v5, v4, v6

    .line 3991
    add-int/lit8 v5, v6, 0x1

    .line 3977
    add-int/lit8 v4, v6, 0x1

    move v6, v4

    move v15, v5

    goto :goto_21

    .line 3981
    :cond_68
    const/16 v5, 0x8

    if-le v6, v5, :cond_6f

    const-string v5, "ControlCenterStatus"

    goto :goto_35

    :cond_6f
    const-string v5, "ControlCenterRow"

    goto :goto_35

    .line 3989
    :cond_72
    const/4 v4, 0x0

    goto :goto_55

    .line 3993
    :cond_74
    move-object/from16 v0, p0

    iget-object v4, v0, Ldev/flexy/controlcenter/CCView;->rowCanvases:[Landroid/graphics/Canvas;

    move-object/from16 v0, p0

    iput-object v4, v0, Ldev/flexy/controlcenter/CCView;->rowCanvas:[Landroid/graphics/Canvas;

    .line 3994
    move-object/from16 v0, p0

    iget-object v4, v0, Ldev/flexy/controlcenter/CCView;->rowCanvases:[Landroid/graphics/Canvas;

    const/16 v5, 0x8

    aget-object v6, v4, v5

    const/high16 v7, 0x3f800000    # 1.0f

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v10, 0x0

    move-object/from16 v5, p0

    move/from16 v9, p7

    move/from16 v11, p3

    move-wide/from16 v12, p4

    move/from16 v14, p6

    invoke-direct/range {v5 .. v14}, Ldev/flexy/controlcenter/CCView;->drawContent(Landroid/graphics/Canvas;FFFFFJF)Z
    :try_end_96
    .catchall {:try_start_25 .. :try_end_96} :catchall_c8

    move-result v7

    .line 3997
    const/4 v4, 0x0

    move-object/from16 v0, p0

    iput-object v4, v0, Ldev/flexy/controlcenter/CCView;->rowCanvas:[Landroid/graphics/Canvas;

    .line 3998
    const/high16 v4, 0x3f800000    # 1.0f

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    const/4 v8, 0x0

    move-object/from16 v0, p0

    invoke-direct {v0, v4, v5, v6, v8}, Ldev/flexy/controlcenter/CCView;->setGlassTransform(FFFF)V

    .line 3999
    const/4 v4, 0x0

    .line 4000
    const/4 v5, 0x0

    move v6, v5

    :goto_aa
    if-ge v6, v15, :cond_c5

    .line 4001
    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/CCView;->rowCanvases:[Landroid/graphics/Canvas;

    const/4 v8, 0x0

    aput-object v8, v5, v6

    .line 4003
    :try_start_b3
    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/CCView;->rowNodes:[Landroid/graphics/RenderNode;

    aget-object v5, v5, v6

    invoke-virtual {v5}, Landroid/graphics/RenderNode;->endRecording()V
    :try_end_bc
    .catch Ljava/lang/RuntimeException; {:try_start_b3 .. :try_end_bc} :catch_c0

    .line 4000
    :cond_bc
    :goto_bc
    add-int/lit8 v5, v6, 0x1

    move v6, v5

    goto :goto_aa

    .line 4004
    :catch_c0
    move-exception v5

    .line 4005
    if-nez v4, :cond_bc

    move-object v4, v5

    goto :goto_bc

    .line 4008
    :cond_c5
    if-eqz v4, :cond_fc

    throw v4

    .line 3997
    :catchall_c8
    move-exception v4

    move-object v6, v4

    const/4 v4, 0x0

    move-object/from16 v0, p0

    iput-object v4, v0, Ldev/flexy/controlcenter/CCView;->rowCanvas:[Landroid/graphics/Canvas;

    .line 3998
    const/high16 v4, 0x3f800000    # 1.0f

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object/from16 v0, p0

    invoke-direct {v0, v4, v5, v7, v8}, Ldev/flexy/controlcenter/CCView;->setGlassTransform(FFFF)V

    .line 3999
    const/4 v4, 0x0

    .line 4000
    const/4 v5, 0x0

    move v7, v5

    :goto_dd
    if-ge v7, v15, :cond_f8

    .line 4001
    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/CCView;->rowCanvases:[Landroid/graphics/Canvas;

    const/4 v8, 0x0

    aput-object v8, v5, v7

    .line 4003
    :try_start_e6
    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/CCView;->rowNodes:[Landroid/graphics/RenderNode;

    aget-object v5, v5, v7

    invoke-virtual {v5}, Landroid/graphics/RenderNode;->endRecording()V
    :try_end_ef
    .catch Ljava/lang/RuntimeException; {:try_start_e6 .. :try_end_ef} :catch_f3

    .line 4000
    :cond_ef
    :goto_ef
    add-int/lit8 v5, v7, 0x1

    move v7, v5

    goto :goto_dd

    .line 4004
    :catch_f3
    move-exception v5

    .line 4005
    if-nez v4, :cond_ef

    move-object v4, v5

    goto :goto_ef

    .line 4008
    :cond_f8
    if-eqz v4, :cond_fb

    throw v4

    .line 4009
    :cond_fb
    throw v6

    .line 4010
    :cond_fc
    move-object/from16 v0, p0

    iget-object v4, v0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    if-eqz v4, :cond_10e

    move-object/from16 v0, p0

    iget-object v4, v0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    invoke-virtual {v4}, Ldev/flexy/controlcenter/Glass;->mark()J

    move-result-wide v4

    move-object/from16 v0, p0

    iput-wide v4, v0, Ldev/flexy/controlcenter/CCView;->restSlotEnd:J

    .line 4011
    :cond_10e
    const/4 v4, 0x1

    move-object/from16 v0, p0

    iput-boolean v4, v0, Ldev/flexy/controlcenter/CCView;->rowsValid:Z

    .line 4013
    if-eqz p1, :cond_188

    if-nez v7, :cond_11f

    move-object/from16 v0, p0

    iget v4, v0, Ldev/flexy/controlcenter/CCView;->soonCount:I

    move/from16 v0, v16

    if-eq v4, v0, :cond_188

    :cond_11f
    const/4 v4, 0x1

    :goto_120
    move-object/from16 v0, p0

    iput-boolean v4, v0, Ldev/flexy/controlcenter/CCView;->rowRecAnim:Z

    .line 4014
    move-object/from16 v0, p0

    iget v4, v0, Ldev/flexy/controlcenter/CCView;->soonCount:I

    move-object/from16 v0, p0

    iput v4, v0, Ldev/flexy/controlcenter/CCView;->rowRecSoon:I

    .line 4015
    move-object/from16 v0, p0

    iget v4, v0, Ldev/flexy/controlcenter/CCView;->serial:I

    move-object/from16 v0, p0

    iput v4, v0, Ldev/flexy/controlcenter/CCView;->rowRecSerial:I

    .line 4016
    const/4 v4, 0x0

    move-object/from16 v0, p0

    iput-boolean v4, v0, Ldev/flexy/controlcenter/CCView;->rowsUrgent:Z

    .line 4017
    move-object/from16 v0, p0

    iget v4, v0, Ldev/flexy/controlcenter/CCView;->contentRecs:I

    move-object/from16 v0, p0

    iput v4, v0, Ldev/flexy/controlcenter/CCView;->rowRecContent:I

    .line 4018
    move-object/from16 v0, p0

    iget-object v4, v0, Ldev/flexy/controlcenter/CCView;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    iget v4, v4, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    move-object/from16 v0, p0

    iput v4, v0, Ldev/flexy/controlcenter/CCView;->rowRecScroll:F

    .line 4019
    move-object/from16 v0, p0

    iget-object v4, v0, Ldev/flexy/controlcenter/CCView;->editT:Ldev/flexy/controlcenter/Glass$Spring;

    iget v4, v4, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    move-object/from16 v0, p0

    iput v4, v0, Ldev/flexy/controlcenter/CCView;->rowRecEdit:F

    .line 4020
    move/from16 v0, p6

    move-object/from16 v1, p0

    iput v0, v1, Ldev/flexy/controlcenter/CCView;->rowRecExpanded:F

    .line 4021
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->getWidth()I

    move-result v4

    move-object/from16 v0, p0

    iput v4, v0, Ldev/flexy/controlcenter/CCView;->rowRecW:I

    .line 4022
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->getHeight()I

    move-result v4

    move-object/from16 v0, p0

    iput v4, v0, Ldev/flexy/controlcenter/CCView;->rowRecH:I

    .line 4023
    move-object/from16 v0, p0

    iget v4, v0, Ldev/flexy/controlcenter/CCView;->orientationSerial:I

    move-object/from16 v0, p0

    iput v4, v0, Ldev/flexy/controlcenter/CCView;->rowRecTurn:I

    .line 4024
    move-wide/from16 v0, p4

    move-object/from16 v2, p0

    iput-wide v0, v2, Ldev/flexy/controlcenter/CCView;->rowRecAtNs:J

    .line 4025
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    move-object/from16 v0, p0

    iput-wide v4, v0, Ldev/flexy/controlcenter/CCView;->rowRecAtMs:J

    .line 4026
    move/from16 v0, p1

    move-object/from16 v1, p0

    iput v0, v1, Ldev/flexy/controlcenter/CCView;->rowRecMode:I

    .line 4027
    return-void

    .line 4013
    :cond_188
    const/4 v4, 0x0

    goto :goto_120

    :cond_18a
    move-object v5, v4

    goto/16 :goto_47
.end method

.method private recordRowsIdle()V
    .registers 9

    .prologue
    .line 4094
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->rowsIdleQueued:Z

    .line 4097
    :try_start_3
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->rowsWanted()Z

    move-result v0

    if-eqz v0, :cond_23

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->shown()Z

    move-result v0

    if-eqz v0, :cond_23

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getWidth()I

    move-result v0

    if-lez v0, :cond_23

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->pages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_23

    .line 4098
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->isHardwareAccelerated()Z

    move-result v0

    if-nez v0, :cond_24

    .line 4113
    :cond_23
    :goto_23
    return-void

    .line 4102
    :cond_24
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->prog:F

    const/high16 v1, 0x3f800000    # 1.0f

    cmpg-float v0, v0, v1

    if-ltz v0, :cond_23

    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->rowsSettled:Z

    if-eqz v0, :cond_23

    iget-wide v0, p0, Ldev/flexy/controlcenter/CCView;->lastFrame:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_23

    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->turnPending()Z

    move-result v0

    if-nez v0, :cond_23

    .line 4103
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->expandedProgress()F

    move-result v6

    .line 4104
    const/4 v0, 0x1

    invoke-direct {p0, v6, v0}, Ldev/flexy/controlcenter/CCView;->rowsWhy(FI)I

    move-result v0

    if-ltz v0, :cond_23

    .line 4105
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    if-eqz v0, :cond_52

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    invoke-virtual {v0, p0}, Ldev/flexy/controlcenter/Glass;->beginFrame(Landroid/view/View;)V

    .line 4106
    :cond_52
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->swipe:Ldev/flexy/controlcenter/Glass$Spring;

    iget v0, v0, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    iget v1, p0, Ldev/flexy/controlcenter/CCView;->slide:F

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v1, v2

    iget v2, p0, Ldev/flexy/controlcenter/CCView;->swipeSign:F

    mul-float/2addr v1, v2

    add-float v7, v0, v1

    .line 4107
    const/4 v1, 0x2

    const/4 v2, -0x1

    const v3, 0x3c088889

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Ldev/flexy/controlcenter/CCView;->recordRows(IIFJFF)V
    :try_end_70
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_70} :catch_71
    .catchall {:try_start_3 .. :try_end_70} :catchall_78

    goto :goto_23

    .line 4108
    :catch_71
    move-exception v0

    .line 4109
    :try_start_72
    const-string v1, "content rows: record at rest"

    invoke-direct {p0, v1, v0}, Ldev/flexy/controlcenter/CCView;->failRows(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_77
    .catchall {:try_start_72 .. :try_end_77} :catchall_78

    goto :goto_23

    .line 4111
    :catchall_78
    move-exception v0

    .line 4112
    throw v0
.end method

.method private recordWhy(Landroid/graphics/RenderNode;FZ)I
    .registers 7

    .prologue
    const/4 v0, -0x1

    .line 4122
    invoke-virtual {p1}, Landroid/graphics/RenderNode;->hasDisplayList()Z

    move-result v1

    if-eqz v1, :cond_1d

    iget v1, p0, Ldev/flexy/controlcenter/CCView;->recW:I

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getWidth()I

    move-result v2

    if-ne v1, v2, :cond_1d

    iget v1, p0, Ldev/flexy/controlcenter/CCView;->recH:I

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getHeight()I

    move-result v2

    if-ne v1, v2, :cond_1d

    iget v1, p0, Ldev/flexy/controlcenter/CCView;->recTurn:I

    iget v2, p0, Ldev/flexy/controlcenter/CCView;->orientationSerial:I

    if-eq v1, v2, :cond_20

    .line 4124
    :cond_1d
    const/16 v0, 0x8

    .line 4139
    :cond_1f
    :goto_1f
    return v0

    .line 4126
    :cond_20
    iget v1, p0, Ldev/flexy/controlcenter/CCView;->recSerial:I

    iget v2, p0, Ldev/flexy/controlcenter/CCView;->serial:I

    if-eq v1, v2, :cond_32

    .line 4127
    if-nez p3, :cond_2b

    iget v0, p0, Ldev/flexy/controlcenter/CCView;->serialWhy:I

    goto :goto_1f

    .line 4128
    :cond_2b
    iget-boolean v1, p0, Ldev/flexy/controlcenter/CCView;->serialUrgent:Z

    if-eqz v1, :cond_32

    iget v0, p0, Ldev/flexy/controlcenter/CCView;->urgentWhy:I

    goto :goto_1f

    .line 4132
    :cond_32
    if-eqz p3, :cond_1f

    .line 4133
    iget-boolean v1, p0, Ldev/flexy/controlcenter/CCView;->recAnim:Z

    if-eqz v1, :cond_3b

    const/16 v0, 0x9

    goto :goto_1f

    .line 4134
    :cond_3b
    iget v1, p0, Ldev/flexy/controlcenter/CCView;->soonCount:I

    iget v2, p0, Ldev/flexy/controlcenter/CCView;->recSoon:I

    if-eq v1, v2, :cond_44

    const/16 v0, 0xa

    goto :goto_1f

    .line 4135
    :cond_44
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    iget v1, v1, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    iget v2, p0, Ldev/flexy/controlcenter/CCView;->recScroll:F

    cmpl-float v1, v1, v2

    if-nez v1, :cond_62

    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->editT:Ldev/flexy/controlcenter/Glass$Spring;

    iget v1, v1, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    iget v2, p0, Ldev/flexy/controlcenter/CCView;->recEdit:F

    cmpl-float v1, v1, v2

    if-nez v1, :cond_62

    iget v1, p0, Ldev/flexy/controlcenter/CCView;->recExpanded:F

    cmpl-float v1, p2, v1

    if-nez v1, :cond_62

    iget-boolean v1, p0, Ldev/flexy/controlcenter/CCView;->panelsMoved:Z

    if-eqz v1, :cond_1f

    .line 4137
    :cond_62
    const/16 v0, 0xb

    goto :goto_1f
.end method

.method private release(Ldev/flexy/controlcenter/Module;)V
    .registers 8

    .prologue
    const/4 v2, 0x0

    .line 6672
    iget-object v0, p1, Ldev/flexy/controlcenter/Module;->press:Ldev/flexy/controlcenter/Glass$Press;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/Glass$Press;->up()V

    move v1, v2

    .line 6673
    :goto_7
    iget-object v0, p1, Ldev/flexy/controlcenter/Module;->parts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_2d

    .line 6674
    iget-object v0, p1, Ldev/flexy/controlcenter/Module;->parts:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/Module$Part;

    .line 6675
    iget-boolean v3, v0, Ldev/flexy/controlcenter/Module$Part;->down:Z

    if-eqz v3, :cond_29

    .line 6676
    iput-boolean v2, v0, Ldev/flexy/controlcenter/Module$Part;->down:Z

    .line 6677
    iget-object v0, v0, Ldev/flexy/controlcenter/Module$Part;->press:Ldev/flexy/controlcenter/Glass$Spring;

    const/4 v3, 0x0

    const v4, 0x3eb33333    # 0.35f

    const v5, 0x3f19999a    # 0.6f

    invoke-virtual {v0, v3, v4, v5}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 6673
    :cond_29
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_7

    .line 6680
    :cond_2d
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    .line 6681
    return-void
.end method

.method private removePanel(Ldev/flexy/controlcenter/Panel;)V
    .registers 4

    .prologue
    .line 2517
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->panels:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 2519
    :try_start_5
    invoke-virtual {p1, p0}, Ldev/flexy/controlcenter/Panel;->detach(Ldev/flexy/controlcenter/CCView;)V
    :try_end_8
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_8} :catch_9

    .line 2523
    :goto_8
    return-void

    .line 2520
    :catch_9
    move-exception v0

    .line 2521
    const-string v1, "panel closed"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_8
.end method

.method private static reuse(Ljava/util/List;Ldev/flexy/controlcenter/Layout$Placement;I)Ldev/flexy/controlcenter/Module;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Ljava/util/List",
            "<",
            "Ldev/flexy/controlcenter/Module;",
            ">;>;",
            "Ldev/flexy/controlcenter/Layout$Placement;",
            "I)",
            "Ldev/flexy/controlcenter/Module;"
        }
    .end annotation

    .prologue
    const/4 v3, 0x0

    .line 2393
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p2, v0, :cond_9

    move-object v1, v3

    .line 2402
    :goto_8
    return-object v1

    .line 2394
    :cond_9
    invoke-interface {p0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 2395
    const/4 v1, 0x0

    move v2, v1

    :goto_11
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-ge v2, v1, :cond_2f

    .line 2396
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/flexy/controlcenter/Module;

    .line 2397
    iget-object v4, v1, Ldev/flexy/controlcenter/Module;->id:Ljava/lang/String;

    iget-object v5, p1, Ldev/flexy/controlcenter/Layout$Placement;->id:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2b

    .line 2398
    invoke-interface {v0, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_8

    .line 2395
    :cond_2b
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_11

    :cond_2f
    move-object v1, v3

    .line 2402
    goto :goto_8
.end method

.method private rotateBegin()V
    .registers 7

    .prologue
    const/4 v2, 0x1

    const/4 v4, 0x0

    const/4 v3, 0x0

    .line 2742
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->orientationSerial:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->orientationSerial:I

    .line 2745
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->paging:Z

    if-eqz v0, :cond_11

    .line 2746
    iput-boolean v3, p0, Ldev/flexy/controlcenter/CCView;->paging:Z

    .line 2747
    iput v4, p0, Ldev/flexy/controlcenter/CCView;->overPull:F

    .line 2750
    :cond_11
    const/4 v0, 0x1

    :try_start_12
    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/CCView;->endGesture(Z)V
    :try_end_15
    .catch Ljava/lang/Throwable; {:try_start_12 .. :try_end_15} :catch_4d

    .line 2754
    :goto_15
    iget-boolean v5, p0, Ldev/flexy/controlcenter/CCView;->editing:Z

    .line 2755
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->editing:Z

    if-eqz v0, :cond_1f

    .line 2757
    const/4 v0, 0x0

    :try_start_1c
    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/CCView;->setEditing(Z)V
    :try_end_1f
    .catch Ljava/lang/Throwable; {:try_start_1c .. :try_end_1f} :catch_54

    .line 2762
    :cond_1f
    :goto_1f
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->editT:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v0, v4}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 2763
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->panels:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v4, v0

    :goto_2d
    if-ltz v4, :cond_60

    .line 2764
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->panels:Ljava/util/List;

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/Panel;

    .line 2768
    if-nez v5, :cond_5b

    :try_start_39
    iget-boolean v1, v0, Ldev/flexy/controlcenter/Panel;->closing:Z

    if-nez v1, :cond_5b

    invoke-virtual {v0}, Ldev/flexy/controlcenter/Panel;->keepsOnRotation()Z
    :try_end_40
    .catch Ljava/lang/Throwable; {:try_start_39 .. :try_end_40} :catch_5d

    move-result v1

    if-eqz v1, :cond_5b

    move v1, v2

    .line 2772
    :goto_44
    if-nez v1, :cond_49

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/CCView;->removePanel(Ldev/flexy/controlcenter/Panel;)V

    .line 2763
    :cond_49
    add-int/lit8 v0, v4, -0x1

    move v4, v0

    goto :goto_2d

    .line 2751
    :catch_4d
    move-exception v0

    .line 2752
    const-string v1, "rotation: gesture"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_15

    .line 2758
    :catch_54
    move-exception v0

    .line 2759
    const-string v1, "rotation: edit mode"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_1f

    :cond_5b
    move v1, v3

    .line 2768
    goto :goto_44

    .line 2769
    :catch_5d
    move-exception v1

    move v1, v3

    .line 2770
    goto :goto_44

    .line 2774
    :cond_60
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->computeSpots()V

    .line 2775
    return-void
.end method

.method private rotateEnd()V
    .registers 7

    .prologue
    const/4 v3, 0x0

    .line 2781
    move v2, v3

    :goto_2
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->pages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v2, v0, :cond_2e

    .line 2782
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->pages:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    move v4, v3

    .line 2783
    :goto_13
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-ge v4, v1, :cond_2a

    .line 2784
    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/flexy/controlcenter/Module;

    .line 2785
    iget-object v5, v1, Ldev/flexy/controlcenter/Module;->shape:Landroid/graphics/RectF;

    iget-object v1, v1, Ldev/flexy/controlcenter/Module;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v5, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 2783
    add-int/lit8 v1, v4, 0x1

    move v4, v1

    goto :goto_13

    .line 2781
    :cond_2a
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_2

    .line 2788
    :cond_2e
    :goto_2e
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->panels:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v3, v0, :cond_50

    .line 2789
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->panels:Ljava/util/List;

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/Panel;

    .line 2790
    iget-boolean v1, v0, Ldev/flexy/controlcenter/Panel;->closing:Z

    if-eqz v1, :cond_45

    .line 2788
    :goto_42
    add-int/lit8 v3, v3, 0x1

    goto :goto_2e

    .line 2792
    :cond_45
    :try_start_45
    invoke-virtual {v0, p0}, Ldev/flexy/controlcenter/Panel;->onOrientationChanged(Ldev/flexy/controlcenter/CCView;)V
    :try_end_48
    .catch Ljava/lang/Throwable; {:try_start_45 .. :try_end_48} :catch_49

    goto :goto_42

    .line 2793
    :catch_49
    move-exception v0

    .line 2794
    const-string v1, "panel rotation"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_42

    .line 2797
    :cond_50
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->warmGlass()V

    .line 2798
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    .line 2799
    return-void
.end method

.method private row1()F
    .registers 2

    .prologue
    .line 2194
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->tablet:Z

    if-eqz v0, :cond_8

    const v0, 0x42e06666    # 112.2f

    :goto_7
    return v0

    :cond_8
    const v0, 0x430123d7    # 129.14f

    goto :goto_7
.end method

.method private rowCanvasOf(Ldev/flexy/controlcenter/Module;)Landroid/graphics/Canvas;
    .registers 5

    .prologue
    .line 4045
    const/4 v0, 0x0

    const/4 v1, 0x7

    iget v2, p1, Ldev/flexy/controlcenter/Module;->drow:I

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 4046
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->rowUsed:[Z

    const/4 v2, 0x1

    aput-boolean v2, v1, v0

    .line 4047
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->rowCanvas:[Landroid/graphics/Canvas;

    aget-object v0, v1, v0

    return-object v0
.end method

.method private rowQ(II)F
    .registers 7

    .prologue
    const/4 v1, 0x0

    .line 3785
    const/16 v0, 0x8

    if-lt p1, v0, :cond_b

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->rowX:[F

    const/4 v1, 0x0

    aget v0, v0, v1

    .line 3789
    :goto_a
    return v0

    .line 3786
    :cond_b
    add-int/lit8 v0, p2, -0x1

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 3787
    const/4 v0, 0x1

    if-le p2, v0, :cond_25

    int-to-float v0, v2

    add-int/lit8 v3, p2, -0x1

    int-to-float v3, v3

    div-float/2addr v0, v3

    .line 3788
    :goto_19
    iget-object v3, p0, Ldev/flexy/controlcenter/CCView;->rowX:[F

    aget v2, v3, v2

    .line 3789
    const/high16 v3, 0x3f800000    # 1.0f

    sub-float/2addr v3, v2

    mul-float/2addr v1, v3

    mul-float/2addr v0, v1

    sub-float v0, v2, v0

    goto :goto_a

    :cond_25
    move v0, v1

    .line 3787
    goto :goto_19
.end method

.method private rowsWanted()Z
    .registers 3

    .prologue
    .line 3652
    sget-boolean v0, Ldev/flexy/controlcenter/CCView;->iosMotion:Z

    if-eqz v0, :cond_19

    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->rowsFailed:Z

    if-nez v0, :cond_19

    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->nodeFailed:Z

    if-nez v0, :cond_19

    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->editing:Z

    if-nez v0, :cond_19

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->editT:Ldev/flexy/controlcenter/Glass$Spring;

    iget v0, v0, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1b

    :cond_19
    const/4 v0, 0x0

    .line 3656
    :goto_1a
    return v0

    .line 3654
    :cond_1b
    :try_start_1b
    invoke-static {}, Landroid/animation/ValueAnimator;->areAnimatorsEnabled()Z
    :try_end_1e
    .catch Ljava/lang/Throwable; {:try_start_1b .. :try_end_1e} :catch_20

    move-result v0

    goto :goto_1a

    .line 3655
    :catch_20
    move-exception v0

    .line 3656
    const/4 v0, 0x1

    goto :goto_1a
.end method

.method private rowsWhy(FI)I
    .registers 8

    .prologue
    const/16 v1, 0xb

    const/16 v2, 0x8

    const/4 v0, -0x1

    .line 3934
    iget-boolean v3, p0, Ldev/flexy/controlcenter/CCView;->rowsValid:Z

    if-eqz v3, :cond_29

    iget v3, p0, Ldev/flexy/controlcenter/CCView;->rowRecW:I

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getWidth()I

    move-result v4

    if-ne v3, v4, :cond_29

    iget v3, p0, Ldev/flexy/controlcenter/CCView;->rowRecH:I

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getHeight()I

    move-result v4

    if-ne v3, v4, :cond_29

    iget v3, p0, Ldev/flexy/controlcenter/CCView;->rowRecTurn:I

    iget v4, p0, Ldev/flexy/controlcenter/CCView;->orientationSerial:I

    if-ne v3, v4, :cond_29

    iget-object v3, p0, Ldev/flexy/controlcenter/CCView;->rowNodes:[Landroid/graphics/RenderNode;

    aget-object v3, v3, v2

    .line 3935
    invoke-virtual {v3}, Landroid/graphics/RenderNode;->hasDisplayList()Z

    move-result v3

    if-nez v3, :cond_2b

    :cond_29
    move v0, v2

    .line 3957
    :cond_2a
    :goto_2a
    return v0

    .line 3940
    :cond_2b
    if-eqz p2, :cond_3a

    iget-boolean v2, p0, Ldev/flexy/controlcenter/CCView;->lastDrawnContent:Z

    if-eqz v2, :cond_3a

    iget v2, p0, Ldev/flexy/controlcenter/CCView;->contentRecs:I

    iget v3, p0, Ldev/flexy/controlcenter/CCView;->rowRecContent:I

    if-eq v2, v3, :cond_3a

    .line 3941
    const/16 v0, 0xc

    goto :goto_2a

    .line 3943
    :cond_3a
    iget v2, p0, Ldev/flexy/controlcenter/CCView;->rowRecSerial:I

    iget v3, p0, Ldev/flexy/controlcenter/CCView;->serial:I

    if-eq v2, v3, :cond_4d

    .line 3944
    const/4 v2, 0x2

    if-eq p2, v2, :cond_46

    iget v0, p0, Ldev/flexy/controlcenter/CCView;->serialWhy:I

    goto :goto_2a

    .line 3945
    :cond_46
    iget-boolean v2, p0, Ldev/flexy/controlcenter/CCView;->rowsUrgent:Z

    if-eqz v2, :cond_4d

    iget v0, p0, Ldev/flexy/controlcenter/CCView;->rowsUrgentWhy:I

    goto :goto_2a

    .line 3948
    :cond_4d
    if-eqz p2, :cond_2a

    .line 3949
    iget-object v2, p0, Ldev/flexy/controlcenter/CCView;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    iget v2, v2, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    iget v3, p0, Ldev/flexy/controlcenter/CCView;->rowRecScroll:F

    cmpl-float v2, v2, v3

    if-nez v2, :cond_69

    iget-object v2, p0, Ldev/flexy/controlcenter/CCView;->editT:Ldev/flexy/controlcenter/Glass$Spring;

    iget v2, v2, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    iget v3, p0, Ldev/flexy/controlcenter/CCView;->rowRecEdit:F

    cmpl-float v2, v2, v3

    if-nez v2, :cond_69

    iget v2, p0, Ldev/flexy/controlcenter/CCView;->rowRecExpanded:F

    cmpl-float v2, p1, v2

    if-eqz v2, :cond_6b

    :cond_69
    move v0, v1

    .line 3951
    goto :goto_2a

    .line 3953
    :cond_6b
    const/4 v2, 0x1

    if-eq p2, v2, :cond_2a

    .line 3954
    iget-boolean v2, p0, Ldev/flexy/controlcenter/CCView;->rowRecAnim:Z

    if-eqz v2, :cond_75

    const/16 v0, 0x9

    goto :goto_2a

    .line 3955
    :cond_75
    iget v2, p0, Ldev/flexy/controlcenter/CCView;->soonCount:I

    iget v3, p0, Ldev/flexy/controlcenter/CCView;->rowRecSoon:I

    if-eq v2, v3, :cond_7e

    const/16 v0, 0xa

    goto :goto_2a

    .line 3956
    :cond_7e
    iget-boolean v2, p0, Ldev/flexy/controlcenter/CCView;->panelsMoved:Z

    if-eqz v2, :cond_2a

    move v0, v1

    goto :goto_2a
.end method

.method private scheduleHidden()V
    .registers 3

    .prologue
    .line 1461
    :try_start_0
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->hiddenQueued:Z

    if-nez v0, :cond_14

    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->nodeFailed:Z

    if-nez v0, :cond_14

    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->hiddenNow()Z

    move-result v0

    if-eqz v0, :cond_14

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_15

    .line 1470
    :cond_14
    :goto_14
    return-void

    .line 1462
    :cond_15
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->hiddenQueued:Z

    .line 1463
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->ui:Landroid/os/Handler;

    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->hiddenRecord:Ljava/lang/Runnable;

    invoke-static {v0, v1}, Landroid/os/Message;->obtain(Landroid/os/Handler;Ljava/lang/Runnable;)Landroid/os/Message;

    move-result-object v0

    .line 1464
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/Message;->setAsynchronous(Z)V

    .line 1465
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->ui:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z
    :try_end_29
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_29} :catch_2a

    goto :goto_14

    .line 1466
    :catch_2a
    move-exception v0

    .line 1467
    const/4 v1, 0x0

    iput-boolean v1, p0, Ldev/flexy/controlcenter/CCView;->hiddenQueued:Z

    .line 1468
    const-string v1, "content: schedule"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_14
.end method

.method private scheduleRowsIdle()V
    .registers 5

    .prologue
    .line 4077
    :try_start_0
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->rowsIdleQueued:Z

    if-nez v0, :cond_a

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_b

    .line 4086
    :cond_a
    :goto_a
    return-void

    .line 4078
    :cond_b
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->rowsIdleQueued:Z

    .line 4079
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->ui:Landroid/os/Handler;

    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->rowsIdle:Ljava/lang/Runnable;

    invoke-static {v0, v1}, Landroid/os/Message;->obtain(Landroid/os/Handler;Ljava/lang/Runnable;)Landroid/os/Message;

    move-result-object v0

    .line 4080
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/Message;->setAsynchronous(Z)V

    .line 4081
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->ui:Landroid/os/Handler;

    const-wide/16 v2, 0x96

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z
    :try_end_21
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_21} :catch_22

    goto :goto_a

    .line 4082
    :catch_22
    move-exception v0

    .line 4083
    const/4 v1, 0x0

    iput-boolean v1, p0, Ldev/flexy/controlcenter/CCView;->rowsIdleQueued:Z

    .line 4084
    const-string v1, "content rows: schedule"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_a
.end method

.method static setEdgeRefract(Z)V
    .registers 1

    .prologue
    .line 3514
    sput-boolean p0, Ldev/flexy/controlcenter/CCView;->edgeRefract:Z

    .line 3515
    return-void
.end method

.method private setGlassTransform(FFFF)V
    .registers 6

    .prologue
    .line 4497
    iput p1, p0, Ldev/flexy/controlcenter/CCView;->curSx:F

    .line 4498
    iput p2, p0, Ldev/flexy/controlcenter/CCView;->curSy:F

    .line 4499
    iput p3, p0, Ldev/flexy/controlcenter/CCView;->curTx:F

    .line 4500
    iput p4, p0, Ldev/flexy/controlcenter/CCView;->curTy:F

    .line 4501
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    if-eqz v0, :cond_11

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    invoke-virtual {v0, p1, p2, p3, p4}, Ldev/flexy/controlcenter/Glass;->setLocalTransform(FFFF)V

    .line 4502
    :cond_11
    return-void
.end method

.method static setIosMotion(Z)V
    .registers 1

    .prologue
    .line 3497
    sput-boolean p0, Ldev/flexy/controlcenter/CCView;->iosMotion:Z

    .line 3498
    return-void
.end method

.method private settlePages()V
    .registers 10

    .prologue
    const/4 v3, 0x0

    const/4 v1, 0x0

    .line 6580
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->pageHeight()F

    move-result v4

    .line 6582
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->velocity:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_94

    .line 6583
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->velocity:Landroid/view/VelocityTracker;

    const/16 v2, 0x3e8

    invoke-virtual {v0, v2}, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V

    .line 6584
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->velocity:Landroid/view/VelocityTracker;

    iget v2, p0, Ldev/flexy/controlcenter/CCView;->activeId:I

    invoke-virtual {v0, v2}, Landroid/view/VelocityTracker;->getYVelocity(I)F

    move-result v0

    .line 6587
    :goto_19
    iget v2, p0, Ldev/flexy/controlcenter/CCView;->overPull:F

    cmpl-float v2, v2, v1

    if-lez v2, :cond_65

    .line 6589
    iget v2, p0, Ldev/flexy/controlcenter/CCView;->overPull:F

    const/high16 v5, 0x3e800000    # 0.25f

    mul-float/2addr v5, v4

    cmpl-float v2, v2, v5

    if-lez v2, :cond_63

    const/4 v2, 0x1

    .line 6597
    :cond_29
    :goto_29
    iget-object v5, p0, Ldev/flexy/controlcenter/CCView;->pages:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    invoke-static {v5, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 6598
    iget v5, p0, Ldev/flexy/controlcenter/CCView;->page:I

    if-eq v2, v5, :cond_41

    const/4 v5, 0x4

    invoke-virtual {p0, v5}, Ldev/flexy/controlcenter/CCView;->haptic(I)V

    .line 6599
    :cond_41
    iput v2, p0, Ldev/flexy/controlcenter/CCView;->page:I

    .line 6600
    iget-object v5, p0, Ldev/flexy/controlcenter/CCView;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    iget v6, p0, Ldev/flexy/controlcenter/CCView;->overPull:F

    cmpl-float v6, v6, v1

    if-lez v6, :cond_92

    move v0, v1

    :goto_4c
    iput v0, v5, Ldev/flexy/controlcenter/Glass$Spring;->velocity:F

    .line 6601
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    int-to-float v2, v2

    mul-float/2addr v2, v4

    const v4, 0x3ee66666    # 0.45f

    const v5, 0x3f3851ec    # 0.72f

    invoke-virtual {v0, v2, v4, v5}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 6602
    iput-boolean v3, p0, Ldev/flexy/controlcenter/CCView;->paging:Z

    .line 6603
    iput v1, p0, Ldev/flexy/controlcenter/CCView;->overPull:F

    .line 6604
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    .line 6605
    return-void

    :cond_63
    move v2, v3

    const/high16 v5, 0x43960000    # 300.0f

    iget v6, p0, Ldev/flexy/controlcenter/CCView;->density:F

    mul-float/2addr v5, v6

    cmpl-float v5, v0, v5

    if-lez v5, :cond_flick_down

    goto :goto_29

    :cond_flick_down
    const/4 v2, 0x1

    .line 6589
    goto :goto_29

    .line 6591
    :cond_65
    iget-object v2, p0, Ldev/flexy/controlcenter/CCView;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    iget v2, v2, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    div-float v5, v2, v4

    .line 6592
    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 6593
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v6

    const/high16 v7, 0x43960000    # 300.0f

    iget v8, p0, Ldev/flexy/controlcenter/CCView;->density:F

    mul-float/2addr v7, v8

    cmpl-float v6, v6, v7

    if-lez v6, :cond_29

    .line 6594
    cmpg-float v2, v0, v1

    if-gez v2, :cond_89

    float-to-double v6, v5

    invoke-static {v6, v7}, Ljava/lang/Math;->floor(D)D

    move-result-wide v6

    double-to-int v2, v6

    add-int/lit8 v2, v2, 0x1

    goto :goto_29

    :cond_89
    float-to-double v6, v5

    invoke-static {v6, v7}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v6

    double-to-int v2, v6

    add-int/lit8 v2, v2, -0x1

    goto :goto_29

    .line 6600
    :cond_92
    neg-float v0, v0

    goto :goto_4c

    :cond_94
    move v0, v1

    goto :goto_19
.end method

.method private settleShown()V
    .registers 7

    .prologue
    const/4 v3, 0x0

    .line 1545
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->pageHeight()F

    move-result v5

    move v2, v3

    .line 1546
    :goto_6
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->pages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v2, v0, :cond_3b

    .line 1547
    invoke-virtual {p0, v2}, Ldev/flexy/controlcenter/CCView;->pageOffset(I)F

    move-result v0

    .line 1548
    neg-float v1, v5

    cmpg-float v1, v0, v1

    if-lez v1, :cond_1b

    cmpl-float v0, v0, v5

    if-ltz v0, :cond_1f

    .line 1546
    :cond_1b
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_6

    .line 1549
    :cond_1f
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->pages:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    move v4, v3

    .line 1550
    :goto_28
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-ge v4, v1, :cond_1b

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/flexy/controlcenter/Module;

    invoke-virtual {v1}, Ldev/flexy/controlcenter/Module;->settle()V

    add-int/lit8 v1, v4, 0x1

    move v4, v1

    goto :goto_28

    .line 1552
    :cond_3b
    return-void
.end method

.method private startPaging()V
    .registers 2

    .prologue
    .line 6559
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->paging:Z

    iput-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->pageFresh:Z

    .line 6560
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    iget v0, v0, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->pageStart:F

    .line 6561
    const/4 v0, 0x0

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->overPull:F

    .line 6562
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->disallowShade()V

    .line 6563
    return-void
.end method

.method private startSwipe(Landroid/view/MotionEvent;F)V
    .registers 10

    .prologue
    const/4 v1, 0x0

    const/4 v6, 0x1

    const/4 v5, 0x0

    .line 6338
    const/16 v0, 0x8

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->target:I

    .line 6339
    iput-object v1, p0, Ldev/flexy/controlcenter/CCView;->tModule:Ldev/flexy/controlcenter/Module;

    .line 6340
    iput-object v1, p0, Ldev/flexy/controlcenter/CCView;->tPart:Ljava/lang/String;

    .line 6341
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->disallowShade()V

    .line 6342
    invoke-static {}, Ldev/flexy/controlcenter/PanelSwitch;->sign()F

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->swipeSign:F

    .line 6343
    iput-boolean v5, p0, Ldev/flexy/controlcenter/CCView;->swipeAsked:Z

    .line 6344
    iput-boolean v5, p0, Ldev/flexy/controlcenter/CCView;->swipeTaken:Z

    .line 6345
    iput-boolean v5, p0, Ldev/flexy/controlcenter/CCView;->switchPending:Z

    .line 6346
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->switchNow:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/CCView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 6347
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->swipeSign:F

    mul-float/2addr v0, p2

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_64

    invoke-static {}, Ldev/flexy/controlcenter/PanelSwitch;->canSlide()Z

    move-result v0

    if-eqz v0, :cond_64

    .line 6348
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->downY:F

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getHeight()I

    move-result v2

    iget-object v3, p0, Ldev/flexy/controlcenter/CCView;->fwdAt:[F

    invoke-static {v0, v1, v2, v3}, Ldev/flexy/controlcenter/PanelSwitch;->safePoint(FII[F)V

    .line 6349
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->fwdAt:[F

    aget v0, v0, v5

    iget v1, p0, Ldev/flexy/controlcenter/CCView;->downX:F

    sub-float/2addr v0, v1

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->fwdX:F

    .line 6350
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->fwdAt:[F

    aget v0, v0, v6

    iget v1, p0, Ldev/flexy/controlcenter/CCView;->downY:F

    sub-float/2addr v0, v1

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->fwdY:F

    .line 6351
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getDownTime()J

    move-result-wide v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v2

    iget-object v4, p0, Ldev/flexy/controlcenter/CCView;->fwdAt:[F

    aget v4, v4, v5

    iget-object v5, p0, Ldev/flexy/controlcenter/CCView;->fwdAt:[F

    aget v5, v5, v6

    invoke-static/range {v0 .. v5}, Ldev/flexy/controlcenter/PanelSwitch;->begin(JJFF)Z

    move-result v0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->swipeAsked:Z

    .line 6354
    :cond_64
    invoke-direct {p0, p1, p2}, Ldev/flexy/controlcenter/CCView;->swipeMove(Landroid/view/MotionEvent;F)V

    .line 6355
    return-void
.end method

.method private stepModule(Ldev/flexy/controlcenter/Module;FJ)Z
    .registers 6

    .prologue
    .line 4786
    :try_start_0
    invoke-virtual {p1, p2, p3, p4}, Ldev/flexy/controlcenter/Module;->step(FJ)Z
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3} :catch_5

    move-result v0

    .line 4788
    :goto_4
    return v0

    .line 4787
    :catch_5
    move-exception v0

    .line 4788
    const/4 v0, 0x0

    goto :goto_4
.end method

.method private stepPageColumn(J)Z
    .registers 22

    .prologue
    .line 5141
    move-object/from16 v0, p0

    iget-object v4, v0, Ldev/flexy/controlcenter/CCView;->pages:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v8

    .line 5143
    invoke-direct/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->pageColumnItems()I

    move-result v6

    .line 5144
    move-object/from16 v0, p0

    invoke-direct {v0, v6}, Ldev/flexy/controlcenter/CCView;->ensureColSprings(I)V

    .line 5145
    move-object/from16 v0, p0

    iget-wide v4, v0, Ldev/flexy/controlcenter/CCView;->colLastNs:J

    const-wide/16 v10, 0x0

    cmp-long v4, v4, v10

    if-nez v4, :cond_55

    const v4, 0x3c088889

    .line 5146
    :goto_1e
    const/4 v5, 0x0

    cmpg-float v5, v4, v5

    if-gez v5, :cond_24

    const/4 v4, 0x0

    .line 5147
    :cond_24
    move-wide/from16 v0, p1

    move-object/from16 v2, p0

    iput-wide v0, v2, Ldev/flexy/controlcenter/CCView;->colLastNs:J

    .line 5148
    const/4 v7, 0x0

    move v5, v6

    .line 5150
    :goto_2c
    move-object/from16 v0, p0

    iget-object v9, v0, Ldev/flexy/controlcenter/CCView;->colMag:[Ldev/flexy/controlcenter/Glass$Spring;

    array-length v9, v9

    if-ge v5, v9, :cond_61

    .line 5151
    move-object/from16 v0, p0

    iget-object v9, v0, Ldev/flexy/controlcenter/CCView;->colMag:[Ldev/flexy/controlcenter/Glass$Spring;

    aget-object v9, v9, v5

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-virtual {v9, v10}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 5152
    move-object/from16 v0, p0

    iget-object v9, v0, Ldev/flexy/controlcenter/CCView;->colLit:[Ldev/flexy/controlcenter/Glass$Spring;

    aget-object v9, v9, v5

    const/4 v10, 0x0

    invoke-virtual {v9, v10}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 5153
    move-object/from16 v0, p0

    iget-object v9, v0, Ldev/flexy/controlcenter/CCView;->colDy:[Ldev/flexy/controlcenter/Glass$Spring;

    aget-object v9, v9, v5

    const/4 v10, 0x0

    invoke-virtual {v9, v10}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 5150
    add-int/lit8 v5, v5, 0x1

    goto :goto_2c

    .line 5145
    :cond_55
    move-object/from16 v0, p0

    iget-wide v4, v0, Ldev/flexy/controlcenter/CCView;->colLastNs:J

    sub-long v4, p1, v4

    long-to-float v4, v4

    const v5, 0x4e6e6b28    # 1.0E9f

    div-float/2addr v4, v5

    goto :goto_1e

    .line 5155
    :cond_61
    move-object/from16 v0, p0

    iget-boolean v5, v0, Ldev/flexy/controlcenter/CCView;->colEmpty:Z

    if-eqz v5, :cond_134

    if-le v6, v8, :cond_134

    move v13, v8

    .line 5156
    :goto_6a
    if-lez v6, :cond_3e7

    .line 5158
    const/high16 v5, 0x40800000    # 4.0f

    move-object/from16 v0, p0

    iget v8, v0, Ldev/flexy/controlcenter/CCView;->pt:F

    mul-float v10, v5, v8

    .line 5159
    move-object/from16 v0, p0

    iget v8, v0, Ldev/flexy/controlcenter/CCView;->colFingerY:F

    .line 5160
    const/4 v5, 0x0

    move-object/from16 v0, p0

    invoke-virtual {v0, v5}, Ldev/flexy/controlcenter/CCView;->pageColumnY(I)F

    move-result v9

    .line 5161
    add-int/lit8 v5, v6, -0x1

    move-object/from16 v0, p0

    invoke-virtual {v0, v5}, Ldev/flexy/controlcenter/CCView;->pageColumnY(I)F

    move-result v5

    .line 5162
    cmpg-float v11, v8, v9

    if-gez v11, :cond_8c

    move v8, v9

    .line 5163
    :cond_8c
    cmpl-float v11, v8, v5

    if-lez v11, :cond_3e4

    move v12, v5

    .line 5164
    :goto_91
    const/4 v8, 0x1

    if-le v6, v8, :cond_146

    const/high16 v8, 0x3f800000    # 1.0f

    sub-float/2addr v5, v9

    add-int/lit8 v9, v6, -0x1

    int-to-float v9, v9

    div-float/2addr v5, v9

    invoke-static {v8, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 5165
    :goto_9f
    const/4 v8, 0x0

    move v11, v8

    move v9, v7

    :goto_a2
    if-ge v11, v6, :cond_186

    .line 5166
    const/high16 v8, 0x3f800000    # 1.0f

    .line 5167
    const/4 v7, 0x0

    .line 5168
    move-object/from16 v0, p0

    iget-boolean v14, v0, Ldev/flexy/controlcenter/CCView;->colTouch:Z

    if-eqz v14, :cond_ca

    .line 5169
    if-ne v11, v13, :cond_14f

    .line 5170
    const v8, 0x40166666    # 2.35f

    .line 5171
    move-object/from16 v0, p0

    iget v7, v0, Ldev/flexy/controlcenter/CCView;->colFingerY:F

    move-object/from16 v0, p0

    invoke-virtual {v0, v11}, Ldev/flexy/controlcenter/CCView;->pageColumnY(I)F

    move-result v14

    sub-float/2addr v7, v14

    const/4 v14, 0x0

    mul-float/2addr v7, v14

    .line 5172
    cmpl-float v14, v7, v10

    if-lez v14, :cond_c4

    move v7, v10

    .line 5173
    :cond_c4
    neg-float v14, v10

    cmpg-float v14, v7, v14

    if-gez v14, :cond_ca

    neg-float v7, v10

    .line 5179
    :cond_ca
    :goto_ca
    move-object/from16 v0, p0

    iget-boolean v14, v0, Ldev/flexy/controlcenter/CCView;->colTouch:Z

    if-eqz v14, :cond_16c

    move-object/from16 v0, p0

    iget-object v14, v0, Ldev/flexy/controlcenter/CCView;->colMag:[Ldev/flexy/controlcenter/Glass$Spring;

    aget-object v14, v14, v11

    const v15, 0x3e8a3d71    # 0.27f

    const v16, 0x3f051eb8    # 0.52f

    move/from16 v0, v16

    invoke-virtual {v14, v8, v15, v0}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 5181
    :goto_e1
    move-object/from16 v0, p0

    iget-object v8, v0, Ldev/flexy/controlcenter/CCView;->colMag:[Ldev/flexy/controlcenter/Glass$Spring;

    aget-object v8, v8, v11

    invoke-virtual {v8, v4}, Ldev/flexy/controlcenter/Glass$Spring;->step(F)Z

    move-result v8

    or-int/2addr v8, v9

    .line 5182
    move-object/from16 v0, p0

    iget-object v9, v0, Ldev/flexy/controlcenter/CCView;->colDy:[Ldev/flexy/controlcenter/Glass$Spring;

    aget-object v9, v9, v11

    const v14, 0x3e8a3d71    # 0.27f

    const v15, 0x3f333333    # 0.7f

    invoke-virtual {v9, v7, v14, v15}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 5183
    move-object/from16 v0, p0

    iget-object v7, v0, Ldev/flexy/controlcenter/CCView;->colDy:[Ldev/flexy/controlcenter/Glass$Spring;

    aget-object v7, v7, v11

    invoke-virtual {v7, v4}, Ldev/flexy/controlcenter/Glass$Spring;->step(F)Z

    move-result v7

    or-int v9, v8, v7

    .line 5185
    move-object/from16 v0, p0

    iget-boolean v7, v0, Ldev/flexy/controlcenter/CCView;->colTouch:Z

    if-eqz v7, :cond_17e

    if-ne v11, v13, :cond_17e

    const/4 v7, 0x1

    .line 5186
    :goto_110
    move-object/from16 v0, p0

    iget-object v8, v0, Ldev/flexy/controlcenter/CCView;->colLit:[Ldev/flexy/controlcenter/Glass$Spring;

    aget-object v14, v8, v11

    if-eqz v7, :cond_180

    const/high16 v8, 0x3f800000    # 1.0f

    :goto_11a
    if-eqz v7, :cond_182

    const v7, 0x3d8f5c29    # 0.07f

    :goto_11f
    const/high16 v15, 0x3f800000    # 1.0f

    invoke-virtual {v14, v8, v7, v15}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 5188
    move-object/from16 v0, p0

    iget-object v7, v0, Ldev/flexy/controlcenter/CCView;->colLit:[Ldev/flexy/controlcenter/Glass$Spring;

    aget-object v7, v7, v11

    invoke-virtual {v7, v4}, Ldev/flexy/controlcenter/Glass$Spring;->step(F)Z

    move-result v7

    or-int/2addr v9, v7

    .line 5165
    add-int/lit8 v7, v11, 0x1

    move v11, v7

    goto/16 :goto_a2

    .line 5155
    :cond_134
    const/4 v5, 0x0

    add-int/lit8 v8, v8, -0x1

    move-object/from16 v0, p0

    iget v9, v0, Ldev/flexy/controlcenter/CCView;->page:I

    invoke-static {v8, v9}, Ljava/lang/Math;->min(II)I

    move-result v8

    invoke-static {v5, v8}, Ljava/lang/Math;->max(II)I

    move-result v5

    move v13, v5

    goto/16 :goto_6a

    .line 5164
    :cond_146
    const/high16 v5, 0x42640000    # 57.0f

    move-object/from16 v0, p0

    iget v8, v0, Ldev/flexy/controlcenter/CCView;->pt:F

    mul-float/2addr v5, v8

    goto/16 :goto_9f

    .line 5175
    :cond_14f
    move-object/from16 v0, p0

    invoke-virtual {v0, v11}, Ldev/flexy/controlcenter/CCView;->pageColumnY(I)F

    move-result v8

    sub-float/2addr v8, v12

    div-float/2addr v8, v5

    .line 5176
    const/high16 v14, 0x3f800000    # 1.0f

    const v15, 0x3f2e147b    # 0.68f

    const/high16 v16, 0x3f800000    # 1.0f

    const v17, 0x3eb851ec    # 0.36f

    mul-float v17, v17, v8

    mul-float v8, v8, v17

    add-float v8, v8, v16

    div-float v8, v15, v8

    add-float/2addr v8, v14

    goto/16 :goto_ca

    .line 5180
    :cond_16c
    move-object/from16 v0, p0

    iget-object v14, v0, Ldev/flexy/controlcenter/CCView;->colMag:[Ldev/flexy/controlcenter/Glass$Spring;

    aget-object v14, v14, v11

    const v15, 0x3e9eb852    # 0.31f

    const/high16 v16, 0x3f800000    # 1.0f

    move/from16 v0, v16

    invoke-virtual {v14, v8, v15, v0}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    goto/16 :goto_e1

    .line 5185
    :cond_17e
    const/4 v7, 0x0

    goto :goto_110

    .line 5186
    :cond_180
    const/4 v8, 0x0

    goto :goto_11a

    :cond_182
    const v7, 0x3e947ae1    # 0.29f

    goto :goto_11f

    :cond_186
    move v5, v9

    .line 5192
    :goto_187
    const/4 v7, 0x0

    .line 5193
    move-object/from16 v0, p0

    iget-boolean v8, v0, Ldev/flexy/controlcenter/CCView;->colTouch:Z

    if-eqz v8, :cond_1ba

    .line 5194
    move-object/from16 v0, p0

    iget v7, v0, Ldev/flexy/controlcenter/CCView;->colFingerX:F

    move-object/from16 v0, p0

    iget v8, v0, Ldev/flexy/controlcenter/CCView;->colDownX:F

    sub-float v8, v7, v8

    .line 5195
    const/high16 v7, 0x42700000    # 60.0f

    move-object/from16 v0, p0

    iget v9, v0, Ldev/flexy/controlcenter/CCView;->pt:F

    mul-float/2addr v7, v9

    .line 5196
    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v9

    .line 5197
    const/high16 v10, 0x3f800000    # 1.0f

    const/high16 v11, 0x3f800000    # 1.0f

    const v12, 0x3f0ccccd    # 0.55f

    mul-float/2addr v9, v12

    div-float/2addr v9, v7

    const/high16 v12, 0x3f800000    # 1.0f

    add-float/2addr v9, v12

    div-float v9, v11, v9

    sub-float v9, v10, v9

    mul-float/2addr v7, v9

    .line 5198
    const/4 v9, 0x0

    cmpg-float v8, v8, v9

    if-gez v8, :cond_1ba

    neg-float v7, v7

    .line 5200
    :cond_1ba
    move-object/from16 v0, p0

    iget-object v8, v0, Ldev/flexy/controlcenter/CCView;->colDx:Ldev/flexy/controlcenter/Glass$Spring;

    const v9, 0x3e428f5c    # 0.19f

    const v10, 0x3f333333    # 0.7f

    invoke-virtual {v8, v7, v9, v10}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 5201
    move-object/from16 v0, p0

    iget-object v7, v0, Ldev/flexy/controlcenter/CCView;->colDx:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v7, v4}, Ldev/flexy/controlcenter/Glass$Spring;->step(F)Z

    move-result v7

    or-int v10, v5, v7

    .line 5203
    const/high16 v9, 0x3f800000    # 1.0f

    .line 5204
    const/4 v8, 0x0

    .line 5205
    const/4 v7, 0x0

    .line 5206
    move-object/from16 v0, p0

    iget-boolean v5, v0, Ldev/flexy/controlcenter/CCView;->colTouch:Z

    if-eqz v5, :cond_3da

    if-lez v6, :cond_3da

    .line 5207
    move-object/from16 v0, p0

    invoke-virtual {v0, v13}, Ldev/flexy/controlcenter/CCView;->pageColumnY(I)F

    move-result v12

    .line 5208
    move-object/from16 v0, p0

    iget v11, v0, Ldev/flexy/controlcenter/CCView;->colFingerY:F

    .line 5209
    const/4 v5, 0x0

    move-object/from16 v0, p0

    invoke-virtual {v0, v5}, Ldev/flexy/controlcenter/CCView;->pageColumnY(I)F

    move-result v9

    .line 5210
    add-int/lit8 v5, v6, -0x1

    move-object/from16 v0, p0

    invoke-virtual {v0, v5}, Ldev/flexy/controlcenter/CCView;->pageColumnY(I)F

    move-result v5

    .line 5211
    cmpg-float v14, v11, v9

    if-gez v14, :cond_3e1

    .line 5212
    :goto_1fa
    cmpl-float v11, v9, v5

    if-lez v11, :cond_3de

    .line 5213
    :goto_1fe
    sub-float v11, v5, v12

    .line 5214
    const/4 v5, 0x0

    cmpg-float v5, v11, v5

    if-gez v5, :cond_378

    add-int/lit8 v5, v13, -0x1

    move v9, v5

    .line 5215
    :goto_208
    const/4 v5, 0x0

    .line 5216
    if-ltz v9, :cond_22d

    if-ge v9, v6, :cond_22d

    .line 5217
    move-object/from16 v0, p0

    invoke-virtual {v0, v9}, Ldev/flexy/controlcenter/CCView;->pageColumnY(I)F

    move-result v6

    sub-float/2addr v6, v12

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    const/high16 v9, 0x40000000    # 2.0f

    div-float/2addr v6, v9

    .line 5218
    const/high16 v9, 0x3f800000    # 1.0f

    cmpl-float v9, v6, v9

    if-lez v9, :cond_22d

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v11}, Ljava/lang/Math;->abs(F)F

    move-result v9

    div-float v6, v9, v6

    invoke-static {v5, v6}, Ljava/lang/Math;->min(FF)F

    move-result v5

    .line 5222
    :cond_22d
    move-object/from16 v0, p0

    iget v6, v0, Ldev/flexy/controlcenter/CCView;->colSwitches:I

    if-lez v6, :cond_246

    .line 5223
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    move-object/from16 v0, p0

    iget-wide v14, v0, Ldev/flexy/controlcenter/CCView;->colDownMs:J

    sub-long/2addr v6, v14

    const-wide/16 v14, 0x87

    cmp-long v6, v6, v14

    if-ltz v6, :cond_37d

    const/4 v7, 0x1

    .line 5224
    :goto_243
    if-nez v7, :cond_246

    const/4 v10, 0x1

    .line 5226
    :cond_246
    if-eqz v7, :cond_380

    const v6, 0x3f4f5c29    # 0.81f

    :goto_24b
    const/high16 v9, 0x3f800000    # 1.0f

    const v11, 0x3d23d70a    # 0.04f

    mul-float/2addr v5, v11

    sub-float v5, v9, v5

    mul-float v9, v6, v5

    .line 5228
    move-object/from16 v0, p0

    iget v5, v0, Ldev/flexy/controlcenter/CCView;->colSwitches:I

    if-lez v5, :cond_3da

    move-object/from16 v0, p0

    iget-boolean v5, v0, Ldev/flexy/controlcenter/CCView;->colEmpty:Z

    if-nez v5, :cond_3da

    .line 5229
    const/high16 v5, 0x40800000    # 4.0f

    move-object/from16 v0, p0

    iget v6, v0, Ldev/flexy/controlcenter/CCView;->pt:F

    mul-float/2addr v5, v6

    .line 5230
    neg-float v6, v5

    const v8, 0x3d8f5c29    # 0.07f

    move-object/from16 v0, p0

    iget v11, v0, Ldev/flexy/controlcenter/CCView;->colFingerY:F

    sub-float/2addr v11, v12

    mul-float/2addr v8, v11

    invoke-static {v5, v8}, Ljava/lang/Math;->min(FF)F

    move-result v5

    invoke-static {v6, v5}, Ljava/lang/Math;->max(FF)F

    move-result v6

    move v5, v7

    .line 5233
    :goto_27b
    move-object/from16 v0, p0

    iget-boolean v7, v0, Ldev/flexy/controlcenter/CCView;->colTouch:Z

    if-nez v7, :cond_384

    .line 5234
    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/CCView;->pageZ:Ldev/flexy/controlcenter/Glass$Spring;

    const v7, 0x3f0a3d71    # 0.54f

    const v8, 0x3f51eb85    # 0.82f

    invoke-virtual {v5, v9, v7, v8}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 5243
    :goto_28e
    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/CCView;->pageZ:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v5, v4}, Ldev/flexy/controlcenter/Glass$Spring;->step(F)Z

    move-result v5

    or-int/2addr v5, v10

    .line 5244
    move-object/from16 v0, p0

    iget-object v7, v0, Ldev/flexy/controlcenter/CCView;->pageZa:Ldev/flexy/controlcenter/Glass$Spring;

    const/high16 v8, 0x3f800000    # 1.0f

    const v9, 0x3df5c28f    # 0.12f

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-virtual {v7, v8, v9, v10}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 5245
    move-object/from16 v0, p0

    iget-object v7, v0, Ldev/flexy/controlcenter/CCView;->pageZa:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v7, v4}, Ldev/flexy/controlcenter/Glass$Spring;->step(F)Z

    move-result v7

    or-int/2addr v5, v7

    .line 5246
    move-object/from16 v0, p0

    iget-object v7, v0, Ldev/flexy/controlcenter/CCView;->pageDy:Ldev/flexy/controlcenter/Glass$Spring;

    const v8, 0x3ef5c28f    # 0.48f

    const v9, 0x3f333333    # 0.7f

    invoke-virtual {v7, v6, v8, v9}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 5247
    move-object/from16 v0, p0

    iget-object v6, v0, Ldev/flexy/controlcenter/CCView;->pageDy:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v6, v4}, Ldev/flexy/controlcenter/Glass$Spring;->step(F)Z

    move-result v6

    or-int v7, v5, v6

    .line 5250
    move-object/from16 v0, p0

    iget-boolean v5, v0, Ldev/flexy/controlcenter/CCView;->colTouch:Z

    if-eqz v5, :cond_3b9

    move-object/from16 v0, p0

    iget v5, v0, Ldev/flexy/controlcenter/CCView;->colSwitches:I

    if-lez v5, :cond_3b9

    const/4 v5, 0x1

    .line 5251
    :goto_2d2
    move-object/from16 v0, p0

    iget-object v8, v0, Ldev/flexy/controlcenter/CCView;->colOv:Ldev/flexy/controlcenter/Glass$Spring;

    if-eqz v5, :cond_3bc

    const/high16 v6, 0x3f800000    # 1.0f

    :goto_2da
    if-eqz v5, :cond_3bf

    const v5, 0x3e2e147b    # 0.17f

    :goto_2df
    const/high16 v9, 0x3f800000    # 1.0f

    invoke-virtual {v8, v6, v5, v9}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 5252
    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/CCView;->colOv:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v5, v4}, Ldev/flexy/controlcenter/Glass$Spring;->step(F)Z

    move-result v5

    or-int/2addr v7, v5

    .line 5253
    move-object/from16 v0, p0

    iget-object v8, v0, Ldev/flexy/controlcenter/CCView;->colHeld:Ldev/flexy/controlcenter/Glass$Spring;

    move-object/from16 v0, p0

    iget-boolean v5, v0, Ldev/flexy/controlcenter/CCView;->colTouch:Z

    if-eqz v5, :cond_3c4

    const/high16 v5, 0x3f800000    # 1.0f

    :goto_2f9
    move-object/from16 v0, p0

    iget-boolean v6, v0, Ldev/flexy/controlcenter/CCView;->colTouch:Z

    if-eqz v6, :cond_3c7

    const v6, 0x3e4ccccd    # 0.2f

    :goto_302
    const/high16 v9, 0x3f800000    # 1.0f

    invoke-virtual {v8, v5, v6, v9}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 5254
    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/CCView;->colHeld:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v5, v4}, Ldev/flexy/controlcenter/Glass$Spring;->step(F)Z

    move-result v5

    or-int/2addr v5, v7

    .line 5255
    move-object/from16 v0, p0

    iget-object v6, v0, Ldev/flexy/controlcenter/CCView;->colAct:Ldev/flexy/controlcenter/Glass$Spring;

    const/high16 v7, 0x3f800000    # 1.0f

    const v8, 0x3f2e147b    # 0.68f

    const v9, 0x3f19999a    # 0.6f

    invoke-virtual {v6, v7, v8, v9}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 5256
    move-object/from16 v0, p0

    iget-object v6, v0, Ldev/flexy/controlcenter/CCView;->colAct:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v6, v4}, Ldev/flexy/controlcenter/Glass$Spring;->step(F)Z

    move-result v6

    or-int v7, v5, v6

    .line 5257
    move-object/from16 v0, p0

    iget-object v8, v0, Ldev/flexy/controlcenter/CCView;->colDim:Ldev/flexy/controlcenter/Glass$Spring;

    move-object/from16 v0, p0

    iget-boolean v5, v0, Ldev/flexy/controlcenter/CCView;->colTouch:Z

    if-eqz v5, :cond_3cc

    const/high16 v5, 0x3f800000    # 1.0f

    :goto_335
    move-object/from16 v0, p0

    iget-boolean v6, v0, Ldev/flexy/controlcenter/CCView;->colTouch:Z

    if-eqz v6, :cond_3cf

    const v6, 0x3edc28f6    # 0.43f

    :goto_33e
    const/high16 v9, 0x3f800000    # 1.0f

    invoke-virtual {v8, v5, v6, v9}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 5258
    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/CCView;->colDim:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v5, v4}, Ldev/flexy/controlcenter/Glass$Spring;->step(F)Z

    move-result v5

    or-int/2addr v7, v5

    .line 5259
    move-object/from16 v0, p0

    iget-object v8, v0, Ldev/flexy/controlcenter/CCView;->colMix:Ldev/flexy/controlcenter/Glass$Spring;

    move-object/from16 v0, p0

    iget-boolean v5, v0, Ldev/flexy/controlcenter/CCView;->colTouch:Z

    if-eqz v5, :cond_3d4

    const/high16 v5, 0x3f800000    # 1.0f

    :goto_358
    move-object/from16 v0, p0

    iget-boolean v6, v0, Ldev/flexy/controlcenter/CCView;->colTouch:Z

    if-eqz v6, :cond_3d6

    const v6, 0x3dcccccd    # 0.1f

    :goto_361
    const/high16 v9, 0x3f800000    # 1.0f

    invoke-virtual {v8, v5, v6, v9}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 5260
    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/CCView;->colMix:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v5, v4}, Ldev/flexy/controlcenter/Glass$Spring;->step(F)Z

    move-result v4

    or-int/2addr v4, v7

    .line 5261
    if-nez v4, :cond_377

    const-wide/16 v6, 0x0

    move-object/from16 v0, p0

    iput-wide v6, v0, Ldev/flexy/controlcenter/CCView;->colLastNs:J

    .line 5262
    :cond_377
    return v4

    .line 5214
    :cond_378
    add-int/lit8 v5, v13, 0x1

    move v9, v5

    goto/16 :goto_208

    .line 5223
    :cond_37d
    const/4 v7, 0x0

    goto/16 :goto_243

    .line 5226
    :cond_380
    const/high16 v6, 0x3f800000    # 1.0f

    goto/16 :goto_24b

    .line 5235
    :cond_384
    move-object/from16 v0, p0

    iget v7, v0, Ldev/flexy/controlcenter/CCView;->colSwitches:I

    const/4 v8, 0x1

    if-le v7, v8, :cond_39a

    .line 5236
    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/CCView;->pageZ:Ldev/flexy/controlcenter/Glass$Spring;

    const v7, 0x3ee66666    # 0.45f

    const v8, 0x3f07ae14    # 0.53f

    invoke-virtual {v5, v9, v7, v8}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    goto/16 :goto_28e

    .line 5237
    :cond_39a
    if-eqz v5, :cond_3ab

    .line 5239
    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/CCView;->pageZ:Ldev/flexy/controlcenter/Glass$Spring;

    const v7, 0x3ea3d70a    # 0.32f

    const v8, 0x3f5eb852    # 0.87f

    invoke-virtual {v5, v9, v7, v8}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    goto/16 :goto_28e

    .line 5241
    :cond_3ab
    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/CCView;->pageZ:Ldev/flexy/controlcenter/Glass$Spring;

    const v7, 0x3df5c28f    # 0.12f

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-virtual {v5, v9, v7, v8}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    goto/16 :goto_28e

    .line 5250
    :cond_3b9
    const/4 v5, 0x0

    goto/16 :goto_2d2

    .line 5251
    :cond_3bc
    const/4 v6, 0x0

    goto/16 :goto_2da

    :cond_3bf
    const v5, 0x3e3851ec    # 0.18f

    goto/16 :goto_2df

    .line 5253
    :cond_3c4
    const/4 v5, 0x0

    goto/16 :goto_2f9

    :cond_3c7
    const v6, 0x3e9eb852    # 0.31f

    goto/16 :goto_302

    .line 5257
    :cond_3cc
    const/4 v5, 0x0

    goto/16 :goto_335

    :cond_3cf
    const v6, 0x3ecccccd    # 0.4f

    goto/16 :goto_33e

    .line 5259
    :cond_3d4
    const/4 v5, 0x0

    goto :goto_358

    :cond_3d6
    const v6, 0x3ea3d70a    # 0.32f

    goto :goto_361

    :cond_3da
    move v5, v7

    move v6, v8

    goto/16 :goto_27b

    :cond_3de
    move v5, v9

    goto/16 :goto_1fe

    :cond_3e1
    move v9, v11

    goto/16 :goto_1fa

    :cond_3e4
    move v12, v8

    goto/16 :goto_91

    :cond_3e7
    move v5, v7

    goto/16 :goto_187
.end method

.method private stepProgress(J)Z
    .registers 16

    .prologue
    const v1, 0x3c088889

    const v12, 0x3a03126f    # 5.0E-4f

    const/4 v4, 0x0

    const v11, 0x3d4ccccd    # 0.05f

    const/4 v3, 0x0

    .line 1762
    iget-wide v6, p0, Ldev/flexy/controlcenter/CCView;->progAt:J

    const-wide/16 v8, 0x0

    cmp-long v0, v6, v8

    if-nez v0, :cond_2c

    move v0, v1

    .line 1763
    :goto_14
    iput-wide p1, p0, Ldev/flexy/controlcenter/CCView;->progAt:J

    .line 1764
    iget v2, p0, Ldev/flexy/controlcenter/CCView;->expansion:F

    cmpg-float v2, v2, v3

    if-gtz v2, :cond_36

    .line 1765
    iput v3, p0, Ldev/flexy/controlcenter/CCView;->prog:F

    .line 1766
    iput v3, p0, Ldev/flexy/controlcenter/CCView;->progV:F

    .line 1767
    iput-boolean v4, p0, Ldev/flexy/controlcenter/CCView;->catchUp:Z

    .line 1768
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Ldev/flexy/controlcenter/CCView;->segAt:J

    .line 1769
    iput-boolean v4, p0, Ldev/flexy/controlcenter/CCView;->pullNew:Z

    .line 1770
    iput v3, p0, Ldev/flexy/controlcenter/CCView;->presentedF:F

    move v1, v4

    .line 1828
    :cond_2b
    :goto_2b
    return v1

    .line 1762
    :cond_2c
    iget-wide v6, p0, Ldev/flexy/controlcenter/CCView;->progAt:J

    sub-long v6, p1, v6

    long-to-float v0, v6

    const v2, 0x4e6e6b28    # 1.0E9f

    div-float/2addr v0, v2

    goto :goto_14

    .line 1773
    :cond_36
    invoke-direct {p0, p1, p2}, Ldev/flexy/controlcenter/CCView;->presentedPull(J)F

    move-result v5

    .line 1774
    iput v5, p0, Ldev/flexy/controlcenter/CCView;->presentedF:F

    .line 1775
    invoke-direct {p0, p1, p2}, Ldev/flexy/controlcenter/CCView;->rampRunning(J)Z

    move-result v2

    .line 1776
    iget v6, p0, Ldev/flexy/controlcenter/CCView;->prog:F

    .line 1778
    iget-boolean v7, p0, Ldev/flexy/controlcenter/CCView;->tracking:Z

    if-eqz v7, :cond_d0

    .line 1779
    iget-boolean v1, p0, Ldev/flexy/controlcenter/CCView;->catchUp:Z

    if-eqz v1, :cond_c5

    .line 1780
    const/high16 v1, 0x3f800000    # 1.0f

    const v7, 0x3d888889

    invoke-static {v0, v7}, Ljava/lang/Math;->min(FF)F

    move-result v7

    invoke-static {v3, v7}, Ljava/lang/Math;->max(FF)F

    move-result v7

    neg-float v7, v7

    const v8, 0x3ccccccd    # 0.025f

    div-float/2addr v7, v8

    float-to-double v8, v7

    invoke-static {v8, v9}, Ljava/lang/Math;->exp(D)D

    move-result-wide v8

    double-to-float v7, v8

    sub-float/2addr v1, v7

    .line 1782
    iget v7, p0, Ldev/flexy/controlcenter/CCView;->prog:F

    iget v8, p0, Ldev/flexy/controlcenter/CCView;->prog:F

    sub-float v8, v5, v8

    mul-float/2addr v1, v8

    add-float/2addr v1, v7

    iput v1, p0, Ldev/flexy/controlcenter/CCView;->prog:F

    .line 1783
    iget v1, p0, Ldev/flexy/controlcenter/CCView;->prog:F

    sub-float v1, v5, v1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v7, 0x3b03126f    # 0.002f

    cmpg-float v1, v1, v7

    if-gez v1, :cond_c3

    .line 1784
    iput-boolean v4, p0, Ldev/flexy/controlcenter/CCView;->catchUp:Z

    .line 1785
    iput v5, p0, Ldev/flexy/controlcenter/CCView;->prog:F

    move v1, v2

    .line 1793
    :goto_81
    cmpl-float v4, v0, v12

    if-lez v4, :cond_c9

    cmpg-float v4, v0, v11

    if-gez v4, :cond_c9

    .line 1794
    const/high16 v4, 0x3f000000    # 0.5f

    iget v7, p0, Ldev/flexy/controlcenter/CCView;->progV:F

    mul-float/2addr v4, v7

    const/high16 v7, 0x3f000000    # 0.5f

    iget v8, p0, Ldev/flexy/controlcenter/CCView;->prog:F

    sub-float/2addr v8, v6

    mul-float/2addr v7, v8

    div-float/2addr v7, v0

    add-float/2addr v4, v7

    iput v4, p0, Ldev/flexy/controlcenter/CCView;->progV:F

    .line 1818
    :cond_98
    :goto_98
    iget v4, p0, Ldev/flexy/controlcenter/CCView;->prog:F

    cmpl-float v4, v4, v5

    if-ltz v4, :cond_b9

    .line 1821
    iput v5, p0, Ldev/flexy/controlcenter/CCView;->prog:F

    .line 1822
    iget-boolean v4, p0, Ldev/flexy/controlcenter/CCView;->tracking:Z

    if-nez v4, :cond_b9

    .line 1823
    if-eqz v2, :cond_126

    cmpl-float v1, v0, v12

    if-lez v1, :cond_126

    cmpg-float v1, v0, v11

    if-gez v1, :cond_126

    sub-float v1, v5, v6

    div-float v0, v1, v0

    invoke-static {v3, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    :goto_b6
    iput v0, p0, Ldev/flexy/controlcenter/CCView;->progV:F

    move v1, v2

    .line 1827
    :cond_b9
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->prog:F

    cmpg-float v0, v0, v3

    if-gez v0, :cond_2b

    iput v3, p0, Ldev/flexy/controlcenter/CCView;->prog:F

    goto/16 :goto_2b

    .line 1787
    :cond_c3
    const/4 v1, 0x1

    goto :goto_81

    .line 1790
    :cond_c5
    iput v5, p0, Ldev/flexy/controlcenter/CCView;->prog:F

    move v1, v2

    goto :goto_81

    .line 1795
    :cond_c9
    cmpl-float v4, v0, v11

    if-ltz v4, :cond_98

    .line 1796
    iput v3, p0, Ldev/flexy/controlcenter/CCView;->progV:F

    goto :goto_98

    .line 1799
    :cond_d0
    iput-boolean v4, p0, Ldev/flexy/controlcenter/CCView;->catchUp:Z

    .line 1801
    cmpl-float v4, v0, v11

    if-lez v4, :cond_119

    .line 1802
    :goto_d6
    iget v4, p0, Ldev/flexy/controlcenter/CCView;->prog:F

    sub-float/2addr v4, v5

    .line 1803
    cmpg-float v7, v4, v3

    if-gez v7, :cond_e5

    iget v7, p0, Ldev/flexy/controlcenter/CCView;->progV:F

    cmpg-float v7, v7, v3

    if-gez v7, :cond_e5

    iput v3, p0, Ldev/flexy/controlcenter/CCView;->progV:F

    .line 1804
    :cond_e5
    const v7, 0x41555555

    .line 1805
    neg-float v8, v7

    mul-float/2addr v8, v1

    float-to-double v8, v8

    invoke-static {v8, v9}, Ljava/lang/Math;->exp(D)D

    move-result-wide v8

    double-to-float v8, v8

    .line 1806
    iget v9, p0, Ldev/flexy/controlcenter/CCView;->progV:F

    mul-float v10, v7, v4

    add-float/2addr v9, v10

    .line 1807
    mul-float v10, v9, v1

    add-float/2addr v4, v10

    mul-float/2addr v4, v8

    .line 1808
    iget v10, p0, Ldev/flexy/controlcenter/CCView;->progV:F

    mul-float/2addr v7, v9

    mul-float/2addr v1, v7

    sub-float v1, v10, v1

    mul-float/2addr v1, v8

    .line 1809
    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v7

    const v8, 0x3b449ba6    # 0.003f

    cmpg-float v7, v7, v8

    if-gez v7, :cond_11e

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v7

    cmpg-float v7, v7, v11

    if-gez v7, :cond_11e

    .line 1810
    iput v5, p0, Ldev/flexy/controlcenter/CCView;->prog:F

    .line 1811
    iput v3, p0, Ldev/flexy/controlcenter/CCView;->progV:F

    move v1, v2

    goto :goto_98

    .line 1801
    :cond_119
    invoke-static {v3, v0}, Ljava/lang/Math;->max(FF)F

    move-result v1

    goto :goto_d6

    .line 1813
    :cond_11e
    add-float/2addr v4, v5

    iput v4, p0, Ldev/flexy/controlcenter/CCView;->prog:F

    .line 1814
    iput v1, p0, Ldev/flexy/controlcenter/CCView;->progV:F

    .line 1815
    const/4 v1, 0x1

    goto/16 :goto_98

    :cond_126
    move v0, v3

    .line 1823
    goto :goto_b6
.end method

.method private stepRows(JZ)Z
    .registers 27

    .prologue
    .line 3673
    move-object/from16 v0, p0

    iget-wide v4, v0, Ldev/flexy/controlcenter/CCView;->rowsAt:J

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    if-nez v4, :cond_37

    const v4, 0x3c088889

    .line 3674
    :goto_d
    move-wide/from16 v0, p1

    move-object/from16 v2, p0

    iput-wide v0, v2, Ldev/flexy/controlcenter/CCView;->rowsAt:J

    .line 3675
    if-eqz p3, :cond_1e

    move-object/from16 v0, p0

    iget v5, v0, Ldev/flexy/controlcenter/CCView;->expansion:F

    const/4 v6, 0x0

    cmpg-float v5, v5, v6

    if-gtz v5, :cond_5c

    .line 3676
    :cond_1e
    const/4 v4, 0x0

    :goto_1f
    const/16 v5, 0x9

    if-ge v4, v5, :cond_43

    .line 3677
    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/CCView;->rowX:[F

    move-object/from16 v0, p0

    iget v6, v0, Ldev/flexy/controlcenter/CCView;->prog:F

    aput v6, v5, v4

    .line 3678
    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/CCView;->rowV:[F

    const/4 v6, 0x0

    aput v6, v5, v4

    .line 3676
    add-int/lit8 v4, v4, 0x1

    goto :goto_1f

    .line 3673
    :cond_37
    move-object/from16 v0, p0

    iget-wide v4, v0, Ldev/flexy/controlcenter/CCView;->rowsAt:J

    sub-long v4, p1, v4

    long-to-float v4, v4

    const v5, 0x4e6e6b28    # 1.0E9f

    div-float/2addr v4, v5

    goto :goto_d

    .line 3680
    :cond_43
    const/4 v4, 0x0

    move-object/from16 v0, p0

    iput v4, v0, Ldev/flexy/controlcenter/CCView;->stretch:F

    .line 3681
    const/4 v4, 0x0

    move-object/from16 v0, p0

    iput v4, v0, Ldev/flexy/controlcenter/CCView;->stretchV:F

    .line 3682
    move-object/from16 v0, p0

    iget-boolean v4, v0, Ldev/flexy/controlcenter/CCView;->tracking:Z

    move-object/from16 v0, p0

    iput-boolean v4, v0, Ldev/flexy/controlcenter/CCView;->rowsTracked:Z

    .line 3683
    const/4 v4, 0x1

    move-object/from16 v0, p0

    iput-boolean v4, v0, Ldev/flexy/controlcenter/CCView;->rowsSettled:Z

    .line 3684
    const/4 v9, 0x0

    .line 3777
    :goto_5b
    return v9

    .line 3687
    :cond_5c
    const v5, 0x3d4ccccd    # 0.05f

    cmpl-float v5, v4, v5

    if-gtz v5, :cond_68

    const/4 v5, 0x0

    cmpg-float v5, v4, v5

    if-gtz v5, :cond_6b

    :cond_68
    const v4, 0x3c088889

    .line 3688
    :cond_6b
    const/4 v5, 0x1

    const/16 v6, 0x8

    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->gridRows()I

    move-result v7

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result v12

    .line 3689
    move-object/from16 v0, p0

    iget v9, v0, Ldev/flexy/controlcenter/CCView;->presentedF:F

    .line 3690
    const/4 v5, 0x0

    .line 3691
    const/4 v7, 0x1

    .line 3693
    move-object/from16 v0, p0

    iget-boolean v6, v0, Ldev/flexy/controlcenter/CCView;->tracking:Z

    if-eqz v6, :cond_1b3

    .line 3694
    const/high16 v6, 0x3f800000    # 1.0f

    neg-float v8, v4

    const v9, 0x3ccccccd    # 0.025f

    div-float/2addr v8, v9

    float-to-double v8, v8

    invoke-static {v8, v9}, Ljava/lang/Math;->exp(D)D

    move-result-wide v8

    double-to-float v8, v8

    sub-float v13, v6, v8

    .line 3695
    const/4 v8, 0x0

    .line 3696
    const/4 v6, 0x0

    move v11, v7

    move v9, v5

    :goto_99
    if-gt v6, v12, :cond_104

    .line 3697
    if-ge v6, v12, :cond_f2

    move v5, v6

    .line 3698
    :goto_9e
    move-object/from16 v0, p0

    iget-object v7, v0, Ldev/flexy/controlcenter/CCView;->rowX:[F

    aget v7, v7, v5

    .line 3699
    move-object/from16 v0, p0

    iget-boolean v10, v0, Ldev/flexy/controlcenter/CCView;->rowsCatch:Z

    if-eqz v10, :cond_ba

    move-object/from16 v0, p0

    iget v10, v0, Ldev/flexy/controlcenter/CCView;->prog:F

    sub-float/2addr v10, v7

    invoke-static {v10}, Ljava/lang/Math;->abs(F)F

    move-result v10

    const v14, 0x3b03126f    # 0.002f

    cmpg-float v10, v10, v14

    if-gez v10, :cond_f5

    .line 3700
    :cond_ba
    move-object/from16 v0, p0

    iget v7, v0, Ldev/flexy/controlcenter/CCView;->prog:F

    .line 3706
    :goto_be
    move-object/from16 v0, p0

    iget-object v10, v0, Ldev/flexy/controlcenter/CCView;->rowX:[F

    aput v7, v10, v5

    .line 3707
    move-object/from16 v0, p0

    iget-object v14, v0, Ldev/flexy/controlcenter/CCView;->rowV:[F

    move-object/from16 v0, p0

    iget v10, v0, Ldev/flexy/controlcenter/CCView;->prog:F

    cmpl-float v10, v7, v10

    if-nez v10, :cond_ff

    move-object/from16 v0, p0

    iget v10, v0, Ldev/flexy/controlcenter/CCView;->prog:F

    const/high16 v15, 0x3f800000    # 1.0f

    cmpl-float v10, v10, v15

    if-ltz v10, :cond_ff

    const/4 v10, 0x0

    :goto_db
    aput v10, v14, v5

    .line 3708
    const/high16 v5, 0x3f800000    # 1.0f

    cmpl-float v5, v7, v5

    if-nez v5, :cond_ed

    move-object/from16 v0, p0

    iget v5, v0, Ldev/flexy/controlcenter/CCView;->prog:F

    const/high16 v7, 0x3f800000    # 1.0f

    cmpg-float v5, v5, v7

    if-gez v5, :cond_2f2

    :cond_ed
    const/4 v5, 0x0

    .line 3696
    :goto_ee
    add-int/lit8 v6, v6, 0x1

    move v11, v5

    goto :goto_99

    .line 3697
    :cond_f2
    const/16 v5, 0x8

    goto :goto_9e

    .line 3702
    :cond_f5
    move-object/from16 v0, p0

    iget v8, v0, Ldev/flexy/controlcenter/CCView;->prog:F

    sub-float/2addr v8, v7

    mul-float/2addr v8, v13

    add-float/2addr v7, v8

    .line 3703
    const/4 v9, 0x1

    .line 3704
    const/4 v8, 0x1

    goto :goto_be

    .line 3707
    :cond_ff
    move-object/from16 v0, p0

    iget v10, v0, Ldev/flexy/controlcenter/CCView;->progV:F

    goto :goto_db

    .line 3710
    :cond_104
    move-object/from16 v0, p0

    iput-boolean v8, v0, Ldev/flexy/controlcenter/CCView;->rowsCatch:Z

    .line 3751
    :goto_108
    move-object/from16 v0, p0

    iget-boolean v5, v0, Ldev/flexy/controlcenter/CCView;->tracking:Z

    move-object/from16 v0, p0

    iput-boolean v5, v0, Ldev/flexy/controlcenter/CCView;->rowsTracked:Z

    .line 3753
    move-object/from16 v0, p0

    iget v5, v0, Ldev/flexy/controlcenter/CCView;->stretch:F

    const/4 v6, 0x0

    cmpl-float v5, v5, v6

    if-nez v5, :cond_122

    move-object/from16 v0, p0

    iget v5, v0, Ldev/flexy/controlcenter/CCView;->stretchV:F

    const/4 v6, 0x0

    cmpl-float v5, v5, v6

    if-eqz v5, :cond_196

    .line 3754
    :cond_122
    const v5, 0x41490fdb    # 12.566371f (stretch spring, response 0.50s)

    .line 3755
    const v6, 0x3f333333    # 0.7f

    mul-float/2addr v6, v5

    .line 3756
    sget v7, Ldev/flexy/controlcenter/CCView;->STRETCH_DAMPED:F

    mul-float/2addr v7, v5

    .line 3757
    move-object/from16 v0, p0

    iget v8, v0, Ldev/flexy/controlcenter/CCView;->stretch:F

    .line 3758
    move-object/from16 v0, p0

    iget v10, v0, Ldev/flexy/controlcenter/CCView;->stretchV:F

    .line 3759
    neg-float v13, v6

    mul-float/2addr v13, v4

    float-to-double v14, v13

    invoke-static {v14, v15}, Ljava/lang/Math;->exp(D)D

    move-result-wide v14

    double-to-float v13, v14

    .line 3760
    mul-float v14, v7, v4

    float-to-double v14, v14

    invoke-static {v14, v15}, Ljava/lang/Math;->cos(D)D

    move-result-wide v14

    double-to-float v14, v14

    .line 3761
    mul-float/2addr v4, v7

    float-to-double v0, v4

    move-wide/from16 v16, v0

    invoke-static/range {v16 .. v17}, Ljava/lang/Math;->sin(D)D

    move-result-wide v16

    move-wide/from16 v0, v16

    double-to-float v4, v0

    .line 3762
    mul-float v15, v8, v14

    mul-float v16, v6, v8

    add-float v16, v16, v10

    div-float v16, v16, v7

    mul-float v16, v16, v4

    add-float v15, v15, v16

    mul-float/2addr v15, v13

    move-object/from16 v0, p0

    iput v15, v0, Ldev/flexy/controlcenter/CCView;->stretch:F

    .line 3763
    mul-float/2addr v14, v10

    mul-float/2addr v6, v10

    mul-float/2addr v5, v5

    mul-float/2addr v5, v8

    add-float/2addr v5, v6

    div-float/2addr v5, v7

    mul-float/2addr v4, v5

    sub-float v4, v14, v4

    mul-float/2addr v4, v13

    move-object/from16 v0, p0

    iput v4, v0, Ldev/flexy/controlcenter/CCView;->stretchV:F

    .line 3764
    move-object/from16 v0, p0

    iget v4, v0, Ldev/flexy/controlcenter/CCView;->stretch:F

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const v5, 0x399d4952    # 3.0E-4f

    cmpg-float v4, v4, v5

    if-gez v4, :cond_2e2

    move-object/from16 v0, p0

    iget v4, v0, Ldev/flexy/controlcenter/CCView;->stretchV:F

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const v5, 0x3b449ba6    # 0.003f

    cmpg-float v4, v4, v5

    if-gez v4, :cond_2e2

    .line 3765
    const/4 v4, 0x0

    move-object/from16 v0, p0

    iput v4, v0, Ldev/flexy/controlcenter/CCView;->stretch:F

    .line 3766
    const/4 v4, 0x0

    move-object/from16 v0, p0

    iput v4, v0, Ldev/flexy/controlcenter/CCView;->stretchV:F

    :cond_196
    :goto_196
    move v4, v12

    .line 3772
    :goto_197
    const/16 v5, 0x8

    if-ge v4, v5, :cond_2e6

    .line 3773
    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/CCView;->rowX:[F

    move-object/from16 v0, p0

    iget-object v6, v0, Ldev/flexy/controlcenter/CCView;->rowX:[F

    add-int/lit8 v7, v12, -0x1

    aget v6, v6, v7

    aput v6, v5, v4

    .line 3774
    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/CCView;->rowV:[F

    const/4 v6, 0x0

    aput v6, v5, v4

    .line 3772
    add-int/lit8 v4, v4, 0x1

    goto :goto_197

    .line 3712
    :cond_1b3
    const/4 v6, 0x0

    move-object/from16 v0, p0

    iput-boolean v6, v0, Ldev/flexy/controlcenter/CCView;->rowsCatch:Z

    .line 3713
    move-object/from16 v0, p0

    iget-boolean v6, v0, Ldev/flexy/controlcenter/CCView;->rowsTracked:Z

    if-eqz v6, :cond_1e3

    .line 3715
    const/4 v6, 0x0

    move-object/from16 v0, p0

    iget-object v8, v0, Ldev/flexy/controlcenter/CCView;->rowV:[F

    const/4 v10, 0x0

    aget v8, v8, v10

    invoke-static {v6, v8}, Ljava/lang/Math;->max(FF)F

    move-result v6

    const/high16 v8, 0x41d80000    # 27.0f

    mul-float/2addr v6, v8

    .line 3716
    const/high16 v8, 0x3f800000    # 1.0f

    const v10, 0x3ac49ba6    # 0.0015f

    mul-float/2addr v6, v10

    invoke-static {v8, v6}, Ljava/lang/Math;->min(FF)F

    move-result v6

    .line 3717
    move-object/from16 v0, p0

    iget v8, v0, Ldev/flexy/controlcenter/CCView;->stretchV:F

    cmpl-float v8, v6, v8

    if-lez v8, :cond_1e3

    move-object/from16 v0, p0

    iput v6, v0, Ldev/flexy/controlcenter/CCView;->stretchV:F

    .line 3719
    :cond_1e3
    const/4 v11, 0x0

    move v8, v5

    :goto_1e5
    if-gt v11, v12, :cond_2ee

    .line 3720
    if-ge v11, v12, :cond_2a6

    move v10, v11

    .line 3721
    :goto_1ea
    const/16 v5, 0x8

    if-ne v10, v5, :cond_2ab

    const/4 v5, 0x1

    move v6, v5

    .line 3722
    :goto_1f0
    if-nez v6, :cond_1f5

    const/4 v5, 0x1

    if-gt v12, v5, :cond_2af

    :cond_1f5
    const/4 v5, 0x0

    .line 3724
    :goto_1f6
    const v13, 0x40c90fdb

    .line 3725
    if-eqz v6, :cond_2b6

    const v5, 0x3ecccccd    # 0.4f

    :goto_1fe
    div-float/2addr v13, v5

    .line 3726
    if-eqz v6, :cond_2be

    const v5, 0x3f333333    # 0.7f

    :goto_204
    mul-float v14, v5, v13

    .line 3727
    if-eqz v6, :cond_2c3

    sget v5, Ldev/flexy/controlcenter/CCView;->STATUS_DAMPED:F

    :goto_20a
    mul-float v6, v13, v5

    .line 3728
    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/CCView;->rowX:[F

    aget v5, v5, v10

    sub-float v15, v5, v9

    .line 3729
    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/CCView;->rowV:[F

    aget v16, v5, v10

    .line 3730
    neg-float v5, v14

    mul-float/2addr v5, v4

    float-to-double v0, v5

    move-wide/from16 v18, v0

    invoke-static/range {v18 .. v19}, Ljava/lang/Math;->exp(D)D

    move-result-wide v18

    move-wide/from16 v0, v18

    double-to-float v0, v0

    move/from16 v17, v0

    .line 3731
    mul-float v5, v6, v4

    float-to-double v0, v5

    move-wide/from16 v18, v0

    invoke-static/range {v18 .. v19}, Ljava/lang/Math;->cos(D)D

    move-result-wide v18

    move-wide/from16 v0, v18

    double-to-float v0, v0

    move/from16 v18, v0

    .line 3732
    mul-float v5, v6, v4

    float-to-double v0, v5

    move-wide/from16 v20, v0

    invoke-static/range {v20 .. v21}, Ljava/lang/Math;->sin(D)D

    move-result-wide v20

    move-wide/from16 v0, v20

    double-to-float v0, v0

    move/from16 v19, v0

    .line 3733
    mul-float v5, v15, v18

    mul-float v20, v14, v15

    add-float v20, v20, v16

    div-float v20, v20, v6

    mul-float v20, v20, v19

    add-float v5, v5, v20

    mul-float v5, v5, v17

    add-float/2addr v5, v9

    .line 3734
    mul-float v18, v18, v16

    mul-float v14, v14, v16

    mul-float/2addr v13, v13

    mul-float/2addr v13, v15

    add-float/2addr v13, v14

    div-float v6, v13, v6

    mul-float v6, v6, v19

    sub-float v6, v18, v6

    mul-float v6, v6, v17

    .line 3735
    const/high16 v13, 0x3f800000    # 1.0f

    cmpg-float v13, v9, v13

    if-gez v13, :cond_273

    cmpl-float v13, v5, v9

    if-lez v13, :cond_273

    .line 3738
    const/4 v5, 0x0

    cmpl-float v5, v6, v5

    if-lez v5, :cond_2ec

    const/4 v6, 0x0

    move v5, v9

    .line 3740
    :cond_273
    :goto_273
    const/high16 v13, 0x3f800000    # 1.0f

    cmpl-float v13, v9, v13

    if-ltz v13, :cond_2c7

    const/high16 v13, 0x3f800000    # 1.0f

    sub-float v13, v5, v13

    invoke-static {v13}, Ljava/lang/Math;->abs(F)F

    move-result v13

    const v14, 0x3b03126f    # 0.002f

    cmpg-float v13, v13, v14

    if-gez v13, :cond_2c7

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v13

    const v14, 0x3ca3d70a    # 0.02f

    cmpg-float v13, v13, v14

    if-gez v13, :cond_2c7

    .line 3741
    const/high16 v5, 0x3f800000    # 1.0f

    .line 3742
    const/4 v6, 0x0

    .line 3747
    :cond_296
    :goto_296
    move-object/from16 v0, p0

    iget-object v13, v0, Ldev/flexy/controlcenter/CCView;->rowX:[F

    aput v5, v13, v10

    .line 3748
    move-object/from16 v0, p0

    iget-object v5, v0, Ldev/flexy/controlcenter/CCView;->rowV:[F

    aput v6, v5, v10

    .line 3719
    add-int/lit8 v11, v11, 0x1

    goto/16 :goto_1e5

    .line 3720
    :cond_2a6
    const/16 v5, 0x8

    move v10, v5

    goto/16 :goto_1ea

    .line 3721
    :cond_2ab
    const/4 v5, 0x0

    move v6, v5

    goto/16 :goto_1f0

    .line 3722
    :cond_2af
    int-to-float v5, v10

    add-int/lit8 v13, v12, -0x1

    int-to-float v13, v13

    div-float/2addr v5, v13

    goto/16 :goto_1f6

    .line 3725
    :cond_2b6
    const v14, 0x3f0f5c29    # 0.56f

    const/4 v15, 0x0

    mul-float/2addr v5, v15

    add-float/2addr v5, v14

    goto/16 :goto_1fe

    .line 3726
    :cond_2be
    const v5, 0x3f3851ec    # 0.72f

    goto/16 :goto_204

    .line 3727
    :cond_2c3
    sget v5, Ldev/flexy/controlcenter/CCView;->ROW_DAMPED:F

    goto/16 :goto_20a

    .line 3744
    :cond_2c7
    const/4 v7, 0x0

    .line 3745
    sub-float v13, v5, v9

    invoke-static {v13}, Ljava/lang/Math;->abs(F)F

    move-result v13

    const v14, 0x3a03126f    # 5.0E-4f

    cmpl-float v13, v13, v14

    if-gtz v13, :cond_2e0

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v13

    const v14, 0x3ba3d70a    # 0.005f

    cmpl-float v13, v13, v14

    if-lez v13, :cond_296

    :cond_2e0
    const/4 v8, 0x1

    goto :goto_296

    .line 3768
    :cond_2e2
    const/4 v11, 0x0

    .line 3769
    const/4 v9, 0x1

    goto/16 :goto_196

    .line 3776
    :cond_2e6
    move-object/from16 v0, p0

    iput-boolean v11, v0, Ldev/flexy/controlcenter/CCView;->rowsSettled:Z

    goto/16 :goto_5b

    :cond_2ec
    move v5, v9

    goto :goto_273

    :cond_2ee
    move v11, v7

    move v9, v8

    goto/16 :goto_108

    :cond_2f2
    move v5, v11

    goto/16 :goto_ee
.end method

.method private stepSwipe(F)Z
    .registers 6

    .prologue
    .line 6417
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->swipe:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v0, p1}, Ldev/flexy/controlcenter/Glass$Spring;->step(F)Z

    move-result v0

    .line 6418
    iget-boolean v1, p0, Ldev/flexy/controlcenter/CCView;->switchPending:Z

    if-eqz v1, :cond_2e

    if-eqz v0, :cond_21

    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->swipe:Ldev/flexy/controlcenter/Glass$Spring;

    iget v1, v1, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    const v3, 0x3f4ccccd    # 0.8f

    mul-float/2addr v2, v3

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_2e

    .line 6419
    :cond_21
    const/4 v1, 0x0

    iput-boolean v1, p0, Ldev/flexy/controlcenter/CCView;->switchPending:Z

    .line 6421
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->switchNow:Ljava/lang/Runnable;

    invoke-virtual {p0, v1}, Ldev/flexy/controlcenter/CCView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 6422
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->switchNow:Ljava/lang/Runnable;

    invoke-virtual {p0, v1}, Ldev/flexy/controlcenter/CCView;->post(Ljava/lang/Runnable;)Z

    .line 6424
    :cond_2e
    return v0
.end method

.method private swipeMove(Landroid/view/MotionEvent;F)V
    .registers 7

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 6363
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->swipeTaken:Z

    if-eqz v0, :cond_7

    .line 6378
    :goto_6
    return-void

    .line 6364
    :cond_7
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->swipeAsked:Z

    if-eqz v0, :cond_29

    iget v0, p0, Ldev/flexy/controlcenter/CCView;->fwdX:F

    iget v1, p0, Ldev/flexy/controlcenter/CCView;->fwdY:F

    invoke-static {p1, v0, v1}, Ldev/flexy/controlcenter/PanelSwitch;->intercept(Landroid/view/MotionEvent;FF)Z

    move-result v0

    if-eqz v0, :cond_29

    .line 6365
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->swipeAsked:Z

    .line 6366
    iput-boolean v3, p0, Ldev/flexy/controlcenter/CCView;->swipeTaken:Z

    .line 6367
    iput-boolean v3, p0, Ldev/flexy/controlcenter/CCView;->fwd:Z

    .line 6369
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->swipe:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v0, v2}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 6370
    const/4 v0, 0x2

    invoke-direct {p0, p1, v0}, Ldev/flexy/controlcenter/CCView;->forward(Landroid/view/MotionEvent;I)V

    .line 6371
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    goto :goto_6

    .line 6374
    :cond_29
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->swipeSign:F

    mul-float/2addr v0, p2

    .line 6375
    cmpl-float v1, v0, v2

    if-ltz v1, :cond_3c

    .line 6376
    :goto_30
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->swipe:Ldev/flexy/controlcenter/Glass$Spring;

    iget v2, p0, Ldev/flexy/controlcenter/CCView;->swipeSign:F

    mul-float/2addr v0, v2

    invoke-virtual {v1, v0}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 6377
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    goto :goto_6

    .line 6375
    :cond_3c
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const v2, 0x3dcccccd    # 0.1f

    mul-float/2addr v1, v2

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Glass;->rubberBand(FF)F

    move-result v0

    goto :goto_30
.end method

.method private switchToNotifications()V
    .registers 5

    .prologue
    .line 6429
    :try_start_0
    invoke-static {}, Ldev/flexy/controlcenter/PanelSwitch;->jump()Z

    move-result v0

    if-eqz v0, :cond_19

    .line 6432
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->swipeBack:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/CCView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 6433
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->swipeBack:Ljava/lang/Runnable;

    const-wide/16 v2, 0x1f4

    invoke-virtual {p0, v0, v2, v3}, Ldev/flexy/controlcenter/CCView;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_12
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_12} :catch_13

    .line 6441
    :goto_12
    return-void

    .line 6436
    :catch_13
    move-exception v0

    .line 6437
    const-string v1, "panel switch"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 6440
    :cond_19
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->swipeBack:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_12
.end method

.method private topOverlaps(Ldev/flexy/controlcenter/CCView$JoinGroup;)Z
    .registers 9

    .prologue
    const/4 v1, 0x0

    .line 4992
    iget-object v0, p1, Ldev/flexy/controlcenter/CCView$JoinGroup;->members:[Ldev/flexy/controlcenter/Module;

    iget v2, p1, Ldev/flexy/controlcenter/CCView$JoinGroup;->top:I

    aget-object v0, v0, v2

    iget-object v2, v0, Ldev/flexy/controlcenter/Module;->joinRect:Landroid/graphics/RectF;

    .line 4993
    const v0, 0x3d656042    # 0.056f

    iget v3, p1, Ldev/flexy/controlcenter/CCView$JoinGroup;->kMax:F

    mul-float/2addr v0, v3

    const/high16 v3, 0x40400000    # 3.0f

    add-float/2addr v3, v0

    move v0, v1

    .line 4994
    :goto_13
    iget v4, p1, Ldev/flexy/controlcenter/CCView$JoinGroup;->n:I

    if-ge v0, v4, :cond_49

    .line 4995
    iget v4, p1, Ldev/flexy/controlcenter/CCView$JoinGroup;->top:I

    if-ne v0, v4, :cond_1e

    .line 4994
    :cond_1b
    add-int/lit8 v0, v0, 0x1

    goto :goto_13

    .line 4996
    :cond_1e
    iget-object v4, p1, Ldev/flexy/controlcenter/CCView$JoinGroup;->members:[Ldev/flexy/controlcenter/Module;

    aget-object v4, v4, v0

    iget-object v4, v4, Ldev/flexy/controlcenter/Module;->joinRect:Landroid/graphics/RectF;

    .line 4997
    iget v5, v2, Landroid/graphics/RectF;->left:F

    sub-float/2addr v5, v3

    iget v6, v4, Landroid/graphics/RectF;->right:F

    cmpg-float v5, v5, v6

    if-gez v5, :cond_1b

    iget v5, v4, Landroid/graphics/RectF;->left:F

    iget v6, v2, Landroid/graphics/RectF;->right:F

    add-float/2addr v6, v3

    cmpg-float v5, v5, v6

    if-gez v5, :cond_1b

    iget v5, v2, Landroid/graphics/RectF;->top:F

    sub-float/2addr v5, v3

    iget v6, v4, Landroid/graphics/RectF;->bottom:F

    cmpg-float v5, v5, v6

    if-gez v5, :cond_1b

    iget v4, v4, Landroid/graphics/RectF;->top:F

    iget v5, v2, Landroid/graphics/RectF;->bottom:F

    add-float/2addr v5, v3

    cmpg-float v4, v4, v5

    if-gez v4, :cond_1b

    .line 4999
    const/4 v1, 0x1

    .line 5002
    :cond_49
    return v1
.end method

.method private touch(Landroid/view/MotionEvent;)Z
    .registers 16

    .prologue
    const/4 v9, 0x2

    const/4 v7, 0x1

    const/4 v0, 0x0

    .line 6026
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v8

    .line 6027
    if-nez v8, :cond_55

    .line 6028
    invoke-direct {p0, v7}, Ldev/flexy/controlcenter/CCView;->endGesture(Z)V

    .line 6030
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->endForward()V

    .line 6032
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->shown()Z

    move-result v1

    if-eqz v1, :cond_1d

    iget v1, p0, Ldev/flexy/controlcenter/CCView;->moduleAlpha:F

    const/high16 v2, 0x3f000000    # 0.5f

    cmpg-float v1, v1, v2

    if-gez v1, :cond_1f

    :cond_1d
    move v7, v0

    .line 6107
    :cond_1e
    :goto_1e
    return v7

    .line 6033
    :cond_1f
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    .line 6034
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    .line 6035
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v3

    iput v3, p0, Ldev/flexy/controlcenter/CCView;->activeId:I

    .line 6036
    iput v1, p0, Ldev/flexy/controlcenter/CCView;->downX:F

    .line 6037
    iput v2, p0, Ldev/flexy/controlcenter/CCView;->downY:F

    .line 6038
    iput v1, p0, Ldev/flexy/controlcenter/CCView;->lastX:F

    .line 6039
    iput v2, p0, Ldev/flexy/controlcenter/CCView;->lastY:F

    .line 6040
    iput-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->moved:Z

    .line 6041
    iput-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->longDone:Z

    .line 6042
    iput-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->dragging:Z

    .line 6043
    iput-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->noDrag:Z

    .line 6044
    iput-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->paging:Z

    .line 6045
    iput-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->closing:Z

    .line 6046
    iput-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->handover:Z

    .line 6047
    iput-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->armed:Z

    .line 6048
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v0

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->velocity:Landroid/view/VelocityTracker;

    .line 6049
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 6050
    invoke-direct {p0, p1, v1, v2}, Ldev/flexy/controlcenter/CCView;->down(Landroid/view/MotionEvent;FF)Z

    move-result v7

    goto :goto_1e

    .line 6052
    :cond_55
    const/4 v1, 0x6

    if-ne v8, v1, :cond_dd

    .line 6053
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v1

    .line 6054
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v2

    iget v3, p0, Ldev/flexy/controlcenter/CCView;->activeId:I

    if-ne v2, v3, :cond_ac

    .line 6055
    if-nez v1, :cond_67

    move v0, v7

    .line 6056
    :cond_67
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v1

    if-ge v0, v1, :cond_a3

    .line 6057
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v1

    .line 6058
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result v2

    .line 6060
    iget v3, p0, Ldev/flexy/controlcenter/CCView;->downX:F

    iget v4, p0, Ldev/flexy/controlcenter/CCView;->lastX:F

    sub-float v4, v1, v4

    add-float/2addr v3, v4

    iput v3, p0, Ldev/flexy/controlcenter/CCView;->downX:F

    .line 6061
    iget v3, p0, Ldev/flexy/controlcenter/CCView;->downY:F

    iget v4, p0, Ldev/flexy/controlcenter/CCView;->lastY:F

    sub-float v4, v2, v4

    add-float/2addr v3, v4

    iput v3, p0, Ldev/flexy/controlcenter/CCView;->downY:F

    .line 6062
    iget v3, p0, Ldev/flexy/controlcenter/CCView;->lpX:F

    iget v4, p0, Ldev/flexy/controlcenter/CCView;->lastX:F

    sub-float v4, v1, v4

    add-float/2addr v3, v4

    iput v3, p0, Ldev/flexy/controlcenter/CCView;->lpX:F

    .line 6063
    iget v3, p0, Ldev/flexy/controlcenter/CCView;->lpY:F

    iget v4, p0, Ldev/flexy/controlcenter/CCView;->lastY:F

    sub-float v4, v2, v4

    add-float/2addr v3, v4

    iput v3, p0, Ldev/flexy/controlcenter/CCView;->lpY:F

    .line 6064
    iput v1, p0, Ldev/flexy/controlcenter/CCView;->lastX:F

    .line 6065
    iput v2, p0, Ldev/flexy/controlcenter/CCView;->lastY:F

    .line 6066
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->activeId:I

    .line 6068
    :cond_a3
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->velocity:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_ac

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->clear()V

    .line 6070
    :cond_ac
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->velocity:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_b5

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 6071
    :cond_b5
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->target:I

    if-ne v0, v7, :cond_d0

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->tPanel:Ldev/flexy/controlcenter/Panel;

    if-eqz v0, :cond_d0

    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->handover:Z

    if-eqz v0, :cond_c5

    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->armed:Z

    if-eqz v0, :cond_d0

    .line 6072
    :cond_c5
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->tPanel:Ldev/flexy/controlcenter/Panel;

    iget v1, p0, Ldev/flexy/controlcenter/CCView;->lastX:F

    iget v2, p0, Ldev/flexy/controlcenter/CCView;->lastY:F

    invoke-virtual {v0, p0, p1, v1, v2}, Ldev/flexy/controlcenter/Panel;->onTouch(Ldev/flexy/controlcenter/CCView;Landroid/view/MotionEvent;FF)V

    goto/16 :goto_1e

    .line 6073
    :cond_d0
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->target:I

    if-ne v0, v9, :cond_1e

    .line 6074
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->lastX:F

    iget v1, p0, Ldev/flexy/controlcenter/CCView;->lastY:F

    invoke-static {p0, p1, v0, v1}, Ldev/flexy/controlcenter/FeatureEdit;->onTouch(Ldev/flexy/controlcenter/CCView;Landroid/view/MotionEvent;FF)Z

    goto/16 :goto_1e

    .line 6078
    :cond_dd
    iget v1, p0, Ldev/flexy/controlcenter/CCView;->activeId:I

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v1

    .line 6079
    if-gez v1, :cond_e6

    move v1, v0

    .line 6080
    :cond_e6
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result v2

    .line 6081
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result v3

    .line 6082
    iput v2, p0, Ldev/flexy/controlcenter/CCView;->lastX:F

    .line 6083
    iput v3, p0, Ldev/flexy/controlcenter/CCView;->lastY:F

    .line 6084
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->velocity:Landroid/view/VelocityTracker;

    if-eqz v1, :cond_fb

    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->velocity:Landroid/view/VelocityTracker;

    invoke-virtual {v1, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 6085
    :cond_fb
    iget v1, p0, Ldev/flexy/controlcenter/CCView;->downX:F

    sub-float v4, v2, v1

    .line 6086
    iget v1, p0, Ldev/flexy/controlcenter/CCView;->downY:F

    sub-float v5, v3, v1

    .line 6087
    float-to-double v10, v4

    float-to-double v12, v5

    invoke-static {v10, v11, v12, v13}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v10

    iget v1, p0, Ldev/flexy/controlcenter/CCView;->touchSlop:I

    int-to-double v12, v1

    cmpl-double v1, v10, v12

    if-lez v1, :cond_132

    move v6, v7

    .line 6090
    :goto_111
    iget-boolean v1, p0, Ldev/flexy/controlcenter/CCView;->fwd:Z

    if-eqz v1, :cond_118

    invoke-direct {p0, p1, v8}, Ldev/flexy/controlcenter/CCView;->forward(Landroid/view/MotionEvent;I)V

    .line 6091
    :cond_118
    packed-switch v8, :pswitch_data_14e

    .line 6102
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->target:I

    if-ne v0, v7, :cond_145

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->tPanel:Ldev/flexy/controlcenter/Panel;

    if-eqz v0, :cond_145

    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->handover:Z

    if-eqz v0, :cond_12b

    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->armed:Z

    if-eqz v0, :cond_145

    .line 6103
    :cond_12b
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->tPanel:Ldev/flexy/controlcenter/Panel;

    invoke-virtual {v0, p0, p1, v2, v3}, Ldev/flexy/controlcenter/Panel;->onTouch(Ldev/flexy/controlcenter/CCView;Landroid/view/MotionEvent;FF)V

    goto/16 :goto_1e

    :cond_132
    move v6, v0

    .line 6087
    goto :goto_111

    :pswitch_134
    move-object v0, p0

    move-object v1, p1

    .line 6093
    invoke-direct/range {v0 .. v6}, Ldev/flexy/controlcenter/CCView;->move(Landroid/view/MotionEvent;FFFFZ)V

    goto/16 :goto_1e

    .line 6096
    :pswitch_13b
    invoke-direct {p0, p1, v2, v3, v0}, Ldev/flexy/controlcenter/CCView;->up(Landroid/view/MotionEvent;FFZ)V

    goto/16 :goto_1e

    .line 6099
    :pswitch_140
    invoke-direct {p0, p1, v2, v3, v7}, Ldev/flexy/controlcenter/CCView;->up(Landroid/view/MotionEvent;FFZ)V

    goto/16 :goto_1e

    .line 6104
    :cond_145
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->target:I

    if-ne v0, v9, :cond_1e

    .line 6105
    invoke-static {p0, p1, v2, v3}, Ldev/flexy/controlcenter/FeatureEdit;->onTouch(Ldev/flexy/controlcenter/CCView;Landroid/view/MotionEvent;FF)Z

    goto/16 :goto_1e

    .line 6091
    :pswitch_data_14e
    .packed-switch 0x1
        :pswitch_13b
        :pswitch_134
        :pswitch_140
    .end packed-switch
.end method

.method private trackPull(FF)V
    .registers 9

    .prologue
    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    .line 1732
    cmpl-float v0, p2, p1

    if-nez v0, :cond_8

    .line 1744
    :cond_7
    :goto_7
    return-void

    .line 1733
    :cond_8
    cmpg-float v0, p1, v4

    if-gtz v0, :cond_10

    cmpl-float v0, p2, v4

    if-gtz v0, :cond_18

    :cond_10
    cmpl-float v0, p1, v5

    if-ltz v0, :cond_2c

    cmpg-float v0, p2, v5

    if-gez v0, :cond_2c

    .line 1734
    :cond_18
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iput-wide v0, p0, Ldev/flexy/controlcenter/CCView;->pullFromNs:J

    .line 1735
    cmpg-float v0, p1, v4

    if-gtz v0, :cond_5c

    const/4 v0, 0x1

    :goto_23
    iput v0, p0, Ldev/flexy/controlcenter/CCView;->pullDir:I

    .line 1736
    const/4 v0, 0x0

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->pullUpdates:I

    .line 1737
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Ldev/flexy/controlcenter/CCView;->pullMs:J

    .line 1739
    :cond_2c
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->pullUpdates:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->pullUpdates:I

    .line 1740
    iget-wide v0, p0, Ldev/flexy/controlcenter/CCView;->pullMs:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gez v0, :cond_7

    iget v0, p0, Ldev/flexy/controlcenter/CCView;->pullDir:I

    if-lez v0, :cond_42

    cmpl-float v0, p2, v5

    if-gez v0, :cond_4a

    :cond_42
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->pullDir:I

    if-gez v0, :cond_7

    cmpg-float v0, p2, v4

    if-gtz v0, :cond_7

    .line 1741
    :cond_4a
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iget-wide v2, p0, Ldev/flexy/controlcenter/CCView;->pullFromNs:J

    sub-long/2addr v0, v2

    const-wide/32 v2, 0xf4240

    div-long/2addr v0, v2

    iput-wide v0, p0, Ldev/flexy/controlcenter/CCView;->pullMs:J

    .line 1742
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->tracking:Z

    iput-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->pullFinger:Z

    goto :goto_7

    .line 1735
    :cond_5c
    const/4 v0, -0x1

    goto :goto_23
.end method

.method private turnPending()Z
    .registers 5

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 1484
    :try_start_2
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    .line 1485
    if-nez v2, :cond_d

    .line 1491
    :cond_c
    :goto_c
    return v1

    .line 1486
    :cond_d
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    iget v2, v2, Landroid/content/res/Configuration;->orientation:I

    .line 1487
    const/4 v3, 0x2

    if-ne v2, v3, :cond_22

    iget-boolean v2, p0, Ldev/flexy/controlcenter/CCView;->landscape:Z

    if-nez v2, :cond_20

    :goto_1e
    move v1, v0

    goto :goto_c

    :cond_20
    move v0, v1

    goto :goto_1e

    .line 1488
    :cond_22
    if-ne v2, v0, :cond_c

    iget-boolean v1, p0, Ldev/flexy/controlcenter/CCView;->landscape:Z
    :try_end_26
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_26} :catch_27

    goto :goto_c

    .line 1489
    :catch_27
    move-exception v0

    goto :goto_c
.end method

.method private ufFind(I)I
    .registers 5

    .prologue
    .line 4744
    :goto_0
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->ufParent:[I

    aget v0, v0, p1

    if-eq v0, p1, :cond_17

    .line 4745
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->ufParent:[I

    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->ufParent:[I

    iget-object v2, p0, Ldev/flexy/controlcenter/CCView;->ufParent:[I

    aget v2, v2, p1

    aget v1, v1, v2

    aput v1, v0, p1

    .line 4746
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->ufParent:[I

    aget p1, v0, p1

    goto :goto_0

    .line 4748
    :cond_17
    return p1
.end method

.method private up(Landroid/view/MotionEvent;FFZ)V
    .registers 9

    .prologue
    .line 6608
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->longPress:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/CCView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 6610
    :try_start_5
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->target:I
    :try_end_7
    .catchall {:try_start_5 .. :try_end_7} :catchall_23

    packed-switch v0, :pswitch_data_c0

    .line 6666
    :cond_a
    :goto_a
    :pswitch_a
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->clearGesture()V

    .line 6667
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    .line 6669
    return-void

    .line 6613
    :pswitch_11
    :try_start_11
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->tPanel:Ldev/flexy/controlcenter/Panel;

    if-eqz v0, :cond_a

    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->handover:Z

    if-eqz v0, :cond_1d

    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->armed:Z

    if-eqz v0, :cond_a

    :cond_1d
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->tPanel:Ldev/flexy/controlcenter/Panel;

    invoke-virtual {v0, p0, p1, p2, p3}, Ldev/flexy/controlcenter/Panel;->onTouch(Ldev/flexy/controlcenter/CCView;Landroid/view/MotionEvent;FF)V
    :try_end_22
    .catchall {:try_start_11 .. :try_end_22} :catchall_23

    goto :goto_a

    .line 6666
    :catchall_23
    move-exception v0

    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->clearGesture()V

    .line 6667
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    .line 6668
    throw v0

    .line 6616
    :pswitch_2b
    :try_start_2b
    invoke-static {p0, p1, p2, p3}, Ldev/flexy/controlcenter/FeatureEdit;->onTouch(Ldev/flexy/controlcenter/CCView;Landroid/view/MotionEvent;FF)Z

    goto :goto_a

    .line 6619
    :pswitch_2f
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->tModule:Ldev/flexy/controlcenter/Module;

    .line 6620
    if-eqz v0, :cond_a

    .line 6621
    iget-boolean v1, p0, Ldev/flexy/controlcenter/CCView;->paging:Z

    if-eqz v1, :cond_3e

    .line 6622
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->settlePages()V

    .line 6628
    :cond_3a
    :goto_3a
    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/CCView;->release(Ldev/flexy/controlcenter/Module;)V

    goto :goto_a

    .line 6623
    :cond_3e
    iget-boolean v1, p0, Ldev/flexy/controlcenter/CCView;->dragging:Z

    if-eqz v1, :cond_46

    .line 6624
    invoke-virtual {v0, p0, p4}, Ldev/flexy/controlcenter/Module;->onDragEnd(Ldev/flexy/controlcenter/CCView;Z)V

    goto :goto_3a

    .line 6625
    :cond_46
    if-nez p4, :cond_3a

    iget-boolean v1, p0, Ldev/flexy/controlcenter/CCView;->moved:Z

    if-nez v1, :cond_3a

    iget-boolean v1, p0, Ldev/flexy/controlcenter/CCView;->longDone:Z

    if-nez v1, :cond_3a

    .line 6626
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->tPart:Ljava/lang/String;

    invoke-virtual {v0, p0, v1}, Ldev/flexy/controlcenter/Module;->onTap(Ldev/flexy/controlcenter/CCView;Ljava/lang/String;)V

    goto :goto_3a

    .line 6632
    :pswitch_56
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->paging:Z

    if-eqz v0, :cond_5e

    .line 6633
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->settlePages()V

    goto :goto_a

    .line 6634
    :cond_5e
    if-nez p4, :cond_a

    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->moved:Z

    if-nez v0, :cond_a

    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->longDone:Z

    if-nez v0, :cond_a

    .line 6635
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->editing:Z

    if-eqz v0, :cond_70

    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->landscape:Z

    if-eqz v0, :cond_74

    .line 6637
    :cond_70
    invoke-static {}, Ldev/flexy/controlcenter/Launch;->collapse()V
    :try_end_73
    .catchall {:try_start_2b .. :try_end_73} :catchall_23

    goto :goto_a

    .line 6641
    :cond_74
    :try_start_74
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getDownTime()J

    move-result-wide v2

    sub-long/2addr v0, v2

    invoke-static {p0, v0, v1}, Ldev/flexy/controlcenter/FeatureEdit;->onEmptyTap(Ldev/flexy/controlcenter/CCView;J)V
    :try_end_80
    .catch Ljava/lang/Throwable; {:try_start_74 .. :try_end_80} :catch_81
    .catchall {:try_start_74 .. :try_end_80} :catchall_23

    goto :goto_a

    .line 6642
    :catch_81
    move-exception v0

    .line 6643
    :try_start_82
    const-string v1, "edit empty tap"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Features;->failed(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_a

    .line 6649
    :pswitch_88
    invoke-direct {p0, p1, p2, p4}, Ldev/flexy/controlcenter/CCView;->endSwipe(Landroid/view/MotionEvent;FZ)V

    goto/16 :goto_a

    .line 6652
    :pswitch_8d
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->tPower:Z

    if-eqz v0, :cond_b5

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->powerPress:Ldev/flexy/controlcenter/Glass$Press;

    :goto_93
    invoke-virtual {v0}, Ldev/flexy/controlcenter/Glass$Press;->up()V

    .line 6653
    if-nez p4, :cond_a

    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->moved:Z

    if-nez v0, :cond_a

    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->longDone:Z
    :try_end_9e
    .catchall {:try_start_82 .. :try_end_9e} :catchall_23

    if-nez v0, :cond_a

    .line 6655
    :try_start_a0
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->tPower:Z

    if-eqz v0, :cond_b8

    invoke-static {p0}, Ldev/flexy/controlcenter/FeatureLaunchers;->onPowerTap(Ldev/flexy/controlcenter/CCView;)V
    :try_end_a7
    .catch Ljava/lang/Throwable; {:try_start_a0 .. :try_end_a7} :catch_a9
    .catchall {:try_start_a0 .. :try_end_a7} :catchall_23

    goto/16 :goto_a

    .line 6657
    :catch_a9
    move-exception v0

    .line 6658
    :try_start_aa
    iget-boolean v1, p0, Ldev/flexy/controlcenter/CCView;->tPower:Z

    if-eqz v1, :cond_bd

    const-string v1, "power tap"

    :goto_b0
    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Features;->failed(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto/16 :goto_a

    .line 6652
    :cond_b5
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->plusPress:Ldev/flexy/controlcenter/Glass$Press;
    :try_end_b7
    .catchall {:try_start_aa .. :try_end_b7} :catchall_23

    goto :goto_93

    .line 6656
    :cond_b8
    :try_start_b8
    invoke-static {p0}, Ldev/flexy/controlcenter/FeatureEdit;->onPlus(Ldev/flexy/controlcenter/CCView;)V
    :try_end_bb
    .catch Ljava/lang/Throwable; {:try_start_b8 .. :try_end_bb} :catch_a9
    .catchall {:try_start_b8 .. :try_end_bb} :catchall_23

    goto/16 :goto_a

    .line 6658
    :cond_bd
    :try_start_bd
    const-string v1, "plus tap"
    :try_end_bf
    .catchall {:try_start_bd .. :try_end_bf} :catchall_23

    goto :goto_b0

    .line 6610
    :pswitch_data_c0
    .packed-switch 0x1
        :pswitch_11
        :pswitch_2b
        :pswitch_2f
        :pswitch_56
        :pswitch_8d
        :pswitch_a
        :pswitch_a
        :pswitch_88
    .end packed-switch
.end method

.method private updateEdge(ZF)V
    .registers 9

    .prologue
    const/4 v2, 0x1

    const/4 v0, 0x0

    .line 3530
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    if-nez v1, :cond_7

    .line 3548
    :cond_6
    :goto_6
    return-void

    .line 3531
    :cond_7
    iget v1, p0, Ldev/flexy/controlcenter/CCView;->bdMode:I

    if-nez v1, :cond_6c

    sget-boolean v1, Ldev/flexy/controlcenter/CCView;->edgeRefract:Z

    if-eqz v1, :cond_6c

    .line 3533
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    invoke-virtual {v1}, Ldev/flexy/controlcenter/Glass;->hasEdgeBackdrop()Z

    move-result v1

    if-eqz v1, :cond_2e

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getDisplay()Landroid/view/Display;

    move-result-object v1

    if-eqz v1, :cond_2e

    .line 3534
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Display;->getRotation()I

    move-result v1

    iget v3, p0, Ldev/flexy/controlcenter/CCView;->edgeCapRot:I

    if-eq v1, v3, :cond_2e

    .line 3535
    const-string v1, "rotated"

    invoke-direct {p0, v1}, Ldev/flexy/controlcenter/CCView;->dropEdge(Ljava/lang/String;)V

    .line 3537
    :cond_2e
    if-eqz p1, :cond_6a

    const v1, 0x3b03126f    # 0.002f

    cmpg-float v1, p2, v1

    if-gez v1, :cond_6a

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->shown()Z

    move-result v1

    if-eqz v1, :cond_6a

    invoke-static {}, Ldev/flexy/controlcenter/CCView;->inMotion()Z

    move-result v1

    if-nez v1, :cond_6a

    move v1, v2

    .line 3538
    :goto_44
    if-eqz v1, :cond_58

    iget-boolean v3, p0, Ldev/flexy/controlcenter/CCView;->edgeArmed:Z

    if-nez v3, :cond_58

    .line 3539
    iput-boolean v2, p0, Ldev/flexy/controlcenter/CCView;->edgeArmed:Z

    .line 3540
    iget-object v2, p0, Ldev/flexy/controlcenter/CCView;->edgeCapture:Ljava/lang/Runnable;

    invoke-virtual {p0, v2}, Ldev/flexy/controlcenter/CCView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 3541
    iget-object v2, p0, Ldev/flexy/controlcenter/CCView;->edgeCapture:Ljava/lang/Runnable;

    const-wide/16 v4, 0x96

    invoke-virtual {p0, v2, v4, v5}, Ldev/flexy/controlcenter/CCView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 3543
    :cond_58
    iget-object v2, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    if-eqz v1, :cond_66

    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    invoke-virtual {v1}, Ldev/flexy/controlcenter/Glass;->hasEdgeBackdrop()Z

    move-result v1

    if-eqz v1, :cond_66

    const/high16 v0, 0x3f800000    # 1.0f

    :cond_66
    invoke-virtual {v2, v0}, Ldev/flexy/controlcenter/Glass;->setEdgeStrength(F)V

    goto :goto_6

    .line 3537
    :cond_6a
    const/4 v1, 0x0

    goto :goto_44

    .line 3545
    :cond_6c
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    invoke-virtual {v1, v0}, Ldev/flexy/controlcenter/Glass;->setEdgeStrength(F)V

    .line 3546
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->edgeArmed:Z

    if-nez v0, :cond_7d

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/Glass;->hasEdgeBackdrop()Z

    move-result v0

    if-eqz v0, :cond_6

    :cond_7d
    const-string v0, "not system / off"

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/CCView;->dropEdge(Ljava/lang/String;)V

    goto :goto_6
.end method

.method private warmGlass()V
    .registers 5

    .prologue
    .line 1356
    :try_start_0
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->glassTarget:I

    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->glassNeed()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 1357
    iget v1, p0, Ldev/flexy/controlcenter/CCView;->glassTarget:I

    if-gt v0, v1, :cond_f

    .line 1366
    :cond_e
    :goto_e
    return-void

    .line 1358
    :cond_f
    iput v0, p0, Ldev/flexy/controlcenter/CCView;->glassTarget:I

    .line 1359
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_e

    .line 1360
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->prewarm:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/CCView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 1361
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->prewarm:Ljava/lang/Runnable;

    const-wide/16 v2, 0x10

    invoke-virtual {p0, v0, v2, v3}, Ldev/flexy/controlcenter/CCView;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_23
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_23} :catch_24

    goto :goto_e

    .line 1363
    :catch_24
    move-exception v0

    .line 1364
    const-string v1, "glass warm"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_e
.end method

.method private wrapLayout(Ljava/lang/CharSequence;IIFLandroid/text/TextPaint;)Ldev/flexy/controlcenter/CCView$Wrap;
    .registers 15

    .prologue
    const/4 v8, 0x2

    const/4 v0, 0x0

    .line 5789
    invoke-virtual {p5}, Landroid/text/TextPaint;->getTextSize()F

    move-result v3

    .line 5790
    invoke-virtual {p5}, Landroid/text/TextPaint;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v4

    .line 5791
    iget-object v5, p0, Ldev/flexy/controlcenter/CCView;->wraps:[Ldev/flexy/controlcenter/CCView$Wrap;

    array-length v6, v5

    move v2, v0

    :goto_e
    if-ge v2, v6, :cond_3a

    aget-object v1, v5, v2

    .line 5792
    if-eqz v1, :cond_36

    iget v7, v1, Ldev/flexy/controlcenter/CCView$Wrap;->maxWidth:I

    if-ne v7, p2, :cond_36

    iget v7, v1, Ldev/flexy/controlcenter/CCView$Wrap;->sizePx:F

    cmpl-float v7, v7, v3

    if-nez v7, :cond_36

    iget v7, v1, Ldev/flexy/controlcenter/CCView$Wrap;->weight:I

    if-ne v7, p3, :cond_36

    iget v7, v1, Ldev/flexy/controlcenter/CCView$Wrap;->pitchPx:F

    cmpl-float v7, v7, p4

    if-nez v7, :cond_36

    iget-object v7, v1, Ldev/flexy/controlcenter/CCView$Wrap;->face:Landroid/graphics/Typeface;

    if-ne v7, v4, :cond_36

    iget-object v7, v1, Ldev/flexy/controlcenter/CCView$Wrap;->text:Ljava/lang/String;

    .line 5794
    invoke-static {v7, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_36

    move-object v0, v1

    .line 5824
    :goto_35
    return-object v0

    .line 5791
    :cond_36
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_e

    .line 5798
    :cond_3a
    new-instance v2, Ldev/flexy/controlcenter/CCView$Wrap;

    const/4 v1, 0x0

    invoke-direct {v2, v1}, Ldev/flexy/controlcenter/CCView$Wrap;-><init>(Ldev/flexy/controlcenter/CCView$1;)V

    .line 5799
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v2, Ldev/flexy/controlcenter/CCView$Wrap;->text:Ljava/lang/String;

    .line 5800
    iput p2, v2, Ldev/flexy/controlcenter/CCView$Wrap;->maxWidth:I

    .line 5801
    iput v3, v2, Ldev/flexy/controlcenter/CCView$Wrap;->sizePx:F

    .line 5802
    iput p3, v2, Ldev/flexy/controlcenter/CCView$Wrap;->weight:I

    .line 5803
    iput p4, v2, Ldev/flexy/controlcenter/CCView$Wrap;->pitchPx:F

    .line 5804
    iput-object v4, v2, Ldev/flexy/controlcenter/CCView$Wrap;->face:Landroid/graphics/Typeface;

    .line 5805
    new-instance v1, Landroid/text/TextPaint;

    invoke-direct {v1, p5}, Landroid/text/TextPaint;-><init>(Landroid/graphics/Paint;)V

    .line 5806
    iget-object v3, p0, Ldev/flexy/controlcenter/CCView;->wrapFm:Landroid/graphics/Paint$FontMetrics;

    invoke-virtual {v1, v3}, Landroid/text/TextPaint;->getFontMetrics(Landroid/graphics/Paint$FontMetrics;)F

    .line 5807
    iget-object v3, v2, Ldev/flexy/controlcenter/CCView$Wrap;->text:Ljava/lang/String;

    iget-object v4, v2, Ldev/flexy/controlcenter/CCView$Wrap;->text:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v5, 0x1

    .line 5808
    invoke-static {v5, p2}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 5807
    invoke-static {v3, v0, v4, v1, v5}, Landroid/text/StaticLayout$Builder;->obtain(Ljava/lang/CharSequence;IILandroid/text/TextPaint;I)Landroid/text/StaticLayout$Builder;

    move-result-object v1

    iget-object v3, v2, Ldev/flexy/controlcenter/CCView$Wrap;->text:Ljava/lang/String;

    .line 5809
    invoke-static {v3}, Ldev/flexy/controlcenter/CCView;->leftAligned(Ljava/lang/CharSequence;)Landroid/text/Layout$Alignment;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/text/StaticLayout$Builder;->setAlignment(Landroid/text/Layout$Alignment;)Landroid/text/StaticLayout$Builder;

    move-result-object v1

    .line 5810
    invoke-virtual {v1, v8}, Landroid/text/StaticLayout$Builder;->setMaxLines(I)Landroid/text/StaticLayout$Builder;

    move-result-object v1

    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    .line 5811
    invoke-virtual {v1, v3}, Landroid/text/StaticLayout$Builder;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)Landroid/text/StaticLayout$Builder;

    move-result-object v1

    .line 5812
    invoke-virtual {v1, v8}, Landroid/text/StaticLayout$Builder;->setBreakStrategy(I)Landroid/text/StaticLayout$Builder;

    move-result-object v1

    .line 5813
    invoke-virtual {v1, v8}, Landroid/text/StaticLayout$Builder;->setHyphenationFrequency(I)Landroid/text/StaticLayout$Builder;

    move-result-object v1

    .line 5814
    invoke-virtual {v1, v0}, Landroid/text/StaticLayout$Builder;->setIncludePad(Z)Landroid/text/StaticLayout$Builder;

    move-result-object v1

    iget-object v3, p0, Ldev/flexy/controlcenter/CCView;->wrapFm:Landroid/graphics/Paint$FontMetrics;

    iget v3, v3, Landroid/graphics/Paint$FontMetrics;->descent:F

    iget-object v4, p0, Ldev/flexy/controlcenter/CCView;->wrapFm:Landroid/graphics/Paint$FontMetrics;

    iget v4, v4, Landroid/graphics/Paint$FontMetrics;->ascent:F

    sub-float/2addr v3, v4

    sub-float v3, p4, v3

    const/high16 v4, 0x3f800000    # 1.0f

    .line 5815
    invoke-virtual {v1, v3, v4}, Landroid/text/StaticLayout$Builder;->setLineSpacing(FF)Landroid/text/StaticLayout$Builder;

    move-result-object v1

    .line 5816
    invoke-virtual {v1}, Landroid/text/StaticLayout$Builder;->build()Landroid/text/StaticLayout;

    move-result-object v1

    iput-object v1, v2, Ldev/flexy/controlcenter/CCView$Wrap;->layout:Landroid/text/StaticLayout;

    .line 5817
    const/4 v1, 0x0

    .line 5818
    :goto_a3
    iget-object v3, v2, Ldev/flexy/controlcenter/CCView$Wrap;->layout:Landroid/text/StaticLayout;

    invoke-virtual {v3}, Landroid/text/StaticLayout;->getLineCount()I

    move-result v3

    if-ge v0, v3, :cond_b8

    .line 5819
    iget-object v3, v2, Ldev/flexy/controlcenter/CCView$Wrap;->layout:Landroid/text/StaticLayout;

    invoke-virtual {v3, v0}, Landroid/text/StaticLayout;->getLineWidth(I)F

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 5818
    add-int/lit8 v0, v0, 0x1

    goto :goto_a3

    .line 5821
    :cond_b8
    iput v1, v2, Ldev/flexy/controlcenter/CCView$Wrap;->maxLine:F

    .line 5822
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->wraps:[Ldev/flexy/controlcenter/CCView$Wrap;

    iget v1, p0, Ldev/flexy/controlcenter/CCView;->wrapNext:I

    aput-object v2, v0, v1

    .line 5823
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->wrapNext:I

    add-int/lit8 v0, v0, 0x1

    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->wraps:[Ldev/flexy/controlcenter/CCView$Wrap;

    array-length v1, v1

    rem-int/2addr v0, v1

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->wrapNext:I

    move-object v0, v2

    .line 5824
    goto/16 :goto_35
.end method


# virtual methods
.method backdropModeChanged()V
    .registers 3

    .prologue
    .line 1421
    :try_start_0
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->followMode()Z

    .line 1422
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    .line 1423
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->scheduleHidden()V
    :try_end_9
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_9} :catch_a

    .line 1427
    :goto_9
    return-void

    .line 1424
    :catch_a
    move-exception v0

    .line 1425
    const-string v1, "backdrop mode"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_9
.end method

.method cellAt(FF)[I
    .registers 8

    .prologue
    const/high16 v4, 0x40000000    # 2.0f

    .line 2256
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->u()F

    move-result v0

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gap()F

    move-result v1

    add-float/2addr v0, v1

    .line 2257
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gridLeft()F

    move-result v1

    sub-float v1, p1, v1

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gap()F

    move-result v2

    div-float/2addr v2, v4

    add-float/2addr v1, v2

    div-float/2addr v1, v0

    float-to-double v2, v1

    invoke-static {v2, v3}, Ljava/lang/Math;->floor(D)D

    move-result-wide v2

    double-to-int v1, v2

    .line 2258
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gridTop()F

    move-result v2

    sub-float v2, p2, v2

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gap()F

    move-result v3

    div-float/2addr v3, v4

    add-float/2addr v2, v3

    div-float v0, v2, v0

    float-to-double v2, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->floor(D)D

    move-result-wide v2

    double-to-int v2, v2

    .line 2259
    if-ltz v1, :cond_42

    if-ltz v2, :cond_42

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gridCols()I

    move-result v0

    if-ge v1, v0, :cond_42

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gridRows()I

    move-result v0

    if-lt v2, v0, :cond_44

    :cond_42
    const/4 v0, 0x0

    .line 2260
    :goto_43
    return-object v0

    :cond_44
    const/4 v0, 0x2

    new-array v0, v0, [I

    const/4 v3, 0x0

    aput v1, v0, v3

    const/4 v1, 0x1

    aput v2, v0, v1

    goto :goto_43
.end method

.method cellRect(IIIILandroid/graphics/RectF;)Landroid/graphics/RectF;
    .registers 12

    .prologue
    .line 2243
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->u()F

    move-result v0

    .line 2244
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gap()F

    move-result v1

    .line 2245
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gridLeft()F

    move-result v2

    int-to-float v3, p1

    add-float v4, v0, v1

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    .line 2246
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gridTop()F

    move-result v3

    int-to-float v4, p2

    add-float v5, v0, v1

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    .line 2247
    int-to-float v4, p3

    mul-float/2addr v4, v0

    add-float/2addr v4, v2

    add-int/lit8 v5, p3, -0x1

    int-to-float v5, v5

    mul-float/2addr v5, v1

    add-float/2addr v4, v5

    int-to-float v5, p4

    mul-float/2addr v0, v5

    add-float/2addr v0, v3

    add-int/lit8 v5, p4, -0x1

    int-to-float v5, v5

    mul-float/2addr v1, v5

    add-float/2addr v0, v1

    invoke-virtual {p5, v2, v3, v4, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 2248
    return-object p5
.end method

.method chromeShown()Z
    .registers 2

    .prologue
    .line 2267
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->landscape:Z

    if-nez v0, :cond_6

    const/4 v0, 0x1

    :goto_5
    return v0

    :cond_6
    const/4 v0, 0x0

    goto :goto_5
.end method

.method close(Ldev/flexy/controlcenter/Panel;)V
    .registers 3

    .prologue
    .line 2495
    if-eqz p1, :cond_a

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->panels:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    .line 2498
    :cond_a
    :goto_a
    return-void

    .line 2496
    :cond_b
    invoke-virtual {p1}, Ldev/flexy/controlcenter/Panel;->beginClose()V

    .line 2497
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    goto :goto_a
.end method

.method closeAll()V
    .registers 3

    .prologue
    .line 2502
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->panels:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/Panel;

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/CCView;->close(Ldev/flexy/controlcenter/Panel;)V

    goto :goto_b

    .line 2503
    :cond_1b
    return-void
.end method

.method colExtraT()F
    .registers 5

    .prologue
    .line 2607
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->editing:Z

    if-eqz v0, :cond_8

    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->landscape:Z

    if-eqz v0, :cond_a

    :cond_8
    const/4 v0, 0x0

    .line 2610
    :goto_9
    return v0

    .line 2608
    :cond_a
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Ldev/flexy/controlcenter/CCView;->editEnterMs:J

    sub-long/2addr v0, v2

    long-to-float v0, v0

    const/high16 v1, 0x435c0000    # 220.0f

    div-float/2addr v0, v1

    invoke-static {v0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v0

    .line 2610
    mul-float v1, v0, v0

    const/high16 v2, 0x40400000    # 3.0f

    const/high16 v3, 0x40000000    # 2.0f

    mul-float/2addr v0, v3

    sub-float v0, v2, v0

    mul-float/2addr v0, v1

    goto :goto_9
.end method

.method contentArea(Landroid/graphics/RectF;)Landroid/graphics/RectF;
    .registers 11

    .prologue
    const/4 v1, 0x0

    const/high16 v8, 0x41000000    # 8.0f

    const/high16 v7, 0x41800000    # 16.0f

    .line 2119
    invoke-virtual {p0, v1}, Ldev/flexy/controlcenter/CCView;->sx(F)F

    move-result v0

    .line 2120
    invoke-virtual {p0, v1}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v1

    .line 2121
    iget v2, p0, Ldev/flexy/controlcenter/CCView;->frameW:F

    iget v3, p0, Ldev/flexy/controlcenter/CCView;->pt:F

    div-float/2addr v2, v3

    invoke-virtual {p0, v2}, Ldev/flexy/controlcenter/CCView;->sx(F)F

    move-result v2

    .line 2122
    iget v3, p0, Ldev/flexy/controlcenter/CCView;->frameH:F

    iget v4, p0, Ldev/flexy/controlcenter/CCView;->pt:F

    div-float/2addr v3, v4

    invoke-virtual {p0, v3}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v3

    .line 2123
    iget-boolean v4, p0, Ldev/flexy/controlcenter/CCView;->landscape:Z

    if-nez v4, :cond_42

    .line 2124
    iget v4, p0, Ldev/flexy/controlcenter/CCView;->pt:F

    mul-float/2addr v4, v7

    add-float/2addr v0, v4

    iget v4, p0, Ldev/flexy/controlcenter/CCView;->statusInset:I

    int-to-float v4, v4

    const/high16 v5, 0x42580000    # 54.0f

    iget v6, p0, Ldev/flexy/controlcenter/CCView;->pt:F

    mul-float/2addr v5, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    add-float/2addr v1, v4

    iget v4, p0, Ldev/flexy/controlcenter/CCView;->pt:F

    mul-float/2addr v4, v7

    sub-float/2addr v2, v4

    const/high16 v4, 0x42080000    # 34.0f

    iget v5, p0, Ldev/flexy/controlcenter/CCView;->pt:F

    mul-float/2addr v4, v5

    sub-float/2addr v3, v4

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 2131
    :goto_41
    return-object p1

    .line 2127
    :cond_42
    iget v4, p0, Ldev/flexy/controlcenter/CCView;->pt:F

    mul-float/2addr v4, v7

    iget-object v5, p0, Ldev/flexy/controlcenter/CCView;->safeInsets:Landroid/graphics/Rect;

    iget v5, v5, Landroid/graphics/Rect;->left:I

    int-to-float v5, v5

    iget v6, p0, Ldev/flexy/controlcenter/CCView;->pt:F

    mul-float/2addr v6, v8

    add-float/2addr v5, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    add-float/2addr v0, v4

    iget v4, p0, Ldev/flexy/controlcenter/CCView;->pt:F

    mul-float/2addr v4, v7

    add-float/2addr v1, v4

    iget v4, p0, Ldev/flexy/controlcenter/CCView;->pt:F

    mul-float/2addr v4, v7

    iget-object v5, p0, Ldev/flexy/controlcenter/CCView;->safeInsets:Landroid/graphics/Rect;

    iget v5, v5, Landroid/graphics/Rect;->right:I

    int-to-float v5, v5

    iget v6, p0, Ldev/flexy/controlcenter/CCView;->pt:F

    mul-float/2addr v6, v8

    add-float/2addr v5, v6

    .line 2128
    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    sub-float/2addr v2, v4

    const/high16 v4, 0x41a80000    # 21.0f

    iget v5, p0, Ldev/flexy/controlcenter/CCView;->pt:F

    mul-float/2addr v4, v5

    iget v5, p0, Ldev/flexy/controlcenter/CCView;->navBottom:I

    int-to-float v5, v5

    iget v6, p0, Ldev/flexy/controlcenter/CCView;->pt:F

    mul-float/2addr v6, v8

    add-float/2addr v5, v6

    .line 2129
    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    sub-float/2addr v3, v4

    .line 2127
    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/RectF;->set(FFFF)V

    goto :goto_41
.end method

.method cutout()Landroid/graphics/Rect;
    .registers 2

    .prologue
    .line 2075
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->tablet:Z

    if-eqz v0, :cond_7

    sget-object v0, Ldev/flexy/controlcenter/CCView;->NO_CUTOUT:Landroid/graphics/Rect;

    :goto_6
    return-object v0

    :cond_7
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->cutout:Landroid/graphics/Rect;

    goto :goto_6
.end method

.method disallowShade()V
    .registers 5

    .prologue
    .line 5979
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    .line 5980
    const/4 v0, 0x0

    move-object v2, v1

    .line 5981
    :goto_6
    if-eqz v2, :cond_17

    add-int/lit8 v1, v0, 0x1

    const/4 v3, 0x3

    if-ge v0, v3, :cond_17

    .line 5982
    const/4 v0, 0x1

    invoke-interface {v2, v0}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 5983
    invoke-interface {v2}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    move v0, v1

    goto :goto_6

    .line 5985
    :cond_17
    return-void
.end method

.method drawArtwork(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;FF)V
    .registers 13

    .prologue
    const/high16 v6, 0x40000000    # 2.0f

    const/4 v1, 0x0

    .line 5927
    if-eqz p2, :cond_b

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-eqz v0, :cond_28

    .line 5928
    :cond_b
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->artOf:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_18

    .line 5930
    iput-object v1, p0, Ldev/flexy/controlcenter/CCView;->artShader:Landroid/graphics/BitmapShader;

    .line 5931
    iput-object v1, p0, Ldev/flexy/controlcenter/CCView;->artOf:Landroid/graphics/Bitmap;

    .line 5932
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->art:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 5934
    :cond_18
    const v0, 0x1affffff

    invoke-static {v0, p5}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v4

    const/4 v5, 0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p3

    move v3, p4

    invoke-virtual/range {v0 .. v5}, Ldev/flexy/controlcenter/CCView;->fillRoundRect(Landroid/graphics/Canvas;Landroid/graphics/RectF;FIZ)V

    .line 5950
    :goto_27
    return-void

    .line 5937
    :cond_28
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->artShader:Landroid/graphics/BitmapShader;

    if-eqz v0, :cond_30

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->artOf:Landroid/graphics/Bitmap;

    if-eq v0, p2, :cond_3d

    .line 5938
    :cond_30
    new-instance v0, Landroid/graphics/BitmapShader;

    sget-object v1, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    sget-object v2, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {v0, p2, v1, v2}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    iput-object v0, p0, Ldev/flexy/controlcenter/CCView;->artShader:Landroid/graphics/BitmapShader;

    .line 5939
    iput-object p2, p0, Ldev/flexy/controlcenter/CCView;->artOf:Landroid/graphics/Bitmap;

    .line 5941
    :cond_3d
    invoke-virtual {p3}, Landroid/graphics/RectF;->width()F

    move-result v0

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    invoke-virtual {p3}, Landroid/graphics/RectF;->height()F

    move-result v1

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 5942
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->artMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v1, v0, v0}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 5943
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->artMatrix:Landroid/graphics/Matrix;

    iget v2, p3, Landroid/graphics/RectF;->left:F

    invoke-virtual {p3}, Landroid/graphics/RectF;->width()F

    move-result v3

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v0

    sub-float/2addr v3, v4

    div-float/2addr v3, v6

    add-float/2addr v2, v3

    iget v3, p3, Landroid/graphics/RectF;->top:F

    .line 5944
    invoke-virtual {p3}, Landroid/graphics/RectF;->height()F

    move-result v4

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v0, v5

    sub-float v0, v4, v0

    div-float/2addr v0, v6

    add-float/2addr v0, v3

    .line 5943
    invoke-virtual {v1, v2, v0}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 5945
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->artShader:Landroid/graphics/BitmapShader;

    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->artMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0, v1}, Landroid/graphics/BitmapShader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 5946
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->art:Landroid/graphics/Paint;

    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->artShader:Landroid/graphics/BitmapShader;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 5947
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->art:Landroid/graphics/Paint;

    const/high16 v1, 0x437f0000    # 255.0f

    invoke-static {p5}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v2

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 5948
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->path:Landroid/graphics/Path;

    invoke-static {v0, p3, p4}, Ldev/flexy/controlcenter/Capsule;->path(Landroid/graphics/Path;Landroid/graphics/RectF;F)Landroid/graphics/Path;

    .line 5949
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->path:Landroid/graphics/Path;

    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->art:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto/16 :goto_27
.end method

.method drawText(Landroid/graphics/Canvas;Ljava/lang/CharSequence;FFFIIFZ)F
    .registers 23

    .prologue
    .line 5601
    if-eqz p2, :cond_8

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-nez v3, :cond_b

    :cond_8
    const/16 p8, 0x0

    .line 5625
    :goto_a
    return p8

    .line 5602
    :cond_b
    move/from16 v0, p5

    move/from16 v1, p6

    move/from16 v2, p7

    invoke-virtual {p0, v0, v1, v2}, Ldev/flexy/controlcenter/CCView;->text(FII)Landroid/text/TextPaint;

    move-result-object v9

    .line 5603
    const/4 v3, 0x0

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v4

    invoke-virtual {v9, p2, v3, v4}, Landroid/text/TextPaint;->measureText(Ljava/lang/CharSequence;II)F

    move-result v10

    .line 5604
    cmpg-float v3, v10, p8

    if-lez v3, :cond_27

    const/4 v3, 0x0

    cmpg-float v3, p8, v3

    if-gtz v3, :cond_38

    .line 5605
    :cond_27
    const/4 v5, 0x0

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v6

    move-object v3, p1

    move-object v4, p2

    move/from16 v7, p3

    move/from16 v8, p4

    invoke-virtual/range {v3 .. v9}, Landroid/graphics/Canvas;->drawText(Ljava/lang/CharSequence;IIFFLandroid/graphics/Paint;)V

    move/from16 p8, v10

    .line 5606
    goto :goto_a

    .line 5610
    :cond_38
    if-eqz p9, :cond_a0

    const v3, 0xffffff

    and-int v3, v3, p7

    const v4, 0xffffff

    if-ne v3, v4, :cond_a0

    .line 5611
    const v3, 0x3e99999a    # 0.3f

    mul-float v3, v3, p8

    const/high16 v4, 0x41900000    # 18.0f

    iget v5, p0, Ldev/flexy/controlcenter/CCView;->pt:F

    mul-float/2addr v4, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    .line 5612
    iget-object v4, p0, Ldev/flexy/controlcenter/CCView;->fadeMatrix:Landroid/graphics/Matrix;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-virtual {v4, v3, v5}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 5613
    iget-object v4, p0, Ldev/flexy/controlcenter/CCView;->fadeMatrix:Landroid/graphics/Matrix;

    add-float v5, p3, p8

    sub-float v3, v5, v3

    const/4 v5, 0x0

    invoke-virtual {v4, v3, v5}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 5614
    iget-object v3, p0, Ldev/flexy/controlcenter/CCView;->fade:Landroid/graphics/LinearGradient;

    iget-object v4, p0, Ldev/flexy/controlcenter/CCView;->fadeMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v3, v4}, Landroid/graphics/LinearGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 5615
    iget-object v3, p0, Ldev/flexy/controlcenter/CCView;->fade:Landroid/graphics/LinearGradient;

    invoke-virtual {v9, v3}, Landroid/text/TextPaint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 5616
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v10

    .line 5617
    iget v3, p0, Ldev/flexy/controlcenter/CCView;->pt:F

    mul-float v3, v3, p5

    const/high16 v4, 0x3fc00000    # 1.5f

    mul-float/2addr v3, v4

    sub-float v3, p4, v3

    add-float v4, p3, p8

    iget v5, p0, Ldev/flexy/controlcenter/CCView;->pt:F

    mul-float v5, v5, p5

    add-float v5, v5, p4

    move/from16 v0, p3

    invoke-virtual {p1, v0, v3, v4, v5}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 5618
    const/4 v5, 0x0

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v6

    move-object v3, p1

    move-object v4, p2

    move/from16 v7, p3

    move/from16 v8, p4

    invoke-virtual/range {v3 .. v9}, Landroid/graphics/Canvas;->drawText(Ljava/lang/CharSequence;IIFFLandroid/graphics/Paint;)V

    .line 5619
    invoke-virtual {p1, v10}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 5620
    const/4 v3, 0x0

    invoke-virtual {v9, v3}, Landroid/text/TextPaint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto/16 :goto_a

    .line 5622
    :cond_a0
    move/from16 v0, p8

    float-to-int v10, v0

    move-object v7, p0

    move-object v8, p2

    move/from16 v11, p5

    move/from16 v12, p6

    invoke-direct/range {v7 .. v12}, Ldev/flexy/controlcenter/CCView;->cut(Ljava/lang/CharSequence;Landroid/text/TextPaint;IFI)Ljava/lang/CharSequence;

    move-result-object v4

    .line 5623
    const/4 v5, 0x0

    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v6

    move-object v3, p1

    move/from16 v7, p3

    move/from16 v8, p4

    invoke-virtual/range {v3 .. v9}, Landroid/graphics/Canvas;->drawText(Ljava/lang/CharSequence;IIFFLandroid/graphics/Paint;)V

    goto/16 :goto_a
.end method

.method drawTextCentered(Landroid/graphics/Canvas;Ljava/lang/CharSequence;FFFII)V
    .registers 15

    .prologue
    const/4 v2, 0x0

    .line 5882
    if-nez p2, :cond_4

    .line 5886
    :goto_3
    return-void

    .line 5883
    :cond_4
    invoke-virtual {p0, p5, p6, p7}, Ldev/flexy/controlcenter/CCView;->text(FII)Landroid/text/TextPaint;

    move-result-object v6

    .line 5884
    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v0

    invoke-virtual {v6, p2, v2, v0}, Landroid/text/TextPaint;->measureText(Ljava/lang/CharSequence;II)F

    move-result v0

    .line 5885
    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v3

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    sub-float v4, p3, v0

    move-object v0, p1

    move-object v1, p2

    move v5, p4

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/CharSequence;IIFFLandroid/graphics/Paint;)V

    goto :goto_3
.end method

.method drawTextFit(Landroid/graphics/Canvas;Ljava/lang/CharSequence;FFFFIIF)V
    .registers 20

    .prologue
    .line 5733
    const/4 v2, 0x0

    iput v2, p0, Ldev/flexy/controlcenter/CCView;->fitLastWidth:F

    .line 5734
    iput p4, p0, Ldev/flexy/controlcenter/CCView;->fitLastCenterY:F

    .line 5735
    if-eqz p2, :cond_12

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-eqz v2, :cond_12

    const/4 v2, 0x0

    cmpg-float v2, p9, v2

    if-gtz v2, :cond_13

    .line 5760
    :cond_12
    :goto_12
    return-void

    .line 5736
    :cond_13
    move/from16 v0, p7

    move/from16 v1, p8

    invoke-virtual {p0, p5, v0, v1}, Ldev/flexy/controlcenter/CCView;->text(FII)Landroid/text/TextPaint;

    move-result-object v8

    .line 5738
    const/4 v2, 0x0

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v3

    invoke-virtual {v8, p2, v2, v3}, Landroid/text/TextPaint;->measureText(Ljava/lang/CharSequence;II)F

    move-result v2

    move v9, v2

    move v6, p5

    .line 5739
    :goto_26
    cmpl-float v2, v9, p9

    if-lez v2, :cond_4b

    cmpl-float v2, v6, p6

    if-lez v2, :cond_4b

    .line 5740
    const/high16 v2, 0x3f000000    # 0.5f

    sub-float v2, v6, v2

    move/from16 v0, p6

    invoke-static {v0, v2}, Ljava/lang/Math;->max(FF)F

    move-result v6

    .line 5741
    move/from16 v0, p7

    move/from16 v1, p8

    invoke-virtual {p0, v6, v0, v1}, Ldev/flexy/controlcenter/CCView;->text(FII)Landroid/text/TextPaint;

    move-result-object v8

    .line 5742
    const/4 v2, 0x0

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v3

    invoke-virtual {v8, p2, v2, v3}, Landroid/text/TextPaint;->measureText(Ljava/lang/CharSequence;II)F

    move-result v2

    move v9, v2

    goto :goto_26

    .line 5744
    :cond_4b
    cmpg-float v2, v9, p9

    if-gtz v2, :cond_67

    .line 5745
    invoke-virtual {v8}, Landroid/text/TextPaint;->getTextSize()F

    move-result v2

    const v3, 0x3eb851ec    # 0.36f

    mul-float/2addr v2, v3

    add-float v7, p4, v2

    .line 5746
    const/4 v4, 0x0

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v5

    move-object v2, p1

    move-object v3, p2

    move v6, p3

    invoke-virtual/range {v2 .. v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/CharSequence;IIFFLandroid/graphics/Paint;)V

    .line 5747
    iput v9, p0, Ldev/flexy/controlcenter/CCView;->fitLastWidth:F

    goto :goto_12

    .line 5750
    :cond_67
    move/from16 v0, p9

    float-to-int v5, v0

    move-object v3, p0

    move-object v4, p2

    move/from16 v7, p7

    invoke-direct/range {v3 .. v8}, Ldev/flexy/controlcenter/CCView;->fitLayout(Ljava/lang/CharSequence;IFILandroid/text/TextPaint;)Landroid/text/StaticLayout;

    move-result-object v2

    .line 5751
    invoke-virtual {v2}, Landroid/text/StaticLayout;->getPaint()Landroid/text/TextPaint;

    move-result-object v3

    move/from16 v0, p8

    invoke-virtual {v3, v0}, Landroid/text/TextPaint;->setColor(I)V

    .line 5752
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v3

    .line 5753
    invoke-virtual {v2}, Landroid/text/StaticLayout;->getHeight()I

    move-result v4

    int-to-float v4, v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    sub-float v4, p4, v4

    .line 5754
    invoke-virtual {p1, p3, v4}, Landroid/graphics/Canvas;->translate(FF)V

    .line 5755
    invoke-virtual {v2, p1}, Landroid/text/StaticLayout;->draw(Landroid/graphics/Canvas;)V

    .line 5756
    invoke-virtual {p1, v3}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 5757
    invoke-virtual {v2}, Landroid/text/StaticLayout;->getLineCount()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    .line 5758
    invoke-virtual {v2, v3}, Landroid/text/StaticLayout;->getLineWidth(I)F

    move-result v5

    iput v5, p0, Ldev/flexy/controlcenter/CCView;->fitLastWidth:F

    .line 5759
    invoke-virtual {v2, v3}, Landroid/text/StaticLayout;->getLineTop(I)I

    move-result v5

    invoke-virtual {v2, v3}, Landroid/text/StaticLayout;->getLineBottom(I)I

    move-result v2

    add-int/2addr v2, v5

    int-to-float v2, v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    add-float/2addr v2, v4

    iput v2, p0, Ldev/flexy/controlcenter/CCView;->fitLastCenterY:F

    goto/16 :goto_12
.end method

.method drawTextWrap(Landroid/graphics/Canvas;Ljava/lang/CharSequence;FFFFIIFF)V
    .registers 22

    .prologue
    .line 5838
    const/4 v3, 0x0

    iput v3, p0, Ldev/flexy/controlcenter/CCView;->fitLastWidth:F

    .line 5839
    const/4 v3, 0x0

    iput v3, p0, Ldev/flexy/controlcenter/CCView;->fitMaxWidth:F

    .line 5840
    iput p4, p0, Ldev/flexy/controlcenter/CCView;->fitLastCenterY:F

    .line 5841
    if-eqz p2, :cond_15

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-eqz v3, :cond_15

    const/4 v3, 0x0

    cmpg-float v3, p9, v3

    if-gtz v3, :cond_16

    .line 5877
    :cond_15
    :goto_15
    return-void

    .line 5842
    :cond_16
    move/from16 v0, p5

    move/from16 v1, p7

    move/from16 v2, p8

    invoke-virtual {p0, v0, v1, v2}, Ldev/flexy/controlcenter/CCView;->text(FII)Landroid/text/TextPaint;

    move-result-object v9

    .line 5843
    const/4 v3, 0x0

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v4

    invoke-virtual {v9, p2, v3, v4}, Landroid/text/TextPaint;->measureText(Ljava/lang/CharSequence;II)F

    move-result v3

    .line 5844
    cmpl-float v4, v3, p9

    if-lez v4, :cond_f2

    .line 5845
    move/from16 v0, p6

    move/from16 v1, p7

    move/from16 v2, p8

    invoke-virtual {p0, v0, v1, v2}, Ldev/flexy/controlcenter/CCView;->text(FII)Landroid/text/TextPaint;

    move-result-object v4

    .line 5846
    const/4 v5, 0x0

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v6

    invoke-virtual {v4, p2, v5, v6}, Landroid/text/TextPaint;->measureText(Ljava/lang/CharSequence;II)F

    move-result v4

    cmpg-float v4, v4, p9

    if-gtz v4, :cond_89

    .line 5848
    :goto_44
    cmpl-float v4, v3, p9

    if-lez v4, :cond_6a

    cmpl-float v4, p5, p6

    if-lez v4, :cond_6a

    .line 5849
    const/high16 v3, 0x3f000000    # 0.5f

    sub-float v3, p5, v3

    move/from16 v0, p6

    invoke-static {v0, v3}, Ljava/lang/Math;->max(FF)F

    move-result p5

    .line 5850
    move/from16 v0, p5

    move/from16 v1, p7

    move/from16 v2, p8

    invoke-virtual {p0, v0, v1, v2}, Ldev/flexy/controlcenter/CCView;->text(FII)Landroid/text/TextPaint;

    move-result-object v9

    .line 5851
    const/4 v3, 0x0

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v4

    invoke-virtual {v9, p2, v3, v4}, Landroid/text/TextPaint;->measureText(Ljava/lang/CharSequence;II)F

    move-result v3

    goto :goto_44

    :cond_6a
    move v10, v3

    .line 5857
    :goto_6b
    cmpg-float v3, v10, p9

    if-gtz v3, :cond_95

    .line 5858
    const/4 v5, 0x0

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v6

    invoke-virtual {v9}, Landroid/text/TextPaint;->getTextSize()F

    move-result v3

    const v4, 0x3eb851ec    # 0.36f

    mul-float/2addr v3, v4

    add-float v8, p4, v3

    move-object v3, p1

    move-object v4, p2

    move v7, p3

    invoke-virtual/range {v3 .. v9}, Landroid/graphics/Canvas;->drawText(Ljava/lang/CharSequence;IIFFLandroid/graphics/Paint;)V

    .line 5859
    iput v10, p0, Ldev/flexy/controlcenter/CCView;->fitLastWidth:F

    .line 5860
    iput v10, p0, Ldev/flexy/controlcenter/CCView;->fitMaxWidth:F

    goto :goto_15

    .line 5854
    :cond_89
    move/from16 v0, p5

    move/from16 v1, p7

    move/from16 v2, p8

    invoke-virtual {p0, v0, v1, v2}, Ldev/flexy/controlcenter/CCView;->text(FII)Landroid/text/TextPaint;

    move-result-object v9

    move v10, v3

    goto :goto_6b

    .line 5863
    :cond_95
    invoke-virtual {v9}, Landroid/text/TextPaint;->getTextSize()F

    move-result v3

    .line 5864
    move/from16 v0, p9

    float-to-int v6, v0

    mul-float v8, p10, v3

    move-object v4, p0

    move-object v5, p2

    move/from16 v7, p7

    invoke-direct/range {v4 .. v9}, Ldev/flexy/controlcenter/CCView;->wrapLayout(Ljava/lang/CharSequence;IIFLandroid/text/TextPaint;)Ldev/flexy/controlcenter/CCView$Wrap;

    move-result-object v4

    .line 5865
    iget-object v5, v4, Ldev/flexy/controlcenter/CCView$Wrap;->layout:Landroid/text/StaticLayout;

    .line 5866
    invoke-virtual {v5}, Landroid/text/StaticLayout;->getPaint()Landroid/text/TextPaint;

    move-result-object v6

    move/from16 v0, p8

    invoke-virtual {v6, v0}, Landroid/text/TextPaint;->setColor(I)V

    .line 5867
    invoke-virtual {v5}, Landroid/text/StaticLayout;->getLineCount()I

    move-result v6

    add-int/lit8 v6, v6, -0x1

    .line 5868
    const v7, 0x3eb851ec    # 0.36f

    mul-float/2addr v7, v3

    add-float/2addr v7, p4

    const/4 v8, 0x0

    .line 5869
    invoke-virtual {v5, v8}, Landroid/text/StaticLayout;->getLineBaseline(I)I

    move-result v8

    invoke-virtual {v5, v6}, Landroid/text/StaticLayout;->getLineBaseline(I)I

    move-result v9

    add-int/2addr v8, v9

    int-to-float v8, v8

    const/high16 v9, 0x40000000    # 2.0f

    div-float/2addr v8, v9

    sub-float/2addr v7, v8

    .line 5870
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v8

    .line 5871
    invoke-virtual {p1, p3, v7}, Landroid/graphics/Canvas;->translate(FF)V

    .line 5872
    invoke-virtual {v5, p1}, Landroid/text/StaticLayout;->draw(Landroid/graphics/Canvas;)V

    .line 5873
    invoke-virtual {p1, v8}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 5874
    iget v4, v4, Ldev/flexy/controlcenter/CCView$Wrap;->maxLine:F

    iput v4, p0, Ldev/flexy/controlcenter/CCView;->fitMaxWidth:F

    .line 5875
    invoke-virtual {v5, v6}, Landroid/text/StaticLayout;->getLineWidth(I)F

    move-result v4

    iput v4, p0, Ldev/flexy/controlcenter/CCView;->fitLastWidth:F

    .line 5876
    invoke-virtual {v5, v6}, Landroid/text/StaticLayout;->getLineBaseline(I)I

    move-result v4

    int-to-float v4, v4

    add-float/2addr v4, v7

    const v5, 0x3eb851ec    # 0.36f

    mul-float/2addr v3, v5

    sub-float v3, v4, v3

    iput v3, p0, Ldev/flexy/controlcenter/CCView;->fitLastCenterY:F

    goto/16 :goto_15

    :cond_f2
    move v10, v3

    goto/16 :goto_6b
.end method

.method editProgress()F
    .registers 2

    .prologue
    .line 2615
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->editT:Ldev/flexy/controlcenter/Glass$Spring;

    iget v0, v0, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    invoke-static {v0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v0

    return v0
.end method

.method editPulse()F
    .registers 7

    .prologue
    .line 2596
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->editing:Z

    if-nez v0, :cond_6

    const/4 v0, 0x0

    .line 2599
    :goto_5
    return v0

    .line 2597
    :cond_6
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 2598
    iget-wide v2, p0, Ldev/flexy/controlcenter/CCView;->editPulseT0:J

    sub-long/2addr v0, v2

    long-to-double v0, v0

    const-wide v2, 0x4095b80000000000L    # 1390.0

    div-double/2addr v0, v2

    .line 2599
    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    const-wide v4, 0x401921fb54442d18L    # 6.283185307179586

    mul-double/2addr v0, v4

    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v0

    add-double/2addr v0, v2

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    div-double/2addr v0, v2

    double-to-float v0, v0

    goto :goto_5
.end method

.method enterFromSide()V
    .registers 5

    .prologue
    .line 6469
    invoke-static {}, Ldev/flexy/controlcenter/PanelSwitch;->sign()F

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->swipeSign:F

    .line 6470
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->swipe:Ldev/flexy/controlcenter/Glass$Spring;

    iget v1, p0, Ldev/flexy/controlcenter/CCView;->swipeSign:F

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 6471
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->swipe:Ldev/flexy/controlcenter/Glass$Spring;

    const/4 v1, 0x0

    const v2, 0x3ed70a3d    # 0.42f

    const v3, 0x3f51eb85    # 0.82f

    invoke-virtual {v0, v1, v2, v3}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 6472
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    .line 6473
    return-void
.end method

.method expandedProgress()F
    .registers 6

    .prologue
    .line 2527
    const/4 v2, 0x0

    .line 2528
    const/4 v0, 0x0

    move v1, v0

    :goto_3
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->panels:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_28

    .line 2529
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->panels:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/Panel;

    .line 2530
    iget v3, v0, Ldev/flexy/controlcenter/Panel;->kind:I

    const/4 v4, 0x1

    if-ne v3, v4, :cond_24

    invoke-virtual {v0}, Ldev/flexy/controlcenter/Panel;->restGone()F

    move-result v0

    invoke-static {v0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 2528
    :cond_24
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_3

    .line 2532
    :cond_28
    return v2
.end method

.method expansion()F
    .registers 2

    .prologue
    .line 1747
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->expansion:F

    return v0
.end method

.method fillCircle(Landroid/graphics/Canvas;FFFI)V
    .registers 7

    .prologue
    .line 5897
    invoke-virtual {p0, p5}, Ldev/flexy/controlcenter/CCView;->flat(I)Landroid/graphics/Paint;

    move-result-object v0

    invoke-virtual {p1, p2, p3, p4, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 5898
    return-void
.end method

.method fillRoundRect(Landroid/graphics/Canvas;Landroid/graphics/RectF;FIZ)V
    .registers 8

    .prologue
    .line 5901
    if-eqz p5, :cond_11

    .line 5902
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->path:Landroid/graphics/Path;

    invoke-static {v0, p2, p3}, Ldev/flexy/controlcenter/Capsule;->path(Landroid/graphics/Path;Landroid/graphics/RectF;F)Landroid/graphics/Path;

    .line 5903
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->path:Landroid/graphics/Path;

    invoke-virtual {p0, p4}, Ldev/flexy/controlcenter/CCView;->flat(I)Landroid/graphics/Paint;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 5907
    :goto_10
    return-void

    .line 5905
    :cond_11
    invoke-virtual {p0, p4}, Ldev/flexy/controlcenter/CCView;->flat(I)Landroid/graphics/Paint;

    move-result-object v0

    invoke-virtual {p1, p2, p3, p3, v0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    goto :goto_10
.end method

.method flat(I)Landroid/graphics/Paint;
    .registers 4

    .prologue
    .line 5890
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->flat:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 5891
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->flat:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 5892
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->flat:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 5893
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->flat:Landroid/graphics/Paint;

    return-object v0
.end method

.method gap()F
    .registers 3

    .prologue
    const v1, 0x4125eb85    # 10.37f

    .line 2155
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->landscape:Z

    if-eqz v0, :cond_e

    iget v0, p0, Ldev/flexy/controlcenter/CCView;->pt:F

    mul-float/2addr v0, v1

    iget v1, p0, Ldev/flexy/controlcenter/CCView;->gridS:F

    mul-float/2addr v0, v1

    :goto_d
    return v0

    :cond_e
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->pt:F

    mul-float/2addr v0, v1

    goto :goto_d
.end method

.method glass(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FZFLdev/flexy/controlcenter/Glass$Press;)V
    .registers 17

    .prologue
    .line 5376
    const v0, 0x3a83126f    # 0.001f

    cmpg-float v0, p6, v0

    if-lez v0, :cond_d

    invoke-virtual {p3}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_e

    .line 5405
    :cond_d
    :goto_d
    return-void

    .line 5377
    :cond_e
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->bdMode:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_33

    .line 5380
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->liveGlass()Z

    move-result v0

    if-nez v0, :cond_1d

    .line 5381
    invoke-direct/range {p0 .. p6}, Ldev/flexy/controlcenter/CCView;->flatGlass(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FZF)V

    goto :goto_d

    .line 5385
    :cond_1d
    :try_start_1d
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    move-object/from16 v7, p7

    invoke-virtual/range {v0 .. v7}, Ldev/flexy/controlcenter/Glass;->draw(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FZFLdev/flexy/controlcenter/Glass$Press;)V
    :try_end_2a
    .catch Ljava/lang/Throwable; {:try_start_1d .. :try_end_2a} :catch_2b

    goto :goto_d

    .line 5386
    :catch_2b
    move-exception v0

    .line 5387
    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/CCView;->glassDied(Ljava/lang/Throwable;)V

    .line 5388
    invoke-direct/range {p0 .. p6}, Ldev/flexy/controlcenter/CCView;->flatGlass(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FZF)V

    goto :goto_d

    .line 5394
    :cond_33
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    if-eqz v0, :cond_82

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/Glass;->hasBackdrop()Z

    move-result v0

    if-eqz v0, :cond_82

    iget v0, p0, Ldev/flexy/controlcenter/CCView;->liquidT:F

    move v8, v0

    .line 5395
    :goto_42
    const/high16 v0, 0x3f800000    # 1.0f

    cmpg-float v0, v8, v0

    if-gez v0, :cond_56

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, v8

    mul-float v6, p6, v0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    invoke-direct/range {v0 .. v6}, Ldev/flexy/controlcenter/CCView;->flatGlass(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FZF)V

    .line 5396
    :cond_56
    const/4 v0, 0x0

    cmpg-float v0, v8, v0

    if-lez v0, :cond_d

    .line 5398
    :try_start_5b
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    mul-float v6, p6, v8

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    move-object/from16 v7, p7

    invoke-virtual/range {v0 .. v7}, Ldev/flexy/controlcenter/Glass;->draw(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FZFLdev/flexy/controlcenter/Glass$Press;)V
    :try_end_69
    .catch Ljava/lang/Throwable; {:try_start_5b .. :try_end_69} :catch_6a

    goto :goto_d

    .line 5399
    :catch_6a
    move-exception v0

    .line 5400
    const/4 v1, 0x0

    iput-object v1, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    .line 5401
    const/4 v1, 0x1

    iput-boolean v1, p0, Ldev/flexy/controlcenter/CCView;->glassFailed:Z

    .line 5402
    const-string v1, "glass draw: the flat look from now on"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 5403
    mul-float v6, p6, v8

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    invoke-direct/range {v0 .. v6}, Ldev/flexy/controlcenter/CCView;->flatGlass(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FZF)V

    goto :goto_d

    .line 5394
    :cond_82
    const/4 v0, 0x0

    move v8, v0

    goto :goto_42
.end method

.method glassLive()Z
    .registers 2

    .prologue
    .line 5409
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->liveGlass()Z

    move-result v0

    return v0
.end method

.method glassMerged(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FZLandroid/graphics/RectF;FZFFLdev/flexy/controlcenter/Glass$Press;)V
    .registers 26

    .prologue
    .line 5432
    const v0, 0x3a83126f    # 0.001f

    cmpg-float v0, p10, v0

    if-lez v0, :cond_d

    invoke-virtual/range {p3 .. p3}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_e

    .line 5472
    :cond_d
    :goto_d
    return-void

    .line 5433
    :cond_e
    if-eqz p6, :cond_49

    invoke-virtual/range {p6 .. p6}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_49

    const/4 v0, 0x0

    cmpl-float v0, p9, v0

    if-lez v0, :cond_49

    const/4 v0, 0x1

    move v12, v0

    .line 5434
    :goto_1d
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->bdMode:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_a2

    .line 5435
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->liveGlass()Z

    move-result v0

    if-nez v0, :cond_4c

    move-object v0, p0

    move-object v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p10

    .line 5436
    invoke-direct/range {v0 .. v6}, Ldev/flexy/controlcenter/CCView;->flatGlass(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FZF)V

    .line 5437
    if-eqz v12, :cond_d

    move-object v0, p0

    move-object v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p6

    move/from16 v4, p7

    move/from16 v5, p8

    move/from16 v6, p10

    invoke-direct/range {v0 .. v6}, Ldev/flexy/controlcenter/CCView;->flatGlass(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FZF)V

    goto :goto_d

    .line 5433
    :cond_49
    const/4 v0, 0x0

    move v12, v0

    goto :goto_1d

    .line 5441
    :cond_4c
    if-eqz v12, :cond_8e

    .line 5442
    :try_start_4e
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    move-object v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move-object/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    move/from16 v10, p10

    move-object/from16 v11, p11

    invoke-virtual/range {v0 .. v11}, Ldev/flexy/controlcenter/Glass;->drawMerged(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FZLandroid/graphics/RectF;FZFFLdev/flexy/controlcenter/Glass$Press;)V
    :try_end_68
    .catch Ljava/lang/Throwable; {:try_start_4e .. :try_end_68} :catch_69

    goto :goto_d

    .line 5446
    :catch_69
    move-exception v0

    .line 5447
    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/CCView;->glassDied(Ljava/lang/Throwable;)V

    move-object v0, p0

    move-object v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p10

    .line 5448
    invoke-direct/range {v0 .. v6}, Ldev/flexy/controlcenter/CCView;->flatGlass(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FZF)V

    .line 5449
    if-eqz v12, :cond_d

    move-object v0, p0

    move-object v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p6

    move/from16 v4, p7

    move/from16 v5, p8

    move/from16 v6, p10

    invoke-direct/range {v0 .. v6}, Ldev/flexy/controlcenter/CCView;->flatGlass(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FZF)V

    goto :goto_d

    .line 5444
    :cond_8e
    :try_start_8e
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    move-object v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p10

    move-object/from16 v7, p11

    invoke-virtual/range {v0 .. v7}, Ldev/flexy/controlcenter/Glass;->draw(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FZFLdev/flexy/controlcenter/Glass$Press;)V
    :try_end_a0
    .catch Ljava/lang/Throwable; {:try_start_8e .. :try_end_a0} :catch_69

    goto/16 :goto_d

    .line 5453
    :cond_a2
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    if-eqz v0, :cond_12e

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/Glass;->hasBackdrop()Z

    move-result v0

    if-eqz v0, :cond_12e

    iget v0, p0, Ldev/flexy/controlcenter/CCView;->liquidT:F

    move v13, v0

    .line 5454
    :goto_b1
    const/high16 v0, 0x3f800000    # 1.0f

    cmpg-float v0, v13, v0

    if-gez v0, :cond_dd

    .line 5455
    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, v13

    mul-float v6, p10, v0

    move-object v0, p0

    move-object v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    invoke-direct/range {v0 .. v6}, Ldev/flexy/controlcenter/CCView;->flatGlass(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FZF)V

    .line 5456
    if-eqz v12, :cond_dd

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, v13

    mul-float v6, p10, v0

    move-object v0, p0

    move-object v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p6

    move/from16 v4, p7

    move/from16 v5, p8

    invoke-direct/range {v0 .. v6}, Ldev/flexy/controlcenter/CCView;->flatGlass(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FZF)V

    .line 5458
    :cond_dd
    const/4 v0, 0x0

    cmpg-float v0, v13, v0

    if-lez v0, :cond_d

    .line 5460
    if-eqz v12, :cond_131

    .line 5461
    :try_start_e4
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    mul-float v10, p10, v13

    move-object v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move-object/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    move-object/from16 v11, p11

    invoke-virtual/range {v0 .. v11}, Ldev/flexy/controlcenter/Glass;->drawMerged(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FZLandroid/graphics/RectF;FZFFLdev/flexy/controlcenter/Glass$Press;)V
    :try_end_fe
    .catch Ljava/lang/Throwable; {:try_start_e4 .. :try_end_fe} :catch_100

    goto/16 :goto_d

    .line 5465
    :catch_100
    move-exception v0

    .line 5466
    const/4 v1, 0x0

    iput-object v1, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    .line 5467
    const/4 v1, 0x1

    iput-boolean v1, p0, Ldev/flexy/controlcenter/CCView;->glassFailed:Z

    .line 5468
    const-string v1, "glass draw: the flat look from now on"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 5469
    mul-float v6, p10, v13

    move-object v0, p0

    move-object v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    invoke-direct/range {v0 .. v6}, Ldev/flexy/controlcenter/CCView;->flatGlass(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FZF)V

    .line 5470
    if-eqz v12, :cond_d

    mul-float v6, p10, v13

    move-object v0, p0

    move-object v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p6

    move/from16 v4, p7

    move/from16 v5, p8

    invoke-direct/range {v0 .. v6}, Ldev/flexy/controlcenter/CCView;->flatGlass(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FZF)V

    goto/16 :goto_d

    .line 5453
    :cond_12e
    const/4 v0, 0x0

    move v13, v0

    goto :goto_b1

    .line 5463
    :cond_131
    :try_start_131
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    mul-float v6, p10, v13

    move-object v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move-object/from16 v7, p11

    invoke-virtual/range {v0 .. v7}, Ldev/flexy/controlcenter/Glass;->draw(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/Glass$Look;Landroid/graphics/RectF;FZFLdev/flexy/controlcenter/Glass$Press;)V
    :try_end_143
    .catch Ljava/lang/Throwable; {:try_start_131 .. :try_end_143} :catch_100

    goto/16 :goto_d
.end method

.method glassReady()Z
    .registers 3

    .prologue
    .line 5529
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->bdMode:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_a

    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->liveGlass()Z

    move-result v0

    :goto_9
    return v0

    :cond_a
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->hasBackdrop()Z

    move-result v0

    goto :goto_9
.end method

.method glassSamples()Z
    .registers 3

    .prologue
    .line 5489
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->bdMode:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_d

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->hasBackdrop()Z

    move-result v0

    if-eqz v0, :cond_d

    const/4 v0, 0x1

    :goto_c
    return v0

    :cond_d
    const/4 v0, 0x0

    goto :goto_c
.end method

.method glassTranslate(FF)V
    .registers 8

    .prologue
    .line 5503
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->curSx:F

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->pushSx:F

    .line 5504
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->curSy:F

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->pushSy:F

    .line 5505
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->curTx:F

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->pushTx:F

    .line 5506
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->curTy:F

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->pushTy:F

    .line 5507
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->curSx:F

    iget v1, p0, Ldev/flexy/controlcenter/CCView;->curSy:F

    iget v2, p0, Ldev/flexy/controlcenter/CCView;->curTx:F

    iget v3, p0, Ldev/flexy/controlcenter/CCView;->curSx:F

    mul-float/2addr v3, p1

    add-float/2addr v2, v3

    iget v3, p0, Ldev/flexy/controlcenter/CCView;->curTy:F

    iget v4, p0, Ldev/flexy/controlcenter/CCView;->curSy:F

    mul-float/2addr v4, p2

    add-float/2addr v3, v4

    invoke-direct {p0, v0, v1, v2, v3}, Ldev/flexy/controlcenter/CCView;->setGlassTransform(FFFF)V

    .line 5508
    return-void
.end method

.method glassTranslateEnd()V
    .registers 5

    .prologue
    .line 5511
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->pushSx:F

    iget v1, p0, Ldev/flexy/controlcenter/CCView;->pushSy:F

    iget v2, p0, Ldev/flexy/controlcenter/CCView;->pushTx:F

    iget v3, p0, Ldev/flexy/controlcenter/CCView;->pushTy:F

    invoke-direct {p0, v0, v1, v2, v3}, Ldev/flexy/controlcenter/CCView;->setGlassTransform(FFFF)V

    .line 5512
    return-void
.end method

.method glassUnderlay(Landroid/graphics/RectF;IFF)V
    .registers 7

    .prologue
    .line 5481
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    if-eqz v0, :cond_e

    iget v0, p0, Ldev/flexy/controlcenter/CCView;->bdMode:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_e

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    invoke-virtual {v0, p1, p2, p3, p4}, Ldev/flexy/controlcenter/Glass;->setUnderlay(Landroid/graphics/RectF;IFF)V

    .line 5482
    :cond_e
    return-void
.end method

.method glyph(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V
    .registers 14

    .prologue
    .line 5569
    iget v4, p0, Ldev/flexy/controlcenter/CCView;->pt:F

    move-object v0, p1

    move-object v1, p2

    move v2, p3

    move v3, p4

    move v5, p5

    move v6, p6

    invoke-static/range {v0 .. v6}, Ldev/flexy/controlcenter/Glyphs;->drawPt(Landroid/graphics/Canvas;Ljava/lang/String;FFFFI)V

    .line 5570
    return-void
.end method

.method glyphFit(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V
    .registers 7

    .prologue
    .line 5582
    invoke-static/range {p1 .. p6}, Ldev/flexy/controlcenter/Glyphs;->drawFit(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 5583
    return-void
.end method

.method glyphFitPt(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V
    .registers 13

    .prologue
    .line 5587
    invoke-static {p2, p5}, Ldev/flexy/controlcenter/Glyphs;->boxPt(Ljava/lang/String;F)F

    move-result v0

    iget v1, p0, Ldev/flexy/controlcenter/CCView;->pt:F

    mul-float v4, v0, v1

    move-object v0, p1

    move-object v1, p2

    move v2, p3

    move v3, p4

    move v5, p6

    invoke-static/range {v0 .. v5}, Ldev/flexy/controlcenter/Glyphs;->drawFit(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 5588
    return-void
.end method

.method glyphPx(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V
    .registers 7

    .prologue
    .line 5574
    invoke-static/range {p1 .. p6}, Ldev/flexy/controlcenter/Glyphs;->draw(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 5575
    return-void
.end method

.method goToPage(IZ)V
    .registers 7

    .prologue
    .line 2424
    const/4 v0, 0x0

    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->pages:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 2425
    iget v1, p0, Ldev/flexy/controlcenter/CCView;->page:I

    if-eq v0, v1, :cond_19

    const/4 v1, 0x4

    invoke-static {p0}, Ldev/flexy/controlcenter/PageTick;->tick(Landroid/view/View;)V

    .line 2426
    :cond_19
    iput v0, p0, Ldev/flexy/controlcenter/CCView;->page:I

    .line 2427
    if-eqz p2, :cond_32

    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    int-to-float v0, v0

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->pageHeight()F

    move-result v2

    mul-float/2addr v0, v2

    const v2, 0x3ee66666    # 0.45f

    const v3, 0x3f3851ec    # 0.72f

    invoke-virtual {v1, v0, v2, v3}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 2429
    :goto_2e
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    .line 2430
    return-void

    .line 2428
    :cond_32
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    int-to-float v0, v0

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->pageHeight()F

    move-result v2

    mul-float/2addr v0, v2

    invoke-virtual {v1, v0}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    goto :goto_2e
.end method

.method gridBottom()F
    .registers 5

    .prologue
    .line 2225
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gridRows()I

    move-result v0

    .line 2226
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gridTop()F

    move-result v1

    int-to-float v2, v0

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->u()F

    move-result v3

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    add-int/lit8 v0, v0, -0x1

    int-to-float v0, v0

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gap()F

    move-result v2

    mul-float/2addr v0, v2

    add-float/2addr v0, v1

    return v0
.end method

.method gridCols()I
    .registers 2

    .prologue
    .line 2137
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->landscape:Z

    if-eqz v0, :cond_7

    const/16 v0, 0x8

    :goto_6
    return v0

    :cond_7
    const/4 v0, 0x4

    goto :goto_6
.end method

.method gridLeft()F
    .registers 6

    .prologue
    const/high16 v4, 0x40000000    # 2.0f

    .line 2209
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->landscape:Z

    if-eqz v0, :cond_23

    .line 2210
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gridCols()I

    move-result v0

    .line 2211
    int-to-float v1, v0

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->u()F

    move-result v2

    mul-float/2addr v1, v2

    add-int/lit8 v0, v0, -0x1

    int-to-float v0, v0

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gap()F

    move-result v2

    mul-float/2addr v0, v2

    add-float/2addr v0, v1

    .line 2212
    iget v1, p0, Ldev/flexy/controlcenter/CCView;->screenW:I

    int-to-float v1, v1

    sub-float v0, v1, v0

    div-float/2addr v0, v4

    iget v1, p0, Ldev/flexy/controlcenter/CCView;->originX:F

    sub-float/2addr v0, v1

    .line 2215
    :goto_22
    return v0

    .line 2214
    :cond_23
    const v0, 0x43986a3d    # 304.83f

    .line 2215
    iget v1, p0, Ldev/flexy/controlcenter/CCView;->frameX:F

    iget v2, p0, Ldev/flexy/controlcenter/CCView;->frameW:F

    iget v3, p0, Ldev/flexy/controlcenter/CCView;->pt:F

    mul-float/2addr v0, v3

    sub-float v0, v2, v0

    div-float/2addr v0, v4

    add-float/2addr v0, v1

    iget v1, p0, Ldev/flexy/controlcenter/CCView;->originX:F

    sub-float/2addr v0, v1

    goto :goto_22
.end method

.method gridRect(Landroid/graphics/RectF;)Landroid/graphics/RectF;
    .registers 8

    .prologue
    .line 2231
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gridRows()I

    move-result v0

    .line 2232
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gridRestTop()F

    move-result v1

    .line 2233
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gridLeft()F

    move-result v2

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gridRight()F

    move-result v3

    int-to-float v4, v0

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->u()F

    move-result v5

    mul-float/2addr v4, v5

    add-float/2addr v4, v1

    add-int/lit8 v0, v0, -0x1

    int-to-float v0, v0

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gap()F

    move-result v5

    mul-float/2addr v0, v5

    add-float/2addr v0, v4

    invoke-virtual {p1, v2, v1, v3, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 2234
    return-object p1
.end method

.method gridRestTop()F
    .registers 3

    .prologue
    .line 2189
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->landscape:Z

    if-eqz v0, :cond_f

    const v0, 0x4232570b

    iget v1, p0, Ldev/flexy/controlcenter/CCView;->lift:F

    sub-float/2addr v0, v1

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v0

    :goto_e
    return v0

    :cond_f
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->row1()F

    move-result v0

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gridShift()F

    move-result v1

    add-float/2addr v0, v1

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v0

    goto :goto_e
.end method

.method gridRight()F
    .registers 5

    .prologue
    .line 2219
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gridCols()I

    move-result v0

    .line 2220
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gridLeft()F

    move-result v1

    int-to-float v2, v0

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->u()F

    move-result v3

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    add-int/lit8 v0, v0, -0x1

    int-to-float v0, v0

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gap()F

    move-result v2

    mul-float/2addr v0, v2

    add-float/2addr v0, v1

    return v0
.end method

.method gridRightGap()F
    .registers 5

    .prologue
    .line 2203
    const v0, 0x439f5852    # 318.69f

    iget v1, p0, Ldev/flexy/controlcenter/CCView;->pt:F

    mul-float/2addr v0, v1

    .line 2204
    iget v1, p0, Ldev/flexy/controlcenter/CCView;->screenW:I

    int-to-float v1, v1

    iget v2, p0, Ldev/flexy/controlcenter/CCView;->frameX:F

    iget v3, p0, Ldev/flexy/controlcenter/CCView;->frameW:F

    add-float/2addr v0, v3

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v0, v3

    add-float/2addr v0, v2

    sub-float v0, v1, v0

    return v0
.end method

.method gridRows()I
    .registers 2

    .prologue
    .line 2141
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->landscape:Z

    if-eqz v0, :cond_6

    const/4 v0, 0x4

    :goto_5
    return v0

    :cond_6
    const/16 v0, 0x8

    goto :goto_5
.end method

.method gridScale()F
    .registers 2

    .prologue
    .line 2146
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->landscape:Z

    if-eqz v0, :cond_7

    iget v0, p0, Ldev/flexy/controlcenter/CCView;->gridS:F

    :goto_6
    return v0

    :cond_7
    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_6
.end method

.method gridShift()F
    .registers 2

    .prologue
    .line 2166
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->statusTwo:Z

    if-eqz v0, :cond_b

    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->landscape:Z

    if-nez v0, :cond_b

    const/high16 v0, 0x41ac0000    # 21.5f

    :goto_a
    return v0

    :cond_b
    const/4 v0, 0x0

    goto :goto_a
.end method

.method gridTop()F
    .registers 4

    .prologue
    .line 2181
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->landscape:Z

    if-eqz v0, :cond_f

    const v0, 0x4232570b

    iget v1, p0, Ldev/flexy/controlcenter/CCView;->lift:F

    sub-float/2addr v0, v1

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v0

    .line 2184
    :goto_e
    return v0

    .line 2182
    :cond_f
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->editT:Ldev/flexy/controlcenter/Glass$Spring;

    iget v0, v0, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    invoke-static {v0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v0

    .line 2183
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->row1()F

    move-result v1

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gridShift()F

    move-result v2

    add-float/2addr v1, v2

    .line 2184
    const v2, 0x42a723d7    # 83.57f

    sub-float/2addr v2, v1

    mul-float/2addr v0, v2

    add-float/2addr v0, v1

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v0

    goto :goto_e
.end method

.method haptic(I)V
    .registers 3

    .prologue
    .line 5954
    :try_start_0
    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/CCView;->performHapticFeedback(I)Z
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3} :catch_4

    .line 5957
    :goto_3
    return-void

    .line 5955
    :catch_4
    move-exception v0

    goto :goto_3
.end method

.method hasBackdrop()Z
    .registers 2

    .prologue
    .line 5521
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    if-eqz v0, :cond_e

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/Glass;->hasBackdrop()Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    :goto_d
    return v0

    :cond_e
    const/4 v0, 0x0

    goto :goto_d
.end method

.method hasPanel()Z
    .registers 2

    .prologue
    .line 2513
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->topPanel()Ldev/flexy/controlcenter/Panel;

    move-result-object v0

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    :goto_7
    return v0

    :cond_8
    const/4 v0, 0x0

    goto :goto_7
.end method

.method invalidateSoon()V
    .registers 3

    .prologue
    .line 5962
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->expansion:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_13

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_13

    iget v0, p0, Ldev/flexy/controlcenter/CCView;->soonCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->soonCount:I

    .line 5963
    :cond_13
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/CCView;->boostFrameRate(Z)V

    .line 5964
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->postInvalidateOnAnimation()V

    .line 5965
    return-void
.end method

.method isEditing()Z
    .registers 2

    .prologue
    .line 2552
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->editing:Z

    return v0
.end method

.method landscape()Z
    .registers 2

    .prologue
    .line 2082
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->landscape:Z

    return v0
.end method

.method languageChanged()V
    .registers 3

    .prologue
    .line 1673
    const/4 v0, 0x7

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/CCView;->bumpSerial(I)V

    .line 1675
    :try_start_4
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->fits:[Ldev/flexy/controlcenter/CCView$Fit;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1676
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->cuts:[Ldev/flexy/controlcenter/CCView$Cut;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1677
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->statusRow:Ldev/flexy/controlcenter/StatusRow;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/StatusRow;->languageChanged()V

    .line 1678
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/CCView;->endGesture(Z)V

    .line 1679
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->panels:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v1, v0

    :goto_22
    if-ltz v1, :cond_33

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->panels:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/Panel;

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/CCView;->removePanel(Ldev/flexy/controlcenter/Panel;)V

    add-int/lit8 v0, v1, -0x1

    move v1, v0

    goto :goto_22

    .line 1681
    :cond_33
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->editing:Z

    if-eqz v0, :cond_3b

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/CCView;->setEditing(Z)V

    .line 1682
    :cond_3b
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->layout:Ldev/flexy/controlcenter/Layout;

    if-eqz v0, :cond_47

    .line 1683
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->pages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 1684
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->relayout()V
    :try_end_47
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_47} :catch_4b

    .line 1689
    :cond_47
    :goto_47
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    .line 1690
    return-void

    .line 1686
    :catch_4b
    move-exception v0

    .line 1687
    const-string v1, "language changed"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_47
.end method

.method layout()Ldev/flexy/controlcenter/Layout;
    .registers 2

    .prologue
    .line 2305
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->layout:Ldev/flexy/controlcenter/Layout;

    return-object v0
.end method

.method liquid()Z
    .registers 2

    .prologue
    .line 5516
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    :goto_5
    return v0

    :cond_6
    const/4 v0, 0x0

    goto :goto_5
.end method

.method module(Ljava/lang/String;)Ldev/flexy/controlcenter/Module;
    .registers 8

    .prologue
    const/4 v3, 0x0

    .line 2438
    move v2, v3

    :goto_2
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->pages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v2, v0, :cond_30

    .line 2439
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->pages:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    move v4, v3

    .line 2440
    :goto_13
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-ge v4, v1, :cond_2c

    .line 2441
    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/flexy/controlcenter/Module;

    .line 2442
    iget-object v5, v1, Ldev/flexy/controlcenter/Module;->id:Ljava/lang/String;

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_28

    .line 2445
    :goto_27
    return-object v1

    .line 2440
    :cond_28
    add-int/lit8 v1, v4, 0x1

    move v4, v1

    goto :goto_13

    .line 2438
    :cond_2c
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_2

    .line 2445
    :cond_30
    const/4 v1, 0x0

    goto :goto_27
.end method

.method moduleAlpha()F
    .registers 2

    .prologue
    .line 5969
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->moduleAlpha:F

    return v0
.end method

.method moduleAt(FF)Ldev/flexy/controlcenter/Module;
    .registers 8

    .prologue
    .line 2450
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->page:I

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/CCView;->pageOffset(I)F

    move-result v0

    sub-float v2, p2, v0

    .line 2451
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->page:I

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/CCView;->modules(I)Ljava/util/List;

    move-result-object v3

    .line 2452
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v1, v0

    :goto_15
    if-ltz v1, :cond_32

    .line 2453
    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/Module;

    .line 2454
    iget-boolean v4, v0, Ldev/flexy/controlcenter/Module;->hidden:Z

    if-nez v4, :cond_2e

    iget-boolean v4, v0, Ldev/flexy/controlcenter/Module;->offGrid:Z

    if-nez v4, :cond_2e

    iget-object v4, v0, Ldev/flexy/controlcenter/Module;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v4, p1, v2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v4

    if-eqz v4, :cond_2e

    .line 2456
    :goto_2d
    return-object v0

    .line 2452
    :cond_2e
    add-int/lit8 v0, v1, -0x1

    move v1, v0

    goto :goto_15

    .line 2456
    :cond_32
    const/4 v0, 0x0

    goto :goto_2d
.end method

.method modules(I)Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List",
            "<",
            "Ldev/flexy/controlcenter/Module;",
            ">;"
        }
    .end annotation

    .prologue
    .line 2433
    if-ltz p1, :cond_13

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->pages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_13

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->pages:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    :goto_12
    return-object v0

    :cond_13
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    goto :goto_12
.end method

.method navBottom()I
    .registers 2

    .prologue
    .line 2109
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->navBottom:I

    return v0
.end method

.method public onApplyWindowInsets(Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .registers 6

    .prologue
    .line 2630
    :try_start_0
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_4a

    .line 2631
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object v0

    .line 2632
    if-eqz v0, :cond_4a

    .line 2634
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result v1

    invoke-static {}, Landroid/view/WindowInsets$Type;->displayCutout()I

    move-result v2

    or-int/2addr v1, v2

    .line 2633
    invoke-virtual {v0, v1}, Landroid/view/WindowInsets;->getInsetsIgnoringVisibility(I)Landroid/graphics/Insets;

    move-result-object v1

    .line 2636
    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v2

    .line 2635
    invoke-virtual {v0, v2}, Landroid/view/WindowInsets;->getInsetsIgnoringVisibility(I)Landroid/graphics/Insets;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Insets;->bottom:I

    .line 2637
    iget v2, v1, Landroid/graphics/Insets;->left:I

    iget-object v3, p0, Ldev/flexy/controlcenter/CCView;->safeInsets:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->left:I

    if-ne v2, v3, :cond_47

    iget v2, v1, Landroid/graphics/Insets;->right:I

    iget-object v3, p0, Ldev/flexy/controlcenter/CCView;->safeInsets:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->right:I

    if-ne v2, v3, :cond_47

    iget v2, v1, Landroid/graphics/Insets;->top:I

    iget-object v3, p0, Ldev/flexy/controlcenter/CCView;->safeInsets:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->top:I

    if-ne v2, v3, :cond_47

    iget v1, v1, Landroid/graphics/Insets;->bottom:I

    iget-object v2, p0, Ldev/flexy/controlcenter/CCView;->safeInsets:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->bottom:I

    if-ne v1, v2, :cond_47

    iget v1, p0, Ldev/flexy/controlcenter/CCView;->navBottom:I

    if-eq v0, v1, :cond_4a

    .line 2640
    :cond_47
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->requestLayout()V
    :try_end_4a
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_4a} :catch_4f

    .line 2651
    :cond_4a
    :goto_4a
    :try_start_4a
    invoke-super {p0, p1}, Landroid/view/View;->onApplyWindowInsets(Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    :try_end_4d
    .catch Ljava/lang/Throwable; {:try_start_4a .. :try_end_4d} :catch_5d

    move-result-object p1

    .line 2653
    :goto_4e
    return-object p1

    .line 2644
    :catch_4f
    move-exception v0

    .line 2645
    iget-boolean v1, p0, Ldev/flexy/controlcenter/CCView;->insetsFailed:Z

    if-nez v1, :cond_4a

    .line 2646
    const/4 v1, 0x1

    iput-boolean v1, p0, Ldev/flexy/controlcenter/CCView;->insetsFailed:Z

    .line 2647
    const-string v1, "insets"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_4a

    .line 2652
    :catch_5d
    move-exception v0

    goto :goto_4e
.end method

.method protected onAttachedToWindow()V
    .registers 5

    .prologue
    .line 1204
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 1206
    :try_start_3
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->readPeakHz()V

    .line 1207
    invoke-static {p0}, Ldev/flexy/controlcenter/Controls;->listen(Ldev/flexy/controlcenter/Controls$Listener;)V

    .line 1210
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->laidOrientation:I

    if-ltz v0, :cond_1a

    sget-object v0, Ldev/flexy/controlcenter/Controls;->now:Ldev/flexy/controlcenter/Controls$State;

    invoke-static {v0}, Ldev/flexy/controlcenter/StatusRow;->twoLines(Ldev/flexy/controlcenter/Controls$State;)Z

    move-result v0

    iget-boolean v1, p0, Ldev/flexy/controlcenter/CCView;->statusTwo:Z
    :try_end_15
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_15} :catch_4f

    if-eq v0, v1, :cond_1a

    .line 1212
    :try_start_17
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->layoutModules()V
    :try_end_1a
    .catch Ljava/lang/Throwable; {:try_start_17 .. :try_end_1a} :catch_48

    .line 1217
    :cond_1a
    :goto_1a
    :try_start_1a
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->backdrop:Ldev/flexy/controlcenter/BackdropPainter;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/BackdropPainter;->attach()V

    .line 1220
    invoke-static {p0}, Ldev/flexy/controlcenter/Backdrop;->listenEdge(Ldev/flexy/controlcenter/Backdrop$EdgeListener;)V

    .line 1222
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->followMode()Z

    .line 1224
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->glassTarget:I

    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->glassNeed()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->glassTarget:I

    .line 1225
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->prewarm:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/CCView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 1226
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->prewarm:Ljava/lang/Runnable;

    const-wide/16 v2, 0xc8

    invoke-virtual {p0, v0, v2, v3}, Ldev/flexy/controlcenter/CCView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1228
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->warmTiles:Ljava/lang/Runnable;

    const-wide/16 v2, 0xbb8

    invoke-virtual {p0, v0, v2, v3}, Ldev/flexy/controlcenter/CCView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1231
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->scheduleHidden()V

    .line 1237
    :goto_47
    return-void

    .line 1213
    :catch_48
    move-exception v0

    .line 1214
    const-string v1, "status lines"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_4e
    .catch Ljava/lang/Throwable; {:try_start_1a .. :try_end_4e} :catch_4f

    goto :goto_1a

    .line 1232
    :catch_4f
    move-exception v0

    .line 1233
    const-string v1, "attach"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_47
.end method

.method onBack()Z
    .registers 4

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 2537
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->topPanel()Ldev/flexy/controlcenter/Panel;

    move-result-object v2

    .line 2538
    if-eqz v2, :cond_12

    .line 2539
    invoke-virtual {v2, p0}, Ldev/flexy/controlcenter/Panel;->onBack(Ldev/flexy/controlcenter/CCView;)Z

    move-result v1

    if-nez v1, :cond_11

    invoke-virtual {p0, v2}, Ldev/flexy/controlcenter/CCView;->close(Ldev/flexy/controlcenter/Panel;)V

    .line 2546
    :cond_11
    :goto_11
    return v0

    .line 2542
    :cond_12
    iget-boolean v2, p0, Ldev/flexy/controlcenter/CCView;->editing:Z

    if-eqz v2, :cond_1a

    .line 2543
    invoke-virtual {p0, v1}, Ldev/flexy/controlcenter/CCView;->setEditing(Z)V

    goto :goto_11

    :cond_1a
    move v0, v1

    .line 2546
    goto :goto_11
.end method

.method public onControlsChanged()V
    .registers 3

    .prologue
    .line 1596
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->unchanged()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 1610
    :goto_6
    return-void

    .line 1600
    :cond_7
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->laidOrientation:I

    if-ltz v0, :cond_18

    sget-object v0, Ldev/flexy/controlcenter/Controls;->now:Ldev/flexy/controlcenter/Controls$State;

    invoke-static {v0}, Ldev/flexy/controlcenter/StatusRow;->twoLines(Ldev/flexy/controlcenter/Controls$State;)Z

    move-result v0

    iget-boolean v1, p0, Ldev/flexy/controlcenter/CCView;->statusTwo:Z

    if-eq v0, v1, :cond_18

    .line 1602
    :try_start_15
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->layoutModules()V
    :try_end_18
    .catch Ljava/lang/Throwable; {:try_start_15 .. :try_end_18} :catch_23

    .line 1607
    :cond_18
    :goto_18
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/CCView;->bumpSerial(I)V

    .line 1608
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    .line 1609
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->scheduleHidden()V

    goto :goto_6

    .line 1603
    :catch_23
    move-exception v0

    .line 1604
    const-string v1, "status lines"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_18
.end method

.method protected onDetachedFromWindow()V
    .registers 3

    .prologue
    .line 1558
    const/4 v0, 0x0

    :try_start_1
    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/CCView;->boostFrameRate(Z)V

    .line 1559
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->backdrop:Ldev/flexy/controlcenter/BackdropPainter;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/BackdropPainter;->detach()V

    .line 1561
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->backdrop:Ldev/flexy/controlcenter/BackdropPainter;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/BackdropPainter;->onBackdrop(Ldev/flexy/controlcenter/Backdrop$Snapshot;)V

    .line 1562
    invoke-static {p0}, Ldev/flexy/controlcenter/Controls;->unlisten(Ldev/flexy/controlcenter/Controls$Listener;)V

    .line 1564
    invoke-static {p0}, Ldev/flexy/controlcenter/Backdrop;->unlistenEdge(Ldev/flexy/controlcenter/Backdrop$EdgeListener;)V

    .line 1565
    const-string v0, "detached"

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/CCView;->dropEdge(Ljava/lang/String;)V

    .line 1566
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->longPress:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/CCView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 1567
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->prewarm:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/CCView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 1568
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->warmTiles:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/CCView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 1569
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->switchNow:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/CCView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 1570
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->swipeBack:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/CCView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 1571
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->recordLater:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/CCView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 1572
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->recordLaterQueued:Z

    .line 1573
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->ui:Landroid/os/Handler;

    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->hiddenRecord:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1574
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->hiddenQueued:Z

    .line 1575
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->ui:Landroid/os/Handler;

    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->rowsIdle:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1576
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->rowsIdleQueued:Z

    .line 1577
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->switchPending:Z

    .line 1578
    const/4 v0, 0x0

    sput-boolean v0, Ldev/flexy/controlcenter/CCView;->motionNow:Z

    .line 1580
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->contentNode:Landroid/graphics/RenderNode;

    if-eqz v0, :cond_5e

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->contentNode:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->discardDisplayList()V

    .line 1581
    :cond_5e
    const/high16 v0, -0x80000000

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->recSerial:I

    .line 1582
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->discardRows()V

    .line 1584
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->endForward()V
    :try_end_68
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_68} :catch_6c

    .line 1589
    :goto_68
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 1590
    return-void

    .line 1586
    :catch_6c
    move-exception v0

    .line 1587
    const-string v1, "detach"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_68
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 4

    .prologue
    .line 3011
    .line 3025
    # 3.78: GPU glass of the gallery search field follows the redraws
    invoke-static {}, Ldev/flexy/controlcenter/OwegvGpu;->frameStart()V

    :try_start_0
    # 3.33: through Privacy (blurred under its panel)
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/Privacy;->onDraw(Ldev/flexy/controlcenter/CCView;Landroid/graphics/Canvas;)V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3} :catch_4

    .line 3040
    :cond_3
    :goto_3
    invoke-static {p0}, Ldev/flexy/controlcenter/OwegvGpu;->frameEnd(Landroid/view/View;)V

    return-void

    .line 3026
    :catch_4
    move-exception v0

    .line 3027
    iget-boolean v1, p0, Ldev/flexy/controlcenter/CCView;->drawFailed:Z

    if-nez v1, :cond_3

    .line 3028
    const/4 v1, 0x1

    iput-boolean v1, p0, Ldev/flexy/controlcenter/CCView;->drawFailed:Z

    .line 3029
    const-string v1, "draw"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_3
.end method

.method public onEdge(Ldev/flexy/controlcenter/Backdrop$Snapshot;)V
    .registers 7

    .prologue
    .line 3596
    :try_start_0
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    if-nez v0, :cond_5

    .line 3619
    :cond_4
    :goto_4
    return-void

    .line 3597
    :cond_5
    if-eqz p1, :cond_b

    iget-object v0, p1, Ldev/flexy/controlcenter/Backdrop$Snapshot;->blurred:Landroid/graphics/Bitmap;

    if-nez v0, :cond_21

    .line 3598
    :cond_b
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/Glass;->setEdgeStrength(F)V

    .line 3599
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/Glass;->clearEdgeBackdrop()V

    .line 3600
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->invalidate()V
    :try_end_19
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_19} :catch_1a

    goto :goto_4

    .line 3616
    :catch_1a
    move-exception v0

    .line 3617
    const-string v1, "edge backdrop"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_4

    .line 3603
    :cond_21
    :try_start_21
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->bdMode:I

    if-nez v0, :cond_4

    sget-boolean v0, Ldev/flexy/controlcenter/CCView;->edgeRefract:Z

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 3604
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getDisplay()Landroid/view/Display;

    move-result-object v0

    if-eqz v0, :cond_4

    iget v0, p1, Ldev/flexy/controlcenter/Backdrop$Snapshot;->rotation:I

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Display;->getRotation()I

    move-result v1

    if-ne v0, v1, :cond_4

    .line 3609
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->shown()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-static {}, Ldev/flexy/controlcenter/CCView;->inMotion()Z

    move-result v0

    if-nez v0, :cond_4

    iget v0, p0, Ldev/flexy/controlcenter/CCView;->prog:F

    const/high16 v1, 0x3f800000    # 1.0f

    cmpg-float v0, v0, v1

    if-ltz v0, :cond_4

    .line 3610
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->edgeRect:Landroid/graphics/RectF;

    const/4 v1, 0x0

    const/4 v2, 0x0

    iget v3, p1, Ldev/flexy/controlcenter/Backdrop$Snapshot;->screenW:I

    int-to-float v3, v3

    iget v4, p1, Ldev/flexy/controlcenter/Backdrop$Snapshot;->screenH:I

    int-to-float v4, v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 3611
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->glass:Ldev/flexy/controlcenter/Glass;

    iget-object v1, p1, Ldev/flexy/controlcenter/Backdrop$Snapshot;->blurred:Landroid/graphics/Bitmap;

    iget-object v2, p0, Ldev/flexy/controlcenter/CCView;->edgeRect:Landroid/graphics/RectF;

    invoke-virtual {v0, v1, v2}, Ldev/flexy/controlcenter/Glass;->setEdgeBackdrop(Landroid/graphics/Bitmap;Landroid/graphics/RectF;)V

    .line 3612
    iget v0, p1, Ldev/flexy/controlcenter/Backdrop$Snapshot;->rotation:I

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->edgeCapRot:I

    .line 3614
    const/4 v0, 0x4

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/CCView;->bumpSerial(I)V

    .line 3615
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->invalidate()V
    :try_end_76
    .catch Ljava/lang/Throwable; {:try_start_21 .. :try_end_76} :catch_1a

    goto :goto_4
.end method

.method protected onLayout(ZIIII)V
    .registers 7

    .prologue
    .line 2670
    .line 2672
    :try_start_0
    invoke-direct/range {p0 .. p5}, Ldev/flexy/controlcenter/CCView;->layoutSafely(ZIIII)V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    .line 2676
    return-void

    .line 2674
    :catchall_4
    move-exception v0

    .line 2675
    throw v0
.end method

.method protected onMeasure(II)V
    .registers 4

    .prologue
    .line 2660
    .line 2662
    :try_start_0
    invoke-super {p0, p1, p2}, Landroid/view/View;->onMeasure(II)V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    .line 2666
    return-void

    .line 2664
    :catchall_4
    move-exception v0

    .line 2665
    throw v0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 8

    .prologue
    # 3.33: the privacy item and its panel first
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/Privacy;->touch(Ldev/flexy/controlcenter/CCView;Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :privacy_pass

    return v0

    :privacy_pass
    const/4 v5, 0x3

    const/4 v0, 0x1

    const/4 v4, 0x0

    .line 5989
    .line 5990
    iget v2, p0, Ldev/flexy/controlcenter/CCView;->target:I

    .line 5992
    const/4 v1, 0x1

    :try_start_6
    iput-boolean v1, p0, Ldev/flexy/controlcenter/CCView;->dispatching:Z

    .line 5993
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/CCView;->touch(Landroid/view/MotionEvent;)Z
    :try_end_b
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_b} :catch_20
    .catchall {:try_start_6 .. :try_end_b} :catchall_46

    move-result v0

    .line 6004
    iput-boolean v4, p0, Ldev/flexy/controlcenter/CCView;->dispatching:Z

    .line 6008
    invoke-static {v2}, Ldev/flexy/controlcenter/CCView;->onContent(I)Z

    move-result v1

    if-nez v1, :cond_1c

    iget v1, p0, Ldev/flexy/controlcenter/CCView;->target:I

    invoke-static {v1}, Ldev/flexy/controlcenter/CCView;->onContent(I)Z

    move-result v1

    if-eqz v1, :cond_1f

    :cond_1c
    invoke-direct {p0, v5}, Ldev/flexy/controlcenter/CCView;->bumpSerial(I)V

    .line 6002
    :cond_1f
    :goto_1f
    return v0

    .line 5994
    :catch_20
    move-exception v1

    .line 5995
    :try_start_21
    const-string v3, "touch"

    invoke-static {v3, v1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 5996
    const/4 v1, 0x0

    iput-boolean v1, p0, Ldev/flexy/controlcenter/CCView;->dispatching:Z
    :try_end_29
    .catchall {:try_start_21 .. :try_end_29} :catchall_46

    .line 5998
    const/4 v1, 0x1

    :try_start_2a
    invoke-direct {p0, v1}, Ldev/flexy/controlcenter/CCView;->endGesture(Z)V
    :try_end_2d
    .catch Ljava/lang/Throwable; {:try_start_2a .. :try_end_2d} :catch_41
    .catchall {:try_start_2a .. :try_end_2d} :catchall_46

    .line 6004
    :goto_2d
    iput-boolean v4, p0, Ldev/flexy/controlcenter/CCView;->dispatching:Z

    .line 6008
    invoke-static {v2}, Ldev/flexy/controlcenter/CCView;->onContent(I)Z

    move-result v1

    if-nez v1, :cond_3d

    iget v1, p0, Ldev/flexy/controlcenter/CCView;->target:I

    invoke-static {v1}, Ldev/flexy/controlcenter/CCView;->onContent(I)Z

    move-result v1

    if-eqz v1, :cond_1f

    :cond_3d
    invoke-direct {p0, v5}, Ldev/flexy/controlcenter/CCView;->bumpSerial(I)V

    goto :goto_1f

    .line 5999
    :catch_41
    move-exception v1

    .line 6000
    :try_start_42
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->clearGesture()V
    :try_end_45
    .catchall {:try_start_42 .. :try_end_45} :catchall_46

    goto :goto_2d

    .line 6004
    :catchall_46
    move-exception v0

    iput-boolean v4, p0, Ldev/flexy/controlcenter/CCView;->dispatching:Z

    .line 6008
    invoke-static {v2}, Ldev/flexy/controlcenter/CCView;->onContent(I)Z

    move-result v1

    if-nez v1, :cond_57

    iget v1, p0, Ldev/flexy/controlcenter/CCView;->target:I

    invoke-static {v1}, Ldev/flexy/controlcenter/CCView;->onContent(I)Z

    move-result v1

    if-eqz v1, :cond_5a

    :cond_57
    invoke-direct {p0, v5}, Ldev/flexy/controlcenter/CCView;->bumpSerial(I)V

    .line 6010
    :cond_5a
    throw v0
.end method

.method protected onVisibilityChanged(Landroid/view/View;I)V
    .registers 4

    .prologue
    .line 2007
    invoke-super {p0, p1, p2}, Landroid/view/View;->onVisibilityChanged(Landroid/view/View;I)V

    .line 2009
    if-ne p1, p0, :cond_e

    if-eqz p2, :cond_e

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->panels:Ljava/util/List;

    if-eqz v0, :cond_e

    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->onClosed()V

    .line 2010
    :cond_e
    return-void
.end method

.method open(Ldev/flexy/controlcenter/Panel;)V
    .registers 4

    .prologue
    .line 2481
    if-eqz p1, :cond_a

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->panels:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 2491
    :cond_a
    :goto_a
    return-void

    .line 2483
    :cond_b
    :try_start_b
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->panels:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2484
    invoke-virtual {p1, p0}, Ldev/flexy/controlcenter/Panel;->attach(Ldev/flexy/controlcenter/CCView;)V

    .line 2485
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->disallowShade()V
    :try_end_16
    .catch Ljava/lang/Throwable; {:try_start_b .. :try_end_16} :catch_1a

    .line 2490
    :goto_16
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    goto :goto_a

    .line 2486
    :catch_1a
    move-exception v0

    .line 2487
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->panels:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 2488
    const-string v1, "open panel"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_16
.end method

.method orientationSerial()I
    .registers 2

    .prologue
    .line 2087
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->orientationSerial:I

    return v0
.end method

.method page()I
    .registers 2

    .prologue
    .line 2411
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->page:I

    return v0
.end method

.method pageColumnAt(FF)I
    .registers 13

    .prologue
    const/high16 v9, 0x40000000    # 2.0f

    const/4 v0, -0x1

    const/high16 v8, 0x40800000    # 4.0f

    const/high16 v7, 0x41b00000    # 22.0f

    .line 5343
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->pageColumnShown()Z

    move-result v1

    if-nez v1, :cond_e

    .line 5364
    :cond_d
    :goto_d
    return v0

    .line 5344
    :cond_e
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->pageColumnItems()I

    move-result v3

    .line 5345
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->pageColumnX()F

    move-result v1

    .line 5348
    iget-boolean v2, p0, Ldev/flexy/controlcenter/CCView;->landscape:Z

    if-eqz v2, :cond_6e

    .line 5350
    iget v2, p0, Ldev/flexy/controlcenter/CCView;->pt:F

    mul-float/2addr v2, v7

    sub-float v2, v1, v2

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gridRight()F

    move-result v4

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gap()F

    move-result v5

    div-float/2addr v5, v8

    add-float/2addr v4, v5

    invoke-static {v2, v4}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 5351
    iget v4, p0, Ldev/flexy/controlcenter/CCView;->pt:F

    mul-float/2addr v4, v7

    add-float/2addr v1, v4

    iget v4, p0, Ldev/flexy/controlcenter/CCView;->screenW:I

    int-to-float v4, v4

    iget v5, p0, Ldev/flexy/controlcenter/CCView;->originX:F

    sub-float/2addr v4, v5

    iget-object v5, p0, Ldev/flexy/controlcenter/CCView;->safeInsets:Landroid/graphics/Rect;

    iget v5, v5, Landroid/graphics/Rect;->right:I

    int-to-float v5, v5

    sub-float/2addr v4, v5

    invoke-static {v1, v4}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 5356
    :goto_41
    cmpg-float v2, p1, v2

    if-ltz v2, :cond_d

    cmpl-float v1, p1, v1

    if-gtz v1, :cond_d

    .line 5357
    const v1, 0x42181eb8    # 38.03f

    iget v2, p0, Ldev/flexy/controlcenter/CCView;->pt:F

    mul-float/2addr v1, v2

    div-float v4, v1, v9

    .line 5358
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->pageColumnTop()F

    move-result v2

    .line 5359
    const/4 v1, 0x0

    :goto_56
    if-ge v1, v3, :cond_d

    .line 5360
    invoke-direct {p0, v1}, Ldev/flexy/controlcenter/CCView;->pageItemH(I)F

    move-result v5

    iget v6, p0, Ldev/flexy/controlcenter/CCView;->pt:F

    mul-float/2addr v5, v6

    .line 5361
    sub-float v6, v2, v4

    cmpl-float v6, p2, v6

    if-ltz v6, :cond_94

    add-float v6, v2, v5

    add-float/2addr v6, v4

    cmpg-float v6, p2, v6

    if-gtz v6, :cond_94

    move v0, v1

    goto :goto_d

    .line 5353
    :cond_6e
    iget v2, p0, Ldev/flexy/controlcenter/CCView;->pt:F

    mul-float/2addr v2, v7

    sub-float v2, v1, v2

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gridLeft()F

    move-result v4

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->u()F

    move-result v5

    mul-float/2addr v5, v8

    add-float/2addr v4, v5

    const/high16 v5, 0x40400000    # 3.0f

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gap()F

    move-result v6

    mul-float/2addr v5, v6

    add-float/2addr v4, v5

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gap()F

    move-result v5

    div-float/2addr v5, v8

    add-float/2addr v4, v5

    invoke-static {v2, v4}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 5354
    iget v4, p0, Ldev/flexy/controlcenter/CCView;->pt:F

    mul-float/2addr v4, v7

    add-float/2addr v1, v4

    goto :goto_41

    .line 5362
    :cond_94
    mul-float v6, v9, v4

    add-float/2addr v5, v6

    add-float/2addr v2, v5

    .line 5359
    add-int/lit8 v1, v1, 0x1

    goto :goto_56
.end method

.method pageColumnExtra()I
    .registers 4

    .prologue
    const/4 v0, 0x0

    .line 5037
    iget-boolean v1, p0, Ldev/flexy/controlcenter/CCView;->landscape:Z

    if-eqz v1, :cond_6

    .line 5041
    :goto_5
    return v0

    .line 5039
    :cond_6
    const/4 v1, 0x0

    :try_start_7
    invoke-static {p0}, Ldev/flexy/controlcenter/FeatureEdit;->extraPageSlots(Ldev/flexy/controlcenter/CCView;)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I
    :try_end_e
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_e} :catch_10

    move-result v0

    goto :goto_5

    .line 5040
    :catch_10
    move-exception v1

    goto :goto_5
.end method

.method pageColumnX()F
    .registers 5

    .prologue
    .line 2294
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->tablet:Z

    if-eqz v0, :cond_f

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gridRight()F

    move-result v0

    const/high16 v1, 0x41d80000    # 27.0f

    iget v2, p0, Ldev/flexy/controlcenter/CCView;->pt:F

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    .line 2299
    :goto_e
    return v0

    .line 2296
    :cond_f
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->wide:Z

    if-eqz v0, :cond_1d

    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->landscape:Z

    if-nez v0, :cond_1d

    iget v0, p0, Ldev/flexy/controlcenter/CCView;->wideColumnX:F

    iget v1, p0, Ldev/flexy/controlcenter/CCView;->originX:F

    sub-float/2addr v0, v1

    goto :goto_e

    .line 2297
    :cond_1d
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->landscape:Z

    if-nez v0, :cond_29

    const v0, 0x43bb1d71

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/CCView;->sx(F)F

    move-result v0

    goto :goto_e

    .line 2298
    :cond_29
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->gridRight()F

    move-result v0

    const v1, 0x41a0cccd    # 20.1f

    iget v2, p0, Ldev/flexy/controlcenter/CCView;->pt:F

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    .line 2299
    iget v1, p0, Ldev/flexy/controlcenter/CCView;->screenW:I

    int-to-float v1, v1

    iget v2, p0, Ldev/flexy/controlcenter/CCView;->originX:F

    sub-float/2addr v1, v2

    iget-object v2, p0, Ldev/flexy/controlcenter/CCView;->safeInsets:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->right:I

    int-to-float v2, v2

    sub-float/2addr v1, v2

    const/high16 v2, 0x41b00000    # 22.0f

    iget v3, p0, Ldev/flexy/controlcenter/CCView;->pt:F

    mul-float/2addr v2, v3

    sub-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    goto :goto_e
.end method

.method pageColumnY(I)F
    .registers 6

    .prologue
    .line 5099
    const/4 v1, 0x0

    .line 5100
    const/4 v0, 0x0

    :goto_2
    if-ge v0, p1, :cond_10

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/CCView;->pageItemH(I)F

    move-result v2

    const v3, 0x42181eb8    # 38.03f

    add-float/2addr v2, v3

    add-float/2addr v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 5101
    :cond_10
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->pageColumnTop()F

    move-result v0

    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/CCView;->pageItemH(I)F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    add-float/2addr v1, v2

    iget v2, p0, Ldev/flexy/controlcenter/CCView;->pt:F

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    return v0
.end method

.method pageCount()I
    .registers 2

    .prologue
    .line 2406
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->pages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method pageGlyph(I)Ljava/lang/String;
    .registers 6

    .prologue
    .line 2466
    if-nez p1, :cond_5

    const-string v0, "heart"

    .line 2474
    :goto_4
    return-object v0

    .line 2467
    :cond_5
    if-ltz p1, :cond_f

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->pages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_12

    :cond_f
    const-string v0, "circle.fill"

    goto :goto_4

    .line 2469
    :cond_12
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->pages:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 2470
    const/4 v1, 0x0

    move v2, v1

    :goto_1c
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-ge v2, v1, :cond_37

    .line 2471
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/flexy/controlcenter/Module;

    .line 2472
    iget-object v3, v1, Ldev/flexy/controlcenter/Module;->info:Ldev/flexy/controlcenter/Modules$Info;

    iget-object v3, v3, Ldev/flexy/controlcenter/Modules$Info;->pageGlyph:Ljava/lang/String;

    if-eqz v3, :cond_33

    iget-object v0, v1, Ldev/flexy/controlcenter/Module;->info:Ldev/flexy/controlcenter/Modules$Info;

    iget-object v0, v0, Ldev/flexy/controlcenter/Modules$Info;->pageGlyph:Ljava/lang/String;

    goto :goto_4

    .line 2470
    :cond_33
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_1c

    .line 2474
    :cond_37
    const-string v0, "circle.fill"

    goto :goto_4
.end method

.method pageHeight()F
    .registers 3

    .prologue
    .line 2415
    const/4 v0, 0x1

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getHeight()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-float v0, v0

    return v0
.end method

.method pageOffset(I)F
    .registers 4

    .prologue
    .line 2420
    int-to-float v0, p1

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->pageHeight()F

    move-result v1

    mul-float/2addr v0, v1

    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    iget v1, v1, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    sub-float/2addr v0, v1

    return v0
.end method

.method pageShare()F
    .registers 5

    .prologue
    const/high16 v1, 0x3f800000    # 1.0f

    .line 1435
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 1436
    iget-object v2, p0, Ldev/flexy/controlcenter/CCView;->swipe:Ldev/flexy/controlcenter/Glass$Spring;

    iget v2, v2, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    iget v3, p0, Ldev/flexy/controlcenter/CCView;->swipeSign:F

    mul-float/2addr v2, v3

    div-float v0, v2, v0

    invoke-static {v0}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v2

    .line 1439
    iget v3, p0, Ldev/flexy/controlcenter/CCView;->slide:F

    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->tablet:Z

    if-eqz v0, :cond_2d

    invoke-static {}, Ldev/flexy/controlcenter/PopNotif;->possible()Z

    move-result v0

    if-eqz v0, :cond_2d

    move v0, v1

    :goto_25
    mul-float/2addr v0, v2

    invoke-static {v3, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    sub-float v0, v1, v0

    return v0

    :cond_2d
    const v0, 0x3f19999a    # 0.6f

    goto :goto_25
.end method

.method perfBegin()V
    .registers 5

    .prologue
    const-wide/16 v2, 0x0

    const/4 v1, 0x0

    .line 1633
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->pfWhy:[I

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([II)V

    .line 1634
    iput v1, p0, Ldev/flexy/controlcenter/CCView;->pfMotion:I

    .line 1635
    iput v1, p0, Ldev/flexy/controlcenter/CCView;->pfHidden:I

    .line 1636
    iput v1, p0, Ldev/flexy/controlcenter/CCView;->pfRest:I

    .line 1637
    iput-wide v2, p0, Ldev/flexy/controlcenter/CCView;->pfMotionMaxNs:J

    .line 1638
    iput-wide v2, p0, Ldev/flexy/controlcenter/CCView;->pfHiddenMaxNs:J

    .line 1639
    return-void
.end method

.method perfNote()Ljava/lang/String;
    .registers 7

    .prologue
    .line 1643
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "content recorded in the motion "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Ldev/flexy/controlcenter/CCView;->pfMotion:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1644
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->pfWhy:[I

    iget v2, p0, Ldev/flexy/controlcenter/CCView;->pfMotion:I

    iget-wide v4, p0, Ldev/flexy/controlcenter/CCView;->pfMotionMaxNs:J

    invoke-static {v0, v1, v2, v4, v5}, Ldev/flexy/controlcenter/CCView;->appendWhy(Ljava/lang/StringBuilder;[IIJ)V

    .line 1645
    const-string v1, ", while hidden "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Ldev/flexy/controlcenter/CCView;->pfHidden:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1646
    iget v1, p0, Ldev/flexy/controlcenter/CCView;->pfHidden:I

    if-lez v1, :cond_45

    .line 1647
    const-string v1, " (slowest "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p0, Ldev/flexy/controlcenter/CCView;->pfHiddenMaxNs:J

    long-to-double v2, v2

    const-wide v4, 0x40f86a0000000000L    # 100000.0

    div-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    long-to-float v2, v2

    const/high16 v3, 0x41200000    # 10.0f

    div-float/2addr v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " ms)"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1649
    :cond_45
    const-string v1, ", at rest "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Ldev/flexy/controlcenter/CCView;->pfRest:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1650
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method plusRect()Landroid/graphics/RectF;
    .registers 2

    .prologue
    .line 2272
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->plusR:Landroid/graphics/RectF;

    return-object v0
.end method

.method powerPress()Ldev/flexy/controlcenter/Glass$Press;
    .registers 2

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->powerPress:Ldev/flexy/controlcenter/Glass$Press;

    return-object v0
.end method

.method powerRect()Landroid/graphics/RectF;
    .registers 2

    .prologue
    .line 2277
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->powerR:Landroid/graphics/RectF;

    return-object v0
.end method

.method prepareOpen()V
    .registers 1

    .prologue
    .line 1451
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->scheduleHidden()V

    .line 1452
    return-void
.end method

.method pt()F
    .registers 2

    .prologue
    .line 2034
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->pt:F

    return v0
.end method

.method refresh()V
    .registers 2

    .prologue
    .line 1614
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/CCView;->bumpSerial(I)V

    .line 1615
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    .line 1616
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->scheduleHidden()V

    .line 1617
    return-void
.end method

.method relayout()V
    .registers 5

    .prologue
    .line 2321
    :try_start_0
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->buildModules()V

    .line 2322
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->warmGlass()V

    .line 2323
    const/4 v0, -0x1

    iput v0, p0, Ldev/flexy/controlcenter/CCView;->laidW:I

    .line 2324
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->layoutModules()V

    .line 2325
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->page:I

    int-to-float v0, v0

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->pageHeight()F

    move-result v1

    mul-float/2addr v0, v1

    .line 2326
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    iget v1, v1, Ldev/flexy/controlcenter/Glass$Spring;->target:F

    cmpl-float v1, v1, v0

    if-nez v1, :cond_24

    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    iget v1, v1, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    cmpl-float v1, v1, v0

    if-eqz v1, :cond_2f

    .line 2327
    :cond_24
    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->scroll:Ldev/flexy/controlcenter/Glass$Spring;

    const v2, 0x3ee66666    # 0.45f

    const v3, 0x3f3851ec    # 0.72f

    invoke-virtual {v1, v0, v2, v3}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V
    :try_end_2f
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_2f} :catch_33

    .line 2332
    :cond_2f
    :goto_2f
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    .line 2333
    return-void

    .line 2329
    :catch_33
    move-exception v0

    .line 2330
    const-string v1, "relayout"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_2f
.end method

.method safeInsets()Landroid/graphics/Rect;
    .registers 2

    .prologue
    .line 2104
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->safeInsets:Landroid/graphics/Rect;

    return-object v0
.end method

.method saveLayout()V
    .registers 3

    .prologue
    .line 2336
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->layout:Ldev/flexy/controlcenter/Layout;

    if-eqz v0, :cond_d

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->layout:Ldev/flexy/controlcenter/Layout;

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/Layout;->save(Landroid/content/Context;)V

    .line 2337
    :cond_d
    return-void
.end method

.method screenHPt()F
    .registers 3

    .prologue
    .line 2096
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->frameH:F

    iget v1, p0, Ldev/flexy/controlcenter/CCView;->pt:F

    div-float/2addr v0, v1

    return v0
.end method

.method screenHeight()I
    .registers 2

    .prologue
    .line 2057
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->frameH:F

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method screenWPt()F
    .registers 3

    .prologue
    .line 2092
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->frameW:F

    iget v1, p0, Ldev/flexy/controlcenter/CCView;->pt:F

    div-float/2addr v0, v1

    return v0
.end method

.method screenWidth()I
    .registers 2

    .prologue
    .line 2052
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->frameW:F

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method setEditing(Z)V
    .registers 6

    .prologue
    const/high16 v0, 0x3f800000    # 1.0f

    .line 2560
    iget-boolean v1, p0, Ldev/flexy/controlcenter/CCView;->editing:Z

    if-ne p1, v1, :cond_7

    .line 2588
    :cond_6
    :goto_6
    return-void

    .line 2561
    :cond_7
    if-eqz p1, :cond_d

    iget-boolean v1, p0, Ldev/flexy/controlcenter/CCView;->landscape:Z

    if-nez v1, :cond_6

    .line 2565
    :cond_d
    iput-boolean p1, p0, Ldev/flexy/controlcenter/CCView;->editing:Z

    .line 2567
    iget-object v3, p0, Ldev/flexy/controlcenter/CCView;->editT:Ldev/flexy/controlcenter/Glass$Spring;

    if-eqz p1, :cond_42

    move v2, v0

    :goto_14
    if-eqz p1, :cond_45

    const v1, 0x3e99999a    # 0.3f

    .line 2568
    :goto_19
    if-eqz p1, :cond_1e

    const v0, 0x3f70a3d7    # 0.94f

    .line 2567
    :cond_1e
    invoke-virtual {v3, v2, v1, v0}, Ldev/flexy/controlcenter/Glass$Spring;->animateTo(FFF)V

    .line 2569
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 2570
    if-eqz p1, :cond_49

    .line 2572
    const-wide/16 v2, 0x1f4

    add-long/2addr v2, v0

    iput-wide v2, p0, Ldev/flexy/controlcenter/CCView;->editPulseT0:J

    .line 2573
    iput-wide v0, p0, Ldev/flexy/controlcenter/CCView;->editEnterMs:J

    .line 2574
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Ldev/flexy/controlcenter/CCView;->editExitMs:J

    .line 2580
    :goto_32
    if-eqz p1, :cond_37

    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->warmGlass()V

    .line 2581
    :cond_37
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/CCView;->endGesture(Z)V

    .line 2583
    :try_start_3b
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/FeatureEdit;->onEditingChanged(Ldev/flexy/controlcenter/CCView;Z)V
    :try_end_3e
    .catch Ljava/lang/Throwable; {:try_start_3b .. :try_end_3e} :catch_4c

    .line 2587
    :goto_3e
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    goto :goto_6

    .line 2567
    :cond_42
    const/4 v1, 0x0

    move v2, v1

    goto :goto_14

    :cond_45
    const v1, 0x3e75c28f    # 0.24f

    goto :goto_19

    .line 2576
    :cond_49
    iput-wide v0, p0, Ldev/flexy/controlcenter/CCView;->editExitMs:J

    goto :goto_32

    .line 2584
    :catch_4c
    move-exception v0

    .line 2585
    const-string v1, "edit changed"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_3e
.end method

.method setExpansion(FFZ)V
    .registers 13

    .prologue
    const-wide/16 v6, 0x0

    const/4 v1, 0x1

    const/4 v8, 0x0

    .line 1700
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->expansion:F

    cmpl-float v0, p1, v0

    if-nez v0, :cond_15

    iget v0, p0, Ldev/flexy/controlcenter/CCView;->slide:F

    cmpl-float v0, p2, v0

    if-nez v0, :cond_15

    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->tracking:Z

    if-ne p3, v0, :cond_15

    .line 1728
    :goto_14
    return-void

    .line 1701
    :cond_15
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->expansion:F

    cmpl-float v0, v0, v8

    if-lez v0, :cond_76

    move v0, v1

    .line 1702
    :goto_1c
    iget v2, p0, Ldev/flexy/controlcenter/CCView;->expansion:F

    .line 1703
    iput p1, p0, Ldev/flexy/controlcenter/CCView;->expansion:F

    .line 1704
    iput p2, p0, Ldev/flexy/controlcenter/CCView;->slide:F

    .line 1705
    iget-boolean v3, p0, Ldev/flexy/controlcenter/CCView;->tracking:Z

    if-eq p3, v3, :cond_47

    .line 1706
    iput-boolean p3, p0, Ldev/flexy/controlcenter/CCView;->tracking:Z

    .line 1709
    if-eqz p3, :cond_3f

    cmpl-float v3, v2, v8

    if-lez v3, :cond_3f

    iget v3, p0, Ldev/flexy/controlcenter/CCView;->prog:F

    sub-float v3, p1, v3

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const v4, 0x3b03126f    # 0.002f

    cmpl-float v3, v3, v4

    if-lez v3, :cond_3f

    iput-boolean v1, p0, Ldev/flexy/controlcenter/CCView;->catchUp:Z

    .line 1711
    :cond_3f
    if-eqz p3, :cond_47

    cmpl-float v3, v2, v8

    if-lez v3, :cond_47

    iput-boolean v1, p0, Ldev/flexy/controlcenter/CCView;->rowsCatch:Z

    .line 1716
    :cond_47
    cmpg-float v3, v2, v8

    if-gtz v3, :cond_63

    cmpl-float v3, p1, v8

    if-lez v3, :cond_63

    .line 1717
    invoke-static {}, Ldev/flexy/controlcenter/PanelSwitch;->sign()F

    move-result v3

    iput v3, p0, Ldev/flexy/controlcenter/CCView;->swipeSign:F

    .line 1718
    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->readVsync()V

    .line 1719
    iput-wide v6, p0, Ldev/flexy/controlcenter/CCView;->segAt:J

    .line 1720
    iput-wide v6, p0, Ldev/flexy/controlcenter/CCView;->segLastAt:J

    .line 1722
    const-wide/16 v4, 0x2

    iget-wide v6, p0, Ldev/flexy/controlcenter/CCView;->vsyncNs:J

    mul-long/2addr v4, v6

    iput-wide v4, p0, Ldev/flexy/controlcenter/CCView;->segIntervalNs:J

    .line 1724
    :cond_63
    cmpl-float v2, p1, v2

    if-eqz v2, :cond_69

    iput-boolean v1, p0, Ldev/flexy/controlcenter/CCView;->pullNew:Z

    .line 1726
    :cond_69
    if-eqz v0, :cond_72

    cmpg-float v0, p1, v8

    if-gtz v0, :cond_72

    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->onClosed()V

    .line 1727
    :cond_72
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    goto :goto_14

    .line 1701
    :cond_76
    const/4 v0, 0x0

    goto :goto_1c
.end method

.method setLayout(Ldev/flexy/controlcenter/Layout;)V
    .registers 2

    .prologue
    .line 2310
    if-nez p1, :cond_3

    .line 2313
    :goto_2
    return-void

    .line 2311
    :cond_3
    iput-object p1, p0, Ldev/flexy/controlcenter/CCView;->layout:Ldev/flexy/controlcenter/Layout;

    .line 2312
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->relayout()V

    goto :goto_2
.end method

.method setNotifMode(Z)V
    .registers 3

    .prologue
    .line 6454
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->notifMode:Z

    if-ne p1, v0, :cond_5

    .line 6462
    :goto_4
    return-void

    .line 6455
    :cond_5
    iput-boolean p1, p0, Ldev/flexy/controlcenter/CCView;->notifMode:Z

    .line 6456
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->swipeBack:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/CCView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 6457
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->switchNow:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/CCView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 6458
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->switchPending:Z

    .line 6460
    if-eqz p1, :cond_19

    invoke-direct {p0}, Ldev/flexy/controlcenter/CCView;->onClosed()V

    .line 6461
    :cond_19
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    goto :goto_4
.end method

.method shown()Z
    .registers 3

    .prologue
    .line 2023
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_19

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_19

    iget v0, p0, Ldev/flexy/controlcenter/CCView;->expansion:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_19

    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->notifMode:Z

    if-nez v0, :cond_19

    const/4 v0, 0x1

    :goto_18
    return v0

    :cond_19
    const/4 v0, 0x0

    goto :goto_18
.end method

.method sliderFill(Landroid/graphics/Canvas;Landroid/graphics/RectF;FFZI)V
    .registers 13

    .prologue
    const/high16 v5, 0x3f800000    # 1.0f

    .line 5912
    if-eqz p5, :cond_3e

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->path:Landroid/graphics/Path;

    invoke-static {v0, p2, p4}, Ldev/flexy/controlcenter/Capsule;->path(Landroid/graphics/Path;Landroid/graphics/RectF;F)Landroid/graphics/Path;

    .line 5917
    :goto_9
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->path2:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->rewind()V

    .line 5918
    iget v0, p2, Landroid/graphics/RectF;->bottom:F

    invoke-static {p3}, Ldev/flexy/controlcenter/Style;->clamp01(F)F

    move-result v1

    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result v2

    mul-float/2addr v1, v2

    sub-float v2, v0, v1

    .line 5919
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->path2:Landroid/graphics/Path;

    iget v1, p2, Landroid/graphics/RectF;->left:F

    sub-float/2addr v1, v5

    iget v3, p2, Landroid/graphics/RectF;->right:F

    add-float/2addr v3, v5

    iget v4, p2, Landroid/graphics/RectF;->bottom:F

    add-float/2addr v4, v5

    sget-object v5, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Path;->addRect(FFFFLandroid/graphics/Path$Direction;)V

    .line 5921
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->path2:Landroid/graphics/Path;

    iget-object v1, p0, Ldev/flexy/controlcenter/CCView;->path:Landroid/graphics/Path;

    sget-object v2, Landroid/graphics/Path$Op;->INTERSECT:Landroid/graphics/Path$Op;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->op(Landroid/graphics/Path;Landroid/graphics/Path$Op;)Z

    .line 5922
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->path2:Landroid/graphics/Path;

    invoke-virtual {p0, p6}, Ldev/flexy/controlcenter/CCView;->flat(I)Landroid/graphics/Paint;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 5923
    return-void

    .line 5914
    :cond_3e
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->rewind()V

    .line 5915
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->path:Landroid/graphics/Path;

    sget-object v1, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, p2, p4, p4, v1}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    goto :goto_9
.end method

.method statusInset()I
    .registers 2

    .prologue
    .line 2067
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->statusInset:I

    return v0
.end method

.method statusRowY()F
    .registers 3

    .prologue
    .line 2285
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->landscape:Z

    if-eqz v0, :cond_e

    const/high16 v0, 0x41fc0000    # 31.5f

    iget v1, p0, Ldev/flexy/controlcenter/CCView;->lift:F

    sub-float/2addr v0, v1

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v0

    :goto_d
    return v0

    :cond_e
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->tablet:Z

    if-eqz v0, :cond_19

    const/high16 v0, 0x42a30000    # 81.5f

    :goto_14
    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v0

    goto :goto_d

    :cond_19
    const v0, 0x42cb570a    # 101.67f

    goto :goto_14
.end method

.method statusTwoLines()Z
    .registers 2

    .prologue
    .line 2171
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->statusTwo:Z

    if-eqz v0, :cond_a

    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->landscape:Z

    if-nez v0, :cond_a

    const/4 v0, 0x1

    :goto_9
    return v0

    :cond_a
    const/4 v0, 0x0

    goto :goto_9
.end method

.method sx(F)F
    .registers 4

    .prologue
    .line 2039
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->pt:F

    mul-float/2addr v0, p1

    iget v1, p0, Ldev/flexy/controlcenter/CCView;->frameX:F

    add-float/2addr v0, v1

    iget v1, p0, Ldev/flexy/controlcenter/CCView;->originX:F

    sub-float/2addr v0, v1

    return v0
.end method

.method sy(F)F
    .registers 4

    .prologue
    .line 2044
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->pt:F

    mul-float/2addr v0, p1

    iget v1, p0, Ldev/flexy/controlcenter/CCView;->frameY:F

    add-float/2addr v0, v1

    iget v1, p0, Ldev/flexy/controlcenter/CCView;->originY:F

    sub-float/2addr v0, v1

    return v0
.end method

.method tablet()Z
    .registers 2

    .prologue
    .line 2062
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->tablet:Z

    return v0
.end method

.method text(FII)Landroid/text/TextPaint;
    .registers 6

    .prologue
    .line 5592
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->text:Landroid/text/TextPaint;

    iget v1, p0, Ldev/flexy/controlcenter/CCView;->pt:F

    mul-float/2addr v1, p1

    invoke-static {v0, v1, p1, p2, p3}, Ldev/flexy/controlcenter/Style;->text(Landroid/text/TextPaint;FFII)Landroid/text/TextPaint;

    move-result-object v0

    return-object v0
.end method

.method toPageY(IF)F
    .registers 4

    .prologue
    .line 2461
    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/CCView;->pageOffset(I)F

    move-result v0

    sub-float v0, p2, v0

    return v0
.end method

.method topPanel()Ldev/flexy/controlcenter/Panel;
    .registers 3

    .prologue
    .line 2506
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->panels:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v1, v0

    :goto_9
    if-ltz v1, :cond_24

    .line 2507
    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->panels:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/Panel;

    iget-boolean v0, v0, Ldev/flexy/controlcenter/Panel;->closing:Z

    if-nez v0, :cond_20

    iget-object v0, p0, Ldev/flexy/controlcenter/CCView;->panels:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/Panel;

    .line 2509
    :goto_1f
    return-object v0

    .line 2506
    :cond_20
    add-int/lit8 v0, v1, -0x1

    move v1, v0

    goto :goto_9

    .line 2509
    :cond_24
    const/4 v0, 0x0

    goto :goto_1f
.end method

.method u()F
    .registers 3

    .prologue
    const v1, 0x4288dc29    # 68.43f

    .line 2151
    iget-boolean v0, p0, Ldev/flexy/controlcenter/CCView;->landscape:Z

    if-eqz v0, :cond_e

    iget v0, p0, Ldev/flexy/controlcenter/CCView;->pt:F

    mul-float/2addr v0, v1

    iget v1, p0, Ldev/flexy/controlcenter/CCView;->gridS:F

    mul-float/2addr v0, v1

    :goto_d
    return v0

    :cond_e
    iget v0, p0, Ldev/flexy/controlcenter/CCView;->pt:F

    mul-float/2addr v0, v1

    goto :goto_d
.end method

.method static noteDim(F)V
    .registers 3

    const/4 v0, 0x0

    invoke-static {p0, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const v1, 0x3b03126f    # 0.002f

    cmpl-float v1, v0, v1

    if-gtz v1, :cond_drawn

    const/4 v0, 0x0

    :cond_drawn
    sput v0, Ldev/flexy/controlcenter/CCView;->shownDim:F

    return-void
.end method

.method static noteNoDim()V
    .registers 1

    const/4 v0, 0x0

    sput v0, Ldev/flexy/controlcenter/CCView;->shownDim:F

    return-void
.end method
