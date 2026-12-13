.class Ldev/flexy/controlcenter/GlassLook$2;
.super Ljava/lang/Object;
.source "GlassLook.java"

# interfaces
.implements Ldev/flexy/controlcenter/GlassToggle$Listener;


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

.field final synthetic val$prefs:Landroid/content/SharedPreferences;


# direct methods
.method constructor <init>(Landroid/content/SharedPreferences;Landroid/app/Activity;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 253
    iput-object p1, p0, Ldev/flexy/controlcenter/GlassLook$2;->val$prefs:Landroid/content/SharedPreferences;

    iput-object p2, p0, Ldev/flexy/controlcenter/GlassLook$2;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChanged(Z)V
    .registers 4

    .line 256
    iget-object v0, p0, Ldev/flexy/controlcenter/GlassLook$2;->val$prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "glass_edge27"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 257
    iget-object p1, p0, Ldev/flexy/controlcenter/GlassLook$2;->val$activity:Landroid/app/Activity;

    # invokes: Ldev/flexy/controlcenter/GlassLook;->notifyChange(Landroid/app/Activity;)V
    invoke-static {p1}, Ldev/flexy/controlcenter/GlassLook;->access$200(Landroid/app/Activity;)V

    .line 258
    return-void
.end method
