.class final Ldev/flexy/controlcenter/TileAnim$St;
.super Ljava/lang/Object;
.source "TileAnim.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/flexy/controlcenter/TileAnim;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "St"
.end annotation


# instance fields
.field bg:F

.field bgFrom:F

.field flipNs:J

.field glyph:F

.field glyphFrom:F

.field on:Z

.field onNs:J

.field pending:Ldev/flexy/controlcenter/TileAnim$Deferred;

.field rot:F

.field rotFrom:F

.field seenNs:J

.field tapNs:J

.field want:Z

.field wantNs:J


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 101
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Ldev/flexy/controlcenter/TileAnim$1;)V
    .registers 2

    .line 101
    invoke-direct {p0}, Ldev/flexy/controlcenter/TileAnim$St;-><init>()V

    return-void
.end method
