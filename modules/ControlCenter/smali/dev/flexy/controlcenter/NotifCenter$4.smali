.class Ldev/flexy/controlcenter/NotifCenter$4;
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

    .line 708
    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 3

    .line 712
    :try_start_0
    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    instance-of v0, v0, Landroid/service/notification/NotificationListenerService;

    if-eqz v0, :cond_d

    .line 713
    iget-object p1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    check-cast p1, Landroid/service/notification/NotificationListenerService;

    # setter for: Ldev/flexy/controlcenter/NotifCenter;->listener:Landroid/service/notification/NotificationListenerService;
    invoke-static {p1}, Ldev/flexy/controlcenter/NotifCenter;->access$602(Landroid/service/notification/NotificationListenerService;)Landroid/service/notification/NotificationListenerService;

    .line 715
    :cond_d
    # invokes: Ldev/flexy/controlcenter/NotifCenter;->changed()V
    invoke-static {}, Ldev/flexy/controlcenter/NotifCenter;->access$700()V
    :try_end_10
    .catchall {:try_start_0 .. :try_end_10} :catchall_11

    .line 718
    goto :goto_17

    .line 716
    :catchall_11
    move-exception p1

    .line 717
    const-string v0, "notification center: listener"

    invoke-static {v0, p1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 719
    :goto_17
    return-void
.end method
