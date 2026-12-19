.class public final Ldev/flexy/controlcenter/SettingsActivity;
.super Landroid/app/Activity;
.source "SettingsActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/flexy/controlcenter/SettingsActivity$Localized;,
        Ldev/flexy/controlcenter/SettingsActivity$App;
    }
.end annotation


# static fields
.field private static final LANG_ORDER:[I

.field private static final PAGE_ABOUT:Ljava/lang/String; = "about"

.field private static final PAGE_APPS:Ljava/lang/String; = "apps"

.field private static final PAGE_BACKDROP:Ljava/lang/String; = "backdrop"

.field private static final PAGE_FONT:Ljava/lang/String; = "font"

.field private static final PAGE_LANG:Ljava/lang/String; = "lang"

.field private static final PAGE_MAIN:Ljava/lang/String; = "main"

.field private static final PAGE_PICK:Ljava/lang/String; = "pick:"

.field private static final PICK_FONT:I = 0x1

.field private static final STATE_PAGES:Ljava/lang/String; = "pages"


# instance fields
.field private apps:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ldev/flexy/controlcenter/SettingsActivity$App;",
            ">;"
        }
    .end annotation
.end field

.field private appsLoading:Z

.field private final appsWaiting:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field private backdropValue:Landroid/widget/TextView;

.field private langValue:Landroid/widget/TextView;

.field private local:Ldev/flexy/controlcenter/SettingsActivity$Localized;

.field private final main:Landroid/os/Handler;

.field private nav:Ldev/flexy/controlcenter/NavHost;

.field private prefs:Landroid/content/SharedPreferences;

.field private preview:Ldev/flexy/controlcenter/CcPreview;

.field private final relocalize:Ljava/lang/Runnable;

.field private rows:Ldev/flexy/controlcenter/Rows;

.field private symbolsFound:Z

.field private symbolsStamp:J

.field private ui:Ldev/flexy/controlcenter/Ui;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 354
    const/4 v0, 0x7

    new-array v0, v0, [I

    fill-array-data v0, :array_a

    sput-object v0, Ldev/flexy/controlcenter/SettingsActivity;->LANG_ORDER:[I

    return-void

    nop

    :array_a
    .array-data 4
        0x0
        0x1
        0x2
        0x3
        0x4
        0x5
        0x6
    .end array-data
.end method

.method public constructor <init>()V
    .registers 3

    .prologue
    .line 74
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 95
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->main:Landroid/os/Handler;

    .line 96
    invoke-static {p0}, Ldev/flexy/controlcenter/SettingsActivity$$Lambda$1;->lambdaFactory$(Ldev/flexy/controlcenter/SettingsActivity;)Ljava/lang/Runnable;

    move-result-object v0

    iput-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->relocalize:Ljava/lang/Runnable;

    .line 659
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->appsWaiting:Ljava/util/List;

    return-void
.end method

.method static synthetic access$000(Ldev/flexy/controlcenter/SettingsActivity;)Ldev/flexy/controlcenter/Ui;
    .registers 2

    .prologue
    .line 74
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->ui:Ldev/flexy/controlcenter/Ui;

    return-object v0
.end method

.method private backdropName()Ljava/lang/String;
    .registers 3

    .prologue
    .line 575
    invoke-direct {p0}, Ldev/flexy/controlcenter/SettingsActivity;->backdropPref()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_f

    .line 576
    const v0, 0x7f020027

    .line 575
    :goto_a
    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 576
    :cond_f
    const v0, 0x7f020026

    goto :goto_a
.end method

.method private backdropPref()I
    .registers 4

    .prologue
    const/4 v1, 0x0

    .line 570
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "backdrop"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 571
    const/4 v2, 0x1

    if-ne v0, v2, :cond_d

    :goto_c
    return v0

    :cond_d
    move v0, v1

    goto :goto_c
.end method

.method static synthetic access$9002(Ldev/flexy/controlcenter/SettingsActivity;Landroid/widget/LinearLayout;)Landroid/widget/EditText;
    .registers 3

    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/SettingsActivity;->searchField(Landroid/widget/LinearLayout;)Landroid/widget/EditText;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$9001(Ldev/flexy/controlcenter/SettingsActivity;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/SettingsActivity;->open(Ljava/lang/String;)V

    return-void
.end method

.method private build(Ldev/flexy/controlcenter/Page;)V
    .registers 5

    .prologue
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->rows:Ldev/flexy/controlcenter/Rows;

    invoke-static {p0, v0, p1}, Ldev/flexy/controlcenter/Haptics;->build(Ldev/flexy/controlcenter/SettingsActivity;Ldev/flexy/controlcenter/Rows;Ldev/flexy/controlcenter/Page;)Z

    move-result v0

    if-eqz v0, :haptics_not_page

    return-void

    :haptics_not_page
    .line 267
    iget-object v0, p1, Ldev/flexy/controlcenter/Page;->id:Ljava/lang/String;

    const-string v1, "pick:"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 268
    iget-object v0, p1, Ldev/flexy/controlcenter/Page;->content:Landroid/widget/LinearLayout;

    iget-object v1, p1, Ldev/flexy/controlcenter/Page;->id:Ljava/lang/String;

    const-string v2, "pick:"

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Ldev/flexy/controlcenter/SettingsActivity;->buildPicker(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 291
    :goto_1b
    return-void

    .line 271
    :cond_1c
    iget-object v1, p1, Ldev/flexy/controlcenter/Page;->id:Ljava/lang/String;

    const/4 v0, -0x1

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    sparse-switch v2, :sswitch_data_80

    :cond_26
    :goto_26
    packed-switch v0, :pswitch_data_96

    .line 288
    iget-object v0, p1, Ldev/flexy/controlcenter/Page;->content:Landroid/widget/LinearLayout;

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/SettingsActivity;->buildMain(Landroid/widget/LinearLayout;)V

    goto :goto_1b

    .line 271
    :sswitch_2f
    const-string v2, "font"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_26

    const/4 v0, 0x0

    goto :goto_26

    :sswitch_39
    const-string v2, "backdrop"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_26

    const/4 v0, 0x1

    goto :goto_26

    :sswitch_43
    const-string v2, "apps"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_26

    const/4 v0, 0x2

    goto :goto_26

    :sswitch_4d
    const-string v2, "about"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_26

    const/4 v0, 0x3

    goto :goto_26

    :sswitch_57
    const-string v2, "lang"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_26

    const/4 v0, 0x4

    goto :goto_26

    .line 273
    :pswitch_61
    iget-object v0, p1, Ldev/flexy/controlcenter/Page;->content:Landroid/widget/LinearLayout;

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/SettingsActivity;->buildFont(Landroid/widget/LinearLayout;)V

    goto :goto_1b

    .line 276
    :pswitch_67
    iget-object v0, p1, Ldev/flexy/controlcenter/Page;->content:Landroid/widget/LinearLayout;

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/SettingsActivity;->buildBackdrop(Landroid/widget/LinearLayout;)V

    goto :goto_1b

    .line 279
    :pswitch_6d
    iget-object v0, p1, Ldev/flexy/controlcenter/Page;->content:Landroid/widget/LinearLayout;

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/SettingsActivity;->buildApps(Landroid/widget/LinearLayout;)V

    goto :goto_1b

    .line 282
    :pswitch_73
    iget-object v0, p1, Ldev/flexy/controlcenter/Page;->content:Landroid/widget/LinearLayout;

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/SettingsActivity;->buildAbout(Landroid/widget/LinearLayout;)V

    goto :goto_1b

    .line 285
    :pswitch_79
    iget-object v0, p1, Ldev/flexy/controlcenter/Page;->content:Landroid/widget/LinearLayout;

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/SettingsActivity;->buildLanguage(Landroid/widget/LinearLayout;)V

    goto :goto_1b

    .line 271
    nop

    :sswitch_data_80
    .sparse-switch
        0x2dca72 -> :sswitch_43
        0x300c4f -> :sswitch_2f
        0x3291ee -> :sswitch_57
        0x585238d -> :sswitch_4d
        0x7e726856 -> :sswitch_39
    .end sparse-switch

    :pswitch_data_96
    .packed-switch 0x0
        :pswitch_61
        :pswitch_67
        :pswitch_6d
        :pswitch_73
        :pswitch_79
    .end packed-switch
.end method

.method private buildAbout(Landroid/widget/LinearLayout;)V
    .registers 10

    .prologue
    const/high16 v7, 0x42000000    # 32.0f

    const/4 v5, 0x0

    const/4 v4, 0x0

    .line 631
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->rows:Ldev/flexy/controlcenter/Rows;

    const v1, 0x7f02003f

    invoke-direct {p0, v1}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v5, v1}, Ldev/flexy/controlcenter/Rows;->section(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Ldev/flexy/controlcenter/Rows$Section;

    move-result-object v6

    .line 632
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->rows:Ldev/flexy/controlcenter/Rows;

    iget-object v1, v6, Ldev/flexy/controlcenter/Rows$Section;->card:Ldev/flexy/controlcenter/Rows$Card;

    const v2, 0x7f02003c

    invoke-direct {p0, v2}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0}, Ldev/flexy/controlcenter/SettingsActivity;->version()Ljava/lang/String;

    move-result-object v3

    invoke-virtual/range {v0 .. v5}, Ldev/flexy/controlcenter/Rows;->valueRow(Ldev/flexy/controlcenter/Rows$Card;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)Ldev/flexy/controlcenter/Rows$Row;

    .line 633
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->rows:Ldev/flexy/controlcenter/Rows;

    iget-object v1, v6, Ldev/flexy/controlcenter/Rows$Section;->card:Ldev/flexy/controlcenter/Rows$Card;

    const v2, 0x7f02003d

    invoke-direct {p0, v2}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object v2

    const v3, 0x7f02003e

    invoke-direct {p0, v3}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual/range {v0 .. v5}, Ldev/flexy/controlcenter/Rows;->valueRow(Ldev/flexy/controlcenter/Rows$Card;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)Ldev/flexy/controlcenter/Rows$Row;

    .line 635
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->rows:Ldev/flexy/controlcenter/Rows;

    const v1, 0x7f020040

    invoke-direct {p0, v1}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Ldev/flexy/controlcenter/Rows;->footer(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    .line 636
    iget-object v1, p0, Ldev/flexy/controlcenter/SettingsActivity;->ui:Ldev/flexy/controlcenter/Ui;

    invoke-virtual {v1, v7}, Ldev/flexy/controlcenter/Ui;->px(F)I

    move-result v1

    iget-object v2, p0, Ldev/flexy/controlcenter/SettingsActivity;->ui:Ldev/flexy/controlcenter/Ui;

    const/high16 v3, 0x41b00000    # 22.0f

    invoke-virtual {v2, v3}, Ldev/flexy/controlcenter/Ui;->px(F)I

    move-result v2

    iget-object v3, p0, Ldev/flexy/controlcenter/SettingsActivity;->ui:Ldev/flexy/controlcenter/Ui;

    invoke-virtual {v3, v7}, Ldev/flexy/controlcenter/Ui;->px(F)I

    move-result v3

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 637
    return-void
.end method

.method private buildApps(Landroid/widget/LinearLayout;)V
    .registers 16

    .prologue
    .line 731
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->rows:Ldev/flexy/controlcenter/Rows;

    const/4 v1, 0x0

    const v2, 0x7f02002b

    invoke-direct {p0, v2}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Ldev/flexy/controlcenter/Rows;->section(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Ldev/flexy/controlcenter/Rows$Section;

    move-result-object v8

    .line 732
    sget-object v9, Ldev/flexy/controlcenter/CtlApps;->KINDS:[Ljava/lang/String;

    array-length v10, v9

    const/4 v0, 0x0

    move v7, v0

    :goto_13
    if-ge v7, v10, :cond_df

    aget-object v11, v9, v7

    .line 733
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->prefs:Landroid/content/SharedPreferences;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "app."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 734
    invoke-static {p0, v11}, Ldev/flexy/controlcenter/SettingsActivity$$Lambda$15;->lambdaFactory$(Ldev/flexy/controlcenter/SettingsActivity;Ljava/lang/String;)Ljava/lang/Runnable;

    move-result-object v6

    .line 735
    if-eqz v3, :cond_3d

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_5b

    .line 736
    :cond_3d
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->rows:Ldev/flexy/controlcenter/Rows;

    iget-object v1, v8, Ldev/flexy/controlcenter/Rows$Section;->card:Ldev/flexy/controlcenter/Rows$Card;

    invoke-static {v11}, Ldev/flexy/controlcenter/SettingsActivity;->kindColor(Ljava/lang/String;)I

    move-result v2

    invoke-static {v11}, Ldev/flexy/controlcenter/SettingsActivity;->kindGlyph(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v11}, Ldev/flexy/controlcenter/SettingsActivity;->kindTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const v5, 0x7f020033

    .line 737
    invoke-direct {p0, v5}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object v5

    .line 736
    invoke-virtual/range {v0 .. v6}, Ldev/flexy/controlcenter/Rows;->navRow(Ldev/flexy/controlcenter/Rows$Card;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Ldev/flexy/controlcenter/Rows$Row;

    .line 732
    :goto_57
    add-int/lit8 v0, v7, 0x1

    move v7, v0

    goto :goto_13

    .line 740
    :cond_5b
    invoke-direct {p0, v3}, Ldev/flexy/controlcenter/SettingsActivity;->describe(Ljava/lang/String;)Ldev/flexy/controlcenter/SettingsActivity$App;

    move-result-object v0

    .line 742
    if-eqz v0, :cond_b7

    .line 743
    iget-object v1, p0, Ldev/flexy/controlcenter/SettingsActivity;->rows:Ldev/flexy/controlcenter/Rows;

    iget-object v2, v8, Ldev/flexy/controlcenter/Rows$Section;->card:Ldev/flexy/controlcenter/Rows$Card;

    invoke-direct {p0, v11}, Ldev/flexy/controlcenter/SettingsActivity;->kindTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, v0, Ldev/flexy/controlcenter/SettingsActivity$App;->label:Ljava/lang/String;

    const/4 v5, 0x1

    invoke-virtual/range {v1 .. v6}, Ldev/flexy/controlcenter/Rows;->valueRow(Ldev/flexy/controlcenter/Rows$Card;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)Ldev/flexy/controlcenter/Rows$Row;

    move-result-object v0

    .line 749
    :goto_70
    new-instance v1, Landroid/view/View;

    iget-object v2, p0, Ldev/flexy/controlcenter/SettingsActivity;->local:Ldev/flexy/controlcenter/SettingsActivity$Localized;

    invoke-direct {v1, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 750
    new-instance v2, Ldev/flexy/controlcenter/Rows$IconDrawable;

    iget-object v3, p0, Ldev/flexy/controlcenter/SettingsActivity;->ui:Ldev/flexy/controlcenter/Ui;

    invoke-static {v11}, Ldev/flexy/controlcenter/SettingsActivity;->kindColor(Ljava/lang/String;)I

    move-result v4

    invoke-static {v11}, Ldev/flexy/controlcenter/SettingsActivity;->kindGlyph(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v2, v3, v4, v5}, Ldev/flexy/controlcenter/Rows$IconDrawable;-><init>(Ldev/flexy/controlcenter/Ui;ILjava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 751
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v3, p0, Ldev/flexy/controlcenter/SettingsActivity;->ui:Ldev/flexy/controlcenter/Ui;

    const/high16 v4, 0x41f00000    # 30.0f

    invoke-virtual {v3, v4}, Ldev/flexy/controlcenter/Ui;->px(F)I

    move-result v3

    iget-object v4, p0, Ldev/flexy/controlcenter/SettingsActivity;->ui:Ldev/flexy/controlcenter/Ui;

    const/high16 v5, 0x41f00000    # 30.0f

    invoke-virtual {v4, v5}, Ldev/flexy/controlcenter/Ui;->px(F)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 752
    iget-object v3, p0, Ldev/flexy/controlcenter/SettingsActivity;->ui:Ldev/flexy/controlcenter/Ui;

    const/high16 v4, 0x41600000    # 14.0f

    invoke-virtual {v3, v4}, Ldev/flexy/controlcenter/Ui;->px(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 753
    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ldev/flexy/controlcenter/Rows$Row;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 754
    iget-object v1, p0, Ldev/flexy/controlcenter/SettingsActivity;->ui:Ldev/flexy/controlcenter/Ui;

    const/high16 v2, 0x42700000    # 60.0f

    invoke-virtual {v1, v2}, Ldev/flexy/controlcenter/Ui;->dp(F)F

    move-result v1

    iput v1, v0, Ldev/flexy/controlcenter/Rows$Row;->separatorInset:F

    goto :goto_57

    .line 745
    :cond_b7
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->rows:Ldev/flexy/controlcenter/Rows;

    iget-object v1, v8, Ldev/flexy/controlcenter/Rows$Section;->card:Ldev/flexy/controlcenter/Rows$Card;

    invoke-direct {p0, v11}, Ldev/flexy/controlcenter/SettingsActivity;->kindTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v4, p0, Ldev/flexy/controlcenter/SettingsActivity;->local:Ldev/flexy/controlcenter/SettingsActivity$Localized;

    const v5, 0x7f020037

    const/4 v12, 0x1

    new-array v12, v12, [Ljava/lang/Object;

    const/4 v13, 0x0

    .line 746
    invoke-static {v3}, Ldev/flexy/controlcenter/SettingsActivity;->pkgOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v12, v13

    .line 745
    invoke-virtual {v4, v5, v12}, Ldev/flexy/controlcenter/SettingsActivity$Localized;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const v4, 0x7f020036

    .line 747
    invoke-direct {p0, v4}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    .line 745
    invoke-virtual/range {v0 .. v6}, Ldev/flexy/controlcenter/Rows;->valueRow(Ldev/flexy/controlcenter/Rows$Card;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)Ldev/flexy/controlcenter/Rows$Row;

    move-result-object v0

    goto :goto_70

    .line 756
    :cond_df
    return-void
.end method

.method private buildBackdrop(Landroid/widget/LinearLayout;)V
    .registers 13

    .prologue
    const/4 v7, 0x0

    const/4 v6, 0x1

    const/4 v3, 0x0

    .line 585
    invoke-direct {p0}, Ldev/flexy/controlcenter/SettingsActivity;->backdropPref()I

    move-result v8

    .line 586
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->rows:Ldev/flexy/controlcenter/Rows;

    const v1, 0x7f020023

    invoke-direct {p0, v1}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object v1

    const v2, 0x7f020028

    .line 587
    invoke-direct {p0, v2}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object v2

    .line 586
    invoke-virtual {v0, p1, v1, v2}, Ldev/flexy/controlcenter/Rows;->section(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Ldev/flexy/controlcenter/Rows$Section;

    move-result-object v9

    .line 588
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->rows:Ldev/flexy/controlcenter/Rows;

    iget-object v1, v9, Ldev/flexy/controlcenter/Rows$Section;->card:Ldev/flexy/controlcenter/Rows$Card;

    const v2, 0x7f020024

    invoke-direct {p0, v2}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object v2

    if-nez v8, :cond_77

    move v4, v6

    :goto_29
    move-object v5, v3

    invoke-virtual/range {v0 .. v5}, Ldev/flexy/controlcenter/Rows;->checkRow(Ldev/flexy/controlcenter/Rows$Card;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)Ldev/flexy/controlcenter/Rows$Row;

    move-result-object v10

    .line 590
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->rows:Ldev/flexy/controlcenter/Rows;

    iget-object v1, v9, Ldev/flexy/controlcenter/Rows$Section;->card:Ldev/flexy/controlcenter/Rows$Card;

    const v2, 0x7f020025

    invoke-direct {p0, v2}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object v2

    if-ne v8, v6, :cond_79

    move v4, v6

    :goto_3c
    move-object v5, v3

    invoke-virtual/range {v0 .. v5}, Ldev/flexy/controlcenter/Rows;->checkRow(Ldev/flexy/controlcenter/Rows$Card;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)Ldev/flexy/controlcenter/Rows$Row;

    move-result-object v0

    .line 592
    iget-object v1, p0, Ldev/flexy/controlcenter/SettingsActivity;->rows:Ldev/flexy/controlcenter/Rows;

    invoke-static {p0, v10, v0}, Ldev/flexy/controlcenter/SettingsActivity$$Lambda$12;->lambdaFactory$(Ldev/flexy/controlcenter/SettingsActivity;Ldev/flexy/controlcenter/Rows$Row;Ldev/flexy/controlcenter/Rows$Row;)Ljava/lang/Runnable;

    move-result-object v2

    invoke-virtual {v1, v10, v2}, Ldev/flexy/controlcenter/Rows;->tappable(Ldev/flexy/controlcenter/Rows$Row;Ljava/lang/Runnable;)V

    .line 594
    iget-object v1, p0, Ldev/flexy/controlcenter/SettingsActivity;->rows:Ldev/flexy/controlcenter/Rows;

    invoke-static {p0, v10, v0}, Ldev/flexy/controlcenter/SettingsActivity$$Lambda$13;->lambdaFactory$(Ldev/flexy/controlcenter/SettingsActivity;Ldev/flexy/controlcenter/Rows$Row;Ldev/flexy/controlcenter/Rows$Row;)Ljava/lang/Runnable;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ldev/flexy/controlcenter/Rows;->tappable(Ldev/flexy/controlcenter/Rows$Row;Ljava/lang/Runnable;)V

    .line 597
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->rows:Ldev/flexy/controlcenter/Rows;

    invoke-virtual {v0, p1, v3, v3}, Ldev/flexy/controlcenter/Rows;->section(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Ldev/flexy/controlcenter/Rows$Section;

    move-result-object v1

    .line 598
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->rows:Ldev/flexy/controlcenter/Rows;

    iget-object v1, v1, Ldev/flexy/controlcenter/Rows$Section;->card:Ldev/flexy/controlcenter/Rows$Card;

    const v2, 0x7f020029

    invoke-direct {p0, v2}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object v2

    const v3, 0x7f02002a

    invoke-direct {p0, v3}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object v3

    .line 599
    invoke-direct {p0}, Ldev/flexy/controlcenter/SettingsActivity;->refractPref()Z

    move-result v4

    invoke-static {p0}, Ldev/flexy/controlcenter/SettingsActivity$$Lambda$14;->lambdaFactory$(Ldev/flexy/controlcenter/SettingsActivity;)Ldev/flexy/controlcenter/GlassToggle$Listener;

    move-result-object v5

    .line 598
    invoke-virtual/range {v0 .. v5}, Ldev/flexy/controlcenter/Rows;->toggleRow(Ldev/flexy/controlcenter/Rows$Card;Ljava/lang/String;Ljava/lang/String;ZLdev/flexy/controlcenter/GlassToggle$Listener;)Ldev/flexy/controlcenter/Rows$Row;

    .line 600
    # 2.94: Liquid Glass (iOS 27) section (GlassLook)
    invoke-static {p0, v1, p1}, Ldev/flexy/controlcenter/GlassLook;->addRows(Landroid/app/Activity;Ljava/lang/Object;Landroid/widget/LinearLayout;)V

    return-void

    :cond_77
    move v4, v7

    .line 588
    goto :goto_29

    :cond_79
    move v4, v7

    .line 590
    goto :goto_3c
.end method

.method private buildFont(Landroid/widget/LinearLayout;)V
    .registers 10

    .prologue
    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 432
    invoke-direct {p0}, Ldev/flexy/controlcenter/SettingsActivity;->fontName()Ljava/lang/String;

    move-result-object v6

    .line 433
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->rows:Ldev/flexy/controlcenter/Rows;

    const v1, 0x7f020015

    invoke-direct {p0, v1}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object v1

    const v2, 0x7f020014

    invoke-direct {p0, v2}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Ldev/flexy/controlcenter/Rows;->section(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Ldev/flexy/controlcenter/Rows$Section;

    move-result-object v7

    .line 434
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->rows:Ldev/flexy/controlcenter/Rows;

    iget-object v1, v7, Ldev/flexy/controlcenter/Rows$Section;->card:Ldev/flexy/controlcenter/Rows$Card;

    const v2, 0x7f020016

    invoke-direct {p0, v2}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object v2

    .line 435
    if-eqz v6, :cond_78

    move-object v3, v6

    .line 434
    :goto_28
    invoke-virtual/range {v0 .. v5}, Ldev/flexy/controlcenter/Rows;->valueRow(Ldev/flexy/controlcenter/Rows$Card;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)Ldev/flexy/controlcenter/Rows$Row;

    .line 436
    if-eqz v6, :cond_48

    .line 437
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->rows:Ldev/flexy/controlcenter/Rows;

    iget-object v1, v7, Ldev/flexy/controlcenter/Rows$Section;->card:Ldev/flexy/controlcenter/Rows$Card;

    const v2, 0x7f020018

    invoke-direct {p0, v2}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0}, Ldev/flexy/controlcenter/SettingsActivity;->hasSymbols()Z

    move-result v3

    if-eqz v3, :cond_80

    .line 438
    const v3, 0x7f020019

    invoke-direct {p0, v3}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object v3

    .line 437
    :goto_45
    invoke-virtual/range {v0 .. v5}, Ldev/flexy/controlcenter/Rows;->valueRow(Ldev/flexy/controlcenter/Rows$Card;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)Ldev/flexy/controlcenter/Rows$Row;

    .line 441
    :cond_48
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->rows:Ldev/flexy/controlcenter/Rows;

    invoke-virtual {v0, p1, v5, v5}, Ldev/flexy/controlcenter/Rows;->section(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Ldev/flexy/controlcenter/Rows$Section;

    move-result-object v1

    .line 442
    iget-object v2, p0, Ldev/flexy/controlcenter/SettingsActivity;->rows:Ldev/flexy/controlcenter/Rows;

    iget-object v3, v1, Ldev/flexy/controlcenter/Rows$Section;->card:Ldev/flexy/controlcenter/Rows$Card;

    if-eqz v6, :cond_88

    const v0, 0x7f02001c

    :goto_57
    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0}, Ldev/flexy/controlcenter/SettingsActivity$$Lambda$10;->lambdaFactory$(Ldev/flexy/controlcenter/SettingsActivity;)Ljava/lang/Runnable;

    move-result-object v5

    invoke-virtual {v2, v3, v0, v4, v5}, Ldev/flexy/controlcenter/Rows;->actionRow(Ldev/flexy/controlcenter/Rows$Card;Ljava/lang/String;ZLjava/lang/Runnable;)Ldev/flexy/controlcenter/Rows$Row;

    .line 444
    if-eqz v6, :cond_77

    .line 445
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->rows:Ldev/flexy/controlcenter/Rows;

    iget-object v1, v1, Ldev/flexy/controlcenter/Rows$Section;->card:Ldev/flexy/controlcenter/Rows$Card;

    const v2, 0x7f02001d

    invoke-direct {p0, v2}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    invoke-static {p0}, Ldev/flexy/controlcenter/SettingsActivity$$Lambda$11;->lambdaFactory$(Ldev/flexy/controlcenter/SettingsActivity;)Ljava/lang/Runnable;

    move-result-object v4

    invoke-virtual {v0, v1, v2, v3, v4}, Ldev/flexy/controlcenter/Rows;->actionRow(Ldev/flexy/controlcenter/Rows$Card;Ljava/lang/String;ZLjava/lang/Runnable;)Ldev/flexy/controlcenter/Rows$Row;

    .line 447
    :cond_77
    return-void

    .line 435
    :cond_78
    const v3, 0x7f020017

    invoke-direct {p0, v3}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object v3

    goto :goto_28

    .line 438
    :cond_80
    const v3, 0x7f02001a

    invoke-direct {p0, v3}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object v3

    goto :goto_45

    .line 443
    :cond_88
    const v0, 0x7f02001b

    goto :goto_57
.end method

.method private buildLanguage(Landroid/widget/LinearLayout;)V
    .registers 14

    .prologue
    const/4 v7, 0x0

    const/4 v3, 0x0

    .line 382
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->rows:Ldev/flexy/controlcenter/Rows;

    const v1, 0x7f02000c

    invoke-direct {p0, v1}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v3, v1}, Ldev/flexy/controlcenter/Rows;->section(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Ldev/flexy/controlcenter/Rows$Section;

    move-result-object v8

    .line 383
    invoke-direct {p0}, Ldev/flexy/controlcenter/SettingsActivity;->langPref()I

    move-result v9

    .line 384
    sget-object v0, Ldev/flexy/controlcenter/SettingsActivity;->LANG_ORDER:[I

    array-length v0, v0

    new-array v10, v0, [Ldev/flexy/controlcenter/Rows$Row;

    move v6, v7

    .line 385
    :goto_19
    sget-object v0, Ldev/flexy/controlcenter/SettingsActivity;->LANG_ORDER:[I

    array-length v0, v0

    if-ge v6, v0, :cond_45

    .line 386
    sget-object v0, Ldev/flexy/controlcenter/SettingsActivity;->LANG_ORDER:[I

    aget v11, v0, v6

    .line 387
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->rows:Ldev/flexy/controlcenter/Rows;

    iget-object v1, v8, Ldev/flexy/controlcenter/Rows$Section;->card:Ldev/flexy/controlcenter/Rows$Card;

    invoke-direct {p0, v11}, Ldev/flexy/controlcenter/SettingsActivity;->langName(I)Ljava/lang/String;

    move-result-object v2

    if-ne v11, v9, :cond_43

    const/4 v4, 0x1

    :goto_2d
    move-object v5, v3

    invoke-virtual/range {v0 .. v5}, Ldev/flexy/controlcenter/Rows;->checkRow(Ldev/flexy/controlcenter/Rows$Card;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)Ldev/flexy/controlcenter/Rows$Row;

    move-result-object v0

    aput-object v0, v10, v6

    .line 388
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->rows:Ldev/flexy/controlcenter/Rows;

    aget-object v1, v10, v6

    invoke-static {p0, v10, v11}, Ldev/flexy/controlcenter/SettingsActivity$$Lambda$9;->lambdaFactory$(Ldev/flexy/controlcenter/SettingsActivity;[Ldev/flexy/controlcenter/Rows$Row;I)Ljava/lang/Runnable;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ldev/flexy/controlcenter/Rows;->tappable(Ldev/flexy/controlcenter/Rows$Row;Ljava/lang/Runnable;)V

    .line 385
    add-int/lit8 v0, v6, 0x1

    move v6, v0

    goto :goto_19

    :cond_43
    move v4, v7

    .line 387
    goto :goto_2d

    .line 395
    :cond_45
    return-void
.end method

.method private buildMain(Landroid/widget/LinearLayout;)V
    .registers 12

    .prologue
    const v9, -0xf57b01

    const/high16 v4, 0x41800000    # 16.0f

    const/4 v8, 0x0

    .line 323
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->preview:Ldev/flexy/controlcenter/CcPreview;

    if-eqz v0, :cond_f

    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->preview:Ldev/flexy/controlcenter/CcPreview;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/CcPreview;->release()V

    .line 324
    :cond_f
    new-instance v0, Ldev/flexy/controlcenter/CcPreview;

    iget-object v1, p0, Ldev/flexy/controlcenter/SettingsActivity;->ui:Ldev/flexy/controlcenter/Ui;

    const v2, 0x7f020005

    invoke-direct {p0, v2}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object v2

    const v3, 0x7f020006

    .line 325
    invoke-direct {p0, v3}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v1, v2, v3}, Ldev/flexy/controlcenter/CcPreview;-><init>(Ldev/flexy/controlcenter/Ui;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->preview:Ldev/flexy/controlcenter/CcPreview;

    .line 326
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 328
    iget-object v1, p0, Ldev/flexy/controlcenter/SettingsActivity;->ui:Ldev/flexy/controlcenter/Ui;

    invoke-virtual {v1, v4}, Ldev/flexy/controlcenter/Ui;->px(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 329
    iget-object v1, p0, Ldev/flexy/controlcenter/SettingsActivity;->ui:Ldev/flexy/controlcenter/Ui;

    invoke-virtual {v1, v4}, Ldev/flexy/controlcenter/Ui;->px(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 330
    iget-object v1, p0, Ldev/flexy/controlcenter/SettingsActivity;->ui:Ldev/flexy/controlcenter/Ui;

    const/high16 v2, 0x41000000    # 8.0f

    invoke-virtual {v1, v2}, Ldev/flexy/controlcenter/Ui;->px(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 331
    iget-object v1, p0, Ldev/flexy/controlcenter/SettingsActivity;->preview:Ldev/flexy/controlcenter/CcPreview;

    invoke-virtual {p1, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 333
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->rows:Ldev/flexy/controlcenter/Rows;

    invoke-virtual {v0, p1, v8, v8}, Ldev/flexy/controlcenter/Rows;->section(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Ldev/flexy/controlcenter/Rows$Section;

    move-result-object v7

    .line 334
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->rows:Ldev/flexy/controlcenter/Rows;

    iget-object v1, v7, Ldev/flexy/controlcenter/Rows$Section;->card:Ldev/flexy/controlcenter/Rows$Card;

    const v2, -0xa1a31a

    const-string v3, "textsize"

    const v4, 0x7f020007

    invoke-direct {p0, v4}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0}, Ldev/flexy/controlcenter/SettingsActivity;->fontValue()Ljava/lang/String;

    move-result-object v5

    invoke-static {p0}, Ldev/flexy/controlcenter/SettingsActivity$$Lambda$3;->lambdaFactory$(Ldev/flexy/controlcenter/SettingsActivity;)Ljava/lang/Runnable;

    move-result-object v6

    invoke-virtual/range {v0 .. v6}, Ldev/flexy/controlcenter/Rows;->navRow(Ldev/flexy/controlcenter/Rows$Card;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Ldev/flexy/controlcenter/Rows$Row;

    .line 336
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->rows:Ldev/flexy/controlcenter/Rows;

    iget-object v1, v7, Ldev/flexy/controlcenter/Rows$Section;->card:Ldev/flexy/controlcenter/Rows$Card;

    const-string v3, "darkmode"

    const v2, 0x7f020008

    invoke-direct {p0, v2}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object v4

    .line 337
    invoke-direct {p0}, Ldev/flexy/controlcenter/SettingsActivity;->backdropName()Ljava/lang/String;

    move-result-object v5

    invoke-static {p0}, Ldev/flexy/controlcenter/SettingsActivity$$Lambda$4;->lambdaFactory$(Ldev/flexy/controlcenter/SettingsActivity;)Ljava/lang/Runnable;

    move-result-object v6

    move v2, v9

    .line 336
    invoke-virtual/range {v0 .. v6}, Ldev/flexy/controlcenter/Rows;->navRow(Ldev/flexy/controlcenter/Rows$Card;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Ldev/flexy/controlcenter/Rows$Row;

    move-result-object v0

    iget-object v0, v0, Ldev/flexy/controlcenter/Rows$Row;->value:Landroid/widget/TextView;

    iput-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->backdropValue:Landroid/widget/TextView;

    .line 338
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->rows:Ldev/flexy/controlcenter/Rows;

    iget-object v1, v7, Ldev/flexy/controlcenter/Rows$Section;->card:Ldev/flexy/controlcenter/Rows$Card;

    const/16 v2, -0x60f6

    const-string v3, "grid"

    const v4, 0x7f020009

    invoke-direct {p0, v4}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {p0}, Ldev/flexy/controlcenter/SettingsActivity$$Lambda$5;->lambdaFactory$(Ldev/flexy/controlcenter/SettingsActivity;)Ljava/lang/Runnable;

    move-result-object v6

    move-object v5, v8

    invoke-virtual/range {v0 .. v6}, Ldev/flexy/controlcenter/Rows;->navRow(Ldev/flexy/controlcenter/Rows$Card;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Ldev/flexy/controlcenter/Rows$Row;

    .line 341
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->rows:Ldev/flexy/controlcenter/Rows;

    const v1, 0x7f020020

    invoke-direct {p0, v1}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object v1

    const v2, 0x7f020022

    invoke-direct {p0, v2}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Ldev/flexy/controlcenter/Rows;->section(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Ldev/flexy/controlcenter/Rows$Section;

    move-result-object v1

    .line 342
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->rows:Ldev/flexy/controlcenter/Rows;

    iget-object v1, v1, Ldev/flexy/controlcenter/Rows$Section;->card:Ldev/flexy/controlcenter/Rows$Card;

    const v2, 0x7f020021

    invoke-direct {p0, v2}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0}, Ldev/flexy/controlcenter/SettingsActivity;->motionPref()Z

    move-result v4

    invoke-static {p0}, Ldev/flexy/controlcenter/SettingsActivity$$Lambda$6;->lambdaFactory$(Ldev/flexy/controlcenter/SettingsActivity;)Ldev/flexy/controlcenter/GlassToggle$Listener;

    move-result-object v5

    move-object v3, v8

    invoke-virtual/range {v0 .. v5}, Ldev/flexy/controlcenter/Rows;->toggleRow(Ldev/flexy/controlcenter/Rows$Card;Ljava/lang/String;Ljava/lang/String;ZLdev/flexy/controlcenter/GlassToggle$Listener;)Ldev/flexy/controlcenter/Rows$Row;

    # 2.97: "Старые анимации" switch under it (MotionToggle)
    invoke-static {p0, v1}, Ldev/flexy/controlcenter/MotionToggle;->add(Landroid/app/Activity;Ljava/lang/Object;)V

    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->rows:Ldev/flexy/controlcenter/Rows;

    invoke-static {p0, v0, p1}, Ldev/flexy/controlcenter/Haptics;->mainRow(Ldev/flexy/controlcenter/SettingsActivity;Ldev/flexy/controlcenter/Rows;Landroid/widget/LinearLayout;)V

    .line 344
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->rows:Ldev/flexy/controlcenter/Rows;

    invoke-virtual {v0, p1, v8, v8}, Ldev/flexy/controlcenter/Rows;->section(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Ldev/flexy/controlcenter/Rows$Section;

    move-result-object v1

    .line 345
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->rows:Ldev/flexy/controlcenter/Rows;

    iget-object v1, v1, Ldev/flexy/controlcenter/Rows$Section;->card:Ldev/flexy/controlcenter/Rows$Card;

    const-string v3, "translate"

    const v2, 0x7f02000b

    invoke-direct {p0, v2}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object v4

    .line 346
    invoke-direct {p0}, Ldev/flexy/controlcenter/SettingsActivity;->langPref()I

    move-result v2

    invoke-direct {p0, v2}, Ldev/flexy/controlcenter/SettingsActivity;->langName(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {p0}, Ldev/flexy/controlcenter/SettingsActivity$$Lambda$7;->lambdaFactory$(Ldev/flexy/controlcenter/SettingsActivity;)Ljava/lang/Runnable;

    move-result-object v6

    move v2, v9

    .line 345
    invoke-virtual/range {v0 .. v6}, Ldev/flexy/controlcenter/Rows;->navRow(Ldev/flexy/controlcenter/Rows$Card;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Ldev/flexy/controlcenter/Rows$Row;

    move-result-object v0

    iget-object v0, v0, Ldev/flexy/controlcenter/Rows$Row;->value:Landroid/widget/TextView;

    iput-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->langValue:Landroid/widget/TextView;

    # 3.69: Glass by Owegv activation row
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->rows:Ldev/flexy/controlcenter/Rows;

    invoke-static {p0, v0, p1}, Ldev/flexy/controlcenter/Owegv;->mainRow(Landroid/app/Activity;Ldev/flexy/controlcenter/Rows;Landroid/widget/LinearLayout;)V

    .line 348
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->rows:Ldev/flexy/controlcenter/Rows;

    invoke-virtual {v0, p1, v8, v8}, Ldev/flexy/controlcenter/Rows;->section(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Ldev/flexy/controlcenter/Rows$Section;

    move-result-object v1

    .line 349
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->rows:Ldev/flexy/controlcenter/Rows;

    iget-object v1, v1, Ldev/flexy/controlcenter/Rows$Section;->card:Ldev/flexy/controlcenter/Rows$Card;

    const v2, -0x71716d

    const-string v3, "info"

    const v4, 0x7f02000a

    invoke-direct {p0, v4}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0}, Ldev/flexy/controlcenter/SettingsActivity;->version()Ljava/lang/String;

    move-result-object v5

    invoke-static {p0}, Ldev/flexy/controlcenter/SettingsActivity$$Lambda$8;->lambdaFactory$(Ldev/flexy/controlcenter/SettingsActivity;)Ljava/lang/Runnable;

    move-result-object v6

    invoke-virtual/range {v0 .. v6}, Ldev/flexy/controlcenter/Rows;->navRow(Ldev/flexy/controlcenter/Rows$Card;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Ldev/flexy/controlcenter/Rows$Row;

    .line 351
    return-void
.end method

.method private buildPicker(Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .registers 16

    .prologue
    const/4 v3, 0x0

    .line 795
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "app."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 796
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, ""

    invoke-interface {v0, v9, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 797
    if-eqz v8, :cond_b2

    .line 799
    :goto_1e
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/SettingsActivity;->searchField(Landroid/widget/LinearLayout;)Landroid/widget/EditText;

    move-result-object v6

    .line 802
    iget-object v1, p0, Ldev/flexy/controlcenter/SettingsActivity;->rows:Ldev/flexy/controlcenter/Rows;

    const-string v0, "googlewallet"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b6

    .line 803
    const v0, 0x7f020035

    .line 802
    :goto_2f
    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, p1, v3, v0}, Ldev/flexy/controlcenter/Rows;->section(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Ldev/flexy/controlcenter/Rows$Section;

    move-result-object v11

    .line 804
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 805
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->rows:Ldev/flexy/controlcenter/Rows;

    iget-object v1, v11, Ldev/flexy/controlcenter/Rows$Section;->card:Ldev/flexy/controlcenter/Rows$Card;

    const v2, 0x7f020033

    invoke-direct {p0, v2}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object v2

    .line 806
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    move-object v5, v3

    .line 805
    invoke-virtual/range {v0 .. v5}, Ldev/flexy/controlcenter/Rows;->checkRow(Ldev/flexy/controlcenter/Rows$Card;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)Ldev/flexy/controlcenter/Rows$Row;

    move-result-object v0

    .line 807
    iget-object v1, p0, Ldev/flexy/controlcenter/SettingsActivity;->rows:Ldev/flexy/controlcenter/Rows;

    invoke-static {p0, v9, v0, v10}, Ldev/flexy/controlcenter/SettingsActivity$$Lambda$16;->lambdaFactory$(Ldev/flexy/controlcenter/SettingsActivity;Ljava/lang/String;Ldev/flexy/controlcenter/Rows$Row;Ljava/util/List;)Ljava/lang/Runnable;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ldev/flexy/controlcenter/Rows;->tappable(Ldev/flexy/controlcenter/Rows$Row;Ljava/lang/Runnable;)V

    .line 808
    invoke-interface {v10, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 810
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->rows:Ldev/flexy/controlcenter/Rows;

    const v1, 0x7f020038

    invoke-direct {p0, v1}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v1, v3}, Ldev/flexy/controlcenter/Rows;->section(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Ldev/flexy/controlcenter/Rows$Section;

    move-result-object v4

    .line 811
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->rows:Ldev/flexy/controlcenter/Rows;

    iget-object v1, v4, Ldev/flexy/controlcenter/Rows$Section;->card:Ldev/flexy/controlcenter/Rows$Card;

    const v2, 0x7f02003a

    invoke-direct {p0, v2}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2, v3}, Ldev/flexy/controlcenter/Rows;->row(Ldev/flexy/controlcenter/Rows$Card;Ljava/lang/String;Ljava/lang/String;)Ldev/flexy/controlcenter/Rows$Row;

    move-result-object v7

    .line 812
    iget-object v0, v7, Ldev/flexy/controlcenter/Rows$Row;->title:Landroid/widget/TextView;

    iget-object v1, p0, Ldev/flexy/controlcenter/SettingsActivity;->ui:Ldev/flexy/controlcenter/Ui;

    iget v1, v1, Ldev/flexy/controlcenter/Ui;->secondaryLabel:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 813
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->rows:Ldev/flexy/controlcenter/Rows;

    const v1, 0x7f02003b

    invoke-direct {p0, v1}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Ldev/flexy/controlcenter/Rows;->footer(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v5

    .line 814
    const/16 v0, 0x8

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 815
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    move-object v0, p0

    move-object v1, v6

    move-object v2, v11

    .line 817
    invoke-static/range {v0 .. v5}, Ldev/flexy/controlcenter/SettingsActivity$$Lambda$17;->lambdaFactory$(Ldev/flexy/controlcenter/SettingsActivity;Landroid/widget/EditText;Ldev/flexy/controlcenter/Rows$Section;Ljava/util/List;Ldev/flexy/controlcenter/Rows$Section;Landroid/widget/TextView;)Ljava/lang/Runnable;

    move-result-object v12

    .line 834
    new-instance v0, Ldev/flexy/controlcenter/SettingsActivity$1;

    invoke-direct {v0, p0, v12}, Ldev/flexy/controlcenter/SettingsActivity$1;-><init>(Ldev/flexy/controlcenter/SettingsActivity;Ljava/lang/Runnable;)V

    invoke-virtual {v6, v0}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    move-object v5, p0

    move-object v6, v4

    move-object v11, v3

    .line 849
    invoke-static/range {v5 .. v12}, Ldev/flexy/controlcenter/SettingsActivity$$Lambda$18;->lambdaFactory$(Ldev/flexy/controlcenter/SettingsActivity;Ldev/flexy/controlcenter/Rows$Section;Ldev/flexy/controlcenter/Rows$Row;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/lang/Runnable;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/SettingsActivity;->withApps(Ljava/lang/Runnable;)V

    .line 866
    return-void

    .line 797
    :cond_b2
    const-string v8, ""

    goto/16 :goto_1e

    .line 803
    :cond_b6
    const v0, 0x7f020034

    goto/16 :goto_2f
.end method

.method private changed()V
    .registers 4

    .prologue
    .line 237
    invoke-virtual {p0}, Ldev/flexy/controlcenter/SettingsActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Ldev/flexy/controlcenter/SettingsProvider;->URI:Landroid/net/Uri;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    .line 238
    return-void
.end method

.method private choose(Ljava/lang/String;Ljava/lang/String;Ldev/flexy/controlcenter/Rows$Row;Ljava/util/List;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ldev/flexy/controlcenter/Rows$Row;",
            "Ljava/util/List",
            "<",
            "Ldev/flexy/controlcenter/Rows$Row;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 918
    invoke-interface {p4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_19

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/Rows$Row;

    if-ne v0, p3, :cond_17

    const/4 v1, 0x1

    :goto_13
    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Rows;->setChecked(Ldev/flexy/controlcenter/Rows$Row;Z)V

    goto :goto_4

    :cond_17
    const/4 v1, 0x0

    goto :goto_13

    .line 919
    :cond_19
    invoke-direct {p0}, Ldev/flexy/controlcenter/SettingsActivity;->hideKeyboard()V

    .line 920
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, ""

    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 921
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6a

    .line 922
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 923
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_66

    invoke-interface {v0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 925
    :goto_39
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 926
    invoke-direct {p0}, Ldev/flexy/controlcenter/SettingsActivity;->changed()V

    .line 928
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->nav:Ldev/flexy/controlcenter/NavHost;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/NavHost;->top()Ldev/flexy/controlcenter/Page;

    move-result-object v1

    .line 929
    new-instance v0, Ljava/util/ArrayList;

    iget-object v2, p0, Ldev/flexy/controlcenter/SettingsActivity;->nav:Ldev/flexy/controlcenter/NavHost;

    invoke-virtual {v2}, Ldev/flexy/controlcenter/NavHost;->pages()Ljava/util/List;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_54
    :goto_54
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/Page;

    .line 930
    if-eq v0, v1, :cond_54

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/SettingsActivity;->rebuild(Ldev/flexy/controlcenter/Page;)V

    goto :goto_54

    .line 924
    :cond_66
    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_39

    .line 933
    :cond_6a
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->main:Landroid/os/Handler;

    invoke-static {p0}, Ldev/flexy/controlcenter/SettingsActivity$$Lambda$19;->lambdaFactory$(Ldev/flexy/controlcenter/SettingsActivity;)Ljava/lang/Runnable;

    move-result-object v1

    const-wide/16 v2, 0xb4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 939
    return-void
.end method

.method private describe(Ljava/lang/String;)Ldev/flexy/controlcenter/SettingsActivity$App;
    .registers 8

    .prologue
    .line 765
    invoke-virtual {p0}, Ldev/flexy/controlcenter/SettingsActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    .line 766
    invoke-static {p1}, Ldev/flexy/controlcenter/SettingsActivity;->pkgOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 767
    const/16 v0, 0x2f

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 768
    if-ltz v0, :cond_3b

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 770
    :goto_16
    :try_start_16
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z
    :try_end_19
    .catch Ljava/lang/Throwable; {:try_start_16 .. :try_end_19} :catch_59

    move-result v1

    if-nez v1, :cond_3f

    .line 772
    :try_start_1c
    new-instance v1, Landroid/content/ComponentName;

    invoke-direct {v1, v3, v0}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v4, 0x0

    invoke-virtual {v2, v1, v4}, Landroid/content/pm/PackageManager;->getActivityInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;

    move-result-object v4

    .line 773
    new-instance v1, Ldev/flexy/controlcenter/SettingsActivity$App;

    invoke-virtual {v4, v2}, Landroid/content/pm/ActivityInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v1, v3, v0, v5}, Ldev/flexy/controlcenter/SettingsActivity$App;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 774
    invoke-virtual {v4, v2}, Landroid/content/pm/ActivityInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    iput-object v4, v1, Ldev/flexy/controlcenter/SettingsActivity$App;->icon:Landroid/graphics/drawable/Drawable;
    :try_end_39
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1c .. :try_end_39} :catch_3e
    .catch Ljava/lang/Throwable; {:try_start_1c .. :try_end_39} :catch_59

    move-object v0, v1

    .line 785
    :goto_3a
    return-object v0

    .line 768
    :cond_3b
    const-string v0, ""

    goto :goto_16

    .line 776
    :catch_3e
    move-exception v1

    .line 780
    :cond_3f
    const/4 v1, 0x0

    :try_start_40
    invoke-virtual {v2, v3, v1}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v4

    .line 781
    new-instance v1, Ldev/flexy/controlcenter/SettingsActivity$App;

    invoke-virtual {v4, v2}, Landroid/content/pm/ApplicationInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v1, v3, v0, v5}, Ldev/flexy/controlcenter/SettingsActivity$App;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 782
    invoke-virtual {v4, v2}, Landroid/content/pm/ApplicationInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, v1, Ldev/flexy/controlcenter/SettingsActivity$App;->icon:Landroid/graphics/drawable/Drawable;
    :try_end_57
    .catch Ljava/lang/Throwable; {:try_start_40 .. :try_end_57} :catch_59

    move-object v0, v1

    .line 783
    goto :goto_3a

    .line 784
    :catch_59
    move-exception v0

    .line 785
    const/4 v0, 0x0

    goto :goto_3a
.end method

.method private displayName(Landroid/net/Uri;)Ljava/lang/String;
    .registers 8

    .prologue
    .line 540
    :try_start_0
    invoke-virtual {p0}, Ldev/flexy/controlcenter/SettingsActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v3, "_display_name"

    aput-object v3, v2, v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_13} :catch_43

    move-result-object v1

    .line 542
    if-eqz v1, :cond_2e

    :try_start_16
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_2e

    const/4 v0, 0x0

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2e

    const/4 v0, 0x0

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    :try_end_27
    .catch Ljava/lang/Throwable; {:try_start_16 .. :try_end_27} :catch_3c
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_27} :catch_43

    move-result-object v0

    .line 543
    if-eqz v1, :cond_2d

    :try_start_2a
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 547
    :cond_2d
    :goto_2d
    return-object v0

    .line 543
    :cond_2e
    if-eqz v1, :cond_33

    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_33
    .catch Ljava/lang/Exception; {:try_start_2a .. :try_end_33} :catch_43

    .line 546
    :cond_33
    :goto_33
    invoke-virtual {p1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v0

    .line 547
    if-nez v0, :cond_2d

    const-string v0, "font"

    goto :goto_2d

    .line 540
    :catch_3c
    move-exception v0

    if-eqz v1, :cond_42

    :try_start_3f
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_42
    .catch Ljava/lang/Throwable; {:try_start_3f .. :try_end_42} :catch_45
    .catch Ljava/lang/Exception; {:try_start_3f .. :try_end_42} :catch_43

    :cond_42
    :goto_42
    :try_start_42
    throw v0

    .line 543
    :catch_43
    move-exception v0

    goto :goto_33

    .line 540
    :catch_45
    move-exception v1

    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V
    :try_end_49
    .catch Ljava/lang/Exception; {:try_start_42 .. :try_end_49} :catch_43

    goto :goto_42
.end method

.method private fontName()Ljava/lang/String;
    .registers 4

    .prologue
    const/4 v1, 0x0

    .line 422
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "font_name"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 423
    if-eqz v0, :cond_16

    invoke-static {p0}, Ldev/flexy/controlcenter/SettingsProvider;->fontFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_16

    :goto_15
    return-object v0

    :cond_16
    move-object v0, v1

    goto :goto_15
.end method

.method private fontValue()Ljava/lang/String;
    .registers 2

    .prologue
    .line 427
    invoke-direct {p0}, Ldev/flexy/controlcenter/SettingsActivity;->fontName()Ljava/lang/String;

    move-result-object v0

    .line 428
    if-eqz v0, :cond_7

    :goto_6
    return-object v0

    :cond_7
    const v0, 0x7f020017

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_6
.end method

.method private hasSymbols()Z
    .registers 8

    .prologue
    const/4 v6, 0x0

    .line 451
    invoke-static {p0}, Ldev/flexy/controlcenter/SettingsProvider;->fontFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    .line 452
    invoke-virtual {v0}, Ljava/io/File;->lastModified()J

    move-result-wide v2

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v4

    xor-long/2addr v2, v4

    .line 453
    iget-wide v4, p0, Ldev/flexy/controlcenter/SettingsActivity;->symbolsStamp:J

    cmp-long v1, v2, v4

    if-nez v1, :cond_1d

    const-wide/16 v4, 0x0

    cmp-long v1, v2, v4

    if-eqz v1, :cond_1d

    iget-boolean v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->symbolsFound:Z

    .line 467
    :goto_1c
    return v0

    .line 454
    :cond_1d
    iput-wide v2, p0, Ldev/flexy/controlcenter/SettingsActivity;->symbolsStamp:J

    .line 455
    iput-boolean v6, p0, Ldev/flexy/controlcenter/SettingsActivity;->symbolsFound:Z

    .line 457
    :try_start_21
    new-instance v1, Landroid/graphics/Typeface$Builder;

    invoke-direct {v1, v0}, Landroid/graphics/Typeface$Builder;-><init>(Ljava/io/File;)V

    invoke-virtual {v1}, Landroid/graphics/Typeface$Builder;->build()Landroid/graphics/Typeface;

    move-result-object v0

    .line 458
    if-eqz v0, :cond_49

    .line 459
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    .line 460
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 461
    new-instance v0, Ljava/lang/String;

    const-string v2, "airplane"

    .line 462
    invoke-static {v2}, Ldev/flexy/controlcenter/Symbols;->code(Ljava/lang/String;)I

    move-result v2

    .line 461
    invoke-static {v2}, Ljava/lang/Character;->toChars(I)[C

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/String;-><init>([C)V

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->hasGlyph(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->symbolsFound:Z
    :try_end_49
    .catch Ljava/lang/Throwable; {:try_start_21 .. :try_end_49} :catch_4c

    .line 467
    :cond_49
    :goto_49
    iget-boolean v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->symbolsFound:Z

    goto :goto_1c

    .line 464
    :catch_4c
    move-exception v0

    .line 465
    iput-boolean v6, p0, Ldev/flexy/controlcenter/SettingsActivity;->symbolsFound:Z

    goto :goto_49
.end method

.method private hideKeyboard()V
    .registers 4

    .prologue
    .line 943
    :try_start_0
    const-string v0, "input_method"

    invoke-virtual {p0, v0}, Ldev/flexy/controlcenter/SettingsActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 945
    if-eqz v0, :cond_14

    iget-object v1, p0, Ldev/flexy/controlcenter/SettingsActivity;->nav:Ldev/flexy/controlcenter/NavHost;

    invoke-virtual {v1}, Ldev/flexy/controlcenter/NavHost;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 946
    :cond_14
    invoke-virtual {p0}, Ldev/flexy/controlcenter/SettingsActivity;->getCurrentFocus()Landroid/view/View;

    move-result-object v0

    .line 947
    if-eqz v0, :cond_1d

    invoke-virtual {v0}, Landroid/view/View;->clearFocus()V
    :try_end_1d
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_1d} :catch_1e

    .line 951
    :cond_1d
    :goto_1d
    return-void

    .line 948
    :catch_1e
    move-exception v0

    goto :goto_1d
.end method

.method private static kindColor(Ljava/lang/String;)I
    .registers 4

    .prologue
    const v0, -0x71716d

    .line 706
    const/4 v1, -0x1

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v2

    sparse-switch v2, :sswitch_data_6c

    :cond_b
    :goto_b
    packed-switch v1, :pswitch_data_8a

    .line 722
    :goto_e
    :pswitch_e
    return v0

    .line 706
    :sswitch_f
    const-string v2, "translate"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b

    const/4 v1, 0x0

    goto :goto_b

    :sswitch_19
    const-string v2, "home"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b

    const/4 v1, 0x1

    goto :goto_b

    :sswitch_23
    const-string v2, "recognizemusic"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b

    const/4 v1, 0x2

    goto :goto_b

    :sswitch_2d
    const-string v2, "voicememo"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b

    const/4 v1, 0x3

    goto :goto_b

    :sswitch_37
    const-string v2, "magnifier"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b

    const/4 v1, 0x4

    goto :goto_b

    :sswitch_41
    const-string v2, "quicknote"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b

    const/4 v1, 0x5

    goto :goto_b

    :sswitch_4b
    const-string v2, "googlewallet"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b

    const/4 v1, 0x6

    goto :goto_b

    .line 708
    :pswitch_55
    const v0, -0xf57b01

    goto :goto_e

    .line 710
    :pswitch_59
    const/16 v0, -0x60f6

    goto :goto_e

    .line 712
    :pswitch_5c
    const v0, -0xa1a31a

    goto :goto_e

    .line 714
    :pswitch_60
    const v0, -0xc4d0

    goto :goto_e

    .line 718
    :pswitch_64
    const/16 v0, -0x4800

    goto :goto_e

    .line 720
    :pswitch_67
    const v0, -0xe58c18

    goto :goto_e

    .line 706
    nop

    :sswitch_data_6c
    .sparse-switch
        -0x783c3802 -> :sswitch_37
        -0x4615f1a9 -> :sswitch_23
        -0x428d9c8e -> :sswitch_4b
        -0x3cb1f294 -> :sswitch_2d
        0x30f4df -> :sswitch_19
        0x3ec0f14e -> :sswitch_f
        0x4d94175f -> :sswitch_41
    .end sparse-switch

    :pswitch_data_8a
    .packed-switch 0x0
        :pswitch_55
        :pswitch_59
        :pswitch_5c
        :pswitch_60
        :pswitch_e
        :pswitch_64
        :pswitch_67
    .end packed-switch
.end method

.method private static kindGlyph(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .prologue
    .line 685
    const/4 v0, -0x1

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_68

    :cond_8
    :goto_8
    packed-switch v0, :pswitch_data_86

    .line 701
    const/4 v0, 0x0

    :goto_c
    return-object v0

    .line 685
    :sswitch_d
    const-string v1, "translate"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    const/4 v0, 0x0

    goto :goto_8

    :sswitch_17
    const-string v1, "home"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    const/4 v0, 0x1

    goto :goto_8

    :sswitch_21
    const-string v1, "recognizemusic"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    const/4 v0, 0x2

    goto :goto_8

    :sswitch_2b
    const-string v1, "voicememo"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    const/4 v0, 0x3

    goto :goto_8

    :sswitch_35
    const-string v1, "magnifier"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    const/4 v0, 0x4

    goto :goto_8

    :sswitch_3f
    const-string v1, "quicknote"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    const/4 v0, 0x5

    goto :goto_8

    :sswitch_49
    const-string v1, "googlewallet"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    const/4 v0, 0x6

    goto :goto_8

    .line 687
    :pswitch_53
    const-string v0, "translate"

    goto :goto_c

    .line 689
    :pswitch_56
    const-string v0, "home"

    goto :goto_c

    .line 691
    :pswitch_59
    const-string v0, "music.note"

    goto :goto_c

    .line 693
    :pswitch_5c
    const-string v0, "waveform"

    goto :goto_c

    .line 695
    :pswitch_5f
    const-string v0, "magnifier"

    goto :goto_c

    .line 697
    :pswitch_62
    const-string v0, "quicknote"

    goto :goto_c

    .line 699
    :pswitch_65
    const-string v0, "wallet"

    goto :goto_c

    .line 685
    :sswitch_data_68
    .sparse-switch
        -0x783c3802 -> :sswitch_35
        -0x4615f1a9 -> :sswitch_21
        -0x428d9c8e -> :sswitch_49
        -0x3cb1f294 -> :sswitch_2b
        0x30f4df -> :sswitch_17
        0x3ec0f14e -> :sswitch_d
        0x4d94175f -> :sswitch_3f
    .end sparse-switch

    :pswitch_data_86
    .packed-switch 0x0
        :pswitch_53
        :pswitch_56
        :pswitch_59
        :pswitch_5c
        :pswitch_5f
        :pswitch_62
        :pswitch_65
    .end packed-switch
.end method

.method private kindTitle(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .prologue
    .line 663
    const/4 v0, -0x1

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_8a

    :cond_8
    :goto_8
    packed-switch v0, :pswitch_data_a8

    .line 679
    :goto_b
    return-object p1

    .line 663
    :sswitch_c
    const-string v1, "translate"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    const/4 v0, 0x0

    goto :goto_8

    :sswitch_16
    const-string v1, "home"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    const/4 v0, 0x1

    goto :goto_8

    :sswitch_20
    const-string v1, "recognizemusic"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    const/4 v0, 0x2

    goto :goto_8

    :sswitch_2a
    const-string v1, "voicememo"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    const/4 v0, 0x3

    goto :goto_8

    :sswitch_34
    const-string v1, "magnifier"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    const/4 v0, 0x4

    goto :goto_8

    :sswitch_3e
    const-string v1, "quicknote"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    const/4 v0, 0x5

    goto :goto_8

    :sswitch_48
    const-string v1, "googlewallet"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    const/4 v0, 0x6

    goto :goto_8

    .line 665
    :pswitch_52
    const v0, 0x7f02002c

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_b

    .line 667
    :pswitch_5a
    const v0, 0x7f02002d

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_b

    .line 669
    :pswitch_62
    const v0, 0x7f02002e

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_b

    .line 671
    :pswitch_6a
    const v0, 0x7f02002f

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_b

    .line 673
    :pswitch_72
    const v0, 0x7f020030

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_b

    .line 675
    :pswitch_7a
    const v0, 0x7f020031

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_b

    .line 677
    :pswitch_82
    const v0, 0x7f020032

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_b

    .line 663
    :sswitch_data_8a
    .sparse-switch
        -0x783c3802 -> :sswitch_34
        -0x4615f1a9 -> :sswitch_20
        -0x428d9c8e -> :sswitch_48
        -0x3cb1f294 -> :sswitch_2a
        0x30f4df -> :sswitch_16
        0x3ec0f14e -> :sswitch_c
        0x4d94175f -> :sswitch_3e
    .end sparse-switch

    :pswitch_data_a8
    .packed-switch 0x0
        :pswitch_52
        :pswitch_5a
        :pswitch_62
        :pswitch_6a
        :pswitch_72
        :pswitch_7a
        :pswitch_82
    .end packed-switch
.end method

.method static synthetic lambda$buildApps$14(Ldev/flexy/controlcenter/SettingsActivity;Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 734
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "pick:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/SettingsActivity;->open(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$buildBackdrop$11(Ldev/flexy/controlcenter/SettingsActivity;Ldev/flexy/controlcenter/Rows$Row;Ldev/flexy/controlcenter/Rows$Row;)V
    .registers 4

    .prologue
    .line 592
    const/4 v0, 0x0

    invoke-direct {p0, v0, p1, p2}, Ldev/flexy/controlcenter/SettingsActivity;->setBackdrop(ILdev/flexy/controlcenter/Rows$Row;Ldev/flexy/controlcenter/Rows$Row;)V

    return-void
.end method

.method static synthetic lambda$buildBackdrop$12(Ldev/flexy/controlcenter/SettingsActivity;Ldev/flexy/controlcenter/Rows$Row;Ldev/flexy/controlcenter/Rows$Row;)V
    .registers 4

    .prologue
    .line 594
    const/4 v0, 0x1

    invoke-direct {p0, v0, p1, p2}, Ldev/flexy/controlcenter/SettingsActivity;->setBackdrop(ILdev/flexy/controlcenter/Rows$Row;Ldev/flexy/controlcenter/Rows$Row;)V

    return-void
.end method

.method static synthetic lambda$buildBackdrop$13(Ldev/flexy/controlcenter/SettingsActivity;Z)V
    .registers 2

    .prologue
    .line 599
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/SettingsActivity;->setRefract(Z)V

    return-void
.end method

.method static synthetic lambda$buildFont$10(Ldev/flexy/controlcenter/SettingsActivity;)V
    .registers 1

    .prologue
    .line 445
    invoke-direct {p0}, Ldev/flexy/controlcenter/SettingsActivity;->removeFont()V

    return-void
.end method

.method static synthetic lambda$buildFont$9(Ldev/flexy/controlcenter/SettingsActivity;)V
    .registers 1

    .prologue
    .line 443
    invoke-direct {p0}, Ldev/flexy/controlcenter/SettingsActivity;->pickFont()V

    return-void
.end method

.method static synthetic lambda$buildLanguage$8(Ldev/flexy/controlcenter/SettingsActivity;[Ldev/flexy/controlcenter/Rows$Row;I)V
    .registers 7

    .prologue
    const/4 v1, 0x0

    .line 389
    move v0, v1

    :goto_2
    array-length v2, p1

    if-ge v0, v2, :cond_16

    .line 390
    aget-object v3, p1, v0

    sget-object v2, Ldev/flexy/controlcenter/SettingsActivity;->LANG_ORDER:[I

    aget v2, v2, v0

    if-ne v2, p2, :cond_14

    const/4 v2, 0x1

    :goto_e
    invoke-static {v3, v2}, Ldev/flexy/controlcenter/Rows;->setChecked(Ldev/flexy/controlcenter/Rows$Row;Z)V

    .line 389
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_14
    move v2, v1

    .line 390
    goto :goto_e

    .line 392
    :cond_16
    invoke-direct {p0, p2}, Ldev/flexy/controlcenter/SettingsActivity;->setLanguage(I)V

    .line 393
    return-void
.end method

.method static synthetic lambda$buildMain$2(Ldev/flexy/controlcenter/SettingsActivity;)V
    .registers 2

    .prologue
    .line 335
    const-string v0, "font"

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/SettingsActivity;->open(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$buildMain$3(Ldev/flexy/controlcenter/SettingsActivity;)V
    .registers 2

    .prologue
    .line 337
    const-string v0, "backdrop"

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/SettingsActivity;->open(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$buildMain$4(Ldev/flexy/controlcenter/SettingsActivity;)V
    .registers 2

    .prologue
    .line 339
    const-string v0, "apps"

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/SettingsActivity;->open(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$buildMain$5(Ldev/flexy/controlcenter/SettingsActivity;Z)V
    .registers 2

    .prologue
    .line 342
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/SettingsActivity;->setMotion(Z)V

    return-void
.end method

.method static synthetic lambda$buildMain$6(Ldev/flexy/controlcenter/SettingsActivity;)V
    .registers 2

    .prologue
    .line 346
    const-string v0, "lang"

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/SettingsActivity;->open(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$buildMain$7(Ldev/flexy/controlcenter/SettingsActivity;)V
    .registers 2

    .prologue
    .line 350
    const-string v0, "about"

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/SettingsActivity;->open(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$buildPicker$15(Ldev/flexy/controlcenter/SettingsActivity;Ljava/lang/String;Ldev/flexy/controlcenter/Rows$Row;Ljava/util/List;)V
    .registers 5

    .prologue
    .line 807
    const-string v0, ""

    invoke-direct {p0, p1, v0, p2, p3}, Ldev/flexy/controlcenter/SettingsActivity;->choose(Ljava/lang/String;Ljava/lang/String;Ldev/flexy/controlcenter/Rows$Row;Ljava/util/List;)V

    return-void
.end method

.method static synthetic lambda$buildPicker$16(Ldev/flexy/controlcenter/SettingsActivity;Landroid/widget/EditText;Ldev/flexy/controlcenter/Rows$Section;Ljava/util/List;Ldev/flexy/controlcenter/Rows$Section;Landroid/widget/TextView;)V
    .registers 15

    .prologue
    const/4 v5, 0x1

    const/16 v3, 0x8

    const/4 v2, 0x0

    .line 818
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    .line 819
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_5d

    move v0, v2

    .line 820
    :goto_1d
    iget-object v1, p2, Ldev/flexy/controlcenter/Rows$Section;->card:Ldev/flexy/controlcenter/Rows$Card;

    invoke-virtual {v1, v0}, Ldev/flexy/controlcenter/Rows$Card;->setVisibility(I)V

    .line 821
    iget-object v1, p2, Ldev/flexy/controlcenter/Rows$Section;->footer:Landroid/widget/TextView;

    if-eqz v1, :cond_2b

    iget-object v1, p2, Ldev/flexy/controlcenter/Rows$Section;->footer:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 823
    :cond_2b
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    move v4, v2

    :goto_30
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_63

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/Rows$Row;

    .line 824
    invoke-virtual {v0}, Ldev/flexy/controlcenter/Rows$Row;->getTag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/flexy/controlcenter/SettingsActivity$App;

    .line 825
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_50

    iget-object v1, v1, Ldev/flexy/controlcenter/SettingsActivity$App;->search:Ljava/lang/String;

    invoke-virtual {v1, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_5f

    :cond_50
    move v6, v5

    .line 826
    :goto_51
    if-eqz v6, :cond_61

    move v1, v2

    :goto_54
    invoke-virtual {v0, v1}, Ldev/flexy/controlcenter/Rows$Row;->setVisibility(I)V

    .line 827
    if-eqz v6, :cond_83

    add-int/lit8 v0, v4, 0x1

    :goto_5b
    move v4, v0

    .line 828
    goto :goto_30

    :cond_5d
    move v0, v3

    .line 819
    goto :goto_1d

    :cond_5f
    move v6, v2

    .line 825
    goto :goto_51

    :cond_61
    move v1, v3

    .line 826
    goto :goto_54

    .line 829
    :cond_63
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->apps:Ljava/util/List;

    if-eqz v0, :cond_7d

    if-nez v4, :cond_7d

    move v0, v5

    .line 830
    :goto_6a
    iget-object v4, p4, Ldev/flexy/controlcenter/Rows$Section;->card:Ldev/flexy/controlcenter/Rows$Card;

    if-eqz v0, :cond_7f

    move v1, v3

    :goto_6f
    invoke-virtual {v4, v1}, Ldev/flexy/controlcenter/Rows$Card;->setVisibility(I)V

    .line 831
    if-eqz v0, :cond_81

    :goto_74
    invoke-virtual {p5, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 832
    iget-object v0, p4, Ldev/flexy/controlcenter/Rows$Section;->card:Ldev/flexy/controlcenter/Rows$Card;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/Rows$Card;->invalidate()V

    .line 833
    return-void

    :cond_7d
    move v0, v2

    .line 829
    goto :goto_6a

    :cond_7f
    move v1, v2

    .line 830
    goto :goto_6f

    :cond_81
    move v2, v3

    .line 831
    goto :goto_74

    :cond_83
    move v0, v4

    goto :goto_5b
.end method

.method static synthetic lambda$buildPicker$17(Ldev/flexy/controlcenter/SettingsActivity;Ljava/lang/String;Ljava/lang/String;[Ldev/flexy/controlcenter/Rows$Row;Ljava/util/List;)V
    .registers 6

    .prologue
    .line 857
    const/4 v0, 0x0

    aget-object v0, p3, v0

    invoke-direct {p0, p1, p2, v0, p4}, Ldev/flexy/controlcenter/SettingsActivity;->choose(Ljava/lang/String;Ljava/lang/String;Ldev/flexy/controlcenter/Rows$Row;Ljava/util/List;)V

    return-void
.end method

.method static synthetic lambda$buildPicker$18(Ldev/flexy/controlcenter/SettingsActivity;Ldev/flexy/controlcenter/Rows$Section;Ldev/flexy/controlcenter/Rows$Row;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/lang/Runnable;)V
    .registers 17

    .prologue
    .line 850
    iget-object v0, p1, Ldev/flexy/controlcenter/Rows$Section;->card:Ldev/flexy/controlcenter/Rows$Card;

    invoke-virtual {v0, p2}, Ldev/flexy/controlcenter/Rows$Card;->removeView(Landroid/view/View;)V

    .line 851
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->apps:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_b
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8d

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Ldev/flexy/controlcenter/SettingsActivity$App;

    .line 852
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, v6, Ldev/flexy/controlcenter/SettingsActivity$App;->pkg:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, v6, Ldev/flexy/controlcenter/SettingsActivity$App;->cls:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_49

    iget-object v0, v6, Ldev/flexy/controlcenter/SettingsActivity$App;->pkg:Ljava/lang/String;

    .line 853
    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8b

    iget-object v0, v6, Ldev/flexy/controlcenter/SettingsActivity$App;->pkg:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_8b

    :cond_49
    const/4 v4, 0x1

    .line 854
    :goto_4a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, v6, Ldev/flexy/controlcenter/SettingsActivity$App;->pkg:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, v6, Ldev/flexy/controlcenter/SettingsActivity$App;->cls:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 855
    const/4 v0, 0x1

    new-array v8, v0, [Ldev/flexy/controlcenter/Rows$Row;

    .line 856
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->rows:Ldev/flexy/controlcenter/Rows;

    iget-object v1, p1, Ldev/flexy/controlcenter/Rows$Section;->card:Ldev/flexy/controlcenter/Rows$Card;

    iget-object v2, v6, Ldev/flexy/controlcenter/SettingsActivity$App;->label:Ljava/lang/String;

    const/4 v3, 0x0

    invoke-static {p0, p4, v5, v8, p5}, Ldev/flexy/controlcenter/SettingsActivity$$Lambda$23;->lambdaFactory$(Ldev/flexy/controlcenter/SettingsActivity;Ljava/lang/String;Ljava/lang/String;[Ldev/flexy/controlcenter/Rows$Row;Ljava/util/List;)Ljava/lang/Runnable;

    move-result-object v5

    invoke-virtual/range {v0 .. v5}, Ldev/flexy/controlcenter/Rows;->checkRow(Ldev/flexy/controlcenter/Rows$Card;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)Ldev/flexy/controlcenter/Rows$Row;

    move-result-object v0

    .line 858
    const/4 v1, 0x0

    aput-object v0, v8, v1

    .line 859
    iget-object v1, p0, Ldev/flexy/controlcenter/SettingsActivity;->rows:Ldev/flexy/controlcenter/Rows;

    iget-object v2, v6, Ldev/flexy/controlcenter/SettingsActivity$App;->icon:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, v0, v2}, Ldev/flexy/controlcenter/Rows;->addIcon(Ldev/flexy/controlcenter/Rows$Row;Landroid/graphics/drawable/Drawable;)V

    .line 860
    invoke-virtual {v0, v6}, Ldev/flexy/controlcenter/Rows$Row;->setTag(Ljava/lang/Object;)V

    .line 861
    invoke-interface {p6, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 862
    invoke-interface {p5, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_b

    .line 853
    :cond_8b
    const/4 v4, 0x0

    goto :goto_4a

    .line 864
    :cond_8d
    invoke-interface/range {p7 .. p7}, Ljava/lang/Runnable;->run()V

    .line 865
    return-void
.end method

.method static synthetic lambda$choose$19(Ldev/flexy/controlcenter/SettingsActivity;)V
    .registers 3

    .prologue
    .line 934
    invoke-virtual {p0}, Ldev/flexy/controlcenter/SettingsActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_29

    invoke-virtual {p0}, Ldev/flexy/controlcenter/SettingsActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_29

    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->nav:Ldev/flexy/controlcenter/NavHost;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/NavHost;->top()Ldev/flexy/controlcenter/Page;

    move-result-object v0

    if-eqz v0, :cond_29

    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->nav:Ldev/flexy/controlcenter/NavHost;

    .line 935
    invoke-virtual {v0}, Ldev/flexy/controlcenter/NavHost;->top()Ldev/flexy/controlcenter/Page;

    move-result-object v0

    iget-object v0, v0, Ldev/flexy/controlcenter/Page;->id:Ljava/lang/String;

    const-string v1, "pick:"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_29

    .line 936
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->nav:Ldev/flexy/controlcenter/NavHost;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/NavHost;->pop()Z

    .line 938
    :cond_29
    return-void
.end method

.method static synthetic lambda$new$0(Ldev/flexy/controlcenter/SettingsActivity;)V
    .registers 1

    .prologue
    .line 96
    invoke-direct {p0}, Ldev/flexy/controlcenter/SettingsActivity;->relocalize()V

    return-void
.end method

.method static synthetic lambda$rebuild$1(Ldev/flexy/controlcenter/Page;I)V
    .registers 4

    .prologue
    .line 304
    iget-object v0, p0, Ldev/flexy/controlcenter/Page;->scroll:Landroid/widget/ScrollView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Landroid/widget/ScrollView;->scrollTo(II)V

    return-void
.end method

.method static synthetic lambda$withApps$20(Ljava/text/Collator;Ldev/flexy/controlcenter/SettingsActivity$App;Ldev/flexy/controlcenter/SettingsActivity$App;)I
    .registers 5

    .prologue
    .line 985
    iget-object v0, p1, Ldev/flexy/controlcenter/SettingsActivity$App;->label:Ljava/lang/String;

    iget-object v1, p2, Ldev/flexy/controlcenter/SettingsActivity$App;->label:Ljava/lang/String;

    invoke-virtual {p0, v0, v1}, Ljava/text/Collator;->compare(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 986
    if-eqz v0, :cond_b

    :goto_a
    return v0

    :cond_b
    iget-object v0, p1, Ldev/flexy/controlcenter/SettingsActivity$App;->pkg:Ljava/lang/String;

    iget-object v1, p2, Ldev/flexy/controlcenter/SettingsActivity$App;->pkg:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    goto :goto_a
.end method

.method static synthetic lambda$withApps$21(Ldev/flexy/controlcenter/SettingsActivity;Ljava/util/List;)V
    .registers 4

    .prologue
    .line 992
    iput-object p1, p0, Ldev/flexy/controlcenter/SettingsActivity;->apps:Ljava/util/List;

    .line 993
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->appsLoading:Z

    .line 994
    invoke-virtual {p0}, Ldev/flexy/controlcenter/SettingsActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 995
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->appsWaiting:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 1007
    :cond_10
    return-void

    .line 998
    :cond_11
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Ldev/flexy/controlcenter/SettingsActivity;->appsWaiting:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 999
    iget-object v1, p0, Ldev/flexy/controlcenter/SettingsActivity;->appsWaiting:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 1000
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_21
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_10

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Runnable;

    .line 1002
    :try_start_2d
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_30
    .catch Ljava/lang/Throwable; {:try_start_2d .. :try_end_30} :catch_31

    goto :goto_21

    .line 1003
    :catch_31
    move-exception v0

    goto :goto_21
.end method

.method static synthetic lambda$withApps$22(Ldev/flexy/controlcenter/SettingsActivity;Landroid/content/pm/PackageManager;Ljava/lang/String;)V
    .registers 11

    .prologue
    .line 965
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 967
    :try_start_5
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.MAIN"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "android.intent.category.LAUNCHER"

    .line 968
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 969
    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v0

    .line 970
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1b
    :goto_1b
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_63

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/ResolveInfo;

    .line 971
    iget-object v1, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    .line 972
    if-eqz v1, :cond_1b

    iget-object v4, v1, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-virtual {p2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1b

    .line 973
    invoke-virtual {v0, p1}, Landroid/content/pm/ResolveInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v4

    .line 974
    new-instance v5, Ldev/flexy/controlcenter/SettingsActivity$App;

    iget-object v6, v1, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    iget-object v7, v1, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    .line 975
    if-eqz v4, :cond_5b

    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_43
    invoke-direct {v5, v6, v7, v1}, Ldev/flexy/controlcenter/SettingsActivity$App;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_46
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_46} :catch_50

    .line 977
    :try_start_46
    invoke-virtual {v0, p1}, Landroid/content/pm/ResolveInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, v5, Ldev/flexy/controlcenter/SettingsActivity$App;->icon:Landroid/graphics/drawable/Drawable;
    :try_end_4c
    .catch Ljava/lang/Throwable; {:try_start_46 .. :try_end_4c} :catch_5e

    .line 981
    :goto_4c
    :try_start_4c
    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_4f
    .catch Ljava/lang/Throwable; {:try_start_4c .. :try_end_4f} :catch_50

    goto :goto_1b

    .line 988
    :catch_50
    move-exception v0

    .line 991
    :goto_51
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->main:Landroid/os/Handler;

    invoke-static {p0, v2}, Ldev/flexy/controlcenter/SettingsActivity$$Lambda$22;->lambdaFactory$(Ldev/flexy/controlcenter/SettingsActivity;Ljava/util/List;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1008
    return-void

    .line 975
    :cond_5b
    :try_start_5b
    iget-object v1, v1, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    goto :goto_43

    .line 978
    :catch_5e
    move-exception v0

    .line 979
    const/4 v0, 0x0

    iput-object v0, v5, Ldev/flexy/controlcenter/SettingsActivity$App;->icon:Landroid/graphics/drawable/Drawable;

    goto :goto_4c

    .line 983
    :cond_63
    invoke-static {}, Ljava/text/Collator;->getInstance()Ljava/text/Collator;

    move-result-object v0

    .line 984
    invoke-static {v0}, Ldev/flexy/controlcenter/SettingsActivity$$Lambda$21;->lambdaFactory$(Ljava/text/Collator;)Ljava/util/Comparator;

    move-result-object v0

    invoke-static {v2, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
    :try_end_6e
    .catch Ljava/lang/Throwable; {:try_start_5b .. :try_end_6e} :catch_50

    goto :goto_51
.end method

.method private langName(I)Ljava/lang/String;
    .registers 3

    .prologue
    .line 359
    packed-switch p1, :pswitch_data_3c

    .line 373
    const v0, 0x7f02000d

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object v0

    :goto_a
    return-object v0

    .line 361
    :pswitch_b
    const v0, 0x7f02000e

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_a

    .line 363
    :pswitch_13
    const v0, 0x7f02000f

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_a

    .line 365
    :pswitch_1b
    const v0, 0x7f020010

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_a

    .line 367
    :pswitch_23
    const v0, 0x7f020011

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_a

    .line 369
    :pswitch_2b
    const v0, 0x7f020012

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_a

    .line 371
    :pswitch_33
    const v0, 0x7f020013

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_a

    .line 359
    nop

    :pswitch_data_3c
    .packed-switch 0x1
        :pswitch_b
        :pswitch_13
        :pswitch_1b
        :pswitch_23
        :pswitch_2b
        :pswitch_33
    .end packed-switch
.end method

.method private langPref()I
    .registers 4

    .prologue
    const/4 v1, 0x0

    .line 226
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "lang"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 227
    if-ltz v0, :cond_e

    const/4 v2, 0x6

    if-le v0, v2, :cond_f

    :cond_e
    move v0, v1

    :cond_f
    return v0
.end method

.method private language()I
    .registers 2

    .prologue
    .line 232
    invoke-direct {p0}, Ldev/flexy/controlcenter/SettingsActivity;->langPref()I

    move-result v0

    invoke-static {v0}, Ldev/flexy/controlcenter/Lang;->langFor(I)I

    move-result v0

    return v0
.end method

.method private motionPref()Z
    .registers 4

    .prologue
    const/4 v0, 0x1

    .line 553
    iget-object v1, p0, Ldev/flexy/controlcenter/SettingsActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "ios_motion"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    if-eqz v1, :cond_c

    :goto_b
    return v0

    :cond_c
    const/4 v0, 0x0

    goto :goto_b
.end method

.method private open(Ljava/lang/String;)V
    .registers 5

    .prologue
    .line 294
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->nav:Ldev/flexy/controlcenter/NavHost;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/NavHost;->busy()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 296
    :goto_8
    return-void

    .line 295
    :cond_9
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->nav:Ldev/flexy/controlcenter/NavHost;

    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/SettingsActivity;->page(Ljava/lang/String;)Ldev/flexy/controlcenter/Page;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ldev/flexy/controlcenter/NavHost;->push(Ldev/flexy/controlcenter/Page;Z)V

    goto :goto_8
.end method

.method private page(Ljava/lang/String;)Ldev/flexy/controlcenter/Page;
    .registers 6

    .prologue
    .line 243
    new-instance v0, Ldev/flexy/controlcenter/Page;

    iget-object v1, p0, Ldev/flexy/controlcenter/SettingsActivity;->ui:Ldev/flexy/controlcenter/Ui;

    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/SettingsActivity;->titleOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "main"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    invoke-direct {v0, v1, p1, v2, v3}, Ldev/flexy/controlcenter/Page;-><init>(Ldev/flexy/controlcenter/Ui;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 244
    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/SettingsActivity;->build(Ldev/flexy/controlcenter/Page;)V

    .line 245
    return-object v0
.end method

.method private pickFont()V
    .registers 6

    .prologue
    .line 472
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "android.intent.category.OPENABLE"

    .line 473
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "*/*"

    .line 474
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "android.intent.extra.MIME_TYPES"

    const/4 v2, 0x5

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "font/*"

    aput-object v4, v2, v3

    const/4 v3, 0x1

    const-string v4, "application/x-font-ttf"

    aput-object v4, v2, v3

    const/4 v3, 0x2

    const-string v4, "application/x-font-otf"

    aput-object v4, v2, v3

    const/4 v3, 0x3

    const-string v4, "application/vnd.ms-opentype"

    aput-object v4, v2, v3

    const/4 v3, 0x4

    const-string v4, "application/octet-stream"

    aput-object v4, v2, v3

    .line 475
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const/4 v1, 0x1

    .line 472
    invoke-virtual {p0, v0, v1}, Ldev/flexy/controlcenter/SettingsActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_39
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_39} :catch_3a

    .line 482
    :goto_39
    return-void

    .line 479
    :catch_3a
    move-exception v0

    goto :goto_39
.end method

.method private static pkgOf(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .prologue
    .line 759
    const/16 v0, 0x2f

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 760
    if-ltz v0, :cond_d

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_d
    return-object p0
.end method

.method private rebuild(Ldev/flexy/controlcenter/Page;)V
    .registers 4

    .prologue
    .line 300
    invoke-virtual {p1}, Ldev/flexy/controlcenter/Page;->scrollY()I

    move-result v0

    .line 301
    iget-object v1, p1, Ldev/flexy/controlcenter/Page;->id:Ljava/lang/String;

    invoke-direct {p0, v1}, Ldev/flexy/controlcenter/SettingsActivity;->titleOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ldev/flexy/controlcenter/Page;->setTitle(Ljava/lang/String;)V

    .line 302
    invoke-virtual {p1}, Ldev/flexy/controlcenter/Page;->clearRows()V

    .line 303
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/SettingsActivity;->build(Ldev/flexy/controlcenter/Page;)V

    .line 304
    iget-object v1, p1, Ldev/flexy/controlcenter/Page;->scroll:Landroid/widget/ScrollView;

    invoke-static {p1, v0}, Ldev/flexy/controlcenter/SettingsActivity$$Lambda$2;->lambdaFactory$(Ldev/flexy/controlcenter/Page;I)Ljava/lang/Runnable;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 305
    return-void
.end method

.method private rebuildAll()V
    .registers 3

    .prologue
    .line 309
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Ldev/flexy/controlcenter/SettingsActivity;->nav:Ldev/flexy/controlcenter/NavHost;

    invoke-virtual {v1}, Ldev/flexy/controlcenter/NavHost;->pages()Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/Page;

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/SettingsActivity;->rebuild(Ldev/flexy/controlcenter/Page;)V

    goto :goto_f

    .line 310
    :cond_1f
    return-void
.end method

.method private refractPref()Z
    .registers 4

    .prologue
    const/4 v0, 0x0

    .line 603
    iget-object v1, p0, Ldev/flexy/controlcenter/SettingsActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "glass_refract"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    if-eqz v1, :cond_c

    const/4 v0, 0x1

    :cond_c
    return v0
.end method

.method private relocalize()V
    .registers 3

    .prologue
    .line 314
    invoke-direct {p0}, Ldev/flexy/controlcenter/SettingsActivity;->language()I

    move-result v0

    .line 315
    iget-object v1, p0, Ldev/flexy/controlcenter/SettingsActivity;->local:Ldev/flexy/controlcenter/SettingsActivity$Localized;

    iget v1, v1, Ldev/flexy/controlcenter/SettingsActivity$Localized;->lang:I

    if-ne v0, v1, :cond_b

    .line 318
    :goto_a
    return-void

    .line 316
    :cond_b
    iget-object v1, p0, Ldev/flexy/controlcenter/SettingsActivity;->local:Ldev/flexy/controlcenter/SettingsActivity$Localized;

    invoke-virtual {v1, v0}, Ldev/flexy/controlcenter/SettingsActivity$Localized;->setLang(I)V

    .line 317
    invoke-direct {p0}, Ldev/flexy/controlcenter/SettingsActivity;->rebuildAll()V

    goto :goto_a
.end method

.method private removeFont()V
    .registers 3

    .prologue
    .line 485
    invoke-static {p0}, Ldev/flexy/controlcenter/SettingsProvider;->fontFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 486
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "font_name"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 487
    invoke-direct {p0}, Ldev/flexy/controlcenter/SettingsActivity;->changed()V

    .line 488
    invoke-direct {p0}, Ldev/flexy/controlcenter/SettingsActivity;->rebuildAll()V

    .line 489
    return-void
.end method

.method private s(I)Ljava/lang/String;
    .registers 3

    .prologue
    .line 222
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->local:Ldev/flexy/controlcenter/SettingsActivity$Localized;

    invoke-virtual {v0, p1}, Ldev/flexy/controlcenter/SettingsActivity$Localized;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private searchField(Landroid/widget/LinearLayout;)Landroid/widget/EditText;
    .registers 11

    .prologue
    const/high16 v8, 0x41b00000    # 22.0f

    const/high16 v7, 0x41800000    # 16.0f

    const/high16 v3, 0x41200000    # 10.0f

    const/high16 v6, 0x41000000    # 8.0f

    const/4 v5, 0x0

    .line 870
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Ldev/flexy/controlcenter/SettingsActivity;->local:Ldev/flexy/controlcenter/SettingsActivity$Localized;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 871
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 872
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 873
    iget-object v1, p0, Ldev/flexy/controlcenter/SettingsActivity;->ui:Ldev/flexy/controlcenter/Ui;

    invoke-virtual {v1, v6}, Ldev/flexy/controlcenter/Ui;->px(F)I

    move-result v1

    iget-object v2, p0, Ldev/flexy/controlcenter/SettingsActivity;->ui:Ldev/flexy/controlcenter/Ui;

    invoke-virtual {v2, v3}, Ldev/flexy/controlcenter/Ui;->px(F)I

    move-result v2

    invoke-virtual {v0, v1, v5, v2, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 874
    iget-object v1, p0, Ldev/flexy/controlcenter/SettingsActivity;->ui:Ldev/flexy/controlcenter/Ui;

    const/high16 v2, 0x42180000    # 38.0f

    invoke-virtual {v1, v2}, Ldev/flexy/controlcenter/Ui;->px(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 875
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 876
    iget-object v2, p0, Ldev/flexy/controlcenter/SettingsActivity;->ui:Ldev/flexy/controlcenter/Ui;

    iget v2, v2, Ldev/flexy/controlcenter/Ui;->segmentTrack:I

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 877
    iget-object v2, p0, Ldev/flexy/controlcenter/SettingsActivity;->ui:Ldev/flexy/controlcenter/Ui;

    invoke-virtual {v2, v3}, Ldev/flexy/controlcenter/Ui;->dp(F)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 878
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 879
    new-instance v1, Ldev/flexy/controlcenter/SettingsActivity$2;

    iget-object v2, p0, Ldev/flexy/controlcenter/SettingsActivity;->local:Ldev/flexy/controlcenter/SettingsActivity$Localized;

    invoke-direct {v1, p0, v2}, Ldev/flexy/controlcenter/SettingsActivity$2;-><init>(Ldev/flexy/controlcenter/SettingsActivity;Landroid/content/Context;)V

    .line 890
    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroid/view/View;->setImportantForAccessibility(I)V

    .line 891
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v3, p0, Ldev/flexy/controlcenter/SettingsActivity;->ui:Ldev/flexy/controlcenter/Ui;

    invoke-virtual {v3, v8}, Ldev/flexy/controlcenter/Ui;->px(F)I

    move-result v3

    iget-object v4, p0, Ldev/flexy/controlcenter/SettingsActivity;->ui:Ldev/flexy/controlcenter/Ui;

    invoke-virtual {v4, v8}, Ldev/flexy/controlcenter/Ui;->px(F)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 892
    iget-object v3, p0, Ldev/flexy/controlcenter/SettingsActivity;->ui:Ldev/flexy/controlcenter/Ui;

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-virtual {v3, v4}, Ldev/flexy/controlcenter/Ui;->px(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 893
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 894
    new-instance v1, Landroid/widget/EditText;

    iget-object v2, p0, Ldev/flexy/controlcenter/SettingsActivity;->local:Ldev/flexy/controlcenter/SettingsActivity$Localized;

    invoke-direct {v1, v2}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 895
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 896
    iget-object v2, p0, Ldev/flexy/controlcenter/SettingsActivity;->ui:Ldev/flexy/controlcenter/Ui;

    invoke-virtual {v2, v6}, Ldev/flexy/controlcenter/Ui;->px(F)I

    move-result v2

    iget-object v3, p0, Ldev/flexy/controlcenter/SettingsActivity;->ui:Ldev/flexy/controlcenter/Ui;

    invoke-virtual {v3, v6}, Ldev/flexy/controlcenter/Ui;->px(F)I

    move-result v3

    invoke-virtual {v1, v5, v2, v5, v3}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 897
    const v2, 0x7f020039

    invoke-direct {p0, v2}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 898
    iget-object v2, p0, Ldev/flexy/controlcenter/SettingsActivity;->ui:Ldev/flexy/controlcenter/Ui;

    iget v2, v2, Ldev/flexy/controlcenter/Ui;->secondaryLabel:I

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 899
    iget-object v2, p0, Ldev/flexy/controlcenter/SettingsActivity;->ui:Ldev/flexy/controlcenter/Ui;

    iget v2, v2, Ldev/flexy/controlcenter/Ui;->label:I

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setTextColor(I)V

    .line 900
    const/4 v2, 0x2

    const/high16 v3, 0x41880000    # 17.0f

    invoke-virtual {v1, v2, v3}, Landroid/widget/EditText;->setTextSize(IF)V

    .line 901
    iget-object v2, p0, Ldev/flexy/controlcenter/SettingsActivity;->ui:Ldev/flexy/controlcenter/Ui;

    iget-object v2, v2, Ldev/flexy/controlcenter/Ui;->regular:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    .line 902
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 903
    const v2, 0x80001

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setInputType(I)V

    .line 904
    const v2, 0x10000003

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 905
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v2, v5, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 907
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 909
    iget-object v3, p0, Ldev/flexy/controlcenter/SettingsActivity;->ui:Ldev/flexy/controlcenter/Ui;

    invoke-virtual {v3, v7}, Ldev/flexy/controlcenter/Ui;->px(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 910
    iget-object v3, p0, Ldev/flexy/controlcenter/SettingsActivity;->ui:Ldev/flexy/controlcenter/Ui;

    invoke-virtual {v3, v7}, Ldev/flexy/controlcenter/Ui;->px(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 911
    iget-object v3, p0, Ldev/flexy/controlcenter/SettingsActivity;->ui:Ldev/flexy/controlcenter/Ui;

    const/high16 v4, 0x40800000    # 4.0f

    invoke-virtual {v3, v4}, Ldev/flexy/controlcenter/Ui;->px(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 912
    invoke-virtual {p1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 913
    return-object v1
.end method

.method private setBackdrop(ILdev/flexy/controlcenter/Rows$Row;Ldev/flexy/controlcenter/Rows$Row;)V
    .registers 7

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 618
    if-nez p1, :cond_18

    move v0, v1

    :goto_5
    invoke-static {p2, v0}, Ldev/flexy/controlcenter/Rows;->setChecked(Ldev/flexy/controlcenter/Rows$Row;Z)V

    .line 619
    if-ne p1, v1, :cond_1a

    :goto_a
    invoke-static {p3, v1}, Ldev/flexy/controlcenter/Rows;->setChecked(Ldev/flexy/controlcenter/Rows$Row;Z)V

    .line 620
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "backdrop"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-ne p1, v0, :cond_1c

    .line 626
    :cond_17
    :goto_17
    return-void

    :cond_18
    move v0, v2

    .line 618
    goto :goto_5

    :cond_1a
    move v1, v2

    .line 619
    goto :goto_a

    .line 623
    :cond_1c
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "backdrop"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 624
    invoke-direct {p0}, Ldev/flexy/controlcenter/SettingsActivity;->changed()V

    .line 625
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->backdropValue:Landroid/widget/TextView;

    if-eqz v0, :cond_17

    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->backdropValue:Landroid/widget/TextView;

    invoke-direct {p0}, Ldev/flexy/controlcenter/SettingsActivity;->backdropName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_17
.end method

.method private setLanguage(I)V
    .registers 6

    .prologue
    .line 402
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "lang"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-ne p1, v0, :cond_c

    .line 408
    :goto_b
    return-void

    .line 403
    :cond_c
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "lang"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 404
    invoke-direct {p0}, Ldev/flexy/controlcenter/SettingsActivity;->changed()V

    .line 405
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->langValue:Landroid/widget/TextView;

    if-eqz v0, :cond_2b

    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->langValue:Landroid/widget/TextView;

    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/SettingsActivity;->langName(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 406
    :cond_2b
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->main:Landroid/os/Handler;

    iget-object v1, p0, Ldev/flexy/controlcenter/SettingsActivity;->relocalize:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 407
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->main:Landroid/os/Handler;

    iget-object v1, p0, Ldev/flexy/controlcenter/SettingsActivity;->relocalize:Ljava/lang/Runnable;

    const-wide/16 v2, 0x140

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_b
.end method

.method private setMotion(Z)V
    .registers 5

    .prologue
    .line 562
    invoke-direct {p0}, Ldev/flexy/controlcenter/SettingsActivity;->motionPref()Z

    move-result v0

    if-ne p1, v0, :cond_7

    .line 565
    :goto_6
    return-void

    .line 563
    :cond_7
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "ios_motion"

    if-eqz p1, :cond_1d

    const/4 v0, 0x1

    :goto_12
    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 564
    invoke-direct {p0}, Ldev/flexy/controlcenter/SettingsActivity;->changed()V

    goto :goto_6

    .line 563
    :cond_1d
    const/4 v0, 0x0

    goto :goto_12
.end method

.method private setRefract(Z)V
    .registers 5

    .prologue
    .line 612
    invoke-direct {p0}, Ldev/flexy/controlcenter/SettingsActivity;->refractPref()Z

    move-result v0

    if-ne p1, v0, :cond_7

    .line 615
    :goto_6
    return-void

    .line 613
    :cond_7
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "glass_refract"

    if-eqz p1, :cond_1d

    const/4 v0, 0x1

    :goto_12
    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 614
    invoke-direct {p0}, Ldev/flexy/controlcenter/SettingsActivity;->changed()V

    goto :goto_6

    .line 613
    :cond_1d
    const/4 v0, 0x0

    goto :goto_12
.end method

.method private titleOf(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .prologue
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->rows:Ldev/flexy/controlcenter/Rows;

    invoke-static {v0, p1}, Ldev/flexy/controlcenter/Haptics;->title(Ldev/flexy/controlcenter/Rows;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :haptics_no_title

    return-object v0

    :haptics_no_title
    .line 249
    const-string v0, "pick:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_17

    const-string v0, "pick:"

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/SettingsActivity;->kindTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 262
    :goto_16
    return-object v0

    .line 250
    :cond_17
    const/4 v0, -0x1

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_84

    :cond_1f
    :goto_1f
    packed-switch v0, :pswitch_data_9a

    .line 262
    const v0, 0x7f020002

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_16

    .line 250
    :sswitch_2a
    const-string v1, "font"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1f

    const/4 v0, 0x0

    goto :goto_1f

    :sswitch_34
    const-string v1, "backdrop"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1f

    const/4 v0, 0x1

    goto :goto_1f

    :sswitch_3e
    const-string v1, "apps"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1f

    const/4 v0, 0x2

    goto :goto_1f

    :sswitch_48
    const-string v1, "about"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1f

    const/4 v0, 0x3

    goto :goto_1f

    :sswitch_52
    const-string v1, "lang"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1f

    const/4 v0, 0x4

    goto :goto_1f

    .line 252
    :pswitch_5c
    const v0, 0x7f020007

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_16

    .line 254
    :pswitch_64
    const v0, 0x7f020008

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_16

    .line 256
    :pswitch_6c
    const v0, 0x7f020009

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_16

    .line 258
    :pswitch_74
    const v0, 0x7f02000a

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_16

    .line 260
    :pswitch_7c
    const v0, 0x7f02000b

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_16

    .line 250
    :sswitch_data_84
    .sparse-switch
        0x2dca72 -> :sswitch_3e
        0x300c4f -> :sswitch_2a
        0x3291ee -> :sswitch_52
        0x585238d -> :sswitch_48
        0x7e726856 -> :sswitch_34
    .end sparse-switch

    :pswitch_data_9a
    .packed-switch 0x0
        :pswitch_5c
        :pswitch_64
        :pswitch_6c
        :pswitch_74
        :pswitch_7c
    .end packed-switch
.end method

.method private toast(I)V
    .registers 4

    .prologue
    .line 536
    invoke-direct {p0, p1}, Ldev/flexy/controlcenter/SettingsActivity;->s(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 537
    return-void
.end method

.method private version()Ljava/lang/String;
    .registers 4

    .prologue
    .line 412
    :try_start_0
    invoke-virtual {p0}, Ldev/flexy/controlcenter/SettingsActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Ldev/flexy/controlcenter/SettingsActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_f
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_f} :catch_10

    .line 414
    :goto_f
    return-object v0

    .line 413
    :catch_10
    move-exception v0

    .line 414
    const-string v0, ""

    goto :goto_f
.end method

.method private withApps(Ljava/lang/Runnable;)V
    .registers 5

    .prologue
    .line 955
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->apps:Ljava/util/List;

    if-eqz v0, :cond_8

    .line 956
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 1009
    :cond_7
    :goto_7
    return-void

    .line 959
    :cond_8
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->appsWaiting:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 960
    iget-boolean v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->appsLoading:Z

    if-nez v0, :cond_7

    .line 961
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->appsLoading:Z

    .line 962
    invoke-virtual {p0}, Ldev/flexy/controlcenter/SettingsActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 963
    invoke-virtual {p0}, Ldev/flexy/controlcenter/SettingsActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 964
    new-instance v2, Ljava/lang/Thread;

    invoke-static {p0, v0, v1}, Ldev/flexy/controlcenter/SettingsActivity$$Lambda$20;->lambdaFactory$(Ldev/flexy/controlcenter/SettingsActivity;Landroid/content/pm/PackageManager;Ljava/lang/String;)Ljava/lang/Runnable;

    move-result-object v0

    const-string v1, "control-center-apps"

    invoke-direct {v2, v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1008
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    goto :goto_7
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 13

    .prologue
    const v8, 0x7f02001e

    const/4 v0, 0x0

    .line 493
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    invoke-static {p0, p1, p2, p3}, Ldev/flexy/controlcenter/NcIcons;->onResult(Landroid/app/Activity;IILandroid/content/Intent;)Z

    move-result v1

    if-eqz v1, :nc_icons_not_ours

    return-void

    :nc_icons_not_ours

    # 3.70: Glass by Owegv licence picked in Files
    invoke-static {p0, p1, p2, p3}, Ldev/flexy/controlcenter/Owegv;->onResult(Landroid/app/Activity;IILandroid/content/Intent;)Z

    move-result v1

    if-eqz v1, :owegv_not_ours

    return-void

    :owegv_not_ours

    .line 494
    const/4 v1, 0x1

    if-ne p1, v1, :cond_15

    const/4 v1, -0x1

    if-ne p2, v1, :cond_15

    if-eqz p3, :cond_15

    .line 495
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v1

    if-nez v1, :cond_16

    .line 533
    :cond_15
    :goto_15
    return-void

    .line 498
    :cond_16
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v2

    .line 499
    new-instance v3, Ljava/io/File;

    invoke-virtual {p0}, Ldev/flexy/controlcenter/SettingsActivity;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v4, "symbols.tmp"

    invoke-direct {v3, v1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 500
    :try_start_25
    invoke-virtual {p0}, Ldev/flexy/controlcenter/SettingsActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;
    :try_end_2c
    .catch Ljava/lang/Exception; {:try_start_25 .. :try_end_2c} :catch_4d

    move-result-object v1

    .line 501
    :try_start_2d
    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_32
    .catch Ljava/lang/Throwable; {:try_start_2d .. :try_end_32} :catch_46
    .catch Ljava/lang/Exception; {:try_start_2d .. :try_end_32} :catch_4d

    .line 502
    const/high16 v5, 0x10000

    :try_start_34
    new-array v5, v5, [B

    .line 504
    :goto_36
    invoke-virtual {v1, v5}, Ljava/io/InputStream;->read([B)I

    move-result v6

    if-lez v6, :cond_55

    const/4 v7, 0x0

    invoke-virtual {v4, v5, v7, v6}, Ljava/io/OutputStream;->write([BII)V
    :try_end_40
    .catch Ljava/lang/Throwable; {:try_start_34 .. :try_end_40} :catch_41
    .catch Ljava/lang/Exception; {:try_start_34 .. :try_end_40} :catch_4d

    goto :goto_36

    .line 500
    :catch_41
    move-exception v0

    :try_start_42
    invoke-virtual {v4}, Ljava/io/OutputStream;->close()V
    :try_end_45
    .catch Ljava/lang/Throwable; {:try_start_42 .. :try_end_45} :catch_96
    .catch Ljava/lang/Exception; {:try_start_42 .. :try_end_45} :catch_4d

    :goto_45
    :try_start_45
    throw v0
    :try_end_46
    .catch Ljava/lang/Throwable; {:try_start_45 .. :try_end_46} :catch_46
    .catch Ljava/lang/Exception; {:try_start_45 .. :try_end_46} :catch_4d

    :catch_46
    move-exception v0

    if-eqz v1, :cond_4c

    :try_start_49
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_4c
    .catch Ljava/lang/Throwable; {:try_start_49 .. :try_end_4c} :catch_9b
    .catch Ljava/lang/Exception; {:try_start_49 .. :try_end_4c} :catch_4d

    :cond_4c
    :goto_4c
    :try_start_4c
    throw v0
    :try_end_4d
    .catch Ljava/lang/Exception; {:try_start_4c .. :try_end_4d} :catch_4d

    .line 505
    :catch_4d
    move-exception v0

    .line 506
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 507
    invoke-direct {p0, v8}, Ldev/flexy/controlcenter/SettingsActivity;->toast(I)V

    goto :goto_15

    .line 505
    :cond_55
    :try_start_55
    invoke-virtual {v4}, Ljava/io/OutputStream;->close()V
    :try_end_58
    .catch Ljava/lang/Throwable; {:try_start_55 .. :try_end_58} :catch_46
    .catch Ljava/lang/Exception; {:try_start_55 .. :try_end_58} :catch_4d

    if-eqz v1, :cond_5d

    :try_start_5a
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_5d
    .catch Ljava/lang/Exception; {:try_start_5a .. :try_end_5d} :catch_4d

    .line 513
    :cond_5d
    :try_start_5d
    new-instance v1, Landroid/graphics/Typeface$Builder;

    invoke-direct {v1, v3}, Landroid/graphics/Typeface$Builder;-><init>(Ljava/io/File;)V

    invoke-virtual {v1}, Landroid/graphics/Typeface$Builder;->build()Landroid/graphics/Typeface;
    :try_end_65
    .catch Ljava/lang/Throwable; {:try_start_5d .. :try_end_65} :catch_a0

    move-result-object v1

    .line 518
    :goto_66
    if-eqz v1, :cond_83

    .line 519
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    .line 520
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 521
    new-instance v4, Ljava/lang/String;

    const-string v5, "airplane"

    invoke-static {v5}, Ldev/flexy/controlcenter/Symbols;->code(Ljava/lang/String;)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Character;->toChars(I)[C

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/String;-><init>([C)V

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->hasGlyph(Ljava/lang/String;)Z

    move-result v0

    .line 523
    :cond_83
    if-eqz v1, :cond_8f

    invoke-static {p0}, Ldev/flexy/controlcenter/SettingsProvider;->fontFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v1

    if-nez v1, :cond_a3

    .line 524
    :cond_8f
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 525
    invoke-direct {p0, v8}, Ldev/flexy/controlcenter/SettingsActivity;->toast(I)V

    goto :goto_15

    .line 500
    :catch_96
    move-exception v2

    :try_start_97
    invoke-virtual {v0, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V
    :try_end_9a
    .catch Ljava/lang/Throwable; {:try_start_97 .. :try_end_9a} :catch_46
    .catch Ljava/lang/Exception; {:try_start_97 .. :try_end_9a} :catch_4d

    goto :goto_45

    :catch_9b
    move-exception v1

    :try_start_9c
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V
    :try_end_9f
    .catch Ljava/lang/Exception; {:try_start_9c .. :try_end_9f} :catch_4d

    goto :goto_4c

    .line 514
    :catch_a0
    move-exception v1

    .line 515
    const/4 v1, 0x0

    goto :goto_66

    .line 528
    :cond_a3
    if-nez v0, :cond_ab

    const v0, 0x7f02001f

    invoke-direct {p0, v0}, Ldev/flexy/controlcenter/SettingsActivity;->toast(I)V

    .line 529
    :cond_ab
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "font_name"

    invoke-direct {p0, v2}, Ldev/flexy/controlcenter/SettingsActivity;->displayName(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 530
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->symbolsStamp:J

    .line 531
    invoke-direct {p0}, Ldev/flexy/controlcenter/SettingsActivity;->changed()V

    .line 532
    invoke-direct {p0}, Ldev/flexy/controlcenter/SettingsActivity;->rebuildAll()V

    goto/16 :goto_15
.end method

.method public onBackPressed()V
    .registers 2

    .prologue
    .line 208
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->nav:Ldev/flexy/controlcenter/NavHost;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/NavHost;->busy()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 211
    :cond_8
    :goto_8
    return-void

    .line 209
    :cond_9
    invoke-direct {p0}, Ldev/flexy/controlcenter/SettingsActivity;->hideKeyboard()V

    .line 210
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->nav:Ldev/flexy/controlcenter/NavHost;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/NavHost;->pop()Z

    move-result v0

    if-nez v0, :cond_8

    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    goto :goto_8
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 7

    .prologue
    const/4 v3, 0x1

    const/4 v1, 0x0

    .line 157
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 158
    invoke-virtual {p0, v3}, Ldev/flexy/controlcenter/SettingsActivity;->requestWindowFeature(I)Z

    .line 159
    const-string v0, "controlcenter"

    invoke-virtual {p0, v0, v1}, Ldev/flexy/controlcenter/SettingsActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->prefs:Landroid/content/SharedPreferences;

    .line 160
    new-instance v0, Ldev/flexy/controlcenter/SettingsActivity$Localized;

    invoke-direct {v0, p0}, Ldev/flexy/controlcenter/SettingsActivity$Localized;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->local:Ldev/flexy/controlcenter/SettingsActivity$Localized;

    .line 161
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->local:Ldev/flexy/controlcenter/SettingsActivity$Localized;

    invoke-direct {p0}, Ldev/flexy/controlcenter/SettingsActivity;->language()I

    move-result v2

    invoke-virtual {v0, v2}, Ldev/flexy/controlcenter/SettingsActivity$Localized;->setLang(I)V

    .line 162
    new-instance v0, Ldev/flexy/controlcenter/Ui;

    iget-object v2, p0, Ldev/flexy/controlcenter/SettingsActivity;->local:Ldev/flexy/controlcenter/SettingsActivity$Localized;

    invoke-direct {v0, v2}, Ldev/flexy/controlcenter/Ui;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->ui:Ldev/flexy/controlcenter/Ui;

    .line 163
    new-instance v0, Ldev/flexy/controlcenter/Rows;

    iget-object v2, p0, Ldev/flexy/controlcenter/SettingsActivity;->ui:Ldev/flexy/controlcenter/Ui;

    invoke-direct {v0, v2}, Ldev/flexy/controlcenter/Rows;-><init>(Ldev/flexy/controlcenter/Ui;)V

    iput-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->rows:Ldev/flexy/controlcenter/Rows;

    .line 165
    invoke-virtual {p0}, Ldev/flexy/controlcenter/SettingsActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 166
    invoke-virtual {v0, v1}, Landroid/view/Window;->setDecorFitsSystemWindows(Z)V

    .line 167
    invoke-virtual {v0, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 168
    invoke-virtual {v0, v1}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 169
    invoke-virtual {v0, v1}, Landroid/view/Window;->setNavigationBarContrastEnforced(Z)V

    .line 170
    invoke-virtual {v0, v1}, Landroid/view/Window;->setStatusBarContrastEnforced(Z)V

    .line 171
    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    .line 172
    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    .line 174
    invoke-virtual {v0, v2}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 175
    const/16 v2, 0x12

    invoke-virtual {v0, v2}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 177
    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    iget-object v4, p0, Ldev/flexy/controlcenter/SettingsActivity;->ui:Ldev/flexy/controlcenter/Ui;

    iget v4, v4, Ldev/flexy/controlcenter/Ui;->background:I

    invoke-direct {v2, v4}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 179
    new-instance v2, Ldev/flexy/controlcenter/NavHost;

    iget-object v4, p0, Ldev/flexy/controlcenter/SettingsActivity;->ui:Ldev/flexy/controlcenter/Ui;

    invoke-direct {v2, v4}, Ldev/flexy/controlcenter/NavHost;-><init>(Ldev/flexy/controlcenter/Ui;)V

    iput-object v2, p0, Ldev/flexy/controlcenter/SettingsActivity;->nav:Ldev/flexy/controlcenter/NavHost;

    .line 180
    iget-object v2, p0, Ldev/flexy/controlcenter/SettingsActivity;->nav:Ldev/flexy/controlcenter/NavHost;

    invoke-virtual {p0, v2}, Ldev/flexy/controlcenter/SettingsActivity;->setContentView(Landroid/view/View;)V

    .line 181
    invoke-virtual {v0}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object v4

    .line 182
    if-eqz v4, :cond_7f

    .line 183
    const/16 v2, 0x18

    .line 185
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->ui:Ldev/flexy/controlcenter/Ui;

    iget-boolean v0, v0, Ldev/flexy/controlcenter/Ui;->night:Z

    if-eqz v0, :cond_b0

    move v0, v1

    :goto_7c
    invoke-interface {v4, v0, v2}, Landroid/view/WindowInsetsController;->setSystemBarsAppearance(II)V

    .line 188
    :cond_7f
    if-nez p1, :cond_84

    invoke-static {}, Ldev/flexy/controlcenter/CcPreview;->forgetBackdrop()V

    .line 189
    :cond_84
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->nav:Ldev/flexy/controlcenter/NavHost;

    const-string v2, "main"

    invoke-direct {p0, v2}, Ldev/flexy/controlcenter/SettingsActivity;->page(Ljava/lang/String;)Ldev/flexy/controlcenter/Page;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Ldev/flexy/controlcenter/NavHost;->push(Ldev/flexy/controlcenter/Page;Z)V

    .line 190
    if-eqz p1, :cond_b2

    const-string v0, "pages"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    move-object v2, v0

    .line 191
    :goto_98
    if-eqz v2, :cond_b5

    move v0, v3

    .line 192
    :goto_9b
    array-length v3, v2

    if-ge v0, v3, :cond_b5

    .line 193
    aget-object v3, v2, v0

    if-eqz v3, :cond_ad

    iget-object v3, p0, Ldev/flexy/controlcenter/SettingsActivity;->nav:Ldev/flexy/controlcenter/NavHost;

    aget-object v4, v2, v0

    invoke-direct {p0, v4}, Ldev/flexy/controlcenter/SettingsActivity;->page(Ljava/lang/String;)Ldev/flexy/controlcenter/Page;

    move-result-object v4

    invoke-virtual {v3, v4, v1}, Ldev/flexy/controlcenter/NavHost;->push(Ldev/flexy/controlcenter/Page;Z)V

    .line 192
    :cond_ad
    add-int/lit8 v0, v0, 0x1

    goto :goto_9b

    :cond_b0
    move v0, v2

    .line 185
    goto :goto_7c

    .line 190
    :cond_b2
    const/4 v0, 0x0

    move-object v2, v0

    goto :goto_98

    .line 196
    :cond_b5
    return-void
.end method

.method protected onDestroy()V
    .registers 3

    .prologue
    .line 215
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->main:Landroid/os/Handler;

    iget-object v1, p0, Ldev/flexy/controlcenter/SettingsActivity;->relocalize:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 216
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->preview:Ldev/flexy/controlcenter/CcPreview;

    if-eqz v0, :cond_10

    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->preview:Ldev/flexy/controlcenter/CcPreview;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/CcPreview;->release()V

    .line 217
    :cond_10
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 218
    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .registers 5

    .prologue
    .line 200
    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 201
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 202
    iget-object v0, p0, Ldev/flexy/controlcenter/SettingsActivity;->nav:Ldev/flexy/controlcenter/NavHost;

    invoke-virtual {v0}, Ldev/flexy/controlcenter/NavHost;->pages()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_12
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_24

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/Page;

    iget-object v0, v0, Ldev/flexy/controlcenter/Page;->id:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_12

    .line 203
    :cond_24
    const-string v2, "pages"

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    invoke-virtual {p1, v2, v0}, Landroid/os/Bundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 204
    return-void
.end method
