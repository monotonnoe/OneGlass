.class Ldev/flexy/controlcenter/Owegv$2;
.super Ljava/lang/Object;
.source "Owegv.java"

# interfaces
.implements Ljava/lang/Runnable;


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
.method constructor <init>(Landroid/content/Context;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 118
    iput-object p1, p0, Ldev/flexy/controlcenter/Owegv$2;->val$c:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 121
    iget-object v0, p0, Ldev/flexy/controlcenter/Owegv$2;->val$c:Landroid/content/Context;

    invoke-static {v0}, Ldev/flexy/controlcenter/Owegv;->sync(Landroid/content/Context;)V

    .line 122
    return-void
.end method
