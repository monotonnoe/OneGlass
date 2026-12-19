.class Ldev/flexy/controlcenter/Owegv$1;
.super Landroid/database/ContentObserver;
.source "Owegv.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/flexy/controlcenter/Owegv;->install(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$c:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/os/Handler;Landroid/content/Context;)V
    .registers 3

    .line 116
    iput-object p2, p0, Ldev/flexy/controlcenter/Owegv$1;->val$c:Landroid/content/Context;

    invoke-direct {p0, p1}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .registers 2

    .line 119
    iget-object p1, p0, Ldev/flexy/controlcenter/Owegv$1;->val$c:Landroid/content/Context;

    invoke-static {p1}, Ldev/flexy/controlcenter/Owegv;->sync(Landroid/content/Context;)V

    .line 120
    return-void
.end method
