.class final Ldev/flexy/controlcenter/MotionCues;
.super Ljava/lang/Object;
.source "MotionCues.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/flexy/controlcenter/MotionCues$Dots;
    }
.end annotation


# static fields
.field static final AUTO:I = 0x2

.field static final OFF:I = 0x0

.field static final ON:I = 0x1

.field private static final PREFS:Ljava/lang/String; = "oneglass_motion_cues"

.field private static final SENSOR:Landroid/hardware/SensorEventListener;

.field private static avg:F

.field private static calmSince:J

.field private static ctx:Landroid/content/Context;

.field private static dots:Ldev/flexy/controlcenter/MotionCues$Dots;

.field private static h:Landroid/os/Handler;

.field private static lastTick:J

.field private static listenFast:Z

.field private static listening:Z

.field private static loaded:Z

.field private static mode:I

.field private static moving:Z

.field private static receiver:Z

.field private static screenOn:Z

.field private static shown:Z

.field private static wm:Landroid/view/WindowManager;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 33
    const/4 v0, 0x0

    sput v0, Ldev/flexy/controlcenter/MotionCues;->mode:I

    .line 35
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/MotionCues;->screenOn:Z

    .line 244
    new-instance v0, Ldev/flexy/controlcenter/MotionCues$15;

    invoke-direct {v0}, Ldev/flexy/controlcenter/MotionCues$15;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/MotionCues;->SENSOR:Landroid/hardware/SensorEventListener;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    return-void
.end method

.method static synthetic access$000(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;)V
    .registers 2

    .line 27
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/MotionCues;->menu(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;)V

    return-void
.end method

.method static synthetic access$100()Z
    .registers 1

    .line 27
    sget-boolean v0, Ldev/flexy/controlcenter/MotionCues;->screenOn:Z

    return v0
.end method

.method static synthetic access$102(Z)Z
    .registers 1

    .line 27
    sput-boolean p0, Ldev/flexy/controlcenter/MotionCues;->screenOn:Z

    return p0
.end method

.method static synthetic access$200()V
    .registers 0

    .line 27
    invoke-static {}, Ldev/flexy/controlcenter/MotionCues;->apply()V

    return-void
.end method

.method static synthetic access$300()Z
    .registers 1

    .line 27
    sget-boolean v0, Ldev/flexy/controlcenter/MotionCues;->moving:Z

    return v0
.end method

.method static synthetic access$400(Z)V
    .registers 1

    .line 27
    invoke-static {p0}, Ldev/flexy/controlcenter/MotionCues;->listen(Z)V

    return-void
.end method

.method static synthetic access$500()V
    .registers 0

    .line 27
    invoke-static {}, Ldev/flexy/controlcenter/MotionCues;->unlisten()V

    return-void
.end method

.method static synthetic access$600()V
    .registers 0

    .line 27
    invoke-static {}, Ldev/flexy/controlcenter/MotionCues;->showDots()V

    return-void
.end method

.method static synthetic access$700()V
    .registers 0

    .line 27
    invoke-static {}, Ldev/flexy/controlcenter/MotionCues;->hideDots()V

    return-void
.end method

.method static synthetic access$800(FFFJ)V
    .registers 5

    .line 27
    invoke-static {p0, p1, p2, p3, p4}, Ldev/flexy/controlcenter/MotionCues;->onAccel(FFFJ)V

    return-void
.end method

.method private static apply()V
    .registers 2

    .line 215
    sget-object v0, Ldev/flexy/controlcenter/MotionCues;->h:Landroid/os/Handler;

    if-nez v0, :cond_5

    .line 216
    return-void

    .line 218
    :cond_5
    sget-object v0, Ldev/flexy/controlcenter/MotionCues;->h:Landroid/os/Handler;

    new-instance v1, Ldev/flexy/controlcenter/MotionCues$14;

    invoke-direct {v1}, Ldev/flexy/controlcenter/MotionCues$14;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 240
    return-void
.end method

.method private static hideDots()V
    .registers 2

    .line 394
    sget-boolean v0, Ldev/flexy/controlcenter/MotionCues;->shown:Z

    if-eqz v0, :cond_1b

    sget-object v0, Ldev/flexy/controlcenter/MotionCues;->dots:Ldev/flexy/controlcenter/MotionCues$Dots;

    if-nez v0, :cond_9

    goto :goto_1b

    .line 397
    :cond_9
    const/4 v0, 0x0

    sput-boolean v0, Ldev/flexy/controlcenter/MotionCues;->shown:Z

    .line 399
    :try_start_c
    sget-object v0, Ldev/flexy/controlcenter/MotionCues;->wm:Landroid/view/WindowManager;

    sget-object v1, Ldev/flexy/controlcenter/MotionCues;->dots:Ldev/flexy/controlcenter/MotionCues$Dots;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V
    :try_end_13
    .catchall {:try_start_c .. :try_end_13} :catchall_14

    .line 402
    goto :goto_1a

    .line 400
    :catchall_14
    move-exception v0

    .line 401
    const-string v1, "motion cues: remove"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 403
    :goto_1a
    return-void

    .line 395
    :cond_1b
    :goto_1b
    return-void
.end method

.method private static listen(Z)V
    .registers 6

    .line 266
    sget-object v0, Ldev/flexy/controlcenter/MotionCues;->ctx:Landroid/content/Context;

    if-nez v0, :cond_5

    .line 267
    return-void

    .line 269
    :cond_5
    sget-boolean v0, Ldev/flexy/controlcenter/MotionCues;->listening:Z

    if-eqz v0, :cond_e

    sget-boolean v0, Ldev/flexy/controlcenter/MotionCues;->listenFast:Z

    if-ne v0, p0, :cond_e

    .line 270
    return-void

    .line 272
    :cond_e
    sget-object v0, Ldev/flexy/controlcenter/MotionCues;->ctx:Landroid/content/Context;

    const-string v1, "sensor"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/SensorManager;

    .line 273
    if-nez v0, :cond_1c

    const/4 v1, 0x0

    goto :goto_22

    :cond_1c
    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v1

    .line 274
    :goto_22
    if-nez v1, :cond_25

    .line 275
    return-void

    .line 277
    :cond_25
    sget-boolean v2, Ldev/flexy/controlcenter/MotionCues;->listening:Z

    if-eqz v2, :cond_31

    .line 278
    sget-object v2, Ldev/flexy/controlcenter/MotionCues;->SENSOR:Landroid/hardware/SensorEventListener;

    invoke-virtual {v0, v2}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    .line 279
    const/4 v2, 0x0

    sput-boolean v2, Ldev/flexy/controlcenter/MotionCues;->listening:Z

    .line 281
    :cond_31
    if-eqz p0, :cond_3b

    .line 282
    sget-object v2, Ldev/flexy/controlcenter/MotionCues;->SENSOR:Landroid/hardware/SensorEventListener;

    const/4 v3, 0x1

    invoke-virtual {v0, v2, v1, v3}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    move-result v0

    goto :goto_47

    .line 283
    :cond_3b
    sget-object v2, Ldev/flexy/controlcenter/MotionCues;->SENSOR:Landroid/hardware/SensorEventListener;

    const v3, 0x186a0

    const v4, 0xf4240

    invoke-virtual {v0, v2, v1, v3, v4}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;II)Z

    move-result v0

    :goto_47
    sput-boolean v0, Ldev/flexy/controlcenter/MotionCues;->listening:Z

    .line 284
    sput-boolean p0, Ldev/flexy/controlcenter/MotionCues;->listenFast:Z

    .line 285
    const-wide/16 v0, 0x0

    sput-wide v0, Ldev/flexy/controlcenter/MotionCues;->lastTick:J

    .line 286
    return-void
.end method

.method private static menu(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;)V
    .registers 6

    .line 105
    new-instance v0, Ldev/flexy/controlcenter/Menu;

    invoke-direct {v0}, Ldev/flexy/controlcenter/Menu;-><init>()V

    invoke-virtual {v0, p0, p1}, Ldev/flexy/controlcenter/Menu;->from(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;)Ldev/flexy/controlcenter/Menu;

    move-result-object p1

    .line 106
    const-string v0, "\u0410\u0432\u0442\u043e\u043c\u0430\u0442\u0438\u0447\u0435\u0441\u043a\u0438 \u0432 \u0442\u0440\u0430\u043d\u0441\u043f\u043e\u0440\u0442\u0435"

    const-string v1, "Automatically in a vehicle"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ldev/flexy/controlcenter/MotionCues$11;

    invoke-direct {v1}, Ldev/flexy/controlcenter/MotionCues$11;-><init>()V

    new-instance v2, Ldev/flexy/controlcenter/MotionCues$12;

    invoke-direct {v2}, Ldev/flexy/controlcenter/MotionCues$12;-><init>()V

    const-string v3, "motion"

    invoke-virtual {p1, v3, v0, v1, v2}, Ldev/flexy/controlcenter/Menu;->check(Ljava/lang/String;Ljava/lang/String;Ldev/flexy/controlcenter/Fn$Bool;Ljava/lang/Runnable;)Ldev/flexy/controlcenter/Menu;

    move-result-object p1

    .line 118
    const-string v0, "\u0412\u043a\u043b\u044e\u0447\u0435\u043d\u043e"

    const-string v1, "On"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ldev/flexy/controlcenter/MotionCues$9;

    invoke-direct {v1}, Ldev/flexy/controlcenter/MotionCues$9;-><init>()V

    new-instance v2, Ldev/flexy/controlcenter/MotionCues$10;

    invoke-direct {v2}, Ldev/flexy/controlcenter/MotionCues$10;-><init>()V

    invoke-virtual {p1, v3, v0, v1, v2}, Ldev/flexy/controlcenter/Menu;->check(Ljava/lang/String;Ljava/lang/String;Ldev/flexy/controlcenter/Fn$Bool;Ljava/lang/Runnable;)Ldev/flexy/controlcenter/Menu;

    move-result-object p1

    .line 129
    const-string v0, "\u0412\u044b\u043a\u043b\u044e\u0447\u0435\u043d\u043e"

    const-string v1, "Off"

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ldev/flexy/controlcenter/MotionCues$7;

    invoke-direct {v1}, Ldev/flexy/controlcenter/MotionCues$7;-><init>()V

    new-instance v2, Ldev/flexy/controlcenter/MotionCues$8;

    invoke-direct {v2}, Ldev/flexy/controlcenter/MotionCues$8;-><init>()V

    invoke-virtual {p1, v3, v0, v1, v2}, Ldev/flexy/controlcenter/Menu;->check(Ljava/lang/String;Ljava/lang/String;Ldev/flexy/controlcenter/Fn$Bool;Ljava/lang/Runnable;)Ldev/flexy/controlcenter/Menu;

    move-result-object p1

    .line 140
    invoke-virtual {p1, p0}, Ldev/flexy/controlcenter/Menu;->show(Ldev/flexy/controlcenter/CCView;)Ldev/flexy/controlcenter/Menu;

    .line 141
    return-void
.end method

.method static mode()I
    .registers 3

    .line 146
    sget-boolean v0, Ldev/flexy/controlcenter/MotionCues;->loaded:Z

    if-nez v0, :cond_23

    .line 148
    :try_start_4
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->context()Landroid/content/Context;

    move-result-object v0

    .line 149
    if-eqz v0, :cond_1c

    .line 150
    const-string v1, "oneglass_motion_cues"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "mode"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Ldev/flexy/controlcenter/MotionCues;->mode:I

    .line 151
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/MotionCues;->loaded:Z
    :try_end_1c
    .catchall {:try_start_4 .. :try_end_1c} :catchall_1d

    .line 155
    :cond_1c
    goto :goto_23

    .line 153
    :catchall_1d
    move-exception v0

    .line 154
    const-string v1, "motion cues: load"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 157
    :cond_23
    :goto_23
    sget v0, Ldev/flexy/controlcenter/MotionCues;->mode:I

    return v0
.end method

.method static module(Ldev/flexy/controlcenter/Modules$Info;)Ldev/flexy/controlcenter/Module;
    .registers 9

    .line 79
    new-instance v7, Ldev/flexy/controlcenter/ToggleModule;

    new-instance v2, Ldev/flexy/controlcenter/MotionCues$5;

    invoke-direct {v2}, Ldev/flexy/controlcenter/MotionCues$5;-><init>()V

    new-instance v3, Ldev/flexy/controlcenter/MotionCues$6;

    invoke-direct {v3}, Ldev/flexy/controlcenter/MotionCues$6;-><init>()V

    const-string v5, "motion"

    const-string v6, "motion"

    const v4, -0xf57b01

    move-object v0, v7

    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Ldev/flexy/controlcenter/ToggleModule;-><init>(Ldev/flexy/controlcenter/Modules$Info;Ldev/flexy/controlcenter/Fn$Bool;Ldev/flexy/controlcenter/Fn$ModuleAction;ILjava/lang/String;Ljava/lang/String;)V

    new-instance p0, Ldev/flexy/controlcenter/MotionCues$4;

    invoke-direct {p0}, Ldev/flexy/controlcenter/MotionCues$4;-><init>()V

    .line 89
    invoke-virtual {v7, p0}, Ldev/flexy/controlcenter/ToggleModule;->stateText(Ldev/flexy/controlcenter/Fn$Str;)Ldev/flexy/controlcenter/ToggleModule;

    move-result-object p0

    new-instance v0, Ldev/flexy/controlcenter/MotionCues$3;

    invoke-direct {v0}, Ldev/flexy/controlcenter/MotionCues$3;-><init>()V

    .line 96
    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/ToggleModule;->onHold(Ldev/flexy/controlcenter/Fn$ModuleAction;)Ldev/flexy/controlcenter/ToggleModule;

    move-result-object p0

    .line 79
    return-object p0
.end method

.method private static onAccel(FFFJ)V
    .registers 12

    .line 300
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 302
    sget-wide v2, Ldev/flexy/controlcenter/MotionCues;->lastTick:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-nez v2, :cond_10

    const v2, 0x3ca3d70a    # 0.02f

    goto :goto_24

    :cond_10
    sget-wide v2, Ldev/flexy/controlcenter/MotionCues;->lastTick:J

    sub-long v2, p3, v2

    long-to-float v2, v2

    const v3, 0x4e6e6b28    # 1.0E9f

    div-float/2addr v2, v3

    const/high16 v3, 0x3e800000    # 0.25f

    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const/4 v3, 0x0

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 303
    :goto_24
    sput-wide p3, Ldev/flexy/controlcenter/MotionCues;->lastTick:J

    .line 305
    nop

    .line 306
    nop

    .line 307
    nop

    .line 309
    const/4 p3, 0x0

    :try_start_2a
    sget-object p4, Ldev/flexy/controlcenter/MotionCues;->wm:Landroid/view/WindowManager;

    if-eqz p4, :cond_35

    sget-object p4, Ldev/flexy/controlcenter/MotionCues;->wm:Landroid/view/WindowManager;

    invoke-interface {p4}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p4

    goto :goto_36

    :cond_35
    const/4 p4, 0x0

    .line 310
    :goto_36
    if-eqz p4, :cond_3d

    .line 311
    invoke-virtual {p4}, Landroid/view/Display;->getRotation()I

    move-result p4
    :try_end_3c
    .catchall {:try_start_2a .. :try_end_3c} :catchall_3f

    goto :goto_3e

    .line 310
    :cond_3d
    move p4, p3

    .line 315
    :goto_3e
    goto :goto_41

    .line 313
    :catchall_3f
    move-exception p4

    .line 314
    move p4, p3

    .line 316
    :goto_41
    packed-switch p4, :pswitch_data_c8

    move p4, p0

    move v3, p1

    goto :goto_52

    .line 326
    :pswitch_47
    nop

    .line 327
    neg-float p4, p0

    .line 328
    move v3, p4

    move p4, p1

    goto :goto_52

    .line 322
    :pswitch_4c
    neg-float p4, p0

    .line 323
    neg-float v3, p1

    .line 324
    goto :goto_52

    .line 318
    :pswitch_4f
    neg-float p4, p1

    .line 319
    nop

    .line 320
    move v3, p0

    .line 332
    :goto_52
    mul-float/2addr p0, p0

    mul-float/2addr p1, p1

    add-float/2addr p0, p1

    mul-float/2addr p2, p2

    add-float/2addr p0, p2

    float-to-double p0, p0

    invoke-static {p0, p1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p0

    double-to-float p0, p0

    .line 333
    sget p1, Ldev/flexy/controlcenter/MotionCues;->mode:I

    const/4 p2, 0x2

    if-ne p1, p2, :cond_b2

    .line 335
    sget p1, Ldev/flexy/controlcenter/MotionCues;->avg:F

    sget p2, Ldev/flexy/controlcenter/MotionCues;->avg:F

    sub-float/2addr p0, p2

    const/high16 p2, 0x40800000    # 4.0f

    div-float p2, v2, p2

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v6, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    mul-float/2addr p0, p2

    add-float/2addr p1, p0

    sput p1, Ldev/flexy/controlcenter/MotionCues;->avg:F

    .line 336
    sget-boolean p0, Ldev/flexy/controlcenter/MotionCues;->moving:Z

    if-nez p0, :cond_8b

    sget p0, Ldev/flexy/controlcenter/MotionCues;->avg:F

    const p1, 0x3e99999a    # 0.3f

    cmpl-float p0, p0, p1

    if-lez p0, :cond_8b

    .line 337
    const/4 p0, 0x1

    sput-boolean p0, Ldev/flexy/controlcenter/MotionCues;->moving:Z

    .line 338
    sput-wide v4, Ldev/flexy/controlcenter/MotionCues;->calmSince:J

    .line 339
    invoke-static {}, Ldev/flexy/controlcenter/MotionCues;->apply()V

    goto :goto_b2

    .line 340
    :cond_8b
    sget-boolean p0, Ldev/flexy/controlcenter/MotionCues;->moving:Z

    if-eqz p0, :cond_b2

    .line 341
    sget p0, Ldev/flexy/controlcenter/MotionCues;->avg:F

    const p1, 0x3e0f5c29    # 0.14f

    cmpg-float p0, p0, p1

    if-gez p0, :cond_b0

    .line 342
    sget-wide p0, Ldev/flexy/controlcenter/MotionCues;->calmSince:J

    cmp-long p0, p0, v4

    if-nez p0, :cond_a1

    .line 343
    sput-wide v0, Ldev/flexy/controlcenter/MotionCues;->calmSince:J

    goto :goto_b2

    .line 344
    :cond_a1
    sget-wide p0, Ldev/flexy/controlcenter/MotionCues;->calmSince:J

    sub-long/2addr v0, p0

    const-wide/16 p0, 0x3a98

    cmp-long p0, v0, p0

    if-lez p0, :cond_b2

    .line 345
    sput-boolean p3, Ldev/flexy/controlcenter/MotionCues;->moving:Z

    .line 346
    invoke-static {}, Ldev/flexy/controlcenter/MotionCues;->apply()V

    goto :goto_b2

    .line 349
    :cond_b0
    sput-wide v4, Ldev/flexy/controlcenter/MotionCues;->calmSince:J

    .line 353
    :cond_b2
    :goto_b2
    sget-object p0, Ldev/flexy/controlcenter/MotionCues;->dots:Ldev/flexy/controlcenter/MotionCues$Dots;

    if-eqz p0, :cond_c6

    sget-boolean p0, Ldev/flexy/controlcenter/MotionCues;->shown:Z

    if-eqz p0, :cond_c6

    .line 354
    sget-object p0, Ldev/flexy/controlcenter/MotionCues;->dots:Ldev/flexy/controlcenter/MotionCues$Dots;

    const p1, 0x3dcccccd    # 0.1f

    invoke-static {p1, v2}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-virtual {p0, p4, v3, p1}, Ldev/flexy/controlcenter/MotionCues$Dots;->feed(FFF)V

    .line 356
    :cond_c6
    return-void

    nop

    :pswitch_data_c8
    .packed-switch 0x1
        :pswitch_4f
        :pswitch_4c
        :pswitch_47
    .end packed-switch
.end method

.method static register()V
    .registers 8

    .line 57
    :try_start_0
    new-instance v7, Ldev/flexy/controlcenter/Modules$Info;

    const-string v1, "motion"

    new-instance v2, Ldev/flexy/controlcenter/MotionCues$1;

    invoke-direct {v2}, Ldev/flexy/controlcenter/MotionCues$1;-><init>()V

    const-string v3, "motion"

    sget-object v4, Ldev/flexy/controlcenter/Modules;->S1x1:[[I

    const-string v6, "motion"

    const/4 v5, 0x0

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Ldev/flexy/controlcenter/Modules$Info;-><init>(Ljava/lang/String;Ldev/flexy/controlcenter/Fn$Str;Ljava/lang/String;[[ILjava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ldev/flexy/controlcenter/MotionCues$2;

    invoke-direct {v0}, Ldev/flexy/controlcenter/MotionCues$2;-><init>()V

    invoke-static {v7, v0}, Ldev/flexy/controlcenter/Modules;->register(Ldev/flexy/controlcenter/Modules$Info;Ldev/flexy/controlcenter/Fn$Factory;)V
    :try_end_1c
    .catchall {:try_start_0 .. :try_end_1c} :catchall_1d

    .line 70
    goto :goto_23

    .line 68
    :catchall_1d
    move-exception v0

    .line 69
    const-string v1, "motion cues: register"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 72
    :goto_23
    :try_start_23
    invoke-static {}, Ldev/flexy/controlcenter/MotionCues;->start()V
    :try_end_26
    .catchall {:try_start_23 .. :try_end_26} :catchall_27

    .line 75
    goto :goto_2d

    .line 73
    :catchall_27
    move-exception v0

    .line 74
    const-string v1, "motion cues: start"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 76
    :goto_2d
    return-void
.end method

.method static set(I)V
    .registers 4

    .line 161
    sput p0, Ldev/flexy/controlcenter/MotionCues;->mode:I

    .line 162
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/MotionCues;->loaded:Z

    .line 164
    const/4 v0, 0x0

    :try_start_6
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->context()Landroid/content/Context;

    move-result-object v1

    .line 165
    if-eqz v1, :cond_1f

    .line 166
    const-string v2, "oneglass_motion_cues"

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 167
    const-string v2, "mode"

    invoke-interface {v1, v2, p0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_1f
    .catchall {:try_start_6 .. :try_end_1f} :catchall_20

    .line 171
    :cond_1f
    goto :goto_26

    .line 169
    :catchall_20
    move-exception p0

    .line 170
    const-string v1, "motion cues: save"

    invoke-static {v1, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 172
    :goto_26
    sput-boolean v0, Ldev/flexy/controlcenter/MotionCues;->moving:Z

    .line 173
    const/4 p0, 0x0

    sput p0, Ldev/flexy/controlcenter/MotionCues;->avg:F

    .line 176
    sget-boolean p0, Ldev/flexy/controlcenter/MotionCues;->receiver:Z

    if-nez p0, :cond_39

    .line 178
    :try_start_2f
    invoke-static {}, Ldev/flexy/controlcenter/MotionCues;->start()V
    :try_end_32
    .catchall {:try_start_2f .. :try_end_32} :catchall_33

    .line 181
    goto :goto_39

    .line 179
    :catchall_33
    move-exception p0

    .line 180
    const-string v0, "motion cues: start"

    invoke-static {v0, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 183
    :cond_39
    :goto_39
    invoke-static {}, Ldev/flexy/controlcenter/MotionCues;->apply()V

    .line 184
    return-void
.end method

.method private static showDots()V
    .registers 11

    .line 361
    sget-boolean v0, Ldev/flexy/controlcenter/MotionCues;->shown:Z

    if-nez v0, :cond_75

    sget-object v0, Ldev/flexy/controlcenter/MotionCues;->ctx:Landroid/content/Context;

    if-nez v0, :cond_9

    goto :goto_75

    .line 364
    :cond_9
    sget-object v0, Ldev/flexy/controlcenter/MotionCues;->wm:Landroid/view/WindowManager;

    if-nez v0, :cond_19

    .line 365
    sget-object v0, Ldev/flexy/controlcenter/MotionCues;->ctx:Landroid/content/Context;

    const-string v1, "window"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    sput-object v0, Ldev/flexy/controlcenter/MotionCues;->wm:Landroid/view/WindowManager;

    .line 367
    :cond_19
    sget-object v0, Ldev/flexy/controlcenter/MotionCues;->dots:Ldev/flexy/controlcenter/MotionCues$Dots;

    if-nez v0, :cond_26

    .line 368
    new-instance v0, Ldev/flexy/controlcenter/MotionCues$Dots;

    sget-object v1, Ldev/flexy/controlcenter/MotionCues;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Ldev/flexy/controlcenter/MotionCues$Dots;-><init>(Landroid/content/Context;)V

    sput-object v0, Ldev/flexy/controlcenter/MotionCues;->dots:Ldev/flexy/controlcenter/MotionCues$Dots;

    .line 370
    :cond_26
    const/16 v0, 0x7e1

    const/16 v1, 0x7df

    const/16 v2, 0x7d6

    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    .line 371
    const/4 v1, 0x0

    :goto_31
    const/4 v2, 0x3

    if-ge v1, v2, :cond_74

    aget v9, v0, v1

    .line 373
    :try_start_36
    new-instance v10, Landroid/view/WindowManager$LayoutParams;

    const v7, 0x1000338

    const/4 v8, -0x3

    const/4 v4, -0x1

    const/4 v5, -0x1

    move-object v3, v10

    move v6, v9

    invoke-direct/range {v3 .. v8}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 381
    iput v2, v10, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    .line 382
    const-string v2, "OneGlassMotionCues"

    invoke-virtual {v10, v2}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    .line 383
    sget-object v2, Ldev/flexy/controlcenter/MotionCues;->wm:Landroid/view/WindowManager;

    sget-object v3, Ldev/flexy/controlcenter/MotionCues;->dots:Ldev/flexy/controlcenter/MotionCues$Dots;

    invoke-interface {v2, v3, v10}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 384
    const/4 v2, 0x1

    sput-boolean v2, Ldev/flexy/controlcenter/MotionCues;->shown:Z

    .line 385
    sget-object v2, Ldev/flexy/controlcenter/MotionCues;->dots:Ldev/flexy/controlcenter/MotionCues$Dots;

    invoke-virtual {v2}, Ldev/flexy/controlcenter/MotionCues$Dots;->fadeIn()V
    :try_end_59
    .catchall {:try_start_36 .. :try_end_59} :catchall_5a

    .line 386
    return-void

    .line 387
    :catchall_5a
    move-exception v2

    .line 388
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "motion cues: window "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v2}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 371
    add-int/lit8 v1, v1, 0x1

    goto :goto_31

    .line 391
    :cond_74
    return-void

    .line 362
    :cond_75
    :goto_75
    return-void
.end method

.method private static start()V
    .registers 4

    .line 187
    invoke-static {}, Ldev/flexy/controlcenter/Controls;->context()Landroid/content/Context;

    move-result-object v0

    .line 188
    if-eqz v0, :cond_50

    sget-boolean v1, Ldev/flexy/controlcenter/MotionCues;->receiver:Z

    if-eqz v1, :cond_b

    goto :goto_50

    .line 191
    :cond_b
    sput-object v0, Ldev/flexy/controlcenter/MotionCues;->ctx:Landroid/content/Context;

    .line 192
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v1, Ldev/flexy/controlcenter/MotionCues;->h:Landroid/os/Handler;

    .line 193
    const/4 v1, 0x1

    sput-boolean v1, Ldev/flexy/controlcenter/MotionCues;->receiver:Z

    .line 194
    new-instance v2, Landroid/content/IntentFilter;

    invoke-direct {v2}, Landroid/content/IntentFilter;-><init>()V

    .line 195
    const-string v3, "android.intent.action.SCREEN_ON"

    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 196
    const-string v3, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 197
    new-instance v3, Ldev/flexy/controlcenter/MotionCues$13;

    invoke-direct {v3}, Ldev/flexy/controlcenter/MotionCues$13;-><init>()V

    invoke-virtual {v0, v3, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 205
    :try_start_32
    const-string v2, "power"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    .line 206
    if-eqz v0, :cond_45

    invoke-virtual {v0}, Landroid/os/PowerManager;->isInteractive()Z

    move-result v0

    if-eqz v0, :cond_43

    goto :goto_45

    :cond_43
    const/4 v0, 0x0

    goto :goto_46

    :cond_45
    :goto_45
    move v0, v1

    :goto_46
    sput-boolean v0, Ldev/flexy/controlcenter/MotionCues;->screenOn:Z
    :try_end_48
    .catchall {:try_start_32 .. :try_end_48} :catchall_49

    .line 209
    goto :goto_4c

    .line 207
    :catchall_49
    move-exception v0

    .line 208
    sput-boolean v1, Ldev/flexy/controlcenter/MotionCues;->screenOn:Z

    .line 210
    :goto_4c
    invoke-static {}, Ldev/flexy/controlcenter/MotionCues;->apply()V

    .line 211
    return-void

    .line 189
    :cond_50
    :goto_50
    return-void
.end method

.method private static unlisten()V
    .registers 2

    .line 289
    sget-boolean v0, Ldev/flexy/controlcenter/MotionCues;->listening:Z

    if-eqz v0, :cond_1e

    sget-object v0, Ldev/flexy/controlcenter/MotionCues;->ctx:Landroid/content/Context;

    if-nez v0, :cond_9

    goto :goto_1e

    .line 292
    :cond_9
    const/4 v0, 0x0

    sput-boolean v0, Ldev/flexy/controlcenter/MotionCues;->listening:Z

    .line 293
    sget-object v0, Ldev/flexy/controlcenter/MotionCues;->ctx:Landroid/content/Context;

    const-string v1, "sensor"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/SensorManager;

    .line 294
    if-eqz v0, :cond_1d

    .line 295
    sget-object v1, Ldev/flexy/controlcenter/MotionCues;->SENSOR:Landroid/hardware/SensorEventListener;

    invoke-virtual {v0, v1}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    .line 297
    :cond_1d
    return-void

    .line 290
    :cond_1e
    :goto_1e
    return-void
.end method
