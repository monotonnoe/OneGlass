.class final Ldev/flexy/controlcenter/Privacy;
.super Ljava/lang/Object;
.source "Privacy.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/flexy/controlcenter/Privacy$Use;
    }
.end annotation


# static fields
.field private static final ANIM_MS:J = 0x104L

.field private static final BEHIND:I = -0x5a000000

.field private static final BLUR_PT:F = 22.0f

.field static final CAMERA:I = 0x0

.field private static final CAP:F = 0.705f

.field private static final CHEVRON:I = 0x3bffffff

.field private static final CHEVRON_H:F = 11.5f

.field private static final CHEVRON_W:F = 6.5f

.field private static final CIRCLE:F = 19.5f

.field private static final CLIP:Landroid/graphics/Path;

.field private static final COLOR:[I

.field private static final DIM:I = 0x40000000

.field private static final FADE_IN_MS:J = 0x104L

.field private static final FADE_OUT_MS:J = 0x208L

.field private static final GAP:F = 10.0f

.field private static final GLYPH:[Ljava/lang/String;

.field private static final ICON:F = 20.0f

.field private static final ICONS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/drawable/Drawable;",
            ">;"
        }
    .end annotation
.end field

.field private static final INK:[[F

.field private static final KIND:F = 13.0f

.field private static final KIND_COLOR:I = -0x33000001

.field private static final LABELS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/CharSequence;",
            ">;"
        }
    .end annotation
.end field

.field private static final LAUNCHABLE:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final LINE:I = 0x28ffffff

.field private static final LINE_Y:F = 107.5f

.field private static final LIST_PITCH:F = 44.0f

.field private static final LIST_Y:F = 132.25f

.field static final LOCATION:I = 0x2

.field private static final LOCATION_NOTED_MS:J = 0x1f40L

.field static final MIC:I = 0x1

.field private static final NAME:F = 15.5f

.field private static final OPS:[Ljava/lang/String;

.field private static final OPS_MONITOR:[Ljava/lang/String;

.field private static final OP_FLAGS_ALL:I = 0x1f

.field private static final PANEL_L:F = 17.75f

.field private static final PANEL_R:F = 375.25f

.field private static final POLL:Ljava/lang/Runnable;

.field private static final POLL_LATER:Ljava/lang/Runnable;

.field private static final QUERY_MS:J = 0x3e8L

.field private static final R:Landroid/graphics/RectF;

.field private static final REFRESH:Ljava/lang/Runnable;

.field private static final ROW_CX:F = 196.5f

.field private static final ROW_MAX_TEXT:F = 170.0f

.field private static final ROW_NAME:F = 15.0f

.field private static final ROW_Y:F = 67.0f

.field private static final TITLE:F = 17.0f

.field private static final TITLE_Y:F = 89.0f

.field private static askedAt:J

.field private static volatile asking:Z

.field private static bg:Landroid/os/Handler;

.field private static glyphsAdded:Z

.field private static monitorOps:Z

.field private static node:Landroid/graphics/RenderNode;

.field private static open:Z

.field private static pressRow:Z

.field private static rowA:F

.field private static rowAt:J

.field private static final rowHit:Landroid/graphics/RectF;

.field private static rowShown:Z

.field private static rowUse:Ldev/flexy/controlcenter/Privacy$Use;

.field private static stepAt:J

.field private static t:F

.field private static thread:Landroid/os/HandlerThread;

.field private static volatile uses:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldev/flexy/controlcenter/Privacy$Use;",
            ">;"
        }
    .end annotation
.end field

.field private static viewRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ldev/flexy/controlcenter/CCView;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 53
    const-string v0, "android:fine_location"

    const-string v1, "android:coarse_location"

    const-string v2, "android:camera"

    const-string v3, "android:record_audio"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/Privacy;->OPS:[Ljava/lang/String;

    .line 56
    const-string v5, "android:monitor_location"

    const-string v6, "android:monitor_location_high_power"

    const-string v1, "android:camera"

    const-string v2, "android:record_audio"

    const-string v3, "android:fine_location"

    const-string v4, "android:coarse_location"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/Privacy;->OPS_MONITOR:[Ljava/lang/String;

    .line 67
    const/16 v0, -0x60f6

    const v1, -0xf57b01

    const v2, -0xcf2ea8

    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/Privacy;->COLOR:[I

    .line 68
    const-string v0, "mic.fill"

    const-string v1, "location.fill"

    const-string v2, "video.fill"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/Privacy;->GLYPH:[Ljava/lang/String;

    .line 70
    const/4 v0, 0x2

    new-array v1, v0, [F

    fill-array-data v1, :array_a2

    new-array v2, v0, [F

    fill-array-data v2, :array_aa

    new-array v0, v0, [F

    fill-array-data v0, :array_b2

    filled-new-array {v1, v2, v0}, [[F

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/Privacy;->INK:[[F

    .line 115
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/Privacy;->uses:Ljava/util/List;

    .line 116
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/Privacy;->LAUNCHABLE:Ljava/util/Map;

    .line 117
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/Privacy;->LABELS:Ljava/util/Map;

    .line 118
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/Privacy;->ICONS:Ljava/util/Map;

    .line 123
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/Privacy;->viewRef:Ljava/lang/ref/WeakReference;

    .line 129
    new-instance v0, Ldev/flexy/controlcenter/Privacy$1;

    invoke-direct {v0}, Ldev/flexy/controlcenter/Privacy$1;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/Privacy;->REFRESH:Ljava/lang/Runnable;

    .line 138
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/Privacy;->monitorOps:Z

    .line 140
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/Privacy;->rowHit:Landroid/graphics/RectF;

    .line 147
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/Privacy;->R:Landroid/graphics/RectF;

    .line 148
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/Privacy;->CLIP:Landroid/graphics/Path;

    .line 207
    new-instance v0, Ldev/flexy/controlcenter/Privacy$3;

    invoke-direct {v0}, Ldev/flexy/controlcenter/Privacy$3;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/Privacy;->POLL:Ljava/lang/Runnable;

    .line 217
    new-instance v0, Ldev/flexy/controlcenter/Privacy$4;

    invoke-direct {v0}, Ldev/flexy/controlcenter/Privacy$4;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/Privacy;->POLL_LATER:Ljava/lang/Runnable;

    return-void

    nop

    :array_a2
    .array-data 4
        0x41280000    # 10.5f
        0x40e00000    # 7.0f
    .end array-data

    :array_aa
    .array-data 4
        0x40e00000    # 7.0f
        0x41280000    # 10.5f
    .end array-data

    :array_b2
    .array-data 4
        0x41100000    # 9.0f
        0x41080000    # 8.5f
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .line 150
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 151
    return-void
.end method

.method static synthetic access$000()Ljava/lang/ref/WeakReference;
    .registers 1

    .line 48
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->viewRef:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method static synthetic access$100(Landroid/content/Context;)Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 48
    invoke-static {p0}, Ldev/flexy/controlcenter/Privacy;->query(Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200()Ljava/util/List;
    .registers 1

    .line 48
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->uses:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$202(Ljava/util/List;)Ljava/util/List;
    .registers 1

    .line 48
    sput-object p0, Ldev/flexy/controlcenter/Privacy;->uses:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$300(Ljava/util/List;Ljava/util/List;)Z
    .registers 2

    .line 48
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/Privacy;->same(Ljava/util/List;Ljava/util/List;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$402(Z)Z
    .registers 1

    .line 48
    sput-boolean p0, Ldev/flexy/controlcenter/Privacy;->asking:Z

    return p0
.end method

.method static synthetic access$500()Ljava/lang/Runnable;
    .registers 1

    .line 48
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->POLL_LATER:Ljava/lang/Runnable;

    return-object v0
.end method

.method static synthetic access$600(Ldev/flexy/controlcenter/CCView;)V
    .registers 1

    .line 48
    invoke-static {p0}, Ldev/flexy/controlcenter/Privacy;->ask(Ldev/flexy/controlcenter/CCView;)V

    return-void
.end method

.method static synthetic access$700()Ljava/lang/Runnable;
    .registers 1

    .line 48
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->POLL:Ljava/lang/Runnable;

    return-object v0
.end method

.method private static addGlyphs()V
    .registers 8

    .line 379
    const-string v0, "video.fill"

    const-string v1, "location.fill"

    const-string v2, "mic.fill"

    sget-boolean v3, Ldev/flexy/controlcenter/Privacy;->glyphsAdded:Z

    if-eqz v3, :cond_b

    .line 380
    return-void

    .line 382
    :cond_b
    const/4 v3, 0x1

    sput-boolean v3, Ldev/flexy/controlcenter/Privacy;->glyphsAdded:Z

    .line 384
    :try_start_e
    const-string v4, "privacy.hand"

    const-string v5, "M512-40q-82 0-154-37.5T240-182L63-442q-7-10-5.5-21.5T67-483q20-21 49.5-24t53.5 14l110 76v-383q0-17 11.5-28.5T320-840q17 0 28.5 11.5T360-800v320h80v-400q0-17 11.5-28.5T480-920q17 0 28.5 11.5T520-880v400h80v-360q0-17 11.5-28.5T640-880q17 0 28.5 11.5T680-840v360h80v-280q0-17 11.5-28.5T800-800q17 0 28.5 11.5T840-760v392q0 137-95.5 232.5T512-40Z"

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static {v4, v3, v5, v7, v6}, Ldev/flexy/controlcenter/GlyphData;->add(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;F)V

    .line 385
    invoke-static {v2}, Ldev/flexy/controlcenter/GlyphData;->has(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_22

    .line 386
    const-string v4, "M395-435q-35-35-35-85v-240q0-50 35-85t85-35q50 0 85 35t35 85v240q0 50-35 85t-85 35q-50 0-85-35Zm45 275v-83q-92-13-157.5-78T203-479q-2-17 9-29t28-12q17 0 28.5 11.5T284-480q14 70 69.5 115T480-320q72 0 127-45.5T676-480q4-17 15.5-28.5T720-520q17 0 28 12t9 29q-14 91-79 157t-158 79v83q0 17-11.5 28.5T480-120q-17 0-28.5-11.5T440-160Z"

    invoke-static {v2, v3, v4, v7, v6}, Ldev/flexy/controlcenter/GlyphData;->add(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;F)V

    .line 388
    :cond_22
    invoke-static {v1}, Ldev/flexy/controlcenter/GlyphData;->has(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2d

    .line 389
    const-string v2, "M402-402 143-507q-13-5-19-15.5t-6-21.5q0-11 6.5-21.5T144-581l614-228q12-5 23-2t19 11q8 8 11 19t-2 23L581-144q-5 13-15.5 19.5T544-118q-11 0-21.5-6T507-143L402-402Z"

    invoke-static {v1, v3, v2, v7, v6}, Ldev/flexy/controlcenter/GlyphData;->add(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;F)V

    .line 391
    :cond_2d
    invoke-static {v0}, Ldev/flexy/controlcenter/GlyphData;->has(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_38

    .line 392
    const-string v1, "M160-160q-33 0-56.5-23.5T80-240v-480q0-33 23.5-56.5T160-800h480q33 0 56.5 23.5T720-720v180l126-126q10-10 22-5t12 19v344q0 14-12 19t-22-5L720-420v180q0 33-23.5 56.5T640-160H160Z"

    invoke-static {v0, v3, v1, v7, v6}, Ldev/flexy/controlcenter/GlyphData;->add(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;F)V
    :try_end_38
    .catchall {:try_start_e .. :try_end_38} :catchall_39

    .line 396
    :cond_38
    goto :goto_3f

    .line 394
    :catchall_39
    move-exception v0

    .line 395
    const-string v1, "privacy glyphs"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 397
    :goto_3f
    return-void
.end method

.method private static ask(Ldev/flexy/controlcenter/CCView;)V
    .registers 7

    .line 156
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 157
    sget-boolean v2, Ldev/flexy/controlcenter/Privacy;->asking:Z

    if-nez v2, :cond_6a

    sget-wide v2, Ldev/flexy/controlcenter/Privacy;->askedAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x3e8

    cmp-long v2, v2, v4

    if-gez v2, :cond_13

    goto :goto_6a

    .line 160
    :cond_13
    sput-wide v0, Ldev/flexy/controlcenter/Privacy;->askedAt:J

    .line 161
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/Privacy;->asking:Z

    .line 162
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/Privacy;->viewRef:Ljava/lang/ref/WeakReference;

    .line 163
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_32

    .line 164
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    goto :goto_36

    :cond_32
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getContext()Landroid/content/Context;

    move-result-object p0

    .line 166
    :goto_36
    :try_start_36
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->bg:Landroid/os/Handler;

    if-nez v0, :cond_55

    .line 167
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "cc-privacy"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    sput-object v0, Ldev/flexy/controlcenter/Privacy;->thread:Landroid/os/HandlerThread;

    .line 168
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->thread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 169
    new-instance v0, Landroid/os/Handler;

    sget-object v1, Ldev/flexy/controlcenter/Privacy;->thread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Ldev/flexy/controlcenter/Privacy;->bg:Landroid/os/Handler;

    .line 171
    :cond_55
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->bg:Landroid/os/Handler;

    new-instance v1, Ldev/flexy/controlcenter/Privacy$2;

    invoke-direct {v1, p0}, Ldev/flexy/controlcenter/Privacy$2;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_5f
    .catchall {:try_start_36 .. :try_end_5f} :catchall_60

    .line 204
    goto :goto_69

    .line 201
    :catchall_60
    move-exception p0

    .line 202
    const/4 v0, 0x0

    sput-boolean v0, Ldev/flexy/controlcenter/Privacy;->asking:Z

    .line 203
    const-string v0, "privacy thread"

    invoke-static {v0, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 205
    :goto_69
    return-void

    .line 158
    :cond_6a
    :goto_6a
    return-void
.end method

.method private static call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 375
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, p1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    new-array v0, v1, [Ljava/lang/Object;

    invoke-virtual {p1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static drawIcon(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;Landroid/graphics/RectF;FF)V
    .registers 10

    .line 573
    if-nez p1, :cond_3

    .line 574
    return-void

    .line 576
    :cond_3
    invoke-virtual {p0}, Landroid/graphics/Canvas;->save()I

    move-result v0

    .line 577
    sget-object v1, Ldev/flexy/controlcenter/Privacy;->CLIP:Landroid/graphics/Path;

    invoke-static {v1, p2, p3}, Ldev/flexy/controlcenter/ContinuousCorners;->path(Landroid/graphics/Path;Landroid/graphics/RectF;F)Landroid/graphics/Path;

    .line 578
    sget-object p3, Ldev/flexy/controlcenter/Privacy;->CLIP:Landroid/graphics/Path;

    invoke-virtual {p0, p3}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 579
    const/high16 p3, 0x437f0000    # 255.0f

    mul-float/2addr p4, p3

    invoke-static {p4}, Ljava/lang/Math;->round(F)I

    move-result p3

    .line 580
    instance-of p4, p1, Landroid/graphics/drawable/AdaptiveIconDrawable;

    if-eqz p4, :cond_68

    .line 582
    check-cast p1, Landroid/graphics/drawable/AdaptiveIconDrawable;

    .line 583
    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result p4

    const/high16 v1, 0x42d80000    # 108.0f

    mul-float/2addr p4, v1

    const/high16 v1, 0x42900000    # 72.0f

    div-float/2addr p4, v1

    .line 584
    invoke-virtual {p2}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float v2, p4, v2

    sub-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 585
    invoke-virtual {p2}, Landroid/graphics/RectF;->centerY()F

    move-result p2

    sub-float/2addr p2, v2

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    .line 586
    invoke-static {p4}, Ljava/lang/Math;->round(F)I

    move-result p4

    .line 587
    invoke-virtual {p1}, Landroid/graphics/drawable/AdaptiveIconDrawable;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 588
    invoke-virtual {p1}, Landroid/graphics/drawable/AdaptiveIconDrawable;->getForeground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 589
    if-eqz v2, :cond_59

    .line 590
    add-int v3, v1, p4

    add-int v4, p2, p4

    invoke-virtual {v2, v1, p2, v3, v4}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 591
    invoke-virtual {v2, p3}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 592
    invoke-virtual {v2, p0}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 594
    :cond_59
    if-eqz p1, :cond_67

    .line 595
    add-int v2, v1, p4

    add-int/2addr p4, p2

    invoke-virtual {p1, v1, p2, v2, p4}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 596
    invoke-virtual {p1, p3}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 597
    invoke-virtual {p1, p0}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 599
    :cond_67
    goto :goto_89

    .line 600
    :cond_68
    iget p4, p2, Landroid/graphics/RectF;->left:F

    invoke-static {p4}, Ljava/lang/Math;->round(F)I

    move-result p4

    iget v1, p2, Landroid/graphics/RectF;->top:F

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    iget v2, p2, Landroid/graphics/RectF;->right:F

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    iget p2, p2, Landroid/graphics/RectF;->bottom:F

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-virtual {p1, p4, v1, v2, p2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 601
    invoke-virtual {p1, p3}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 602
    invoke-virtual {p1, p0}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 604
    :goto_89
    invoke-virtual {p0, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 605
    return-void
.end method

.method private static drawPanel(Ldev/flexy/controlcenter/CCView;Landroid/graphics/Canvas;F)V
    .registers 29

    .line 525
    move-object/from16 v6, p0

    move-object/from16 v14, p1

    move/from16 v15, p2

    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v5

    .line 526
    const/high16 v0, 0x40000000    # 2.0f

    invoke-static {v0, v15}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v0

    invoke-virtual {v14, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 527
    const/high16 v0, 0x418e0000    # 17.75f

    invoke-virtual {v6, v0}, Ldev/flexy/controlcenter/CCView;->sx(F)F

    move-result v4

    .line 528
    const v0, 0x43bba000    # 375.25f

    invoke-virtual {v6, v0}, Ldev/flexy/controlcenter/CCView;->sx(F)F

    move-result v3

    .line 529
    add-float v0, v4, v3

    const/high16 v16, 0x40000000    # 2.0f

    div-float v17, v0, v16

    .line 530
    const/4 v0, -0x1

    invoke-static {v0, v15}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v2

    .line 531
    const/high16 v0, 0x42b20000    # 89.0f

    invoke-virtual {v6, v0}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v0

    .line 532
    const/high16 v1, 0x41280000    # 10.5f

    mul-float/2addr v1, v5

    add-float v9, v4, v1

    const v1, 0x4154cccd    # 13.3f

    mul-float v11, v5, v1

    const/high16 v1, 0x418c0000    # 17.5f

    mul-float v12, v5, v1

    const-string v8, "privacy.hand"

    move-object/from16 v7, p1

    move v10, v0

    move v13, v2

    invoke-static/range {v7 .. v13}, Ldev/flexy/controlcenter/Glyphs;->drawInkFit(Landroid/graphics/Canvas;Ljava/lang/String;FFFFI)V

    .line 533
    const/high16 v1, 0x41880000    # 17.0f

    const/16 v7, 0x28a

    invoke-virtual {v6, v1, v7, v2}, Ldev/flexy/controlcenter/CCView;->text(FII)Landroid/text/TextPaint;

    move-result-object v1

    .line 534
    const-string v7, "\u041a\u043e\u043d\u0444\u0438\u0434\u0435\u043d\u0446\u0438\u0430\u043b\u044c\u043d\u043e\u0441\u0442\u044c"

    const-string v8, "Privacy"

    invoke-static {v7, v8}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const/high16 v8, 0x41ec0000    # 29.5f

    mul-float/2addr v8, v5

    add-float/2addr v8, v4

    const v9, 0x413fc28f    # 11.985f

    mul-float/2addr v9, v5

    div-float v9, v9, v16

    add-float/2addr v0, v9

    invoke-virtual {v14, v7, v8, v0, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 535
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->R:Landroid/graphics/RectF;

    const/high16 v1, 0x42d70000    # 107.5f

    invoke-virtual {v6, v1}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v7

    invoke-virtual {v6, v1}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v1

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-static {v8, v5}, Ljava/lang/Math;->max(FF)F

    move-result v8

    add-float/2addr v1, v8

    invoke-virtual {v0, v4, v7, v3, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 536
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->R:Landroid/graphics/RectF;

    const v1, 0x28ffffff

    invoke-static {v1, v15}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v1

    invoke-virtual {v6, v1}, Ldev/flexy/controlcenter/CCView;->flat(I)Landroid/graphics/Paint;

    move-result-object v1

    invoke-virtual {v14, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 537
    sget-object v13, Ldev/flexy/controlcenter/Privacy;->uses:Ljava/util/List;

    .line 538
    const/16 v18, 0x0

    move/from16 v12, v18

    :goto_92
    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v0

    if-ge v12, v0, :cond_1ad

    const/4 v0, 0x6

    if-ge v12, v0, :cond_1ad

    .line 539
    invoke-interface {v13, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v11, v0

    check-cast v11, Ldev/flexy/controlcenter/Privacy$Use;

    .line 540
    int-to-float v0, v12

    const/high16 v1, 0x42300000    # 44.0f

    mul-float/2addr v0, v1

    const v1, 0x43044000    # 132.25f

    add-float/2addr v0, v1

    invoke-virtual {v6, v0}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v19

    .line 541
    const/high16 v0, 0x41a00000    # 20.0f

    mul-float/2addr v0, v5

    .line 542
    sget-object v1, Ldev/flexy/controlcenter/Privacy;->R:Landroid/graphics/RectF;

    mul-float v7, v5, v16

    add-float/2addr v7, v4

    div-float v8, v0, v16

    sub-float v9, v19, v8

    add-float/2addr v0, v7

    add-float v8, v19, v8

    invoke-virtual {v1, v7, v9, v0, v8}, Landroid/graphics/RectF;->set(FFFF)V

    .line 543
    iget-object v0, v11, Ldev/flexy/controlcenter/Privacy$Use;->icon:Landroid/graphics/drawable/Drawable;

    sget-object v1, Ldev/flexy/controlcenter/Privacy;->R:Landroid/graphics/RectF;

    const/high16 v7, 0x40900000    # 4.5f

    mul-float/2addr v7, v5

    invoke-static {v14, v0, v1, v7, v15}, Ldev/flexy/controlcenter/Privacy;->drawIcon(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;Landroid/graphics/RectF;FF)V

    .line 544
    const/high16 v0, 0x41700000    # 15.0f

    const/16 v10, 0x190

    invoke-virtual {v6, v0, v10, v2}, Ldev/flexy/controlcenter/CCView;->text(FII)Landroid/text/TextPaint;

    move-result-object v0

    .line 545
    const/high16 v1, 0x41fc0000    # 31.5f

    mul-float/2addr v1, v5

    add-float/2addr v1, v4

    .line 546
    const/high16 v7, 0x41040000    # 8.25f

    mul-float/2addr v7, v5

    sub-float v20, v17, v7

    .line 547
    iget-object v7, v11, Ldev/flexy/controlcenter/Privacy$Use;->label:Ljava/lang/CharSequence;

    const/high16 v8, 0x41200000    # 10.0f

    mul-float/2addr v8, v5

    sub-float v8, v20, v8

    sub-float/2addr v8, v1

    sget-object v9, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v7, v0, v8, v9}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v7

    invoke-interface {v7}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v7

    .line 548
    const v8, 0x41293333    # 10.575f

    mul-float/2addr v8, v5

    div-float v8, v8, v16

    add-float v8, v19, v8

    invoke-virtual {v14, v7, v1, v8, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 549
    const/high16 v0, 0x41980000    # 19.0f

    mul-float v21, v5, v0

    .line 550
    div-float v7, v21, v16

    add-float v9, v20, v7

    sget-object v0, Ldev/flexy/controlcenter/Privacy;->COLOR:[I

    iget v1, v11, Ldev/flexy/controlcenter/Privacy$Use;->type:I

    aget v0, v0, v1

    invoke-static {v0, v15}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v8

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v22, v2

    move v2, v9

    move/from16 v23, v3

    move/from16 v3, v19

    move/from16 v24, v4

    move v4, v7

    move/from16 v25, v5

    move v5, v8

    invoke-virtual/range {v0 .. v5}, Ldev/flexy/controlcenter/CCView;->fillCircle(Landroid/graphics/Canvas;FFFI)V

    .line 551
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->GLYPH:[Ljava/lang/String;

    iget v1, v11, Ldev/flexy/controlcenter/Privacy$Use;->type:I

    aget-object v8, v0, v1

    sget-object v0, Ldev/flexy/controlcenter/Privacy;->INK:[[F

    iget v1, v11, Ldev/flexy/controlcenter/Privacy$Use;->type:I

    aget-object v0, v0, v1

    aget v0, v0, v18

    mul-float v0, v0, v25

    const v1, 0x3f7851ec    # 0.97f

    mul-float/2addr v0, v1

    sget-object v2, Ldev/flexy/controlcenter/Privacy;->INK:[[F

    iget v3, v11, Ldev/flexy/controlcenter/Privacy$Use;->type:I

    aget-object v2, v2, v3

    const/4 v3, 0x1

    aget v2, v2, v3

    mul-float v2, v2, v25

    mul-float/2addr v1, v2

    move-object/from16 v7, p1

    move v2, v10

    move/from16 v10, v19

    move-object v3, v11

    move v11, v0

    move v0, v12

    move v12, v1

    move-object v1, v13

    move/from16 v13, v22

    invoke-static/range {v7 .. v13}, Ldev/flexy/controlcenter/Glyphs;->drawInkFit(Landroid/graphics/Canvas;Ljava/lang/String;FFFFI)V

    .line 553
    const v4, -0x33000001    # -1.3421772E8f

    invoke-static {v4, v15}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v4

    const/high16 v5, 0x41500000    # 13.0f

    invoke-virtual {v6, v5, v2, v4}, Ldev/flexy/controlcenter/CCView;->text(FII)Landroid/text/TextPaint;

    move-result-object v2

    .line 554
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget v5, v3, Ldev/flexy/controlcenter/Privacy$Use;->type:I

    invoke-static {v5}, Ldev/flexy/controlcenter/Privacy;->kind(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-boolean v3, v3, Ldev/flexy/controlcenter/Privacy$Use;->active:Z

    if-eqz v3, :cond_170

    const-string v3, ""

    goto :goto_178

    :cond_170
    const-string v3, ", \u043d\u0435\u0434\u0430\u0432\u043d\u043e"

    const-string v5, ", recently"

    invoke-static {v3, v5}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :goto_178
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 555
    add-float v20, v20, v21

    const/high16 v4, 0x41000000    # 8.0f

    mul-float v5, v25, v4

    add-float v4, v20, v5

    .line 556
    sub-float v5, v23, v4

    sget-object v7, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v3, v2, v5, v7}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    .line 557
    const v5, 0x4112a3d7    # 9.165f

    mul-float v5, v5, v25

    div-float v5, v5, v16

    add-float v5, v19, v5

    invoke-virtual {v14, v3, v4, v5, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 538
    add-int/lit8 v12, v0, 0x1

    move-object v13, v1

    move/from16 v2, v22

    move/from16 v3, v23

    move/from16 v4, v24

    move/from16 v5, v25

    goto/16 :goto_92

    .line 559
    :cond_1ad
    return-void
.end method

.method static drawRow(Ldev/flexy/controlcenter/CCView;Landroid/graphics/Canvas;F)V
    .registers 30

    .line 462
    move-object/from16 v0, p0

    const/4 v7, 0x0

    :try_start_3
    invoke-static {}, Ldev/flexy/controlcenter/Privacy;->addGlyphs()V

    .line 463
    invoke-static/range {p0 .. p0}, Ldev/flexy/controlcenter/Privacy;->ask(Ldev/flexy/controlcenter/CCView;)V

    .line 464
    sget-object v1, Ldev/flexy/controlcenter/Privacy;->uses:Ljava/util/List;

    .line 465
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_14

    move-object v8, v3

    goto :goto_1b

    :cond_14
    invoke-interface {v1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/flexy/controlcenter/Privacy$Use;

    move-object v8, v1

    .line 466
    :goto_1b
    if-eqz v8, :cond_1f

    .line 467
    sput-object v8, Ldev/flexy/controlcenter/Privacy;->rowUse:Ldev/flexy/controlcenter/Privacy$Use;

    .line 469
    :cond_1f
    const/4 v1, 0x0

    if-eqz v8, :cond_25

    const/high16 v2, 0x3f800000    # 1.0f

    goto :goto_26

    :cond_25
    move v2, v1

    .line 470
    :goto_26
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    .line 471
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->privacyShown()F

    move-result v6

    const v9, 0x3c23d70a    # 0.01f

    cmpg-float v6, v6, v9

    const-wide/16 v9, 0x0

    if-lez v6, :cond_76

    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->landscape()Z

    move-result v6

    if-eqz v6, :cond_3e

    goto :goto_76

    .line 474
    :cond_3e
    sget v6, Ldev/flexy/controlcenter/Privacy;->rowA:F

    cmpl-float v6, v6, v2

    if-eqz v6, :cond_78

    .line 475
    sget-wide v11, Ldev/flexy/controlcenter/Privacy;->rowAt:J

    cmp-long v6, v11, v9

    if-nez v6, :cond_4c

    move-wide v11, v9

    goto :goto_56

    :cond_4c
    sget-wide v11, Ldev/flexy/controlcenter/Privacy;->rowAt:J

    sub-long v11, v4, v11

    const-wide/16 v13, 0x32

    invoke-static {v13, v14, v11, v12}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v11

    .line 476
    :goto_56
    sget v6, Ldev/flexy/controlcenter/Privacy;->rowA:F

    cmpl-float v6, v2, v6

    if-lez v6, :cond_68

    sget v6, Ldev/flexy/controlcenter/Privacy;->rowA:F

    long-to-float v11, v11

    const/high16 v12, 0x43820000    # 260.0f

    div-float/2addr v11, v12

    add-float/2addr v6, v11

    invoke-static {v2, v6}, Ljava/lang/Math;->min(FF)F

    move-result v6

    goto :goto_73

    .line 477
    :cond_68
    sget v6, Ldev/flexy/controlcenter/Privacy;->rowA:F

    long-to-float v11, v11

    const/high16 v12, 0x44020000    # 520.0f

    div-float/2addr v11, v12

    sub-float/2addr v6, v11

    invoke-static {v2, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    :goto_73
    sput v6, Ldev/flexy/controlcenter/Privacy;->rowA:F

    goto :goto_78

    .line 473
    :cond_76
    :goto_76
    sput v2, Ldev/flexy/controlcenter/Privacy;->rowA:F

    .line 479
    :cond_78
    :goto_78
    sget v6, Ldev/flexy/controlcenter/Privacy;->rowA:F

    cmpl-float v2, v6, v2

    if-eqz v2, :cond_9a

    .line 481
    sput-wide v4, Ldev/flexy/controlcenter/Privacy;->rowAt:J

    .line 482
    sget-object v2, Ldev/flexy/controlcenter/Privacy;->viewRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    if-eq v2, v0, :cond_8f

    .line 483
    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v2, Ldev/flexy/controlcenter/Privacy;->viewRef:Ljava/lang/ref/WeakReference;

    .line 485
    :cond_8f
    sget-object v2, Ldev/flexy/controlcenter/Privacy;->REFRESH:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Ldev/flexy/controlcenter/CCView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 486
    sget-object v2, Ldev/flexy/controlcenter/Privacy;->REFRESH:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Ldev/flexy/controlcenter/CCView;->postOnAnimation(Ljava/lang/Runnable;)V

    goto :goto_9c

    .line 488
    :cond_9a
    sput-wide v9, Ldev/flexy/controlcenter/Privacy;->rowAt:J

    .line 490
    :goto_9c
    sget v2, Ldev/flexy/controlcenter/Privacy;->rowA:F

    cmpg-float v1, v2, v1

    if-gtz v1, :cond_a4

    .line 491
    sput-object v3, Ldev/flexy/controlcenter/Privacy;->rowUse:Ldev/flexy/controlcenter/Privacy$Use;

    .line 493
    :cond_a4
    sget-object v9, Ldev/flexy/controlcenter/Privacy;->rowUse:Ldev/flexy/controlcenter/Privacy$Use;

    .line 494
    if-eqz v9, :cond_19d

    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->landscape()Z

    move-result v1

    if-eqz v1, :cond_b0

    goto/16 :goto_19d

    .line 498
    :cond_b0
    sget v1, Ldev/flexy/controlcenter/Privacy;->rowA:F

    sget v2, Ldev/flexy/controlcenter/Privacy;->rowA:F

    mul-float/2addr v1, v2

    sget v2, Ldev/flexy/controlcenter/Privacy;->rowA:F

    const/high16 v10, 0x40000000    # 2.0f

    mul-float/2addr v2, v10

    const/high16 v3, 0x40400000    # 3.0f

    sub-float/2addr v3, v2

    mul-float/2addr v1, v3

    .line 499
    mul-float v11, p2, v1

    .line 500
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v12

    .line 501
    const/high16 v1, 0x42860000    # 67.0f

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v20

    .line 502
    const v1, 0x43448000    # 196.5f

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/CCView;->sx(F)F

    move-result v1

    .line 503
    const/4 v13, -0x1

    invoke-static {v13, v11}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v2

    const/high16 v3, 0x41780000    # 15.5f

    const/16 v4, 0x1fe

    invoke-virtual {v0, v3, v4, v2}, Ldev/flexy/controlcenter/CCView;->text(FII)Landroid/text/TextPaint;

    move-result-object v15

    .line 504
    iget-object v2, v9, Ldev/flexy/controlcenter/Privacy$Use;->label:Ljava/lang/CharSequence;

    const/high16 v3, 0x432a0000    # 170.0f

    mul-float/2addr v3, v12

    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v2, v15, v3, v4}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v14

    .line 505
    invoke-virtual {v15, v14}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v21

    .line 506
    const/high16 v2, 0x419c0000    # 19.5f

    mul-float v22, v12, v2

    .line 507
    const/high16 v2, 0x41200000    # 10.0f

    mul-float v23, v12, v2

    add-float v2, v22, v23

    add-float v2, v2, v21

    add-float v2, v2, v23

    const/high16 v3, 0x40d00000    # 6.5f

    mul-float v24, v12, v3

    add-float v25, v2, v24

    .line 508
    div-float v2, v25, v10

    sub-float v26, v1, v2

    .line 509
    div-float v5, v22, v10

    add-float v16, v26, v5

    sget-object v1, Ldev/flexy/controlcenter/Privacy;->COLOR:[I

    iget v2, v9, Ldev/flexy/controlcenter/Privacy$Use;->type:I

    aget v1, v1, v2

    invoke-static {v1, v11}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v6

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v3, v16

    move/from16 v4, v20

    invoke-virtual/range {v1 .. v6}, Ldev/flexy/controlcenter/CCView;->fillCircle(Landroid/graphics/Canvas;FFFI)V

    .line 510
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->GLYPH:[Ljava/lang/String;

    iget v1, v9, Ldev/flexy/controlcenter/Privacy$Use;->type:I

    aget-object v0, v0, v1

    sget-object v1, Ldev/flexy/controlcenter/Privacy;->INK:[[F

    iget v2, v9, Ldev/flexy/controlcenter/Privacy$Use;->type:I

    aget-object v1, v1, v2

    aget v1, v1, v7

    mul-float v17, v1, v12

    sget-object v1, Ldev/flexy/controlcenter/Privacy;->INK:[[F

    iget v2, v9, Ldev/flexy/controlcenter/Privacy$Use;->type:I

    aget-object v1, v1, v2

    const/4 v2, 0x1

    aget v1, v1, v2

    mul-float v18, v1, v12

    .line 511
    invoke-static {v13, v11}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v19

    .line 510
    move-object/from16 v13, p1

    move-object v1, v14

    move-object v14, v0

    move-object v0, v15

    move/from16 v15, v16

    move/from16 v16, v20

    invoke-static/range {v13 .. v19}, Ldev/flexy/controlcenter/Glyphs;->drawInkFit(Landroid/graphics/Canvas;Ljava/lang/String;FFFFI)V

    .line 512
    add-float v22, v26, v22

    add-float v3, v22, v23

    .line 513
    const v4, 0x412ed70a

    mul-float/2addr v4, v12

    div-float/2addr v4, v10

    add-float v4, v20, v4

    move-object/from16 v5, p1

    invoke-virtual {v5, v1, v3, v4, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 514
    const-string v14, "chevron.right"

    add-float v3, v3, v21

    add-float v3, v3, v23

    div-float v0, v24, v10

    add-float v15, v3, v0

    const/high16 v0, 0x41380000    # 11.5f

    mul-float v18, v12, v0

    .line 515
    const v0, 0x3bffffff

    invoke-static {v0, v11}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v19

    .line 514
    move-object/from16 v13, p1

    move/from16 v16, v20

    move/from16 v17, v24

    invoke-static/range {v13 .. v19}, Ldev/flexy/controlcenter/Glyphs;->drawInkFit(Landroid/graphics/Canvas;Ljava/lang/String;FFFFI)V

    .line 516
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->rowHit:Landroid/graphics/RectF;

    const/high16 v1, 0x41000000    # 8.0f

    mul-float/2addr v1, v12

    sub-float v3, v26, v1

    const/high16 v4, 0x41800000    # 16.0f

    mul-float/2addr v12, v4

    sub-float v4, v20, v12

    add-float v26, v26, v25

    add-float v1, v26, v1

    add-float v5, v20, v12

    invoke-virtual {v0, v3, v4, v1, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 517
    if-eqz v8, :cond_199

    const/high16 v0, 0x3f000000    # 0.5f

    cmpl-float v0, v11, v0

    if-lez v0, :cond_199

    goto :goto_19a

    :cond_199
    move v2, v7

    :goto_19a
    sput-boolean v2, Ldev/flexy/controlcenter/Privacy;->rowShown:Z

    .line 521
    goto :goto_1a8

    .line 495
    :cond_19d
    :goto_19d
    sput-boolean v7, Ldev/flexy/controlcenter/Privacy;->rowShown:Z
    :try_end_19f
    .catchall {:try_start_3 .. :try_end_19f} :catchall_1a0

    .line 496
    return-void

    .line 518
    :catchall_1a0
    move-exception v0

    .line 519
    sput-boolean v7, Ldev/flexy/controlcenter/Privacy;->rowShown:Z

    .line 520
    const-string v1, "privacy row"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 522
    :goto_1a8
    return-void
.end method

.method private static ease(F)F
    .registers 3

    .line 456
    const/high16 v0, 0x3f800000    # 1.0f

    sub-float p0, v0, p0

    mul-float v1, p0, p0

    mul-float/2addr v1, p0

    sub-float/2addr v0, v1

    return v0
.end method

.method private static kind(I)Ljava/lang/String;
    .registers 2

    .line 562
    packed-switch p0, :pswitch_data_1e

    .line 568
    const-string p0, "\u0413\u0435\u043e\u043f\u043e\u0437\u0438\u0446\u0438\u044f"

    const-string v0, "Location"

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 566
    :pswitch_c
    const-string p0, "\u041c\u0438\u043a\u0440\u043e\u0444\u043e\u043d"

    const-string v0, "Microphone"

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 564
    :pswitch_15
    const-string p0, "\u041a\u0430\u043c\u0435\u0440\u0430"

    const-string v0, "Camera"

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_data_1e
    .packed-switch 0x0
        :pswitch_15
        :pswitch_c
    .end packed-switch
.end method

.method static synthetic lambda$query$0(Ldev/flexy/controlcenter/Privacy$Use;Ldev/flexy/controlcenter/Privacy$Use;)I
    .registers 4

    .line 349
    iget-boolean v0, p0, Ldev/flexy/controlcenter/Privacy$Use;->active:Z

    iget-boolean v1, p1, Ldev/flexy/controlcenter/Privacy$Use;->active:Z

    if-eq v0, v1, :cond_e

    .line 350
    iget-boolean p0, p0, Ldev/flexy/controlcenter/Privacy$Use;->active:Z

    if-eqz p0, :cond_c

    const/4 p0, -0x1

    goto :goto_d

    :cond_c
    const/4 p0, 0x1

    :goto_d
    return p0

    .line 352
    :cond_e
    iget v0, p0, Ldev/flexy/controlcenter/Privacy$Use;->type:I

    iget v1, p1, Ldev/flexy/controlcenter/Privacy$Use;->type:I

    if-eq v0, v1, :cond_1a

    .line 353
    iget p0, p0, Ldev/flexy/controlcenter/Privacy$Use;->type:I

    iget p1, p1, Ldev/flexy/controlcenter/Privacy$Use;->type:I

    sub-int/2addr p0, p1

    return p0

    .line 355
    :cond_1a
    iget-wide v0, p1, Ldev/flexy/controlcenter/Privacy$Use;->last:J

    iget-wide p0, p0, Ldev/flexy/controlcenter/Privacy$Use;->last:J

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0
.end method

.method private static lastAccess(Ljava/lang/Object;)J
    .registers 6

    .line 362
    const-wide/16 v0, -0x1

    :try_start_2
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "getLastAccessTime"

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v4}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const/16 v3, 0x1f

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 363
    instance-of v3, v2, Ljava/lang/Long;

    if-eqz v3, :cond_2a

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v0
    :try_end_2a
    .catchall {:try_start_2 .. :try_end_2a} :catchall_2b

    :cond_2a
    return-wide v0

    .line 364
    :catchall_2b
    move-exception v2

    .line 366
    :try_start_2c
    const-string v2, "getTime"

    invoke-static {p0, v2}, Ldev/flexy/controlcenter/Privacy;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 367
    instance-of v2, p0, Ljava/lang/Long;

    if-eqz v2, :cond_3c

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0
    :try_end_3c
    .catchall {:try_start_2c .. :try_end_3c} :catchall_3d

    :cond_3c
    return-wide v0

    .line 368
    :catchall_3d
    move-exception p0

    .line 369
    return-wide v0
.end method

.method static onDraw(Ldev/flexy/controlcenter/CCView;Landroid/graphics/Canvas;)V
    .registers 9

    .line 403
    sget-boolean v0, Ldev/flexy/controlcenter/Privacy;->open:Z

    const/high16 v1, 0x3f000000    # 0.5f

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-eqz v0, :cond_14

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->privacyShown()F

    move-result v0

    cmpg-float v0, v0, v1

    if-gez v0, :cond_14

    .line 405
    sput-boolean v2, Ldev/flexy/controlcenter/Privacy;->open:Z

    .line 406
    sput v3, Ldev/flexy/controlcenter/Privacy;->t:F

    .line 408
    :cond_14
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->privacyShown()F

    move-result v0

    cmpl-float v0, v0, v3

    if-lez v0, :cond_1f

    .line 410
    invoke-static {p0}, Ldev/flexy/controlcenter/Privacy;->ask(Ldev/flexy/controlcenter/CCView;)V

    .line 412
    :cond_1f
    invoke-static {p0}, Ldev/flexy/controlcenter/Privacy;->step(Ldev/flexy/controlcenter/CCView;)V

    .line 413
    sget v0, Ldev/flexy/controlcenter/Privacy;->t:F

    const v4, 0x3a83126f    # 0.001f

    cmpg-float v0, v0, v4

    if-lez v0, :cond_97

    invoke-virtual {p1}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v0

    if-nez v0, :cond_32

    goto :goto_97

    .line 417
    :cond_32
    :try_start_32
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->node:Landroid/graphics/RenderNode;

    if-nez v0, :cond_3f

    .line 418
    new-instance v0, Landroid/graphics/RenderNode;

    const-string v5, "cc-privacy"

    invoke-direct {v0, v5}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    sput-object v0, Ldev/flexy/controlcenter/Privacy;->node:Landroid/graphics/RenderNode;

    .line 420
    :cond_3f
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->node:Landroid/graphics/RenderNode;

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getWidth()I

    move-result v5

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getHeight()I

    move-result v6

    invoke-virtual {v0, v2, v2, v5, v6}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    .line 421
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->node:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->beginRecording()Landroid/graphics/RecordingCanvas;

    move-result-object v0
    :try_end_52
    .catchall {:try_start_32 .. :try_end_52} :catchall_90

    .line 423
    :try_start_52
    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/CCView;->drawSafely(Landroid/graphics/Canvas;)V
    :try_end_55
    .catchall {:try_start_52 .. :try_end_55} :catchall_89

    .line 425
    :try_start_55
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->node:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->endRecording()V

    .line 426
    nop

    .line 427
    sget v0, Ldev/flexy/controlcenter/Privacy;->t:F

    invoke-static {v0}, Ldev/flexy/controlcenter/Privacy;->ease(F)F

    move-result v0

    .line 428
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v2

    const/high16 v5, 0x41b00000    # 22.0f

    mul-float/2addr v2, v5

    mul-float/2addr v2, v0

    .line 429
    sget-object v5, Ldev/flexy/controlcenter/Privacy;->node:Landroid/graphics/RenderNode;

    cmpl-float v1, v2, v1

    if-lez v1, :cond_76

    sget-object v1, Landroid/graphics/Shader$TileMode;->DECAL:Landroid/graphics/Shader$TileMode;

    invoke-static {v2, v2, v1}, Landroid/graphics/RenderEffect;->createBlurEffect(FFLandroid/graphics/Shader$TileMode;)Landroid/graphics/RenderEffect;

    move-result-object v1

    goto :goto_77

    :cond_76
    const/4 v1, 0x0

    :goto_77
    invoke-virtual {v5, v1}, Landroid/graphics/RenderNode;->setRenderEffect(Landroid/graphics/RenderEffect;)Z

    .line 430
    const/high16 v1, -0x5a000000

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 431
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->node:Landroid/graphics/RenderNode;

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    .line 434
    goto :goto_9a

    .line 425
    :catchall_89
    move-exception v0

    sget-object v1, Ldev/flexy/controlcenter/Privacy;->node:Landroid/graphics/RenderNode;

    invoke-virtual {v1}, Landroid/graphics/RenderNode;->endRecording()V

    .line 426
    throw v0
    :try_end_90
    .catchall {:try_start_55 .. :try_end_90} :catchall_90

    .line 432
    :catchall_90
    move-exception v0

    .line 433
    const-string v1, "privacy blur"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_9a

    .line 414
    :cond_97
    :goto_97
    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/CCView;->drawSafely(Landroid/graphics/Canvas;)V

    .line 436
    :goto_9a
    sget v0, Ldev/flexy/controlcenter/Privacy;->t:F

    cmpl-float v0, v0, v4

    if-lez v0, :cond_b0

    .line 438
    :try_start_a0
    sget v0, Ldev/flexy/controlcenter/Privacy;->t:F

    invoke-static {v0}, Ldev/flexy/controlcenter/Privacy;->ease(F)F

    move-result v0

    invoke-static {p0, p1, v0}, Ldev/flexy/controlcenter/Privacy;->drawPanel(Ldev/flexy/controlcenter/CCView;Landroid/graphics/Canvas;F)V
    :try_end_a9
    .catchall {:try_start_a0 .. :try_end_a9} :catchall_aa

    .line 441
    goto :goto_b0

    .line 439
    :catchall_aa
    move-exception p1

    .line 440
    const-string v0, "privacy panel"

    invoke-static {v0, p1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 443
    :cond_b0
    :goto_b0
    sget-boolean p1, Ldev/flexy/controlcenter/Privacy;->open:Z

    if-eqz p1, :cond_bc

    sget p1, Ldev/flexy/controlcenter/Privacy;->t:F

    const/high16 v0, 0x3f800000    # 1.0f

    cmpg-float p1, p1, v0

    if-ltz p1, :cond_c6

    :cond_bc
    sget-boolean p1, Ldev/flexy/controlcenter/Privacy;->open:Z

    if-nez p1, :cond_c9

    sget p1, Ldev/flexy/controlcenter/Privacy;->t:F

    cmpl-float p1, p1, v3

    if-lez p1, :cond_c9

    .line 444
    :cond_c6
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->postInvalidateOnAnimation()V

    .line 446
    :cond_c9
    return-void
.end method

.method private static query(Landroid/content/Context;)Ljava/util/List;
    .registers 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Ldev/flexy/controlcenter/Privacy$Use;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 243
    const-class v0, Landroid/app/AppOpsManager;

    move-object/from16 v1, p0

    invoke-virtual {v1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Landroid/app/AppOpsManager;

    .line 244
    const-class v0, Landroid/app/AppOpsManager;

    const-string v3, "getPackagesForOps"

    const-class v4, [Ljava/lang/String;

    filled-new-array {v4}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 246
    sget-boolean v0, Ldev/flexy/controlcenter/Privacy;->monitorOps:Z

    const/4 v4, 0x0

    if-eqz v0, :cond_40

    .line 248
    :try_start_1e
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->OPS_MONITOR:[Ljava/lang/String;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v3, v2, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;
    :try_end_2a
    .catchall {:try_start_1e .. :try_end_2a} :catchall_2b

    goto :goto_3f

    .line 249
    :catchall_2b
    move-exception v0

    .line 250
    sput-boolean v4, Ldev/flexy/controlcenter/Privacy;->monitorOps:Z

    .line 251
    const-string v5, "privacy monitor ops"

    invoke-static {v5, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 252
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->OPS:[Ljava/lang/String;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v3, v2, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 253
    :goto_3f
    goto :goto_4c

    .line 255
    :cond_40
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->OPS:[Ljava/lang/String;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v3, v2, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 257
    :goto_4c
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 258
    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    .line 259
    const/4 v6, 0x1

    if-eqz v0, :cond_146

    .line 260
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_5c
    :goto_5c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_146

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .line 261
    const-string v8, "getPackageName"

    invoke-static {v7, v8}, Ldev/flexy/controlcenter/Privacy;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 262
    const-string v9, "getUid"

    invoke-static {v7, v9}, Ldev/flexy/controlcenter/Privacy;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    .line 263
    if-eqz v8, :cond_5c

    const v10, 0x186a0

    rem-int v10, v9, v10

    const/16 v11, 0x2710

    if-lt v10, v11, :cond_5c

    const-string v10, "com.android.systemui"

    invoke-virtual {v10, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_5c

    .line 264
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_98

    .line 265
    goto :goto_5c

    .line 267
    :cond_98
    const-string v10, "getOps"

    invoke-static {v7, v10}, Ldev/flexy/controlcenter/Privacy;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    .line 268
    if-nez v7, :cond_a3

    .line 269
    goto :goto_5c

    .line 271
    :cond_a3
    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_a7
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_144

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .line 272
    const-string v11, "getOpStr"

    invoke-static {v10, v11}, Ldev/flexy/controlcenter/Privacy;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    .line 273
    if-nez v11, :cond_bc

    .line 274
    goto :goto_a7

    .line 276
    :cond_bc
    const-string v12, "camera"

    invoke-virtual {v11, v12}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v12

    const/4 v13, 0x2

    if-eqz v12, :cond_c7

    move v12, v4

    goto :goto_d2

    :cond_c7
    const-string v12, "record_audio"

    invoke-virtual {v11, v12}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_d1

    move v12, v6

    goto :goto_d2

    :cond_d1
    move v12, v13

    .line 277
    :goto_d2
    sget-object v14, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v15, "isRunning"

    invoke-static {v10, v15}, Ldev/flexy/controlcenter/Privacy;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v14

    .line 278
    invoke-static {v10}, Ldev/flexy/controlcenter/Privacy;->lastAccess(Ljava/lang/Object;)J

    move-result-wide v15

    .line 279
    if-ne v12, v13, :cond_100

    .line 281
    if-nez v14, :cond_fd

    const-string v10, "monitor"

    invoke-virtual {v11, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_fd

    const-wide/16 v10, 0x0

    cmp-long v10, v15, v10

    if-lez v10, :cond_fd

    sub-long v10, v2, v15

    const-wide/16 v17, 0x1f40

    cmp-long v10, v10, v17

    if-gtz v10, :cond_fd

    .line 282
    move v14, v6

    .line 284
    :cond_fd
    if-nez v14, :cond_103

    .line 285
    goto :goto_a7

    .line 287
    :cond_100
    if-nez v14, :cond_103

    .line 289
    goto :goto_a7

    .line 291
    :cond_103
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "|"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 292
    invoke-interface {v5, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ldev/flexy/controlcenter/Privacy$Use;

    .line 293
    if-nez v11, :cond_130

    .line 294
    new-instance v11, Ldev/flexy/controlcenter/Privacy$Use;

    invoke-direct {v11}, Ldev/flexy/controlcenter/Privacy$Use;-><init>()V

    .line 295
    iput-object v8, v11, Ldev/flexy/controlcenter/Privacy$Use;->pkg:Ljava/lang/String;

    .line 296
    iput v9, v11, Ldev/flexy/controlcenter/Privacy$Use;->uid:I

    .line 297
    iput v12, v11, Ldev/flexy/controlcenter/Privacy$Use;->type:I

    .line 298
    invoke-interface {v5, v10, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 300
    :cond_130
    iget-boolean v10, v11, Ldev/flexy/controlcenter/Privacy$Use;->active:Z

    or-int/2addr v10, v14

    iput-boolean v10, v11, Ldev/flexy/controlcenter/Privacy$Use;->active:Z

    .line 301
    iget-wide v12, v11, Ldev/flexy/controlcenter/Privacy$Use;->last:J

    if-eqz v14, :cond_13b

    move-wide v14, v2

    goto :goto_13c

    :cond_13b
    move-wide v14, v15

    :goto_13c
    invoke-static {v12, v13, v14, v15}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v12

    iput-wide v12, v11, Ldev/flexy/controlcenter/Privacy$Use;->last:J

    .line 302
    goto/16 :goto_a7

    .line 303
    :cond_144
    goto/16 :goto_5c

    .line 305
    :cond_146
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 306
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 307
    invoke-interface {v5}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_157
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1f2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Ldev/flexy/controlcenter/Privacy$Use;

    .line 309
    sget-object v7, Ldev/flexy/controlcenter/Privacy;->LAUNCHABLE:Ljava/util/Map;

    monitor-enter v7

    .line 310
    :try_start_167
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->LAUNCHABLE:Ljava/util/Map;

    iget-object v8, v5, Ldev/flexy/controlcenter/Privacy$Use;->pkg:Ljava/lang/String;

    invoke-interface {v0, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    .line 311
    monitor-exit v7
    :try_end_172
    .catchall {:try_start_167 .. :try_end_172} :catchall_1ef

    .line 312
    if-nez v0, :cond_192

    .line 313
    iget-object v0, v5, Ldev/flexy/controlcenter/Privacy$Use;->pkg:Ljava/lang/String;

    invoke-virtual {v1, v0}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_17e

    move v0, v6

    goto :goto_17f

    :cond_17e
    move v0, v4

    :goto_17f
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 314
    sget-object v7, Ldev/flexy/controlcenter/Privacy;->LAUNCHABLE:Ljava/util/Map;

    monitor-enter v7

    .line 315
    :try_start_186
    sget-object v8, Ldev/flexy/controlcenter/Privacy;->LAUNCHABLE:Ljava/util/Map;

    iget-object v9, v5, Ldev/flexy/controlcenter/Privacy$Use;->pkg:Ljava/lang/String;

    invoke-interface {v8, v9, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 316
    monitor-exit v7

    goto :goto_192

    :catchall_18f
    move-exception v0

    monitor-exit v7
    :try_end_191
    .catchall {:try_start_186 .. :try_end_191} :catchall_18f

    throw v0

    .line 318
    :cond_192
    :goto_192
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_199

    .line 319
    goto :goto_157

    .line 323
    :cond_199
    sget-object v8, Ldev/flexy/controlcenter/Privacy;->LABELS:Ljava/util/Map;

    monitor-enter v8

    .line 324
    :try_start_19c
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->LABELS:Ljava/util/Map;

    iget-object v7, v5, Ldev/flexy/controlcenter/Privacy$Use;->pkg:Ljava/lang/String;

    invoke-interface {v0, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    .line 325
    sget-object v7, Ldev/flexy/controlcenter/Privacy;->ICONS:Ljava/util/Map;

    iget-object v9, v5, Ldev/flexy/controlcenter/Privacy$Use;->pkg:Ljava/lang/String;

    invoke-interface {v7, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/graphics/drawable/Drawable;

    .line 326
    monitor-exit v8
    :try_end_1b1
    .catchall {:try_start_19c .. :try_end_1b1} :catchall_1ec

    .line 327
    if-nez v0, :cond_1e3

    .line 329
    :try_start_1b3
    iget-object v0, v5, Ldev/flexy/controlcenter/Privacy$Use;->pkg:Ljava/lang/String;

    invoke-virtual {v1, v0, v4}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    .line 330
    invoke-virtual {v1, v0}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object v7

    .line 331
    invoke-virtual {v1, v0}, Landroid/content/pm/PackageManager;->getApplicationIcon(Landroid/content/pm/ApplicationInfo;)Landroid/graphics/drawable/Drawable;

    move-result-object v0
    :try_end_1c1
    .catchall {:try_start_1b3 .. :try_end_1c1} :catchall_1c7

    .line 335
    move-object/from16 v19, v7

    move-object v7, v0

    move-object/from16 v0, v19

    goto :goto_1cb

    .line 332
    :catchall_1c7
    move-exception v0

    .line 333
    iget-object v0, v5, Ldev/flexy/controlcenter/Privacy$Use;->pkg:Ljava/lang/String;

    .line 334
    const/4 v7, 0x0

    .line 336
    :goto_1cb
    sget-object v8, Ldev/flexy/controlcenter/Privacy;->LABELS:Ljava/util/Map;

    monitor-enter v8

    .line 337
    :try_start_1ce
    sget-object v9, Ldev/flexy/controlcenter/Privacy;->LABELS:Ljava/util/Map;

    iget-object v10, v5, Ldev/flexy/controlcenter/Privacy$Use;->pkg:Ljava/lang/String;

    invoke-interface {v9, v10, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 338
    if-eqz v7, :cond_1de

    .line 339
    sget-object v9, Ldev/flexy/controlcenter/Privacy;->ICONS:Ljava/util/Map;

    iget-object v10, v5, Ldev/flexy/controlcenter/Privacy$Use;->pkg:Ljava/lang/String;

    invoke-interface {v9, v10, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 341
    :cond_1de
    monitor-exit v8

    goto :goto_1e3

    :catchall_1e0
    move-exception v0

    monitor-exit v8
    :try_end_1e2
    .catchall {:try_start_1ce .. :try_end_1e2} :catchall_1e0

    throw v0

    .line 343
    :cond_1e3
    :goto_1e3
    iput-object v0, v5, Ldev/flexy/controlcenter/Privacy$Use;->label:Ljava/lang/CharSequence;

    .line 344
    iput-object v7, v5, Ldev/flexy/controlcenter/Privacy$Use;->icon:Landroid/graphics/drawable/Drawable;

    .line 345
    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 346
    goto/16 :goto_157

    .line 326
    :catchall_1ec
    move-exception v0

    :try_start_1ed
    monitor-exit v8
    :try_end_1ee
    .catchall {:try_start_1ed .. :try_end_1ee} :catchall_1ec

    throw v0

    .line 311
    :catchall_1ef
    move-exception v0

    :try_start_1f0
    monitor-exit v7
    :try_end_1f1
    .catchall {:try_start_1f0 .. :try_end_1f1} :catchall_1ef

    throw v0

    .line 348
    :cond_1f2
    new-instance v0, Ldev/flexy/controlcenter/Privacy$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Ldev/flexy/controlcenter/Privacy$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v2, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 357
    return-object v2
.end method

.method private static same(Ljava/util/List;Ljava/util/List;)Z
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldev/flexy/controlcenter/Privacy$Use;",
            ">;",
            "Ljava/util/List<",
            "Ldev/flexy/controlcenter/Privacy$Use;",
            ">;)Z"
        }
    .end annotation

    .line 229
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_c

    .line 230
    return v2

    .line 232
    :cond_c
    move v0, v2

    :goto_d
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_3a

    .line 233
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/flexy/controlcenter/Privacy$Use;

    .line 234
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldev/flexy/controlcenter/Privacy$Use;

    .line 235
    iget-object v4, v1, Ldev/flexy/controlcenter/Privacy$Use;->pkg:Ljava/lang/String;

    iget-object v5, v3, Ldev/flexy/controlcenter/Privacy$Use;->pkg:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_39

    iget v4, v1, Ldev/flexy/controlcenter/Privacy$Use;->type:I

    iget v5, v3, Ldev/flexy/controlcenter/Privacy$Use;->type:I

    if-ne v4, v5, :cond_39

    iget-boolean v1, v1, Ldev/flexy/controlcenter/Privacy$Use;->active:Z

    iget-boolean v3, v3, Ldev/flexy/controlcenter/Privacy$Use;->active:Z

    if-eq v1, v3, :cond_36

    goto :goto_39

    .line 232
    :cond_36
    add-int/lit8 v0, v0, 0x1

    goto :goto_d

    .line 236
    :cond_39
    :goto_39
    return v2

    .line 239
    :cond_3a
    const/4 p0, 0x1

    return p0
.end method

.method static statusArrow(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FFI)F
    .registers 14

    .line 654
    nop

    .line 655
    :try_start_1
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->uses:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_20

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/flexy/controlcenter/Privacy$Use;

    .line 656
    iget v2, v1, Ldev/flexy/controlcenter/Privacy$Use;->type:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_1f

    iget-boolean v1, v1, Ldev/flexy/controlcenter/Privacy$Use;->active:Z

    if-eqz v1, :cond_1f

    .line 657
    nop

    .line 658
    const/4 v0, 0x1

    goto :goto_21

    .line 660
    :cond_1f
    goto :goto_7

    .line 655
    :cond_20
    const/4 v0, 0x0

    .line 661
    :goto_21
    invoke-static {p1}, Ldev/flexy/controlcenter/Privacy;->ask(Ldev/flexy/controlcenter/CCView;)V

    .line 662
    if-nez v0, :cond_27

    .line 663
    return p2

    .line 665
    :cond_27
    invoke-static {}, Ldev/flexy/controlcenter/Privacy;->addGlyphs()V

    .line 666
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result p1

    .line 667
    const/high16 v0, 0x41300000    # 11.0f

    mul-float v5, p1, v0

    .line 668
    const v0, 0x40f66666    # 7.7f

    mul-float/2addr v0, p1

    sub-float v0, p2, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float v8, v5, v1

    sub-float/2addr v0, v8

    .line 669
    const-string v2, "location.fill"

    const/high16 v1, 0x41280000    # 10.5f

    mul-float v6, p1, v1

    move-object v1, p0

    move v3, v0

    move v4, p3

    move v7, p4

    invoke-static/range {v1 .. v7}, Ldev/flexy/controlcenter/Glyphs;->drawInkFit(Landroid/graphics/Canvas;Ljava/lang/String;FFFFI)V
    :try_end_4a
    .catchall {:try_start_1 .. :try_end_4a} :catchall_4c

    .line 670
    sub-float/2addr v0, v8

    return v0

    .line 671
    :catchall_4c
    move-exception p0

    .line 672
    const-string p1, "privacy arrow"

    invoke-static {p1, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 673
    return p2
.end method

.method private static step(Ldev/flexy/controlcenter/CCView;)V
    .registers 7

    .line 449
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 450
    sget-wide v2, Ldev/flexy/controlcenter/Privacy;->stepAt:J

    const-wide/16 v4, 0x0

    cmp-long p0, v2, v4

    const/4 v2, 0x0

    if-nez p0, :cond_f

    move p0, v2

    goto :goto_1e

    :cond_f
    sget-wide v3, Ldev/flexy/controlcenter/Privacy;->stepAt:J

    sub-long v3, v0, v3

    long-to-float p0, v3

    const/high16 v3, 0x43820000    # 260.0f

    div-float/2addr p0, v3

    const v3, 0x3d4ccccd    # 0.05f

    invoke-static {v3, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    .line 451
    :goto_1e
    sput-wide v0, Ldev/flexy/controlcenter/Privacy;->stepAt:J

    .line 452
    sget-boolean v0, Ldev/flexy/controlcenter/Privacy;->open:Z

    if-eqz v0, :cond_2e

    sget v0, Ldev/flexy/controlcenter/Privacy;->t:F

    add-float/2addr v0, p0

    const/high16 p0, 0x3f800000    # 1.0f

    invoke-static {p0, v0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    goto :goto_35

    :cond_2e
    sget v0, Ldev/flexy/controlcenter/Privacy;->t:F

    sub-float/2addr v0, p0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    :goto_35
    sput p0, Ldev/flexy/controlcenter/Privacy;->t:F

    .line 453
    return-void
.end method

.method static touch(Ldev/flexy/controlcenter/CCView;Landroid/view/MotionEvent;)Z
    .registers 9

    .line 612
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    .line 613
    sget-boolean v2, Ldev/flexy/controlcenter/Privacy;->open:Z

    const-wide/16 v3, 0x0

    const/4 v5, 0x1

    if-nez v2, :cond_7d

    sget v2, Ldev/flexy/controlcenter/Privacy;->t:F

    const v6, 0x3a83126f    # 0.001f

    cmpl-float v2, v2, v6

    if-lez v2, :cond_16

    goto :goto_7d

    .line 621
    :cond_16
    const v2, 0x3f7d70a4    # 0.99f

    if-nez v1, :cond_46

    .line 622
    sget-boolean v1, Ldev/flexy/controlcenter/Privacy;->rowShown:Z

    if-eqz v1, :cond_40

    sget-object v1, Ldev/flexy/controlcenter/Privacy;->uses:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_40

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->privacyShown()F

    move-result p0

    cmpl-float p0, p0, v2

    if-lez p0, :cond_40

    sget-object p0, Ldev/flexy/controlcenter/Privacy;->rowHit:Landroid/graphics/RectF;

    .line 623
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {p0, v1, p1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p0

    if-eqz p0, :cond_40

    goto :goto_41

    :cond_40
    move v5, v0

    :goto_41
    sput-boolean v5, Ldev/flexy/controlcenter/Privacy;->pressRow:Z

    .line 624
    sget-boolean p0, Ldev/flexy/controlcenter/Privacy;->pressRow:Z

    return p0

    .line 626
    :cond_46
    sget-boolean v6, Ldev/flexy/controlcenter/Privacy;->pressRow:Z

    if-nez v6, :cond_4b

    .line 627
    return v0

    .line 629
    :cond_4b
    if-ne v1, v5, :cond_77

    .line 630
    sput-boolean v0, Ldev/flexy/controlcenter/Privacy;->pressRow:Z

    .line 631
    sget-object v1, Ldev/flexy/controlcenter/Privacy;->rowHit:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v6

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {v1, v6, p1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_7c

    sget-object p1, Ldev/flexy/controlcenter/Privacy;->uses:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_7c

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->privacyShown()F

    move-result p1

    cmpl-float p1, p1, v2

    if-lez p1, :cond_7c

    .line 632
    sput-boolean v5, Ldev/flexy/controlcenter/Privacy;->open:Z

    .line 633
    sput-wide v3, Ldev/flexy/controlcenter/Privacy;->stepAt:J

    .line 634
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    goto :goto_7c

    .line 636
    :cond_77
    const/4 p0, 0x3

    if-ne v1, p0, :cond_7c

    .line 637
    sput-boolean v0, Ldev/flexy/controlcenter/Privacy;->pressRow:Z

    .line 639
    :cond_7c
    :goto_7c
    return v5

    .line 614
    :cond_7d
    :goto_7d
    if-ne v1, v5, :cond_8a

    sget-boolean p1, Ldev/flexy/controlcenter/Privacy;->open:Z

    if-eqz p1, :cond_8a

    .line 615
    sput-boolean v0, Ldev/flexy/controlcenter/Privacy;->open:Z

    .line 616
    sput-wide v3, Ldev/flexy/controlcenter/Privacy;->stepAt:J

    .line 617
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->invalidate()V
    :try_end_8a
    .catchall {:try_start_1 .. :try_end_8a} :catchall_8b

    .line 619
    :cond_8a
    return v5

    .line 640
    :catchall_8b
    move-exception p0

    .line 641
    const-string p1, "privacy touch"

    invoke-static {p1, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 642
    return v0
.end method
