.class Ldev/flexy/controlcenter/GlassLook$1;
.super Ljava/lang/Object;
.source "GlassLook.java"

# interfaces
.implements Ldev/flexy/controlcenter/GlassSlider$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/GlassLook;->addRows(Landroid/app/Activity;Ljava/lang/Object;Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$label:Landroid/widget/TextView;

.field final synthetic val$prefs:Landroid/content/SharedPreferences;


# direct methods
.method constructor <init>(Landroid/widget/TextView;Landroid/content/SharedPreferences;Landroid/app/Activity;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 237
    iput-object p1, p0, Ldev/flexy/controlcenter/GlassLook$1;->val$label:Landroid/widget/TextView;

    iput-object p2, p0, Ldev/flexy/controlcenter/GlassLook$1;->val$prefs:Landroid/content/SharedPreferences;

    iput-object p3, p0, Ldev/flexy/controlcenter/GlassLook$1;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChanged(IZ)V
    .registers 5

    .line 240
    iget-object v0, p0, Ldev/flexy/controlcenter/GlassLook$1;->val$label:Landroid/widget/TextView;

    if-eqz v0, :cond_d

    .line 241
    iget-object v0, p0, Ldev/flexy/controlcenter/GlassLook$1;->val$label:Landroid/widget/TextView;

    # invokes: Ldev/flexy/controlcenter/GlassLook;->text(I)Ljava/lang/String;
    invoke-static {p1}, Ldev/flexy/controlcenter/GlassLook;->access$000(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 243
    :cond_d
    if-eqz p2, :cond_2d

    .line 244
    int-to-float p2, p1

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p2, v0

    sput p2, Ldev/flexy/controlcenter/GlassLook;->clarity:F

    .line 245
    const/4 p2, 0x1

    # setter for: Ldev/flexy/controlcenter/GlassLook;->prefsRead:Z
    invoke-static {p2}, Ldev/flexy/controlcenter/GlassLook;->access$102(Z)Z

    .line 246
    iget-object p2, p0, Ldev/flexy/controlcenter/GlassLook$1;->val$prefs:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string v0, "glass_clarity"

    invoke-interface {p2, v0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 247
    iget-object p1, p0, Ldev/flexy/controlcenter/GlassLook$1;->val$activity:Landroid/app/Activity;

    # invokes: Ldev/flexy/controlcenter/GlassLook;->notifyChange(Landroid/app/Activity;)V
    invoke-static {p1}, Ldev/flexy/controlcenter/GlassLook;->access$200(Landroid/app/Activity;)V

    .line 249
    :cond_2d
    return-void
.end method
