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

.field private static final ARROW_MS:J = 0x7530L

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

.field static final MIC:I = 0x1

.field private static final NAME:F = 15.5f

.field private static final OPS:[Ljava/lang/String;

.field private static final OP_FLAGS_ALL:I = 0x1f

.field private static final PANEL_L:F = 17.75f

.field private static final PANEL_R:F = 375.25f

.field private static final QUERY_MS:J = 0x5dcL

.field private static final R:Landroid/graphics/RectF;

.field private static final RECENT_MS:J = 0x493e0L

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

.field private static node:Landroid/graphics/RenderNode;

.field private static open:Z

.field private static pressRow:Z

.field private static final rowHit:Landroid/graphics/RectF;

.field private static rowShown:Z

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
    .registers 4

    .line 50
    const-string v0, "android:fine_location"

    const-string v1, "android:coarse_location"

    const-string v2, "android:camera"

    const-string v3, "android:record_audio"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/Privacy;->OPS:[Ljava/lang/String;

    .line 58
    const/16 v0, -0x60f6

    const v1, -0xf57b01

    const v2, -0xcf2ea8

    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/Privacy;->COLOR:[I

    .line 59
    const-string v0, "mic.fill"

    const-string v1, "location.fill"

    const-string v2, "video.fill"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/Privacy;->GLYPH:[Ljava/lang/String;

    .line 61
    const/4 v0, 0x2

    new-array v1, v0, [F

    fill-array-data v1, :array_78

    new-array v2, v0, [F

    fill-array-data v2, :array_80

    new-array v0, v0, [F

    fill-array-data v0, :array_88

    filled-new-array {v1, v2, v0}, [[F

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/Privacy;->INK:[[F

    .line 100
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/Privacy;->uses:Ljava/util/List;

    .line 101
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/Privacy;->LAUNCHABLE:Ljava/util/Map;

    .line 102
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/Privacy;->LABELS:Ljava/util/Map;

    .line 103
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/Privacy;->ICONS:Ljava/util/Map;

    .line 108
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/Privacy;->viewRef:Ljava/lang/ref/WeakReference;

    .line 111
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/Privacy;->rowHit:Landroid/graphics/RectF;

    .line 118
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/Privacy;->R:Landroid/graphics/RectF;

    .line 119
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/Privacy;->CLIP:Landroid/graphics/Path;

    return-void

    nop

    :array_78
    .array-data 4
        0x41280000    # 10.5f
        0x40e00000    # 7.0f
    .end array-data

    :array_80
    .array-data 4
        0x40e00000    # 7.0f
        0x41280000    # 10.5f
    .end array-data

    :array_88
    .array-data 4
        0x41100000    # 9.0f
        0x41080000    # 8.5f
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .line 121
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 122
    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;)Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 45
    invoke-static {p0}, Ldev/flexy/controlcenter/Privacy;->query(Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100()Ljava/util/List;
    .registers 1

    .line 45
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->uses:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$102(Ljava/util/List;)Ljava/util/List;
    .registers 1

    .line 45
    sput-object p0, Ldev/flexy/controlcenter/Privacy;->uses:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$200(Ljava/util/List;Ljava/util/List;)Z
    .registers 2

    .line 45
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/Privacy;->same(Ljava/util/List;Ljava/util/List;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$300()Ljava/lang/ref/WeakReference;
    .registers 1

    .line 45
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->viewRef:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method static synthetic access$402(Z)Z
    .registers 1

    .line 45
    sput-boolean p0, Ldev/flexy/controlcenter/Privacy;->asking:Z

    return p0
.end method

.method private static addGlyphs()V
    .registers 8

    .line 304
    const-string v0, "video.fill"

    const-string v1, "location.fill"

    const-string v2, "mic.fill"

    sget-boolean v3, Ldev/flexy/controlcenter/Privacy;->glyphsAdded:Z

    if-eqz v3, :cond_b

    .line 305
    return-void

    .line 307
    :cond_b
    const/4 v3, 0x1

    sput-boolean v3, Ldev/flexy/controlcenter/Privacy;->glyphsAdded:Z

    .line 309
    :try_start_e
    const-string v4, "privacy.hand"

    const-string v5, "M512-40q-82 0-154-37.5T240-182L63-442q-7-10-5.5-21.5T67-483q20-21 49.5-24t53.5 14l110 76v-383q0-17 11.5-28.5T320-840q17 0 28.5 11.5T360-800v320h80v-400q0-17 11.5-28.5T480-920q17 0 28.5 11.5T520-880v400h80v-360q0-17 11.5-28.5T640-880q17 0 28.5 11.5T680-840v360h80v-280q0-17 11.5-28.5T800-800q17 0 28.5 11.5T840-760v392q0 137-95.5 232.5T512-40Z"

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static {v4, v3, v5, v7, v6}, Ldev/flexy/controlcenter/GlyphData;->add(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;F)V

    .line 310
    invoke-static {v2}, Ldev/flexy/controlcenter/GlyphData;->has(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_22

    .line 311
    const-string v4, "M395-435q-35-35-35-85v-240q0-50 35-85t85-35q50 0 85 35t35 85v240q0 50-35 85t-85 35q-50 0-85-35Zm45 275v-83q-92-13-157.5-78T203-479q-2-17 9-29t28-12q17 0 28.5 11.5T284-480q14 70 69.5 115T480-320q72 0 127-45.5T676-480q4-17 15.5-28.5T720-520q17 0 28 12t9 29q-14 91-79 157t-158 79v83q0 17-11.5 28.5T480-120q-17 0-28.5-11.5T440-160Z"

    invoke-static {v2, v3, v4, v7, v6}, Ldev/flexy/controlcenter/GlyphData;->add(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;F)V

    .line 313
    :cond_22
    invoke-static {v1}, Ldev/flexy/controlcenter/GlyphData;->has(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2d

    .line 314
    const-string v2, "M402-402 143-507q-13-5-19-15.5t-6-21.5q0-11 6.5-21.5T144-581l614-228q12-5 23-2t19 11q8 8 11 19t-2 23L581-144q-5 13-15.5 19.5T544-118q-11 0-21.5-6T507-143L402-402Z"

    invoke-static {v1, v3, v2, v7, v6}, Ldev/flexy/controlcenter/GlyphData;->add(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;F)V

    .line 316
    :cond_2d
    invoke-static {v0}, Ldev/flexy/controlcenter/GlyphData;->has(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_38

    .line 317
    const-string v1, "M160-160q-33 0-56.5-23.5T80-240v-480q0-33 23.5-56.5T160-800h480q33 0 56.5 23.5T720-720v180l126-126q10-10 22-5t12 19v344q0 14-12 19t-22-5L720-420v180q0 33-23.5 56.5T640-160H160Z"

    invoke-static {v0, v3, v1, v7, v6}, Ldev/flexy/controlcenter/GlyphData;->add(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;F)V
    :try_end_38
    .catchall {:try_start_e .. :try_end_38} :catchall_39

    .line 321
    :cond_38
    goto :goto_3f

    .line 319
    :catchall_39
    move-exception v0

    .line 320
    const-string v1, "privacy glyphs"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 322
    :goto_3f
    return-void
.end method

.method private static ask(Ldev/flexy/controlcenter/CCView;)V
    .registers 7

    .line 127
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 128
    sget-boolean v2, Ldev/flexy/controlcenter/Privacy;->asking:Z

    if-nez v2, :cond_6a

    sget-wide v2, Ldev/flexy/controlcenter/Privacy;->askedAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x5dc

    cmp-long v2, v2, v4

    if-gez v2, :cond_13

    goto :goto_6a

    .line 131
    :cond_13
    sput-wide v0, Ldev/flexy/controlcenter/Privacy;->askedAt:J

    .line 132
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/Privacy;->asking:Z

    .line 133
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/flexy/controlcenter/Privacy;->viewRef:Ljava/lang/ref/WeakReference;

    .line 134
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_32

    .line 135
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    goto :goto_36

    :cond_32
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getContext()Landroid/content/Context;

    move-result-object p0

    .line 137
    :goto_36
    :try_start_36
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->bg:Landroid/os/Handler;

    if-nez v0, :cond_55

    .line 138
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "cc-privacy"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    sput-object v0, Ldev/flexy/controlcenter/Privacy;->thread:Landroid/os/HandlerThread;

    .line 139
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->thread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 140
    new-instance v0, Landroid/os/Handler;

    sget-object v1, Ldev/flexy/controlcenter/Privacy;->thread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Ldev/flexy/controlcenter/Privacy;->bg:Landroid/os/Handler;

    .line 142
    :cond_55
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->bg:Landroid/os/Handler;

    new-instance v1, Ldev/flexy/controlcenter/Privacy$1;

    invoke-direct {v1, p0}, Ldev/flexy/controlcenter/Privacy$1;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_5f
    .catchall {:try_start_36 .. :try_end_5f} :catchall_60

    .line 170
    goto :goto_69

    .line 167
    :catchall_60
    move-exception p0

    .line 168
    const/4 v0, 0x0

    sput-boolean v0, Ldev/flexy/controlcenter/Privacy;->asking:Z

    .line 169
    const-string v0, "privacy thread"

    invoke-static {v0, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 171
    :goto_69
    return-void

    .line 129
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

    .line 300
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

    .line 466
    if-nez p1, :cond_3

    .line 467
    return-void

    .line 469
    :cond_3
    invoke-virtual {p0}, Landroid/graphics/Canvas;->save()I

    move-result v0

    .line 470
    sget-object v1, Ldev/flexy/controlcenter/Privacy;->CLIP:Landroid/graphics/Path;

    invoke-static {v1, p2, p3}, Ldev/flexy/controlcenter/ContinuousCorners;->path(Landroid/graphics/Path;Landroid/graphics/RectF;F)Landroid/graphics/Path;

    .line 471
    sget-object p3, Ldev/flexy/controlcenter/Privacy;->CLIP:Landroid/graphics/Path;

    invoke-virtual {p0, p3}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 472
    const/high16 p3, 0x437f0000    # 255.0f

    mul-float/2addr p4, p3

    invoke-static {p4}, Ljava/lang/Math;->round(F)I

    move-result p3

    .line 473
    instance-of p4, p1, Landroid/graphics/drawable/AdaptiveIconDrawable;

    if-eqz p4, :cond_68

    .line 475
    check-cast p1, Landroid/graphics/drawable/AdaptiveIconDrawable;

    .line 476
    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result p4

    const/high16 v1, 0x42d80000    # 108.0f

    mul-float/2addr p4, v1

    const/high16 v1, 0x42900000    # 72.0f

    div-float/2addr p4, v1

    .line 477
    invoke-virtual {p2}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float v2, p4, v2

    sub-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 478
    invoke-virtual {p2}, Landroid/graphics/RectF;->centerY()F

    move-result p2

    sub-float/2addr p2, v2

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    .line 479
    invoke-static {p4}, Ljava/lang/Math;->round(F)I

    move-result p4

    .line 480
    invoke-virtual {p1}, Landroid/graphics/drawable/AdaptiveIconDrawable;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 481
    invoke-virtual {p1}, Landroid/graphics/drawable/AdaptiveIconDrawable;->getForeground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 482
    if-eqz v2, :cond_59

    .line 483
    add-int v3, v1, p4

    add-int v4, p2, p4

    invoke-virtual {v2, v1, p2, v3, v4}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 484
    invoke-virtual {v2, p3}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 485
    invoke-virtual {v2, p0}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 487
    :cond_59
    if-eqz p1, :cond_67

    .line 488
    add-int v2, v1, p4

    add-int/2addr p4, p2

    invoke-virtual {p1, v1, p2, v2, p4}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 489
    invoke-virtual {p1, p3}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 490
    invoke-virtual {p1, p0}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 492
    :cond_67
    goto :goto_89

    .line 493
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

    .line 494
    invoke-virtual {p1, p3}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 495
    invoke-virtual {p1, p0}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 497
    :goto_89
    invoke-virtual {p0, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 498
    return-void
.end method

.method private static drawPanel(Ldev/flexy/controlcenter/CCView;Landroid/graphics/Canvas;F)V
    .registers 29

    .line 418
    move-object/from16 v6, p0

    move-object/from16 v14, p1

    move/from16 v15, p2

    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v5

    .line 419
    const/high16 v0, 0x40000000    # 2.0f

    invoke-static {v0, v15}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v0

    invoke-virtual {v14, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 420
    const/high16 v0, 0x418e0000    # 17.75f

    invoke-virtual {v6, v0}, Ldev/flexy/controlcenter/CCView;->sx(F)F

    move-result v4

    .line 421
    const v0, 0x43bba000    # 375.25f

    invoke-virtual {v6, v0}, Ldev/flexy/controlcenter/CCView;->sx(F)F

    move-result v3

    .line 422
    add-float v0, v4, v3

    const/high16 v16, 0x40000000    # 2.0f

    div-float v17, v0, v16

    .line 423
    const/4 v0, -0x1

    invoke-static {v0, v15}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v2

    .line 424
    const/high16 v0, 0x42b20000    # 89.0f

    invoke-virtual {v6, v0}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v0

    .line 425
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

    .line 426
    const/high16 v1, 0x41880000    # 17.0f

    const/16 v7, 0x28a

    invoke-virtual {v6, v1, v7, v2}, Ldev/flexy/controlcenter/CCView;->text(FII)Landroid/text/TextPaint;

    move-result-object v1

    .line 427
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

    .line 428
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

    .line 429
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->R:Landroid/graphics/RectF;

    const v1, 0x28ffffff

    invoke-static {v1, v15}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v1

    invoke-virtual {v6, v1}, Ldev/flexy/controlcenter/CCView;->flat(I)Landroid/graphics/Paint;

    move-result-object v1

    invoke-virtual {v14, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 430
    sget-object v13, Ldev/flexy/controlcenter/Privacy;->uses:Ljava/util/List;

    .line 431
    const/16 v18, 0x0

    move/from16 v12, v18

    :goto_92
    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v0

    if-ge v12, v0, :cond_1ad

    const/4 v0, 0x6

    if-ge v12, v0, :cond_1ad

    .line 432
    invoke-interface {v13, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v11, v0

    check-cast v11, Ldev/flexy/controlcenter/Privacy$Use;

    .line 433
    int-to-float v0, v12

    const/high16 v1, 0x42300000    # 44.0f

    mul-float/2addr v0, v1

    const v1, 0x43044000    # 132.25f

    add-float/2addr v0, v1

    invoke-virtual {v6, v0}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v19

    .line 434
    const/high16 v0, 0x41a00000    # 20.0f

    mul-float/2addr v0, v5

    .line 435
    sget-object v1, Ldev/flexy/controlcenter/Privacy;->R:Landroid/graphics/RectF;

    mul-float v7, v5, v16

    add-float/2addr v7, v4

    div-float v8, v0, v16

    sub-float v9, v19, v8

    add-float/2addr v0, v7

    add-float v8, v19, v8

    invoke-virtual {v1, v7, v9, v0, v8}, Landroid/graphics/RectF;->set(FFFF)V

    .line 436
    iget-object v0, v11, Ldev/flexy/controlcenter/Privacy$Use;->icon:Landroid/graphics/drawable/Drawable;

    sget-object v1, Ldev/flexy/controlcenter/Privacy;->R:Landroid/graphics/RectF;

    const/high16 v7, 0x40900000    # 4.5f

    mul-float/2addr v7, v5

    invoke-static {v14, v0, v1, v7, v15}, Ldev/flexy/controlcenter/Privacy;->drawIcon(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;Landroid/graphics/RectF;FF)V

    .line 437
    const/high16 v0, 0x41700000    # 15.0f

    const/16 v10, 0x190

    invoke-virtual {v6, v0, v10, v2}, Ldev/flexy/controlcenter/CCView;->text(FII)Landroid/text/TextPaint;

    move-result-object v0

    .line 438
    const/high16 v1, 0x41fc0000    # 31.5f

    mul-float/2addr v1, v5

    add-float/2addr v1, v4

    .line 439
    const/high16 v7, 0x41040000    # 8.25f

    mul-float/2addr v7, v5

    sub-float v20, v17, v7

    .line 440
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

    .line 441
    const v8, 0x41293333    # 10.575f

    mul-float/2addr v8, v5

    div-float v8, v8, v16

    add-float v8, v19, v8

    invoke-virtual {v14, v7, v1, v8, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 442
    const/high16 v0, 0x41980000    # 19.0f

    mul-float v21, v5, v0

    .line 443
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

    .line 444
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

    .line 446
    const v4, -0x33000001    # -1.3421772E8f

    invoke-static {v4, v15}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v4

    const/high16 v5, 0x41500000    # 13.0f

    invoke-virtual {v6, v5, v2, v4}, Ldev/flexy/controlcenter/CCView;->text(FII)Landroid/text/TextPaint;

    move-result-object v2

    .line 447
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

    .line 448
    add-float v20, v20, v21

    const/high16 v4, 0x41000000    # 8.0f

    mul-float v5, v25, v4

    add-float v4, v20, v5

    .line 449
    sub-float v5, v23, v4

    sget-object v7, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v3, v2, v5, v7}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    .line 450
    const v5, 0x4112a3d7    # 9.165f

    mul-float v5, v5, v25

    div-float v5, v5, v16

    add-float v5, v19, v5

    invoke-virtual {v14, v3, v4, v5, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 431
    add-int/lit8 v12, v0, 0x1

    move-object v13, v1

    move/from16 v2, v22

    move/from16 v3, v23

    move/from16 v4, v24

    move/from16 v5, v25

    goto/16 :goto_92

    .line 452
    :cond_1ad
    return-void
.end method

.method static drawRow(Ldev/flexy/controlcenter/CCView;Landroid/graphics/Canvas;F)V
    .registers 29

    .line 385
    move-object/from16 v0, p0

    move/from16 v7, p2

    const/4 v8, 0x0

    :try_start_5
    invoke-static {}, Ldev/flexy/controlcenter/Privacy;->addGlyphs()V

    .line 386
    invoke-static/range {p0 .. p0}, Ldev/flexy/controlcenter/Privacy;->ask(Ldev/flexy/controlcenter/CCView;)V

    .line 387
    sget-object v1, Ldev/flexy/controlcenter/Privacy;->uses:Ljava/util/List;

    .line 388
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_fc

    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->landscape()Z

    move-result v2

    if-eqz v2, :cond_1b

    goto/16 :goto_fc

    .line 392
    :cond_1b
    invoke-interface {v1, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Ldev/flexy/controlcenter/Privacy$Use;

    .line 393
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v10

    .line 394
    const/high16 v1, 0x42860000    # 67.0f

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/CCView;->sy(F)F

    move-result v18

    .line 395
    const v1, 0x43448000    # 196.5f

    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/CCView;->sx(F)F

    move-result v1

    .line 396
    const/4 v11, -0x1

    invoke-static {v11, v7}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v2

    const/high16 v3, 0x41780000    # 15.5f

    const/16 v4, 0x1fe

    invoke-virtual {v0, v3, v4, v2}, Ldev/flexy/controlcenter/CCView;->text(FII)Landroid/text/TextPaint;

    move-result-object v15

    .line 397
    iget-object v2, v9, Ldev/flexy/controlcenter/Privacy$Use;->label:Ljava/lang/CharSequence;

    const/high16 v3, 0x432a0000    # 170.0f

    mul-float/2addr v3, v10

    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v2, v15, v3, v4}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v14

    .line 398
    invoke-virtual {v15, v14}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v19

    .line 399
    const/high16 v2, 0x419c0000    # 19.5f

    mul-float v20, v10, v2

    .line 400
    const/high16 v2, 0x41200000    # 10.0f

    mul-float v21, v10, v2

    add-float v2, v20, v21

    add-float v2, v2, v19

    add-float v2, v2, v21

    const/high16 v3, 0x40d00000    # 6.5f

    mul-float v22, v10, v3

    add-float v23, v2, v22

    .line 401
    const/high16 v24, 0x40000000    # 2.0f

    div-float v2, v23, v24

    sub-float v25, v1, v2

    .line 402
    div-float v5, v20, v24

    add-float v13, v25, v5

    sget-object v1, Ldev/flexy/controlcenter/Privacy;->COLOR:[I

    iget v2, v9, Ldev/flexy/controlcenter/Privacy$Use;->type:I

    aget v1, v1, v2

    invoke-static {v1, v7}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v6

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move v3, v13

    move/from16 v4, v18

    invoke-virtual/range {v1 .. v6}, Ldev/flexy/controlcenter/CCView;->fillCircle(Landroid/graphics/Canvas;FFFI)V

    .line 403
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->GLYPH:[Ljava/lang/String;

    iget v1, v9, Ldev/flexy/controlcenter/Privacy$Use;->type:I

    aget-object v12, v0, v1

    sget-object v0, Ldev/flexy/controlcenter/Privacy;->INK:[[F

    iget v1, v9, Ldev/flexy/controlcenter/Privacy$Use;->type:I

    aget-object v0, v0, v1

    aget v0, v0, v8

    mul-float/2addr v0, v10

    sget-object v1, Ldev/flexy/controlcenter/Privacy;->INK:[[F

    iget v2, v9, Ldev/flexy/controlcenter/Privacy$Use;->type:I

    aget-object v1, v1, v2

    const/4 v2, 0x1

    aget v1, v1, v2

    mul-float v16, v1, v10

    .line 404
    invoke-static {v11, v7}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v17

    .line 403
    move-object/from16 v11, p1

    move-object v1, v14

    move/from16 v14, v18

    move-object v3, v15

    move v15, v0

    invoke-static/range {v11 .. v17}, Ldev/flexy/controlcenter/Glyphs;->drawInkFit(Landroid/graphics/Canvas;Ljava/lang/String;FFFFI)V

    .line 405
    add-float v20, v25, v20

    add-float v0, v20, v21

    .line 406
    const v4, 0x412ed70a

    mul-float/2addr v4, v10

    div-float v4, v4, v24

    add-float v4, v18, v4

    move-object/from16 v5, p1

    invoke-virtual {v5, v1, v0, v4, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 407
    const-string v12, "chevron.right"

    add-float v0, v0, v19

    add-float v0, v0, v21

    div-float v1, v22, v24

    add-float v13, v0, v1

    const/high16 v0, 0x41380000    # 11.5f

    mul-float v16, v10, v0

    .line 408
    const v0, 0x3bffffff

    invoke-static {v0, v7}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v17

    .line 407
    move-object/from16 v11, p1

    move/from16 v14, v18

    move/from16 v15, v22

    invoke-static/range {v11 .. v17}, Ldev/flexy/controlcenter/Glyphs;->drawInkFit(Landroid/graphics/Canvas;Ljava/lang/String;FFFFI)V

    .line 409
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->rowHit:Landroid/graphics/RectF;

    const/high16 v1, 0x41000000    # 8.0f

    mul-float/2addr v1, v10

    sub-float v3, v25, v1

    const/high16 v4, 0x41800000    # 16.0f

    mul-float/2addr v10, v4

    sub-float v4, v18, v10

    add-float v25, v25, v23

    add-float v1, v25, v1

    add-float v5, v18, v10

    invoke-virtual {v0, v3, v4, v1, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 410
    const/high16 v0, 0x3f000000    # 0.5f

    cmpl-float v0, v7, v0

    if-lez v0, :cond_f8

    goto :goto_f9

    :cond_f8
    move v2, v8

    :goto_f9
    sput-boolean v2, Ldev/flexy/controlcenter/Privacy;->rowShown:Z

    .line 414
    goto :goto_107

    .line 389
    :cond_fc
    :goto_fc
    sput-boolean v8, Ldev/flexy/controlcenter/Privacy;->rowShown:Z
    :try_end_fe
    .catchall {:try_start_5 .. :try_end_fe} :catchall_ff

    .line 390
    return-void

    .line 411
    :catchall_ff
    move-exception v0

    .line 412
    sput-boolean v8, Ldev/flexy/controlcenter/Privacy;->rowShown:Z

    .line 413
    const-string v1, "privacy row"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 415
    :goto_107
    return-void
.end method

.method private static ease(F)F
    .registers 3

    .line 379
    const/high16 v0, 0x3f800000    # 1.0f

    sub-float p0, v0, p0

    mul-float v1, p0, p0

    mul-float/2addr v1, p0

    sub-float/2addr v0, v1

    return v0
.end method

.method private static kind(I)Ljava/lang/String;
    .registers 2

    .line 455
    packed-switch p0, :pswitch_data_1e

    .line 461
    const-string p0, "\u0413\u0435\u043e\u043f\u043e\u0437\u0438\u0446\u0438\u044f"

    const-string v0, "Location"

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 459
    :pswitch_c
    const-string p0, "\u041c\u0438\u043a\u0440\u043e\u0444\u043e\u043d"

    const-string v0, "Microphone"

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 457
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

    .line 274
    iget-boolean v0, p0, Ldev/flexy/controlcenter/Privacy$Use;->active:Z

    iget-boolean v1, p1, Ldev/flexy/controlcenter/Privacy$Use;->active:Z

    if-eq v0, v1, :cond_e

    .line 275
    iget-boolean p0, p0, Ldev/flexy/controlcenter/Privacy$Use;->active:Z

    if-eqz p0, :cond_c

    const/4 p0, -0x1

    goto :goto_d

    :cond_c
    const/4 p0, 0x1

    :goto_d
    return p0

    .line 277
    :cond_e
    iget v0, p0, Ldev/flexy/controlcenter/Privacy$Use;->type:I

    iget v1, p1, Ldev/flexy/controlcenter/Privacy$Use;->type:I

    if-eq v0, v1, :cond_1a

    .line 278
    iget p0, p0, Ldev/flexy/controlcenter/Privacy$Use;->type:I

    iget p1, p1, Ldev/flexy/controlcenter/Privacy$Use;->type:I

    sub-int/2addr p0, p1

    return p0

    .line 280
    :cond_1a
    iget-wide v0, p1, Ldev/flexy/controlcenter/Privacy$Use;->last:J

    iget-wide p0, p0, Ldev/flexy/controlcenter/Privacy$Use;->last:J

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0
.end method

.method private static lastAccess(Ljava/lang/Object;)J
    .registers 6

    .line 287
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

    .line 288
    instance-of v3, v2, Ljava/lang/Long;

    if-eqz v3, :cond_2a

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v0
    :try_end_2a
    .catchall {:try_start_2 .. :try_end_2a} :catchall_2b

    :cond_2a
    return-wide v0

    .line 289
    :catchall_2b
    move-exception v2

    .line 291
    :try_start_2c
    const-string v2, "getTime"

    invoke-static {p0, v2}, Ldev/flexy/controlcenter/Privacy;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 292
    instance-of v2, p0, Ljava/lang/Long;

    if-eqz v2, :cond_3c

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0
    :try_end_3c
    .catchall {:try_start_2c .. :try_end_3c} :catchall_3d

    :cond_3c
    return-wide v0

    .line 293
    :catchall_3d
    move-exception p0

    .line 294
    return-wide v0
.end method

.method static onDraw(Ldev/flexy/controlcenter/CCView;Landroid/graphics/Canvas;)V
    .registers 9

    .line 328
    sget-boolean v0, Ldev/flexy/controlcenter/Privacy;->open:Z

    const/high16 v1, 0x3f000000    # 0.5f

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-eqz v0, :cond_14

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->privacyShown()F

    move-result v0

    cmpg-float v0, v0, v1

    if-gez v0, :cond_14

    .line 330
    sput-boolean v2, Ldev/flexy/controlcenter/Privacy;->open:Z

    .line 331
    sput v3, Ldev/flexy/controlcenter/Privacy;->t:F

    .line 333
    :cond_14
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->privacyShown()F

    move-result v0

    cmpl-float v0, v0, v3

    if-lez v0, :cond_1f

    .line 335
    invoke-static {p0}, Ldev/flexy/controlcenter/Privacy;->ask(Ldev/flexy/controlcenter/CCView;)V

    .line 337
    :cond_1f
    invoke-static {p0}, Ldev/flexy/controlcenter/Privacy;->step(Ldev/flexy/controlcenter/CCView;)V

    .line 338
    sget v0, Ldev/flexy/controlcenter/Privacy;->t:F

    const v4, 0x3a83126f    # 0.001f

    cmpg-float v0, v0, v4

    if-lez v0, :cond_8e

    invoke-virtual {p1}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v0

    if-nez v0, :cond_32

    goto :goto_8e

    .line 342
    :cond_32
    :try_start_32
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->node:Landroid/graphics/RenderNode;

    if-nez v0, :cond_3f

    .line 343
    new-instance v0, Landroid/graphics/RenderNode;

    const-string v5, "cc-privacy"

    invoke-direct {v0, v5}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    sput-object v0, Ldev/flexy/controlcenter/Privacy;->node:Landroid/graphics/RenderNode;

    .line 345
    :cond_3f
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->node:Landroid/graphics/RenderNode;

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getWidth()I

    move-result v5

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->getHeight()I

    move-result v6

    invoke-virtual {v0, v2, v2, v5, v6}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    .line 346
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->node:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->beginRecording()Landroid/graphics/RecordingCanvas;

    move-result-object v0
    :try_end_52
    .catchall {:try_start_32 .. :try_end_52} :catchall_87

    .line 348
    :try_start_52
    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/CCView;->drawSafely(Landroid/graphics/Canvas;)V
    :try_end_55
    .catchall {:try_start_52 .. :try_end_55} :catchall_80

    .line 350
    :try_start_55
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->node:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->endRecording()V

    .line 351
    nop

    .line 352
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v0

    const/high16 v2, 0x41b00000    # 22.0f

    mul-float/2addr v0, v2

    sget v2, Ldev/flexy/controlcenter/Privacy;->t:F

    invoke-static {v2}, Ldev/flexy/controlcenter/Privacy;->ease(F)F

    move-result v2

    mul-float/2addr v0, v2

    .line 353
    sget-object v2, Ldev/flexy/controlcenter/Privacy;->node:Landroid/graphics/RenderNode;

    cmpl-float v1, v0, v1

    if-lez v1, :cond_76

    sget-object v1, Landroid/graphics/Shader$TileMode;->DECAL:Landroid/graphics/Shader$TileMode;

    invoke-static {v0, v0, v1}, Landroid/graphics/RenderEffect;->createBlurEffect(FFLandroid/graphics/Shader$TileMode;)Landroid/graphics/RenderEffect;

    move-result-object v0

    goto :goto_77

    :cond_76
    const/4 v0, 0x0

    :goto_77
    invoke-virtual {v2, v0}, Landroid/graphics/RenderNode;->setRenderEffect(Landroid/graphics/RenderEffect;)Z

    .line 354
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->node:Landroid/graphics/RenderNode;

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawRenderNode(Landroid/graphics/RenderNode;)V

    .line 357
    goto :goto_91

    .line 350
    :catchall_80
    move-exception v0

    sget-object v1, Ldev/flexy/controlcenter/Privacy;->node:Landroid/graphics/RenderNode;

    invoke-virtual {v1}, Landroid/graphics/RenderNode;->endRecording()V

    .line 351
    throw v0
    :try_end_87
    .catchall {:try_start_55 .. :try_end_87} :catchall_87

    .line 355
    :catchall_87
    move-exception v0

    .line 356
    const-string v1, "privacy blur"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_91

    .line 339
    :cond_8e
    :goto_8e
    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/CCView;->drawSafely(Landroid/graphics/Canvas;)V

    .line 359
    :goto_91
    sget v0, Ldev/flexy/controlcenter/Privacy;->t:F

    cmpl-float v0, v0, v4

    if-lez v0, :cond_a7

    .line 361
    :try_start_97
    sget v0, Ldev/flexy/controlcenter/Privacy;->t:F

    invoke-static {v0}, Ldev/flexy/controlcenter/Privacy;->ease(F)F

    move-result v0

    invoke-static {p0, p1, v0}, Ldev/flexy/controlcenter/Privacy;->drawPanel(Ldev/flexy/controlcenter/CCView;Landroid/graphics/Canvas;F)V
    :try_end_a0
    .catchall {:try_start_97 .. :try_end_a0} :catchall_a1

    .line 364
    goto :goto_a7

    .line 362
    :catchall_a1
    move-exception p1

    .line 363
    const-string v0, "privacy panel"

    invoke-static {v0, p1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 366
    :cond_a7
    :goto_a7
    sget-boolean p1, Ldev/flexy/controlcenter/Privacy;->open:Z

    if-eqz p1, :cond_b3

    sget p1, Ldev/flexy/controlcenter/Privacy;->t:F

    const/high16 v0, 0x3f800000    # 1.0f

    cmpg-float p1, p1, v0

    if-ltz p1, :cond_bd

    :cond_b3
    sget-boolean p1, Ldev/flexy/controlcenter/Privacy;->open:Z

    if-nez p1, :cond_c0

    sget p1, Ldev/flexy/controlcenter/Privacy;->t:F

    cmpl-float p1, p1, v3

    if-lez p1, :cond_c0

    .line 367
    :cond_bd
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->postInvalidateOnAnimation()V

    .line 369
    :cond_c0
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

    .line 188
    const-class v0, Landroid/app/AppOpsManager;

    move-object/from16 v1, p0

    invoke-virtual {v1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AppOpsManager;

    .line 189
    const-class v2, Landroid/app/AppOpsManager;

    const-string v3, "getPackagesForOps"

    const-class v4, [Ljava/lang/String;

    filled-new-array {v4}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 190
    sget-object v3, Ldev/flexy/controlcenter/Privacy;->OPS:[Ljava/lang/String;

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 191
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 192
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    .line 193
    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eqz v0, :cond_10d

    .line 194
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_35
    :goto_35
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_10d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .line 195
    const-string v8, "getPackageName"

    invoke-static {v7, v8}, Ldev/flexy/controlcenter/Privacy;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 196
    const-string v9, "getUid"

    invoke-static {v7, v9}, Ldev/flexy/controlcenter/Privacy;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    .line 197
    if-eqz v8, :cond_35

    const v10, 0x186a0

    rem-int v10, v9, v10

    const/16 v11, 0x2710

    if-lt v10, v11, :cond_35

    const-string v10, "com.android.systemui"

    invoke-virtual {v10, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_35

    .line 198
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_71

    .line 199
    goto :goto_35

    .line 201
    :cond_71
    const-string v10, "getOps"

    invoke-static {v7, v10}, Ldev/flexy/controlcenter/Privacy;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    .line 202
    if-nez v7, :cond_7c

    .line 203
    goto :goto_35

    .line 205
    :cond_7c
    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_80
    :goto_80
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_10b

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .line 206
    const-string v11, "getOpStr"

    invoke-static {v10, v11}, Ldev/flexy/controlcenter/Privacy;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    .line 207
    if-nez v11, :cond_95

    .line 208
    goto :goto_80

    .line 210
    :cond_95
    const-string v12, "camera"

    invoke-virtual {v11, v12}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_9f

    move v11, v6

    goto :goto_aa

    :cond_9f
    const-string v12, "record_audio"

    invoke-virtual {v11, v12}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_a9

    move v11, v5

    goto :goto_aa

    :cond_a9
    const/4 v11, 0x2

    .line 211
    :goto_aa
    sget-object v12, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v13, "isRunning"

    invoke-static {v10, v13}, Ldev/flexy/controlcenter/Privacy;->call(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v12

    .line 212
    invoke-static {v10}, Ldev/flexy/controlcenter/Privacy;->lastAccess(Ljava/lang/Object;)J

    move-result-wide v13

    .line 213
    if-nez v12, :cond_cc

    const-wide/16 v15, 0x0

    cmp-long v10, v13, v15

    if-lez v10, :cond_80

    sub-long v15, v2, v13

    const-wide/32 v17, 0x493e0

    cmp-long v10, v15, v17

    if-lez v10, :cond_cc

    .line 214
    goto :goto_80

    .line 216
    :cond_cc
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v15, "|"

    invoke-virtual {v10, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 217
    invoke-interface {v4, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ldev/flexy/controlcenter/Privacy$Use;

    .line 218
    if-nez v15, :cond_f9

    .line 219
    new-instance v15, Ldev/flexy/controlcenter/Privacy$Use;

    invoke-direct {v15}, Ldev/flexy/controlcenter/Privacy$Use;-><init>()V

    .line 220
    iput-object v8, v15, Ldev/flexy/controlcenter/Privacy$Use;->pkg:Ljava/lang/String;

    .line 221
    iput v9, v15, Ldev/flexy/controlcenter/Privacy$Use;->uid:I

    .line 222
    iput v11, v15, Ldev/flexy/controlcenter/Privacy$Use;->type:I

    .line 223
    invoke-interface {v4, v10, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 225
    :cond_f9
    iget-boolean v10, v15, Ldev/flexy/controlcenter/Privacy$Use;->active:Z

    or-int/2addr v10, v12

    iput-boolean v10, v15, Ldev/flexy/controlcenter/Privacy$Use;->active:Z

    .line 226
    iget-wide v10, v15, Ldev/flexy/controlcenter/Privacy$Use;->last:J

    if-eqz v12, :cond_103

    move-wide v13, v2

    :cond_103
    invoke-static {v10, v11, v13, v14}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v10

    iput-wide v10, v15, Ldev/flexy/controlcenter/Privacy$Use;->last:J

    .line 227
    goto/16 :goto_80

    .line 228
    :cond_10b
    goto/16 :goto_35

    .line 230
    :cond_10d
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 231
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 232
    invoke-interface {v4}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_11e
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1b9

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Ldev/flexy/controlcenter/Privacy$Use;

    .line 234
    sget-object v7, Ldev/flexy/controlcenter/Privacy;->LAUNCHABLE:Ljava/util/Map;

    monitor-enter v7

    .line 235
    :try_start_12e
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->LAUNCHABLE:Ljava/util/Map;

    iget-object v8, v4, Ldev/flexy/controlcenter/Privacy$Use;->pkg:Ljava/lang/String;

    invoke-interface {v0, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    .line 236
    monitor-exit v7
    :try_end_139
    .catchall {:try_start_12e .. :try_end_139} :catchall_1b6

    .line 237
    if-nez v0, :cond_159

    .line 238
    iget-object v0, v4, Ldev/flexy/controlcenter/Privacy$Use;->pkg:Ljava/lang/String;

    invoke-virtual {v1, v0}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_145

    move v0, v5

    goto :goto_146

    :cond_145
    move v0, v6

    :goto_146
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 239
    sget-object v7, Ldev/flexy/controlcenter/Privacy;->LAUNCHABLE:Ljava/util/Map;

    monitor-enter v7

    .line 240
    :try_start_14d
    sget-object v8, Ldev/flexy/controlcenter/Privacy;->LAUNCHABLE:Ljava/util/Map;

    iget-object v9, v4, Ldev/flexy/controlcenter/Privacy$Use;->pkg:Ljava/lang/String;

    invoke-interface {v8, v9, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 241
    monitor-exit v7

    goto :goto_159

    :catchall_156
    move-exception v0

    monitor-exit v7
    :try_end_158
    .catchall {:try_start_14d .. :try_end_158} :catchall_156

    throw v0

    .line 243
    :cond_159
    :goto_159
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_160

    .line 244
    goto :goto_11e

    .line 248
    :cond_160
    sget-object v8, Ldev/flexy/controlcenter/Privacy;->LABELS:Ljava/util/Map;

    monitor-enter v8

    .line 249
    :try_start_163
    sget-object v0, Ldev/flexy/controlcenter/Privacy;->LABELS:Ljava/util/Map;

    iget-object v7, v4, Ldev/flexy/controlcenter/Privacy$Use;->pkg:Ljava/lang/String;

    invoke-interface {v0, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    .line 250
    sget-object v7, Ldev/flexy/controlcenter/Privacy;->ICONS:Ljava/util/Map;

    iget-object v9, v4, Ldev/flexy/controlcenter/Privacy$Use;->pkg:Ljava/lang/String;

    invoke-interface {v7, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/graphics/drawable/Drawable;

    .line 251
    monitor-exit v8
    :try_end_178
    .catchall {:try_start_163 .. :try_end_178} :catchall_1b3

    .line 252
    if-nez v0, :cond_1aa

    .line 254
    :try_start_17a
    iget-object v0, v4, Ldev/flexy/controlcenter/Privacy$Use;->pkg:Ljava/lang/String;

    invoke-virtual {v1, v0, v6}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    .line 255
    invoke-virtual {v1, v0}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object v7

    .line 256
    invoke-virtual {v1, v0}, Landroid/content/pm/PackageManager;->getApplicationIcon(Landroid/content/pm/ApplicationInfo;)Landroid/graphics/drawable/Drawable;

    move-result-object v0
    :try_end_188
    .catchall {:try_start_17a .. :try_end_188} :catchall_18e

    .line 260
    move-object/from16 v19, v7

    move-object v7, v0

    move-object/from16 v0, v19

    goto :goto_192

    .line 257
    :catchall_18e
    move-exception v0

    .line 258
    iget-object v0, v4, Ldev/flexy/controlcenter/Privacy$Use;->pkg:Ljava/lang/String;

    .line 259
    const/4 v7, 0x0

    .line 261
    :goto_192
    sget-object v8, Ldev/flexy/controlcenter/Privacy;->LABELS:Ljava/util/Map;

    monitor-enter v8

    .line 262
    :try_start_195
    sget-object v9, Ldev/flexy/controlcenter/Privacy;->LABELS:Ljava/util/Map;

    iget-object v10, v4, Ldev/flexy/controlcenter/Privacy$Use;->pkg:Ljava/lang/String;

    invoke-interface {v9, v10, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 263
    if-eqz v7, :cond_1a5

    .line 264
    sget-object v9, Ldev/flexy/controlcenter/Privacy;->ICONS:Ljava/util/Map;

    iget-object v10, v4, Ldev/flexy/controlcenter/Privacy$Use;->pkg:Ljava/lang/String;

    invoke-interface {v9, v10, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 266
    :cond_1a5
    monitor-exit v8

    goto :goto_1aa

    :catchall_1a7
    move-exception v0

    monitor-exit v8
    :try_end_1a9
    .catchall {:try_start_195 .. :try_end_1a9} :catchall_1a7

    throw v0

    .line 268
    :cond_1aa
    :goto_1aa
    iput-object v0, v4, Ldev/flexy/controlcenter/Privacy$Use;->label:Ljava/lang/CharSequence;

    .line 269
    iput-object v7, v4, Ldev/flexy/controlcenter/Privacy$Use;->icon:Landroid/graphics/drawable/Drawable;

    .line 270
    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 271
    goto/16 :goto_11e

    .line 251
    :catchall_1b3
    move-exception v0

    :try_start_1b4
    monitor-exit v8
    :try_end_1b5
    .catchall {:try_start_1b4 .. :try_end_1b5} :catchall_1b3

    throw v0

    .line 236
    :catchall_1b6
    move-exception v0

    :try_start_1b7
    monitor-exit v7
    :try_end_1b8
    .catchall {:try_start_1b7 .. :try_end_1b8} :catchall_1b6

    throw v0

    .line 273
    :cond_1b9
    new-instance v0, Ldev/flexy/controlcenter/Privacy$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Ldev/flexy/controlcenter/Privacy$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v2, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 282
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

    .line 174
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_c

    .line 175
    return v2

    .line 177
    :cond_c
    move v0, v2

    :goto_d
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_3a

    .line 178
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/flexy/controlcenter/Privacy$Use;

    .line 179
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldev/flexy/controlcenter/Privacy$Use;

    .line 180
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

    .line 177
    :cond_36
    add-int/lit8 v0, v0, 0x1

    goto :goto_d

    .line 181
    :cond_39
    :goto_39
    return v2

    .line 184
    :cond_3a
    const/4 p0, 0x1

    return p0
.end method

.method static statusArrow(Landroid/graphics/Canvas;Ldev/flexy/controlcenter/CCView;FFI)F
    .registers 14

    .line 547
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 548
    nop

    .line 549
    sget-object v2, Ldev/flexy/controlcenter/Privacy;->uses:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2e

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldev/flexy/controlcenter/Privacy$Use;

    .line 550
    iget v4, v3, Ldev/flexy/controlcenter/Privacy$Use;->type:I

    const/4 v5, 0x2

    if-ne v4, v5, :cond_2d

    iget-boolean v4, v3, Ldev/flexy/controlcenter/Privacy$Use;->active:Z

    if-nez v4, :cond_2a

    iget-wide v3, v3, Ldev/flexy/controlcenter/Privacy$Use;->last:J

    sub-long v3, v0, v3

    const-wide/16 v5, 0x7530

    cmp-long v3, v3, v5

    if-gez v3, :cond_2d

    .line 551
    :cond_2a
    nop

    .line 552
    const/4 v0, 0x1

    goto :goto_2f

    .line 554
    :cond_2d
    goto :goto_b

    .line 549
    :cond_2e
    const/4 v0, 0x0

    .line 555
    :goto_2f
    invoke-static {p1}, Ldev/flexy/controlcenter/Privacy;->ask(Ldev/flexy/controlcenter/CCView;)V

    .line 556
    if-nez v0, :cond_35

    .line 557
    return p2

    .line 559
    :cond_35
    invoke-static {}, Ldev/flexy/controlcenter/Privacy;->addGlyphs()V

    .line 560
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result p1

    .line 561
    const/high16 v0, 0x41300000    # 11.0f

    mul-float v5, p1, v0

    .line 562
    const v0, 0x40f66666    # 7.7f

    mul-float/2addr v0, p1

    sub-float v0, p2, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float v8, v5, v1

    sub-float/2addr v0, v8

    .line 563
    const-string v2, "location.fill"

    const/high16 v1, 0x41280000    # 10.5f

    mul-float v6, p1, v1

    move-object v1, p0

    move v3, v0

    move v4, p3

    move v7, p4

    invoke-static/range {v1 .. v7}, Ldev/flexy/controlcenter/Glyphs;->drawInkFit(Landroid/graphics/Canvas;Ljava/lang/String;FFFFI)V
    :try_end_58
    .catchall {:try_start_0 .. :try_end_58} :catchall_5a

    .line 564
    sub-float/2addr v0, v8

    return v0

    .line 565
    :catchall_5a
    move-exception p0

    .line 566
    const-string p1, "privacy arrow"

    invoke-static {p1, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 567
    return p2
.end method

.method private static step(Ldev/flexy/controlcenter/CCView;)V
    .registers 7

    .line 372
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 373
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

    .line 374
    :goto_1e
    sput-wide v0, Ldev/flexy/controlcenter/Privacy;->stepAt:J

    .line 375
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

    .line 376
    return-void
.end method

.method static touch(Ldev/flexy/controlcenter/CCView;Landroid/view/MotionEvent;)Z
    .registers 9

    .line 505
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    .line 506
    sget-boolean v2, Ldev/flexy/controlcenter/Privacy;->open:Z

    const-wide/16 v3, 0x0

    const/4 v5, 0x1

    if-nez v2, :cond_7d

    sget v2, Ldev/flexy/controlcenter/Privacy;->t:F

    const v6, 0x3a83126f    # 0.001f

    cmpl-float v2, v2, v6

    if-lez v2, :cond_16

    goto :goto_7d

    .line 514
    :cond_16
    const v2, 0x3f7d70a4    # 0.99f

    if-nez v1, :cond_46

    .line 515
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

    .line 516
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

    .line 517
    sget-boolean p0, Ldev/flexy/controlcenter/Privacy;->pressRow:Z

    return p0

    .line 519
    :cond_46
    sget-boolean v6, Ldev/flexy/controlcenter/Privacy;->pressRow:Z

    if-nez v6, :cond_4b

    .line 520
    return v0

    .line 522
    :cond_4b
    if-ne v1, v5, :cond_77

    .line 523
    sput-boolean v0, Ldev/flexy/controlcenter/Privacy;->pressRow:Z

    .line 524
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

    .line 525
    sput-boolean v5, Ldev/flexy/controlcenter/Privacy;->open:Z

    .line 526
    sput-wide v3, Ldev/flexy/controlcenter/Privacy;->stepAt:J

    .line 527
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->invalidate()V

    goto :goto_7c

    .line 529
    :cond_77
    const/4 p0, 0x3

    if-ne v1, p0, :cond_7c

    .line 530
    sput-boolean v0, Ldev/flexy/controlcenter/Privacy;->pressRow:Z

    .line 532
    :cond_7c
    :goto_7c
    return v5

    .line 507
    :cond_7d
    :goto_7d
    if-ne v1, v5, :cond_8a

    sget-boolean p1, Ldev/flexy/controlcenter/Privacy;->open:Z

    if-eqz p1, :cond_8a

    .line 508
    sput-boolean v0, Ldev/flexy/controlcenter/Privacy;->open:Z

    .line 509
    sput-wide v3, Ldev/flexy/controlcenter/Privacy;->stepAt:J

    .line 510
    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->invalidate()V
    :try_end_8a
    .catchall {:try_start_1 .. :try_end_8a} :catchall_8b

    .line 512
    :cond_8a
    return v5

    .line 533
    :catchall_8b
    move-exception p0

    .line 534
    const-string p1, "privacy touch"

    invoke-static {p1, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 535
    return v0
.end method
