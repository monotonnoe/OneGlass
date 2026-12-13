.class final Ldev/flexy/controlcenter/GlassLook;
.super Ljava/lang/Object;
.source "GlassLook.java"


# static fields
.field private static final POOL:[Ldev/flexy/controlcenter/Glass$Look;

.field private static final TINT_SOLID:I = -0xb7b7b6

.field static volatile clarity:F

.field static volatile edge27:Z

.field private static next:I

.field private static prefsRead:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 24
    const/high16 v0, 0x3f000000    # 0.5f

    sput v0, Ldev/flexy/controlcenter/GlassLook;->clarity:F

    .line 25
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/GlassLook;->edge27:Z

    .line 31
    const/16 v0, 0x80

    new-array v0, v0, [Ldev/flexy/controlcenter/Glass$Look;

    sput-object v0, Ldev/flexy/controlcenter/GlassLook;->POOL:[Ldev/flexy/controlcenter/Glass$Look;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    return-void
.end method

.method static synthetic access$000(I)Ljava/lang/String;
    .registers 1

    .line 23
    invoke-static {p0}, Ldev/flexy/controlcenter/GlassLook;->text(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$102(Z)Z
    .registers 1

    .line 23
    sput-boolean p0, Ldev/flexy/controlcenter/GlassLook;->prefsRead:Z

    return p0
.end method

.method static synthetic access$200(Landroid/app/Activity;)V
    .registers 1

    .line 23
    invoke-static {p0}, Ldev/flexy/controlcenter/GlassLook;->notifyChange(Landroid/app/Activity;)V

    return-void
.end method

.method static addRows(Landroid/app/Activity;Ljava/lang/Object;Landroid/widget/LinearLayout;)V
    .registers 20

    .line 211
    move-object/from16 v0, p0

    const-string v1, "Glass transparency"

    const-string v2, "\u041f\u0440\u043e\u0437\u0440\u0430\u0447\u043d\u043e\u0441\u0442\u044c \u0441\u0442\u0435\u043a\u043b\u0430"

    :try_start_6
    const-string v3, "controlcenter"

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    .line 212
    const-string v5, "rows"

    invoke-static {v0, v5}, Ldev/flexy/controlcenter/GlassLook;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    .line 213
    const-string v6, "ui"

    invoke-static {v5, v6}, Ldev/flexy/controlcenter/GlassLook;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    .line 214
    const-string v7, "section"

    const-string v8, "LIQUID GLASS (iOS 27)"

    const-string v9, "\u041a\u0430\u043a \u043f\u043e\u043b\u0437\u0443\u043d\u043e\u043a \u00ab\u041f\u0440\u043e\u0437\u0440\u0430\u0447\u043d\u043e\u0441\u0442\u044c\u00bb \u0432 iOS 27: \u0432\u043b\u0435\u0432\u043e \u2014 \u043f\u043b\u043e\u0442\u043d\u0435\u0435 \u0438 \u0442\u0435\u043c\u043d\u0435\u0435 (\u0442\u043e\u043d\u0438\u0440\u043e\u0432\u0430\u043d\u043d\u043e\u0435), \u0432\u043f\u0440\u0430\u0432\u043e \u2014 \u043f\u0440\u043e\u0437\u0440\u0430\u0447\u043d\u0435\u0435, \u043f\u043b\u0438\u0442\u043a\u0438 \u043f\u043e\u0447\u0442\u0438 \u0440\u0430\u0441\u0442\u0432\u043e\u0440\u044f\u044e\u0442\u0441\u044f \u0432 \u0444\u043e\u043d\u0435. 50 % \u2014 \u043a\u0430\u043a \u0431\u044b\u043b\u043e. \u041a\u0440\u043e\u043c\u043a\u0430 iOS 27: \u0442\u0451\u043c\u043d\u044b\u0439 \u043a\u043e\u043d\u0442\u0443\u0440 \u0432\u043e\u043a\u0440\u0443\u0433 \u043f\u043b\u0438\u0442\u043e\u043a \u0438 \u044f\u0440\u0447\u0435 \u0431\u043b\u0438\u043a \u043d\u0430 \u043a\u0440\u0430\u044e."

    const-string v10, "Like iOS 27\'s transparency slider: left is denser and darker (tinted), right is clearer. 50 % is the previous look. iOS 27 edge: a dark outline around the tiles and a brighter rim."

    .line 215
    invoke-static {v9, v10}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    move-object/from16 v10, p2

    filled-new-array {v10, v8, v9}, [Ljava/lang/Object;

    move-result-object v8

    .line 214
    const/4 v9, 0x3

    invoke-static {v5, v7, v9, v8}, Ldev/flexy/controlcenter/GlassLook;->call(Ljava/lang/Object;Ljava/lang/String;I[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    .line 220
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v8

    const-string v10, "card"

    invoke-virtual {v8, v10}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    .line 221
    const-string v8, "glass_clarity"

    const/16 v10, 0x32

    invoke-interface {v3, v8, v10}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v8

    const/16 v10, 0x64

    invoke-static {v10, v8}, Ljava/lang/Math;->min(II)I

    move-result v8

    invoke-static {v4, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    .line 222
    nop

    .line 223
    const-class v11, Ldev/flexy/controlcenter/GlassSlider;

    invoke-virtual {v11}, Ljava/lang/Class;->getDeclaredConstructors()[Ljava/lang/reflect/Constructor;

    move-result-object v11

    array-length v12, v11

    move v14, v4

    const/4 v15, 0x0

    :goto_5a
    if-ge v14, v12, :cond_6c

    aget-object v16, v11, v14

    .line 224
    invoke-virtual/range {v16 .. v16}, Ljava/lang/reflect/Constructor;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v13

    array-length v13, v13

    const/4 v9, 0x4

    if-ne v13, v9, :cond_68

    .line 225
    move-object/from16 v15, v16

    .line 223
    :cond_68
    add-int/lit8 v14, v14, 0x1

    const/4 v9, 0x3

    goto :goto_5a

    .line 228
    :cond_6c
    const/4 v9, 0x1

    invoke-virtual {v15, v9}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    .line 229
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    filled-new-array {v6, v11, v10, v12}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v15, v6}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ldev/flexy/controlcenter/GlassSlider;

    .line 230
    invoke-static {v2, v1}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v6, v10}, Ldev/flexy/controlcenter/GlassSlider;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 231
    const-string v10, "sliderCell"

    invoke-static {v2, v1}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    filled-new-array {v7, v1, v6}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x3

    invoke-static {v5, v10, v2, v1}, Ldev/flexy/controlcenter/GlassLook;->call(Ljava/lang/Object;Ljava/lang/String;I[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 232
    if-nez v1, :cond_a0

    const/4 v13, 0x0

    goto :goto_b1

    .line 233
    :cond_a0
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v10, "value"

    invoke-virtual {v2, v10}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v13, v1

    check-cast v13, Landroid/widget/TextView;

    .line 234
    :goto_b1
    if-eqz v13, :cond_ba

    .line 235
    invoke-static {v8}, Ldev/flexy/controlcenter/GlassLook;->text(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v13, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 237
    :cond_ba
    new-instance v1, Ldev/flexy/controlcenter/GlassLook$1;

    invoke-direct {v1, v13, v3, v0}, Ldev/flexy/controlcenter/GlassLook$1;-><init>(Landroid/widget/TextView;Landroid/content/SharedPreferences;Landroid/app/Activity;)V

    invoke-virtual {v6, v1}, Ldev/flexy/controlcenter/GlassSlider;->setListener(Ldev/flexy/controlcenter/GlassSlider$Listener;)V

    .line 251
    const-string v1, "toggleRow"

    const-string v2, "\u041a\u0440\u043e\u043c\u043a\u0430 iOS 27"

    const-string v6, "iOS 27 edge"

    invoke-static {v2, v6}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v6, "\u0422\u0451\u043c\u043d\u044b\u0439 \u043a\u043e\u043d\u0442\u0443\u0440 \u0432\u043e\u043a\u0440\u0443\u0433 \u0441\u0442\u0435\u043a\u043b\u0430 \u0438 \u044f\u0440\u0447\u0435 \u0431\u043b\u0438\u043a"

    const-string v8, "Dark outline around the glass, brighter rim"

    .line 252
    invoke-static {v6, v8}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v8, "glass_edge27"

    .line 253
    invoke-interface {v3, v8, v9}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v8

    if-eqz v8, :cond_dd

    move v4, v9

    :cond_dd
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    new-instance v8, Ldev/flexy/controlcenter/GlassLook$2;

    invoke-direct {v8, v3, v0}, Ldev/flexy/controlcenter/GlassLook$2;-><init>(Landroid/content/SharedPreferences;Landroid/app/Activity;)V

    filled-new-array {v7, v2, v6, v4, v8}, [Ljava/lang/Object;

    move-result-object v0

    .line 251
    const/4 v2, 0x5

    invoke-static {v5, v1, v2, v0}, Ldev/flexy/controlcenter/GlassLook;->call(Ljava/lang/Object;Ljava/lang/String;I[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_ee
    .catchall {:try_start_6 .. :try_end_ee} :catchall_ef

    .line 262
    goto :goto_f5

    .line 260
    :catchall_ef
    move-exception v0

    .line 261
    const-string v1, "glass rows"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 263
    :goto_f5
    return-void
.end method

.method static adjust(Ldev/flexy/controlcenter/Glass$Look;)Ldev/flexy/controlcenter/Glass$Look;
    .registers 10

    .line 114
    if-nez p0, :cond_4

    .line 115
    const/4 p0, 0x0

    return-object p0

    .line 117
    :cond_4
    sget v0, Ldev/flexy/controlcenter/GlassLook;->clarity:F

    .line 118
    sget-boolean v1, Ldev/flexy/controlcenter/GlassLook;->edge27:Z

    .line 119
    iget v2, p0, Ldev/flexy/controlcenter/Glass$Look;->tint:I

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-nez v2, :cond_1a

    iget v2, p0, Ldev/flexy/controlcenter/Glass$Look;->surface:I

    invoke-static {v2}, Ldev/flexy/controlcenter/GlassLook;->alpha(I)I

    move-result v2

    const/16 v5, 0x80

    if-ge v2, v5, :cond_1a

    move v2, v4

    goto :goto_1b

    :cond_1a
    move v2, v3

    .line 120
    :goto_1b
    const/high16 v5, 0x3f000000    # 0.5f

    if-eqz v2, :cond_2e

    sub-float v2, v0, v5

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const v6, 0x3b83126f    # 0.004f

    cmpl-float v2, v2, v6

    if-lez v2, :cond_2e

    move v2, v4

    goto :goto_2f

    :cond_2e
    move v2, v3

    .line 121
    :goto_2f
    if-eqz v1, :cond_3a

    iget v1, p0, Ldev/flexy/controlcenter/Glass$Look;->ringAlpha:F

    const/4 v6, 0x0

    cmpl-float v1, v1, v6

    if-lez v1, :cond_3a

    move v1, v4

    goto :goto_3b

    :cond_3a
    move v1, v3

    .line 122
    :goto_3b
    if-nez v2, :cond_40

    if-nez v1, :cond_40

    .line 123
    return-object p0

    .line 125
    :cond_40
    sget-object v6, Ldev/flexy/controlcenter/GlassLook;->POOL:[Ldev/flexy/controlcenter/Glass$Look;

    array-length v7, v6

    :goto_43
    if-ge v3, v7, :cond_4d

    aget-object v8, v6, v3

    .line 126
    if-ne v8, p0, :cond_4a

    .line 127
    return-object p0

    .line 125
    :cond_4a
    add-int/lit8 v3, v3, 0x1

    goto :goto_43

    .line 130
    :cond_4d
    sget-object v3, Ldev/flexy/controlcenter/GlassLook;->POOL:[Ldev/flexy/controlcenter/Glass$Look;

    sget v6, Ldev/flexy/controlcenter/GlassLook;->next:I

    aget-object v3, v3, v6

    .line 131
    if-nez v3, :cond_60

    .line 132
    new-instance v3, Ldev/flexy/controlcenter/Glass$Look;

    invoke-direct {v3}, Ldev/flexy/controlcenter/Glass$Look;-><init>()V

    .line 133
    sget-object v6, Ldev/flexy/controlcenter/GlassLook;->POOL:[Ldev/flexy/controlcenter/Glass$Look;

    sget v7, Ldev/flexy/controlcenter/GlassLook;->next:I

    aput-object v3, v6, v7

    .line 135
    :cond_60
    sget v6, Ldev/flexy/controlcenter/GlassLook;->next:I

    add-int/2addr v6, v4

    sget-object v4, Ldev/flexy/controlcenter/GlassLook;->POOL:[Ldev/flexy/controlcenter/Glass$Look;

    array-length v4, v4

    rem-int/2addr v6, v4

    sput v6, Ldev/flexy/controlcenter/GlassLook;->next:I

    .line 136
    invoke-virtual {v3, p0}, Ldev/flexy/controlcenter/Glass$Look;->set(Ldev/flexy/controlcenter/Glass$Look;)Ldev/flexy/controlcenter/Glass$Look;

    .line 137
    const/high16 v4, 0x3f800000    # 1.0f

    if-eqz v2, :cond_cb

    .line 138
    cmpg-float v2, v0, v5

    const v6, 0x3f59999a    # 0.85f

    if-gez v2, :cond_a0

    .line 140
    sub-float v0, v5, v0

    div-float/2addr v0, v5

    .line 141
    iget v2, p0, Ldev/flexy/controlcenter/Glass$Look;->surface:I

    const v5, 0x3f19999a    # 0.6f

    mul-float/2addr v5, v0

    add-float/2addr v5, v4

    invoke-static {v2, v5}, Ldev/flexy/controlcenter/GlassLook;->thin(IF)I

    move-result v2

    mul-float/2addr v0, v6

    const v6, -0xb7b7b6

    invoke-static {v2, v6, v0}, Ldev/flexy/controlcenter/GlassLook;->over(IIF)I

    move-result v2

    iput v2, v3, Ldev/flexy/controlcenter/Glass$Look;->surface:I

    .line 142
    iget v2, p0, Ldev/flexy/controlcenter/Glass$Look;->veil:I

    if-eqz v2, :cond_9f

    .line 143
    iget v2, p0, Ldev/flexy/controlcenter/Glass$Look;->veil:I

    invoke-static {v2, v5}, Ldev/flexy/controlcenter/GlassLook;->thin(IF)I

    move-result v2

    invoke-static {v2, v6, v0}, Ldev/flexy/controlcenter/GlassLook;->over(IIF)I

    move-result v0

    iput v0, v3, Ldev/flexy/controlcenter/Glass$Look;->veil:I

    .line 145
    :cond_9f
    goto :goto_cb

    .line 147
    :cond_a0
    sub-float/2addr v0, v5

    div-float/2addr v0, v5

    .line 148
    mul-float/2addr v6, v0

    sub-float v2, v4, v6

    .line 149
    iget v6, p0, Ldev/flexy/controlcenter/Glass$Look;->surface:I

    invoke-static {v6, v2}, Ldev/flexy/controlcenter/GlassLook;->thin(IF)I

    move-result v6

    iput v6, v3, Ldev/flexy/controlcenter/Glass$Look;->surface:I

    .line 150
    iget v6, p0, Ldev/flexy/controlcenter/Glass$Look;->veil:I

    invoke-static {v6, v2}, Ldev/flexy/controlcenter/GlassLook;->thin(IF)I

    move-result v2

    iput v2, v3, Ldev/flexy/controlcenter/Glass$Look;->veil:I

    .line 151
    iget v2, p0, Ldev/flexy/controlcenter/Glass$Look;->gain:F

    iget v6, p0, Ldev/flexy/controlcenter/Glass$Look;->gain:F

    sub-float v6, v4, v6

    mul-float/2addr v6, v5

    mul-float/2addr v6, v0

    add-float/2addr v2, v6

    iput v2, v3, Ldev/flexy/controlcenter/Glass$Look;->gain:F

    .line 152
    iget v2, p0, Ldev/flexy/controlcenter/Glass$Look;->erase:F

    const v5, 0x3f333333    # 0.7f

    mul-float/2addr v0, v5

    sub-float v0, v4, v0

    mul-float/2addr v2, v0

    iput v2, v3, Ldev/flexy/controlcenter/Glass$Look;->erase:F

    .line 155
    :cond_cb
    :goto_cb
    if-eqz v1, :cond_ec

    .line 156
    iget v0, p0, Ldev/flexy/controlcenter/Glass$Look;->ringFade:F

    const v1, 0x3ecccccd    # 0.4f

    mul-float/2addr v0, v1

    iput v0, v3, Ldev/flexy/controlcenter/Glass$Look;->ringFade:F

    .line 157
    iget v0, p0, Ldev/flexy/controlcenter/Glass$Look;->ringWidth:F

    const v1, 0x3f666666    # 0.9f

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, v3, Ldev/flexy/controlcenter/Glass$Look;->ringWidth:F

    .line 158
    iget p0, p0, Ldev/flexy/controlcenter/Glass$Look;->rimAlpha:F

    const v0, 0x3fa66666    # 1.3f

    mul-float/2addr p0, v0

    invoke-static {v4, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    iput p0, v3, Ldev/flexy/controlcenter/Glass$Look;->rimAlpha:F

    .line 160
    :cond_ec
    return-object v3
.end method

.method private static alpha(I)I
    .registers 1

    .line 84
    ushr-int/lit8 p0, p0, 0x18

    return p0
.end method

.method static blur(F)F
    .registers 2

    .line 80
    const/4 v0, 0x0

    cmpl-float v0, p0, v0

    if-lez v0, :cond_a

    invoke-static {}, Ldev/flexy/controlcenter/GlassLook;->blurScale()F

    move-result v0

    mul-float/2addr p0, v0

    :cond_a
    return p0
.end method

.method static blurScale()F
    .registers 3

    .line 75
    sget v0, Ldev/flexy/controlcenter/GlassLook;->clarity:F

    .line 76
    const/high16 v1, 0x3f000000    # 0.5f

    cmpg-float v2, v0, v1

    if-gtz v2, :cond_9

    goto :goto_10

    :cond_9
    const v2, 0x3f19999a    # 0.6f

    sub-float/2addr v0, v1

    mul-float/2addr v0, v2

    const/high16 v1, 0x3f800000    # 1.0f

    :goto_10
    add-float/2addr v0, v1

    return v0
.end method

.method private static varargs call(Ljava/lang/Object;Ljava/lang/String;I[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 284
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_a
    if-ge v2, v1, :cond_2b

    aget-object v3, v0, v2

    .line 285
    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_28

    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v4

    array-length v4, v4

    if-ne v4, p2, :cond_28

    .line 286
    const/4 p1, 0x1

    invoke-virtual {v3, p1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 287
    invoke-virtual {v3, p0, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 284
    :cond_28
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    .line 290
    :cond_2b
    new-instance p0, Ljava/lang/NoSuchMethodException;

    invoke-direct {p0, p1}, Ljava/lang/NoSuchMethodException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 294
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 295
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 296
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static notifyChange(Landroid/app/Activity;)V
    .registers 3

    .line 277
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "content://dev.flexy.controlcenter.settings"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V
    :try_end_e
    .catchall {:try_start_0 .. :try_end_e} :catchall_f

    .line 280
    goto :goto_15

    .line 278
    :catchall_f
    move-exception p0

    .line 279
    const-string v0, "glass notify"

    invoke-static {v0, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 281
    :goto_15
    return-void
.end method

.method private static over(IIF)I
    .registers 13

    .line 89
    invoke-static {p0}, Ldev/flexy/controlcenter/GlassLook;->alpha(I)I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x437f0000    # 255.0f

    div-float/2addr v0, v1

    .line 90
    const/high16 v2, 0x3f800000    # 1.0f

    sub-float v3, v2, p2

    sub-float v4, v2, v0

    mul-float/2addr v3, v4

    sub-float/2addr v2, v3

    .line 91
    const/4 v3, 0x0

    cmpg-float v3, v2, v3

    if-gtz v3, :cond_16

    .line 92
    return p0

    .line 94
    :cond_16
    mul-float v3, v2, v1

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    shl-int/lit8 v3, v3, 0x18

    .line 95
    const/4 v5, 0x0

    move v6, v5

    :goto_20
    const/16 v7, 0x10

    if-gt v6, v7, :cond_47

    .line 96
    shr-int v7, p0, v6

    const/16 v8, 0xff

    and-int/2addr v7, v8

    int-to-float v7, v7

    div-float/2addr v7, v1

    .line 97
    shr-int v9, p1, v6

    and-int/2addr v9, v8

    int-to-float v9, v9

    div-float/2addr v9, v1

    .line 98
    mul-float/2addr v9, p2

    mul-float/2addr v9, v4

    mul-float/2addr v7, v0

    add-float/2addr v9, v7

    div-float/2addr v9, v2

    .line 99
    mul-float/2addr v9, v1

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-static {v8, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    invoke-static {v5, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    shl-int/2addr v7, v6

    or-int/2addr v3, v7

    .line 95
    add-int/lit8 v6, v6, 0x8

    goto :goto_20

    .line 101
    :cond_47
    return v3
.end method

.method static pack(Landroid/content/SharedPreferences;)I
    .registers 5

    .line 40
    const-string v0, "glass_clarity"

    const/16 v1, 0x32

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/16 v1, 0x64

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 41
    const-string v2, "glass_edge27"

    const/4 v3, 0x1

    invoke-interface {p0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    if-eqz p0, :cond_1e

    move p0, v3

    goto :goto_1f

    :cond_1e
    move p0, v1

    .line 42
    :goto_1f
    if-eqz p0, :cond_22

    const/4 v1, 0x4

    :cond_22
    add-int/2addr v0, v3

    shl-int/lit8 p0, v0, 0x8

    or-int/2addr p0, v1

    return p0
.end method

.method static packWith(Landroid/content/Context;I)I
    .registers 5

    .line 48
    :try_start_0
    const-string v0, "controlcenter"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 50
    if-eqz p1, :cond_b

    const/4 v0, 0x1

    goto :goto_c

    :cond_b
    move v0, v1

    :goto_c
    const-string v2, "legacy_motion"

    invoke-interface {p0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    if-eqz v2, :cond_15

    const/4 v1, 0x2

    :cond_15
    or-int/2addr v0, v1

    invoke-static {p0}, Ldev/flexy/controlcenter/GlassLook;->pack(Landroid/content/SharedPreferences;)I

    move-result p0
    :try_end_1a
    .catchall {:try_start_0 .. :try_end_1a} :catchall_1c

    or-int/2addr p0, v0

    return p0

    .line 51
    :catchall_1c
    move-exception p0

    .line 52
    return p1
.end method

.method static preview(I)I
    .registers 7

    .line 168
    :try_start_0
    sget-boolean v0, Ldev/flexy/controlcenter/GlassLook;->prefsRead:Z

    if-nez v0, :cond_3f

    .line 169
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/GlassLook;->prefsRead:Z

    .line 170
    const-string v0, "android.app.ActivityThread"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "currentApplication"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    .line 171
    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Application;

    .line 172
    if-eqz v0, :cond_3f

    .line 173
    const-string v1, "controlcenter"

    invoke-virtual {v0, v1, v2}, Landroid/app/Application;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 174
    const-string v1, "glass_clarity"

    const/16 v3, 0x32

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/16 v1, 0x64

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr v0, v1

    sput v0, Ldev/flexy/controlcenter/GlassLook;->clarity:F

    .line 177
    :cond_3f
    sget v0, Ldev/flexy/controlcenter/GlassLook;->clarity:F

    .line 178
    const/high16 v1, 0x3f000000    # 0.5f

    sub-float v2, v0, v1

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const v4, 0x3b83126f    # 0.004f

    cmpg-float v3, v3, v4

    if-gtz v3, :cond_51

    .line 179
    return p0

    .line 181
    :cond_51
    cmpg-float v3, v0, v1

    const v4, 0x3f59999a    # 0.85f

    const/high16 v5, 0x3f800000    # 1.0f

    if-gez v3, :cond_6f

    .line 182
    sub-float v0, v1, v0

    div-float/2addr v0, v1

    .line 183
    const v1, 0x3f19999a    # 0.6f

    mul-float/2addr v1, v0

    add-float/2addr v1, v5

    invoke-static {p0, v1}, Ldev/flexy/controlcenter/GlassLook;->thin(IF)I

    move-result v1

    const v2, -0xb7b7b6

    mul-float/2addr v0, v4

    invoke-static {v1, v2, v0}, Ldev/flexy/controlcenter/GlassLook;->over(IIF)I

    move-result p0

    return p0

    .line 185
    :cond_6f
    mul-float/2addr v2, v4

    div-float/2addr v2, v1

    sub-float/2addr v5, v2

    invoke-static {p0, v5}, Ldev/flexy/controlcenter/GlassLook;->thin(IF)I

    move-result p0
    :try_end_76
    .catchall {:try_start_0 .. :try_end_76} :catchall_77

    return p0

    .line 186
    :catchall_77
    move-exception v0

    .line 187
    return p0
.end method

.method private static text(I)Ljava/lang/String;
    .registers 2

    .line 266
    const/4 v0, 0x2

    if-gt p0, v0, :cond_c

    .line 267
    const-string p0, "\u0422\u043e\u043d\u0438\u0440\u043e\u0432\u0430\u043d\u043d\u043e\u0435"

    const-string v0, "Tinted"

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 269
    :cond_c
    const/16 v0, 0x62

    if-lt p0, v0, :cond_19

    .line 270
    const-string p0, "\u041f\u0440\u043e\u0437\u0440\u0430\u0447\u043d\u043e\u0435"

    const-string v0, "Clear"

    invoke-static {p0, v0}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 272
    :cond_19
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " %"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static thin(IF)I
    .registers 4

    .line 105
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 106
    return v0

    .line 108
    :cond_4
    invoke-static {p0}, Ldev/flexy/controlcenter/GlassLook;->alpha(I)I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, p1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result p1

    const/16 v1, 0xff

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 109
    shl-int/lit8 p1, p1, 0x18

    const v0, 0xffffff

    and-int/2addr p0, v0

    or-int/2addr p0, p1

    return p0
.end method

.method static unpack(I)I
    .registers 5

    .line 58
    and-int/lit8 v0, p0, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_8

    move v0, v2

    goto :goto_9

    :cond_8
    move v0, v1

    :goto_9
    sput-boolean v0, Ldev/flexy/controlcenter/Motion;->legacy:Z

    .line 59
    shr-int/lit8 v0, p0, 0x8

    and-int/lit16 v0, v0, 0xff

    .line 60
    if-nez v0, :cond_18

    .line 62
    const/high16 v0, 0x3f000000    # 0.5f

    sput v0, Ldev/flexy/controlcenter/GlassLook;->clarity:F

    .line 63
    sput-boolean v2, Ldev/flexy/controlcenter/GlassLook;->edge27:Z

    goto :goto_2c

    .line 65
    :cond_18
    const/16 v3, 0x64

    sub-int/2addr v0, v2

    invoke-static {v3, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v0, v0

    const/high16 v3, 0x42c80000    # 100.0f

    div-float/2addr v0, v3

    sput v0, Ldev/flexy/controlcenter/GlassLook;->clarity:F

    .line 66
    and-int/lit8 v0, p0, 0x4

    if-eqz v0, :cond_2a

    move v1, v2

    :cond_2a
    sput-boolean v1, Ldev/flexy/controlcenter/GlassLook;->edge27:Z

    .line 68
    :goto_2c
    and-int/2addr p0, v2

    return p0
.end method

.method static update(Landroid/content/Context;Landroid/content/ContentValues;)Z
    .registers 8

    .line 193
    const/4 v0, 0x0

    if-eqz p1, :cond_60

    const-string v1, "glass_clarity"

    invoke-virtual {p1, v1}, Landroid/content/ContentValues;->containsKey(Ljava/lang/String;)Z

    move-result v2

    const-string v3, "glass_edge27"

    if-nez v2, :cond_14

    invoke-virtual {p1, v3}, Landroid/content/ContentValues;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_14

    goto :goto_60

    .line 196
    :cond_14
    const-string v2, "controlcenter"

    invoke-virtual {p0, v2, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    .line 197
    invoke-virtual {p1, v1}, Landroid/content/ContentValues;->containsKey(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_39

    .line 198
    invoke-virtual {p1, v1}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/16 v5, 0x64

    invoke-static {v5, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-static {v0, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-interface {v2, v1, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 200
    :cond_39
    invoke-virtual {p1, v3}, Landroid/content/ContentValues;->containsKey(Ljava/lang/String;)Z

    move-result v1

    const/4 v4, 0x1

    if-eqz v1, :cond_4e

    .line 201
    invoke-virtual {p1, v3}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-eqz p1, :cond_4b

    move v0, v4

    :cond_4b
    invoke-interface {v2, v3, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 203
    :cond_4e
    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 204
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string p1, "content://dev.flexy.controlcenter.settings"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    .line 205
    return v4

    .line 194
    :cond_60
    :goto_60
    return v0
.end method
