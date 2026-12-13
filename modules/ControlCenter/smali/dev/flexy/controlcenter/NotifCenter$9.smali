.class Ldev/flexy/controlcenter/NotifCenter$9;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "NotifCenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/NotifCenter;->installHooks(Ljava/lang/ClassLoader;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 1163
    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected beforeHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 5

    .line 1167
    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    array-length v1, v1

    if-lez v1, :cond_23

    iget-object v1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    aget-object v1, v1, v0

    instance-of v1, v1, Landroid/view/MotionEvent;

    if-eqz v1, :cond_23

    iget-object v1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    check-cast v1, Landroid/view/View;

    iget-object v2, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    aget-object v2, v2, v0

    check-cast v2, Landroid/view/MotionEvent;

    .line 1168
    # invokes: Ldev/flexy/controlcenter/NotifCenter;->route(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;Landroid/view/View;Landroid/view/MotionEvent;)Z
    invoke-static {p1, v1, v2}, Ldev/flexy/controlcenter/NotifCenter;->access$1200(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result v1

    if-eqz v1, :cond_23

    .line 1169
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p1, v1}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->setResult(Ljava/lang/Object;)V
    :try_end_23
    .catchall {:try_start_1 .. :try_end_23} :catchall_24

    .line 1174
    :cond_23
    goto :goto_2d

    .line 1171
    :catchall_24
    move-exception p1

    .line 1172
    # setter for: Ldev/flexy/controlcenter/NotifCenter;->owning:Z
    invoke-static {v0}, Ldev/flexy/controlcenter/NotifCenter;->access$1302(Z)Z

    .line 1173
    const-string v0, "notification center: touch"

    # invokes: Ldev/flexy/controlcenter/NotifCenter;->say(Ljava/lang/String;Ljava/lang/Throwable;)V
    invoke-static {v0, p1}, Ldev/flexy/controlcenter/NotifCenter;->access$1400(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1175
    :goto_2d
    return-void
.end method
