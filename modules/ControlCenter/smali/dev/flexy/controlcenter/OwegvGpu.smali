.class final Ldev/flexy/controlcenter/OwegvGpu;
.super Ljava/lang/Object;
.source "OwegvGpu.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/flexy/controlcenter/OwegvGpu$Fg;
    }
.end annotation


# static fields
.field static final ASSET:Ljava/lang/String; = "gpu-license.json"

.field private static final BACK:Landroid/graphics/Matrix;

.field private static final CANVAS:Landroid/graphics/Matrix;

.field private static final FG:Landroid/graphics/RenderNode;

.field static final K_LICENSE:Ljava/lang/String; = "owegv_gpu_license"

.field static final K_LOG:Ljava/lang/String; = "owegv_gpu_log"

.field static final K_STATUS:Ljava/lang/String; = "owegv_gpu_status"

.field private static final LAST_VIEW:Landroid/graphics/Matrix;

.field private static final MAP:Landroid/graphics/RectF;

.field private static final MODULE:Ljava/lang/String; = "dev.flexy.controlcenter"

.field private static final VIEW:Landroid/graphics/Matrix;

.field private static volatile assets:Landroid/content/res/AssetManager;

.field private static bh:I

.field private static bl:I

.field private static box:Landroid/widget/FrameLayout;

.field private static broken:Z

.field private static bt:I

.field private static bw:I

.field private static content:Landroid/graphics/RenderNode;

.field private static creating:Z

.field private static fg:Ldev/flexy/controlcenter/OwegvGpu$Fg;

.field private static fgCanvas:Landroid/graphics/RecordingCanvas;

.field private static fgPending:Z

.field private static framePosted:Z

.field private static fx:F

.field private static fy:F

.field private static glass:Lcom/owegv/glass/gpu/GpuGlassView;

.field private static ground:I

.field private static host:Landroid/view/View;

.field private static loaded:Ljava/lang/String;

.field private static parent:Landroid/view/ViewGroup;

.field private static volatile ready:Z

.field private static recording:Z

.field private static seen:Z

.field private static shown:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 136
    new-instance v0, Landroid/graphics/RenderNode;

    const-string v1, "owegv-gpu-fg"

    invoke-direct {v0, v1}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    sput-object v0, Ldev/flexy/controlcenter/OwegvGpu;->FG:Landroid/graphics/RenderNode;

    .line 139
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/OwegvGpu;->CANVAS:Landroid/graphics/Matrix;

    .line 140
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/OwegvGpu;->VIEW:Landroid/graphics/Matrix;

    .line 141
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/OwegvGpu;->LAST_VIEW:Landroid/graphics/Matrix;

    .line 143
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/OwegvGpu;->BACK:Landroid/graphics/Matrix;

    .line 144
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/OwegvGpu;->MAP:Landroid/graphics/RectF;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$002(Z)Z
    .registers 1

    .line 41
    sput-boolean p0, Ldev/flexy/controlcenter/OwegvGpu;->framePosted:Z

    return p0
.end method

.method static synthetic access$100()Lcom/owegv/glass/gpu/GpuGlassView;
    .registers 1

    .line 41
    sget-object v0, Ldev/flexy/controlcenter/OwegvGpu;->glass:Lcom/owegv/glass/gpu/GpuGlassView;

    return-object v0
.end method

.method static synthetic access$1002(Landroid/view/ViewGroup;)Landroid/view/ViewGroup;
    .registers 1

    .line 41
    sput-object p0, Ldev/flexy/controlcenter/OwegvGpu;->parent:Landroid/view/ViewGroup;

    return-object p0
.end method

.method static synthetic access$102(Lcom/owegv/glass/gpu/GpuGlassView;)Lcom/owegv/glass/gpu/GpuGlassView;
    .registers 1

    .line 41
    sput-object p0, Ldev/flexy/controlcenter/OwegvGpu;->glass:Lcom/owegv/glass/gpu/GpuGlassView;

    return-object p0
.end method

.method static synthetic access$1102(Landroid/widget/FrameLayout;)Landroid/widget/FrameLayout;
    .registers 1

    .line 41
    sput-object p0, Ldev/flexy/controlcenter/OwegvGpu;->box:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method static synthetic access$1202(Ldev/flexy/controlcenter/OwegvGpu$Fg;)Ldev/flexy/controlcenter/OwegvGpu$Fg;
    .registers 1

    .line 41
    sput-object p0, Ldev/flexy/controlcenter/OwegvGpu;->fg:Ldev/flexy/controlcenter/OwegvGpu$Fg;

    return-object p0
.end method

.method static synthetic access$1302(I)I
    .registers 1

    .line 41
    sput p0, Ldev/flexy/controlcenter/OwegvGpu;->bl:I

    return p0
.end method

.method static synthetic access$1402(I)I
    .registers 1

    .line 41
    sput p0, Ldev/flexy/controlcenter/OwegvGpu;->bt:I

    return p0
.end method

.method static synthetic access$1502(I)I
    .registers 1

    .line 41
    sput p0, Ldev/flexy/controlcenter/OwegvGpu;->bw:I

    return p0
.end method

.method static synthetic access$1602(I)I
    .registers 1

    .line 41
    sput p0, Ldev/flexy/controlcenter/OwegvGpu;->bh:I

    return p0
.end method

.method static synthetic access$1700()F
    .registers 1

    .line 41
    sget v0, Ldev/flexy/controlcenter/OwegvGpu;->fx:F

    return v0
.end method

.method static synthetic access$1702(F)F
    .registers 1

    .line 41
    sput p0, Ldev/flexy/controlcenter/OwegvGpu;->fx:F

    return p0
.end method

.method static synthetic access$1800()F
    .registers 1

    .line 41
    sget v0, Ldev/flexy/controlcenter/OwegvGpu;->fy:F

    return v0
.end method

.method static synthetic access$1802(F)F
    .registers 1

    .line 41
    sput p0, Ldev/flexy/controlcenter/OwegvGpu;->fy:F

    return p0
.end method

.method static synthetic access$1900()Landroid/graphics/Matrix;
    .registers 1

    .line 41
    sget-object v0, Ldev/flexy/controlcenter/OwegvGpu;->LAST_VIEW:Landroid/graphics/Matrix;

    return-object v0
.end method

.method static synthetic access$200()Z
    .registers 1

    .line 41
    sget-boolean v0, Ldev/flexy/controlcenter/OwegvGpu;->shown:Z

    return v0
.end method

.method static synthetic access$2000()Landroid/graphics/RenderNode;
    .registers 1

    .line 41
    sget-object v0, Ldev/flexy/controlcenter/OwegvGpu;->FG:Landroid/graphics/RenderNode;

    return-object v0
.end method

.method static synthetic access$202(Z)Z
    .registers 1

    .line 41
    sput-boolean p0, Ldev/flexy/controlcenter/OwegvGpu;->shown:Z

    return p0
.end method

.method static synthetic access$300(Ljava/lang/Throwable;)V
    .registers 1

    .line 41
    invoke-static {p0}, Ldev/flexy/controlcenter/OwegvGpu;->fail(Ljava/lang/Throwable;)V

    return-void
.end method

.method static synthetic access$402(Z)Z
    .registers 1

    .line 41
    sput-boolean p0, Ldev/flexy/controlcenter/OwegvGpu;->creating:Z

    return p0
.end method

.method static synthetic access$500()V
    .registers 0

    .line 41
    invoke-static {}, Ldev/flexy/controlcenter/OwegvGpu;->release()V

    return-void
.end method

.method static synthetic access$600()Landroid/content/res/AssetManager;
    .registers 1

    .line 41
    sget-object v0, Ldev/flexy/controlcenter/OwegvGpu;->assets:Landroid/content/res/AssetManager;

    return-object v0
.end method

.method static synthetic access$602(Landroid/content/res/AssetManager;)Landroid/content/res/AssetManager;
    .registers 1

    .line 41
    sput-object p0, Ldev/flexy/controlcenter/OwegvGpu;->assets:Landroid/content/res/AssetManager;

    return-object p0
.end method

.method static synthetic access$700()Landroid/graphics/RenderNode;
    .registers 1

    .line 41
    sget-object v0, Ldev/flexy/controlcenter/OwegvGpu;->content:Landroid/graphics/RenderNode;

    return-object v0
.end method

.method static synthetic access$800()Landroid/graphics/Matrix;
    .registers 1

    .line 41
    sget-object v0, Ldev/flexy/controlcenter/OwegvGpu;->BACK:Landroid/graphics/Matrix;

    return-object v0
.end method

.method static synthetic access$900()I
    .registers 1

    .line 41
    sget v0, Ldev/flexy/controlcenter/OwegvGpu;->ground:I

    return v0
.end method

.method static assetLicense(Landroid/content/res/AssetManager;)Ljava/lang/String;
    .registers 6

    .line 63
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 65
    :cond_4
    :try_start_4
    const-string v1, "gpu-license.json"

    invoke-virtual {p0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_a
    .catchall {:try_start_4 .. :try_end_a} :catchall_4b

    .line 67
    :try_start_a
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 68
    const/16 v2, 0x2000

    new-array v2, v2, [B

    .line 70
    :goto_13
    invoke-virtual {p0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_1e

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_13

    .line 71
    :cond_1e
    new-instance v2, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, v1, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 72
    const-string v2, "\ufeff"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3a

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 73
    :cond_3a
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2
    :try_end_3e
    .catchall {:try_start_a .. :try_end_3e} :catchall_46

    if-lez v2, :cond_41

    goto :goto_42

    :cond_41
    move-object v1, v0

    .line 75
    :goto_42
    :try_start_42
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 73
    return-object v1

    .line 75
    :catchall_46
    move-exception v1

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 76
    throw v1
    :try_end_4b
    .catchall {:try_start_42 .. :try_end_4b} :catchall_4b

    .line 77
    :catchall_4b
    move-exception p0

    .line 78
    return-object v0
.end method

.method static capsule(Ldev/flexy/controlcenter/GalleryGlass;Landroid/graphics/Canvas;Landroid/graphics/RectF;IF)Z
    .registers 11

    .line 173
    sget-boolean v0, Ldev/flexy/controlcenter/OwegvGpu;->broken:Z

    const/4 v1, 0x0

    if-nez v0, :cond_187

    sget-boolean v0, Ldev/flexy/controlcenter/OwegvGpu;->ready:Z

    if-eqz v0, :cond_187

    sget-object v0, Ldev/flexy/controlcenter/OwegvGpu;->host:Landroid/view/View;

    if-eqz v0, :cond_187

    iget-object v0, p0, Ldev/flexy/controlcenter/GalleryGlass;->content:Landroid/graphics/RenderNode;

    if-nez v0, :cond_13

    goto/16 :goto_187

    .line 174
    :cond_13
    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v0

    const/4 v2, 0x0

    cmpg-float v0, v0, v2

    if-lez v0, :cond_186

    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result v0

    cmpg-float v0, v0, v2

    if-lez v0, :cond_186

    invoke-virtual {p1}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v0

    if-nez v0, :cond_2c

    goto/16 :goto_186

    .line 176
    :cond_2c
    :try_start_2c
    sget-object v0, Ldev/flexy/controlcenter/OwegvGpu;->host:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 177
    instance-of v3, v0, Landroid/view/ViewGroup;

    if-nez v3, :cond_37

    return v1

    .line 178
    :cond_37
    sget-object v3, Ldev/flexy/controlcenter/OwegvGpu;->glass:Lcom/owegv/glass/gpu/GpuGlassView;

    if-eqz v3, :cond_17b

    sget-object v3, Ldev/flexy/controlcenter/OwegvGpu;->parent:Landroid/view/ViewGroup;

    if-eq v3, v0, :cond_41

    goto/16 :goto_17b

    .line 182
    :cond_41
    sget-object v0, Ldev/flexy/controlcenter/OwegvGpu;->glass:Lcom/owegv/glass/gpu/GpuGlassView;

    invoke-virtual {v0}, Lcom/owegv/glass/gpu/GpuGlassView;->getLastError()Ljava/lang/Throwable;

    move-result-object v0

    .line 183
    if-eqz v0, :cond_4d

    .line 184
    invoke-static {v0}, Ldev/flexy/controlcenter/OwegvGpu;->fail(Ljava/lang/Throwable;)V

    .line 185
    return v1

    .line 187
    :cond_4d
    iget-object p0, p0, Ldev/flexy/controlcenter/GalleryGlass;->content:Landroid/graphics/RenderNode;

    sput-object p0, Ldev/flexy/controlcenter/OwegvGpu;->content:Landroid/graphics/RenderNode;

    .line 188
    sput p3, Ldev/flexy/controlcenter/OwegvGpu;->ground:I

    .line 192
    sget-object p0, Ldev/flexy/controlcenter/OwegvGpu;->CANVAS:Landroid/graphics/Matrix;

    invoke-virtual {p1, p0}, Landroid/graphics/Canvas;->getMatrix(Landroid/graphics/Matrix;)V

    .line 193
    sget-object p0, Ldev/flexy/controlcenter/OwegvGpu;->BACK:Landroid/graphics/Matrix;

    sget-object p1, Ldev/flexy/controlcenter/OwegvGpu;->CANVAS:Landroid/graphics/Matrix;

    invoke-virtual {p0, p1}, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V

    .line 194
    sget-object p0, Ldev/flexy/controlcenter/OwegvGpu;->VIEW:Landroid/graphics/Matrix;

    sget-object p1, Ldev/flexy/controlcenter/OwegvGpu;->host:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getMatrix()Landroid/graphics/Matrix;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V

    .line 195
    sget-object p0, Ldev/flexy/controlcenter/OwegvGpu;->BACK:Landroid/graphics/Matrix;

    sget-object p1, Ldev/flexy/controlcenter/OwegvGpu;->VIEW:Landroid/graphics/Matrix;

    invoke-virtual {p0, p1}, Landroid/graphics/Matrix;->postConcat(Landroid/graphics/Matrix;)Z

    .line 196
    sget-object p0, Ldev/flexy/controlcenter/OwegvGpu;->BACK:Landroid/graphics/Matrix;

    sget-object p1, Ldev/flexy/controlcenter/OwegvGpu;->host:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    move-result p1

    int-to-float p1, p1

    sget-object p3, Ldev/flexy/controlcenter/OwegvGpu;->host:Landroid/view/View;

    invoke-virtual {p3}, Landroid/view/View;->getTop()I

    move-result p3

    int-to-float p3, p3

    invoke-virtual {p0, p1, p3}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 197
    sget-object p0, Ldev/flexy/controlcenter/OwegvGpu;->MAP:Landroid/graphics/RectF;

    invoke-virtual {p0, p2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 198
    sget-object p0, Ldev/flexy/controlcenter/OwegvGpu;->BACK:Landroid/graphics/Matrix;

    sget-object p1, Ldev/flexy/controlcenter/OwegvGpu;->MAP:Landroid/graphics/RectF;

    invoke-virtual {p0, p1}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    .line 199
    sget-object p0, Ldev/flexy/controlcenter/OwegvGpu;->MAP:Landroid/graphics/RectF;

    iget p0, p0, Landroid/graphics/RectF;->left:F

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    sget-object p1, Ldev/flexy/controlcenter/OwegvGpu;->MAP:Landroid/graphics/RectF;

    iget p1, p1, Landroid/graphics/RectF;->top:F

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    .line 200
    sget-object p2, Ldev/flexy/controlcenter/OwegvGpu;->MAP:Landroid/graphics/RectF;

    iget p2, p2, Landroid/graphics/RectF;->right:F

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    sub-int/2addr p2, p0

    const/4 p3, 0x1

    invoke-static {p3, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    sget-object v0, Ldev/flexy/controlcenter/OwegvGpu;->MAP:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    sub-int/2addr v0, p1

    invoke-static {p3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 201
    sget-object v3, Ldev/flexy/controlcenter/OwegvGpu;->BACK:Landroid/graphics/Matrix;

    neg-int v4, p0

    int-to-float v4, v4

    neg-int v5, p1

    int-to-float v5, v5

    invoke-virtual {v3, v4, v5}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 203
    sget v3, Ldev/flexy/controlcenter/OwegvGpu;->bl:I

    if-ne p0, v3, :cond_d4

    sget v3, Ldev/flexy/controlcenter/OwegvGpu;->bt:I

    if-ne p1, v3, :cond_d4

    sget v3, Ldev/flexy/controlcenter/OwegvGpu;->bw:I

    if-ne p2, v3, :cond_d4

    sget v3, Ldev/flexy/controlcenter/OwegvGpu;->bh:I

    if-eq v0, v3, :cond_f2

    .line 204
    :cond_d4
    sput p0, Ldev/flexy/controlcenter/OwegvGpu;->bl:I

    .line 205
    sput p1, Ldev/flexy/controlcenter/OwegvGpu;->bt:I

    .line 206
    sput p2, Ldev/flexy/controlcenter/OwegvGpu;->bw:I

    .line 207
    sput v0, Ldev/flexy/controlcenter/OwegvGpu;->bh:I

    .line 208
    sget-object v3, Ldev/flexy/controlcenter/OwegvGpu;->box:Landroid/widget/FrameLayout;

    const/high16 v4, 0x40000000    # 2.0f

    invoke-static {p2, v4}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v5

    .line 209
    invoke-static {v0, v4}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v4

    .line 208
    invoke-virtual {v3, v5, v4}, Landroid/widget/FrameLayout;->measure(II)V

    .line 210
    sget-object v3, Ldev/flexy/controlcenter/OwegvGpu;->box:Landroid/widget/FrameLayout;

    add-int/2addr p2, p0

    add-int/2addr v0, p1

    invoke-virtual {v3, p0, p1, p2, v0}, Landroid/widget/FrameLayout;->layout(IIII)V

    .line 212
    :cond_f2
    const/high16 p0, 0x3f800000    # 1.0f

    invoke-static {p0, p4}, Ljava/lang/Math;->min(FF)F

    move-result p0

    invoke-static {v2, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    .line 213
    sget-object p1, Ldev/flexy/controlcenter/OwegvGpu;->box:Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getAlpha()F

    move-result p1

    cmpl-float p1, p1, p0

    if-eqz p1, :cond_10b

    sget-object p1, Ldev/flexy/controlcenter/OwegvGpu;->box:Landroid/widget/FrameLayout;

    invoke-virtual {p1, p0}, Landroid/widget/FrameLayout;->setAlpha(F)V

    .line 214
    :cond_10b
    sget-object p0, Ldev/flexy/controlcenter/OwegvGpu;->host:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getLeft()I

    move-result p0

    int-to-float p0, p0

    sget-object p1, Ldev/flexy/controlcenter/OwegvGpu;->host:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result p1

    int-to-float p1, p1

    .line 215
    sget p2, Ldev/flexy/controlcenter/OwegvGpu;->fx:F

    cmpl-float p2, p2, p0

    if-nez p2, :cond_14b

    sget p2, Ldev/flexy/controlcenter/OwegvGpu;->fy:F

    cmpl-float p2, p2, p1

    if-nez p2, :cond_14b

    sget-object p2, Ldev/flexy/controlcenter/OwegvGpu;->VIEW:Landroid/graphics/Matrix;

    sget-object p4, Ldev/flexy/controlcenter/OwegvGpu;->LAST_VIEW:Landroid/graphics/Matrix;

    invoke-virtual {p2, p4}, Landroid/graphics/Matrix;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_14b

    sget-object p2, Ldev/flexy/controlcenter/OwegvGpu;->fg:Ldev/flexy/controlcenter/OwegvGpu$Fg;

    .line 216
    invoke-virtual {p2}, Ldev/flexy/controlcenter/OwegvGpu$Fg;->getWidth()I

    move-result p2

    sget-object p4, Ldev/flexy/controlcenter/OwegvGpu;->parent:Landroid/view/ViewGroup;

    invoke-virtual {p4}, Landroid/view/ViewGroup;->getWidth()I

    move-result p4

    if-ne p2, p4, :cond_14b

    sget-object p2, Ldev/flexy/controlcenter/OwegvGpu;->fg:Ldev/flexy/controlcenter/OwegvGpu$Fg;

    invoke-virtual {p2}, Ldev/flexy/controlcenter/OwegvGpu$Fg;->getHeight()I

    move-result p2

    sget-object p4, Ldev/flexy/controlcenter/OwegvGpu;->parent:Landroid/view/ViewGroup;

    invoke-virtual {p4}, Landroid/view/ViewGroup;->getHeight()I

    move-result p4

    if-eq p2, p4, :cond_16c

    .line 217
    :cond_14b
    sput p0, Ldev/flexy/controlcenter/OwegvGpu;->fx:F

    .line 218
    sput p1, Ldev/flexy/controlcenter/OwegvGpu;->fy:F

    .line 219
    sget-object p0, Ldev/flexy/controlcenter/OwegvGpu;->LAST_VIEW:Landroid/graphics/Matrix;

    sget-object p1, Ldev/flexy/controlcenter/OwegvGpu;->VIEW:Landroid/graphics/Matrix;

    invoke-virtual {p0, p1}, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V

    .line 220
    sget-object p0, Ldev/flexy/controlcenter/OwegvGpu;->fg:Ldev/flexy/controlcenter/OwegvGpu$Fg;

    sget-object p1, Ldev/flexy/controlcenter/OwegvGpu;->parent:Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getWidth()I

    move-result p1

    sget-object p2, Ldev/flexy/controlcenter/OwegvGpu;->parent:Landroid/view/ViewGroup;

    invoke-virtual {p2}, Landroid/view/ViewGroup;->getHeight()I

    move-result p2

    invoke-virtual {p0, v1, v1, p1, p2}, Ldev/flexy/controlcenter/OwegvGpu$Fg;->layout(IIII)V

    .line 221
    sget-object p0, Ldev/flexy/controlcenter/OwegvGpu;->fg:Ldev/flexy/controlcenter/OwegvGpu$Fg;

    invoke-virtual {p0}, Ldev/flexy/controlcenter/OwegvGpu$Fg;->invalidate()V

    .line 223
    :cond_16c
    sget-boolean p0, Ldev/flexy/controlcenter/OwegvGpu;->shown:Z

    if-nez p0, :cond_173

    invoke-static {p3}, Ldev/flexy/controlcenter/OwegvGpu;->show(Z)V

    .line 224
    :cond_173
    sput-boolean p3, Ldev/flexy/controlcenter/OwegvGpu;->seen:Z

    .line 225
    sput-boolean p3, Ldev/flexy/controlcenter/OwegvGpu;->fgPending:Z

    .line 226
    invoke-static {}, Ldev/flexy/controlcenter/OwegvGpu;->frame()V

    .line 227
    return p3

    .line 179
    :cond_17b
    :goto_17b
    check-cast v0, Landroid/view/ViewGroup;

    invoke-static {v0}, Ldev/flexy/controlcenter/OwegvGpu;->create(Landroid/view/ViewGroup;)V
    :try_end_180
    .catchall {:try_start_2c .. :try_end_180} :catchall_181

    .line 180
    return v1

    .line 228
    :catchall_181
    move-exception p0

    .line 229
    invoke-static {p0}, Ldev/flexy/controlcenter/OwegvGpu;->fail(Ljava/lang/Throwable;)V

    .line 230
    return v1

    .line 174
    :cond_186
    :goto_186
    return v1

    .line 173
    :cond_187
    :goto_187
    return v1
.end method

.method private static create(Landroid/view/ViewGroup;)V
    .registers 3

    .line 286
    sget-boolean v0, Ldev/flexy/controlcenter/OwegvGpu;->creating:Z

    if-eqz v0, :cond_5

    return-void

    .line 287
    :cond_5
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/OwegvGpu;->creating:Z

    .line 288
    sget-object v0, Ldev/flexy/controlcenter/OwegvGpu;->host:Landroid/view/View;

    .line 289
    new-instance v1, Ldev/flexy/controlcenter/OwegvGpu$2;

    invoke-direct {v1, v0, p0}, Ldev/flexy/controlcenter/OwegvGpu$2;-><init>(Landroid/view/View;Landroid/view/ViewGroup;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 335
    return-void
.end method

.method static endFg()V
    .registers 2

    .line 257
    const/4 v0, 0x0

    sput-boolean v0, Ldev/flexy/controlcenter/OwegvGpu;->fgPending:Z

    .line 258
    const/4 v1, 0x0

    sput-object v1, Ldev/flexy/controlcenter/OwegvGpu;->fgCanvas:Landroid/graphics/RecordingCanvas;

    .line 259
    sget-boolean v1, Ldev/flexy/controlcenter/OwegvGpu;->recording:Z

    if-eqz v1, :cond_18

    .line 260
    sput-boolean v0, Ldev/flexy/controlcenter/OwegvGpu;->recording:Z

    .line 262
    :try_start_c
    sget-object v0, Ldev/flexy/controlcenter/OwegvGpu;->FG:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->endRecording()V
    :try_end_11
    .catchall {:try_start_c .. :try_end_11} :catchall_12

    .line 265
    goto :goto_18

    .line 263
    :catchall_12
    move-exception v0

    .line 264
    const-string v1, "owegv gpu fg"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 267
    :cond_18
    :goto_18
    return-void
.end method

.method private static fail(Ljava/lang/Throwable;)V
    .registers 4

    .line 364
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/OwegvGpu;->broken:Z

    .line 365
    const-string v0, "owegv gpu"

    invoke-static {v0, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 366
    invoke-static {}, Ldev/flexy/controlcenter/OwegvGpu;->release()V

    .line 367
    sget-object v0, Ldev/flexy/controlcenter/OwegvGpu;->host:Landroid/view/View;

    if-eqz v0, :cond_14

    sget-object v0, Ldev/flexy/controlcenter/OwegvGpu;->host:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    .line 368
    :cond_14
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 369
    const-string v1, "owegv_gpu_status"

    const-string v2, "error"

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 370
    const-string v1, "owegv_gpu_log"

    invoke-static {p0}, Ldev/flexy/controlcenter/Owegv;->describe(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 371
    invoke-static {v0}, Ldev/flexy/controlcenter/Owegv;->report(Landroid/os/Bundle;)V

    .line 372
    return-void
.end method

.method static fg(Landroid/graphics/Canvas;)Landroid/graphics/Canvas;
    .registers 6

    .line 236
    sget-boolean v0, Ldev/flexy/controlcenter/OwegvGpu;->fgPending:Z

    if-nez v0, :cond_5

    return-object p0

    .line 237
    :cond_5
    const/4 v0, 0x0

    sput-boolean v0, Ldev/flexy/controlcenter/OwegvGpu;->fgPending:Z

    .line 239
    :try_start_8
    invoke-static {}, Ldev/flexy/controlcenter/OwegvGpu;->endFg()V

    .line 240
    sget-object v1, Ldev/flexy/controlcenter/OwegvGpu;->host:Landroid/view/View;

    .line 241
    sget-object v2, Ldev/flexy/controlcenter/OwegvGpu;->FG:Landroid/graphics/RenderNode;

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v3

    const/4 v4, 0x1

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v1

    invoke-static {v4, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-virtual {v2, v0, v0, v3, v1}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    .line 242
    sget-object v0, Ldev/flexy/controlcenter/OwegvGpu;->FG:Landroid/graphics/RenderNode;

    invoke-virtual {v0}, Landroid/graphics/RenderNode;->beginRecording()Landroid/graphics/RecordingCanvas;

    move-result-object v0

    .line 243
    sput-boolean v4, Ldev/flexy/controlcenter/OwegvGpu;->recording:Z

    .line 244
    sget-object v1, Ldev/flexy/controlcenter/OwegvGpu;->CANVAS:Landroid/graphics/Matrix;

    invoke-virtual {p0, v1}, Landroid/graphics/Canvas;->getMatrix(Landroid/graphics/Matrix;)V

    .line 245
    sget-object v1, Ldev/flexy/controlcenter/OwegvGpu;->CANVAS:Landroid/graphics/Matrix;

    invoke-virtual {v0, v1}, Landroid/graphics/RecordingCanvas;->concat(Landroid/graphics/Matrix;)V

    .line 246
    sput-object v0, Ldev/flexy/controlcenter/OwegvGpu;->fgCanvas:Landroid/graphics/RecordingCanvas;
    :try_end_37
    .catchall {:try_start_8 .. :try_end_37} :catchall_38

    .line 247
    return-object v0

    .line 248
    :catchall_38
    move-exception v0

    .line 249
    const-string v1, "owegv gpu fg"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 250
    invoke-static {}, Ldev/flexy/controlcenter/OwegvGpu;->endFg()V

    .line 251
    return-object p0
.end method

.method private static frame()V
    .registers 2

    .line 270
    sget-boolean v0, Ldev/flexy/controlcenter/OwegvGpu;->framePosted:Z

    if-eqz v0, :cond_5

    return-void

    .line 271
    :cond_5
    const/4 v0, 0x1

    sput-boolean v0, Ldev/flexy/controlcenter/OwegvGpu;->framePosted:Z

    .line 272
    sget-object v0, Ldev/flexy/controlcenter/OwegvGpu;->host:Landroid/view/View;

    new-instance v1, Ldev/flexy/controlcenter/OwegvGpu$1;

    invoke-direct {v1}, Ldev/flexy/controlcenter/OwegvGpu$1;-><init>()V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 283
    return-void
.end method

.method static frameEnd(Landroid/view/View;)V
    .registers 2

    .line 161
    :try_start_0
    invoke-static {}, Ldev/flexy/controlcenter/OwegvGpu;->endFg()V

    .line 162
    sget-boolean v0, Ldev/flexy/controlcenter/OwegvGpu;->seen:Z

    if-nez v0, :cond_13

    sget-boolean v0, Ldev/flexy/controlcenter/OwegvGpu;->shown:Z

    if-eqz v0, :cond_13

    sget-object v0, Ldev/flexy/controlcenter/OwegvGpu;->host:Landroid/view/View;

    if-ne p0, v0, :cond_13

    const/4 p0, 0x0

    invoke-static {p0}, Ldev/flexy/controlcenter/OwegvGpu;->show(Z)V
    :try_end_13
    .catchall {:try_start_0 .. :try_end_13} :catchall_14

    .line 165
    :cond_13
    goto :goto_1a

    .line 163
    :catchall_14
    move-exception p0

    .line 164
    const-string v0, "owegv gpu"

    invoke-static {v0, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 166
    :goto_1a
    return-void
.end method

.method static frameStart()V
    .registers 1

    .line 155
    const/4 v0, 0x0

    sput-boolean v0, Ldev/flexy/controlcenter/OwegvGpu;->seen:Z

    .line 156
    return-void
.end method

.method static host(Landroid/view/View;)V
    .registers 1

    .line 150
    sput-object p0, Ldev/flexy/controlcenter/OwegvGpu;->host:Landroid/view/View;

    .line 151
    return-void
.end method

.method static isGpuLicense(Ljava/lang/String;)Z
    .registers 4

    .line 53
    const/4 v0, 0x0

    :try_start_1
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 54
    new-instance p0, Ljava/lang/String;

    const-string v2, "payload"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v1

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p0, v1, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 55
    const-string v1, "gpu-app"

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "type"

    invoke-virtual {v2, p0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_28
    .catchall {:try_start_1 .. :try_end_28} :catchall_29

    return p0

    .line 56
    :catchall_29
    move-exception p0

    .line 57
    return v0
.end method

.method private static release()V
    .registers 2

    .line 346
    :try_start_0
    sget-object v0, Ldev/flexy/controlcenter/OwegvGpu;->glass:Lcom/owegv/glass/gpu/GpuGlassView;

    if-eqz v0, :cond_9

    sget-object v0, Ldev/flexy/controlcenter/OwegvGpu;->glass:Lcom/owegv/glass/gpu/GpuGlassView;

    invoke-virtual {v0}, Lcom/owegv/glass/gpu/GpuGlassView;->release()V
    :try_end_9
    .catchall {:try_start_0 .. :try_end_9} :catchall_a

    .line 348
    :cond_9
    goto :goto_b

    .line 347
    :catchall_a
    move-exception v0

    .line 350
    :goto_b
    :try_start_b
    sget-object v0, Ldev/flexy/controlcenter/OwegvGpu;->parent:Landroid/view/ViewGroup;

    if-eqz v0, :cond_2d

    .line 351
    sget-object v0, Ldev/flexy/controlcenter/OwegvGpu;->box:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_1e

    sget-object v0, Ldev/flexy/controlcenter/OwegvGpu;->parent:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object v0

    sget-object v1, Ldev/flexy/controlcenter/OwegvGpu;->box:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroupOverlay;->remove(Landroid/view/View;)V

    .line 352
    :cond_1e
    sget-object v0, Ldev/flexy/controlcenter/OwegvGpu;->fg:Ldev/flexy/controlcenter/OwegvGpu$Fg;

    if-eqz v0, :cond_2d

    sget-object v0, Ldev/flexy/controlcenter/OwegvGpu;->parent:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object v0

    sget-object v1, Ldev/flexy/controlcenter/OwegvGpu;->fg:Ldev/flexy/controlcenter/OwegvGpu$Fg;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroupOverlay;->remove(Landroid/view/View;)V
    :try_end_2d
    .catchall {:try_start_b .. :try_end_2d} :catchall_2e

    .line 355
    :cond_2d
    goto :goto_2f

    .line 354
    :catchall_2e
    move-exception v0

    .line 356
    :goto_2f
    const/4 v0, 0x0

    sput-object v0, Ldev/flexy/controlcenter/OwegvGpu;->glass:Lcom/owegv/glass/gpu/GpuGlassView;

    .line 357
    sput-object v0, Ldev/flexy/controlcenter/OwegvGpu;->box:Landroid/widget/FrameLayout;

    .line 358
    sput-object v0, Ldev/flexy/controlcenter/OwegvGpu;->fg:Ldev/flexy/controlcenter/OwegvGpu$Fg;

    .line 359
    sput-object v0, Ldev/flexy/controlcenter/OwegvGpu;->parent:Landroid/view/ViewGroup;

    .line 360
    const/4 v0, 0x0

    sput-boolean v0, Ldev/flexy/controlcenter/OwegvGpu;->shown:Z

    .line 361
    return-void
.end method

.method private static show(Z)V
    .registers 2

    .line 338
    sput-boolean p0, Ldev/flexy/controlcenter/OwegvGpu;->shown:Z

    .line 339
    if-eqz p0, :cond_6

    const/4 p0, 0x0

    goto :goto_7

    :cond_6
    const/4 p0, 0x4

    .line 340
    :goto_7
    sget-object v0, Ldev/flexy/controlcenter/OwegvGpu;->box:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_10

    sget-object v0, Ldev/flexy/controlcenter/OwegvGpu;->box:Landroid/widget/FrameLayout;

    invoke-virtual {v0, p0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 341
    :cond_10
    sget-object v0, Ldev/flexy/controlcenter/OwegvGpu;->fg:Ldev/flexy/controlcenter/OwegvGpu$Fg;

    if-eqz v0, :cond_19

    sget-object v0, Ldev/flexy/controlcenter/OwegvGpu;->fg:Ldev/flexy/controlcenter/OwegvGpu$Fg;

    invoke-virtual {v0, p0}, Ldev/flexy/controlcenter/OwegvGpu$Fg;->setVisibility(I)V

    .line 342
    :cond_19
    return-void
.end method

.method static sync(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)V
    .registers 9

    .line 91
    const-string v0, "owegv_gpu_log"

    const-string v1, "error"

    const-string v2, "owegv_gpu_status"

    :try_start_6
    sget-object v3, Ldev/flexy/controlcenter/OwegvGpu;->assets:Landroid/content/res/AssetManager;

    if-nez v3, :cond_17

    .line 92
    const-string v3, "dev.flexy.controlcenter"

    const/4 v4, 0x2

    invoke-virtual {p0, v3, v4}, Landroid/content/Context;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v3

    sput-object v3, Ldev/flexy/controlcenter/OwegvGpu;->assets:Landroid/content/res/AssetManager;
    :try_end_17
    .catchall {:try_start_6 .. :try_end_17} :catchall_18

    .line 96
    :cond_17
    goto :goto_1e

    .line 94
    :catchall_18
    move-exception v3

    .line 95
    const-string v4, "owegv gpu assets"

    invoke-static {v4, v3}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 97
    :goto_1e
    sget-object v3, Ldev/flexy/controlcenter/OwegvGpu;->assets:Landroid/content/res/AssetManager;

    invoke-static {v3}, Ldev/flexy/controlcenter/OwegvGpu;->assetLicense(Landroid/content/res/AssetManager;)Ljava/lang/String;

    move-result-object v3

    .line 98
    if-nez v3, :cond_36

    if-eqz p1, :cond_36

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_36

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 99
    :cond_36
    const/4 p1, 0x0

    if-nez v3, :cond_48

    .line 100
    sget-object p0, Ldev/flexy/controlcenter/OwegvGpu;->loaded:Ljava/lang/String;

    if-eqz p0, :cond_47

    .line 101
    const/4 p0, 0x0

    sput-object p0, Ldev/flexy/controlcenter/OwegvGpu;->loaded:Ljava/lang/String;

    .line 102
    sput-boolean p1, Ldev/flexy/controlcenter/OwegvGpu;->ready:Z

    .line 104
    :try_start_42
    invoke-static {}, Lcom/owegv/glass/gpu/GpuGlass;->clearLicense()V
    :try_end_45
    .catchall {:try_start_42 .. :try_end_45} :catchall_46

    .line 106
    goto :goto_47

    .line 105
    :catchall_46
    move-exception p0

    .line 108
    :cond_47
    :goto_47
    return-void

    .line 110
    :cond_48
    sget-object v4, Ldev/flexy/controlcenter/OwegvGpu;->loaded:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_59

    if-eqz p2, :cond_59

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    if-lez p2, :cond_59

    return-void

    .line 111
    :cond_59
    sput-object v3, Ldev/flexy/controlcenter/OwegvGpu;->loaded:Ljava/lang/String;

    .line 113
    :try_start_5b
    invoke-static {p0, v3}, Lcom/owegv/glass/gpu/GpuGlass;->initialize(Landroid/content/Context;Ljava/lang/String;)V

    .line 114
    invoke-static {}, Lcom/owegv/glass/gpu/GpuGlass;->isReady()Z

    move-result p0

    .line 115
    sput-boolean p0, Ldev/flexy/controlcenter/OwegvGpu;->ready:Z

    .line 116
    if-eqz p0, :cond_69

    const-string p2, "ready"

    goto :goto_6a

    :cond_69
    move-object p2, v1

    :goto_6a
    invoke-virtual {p3, v2, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 117
    if-eqz p0, :cond_72

    const-string p0, ""

    goto :goto_74

    :cond_72
    const-string p0, "GpuGlass.isReady() == false"

    :goto_74
    invoke-virtual {p3, v0, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_77
    .catchall {:try_start_5b .. :try_end_77} :catchall_78

    .line 123
    goto :goto_8a

    .line 118
    :catchall_78
    move-exception p0

    .line 119
    sput-boolean p1, Ldev/flexy/controlcenter/OwegvGpu;->ready:Z

    .line 120
    const-string p1, "owegv gpu"

    invoke-static {p1, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 121
    invoke-virtual {p3, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 122
    invoke-static {p0}, Ldev/flexy/controlcenter/Owegv;->describe(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p3, v0, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 124
    :goto_8a
    return-void
.end method
