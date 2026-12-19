.class final Ldev/flexy/controlcenter/TileAnim;
.super Ljava/lang/Object;
.source "TileAnim.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/flexy/controlcenter/TileAnim$St;,
        Ldev/flexy/controlcenter/TileAnim$Deferred;
    }
.end annotation


# static fields
.field private static final BELL:I = 0x1

.field private static final BELL_INK_H:F = 28.67f

.field private static final BELL_NUDGE:[F

.field private static final BELL_RING:[F

.field private static final BG_OFF:[F

.field private static final BG_ON:[F

.field private static final DEFER_MS:J = 0x384L

.field private static final DM_BAND_FROM:F = 0.08f

.field private static final DM_BAND_S:F = 0.45f

.field private static final DM_PUSH:F = 0.1f

.field private static final DM_R:F = 16.3f

.field private static final DM_SPLIT:F = 0.84f

.field private static final DM_THIN:F = 0.08f

.field private static final DOT:Landroid/graphics/Paint;

.field private static final DOT_R:F = 6.0f

.field private static final GLYPH_OFF:[F

.field private static final GLYPH_S:F = 0.075f

.field private static final GROW:F = 0.152f

.field private static final INK:Landroid/graphics/RectF;

.field private static final LOCK:I = 0x2

.field private static final LOCK_B:F = 0.265f

.field private static final LOCK_INK_H:F = 32.59f

.field private static final LOCK_INK_W:F = 36.49f

.field private static final LOCK_L:F = -0.225f

.field private static final LOCK_R:F = 0.13999999f

.field private static final LOCK_T:F = -0.28f

.field private static final LOCK_TILT_OFF:[F

.field private static final LOCK_TILT_ON:[F

.field private static final MAIN:Landroid/os/Handler;

.field private static final MATRIX:Landroid/graphics/Matrix;

.field private static final OFF_DELAY:F = 0.095f

.field private static final OFF_S:F = 0.15f

.field private static final ON_DELAY:F = 0.03f

.field private static final ON_S:F = 0.17f

.field private static final PATH:Landroid/graphics/Path;

.field private static final PATH2:Landroid/graphics/Path;

.field private static final PATH3:Landroid/graphics/Path;

.field private static final PICTURE:Landroid/graphics/Picture;

.field private static final PLAIN:I = 0x0

.field private static final PRESS_GLOW:F = 0.5f

.field private static final PRESS_K:F

.field private static final PRESS_Z:F = 0.45f

.field private static final PULSE:[F

.field private static final PULSE_WHITE:F = 0.46f

.field private static final RECT:Landroid/graphics/RectF;

.field private static final RELEASE_K:F

.field private static final RELEASE_Z:F = 0.36f

.field private static final RING_ALPHA:[F

.field private static final RING_TINT:[F

.field private static final RING_TURN:[F

.field private static final ROT_A:D = 6.146594322240899

.field private static final ROT_S:F = 1.6f

.field private static final ROT_V0:D = -3.3333333333333335

.field private static final ROT_W:D = 6.829549246934333

.field private static final ROT_WD:D

.field private static final SLASH:Landroid/graphics/Paint;

.field private static final SLASH_AX:F = -0.449f

.field private static final SLASH_AY:F = -0.457f

.field private static final SLASH_BAND:F = 0.07f

.field private static final SLASH_BX:F = 0.449f

.field private static final SLASH_BY:F = 0.45700002f

.field private static final SLASH_CUT:F = 0.096f

.field private static final SLASH_DRAW:[F

.field private static final SLASH_INK_H:F = 28.67f

.field private static final SLASH_INK_W:F = 26.83f

.field private static final SLASH_R:F = 0.043f

.field private static final STATES:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Ldev/flexy/controlcenter/Module;",
            "Ldev/flexy/controlcenter/TileAnim$St;",
            ">;"
        }
    .end annotation
.end field

.field private static final WANT_NS:J = 0xb2d05e00L

.field private static lastView:Ldev/flexy/controlcenter/CCView;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 44
    const v0, 0x3e3851ec    # 0.18f

    invoke-static {v0}, Ldev/flexy/controlcenter/TileAnim;->stiffness(F)F

    move-result v0

    sput v0, Ldev/flexy/controlcenter/TileAnim;->PRESS_K:F

    .line 46
    const v0, 0x3ec7ae14    # 0.39f

    invoke-static {v0}, Ldev/flexy/controlcenter/TileAnim;->stiffness(F)F

    move-result v0

    sput v0, Ldev/flexy/controlcenter/TileAnim;->RELEASE_K:F

    .line 57
    const-wide v0, 0x3fc851eb851eb850L    # 0.18999999999999995

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    const-wide v2, 0x401b51755b98047eL    # 6.829549246934333

    mul-double/2addr v0, v2

    sput-wide v0, Ldev/flexy/controlcenter/TileAnim;->ROT_WD:D

    .line 62
    const/16 v0, 0x3c

    new-array v0, v0, [F

    fill-array-data v0, :array_f0

    sput-object v0, Ldev/flexy/controlcenter/TileAnim;->PULSE:[F

    .line 127
    const/16 v0, 0x4e

    new-array v0, v0, [F

    fill-array-data v0, :array_16c

    sput-object v0, Ldev/flexy/controlcenter/TileAnim;->BELL_RING:[F

    .line 128
    const/16 v0, 0x31

    new-array v0, v0, [F

    fill-array-data v0, :array_20c

    sput-object v0, Ldev/flexy/controlcenter/TileAnim;->BELL_NUDGE:[F

    .line 129
    const/16 v0, 0x9

    new-array v0, v0, [F

    fill-array-data v0, :array_272

    sput-object v0, Ldev/flexy/controlcenter/TileAnim;->SLASH_DRAW:[F

    .line 130
    const/16 v0, 0x9

    new-array v0, v0, [F

    fill-array-data v0, :array_288

    sput-object v0, Ldev/flexy/controlcenter/TileAnim;->BG_ON:[F

    .line 131
    const/16 v0, 0x26

    new-array v0, v0, [F

    fill-array-data v0, :array_29e

    sput-object v0, Ldev/flexy/controlcenter/TileAnim;->BG_OFF:[F

    .line 132
    const/4 v0, 0x7

    new-array v0, v0, [F

    fill-array-data v0, :array_2ee

    sput-object v0, Ldev/flexy/controlcenter/TileAnim;->GLYPH_OFF:[F

    .line 133
    const/16 v0, 0x21

    new-array v0, v0, [F

    fill-array-data v0, :array_300

    sput-object v0, Ldev/flexy/controlcenter/TileAnim;->LOCK_TILT_ON:[F

    .line 134
    const/16 v0, 0x1a

    new-array v0, v0, [F

    fill-array-data v0, :array_346

    sput-object v0, Ldev/flexy/controlcenter/TileAnim;->LOCK_TILT_OFF:[F

    .line 135
    const/16 v0, 0x4a

    new-array v0, v0, [F

    fill-array-data v0, :array_37e

    sput-object v0, Ldev/flexy/controlcenter/TileAnim;->RING_TURN:[F

    .line 136
    const/16 v0, 0x2a

    new-array v0, v0, [F

    fill-array-data v0, :array_416

    sput-object v0, Ldev/flexy/controlcenter/TileAnim;->RING_ALPHA:[F

    .line 137
    const/16 v0, 0x2a

    new-array v0, v0, [F

    fill-array-data v0, :array_46e

    sput-object v0, Ldev/flexy/controlcenter/TileAnim;->RING_TINT:[F

    .line 187
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/TileAnim;->STATES:Ljava/util/WeakHashMap;

    .line 188
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Ldev/flexy/controlcenter/TileAnim;->DOT:Landroid/graphics/Paint;

    .line 189
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/TileAnim;->PATH:Landroid/graphics/Path;

    .line 190
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/TileAnim;->PATH2:Landroid/graphics/Path;

    .line 191
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/TileAnim;->PATH3:Landroid/graphics/Path;

    .line 192
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/TileAnim;->MATRIX:Landroid/graphics/Matrix;

    .line 193
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/TileAnim;->RECT:Landroid/graphics/RectF;

    .line 194
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Ldev/flexy/controlcenter/TileAnim;->SLASH:Landroid/graphics/Paint;

    .line 195
    new-instance v0, Landroid/graphics/Picture;

    invoke-direct {v0}, Landroid/graphics/Picture;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/TileAnim;->PICTURE:Landroid/graphics/Picture;

    .line 196
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Ldev/flexy/controlcenter/TileAnim;->INK:Landroid/graphics/RectF;

    .line 199
    sget-object v0, Ldev/flexy/controlcenter/TileAnim;->SLASH:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 200
    sget-object v0, Ldev/flexy/controlcenter/TileAnim;->SLASH:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 202
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Ldev/flexy/controlcenter/TileAnim;->MAIN:Landroid/os/Handler;

    return-void

    nop

    :array_f0
    .array-data 4
        0x3c03126f    # 0.008f
        0x3c03126f    # 0.008f
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3bc49ba6    # 0.006f
        0x3bc49ba6    # 0.006f
        0x3bc49ba6    # 0.006f
        0x3c1374bc    # 0.009f
        0x3cbc6a7f    # 0.023f
        0x3c83126f    # 0.016f
        0x3cd4fdf4    # 0.026f
        0x3d1ba5e3    # 0.038f
        0x3d3851ec    # 0.045f
        0x3d75c28f    # 0.06f
        0x3d8d4fdf    # 0.069f
        0x3d9fbe77    # 0.078f
        0x3da9fbe7    # 0.083f
        0x3dc49ba6    # 0.096f
        0x3ddd2f1b    # 0.108f
        0x3e000000    # 0.125f
        0x3e1374bc    # 0.144f
        0x3e24dd2f    # 0.161f
        0x3e333333    # 0.175f
        0x3e49ba5e    # 0.197f
        0x3e6353f8    # 0.222f
        0x3e8624dd    # 0.262f
        0x3e970a3d    # 0.295f
        0x3ead9168    # 0.339f
        0x3ec41893    # 0.383f
        0x3ed60419    # 0.418f
        0x3ef2b021    # 0.474f
        0x3f0a7efa    # 0.541f
        0x3f1df3b6    # 0.617f
        0x3f347ae1    # 0.705f
        0x3f456042    # 0.771f
        0x3f5645a2    # 0.837f
        0x3f5f3b64    # 0.872f
        0x3f67ef9e    # 0.906f
        0x3f70624e    # 0.939f
        0x3f791687    # 0.973f
        0x3f791687    # 0.973f
        0x3f7df3b6    # 0.992f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f7e76c9    # 0.994f
        0x3f4b851f    # 0.795f
        0x3f24dd2f    # 0.644f
        0x3f122d0e    # 0.571f
        0x3ebced91    # 0.369f
        0x3e970a3d    # 0.295f
        0x3e6c8b44    # 0.231f
        0x3e23d70a    # 0.16f
        0x3dc6a7f0    # 0.097f
        0x3d8f5c29    # 0.07f
        0x3d1fbe77    # 0.039f
    .end array-data

    :array_16c
    .array-data 4
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x4084cccd    # 4.15f
        0x4100f5c3    # 8.06f
        0x41387ae1    # 11.53f
        0x416547ae    # 14.33f
        0x4182a3d7    # 16.33f
        0x418b5c29    # 17.42f
        0x41840000    # 16.5f
        0x41400000    # 12.0f
        0x40600000    # 3.5f
        -0x3f380000    # -6.25f
        -0x3e900000    # -15.0f
        -0x3e580000    # -21.0f
        -0x3e480000    # -23.0f
        -0x3e560000    # -21.25f
        -0x3e7c0000    # -16.5f
        -0x3ee80000    # -9.5f
        -0x40200000    # -1.75f
        0x40980000    # 4.75f
        0x410c0000    # 8.75f
        0x41200000    # 10.0f
        0x410c0000    # 8.75f
        0x40b80000    # 5.75f
        0x3fe00000    # 1.75f
        -0x3fe00000    # -2.5f
        -0x3f400000    # -6.0f
        -0x3f080000    # -7.75f
        -0x3f080000    # -7.75f
        -0x3f300000    # -6.5f
        -0x3f780000    # -4.25f
        -0x40600000    # -1.25f
        0x3fe00000    # 1.75f
        0x40800000    # 4.0f
        0x40a00000    # 5.0f
        0x40980000    # 4.75f
        0x40600000    # 3.5f
        0x3fc00000    # 1.5f
        -0x41000000    # -0.5f
        -0x3ff00000    # -2.25f
        -0x3fb00000    # -3.25f
        -0x3f900000    # -3.75f
        -0x3fa00000    # -3.5f
        -0x3fe00000    # -2.5f
        -0x40800000    # -1.0f
        0x3f000000    # 0.5f
        0x3fa00000    # 1.25f
        0x40000000    # 2.0f
        0x40200000    # 2.5f
        0x40000000    # 2.0f
        0x3fc00000    # 1.5f
        0x3f800000    # 1.0f
        0x0
        -0x40c00000    # -0.75f
        -0x40600000    # -1.25f
        -0x40400000    # -1.5f
        -0x40400000    # -1.5f
        -0x40800000    # -1.0f
        -0x41000000    # -0.5f
        -0x41800000    # -0.25f
        0x3e800000    # 0.25f
        0x3f000000    # 0.5f
        0x3f400000    # 0.75f
        0x3f800000    # 1.0f
        0x3f400000    # 0.75f
        0x3f000000    # 0.5f
        0x3f000000    # 0.5f
        0x0
        -0x41000000    # -0.5f
        -0x41800000    # -0.25f
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_20c
    .array-data 4
        0x0
        -0x4059999a    # -1.3f
        -0x3fc51eb8    # -2.92f
        -0x3f59999a    # -5.2f
        -0x3f01999a    # -7.95f
        -0x3edb3333    # -10.3f
        -0x3ec2e148    # -11.82f
        -0x3eb6147b    # -12.62f
        -0x3eb451ec    # -12.73f
        -0x3ebccccd    # -12.2f
        -0x3ecc0000    # -11.25f
        -0x3ee1999a    # -9.9f
        -0x3efdeb85    # -8.13f
        -0x3f370a3d    # -6.28f
        -0x3f6f0a3d    # -4.53f
        -0x3fcccccd    # -2.8f
        -0x40666666    # -1.2f
        0x3e8a3d71    # 0.27f
        0x3fc8f5c3    # 1.57f
        0x40200000    # 2.5f
        0x40451eb8    # 3.08f
        0x405ccccd    # 3.45f
        0x4068f5c3    # 3.64f
        0x406b851f    # 3.68f
        0x40633333    # 3.55f
        0x4051eb85    # 3.28f
        0x4038f5c3    # 2.89f
        0x401ccccd    # 2.45f
        0x4005c28f    # 2.09f
        0x3fe3d70a    # 1.78f
        0x3fb0a3d7    # 1.38f
        0x3f666666    # 0.9f
        0x3ed1eb85    # 0.41f
        0x3ca3d70a    # 0.02f
        -0x41947ae1    # -0.23f
        -0x4147ae14    # -0.36f
        -0x41333333    # -0.4f
        -0x41333333    # -0.4f
        -0x41333333    # -0.4f
        -0x41333333    # -0.4f
        -0x41333333    # -0.4f
        -0x41333333    # -0.4f
        -0x41333333    # -0.4f
        -0x41333333    # -0.4f
        -0x41333333    # -0.4f
        -0x413851ec    # -0.39f
        -0x415c28f6    # -0.32f
        -0x41d1eb85    # -0.17f
        0x0
    .end array-data

    :array_272
    .array-data 4
        0x0
        0x0
        0x3d7df3b6    # 0.062f
        0x3e3020c5    # 0.172f
        0x3e926e98    # 0.286f
        0x3ed4fdf4    # 0.416f
        0x3f10624e    # 0.564f
        0x3f4ac083    # 0.792f
        0x3f800000    # 1.0f
    .end array-data

    :array_288
    .array-data 4
        0x0
        0x3de56042    # 0.112f
        0x3e6353f8    # 0.222f
        0x3ea9fbe7    # 0.332f
        0x3ee66666    # 0.45f
        0x3f189375    # 0.596f
        0x3f3b645a    # 0.732f
        0x3f6353f8    # 0.888f
        0x3f800000    # 1.0f
    .end array-data

    :array_29e
    .array-data 4
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3e8ccccd    # 0.275f
        0x3efae148    # 0.49f
        0x3f266666    # 0.65f
        0x3f43d70a    # 0.765f
        0x3f57ced9    # 0.843f
        0x3f651eb8    # 0.895f
        0x3f6c49ba    # 0.923f
        0x3f6f5c29    # 0.935f
        0x3f71eb85    # 0.945f
        0x3f747ae1    # 0.955f
        0x3f7645a2    # 0.962f
        0x3f77ced9    # 0.968f
        0x3f78d4fe    # 0.972f
        0x3f7a5e35    # 0.978f
        0x3f7b22d1    # 0.981f
        0x3f7be76d    # 0.984f
        0x3f7c6a7f    # 0.986f
        0x3f7d2f1b    # 0.989f
        0x3f7db22d    # 0.991f
        0x3f7df3b6    # 0.992f
        0x3f7e353f    # 0.993f
        0x3f7e76c9    # 0.994f
        0x3f7eb852    # 0.995f
        0x3f7ef9db    # 0.996f
        0x3f7f7cee    # 0.998f
        0x3f7fbe77    # 0.999f
        0x3f800000    # 1.0f
    .end array-data

    :array_2ee
    .array-data 4
        0x0
        0x3e87ae14    # 0.265f
        0x3ea147ae    # 0.315f
        0x3efae148    # 0.49f
        0x3f483127    # 0.782f
        0x3f78d4fe    # 0.972f
        0x3f800000    # 1.0f
    .end array-data

    :array_300
    .array-data 4
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3f28f5c3    # 0.66f
        0x401f5c29    # 2.49f
        0x4089eb85    # 4.31f
        0x40ab3333    # 5.35f
        0x40c1eb85    # 6.06f
        0x40d3851f    # 6.61f
        0x40dd1eb8    # 6.91f
        0x40deb852    # 6.96f
        0x40d70a3d    # 6.72f
        0x40c4cccd    # 6.15f
        0x40ae147b    # 5.44f
        0x409b3333    # 4.85f
        0x408b3333    # 4.35f
        0x4078f5c3    # 3.89f
        0x4060a3d7    # 3.51f
        0x4043d70a    # 3.06f
        0x401c28f6    # 2.44f
        0x3feccccd    # 1.85f
        0x3fb1eb85    # 1.39f
        0x3f866666    # 1.05f
        0x3f4a3d71    # 0.79f
        0x3f0ccccd    # 0.55f
        0x3ec7ae14    # 0.39f
        0x3e9eb852    # 0.31f
        0x3e570a3d    # 0.21f
        0x3de147ae    # 0.11f
        0x0
    .end array-data

    :array_346
    .array-data 4
        0x0
        -0x4128f5c3    # -0.42f
        -0x40ab851f    # -0.83f
        -0x40600000    # -1.25f
        -0x402a3d71    # -1.67f
        -0x3ffae148    # -2.08f
        -0x3fe66666    # -2.4f
        -0x3fe00000    # -2.5f
        -0x3fe00000    # -2.5f
        -0x3fe00000    # -2.5f
        -0x3fe00000    # -2.5f
        -0x3fe00000    # -2.5f
        -0x3fe00000    # -2.5f
        -0x3fe00000    # -2.5f
        -0x3fe00000    # -2.5f
        -0x3fe00000    # -2.5f
        -0x3fe3d70a    # -2.44f
        -0x3ff00000    # -2.25f
        -0x40000000    # -2.0f
        -0x4027ae14    # -1.69f
        -0x40600000    # -1.25f
        -0x40b33333    # -0.8f
        -0x410a3d71    # -0.48f
        -0x41666666    # -0.3f
        -0x41f0a3d7    # -0.14f
        0x0
    .end array-data

    :array_37e
    .array-data 4
        0x0
        0x3f19999a    # 0.6f
        0x40533333    # 3.3f
        0x411ccccd    # 9.8f
        0x41a0cccd    # 20.1f
        0x42020000    # 32.5f
        0x42360000    # 45.5f
        0x426a0000    # 58.5f
        0x428f0000    # 71.5f
        0x42a90000    # 84.5f
        0x42c30000    # 97.5f
        0x42dc6666    # 110.2f
        0x42f4999a    # 122.3f
        0x4306cccd    # 134.8f
        0x43140000    # 148.0f
        0x43216666    # 161.4f
        0x432e6666    # 174.4f
        0x433ae666    # 186.9f
        0x4346cccd    # 198.8f
        0x4351cccd    # 209.8f
        0x435c0000    # 220.0f
        0x43660000    # 230.0f
        0x43700000    # 240.0f
        0x4379cccd    # 249.8f
        0x43814ccd    # 258.6f
        0x43854000    # 266.5f
        0x43890000    # 274.0f
        0x438c999a    # 281.2f
        0x438ff333    # 287.9f
        0x43930000    # 294.0f
        0x4395e666    # 299.8f
        0x43987333    # 304.9f
        0x439acccd    # 309.6f
        0x439d199a    # 314.2f
        0x439f3333    # 318.4f
        0x43a10000    # 322.0f
        0x43a2c000    # 325.5f
        0x43a47333    # 328.9f
        0x43a5f333    # 331.9f
        0x43a74000    # 334.5f
        0x43a86666    # 336.8f
        0x43a96666    # 338.8f
        0x43aa6666    # 340.8f
        0x43ab4ccd    # 342.6f
        0x43ac199a    # 344.2f
        0x43acd99a    # 345.7f
        0x43ad8000    # 347.0f
        0x43ae199a    # 348.2f
        0x43aeb333    # 349.4f
        0x43af4000    # 350.5f
        0x43afc000    # 351.5f
        0x43b03333    # 352.4f
        0x43b08ccd    # 353.1f
        0x43b0d99a    # 353.7f
        0x43b13333    # 354.4f
        0x43b18ccd    # 355.1f
        0x43b20000    # 356.0f
        0x43b24000    # 356.5f
        0x43b27333    # 356.9f
        0x43b28ccd    # 357.1f
        0x43b2b333    # 357.4f
        0x43b2cccd    # 357.6f
        0x43b2f333    # 357.9f
        0x43b30ccd    # 358.1f
        0x43b3199a    # 358.2f
        0x43b33333    # 358.4f
        0x43b34ccd    # 358.6f
        0x43b36666    # 358.8f
        0x43b37333    # 358.9f
        0x43b38ccd    # 359.1f
        0x43b3b333    # 359.4f
        0x43b3cccd    # 359.6f
        0x43b3e666    # 359.8f
        0x43b40000    # 360.0f
    .end array-data

    :array_416
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f7eb852    # 0.995f
        0x3f7c28f6    # 0.985f
        0x3f63d70a    # 0.89f
        0x3f3c28f6    # 0.735f
        0x3f2147ae    # 0.63f
        0x3f10a3d7    # 0.565f
        0x3f051eb8    # 0.52f
        0x3efae148    # 0.49f
        0x3ef0a3d7    # 0.47f
        0x3ee66666    # 0.45f
        0x3edd2f1b    # 0.432f
        0x3ed58106    # 0.417f
        0x3ed0624e    # 0.407f
        0x3ece5604    # 0.403f
        0x3ecb4396    # 0.397f
        0x3ec83127    # 0.391f
        0x3ec51eb8    # 0.385f
        0x3ec20c4a    # 0.379f
        0x3ebf7cee    # 0.374f
        0x3ebdf3b6    # 0.371f
        0x3ebc6a7f    # 0.368f
        0x3ebae148    # 0.365f
        0x3eba5e35    # 0.364f
        0x3eb9db23    # 0.363f
        0x3eb95810    # 0.362f
        0x3eb851ec    # 0.36f
        0x3eb7ced9    # 0.359f
        0x3eb74bc7    # 0.358f
        0x3eb6c8b4    # 0.357f
        0x3eb645a2    # 0.356f
        0x3eb5c28f    # 0.355f
    .end array-data

    :array_46e
    .array-data 4
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3db851ec    # 0.09f
        0x3e7ae148    # 0.245f
        0x3ea3d70a    # 0.32f
        0x3ea66666    # 0.325f
        0x3e9eb852    # 0.31f
        0x3e8ccccd    # 0.275f
        0x3e6147ae    # 0.22f
        0x3e3d70a4    # 0.185f
        0x3e2b020c    # 0.167f
        0x3e126e98    # 0.143f
        0x3df9db23    # 0.122f
        0x3ddd2f1b    # 0.108f
        0x3dc28f5c    # 0.095f
        0x3dae147b    # 0.085f
        0x3d9ba5e3    # 0.076f
        0x3d8d4fdf    # 0.069f
        0x3d79db23    # 0.061f
        0x3d5d2f1b    # 0.054f
        0x3d4ccccd    # 0.05f
        0x3d4ccccd    # 0.05f
        0x3d4ccccd    # 0.05f
        0x3d408312    # 0.047f
        0x3d2c0831    # 0.042f
        0x3d1374bc    # 0.036f
        0x3cfdf3b6    # 0.031f
        0x3ccccccd    # 0.025f
        0x3c9ba5e3    # 0.019f
        0x3c656042    # 0.014f
        0x3c03126f    # 0.008f
        0x3b449ba6    # 0.003f
        0x0
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .line 205
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 206
    return-void
.end method

.method static synthetic access$000()Ljava/util/WeakHashMap;
    .registers 1

    .line 42
    sget-object v0, Ldev/flexy/controlcenter/TileAnim;->STATES:Ljava/util/WeakHashMap;

    return-object v0
.end method

.method static synthetic access$100()J
    .registers 2

    .line 42
    invoke-static {}, Ldev/flexy/controlcenter/TileAnim;->now()J

    move-result-wide v0

    return-wide v0
.end method

.method private static bandBump(F)F
    .registers 5

    .line 567
    const v0, 0x3da3d70a    # 0.08f

    sub-float/2addr p0, v0

    const v0, 0x3ee66666    # 0.45f

    div-float/2addr p0, v0

    .line 568
    const/4 v0, 0x0

    cmpg-float v1, p0, v0

    if-lez v1, :cond_22

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v1, p0, v1

    if-ltz v1, :cond_14

    goto :goto_22

    .line 571
    :cond_14
    const-wide v0, 0x400921fb54442d18L    # Math.PI

    float-to-double v2, p0

    mul-double/2addr v2, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    double-to-float p0, v0

    .line 572
    mul-float/2addr p0, p0

    return p0

    .line 569
    :cond_22
    :goto_22
    return v0
.end method

.method private static bell(Landroid/graphics/Canvas;FFFIFFLdev/flexy/controlcenter/ToggleModule;)V
    .registers 22

    .line 605
    move-object v7, p0

    move v6, p1

    move/from16 v8, p4

    move/from16 v9, p5

    move-object/from16 v0, p7

    sget-object v1, Ldev/flexy/controlcenter/TileAnim;->STATES:Ljava/util/WeakHashMap;

    invoke-virtual {v1, v0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/flexy/controlcenter/TileAnim$St;

    .line 606
    invoke-static {v1}, Ldev/flexy/controlcenter/TileAnim;->frames(Ldev/flexy/controlcenter/TileAnim$St;)F

    move-result v10

    .line 607
    const/4 v2, 0x0

    cmpg-float v3, v10, v2

    if-gez v3, :cond_2d

    .line 608
    const-string v1, "bell"

    const-string v2, "bell.slash"

    move-object v0, p0

    move v3, p1

    move/from16 v4, p2

    move/from16 v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    move/from16 v8, p6

    invoke-static/range {v0 .. v8}, Ldev/flexy/controlcenter/TileAnim;->crossfade(Landroid/graphics/Canvas;Ljava/lang/String;Ljava/lang/String;FFFIFF)V

    .line 609
    return-void

    .line 611
    :cond_2d
    const v3, 0x41e55c29    # 28.67f

    mul-float v3, v3, p3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    sub-float v11, p2, v3

    .line 612
    invoke-virtual {p0}, Landroid/graphics/Canvas;->save()I

    move-result v12

    .line 613
    iget-boolean v1, v1, Ldev/flexy/controlcenter/TileAnim$St;->on:Z

    const/high16 v13, 0x3f800000    # 1.0f

    if-eqz v1, :cond_b0

    .line 614
    sget-object v1, Ldev/flexy/controlcenter/TileAnim;->BELL_NUDGE:[F

    invoke-static {v1, v10}, Ldev/flexy/controlcenter/TileAnim;->tab([FF)F

    move-result v1

    invoke-virtual {p0, v1, p1, v11}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 615
    invoke-static/range {p4 .. p5}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v5

    .line 616
    const v1, 0x3fb9999a    # 1.45f

    cmpg-float v1, v10, v1

    if-gez v1, :cond_58

    const/high16 v1, -0x40800000    # -1.0f

    goto :goto_5e

    :cond_58
    sget-object v1, Ldev/flexy/controlcenter/TileAnim;->SLASH_DRAW:[F

    invoke-static {v1, v10}, Ldev/flexy/controlcenter/TileAnim;->tab([FF)F

    move-result v1

    :goto_5e
    move v8, v1

    .line 617
    cmpg-float v1, v8, v2

    if-gez v1, :cond_6f

    .line 618
    const-string v1, "bell"

    move-object v0, p0

    move v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    invoke-static/range {v0 .. v5}, Ldev/flexy/controlcenter/Glyphs;->drawControl(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    goto :goto_af

    .line 619
    :cond_6f
    cmpl-float v1, v8, v13

    if-ltz v1, :cond_7f

    .line 620
    const-string v1, "bell.slash"

    move-object v0, p0

    move v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    invoke-static/range {v0 .. v5}, Ldev/flexy/controlcenter/Glyphs;->drawControl(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    goto :goto_af

    .line 623
    :cond_7f
    const v1, 0x3fe66666    # 1.8f

    sub-float/2addr v10, v1

    const v1, 0x3dcccccd    # 0.1f

    mul-float/2addr v10, v1

    const v1, 0x3f4a3d71    # 0.79f

    sub-float/2addr v1, v10

    invoke-static {v1}, Ldev/flexy/controlcenter/TileAnim;->clamp(F)F

    move-result v1

    .line 624
    invoke-virtual {v0, v13}, Ldev/flexy/controlcenter/ToggleModule;->glyphColor(F)I

    move-result v0

    const v2, 0x3e947ae1    # 0.29f

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    const/4 v2, -0x1

    invoke-static {v2, v0, v1}, Ldev/flexy/controlcenter/Style;->mix(IIF)I

    move-result v0

    invoke-static {v0, v9}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v9

    .line 625
    move-object v0, p0

    move v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move v4, v5

    move v5, v9

    move v6, v8

    invoke-static/range {v0 .. v6}, Ldev/flexy/controlcenter/TileAnim;->slashIn(Landroid/graphics/Canvas;FFFIIF)V

    .line 627
    :goto_af
    goto :goto_e1

    .line 628
    :cond_b0
    cmpl-float v0, p6, v2

    if-lez v0, :cond_c5

    .line 629
    mul-float v0, v9, p6

    invoke-static {v8, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v5

    const-string v1, "bell.slash"

    move-object v0, p0

    move v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    invoke-static/range {v0 .. v5}, Ldev/flexy/controlcenter/Glyphs;->drawControl(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 631
    :cond_c5
    sget-object v0, Ldev/flexy/controlcenter/TileAnim;->BELL_RING:[F

    invoke-static {v0, v10}, Ldev/flexy/controlcenter/TileAnim;->tab([FF)F

    move-result v0

    invoke-virtual {p0, v0, p1, v11}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 632
    sub-float v13, v13, p6

    mul-float v0, v9, v13

    invoke-static {v8, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v5

    const-string v1, "bell"

    move-object v0, p0

    move v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    invoke-static/range {v0 .. v5}, Ldev/flexy/controlcenter/Glyphs;->drawControl(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 634
    :goto_e1
    invoke-virtual {p0, v12}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 635
    return-void
.end method

.method static bg(Ldev/flexy/controlcenter/ToggleModule;)F
    .registers 2

    .line 451
    sget-boolean v0, Ldev/flexy/controlcenter/Motion;->legacy:Z

    if-eqz v0, :cond_7

    .line 452
    iget p0, p0, Ldev/flexy/controlcenter/ToggleModule;->stateT:F

    return p0

    .line 454
    :cond_7
    sget-object v0, Ldev/flexy/controlcenter/TileAnim;->STATES:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/TileAnim$St;

    .line 455
    if-nez v0, :cond_14

    iget p0, p0, Ldev/flexy/controlcenter/ToggleModule;->stateT:F

    goto :goto_16

    :cond_14
    iget p0, v0, Ldev/flexy/controlcenter/TileAnim$St;->bg:F

    :goto_16
    return p0
.end method

.method private static caption(Ldev/flexy/controlcenter/ToggleModule;Z)Ljava/lang/String;
    .registers 5

    .line 442
    invoke-virtual {p0}, Ldev/flexy/controlcenter/ToggleModule;->title()Ljava/lang/String;

    move-result-object p0

    .line 443
    if-nez p0, :cond_8

    .line 444
    const-string p0, ""

    .line 446
    :cond_8
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-eqz p1, :cond_1c

    const-string v2, "\u0432\u043a\u043b."

    goto :goto_1e

    :cond_1c
    const-string v2, "\u0432\u044b\u043a\u043b."

    :goto_1e
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    if-eqz p1, :cond_38

    const-string p1, "On"

    goto :goto_3a

    :cond_38
    const-string p1, "Off"

    :goto_3a
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Ldev/flexy/controlcenter/Lang;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static clamp(F)F
    .registers 3

    .line 855
    const/4 v0, 0x0

    cmpg-float v1, p0, v0

    if-gez v1, :cond_7

    :goto_5
    move p0, v0

    goto :goto_e

    :cond_7
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v1, p0, v0

    if-lez v1, :cond_e

    goto :goto_5

    :cond_e
    :goto_e
    return p0
.end method

.method private static crossfade(Landroid/graphics/Canvas;Ljava/lang/String;Ljava/lang/String;FFFIFF)V
    .registers 23

    .line 578
    move/from16 v0, p6

    if-nez p1, :cond_7

    move-object/from16 v2, p2

    goto :goto_8

    :cond_7
    move-object v2, p1

    .line 579
    :goto_8
    if-nez p2, :cond_c

    move-object v7, v2

    goto :goto_e

    :cond_c
    move-object/from16 v7, p2

    .line 580
    :goto_e
    if-nez v7, :cond_11

    .line 581
    return-void

    .line 583
    :cond_11
    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_47

    const/4 v1, 0x0

    cmpg-float v1, p8, v1

    if-lez v1, :cond_47

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v3, p8, v1

    if-ltz v3, :cond_23

    goto :goto_47

    .line 587
    :cond_23
    sub-float v1, v1, p8

    mul-float v1, v1, p7

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v6

    move-object v1, p0

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    invoke-static/range {v1 .. v6}, Ldev/flexy/controlcenter/Glyphs;->drawControl(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 588
    mul-float v1, p7, p8

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v8

    move-object v3, p0

    move-object v4, v7

    move/from16 v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    invoke-static/range {v3 .. v8}, Ldev/flexy/controlcenter/Glyphs;->drawControl(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 589
    return-void

    .line 584
    :cond_47
    :goto_47
    const/high16 v1, 0x3f000000    # 0.5f

    cmpl-float v1, p8, v1

    if-ltz v1, :cond_4f

    move-object v9, v7

    goto :goto_50

    :cond_4f
    move-object v9, v2

    :goto_50
    invoke-static/range {p6 .. p7}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v13

    move-object v8, p0

    move/from16 v10, p3

    move/from16 v11, p4

    move/from16 v12, p5

    invoke-static/range {v8 .. v13}, Ldev/flexy/controlcenter/Glyphs;->drawControl(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 585
    return-void
.end method

.method private static darkMode(Landroid/graphics/Canvas;Ljava/lang/String;FFFILdev/flexy/controlcenter/ToggleModule;)V
    .registers 22

    .line 521
    move-object v0, p0

    move/from16 v1, p2

    move/from16 v2, p3

    sget-object v3, Ldev/flexy/controlcenter/TileAnim;->STATES:Ljava/util/WeakHashMap;

    move-object/from16 v4, p6

    invoke-virtual {v3, v4}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldev/flexy/controlcenter/TileAnim$St;

    .line 522
    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    if-nez v3, :cond_1e

    invoke-virtual/range {p6 .. p6}, Ldev/flexy/controlcenter/ToggleModule;->active()Z

    move-result v4

    if-eqz v4, :cond_1c

    move v4, v5

    goto :goto_20

    :cond_1c
    move v4, v6

    goto :goto_20

    :cond_1e
    iget v4, v3, Ldev/flexy/controlcenter/TileAnim$St;->rot:F

    .line 523
    :goto_20
    if-eqz v3, :cond_38

    iget-wide v7, v3, Ldev/flexy/controlcenter/TileAnim$St;->flipNs:J

    const-wide/16 v9, 0x0

    cmp-long v7, v7, v9

    if-nez v7, :cond_2b

    goto :goto_38

    :cond_2b
    invoke-static {}, Ldev/flexy/controlcenter/TileAnim;->now()J

    move-result-wide v7

    iget-wide v9, v3, Ldev/flexy/controlcenter/TileAnim$St;->flipNs:J

    sub-long/2addr v7, v9

    long-to-float v3, v7

    const v7, 0x4e6e6b28    # 1.0E9f

    div-float/2addr v3, v7

    goto :goto_3a

    :cond_38
    :goto_38
    const/high16 v3, -0x40800000    # -1.0f

    .line 524
    :goto_3a
    const/high16 v7, 0x43340000    # 180.0f

    mul-float/2addr v4, v7

    .line 525
    cmpg-float v7, v3, v6

    if-gez v7, :cond_42

    goto :goto_46

    :cond_42
    invoke-static {v3}, Ldev/flexy/controlcenter/TileAnim;->bandBump(F)F

    move-result v6

    .line 526
    :goto_46
    invoke-virtual {p0}, Landroid/graphics/Canvas;->save()I

    move-result v3

    .line 527
    const v7, 0x3b03126f    # 0.002f

    cmpg-float v7, v6, v7

    if-gez v7, :cond_5b

    .line 528
    invoke-virtual {p0, v4, v1, v2}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 529
    invoke-static/range {p0 .. p5}, Ldev/flexy/controlcenter/Glyphs;->drawControl(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 530
    invoke-virtual {p0, v3}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 531
    return-void

    .line 533
    :cond_5b
    const v7, 0x41826666    # 16.3f

    mul-float v7, v7, p4

    .line 534
    const v8, 0x3f570a3d    # 0.84f

    mul-float v9, v7, v8

    .line 535
    sget-object v10, Ldev/flexy/controlcenter/TileAnim;->PATH:Landroid/graphics/Path;

    .line 537
    invoke-virtual {v10}, Landroid/graphics/Path;->rewind()V

    .line 538
    sget-object v11, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v10, v1, v2, v9, v11}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 539
    invoke-virtual {p0, v10}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 540
    invoke-virtual {p0, v4, v1, v2}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 541
    invoke-static/range {p0 .. p5}, Ldev/flexy/controlcenter/Glyphs;->drawControl(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 542
    invoke-virtual {p0, v3}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 544
    const v3, 0x3dcccccd    # 0.1f

    mul-float/2addr v3, v6

    add-float/2addr v3, v5

    .line 545
    invoke-virtual {p0}, Landroid/graphics/Canvas;->save()I

    move-result v5

    .line 546
    invoke-virtual {p0, v4, v1, v2}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 547
    const/high16 v11, 0x40000000    # 2.0f

    mul-float/2addr v11, v7

    sub-float v12, v2, v11

    add-float v13, v1, v11

    add-float v14, v2, v11

    invoke-virtual {p0, v1, v12, v13, v14}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 548
    invoke-virtual {v10}, Landroid/graphics/Path;->rewind()V

    .line 549
    mul-float/2addr v9, v3

    sget-object v13, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v10, v1, v2, v9, v13}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 550
    invoke-virtual {p0, v10}, Landroid/graphics/Canvas;->clipOutPath(Landroid/graphics/Path;)Z

    .line 551
    invoke-virtual {p0, v3, v3, v1, v2}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 552
    invoke-static/range {p0 .. p5}, Ldev/flexy/controlcenter/Glyphs;->drawControl(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 553
    invoke-virtual {p0, v5}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 555
    invoke-virtual {p0}, Landroid/graphics/Canvas;->save()I

    move-result v3

    .line 556
    invoke-virtual {p0, v4, v1, v2}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 557
    sub-float v4, v1, v11

    invoke-virtual {p0, v4, v12, v1, v14}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 558
    invoke-virtual {v10}, Landroid/graphics/Path;->rewind()V

    .line 559
    const v4, 0x3da3d70a    # 0.08f

    mul-float/2addr v6, v4

    add-float/2addr v6, v8

    mul-float/2addr v7, v6

    sget-object v4, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v10, v1, v2, v7, v4}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 560
    invoke-virtual {p0, v10}, Landroid/graphics/Canvas;->clipOutPath(Landroid/graphics/Path;)Z

    .line 561
    invoke-static/range {p0 .. p5}, Ldev/flexy/controlcenter/Glyphs;->drawControl(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 562
    invoke-virtual {p0, v3}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 563
    return-void
.end method

.method static defer(Ldev/flexy/controlcenter/ToggleModule;Ldev/flexy/controlcenter/CCView;Ljava/lang/String;)Z
    .registers 9

    .line 302
    const/4 v0, 0x0

    :try_start_1
    sget-boolean v1, Ldev/flexy/controlcenter/Motion;->legacy:Z

    if-nez v1, :cond_3c

    const-string v1, "darkmode"

    iget-object v2, p0, Ldev/flexy/controlcenter/ToggleModule;->glyphOff:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3c

    iget-object v1, p0, Ldev/flexy/controlcenter/ToggleModule;->tap:Ldev/flexy/controlcenter/Fn$ModuleAction;

    if-nez v1, :cond_14

    goto :goto_3c

    .line 305
    :cond_14
    invoke-static {p0}, Ldev/flexy/controlcenter/TileAnim;->st(Ldev/flexy/controlcenter/Module;)Ldev/flexy/controlcenter/TileAnim$St;

    move-result-object v1

    .line 306
    iget-object v2, v1, Ldev/flexy/controlcenter/TileAnim$St;->pending:Ldev/flexy/controlcenter/TileAnim$Deferred;

    const/4 v3, 0x1

    if-eqz v2, :cond_28

    .line 307
    sget-object p0, Ldev/flexy/controlcenter/TileAnim;->MAIN:Landroid/os/Handler;

    iget-object p1, v1, Ldev/flexy/controlcenter/TileAnim$St;->pending:Ldev/flexy/controlcenter/TileAnim$Deferred;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 308
    const/4 p0, 0x0

    iput-object p0, v1, Ldev/flexy/controlcenter/TileAnim$St;->pending:Ldev/flexy/controlcenter/TileAnim$Deferred;

    .line 309
    return v3

    .line 311
    :cond_28
    new-instance v2, Ldev/flexy/controlcenter/TileAnim$Deferred;

    iget-object v4, p0, Ldev/flexy/controlcenter/ToggleModule;->tap:Ldev/flexy/controlcenter/Fn$ModuleAction;

    invoke-direct {v2, p0, p1, p2, v4}, Ldev/flexy/controlcenter/TileAnim$Deferred;-><init>(Ldev/flexy/controlcenter/ToggleModule;Ldev/flexy/controlcenter/CCView;Ljava/lang/String;Ldev/flexy/controlcenter/Fn$ModuleAction;)V

    .line 312
    iput-object v2, v1, Ldev/flexy/controlcenter/TileAnim$St;->pending:Ldev/flexy/controlcenter/TileAnim$Deferred;

    .line 314
    sget-object p0, Ldev/flexy/controlcenter/TileAnim;->MAIN:Landroid/os/Handler;

    const-wide/16 v4, 0x384

    invoke-virtual {p0, v2, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 315
    invoke-virtual {p1}, Ldev/flexy/controlcenter/CCView;->invalidate()V
    :try_end_3b
    .catchall {:try_start_1 .. :try_end_3b} :catchall_3d

    .line 316
    return v3

    .line 303
    :cond_3c
    :goto_3c
    return v0

    .line 317
    :catchall_3d
    move-exception p0

    .line 318
    const-string p1, "tile defer"

    invoke-static {p1, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 319
    return v0
.end method

.method static down(Ldev/flexy/controlcenter/Glass$Press;)V
    .registers 3

    .line 279
    iget-boolean v0, p0, Ldev/flexy/controlcenter/Glass$Press;->bounce:Z

    if-eqz v0, :cond_11

    .line 280
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass$Press;->progress:Ldev/flexy/controlcenter/Glass$Spring;

    sget v1, Ldev/flexy/controlcenter/TileAnim;->PRESS_K:F

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Spring;->stiffness:F

    .line 281
    iget-object p0, p0, Ldev/flexy/controlcenter/Glass$Press;->progress:Ldev/flexy/controlcenter/Glass$Spring;

    const v0, 0x3ee66666    # 0.45f

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Spring;->damping:F

    .line 283
    :cond_11
    return-void
.end method

.method private static easeOut(F)F
    .registers 2

    .line 859
    invoke-static {p0}, Ldev/flexy/controlcenter/TileAnim;->clamp(F)F

    move-result p0

    .line 860
    const/high16 v0, 0x3f800000    # 1.0f

    sub-float p0, v0, p0

    mul-float/2addr p0, p0

    sub-float/2addr v0, p0

    return v0
.end method

.method private static expFrom(FFF)F
    .registers 4

    .line 840
    cmpg-float v0, p0, p1

    if-gtz v0, :cond_6

    const/4 p0, 0x0

    goto :goto_13

    :cond_6
    sub-float/2addr p0, p1

    neg-float p0, p0

    div-float/2addr p0, p2

    float-to-double p0, p0

    invoke-static {p0, p1}, Ljava/lang/Math;->exp(D)D

    move-result-wide p0

    double-to-float p0, p0

    const/high16 p1, 0x3f800000    # 1.0f

    sub-float p0, p1, p0

    :goto_13
    return p0
.end method

.method private static frames(Ldev/flexy/controlcenter/TileAnim$St;)F
    .registers 5

    .line 593
    if-eqz p0, :cond_1b

    iget-wide v0, p0, Ldev/flexy/controlcenter/TileAnim$St;->flipNs:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_b

    goto :goto_1b

    .line 596
    :cond_b
    invoke-static {}, Ldev/flexy/controlcenter/TileAnim;->now()J

    move-result-wide v0

    iget-wide v2, p0, Ldev/flexy/controlcenter/TileAnim$St;->flipNs:J

    sub-long/2addr v0, v2

    long-to-float p0, v0

    const v0, 0x4e6e6b28    # 1.0E9f

    div-float/2addr p0, v0

    const/high16 v0, 0x42700000    # 60.0f

    mul-float/2addr p0, v0

    return p0

    .line 594
    :cond_1b
    :goto_1b
    const/high16 p0, -0x40800000    # -1.0f

    return p0
.end method

.method static glyph(Ldev/flexy/controlcenter/ToggleModule;Ldev/flexy/controlcenter/CCView;)F
    .registers 3

    .line 460
    sget-boolean v0, Ldev/flexy/controlcenter/Motion;->legacy:Z

    if-eqz v0, :cond_7

    .line 461
    iget p0, p0, Ldev/flexy/controlcenter/ToggleModule;->stateT:F

    return p0

    .line 464
    :cond_7
    :try_start_7
    sput-object p1, Ldev/flexy/controlcenter/TileAnim;->lastView:Ldev/flexy/controlcenter/CCView;

    .line 465
    invoke-static {p0, p1}, Ldev/flexy/controlcenter/TileAnim;->tick(Ldev/flexy/controlcenter/ToggleModule;Ldev/flexy/controlcenter/CCView;)Ldev/flexy/controlcenter/TileAnim$St;

    move-result-object p1

    iget p0, p1, Ldev/flexy/controlcenter/TileAnim$St;->glyph:F
    :try_end_f
    .catchall {:try_start_7 .. :try_end_f} :catchall_10

    return p0

    .line 466
    :catchall_10
    move-exception p1

    .line 467
    const-string v0, "tile state"

    invoke-static {v0, p1}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 468
    iget p0, p0, Ldev/flexy/controlcenter/ToggleModule;->stateT:F

    return p0
.end method

.method private static inkOf(Ljava/lang/String;FFF)Landroid/graphics/RectF;
    .registers 15

    .line 705
    const/4 v0, 0x0

    :try_start_1
    invoke-static {}, Ldev/flexy/controlcenter/Symbols;->lastInk()Landroid/graphics/RectF;

    move-result-object v1

    .line 706
    invoke-static {}, Ldev/flexy/controlcenter/Glyphs;->layerInk()Landroid/graphics/RectF;

    move-result-object v2

    .line 707
    if-eqz v1, :cond_54

    if-nez v2, :cond_e

    goto :goto_54

    .line 710
    :cond_e
    invoke-virtual {v1}, Landroid/graphics/RectF;->setEmpty()V

    .line 711
    invoke-virtual {v2}, Landroid/graphics/RectF;->setEmpty()V

    .line 712
    sget-object v3, Ldev/flexy/controlcenter/TileAnim;->PICTURE:Landroid/graphics/Picture;

    .line 713
    const/4 v4, 0x1

    invoke-virtual {v3, v4, v4}, Landroid/graphics/Picture;->beginRecording(II)Landroid/graphics/Canvas;

    move-result-object v5

    .line 714
    const/4 v10, -0x1

    move-object v6, p0

    move v7, p1

    move v8, p2

    move v9, p3

    invoke-static/range {v5 .. v10}, Ldev/flexy/controlcenter/Glyphs;->drawControl(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 715
    invoke-virtual {v3}, Landroid/graphics/Picture;->endRecording()V

    .line 716
    invoke-virtual {v1}, Landroid/graphics/RectF;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_2d

    goto :goto_36

    :cond_2d
    invoke-virtual {v2}, Landroid/graphics/RectF;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_35

    move-object v1, v2

    goto :goto_36

    :cond_35
    move-object v1, v0

    .line 717
    :goto_36
    if-eqz v1, :cond_53

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result p0

    const/high16 p1, 0x3f800000    # 1.0f

    cmpg-float p0, p0, p1

    if-ltz p0, :cond_53

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result p0

    cmpg-float p0, p0, p1

    if-gez p0, :cond_4b

    goto :goto_53

    .line 720
    :cond_4b
    sget-object p0, Ldev/flexy/controlcenter/TileAnim;->INK:Landroid/graphics/RectF;

    invoke-virtual {p0, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 721
    sget-object p0, Ldev/flexy/controlcenter/TileAnim;->INK:Landroid/graphics/RectF;
    :try_end_52
    .catchall {:try_start_1 .. :try_end_52} :catchall_55

    return-object p0

    .line 718
    :cond_53
    :goto_53
    return-object v0

    .line 708
    :cond_54
    :goto_54
    return-object v0

    .line 722
    :catchall_55
    move-exception p0

    .line 723
    return-object v0
.end method

.method private static kind(Ldev/flexy/controlcenter/ToggleModule;)I
    .registers 3

    .line 818
    const-string v0, "bell"

    iget-object v1, p0, Ldev/flexy/controlcenter/ToggleModule;->glyphOff:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    const-string v0, "bell.slash"

    iget-object v1, p0, Ldev/flexy/controlcenter/ToggleModule;->glyphOn:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 819
    const/4 p0, 0x1

    return p0

    .line 821
    :cond_16
    const-string v0, "rotation"

    iget-object v1, p0, Ldev/flexy/controlcenter/ToggleModule;->glyphOff:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2c

    const-string v0, "rotation.locked"

    iget-object p0, p0, Ldev/flexy/controlcenter/ToggleModule;->glyphOn:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2c

    .line 822
    const/4 p0, 0x2

    return p0

    .line 824
    :cond_2c
    const/4 p0, 0x0

    return p0
.end method

.method private static now()J
    .registers 4

    .line 353
    :try_start_0
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Choreographer;->getFrameTimeNanos()J

    move-result-wide v0
    :try_end_8
    .catchall {:try_start_0 .. :try_end_8} :catchall_10

    .line 354
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-lez v2, :cond_f

    .line 355
    return-wide v0

    .line 359
    :cond_f
    goto :goto_11

    .line 357
    :catchall_10
    move-exception v0

    .line 360
    :goto_11
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    return-wide v0
.end method

.method static press(Ldev/flexy/controlcenter/CCView;Ldev/flexy/controlcenter/Module;)V
    .registers 7

    .line 218
    :try_start_0
    iget-object v0, p1, Ldev/flexy/controlcenter/Module;->press:Ldev/flexy/controlcenter/Glass$Press;

    .line 219
    instance-of v1, p1, Ldev/flexy/controlcenter/SliderModule;

    const/4 v2, 0x0

    if-eqz v1, :cond_11

    .line 222
    iget-object v1, v0, Ldev/flexy/controlcenter/Glass$Press;->dx:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v1, v2}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 223
    iget-object v1, v0, Ldev/flexy/controlcenter/Glass$Press;->dy:Ldev/flexy/controlcenter/Glass$Spring;

    invoke-virtual {v1, v2}, Ldev/flexy/controlcenter/Glass$Spring;->snap(F)V

    .line 225
    :cond_11
    sget-boolean v1, Ldev/flexy/controlcenter/Motion;->legacy:Z

    const/high16 v3, 0x3f000000    # 0.5f

    if-nez v1, :cond_3e

    iget v1, p1, Ldev/flexy/controlcenter/Module;->w:I

    const/4 v4, 0x1

    if-ne v1, v4, :cond_3e

    iget v1, p1, Ldev/flexy/controlcenter/Module;->h:I

    if-ne v1, v4, :cond_3e

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result v1

    cmpl-float v1, v1, v2

    if-lez v1, :cond_3e

    .line 226
    iput-boolean v4, v0, Ldev/flexy/controlcenter/Glass$Press;->bounce:Z

    .line 227
    iget-object p1, p1, Ldev/flexy/controlcenter/Module;->bounds:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result p1

    const v1, 0x3e1ba5e3    # 0.152f

    mul-float/2addr p1, v1

    invoke-virtual {p0}, Ldev/flexy/controlcenter/CCView;->pt()F

    move-result p0

    div-float/2addr p1, p0

    iput p1, v0, Ldev/flexy/controlcenter/Glass$Press;->grow:F

    .line 228
    iput v3, v0, Ldev/flexy/controlcenter/Glass$Press;->glow:F

    goto :goto_57

    .line 230
    :cond_3e
    iget-boolean p0, v0, Ldev/flexy/controlcenter/Glass$Press;->bounce:Z

    if-eqz p0, :cond_4c

    .line 232
    iget-object p0, v0, Ldev/flexy/controlcenter/Glass$Press;->progress:Ldev/flexy/controlcenter/Glass$Spring;

    const/high16 p1, 0x43960000    # 300.0f

    iput p1, p0, Ldev/flexy/controlcenter/Glass$Spring;->stiffness:F

    .line 233
    iget-object p0, v0, Ldev/flexy/controlcenter/Glass$Press;->progress:Ldev/flexy/controlcenter/Glass$Spring;

    iput v3, p0, Ldev/flexy/controlcenter/Glass$Spring;->damping:F

    .line 235
    :cond_4c
    const/4 p0, 0x0

    iput-boolean p0, v0, Ldev/flexy/controlcenter/Glass$Press;->bounce:Z

    .line 236
    const/high16 p0, 0x40a00000    # 5.0f

    iput p0, v0, Ldev/flexy/controlcenter/Glass$Press;->grow:F

    .line 237
    const/high16 p0, 0x3f800000    # 1.0f

    iput p0, v0, Ldev/flexy/controlcenter/Glass$Press;->glow:F
    :try_end_57
    .catchall {:try_start_0 .. :try_end_57} :catchall_58

    .line 241
    :goto_57
    goto :goto_5e

    .line 239
    :catchall_58
    move-exception p0

    .line 240
    const-string p1, "tile press"

    invoke-static {p1, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 242
    :goto_5e
    return-void
.end method

.method private static pulse(F)F
    .registers 6

    .line 844
    const/4 v0, 0x0

    cmpg-float v1, p0, v0

    if-gez v1, :cond_6

    .line 845
    return v0

    .line 847
    :cond_6
    const/high16 v0, 0x3f800000    # 1.0f

    rem-float/2addr p0, v0

    sget-object v0, Ldev/flexy/controlcenter/TileAnim;->PULSE:[F

    array-length v0, v0

    int-to-float v0, v0

    mul-float/2addr p0, v0

    .line 848
    float-to-int v0, p0

    .line 849
    sget-object v1, Ldev/flexy/controlcenter/TileAnim;->PULSE:[F

    sget-object v2, Ldev/flexy/controlcenter/TileAnim;->PULSE:[F

    array-length v2, v2

    rem-int v2, v0, v2

    aget v1, v1, v2

    .line 850
    sget-object v2, Ldev/flexy/controlcenter/TileAnim;->PULSE:[F

    add-int/lit8 v3, v0, 0x1

    sget-object v4, Ldev/flexy/controlcenter/TileAnim;->PULSE:[F

    array-length v4, v4

    rem-int/2addr v3, v4

    aget v2, v2, v3

    .line 851
    sub-float/2addr v2, v1

    int-to-float v0, v0

    sub-float/2addr p0, v0

    mul-float/2addr v2, p0

    add-float/2addr v1, v2

    return v1
.end method

.method private static rotationLock(Landroid/graphics/Canvas;Ljava/lang/String;Ljava/lang/String;FFFIFFLdev/flexy/controlcenter/ToggleModule;)V
    .registers 30

    .line 735
    move-object/from16 v7, p0

    move/from16 v8, p5

    move/from16 v9, p6

    move/from16 v10, p7

    move-object/from16 v0, p9

    sget-object v1, Ldev/flexy/controlcenter/TileAnim;->STATES:Ljava/util/WeakHashMap;

    invoke-virtual {v1, v0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v11, v1

    check-cast v11, Ldev/flexy/controlcenter/TileAnim$St;

    .line 736
    invoke-static {v11}, Ldev/flexy/controlcenter/TileAnim;->frames(Ldev/flexy/controlcenter/TileAnim$St;)F

    move-result v12

    .line 737
    const/4 v13, 0x0

    cmpg-float v1, v12, v13

    if-gez v1, :cond_20

    .line 738
    invoke-static/range {p0 .. p8}, Ldev/flexy/controlcenter/TileAnim;->crossfade(Landroid/graphics/Canvas;Ljava/lang/String;Ljava/lang/String;FFFIFF)V

    .line 739
    return-void

    .line 743
    :cond_20
    const v1, 0x4211f5c3    # 36.49f

    mul-float/2addr v1, v8

    .line 744
    const v2, 0x42025c29    # 32.59f

    mul-float/2addr v2, v8

    .line 745
    nop

    .line 746
    nop

    .line 747
    move-object/from16 v14, p1

    move/from16 v15, p3

    move/from16 v6, p4

    invoke-static {v14, v15, v6, v8}, Ldev/flexy/controlcenter/TileAnim;->inkOf(Ljava/lang/String;FFF)Landroid/graphics/RectF;

    move-result-object v3

    .line 748
    if-eqz v3, :cond_47

    .line 749
    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v1

    .line 750
    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v2

    .line 751
    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v4

    .line 752
    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    goto :goto_49

    .line 748
    :cond_47
    move v3, v6

    move v4, v15

    .line 754
    :goto_49
    const v5, -0x4199999a    # -0.225f

    mul-float/2addr v5, v1

    add-float/2addr v5, v4

    .line 755
    const v16, 0x3e0f5c28    # 0.13999999f

    mul-float v16, v16, v1

    add-float v13, v4, v16

    .line 756
    const v16, -0x4170a3d7    # -0.28f

    mul-float v16, v16, v2

    add-float v14, v3, v16

    .line 757
    const v16, 0x3e87ae14    # 0.265f

    mul-float v16, v16, v2

    add-float v15, v3, v16

    .line 758
    add-float v16, v5, v13

    const/high16 v17, 0x40000000    # 2.0f

    div-float v9, v16, v17

    .line 759
    add-float v16, v14, v15

    move/from16 p8, v9

    div-float v9, v16, v17

    .line 760
    move/from16 v16, v9

    const/4 v6, 0x0

    invoke-virtual {v0, v6}, Ldev/flexy/controlcenter/ToggleModule;->glyphColor(F)I

    move-result v9

    .line 761
    const/high16 v6, 0x3f800000    # 1.0f

    invoke-virtual {v0, v6}, Ldev/flexy/controlcenter/ToggleModule;->glyphColor(F)I

    move-result v0

    .line 763
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Canvas;->save()I

    move-result v6

    .line 764
    invoke-virtual {v7, v5, v14, v13, v15}, Landroid/graphics/Canvas;->clipOutRect(FFFF)Z

    .line 765
    move/from16 v19, v5

    iget-boolean v5, v11, Ldev/flexy/controlcenter/TileAnim$St;->on:Z

    if-eqz v5, :cond_d1

    .line 766
    const/high16 v1, 0x41600000    # 14.0f

    cmpg-float v2, v12, v1

    if-gez v2, :cond_a8

    .line 767
    invoke-static {v9, v10}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v5

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p3

    move/from16 v3, p4

    move/from16 v4, p5

    move/from16 v9, v19

    invoke-static/range {v0 .. v5}, Ldev/flexy/controlcenter/Glyphs;->drawControl(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    move v8, v9

    const/high16 v17, 0x3f800000    # 1.0f

    move v9, v6

    goto/16 :goto_11a

    .line 769
    :cond_a8
    move/from16 v9, v19

    sub-float v1, v12, v1

    neg-float v1, v1

    const/high16 v2, 0x40c00000    # 6.0f

    div-float/2addr v1, v2

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->exp(D)D

    move-result-wide v1

    double-to-float v1, v1

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float v1, v2, v1

    .line 770
    mul-float/2addr v1, v10

    invoke-static {v0, v1}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v5

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move/from16 v2, p3

    move/from16 v3, p4

    move/from16 v4, p5

    invoke-static/range {v0 .. v5}, Ldev/flexy/controlcenter/Glyphs;->drawControl(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 771
    move v8, v9

    const/high16 v17, 0x3f800000    # 1.0f

    move v9, v6

    goto :goto_11a

    .line 774
    :cond_d1
    move/from16 v5, v19

    sub-float/2addr v1, v2

    div-float v1, v1, v17

    sub-float/2addr v4, v1

    .line 775
    sget-object v1, Ldev/flexy/controlcenter/TileAnim;->RING_TURN:[F

    invoke-static {v1, v12}, Ldev/flexy/controlcenter/TileAnim;->tab([FF)F

    move-result v1

    invoke-virtual {v7, v1, v4, v3}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 777
    nop

    .line 778
    sub-float v1, v5, v8

    sub-float v2, v14, v8

    add-float v3, v13, v8

    add-float v4, v15, v8

    invoke-virtual {v7, v1, v2, v3, v4}, Landroid/graphics/Canvas;->clipOutRect(FFFF)Z

    .line 780
    sget-object v1, Ldev/flexy/controlcenter/TileAnim;->RING_ALPHA:[F

    invoke-static {v1, v12}, Ldev/flexy/controlcenter/TileAnim;->tab([FF)F

    move-result v1

    const/high16 v17, 0x3f800000    # 1.0f

    sub-float v1, v17, v1

    const v2, 0x3f5a4b6a

    mul-float/2addr v1, v2

    sub-float v1, v17, v1

    .line 781
    sget-object v2, Ldev/flexy/controlcenter/TileAnim;->RING_TINT:[F

    invoke-static {v2, v12}, Ldev/flexy/controlcenter/TileAnim;->tab([FF)F

    move-result v2

    invoke-static {v9, v0, v2}, Ldev/flexy/controlcenter/Style;->mix(IIF)I

    move-result v9

    mul-float v18, v1, v10

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p3

    move/from16 v3, p4

    move/from16 v4, p5

    move v8, v5

    move v5, v9

    move v9, v6

    move/from16 v6, v18

    invoke-static/range {v0 .. v6}, Ldev/flexy/controlcenter/TileAnim;->secondary(Landroid/graphics/Canvas;Ljava/lang/String;FFFIF)V

    .line 783
    :goto_11a
    invoke-virtual {v7, v9}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 785
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Canvas;->save()I

    move-result v6

    .line 786
    iget-boolean v0, v11, Ldev/flexy/controlcenter/TileAnim$St;->on:Z

    if-eqz v0, :cond_128

    sget-object v0, Ldev/flexy/controlcenter/TileAnim;->LOCK_TILT_ON:[F

    goto :goto_12a

    :cond_128
    sget-object v0, Ldev/flexy/controlcenter/TileAnim;->LOCK_TILT_OFF:[F

    :goto_12a
    invoke-static {v0, v12}, Ldev/flexy/controlcenter/TileAnim;->tab([FF)F

    move-result v0

    move/from16 v1, p8

    move/from16 v2, v16

    invoke-virtual {v7, v0, v1, v2}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 787
    invoke-virtual {v7, v8, v14, v13, v15}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 788
    iget-boolean v0, v11, Ldev/flexy/controlcenter/TileAnim$St;->on:Z

    if-eqz v0, :cond_17a

    .line 790
    const v0, 0x410b3333    # 8.7f

    sub-float/2addr v12, v0

    invoke-static {v12}, Ldev/flexy/controlcenter/TileAnim;->clamp(F)F

    move-result v8

    .line 791
    cmpg-float v0, v8, v17

    if-gez v0, :cond_15f

    .line 792
    sub-float v0, v17, v8

    mul-float/2addr v0, v10

    move/from16 v9, p6

    invoke-static {v9, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v5

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p3

    move/from16 v3, p4

    move/from16 v4, p5

    invoke-static/range {v0 .. v5}, Ldev/flexy/controlcenter/Glyphs;->drawControl(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    goto :goto_161

    .line 791
    :cond_15f
    move/from16 v9, p6

    .line 794
    :goto_161
    const/4 v0, 0x0

    cmpl-float v0, v8, v0

    if-lez v0, :cond_179

    .line 795
    mul-float v0, v10, v8

    invoke-static {v9, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v5

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move/from16 v2, p3

    move/from16 v3, p4

    move/from16 v4, p5

    invoke-static/range {v0 .. v5}, Ldev/flexy/controlcenter/Glyphs;->drawControl(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 797
    :cond_179
    goto :goto_196

    .line 798
    :cond_17a
    move/from16 v9, p6

    const/high16 v0, 0x40a00000    # 5.0f

    cmpg-float v0, v12, v0

    if-gez v0, :cond_185

    move-object/from16 v1, p2

    goto :goto_187

    :cond_185
    move-object/from16 v1, p1

    :goto_187
    invoke-static/range {p6 .. p7}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v5

    move-object/from16 v0, p0

    move/from16 v2, p3

    move/from16 v3, p4

    move/from16 v4, p5

    invoke-static/range {v0 .. v5}, Ldev/flexy/controlcenter/Glyphs;->drawControl(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 800
    :goto_196
    invoke-virtual {v7, v6}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 801
    return-void
.end method

.method private static secondary(Landroid/graphics/Canvas;Ljava/lang/String;FFFIF)V
    .registers 19

    .line 808
    nop

    .line 809
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_3
    const/4 v2, 0x6

    if-ge v1, v2, :cond_31

    sub-float v2, p6, v0

    const v3, 0x3b83126f    # 0.004f

    cmpl-float v3, v2, v3

    if-lez v3, :cond_31

    .line 810
    const/high16 v3, 0x3f800000    # 1.0f

    sub-float v4, v3, v0

    div-float/2addr v2, v4

    .line 811
    const v5, 0x3ee66666    # 0.45f

    div-float/2addr v2, v5

    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 812
    move/from16 v3, p5

    invoke-static {v3, v2}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v11

    move-object v6, p0

    move-object v7, p1

    move v8, p2

    move v9, p3

    move/from16 v10, p4

    invoke-static/range {v6 .. v11}, Ldev/flexy/controlcenter/Glyphs;->drawControl(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 813
    mul-float/2addr v4, v5

    mul-float/2addr v4, v2

    add-float/2addr v0, v4

    .line 809
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 815
    :cond_31
    return-void
.end method

.method private static slashIn(Landroid/graphics/Canvas;FFFIIF)V
    .registers 26

    .line 643
    move-object/from16 v6, p0

    move/from16 v7, p3

    const v0, 0x41d6a3d7    # 26.83f

    mul-float/2addr v0, v7

    .line 644
    const v1, 0x41e55c29    # 28.67f

    mul-float/2addr v1, v7

    .line 645
    nop

    .line 646
    nop

    .line 647
    const-string v2, "bell.slash"

    move/from16 v8, p1

    move/from16 v9, p2

    invoke-static {v2, v8, v9, v7}, Ldev/flexy/controlcenter/TileAnim;->inkOf(Ljava/lang/String;FFF)Landroid/graphics/RectF;

    move-result-object v2

    .line 648
    if-eqz v2, :cond_2c

    .line 649
    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v0

    .line 650
    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v1

    .line 651
    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    .line 652
    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    move v10, v0

    goto :goto_2f

    .line 648
    :cond_2c
    move v10, v0

    move v3, v8

    move v2, v9

    .line 654
    :goto_2f
    const v0, -0x411a1cac    # -0.449f

    mul-float/2addr v0, v10

    add-float v11, v3, v0

    .line 655
    const v0, -0x41160419    # -0.457f

    mul-float/2addr v0, v1

    add-float v12, v2, v0

    .line 656
    const v0, 0x3ee5e354    # 0.449f

    mul-float/2addr v0, v10

    add-float/2addr v3, v0

    .line 657
    const v0, 0x3ee9fbe8    # 0.45700002f

    mul-float/2addr v0, v1

    add-float/2addr v2, v0

    .line 658
    sub-float/2addr v3, v11

    float-to-double v4, v3

    sub-float/2addr v2, v12

    float-to-double v13, v2

    invoke-static {v4, v5, v13, v14}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v7

    double-to-float v0, v7

    .line 659
    const/high16 v7, 0x3f000000    # 0.5f

    cmpg-float v7, v0, v7

    if-gez v7, :cond_64

    .line 660
    const-string v1, "bell.slash"

    move-object/from16 v0, p0

    move/from16 v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    invoke-static/range {v0 .. v5}, Ldev/flexy/controlcenter/Glyphs;->drawControl(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 661
    return-void

    .line 663
    :cond_64
    invoke-static {v13, v14, v4, v5}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v4

    double-to-float v4, v4

    .line 664
    mul-float v16, p6, v0

    .line 665
    mul-float v3, v3, p6

    add-float v7, v11, v3

    .line 666
    mul-float v2, v2, p6

    add-float v8, v12, v2

    .line 667
    const/high16 v2, 0x40800000    # 4.0f

    invoke-static {v10, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    mul-float/2addr v1, v2

    .line 669
    sget-object v5, Ldev/flexy/controlcenter/TileAnim;->PATH:Landroid/graphics/Path;

    .line 670
    invoke-virtual {v5}, Landroid/graphics/Path;->rewind()V

    .line 671
    neg-float v15, v1

    sget-object v18, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    move-object v13, v5

    move v14, v15

    move/from16 v17, v1

    invoke-virtual/range {v13 .. v18}, Landroid/graphics/Path;->addRect(FFFFLandroid/graphics/Path$Direction;)V

    .line 672
    sget-object v1, Ldev/flexy/controlcenter/TileAnim;->MATRIX:Landroid/graphics/Matrix;

    invoke-virtual {v1, v4}, Landroid/graphics/Matrix;->setRotate(F)V

    .line 673
    sget-object v1, Ldev/flexy/controlcenter/TileAnim;->MATRIX:Landroid/graphics/Matrix;

    invoke-virtual {v1, v11, v12}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 674
    sget-object v1, Ldev/flexy/controlcenter/TileAnim;->MATRIX:Landroid/graphics/Matrix;

    invoke-virtual {v5, v1}, Landroid/graphics/Path;->transform(Landroid/graphics/Matrix;)V

    .line 675
    sget-object v1, Ldev/flexy/controlcenter/TileAnim;->PATH2:Landroid/graphics/Path;

    .line 676
    invoke-virtual {v1}, Landroid/graphics/Path;->rewind()V

    .line 677
    const v2, 0x3d8f5c29    # 0.07f

    mul-float/2addr v2, v10

    .line 678
    sget-object v3, Ldev/flexy/controlcenter/TileAnim;->RECT:Landroid/graphics/RectF;

    neg-float v4, v2

    add-float/2addr v0, v2

    invoke-virtual {v3, v4, v4, v0, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 679
    sget-object v0, Ldev/flexy/controlcenter/TileAnim;->RECT:Landroid/graphics/RectF;

    sget-object v3, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, v0, v2, v2, v3}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 680
    sget-object v0, Ldev/flexy/controlcenter/TileAnim;->MATRIX:Landroid/graphics/Matrix;

    invoke-virtual {v1, v0}, Landroid/graphics/Path;->transform(Landroid/graphics/Matrix;)V

    .line 681
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Canvas;->save()I

    move-result v13

    .line 682
    invoke-virtual {v6, v5}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 683
    invoke-virtual {v6, v1}, Landroid/graphics/Canvas;->clipOutPath(Landroid/graphics/Path;)Z

    .line 684
    const-string v1, "bell.slash"

    move-object/from16 v0, p0

    move/from16 v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    move-object v14, v5

    move/from16 v5, p4

    invoke-static/range {v0 .. v5}, Ldev/flexy/controlcenter/Glyphs;->drawControl(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 685
    invoke-virtual {v6, v13}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 686
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Canvas;->save()I

    move-result v13

    .line 687
    invoke-virtual {v6, v14}, Landroid/graphics/Canvas;->clipOutPath(Landroid/graphics/Path;)Z

    .line 688
    sget-object v0, Ldev/flexy/controlcenter/TileAnim;->PATH3:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->rewind()V

    .line 689
    sget-object v0, Ldev/flexy/controlcenter/TileAnim;->PATH3:Landroid/graphics/Path;

    const v1, 0x3dc49ba6    # 0.096f

    mul-float/2addr v1, v10

    sget-object v2, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v7, v8, v1, v2}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 690
    sget-object v0, Ldev/flexy/controlcenter/TileAnim;->PATH3:Landroid/graphics/Path;

    invoke-virtual {v6, v0}, Landroid/graphics/Canvas;->clipOutPath(Landroid/graphics/Path;)Z

    .line 691
    const-string v1, "bell"

    move-object/from16 v0, p0

    move/from16 v2, p1

    invoke-static/range {v0 .. v5}, Ldev/flexy/controlcenter/Glyphs;->drawControl(Landroid/graphics/Canvas;Ljava/lang/String;FFFI)V

    .line 692
    invoke-virtual {v6, v13}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 693
    sget-object v0, Ldev/flexy/controlcenter/TileAnim;->SLASH:Landroid/graphics/Paint;

    const v1, 0x3db020c5    # 0.086f

    mul-float/2addr v10, v1

    invoke-virtual {v0, v10}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 694
    sget-object v0, Ldev/flexy/controlcenter/TileAnim;->SLASH:Landroid/graphics/Paint;

    move/from16 v1, p5

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 695
    sget-object v0, Ldev/flexy/controlcenter/TileAnim;->SLASH:Landroid/graphics/Paint;

    move/from16 p1, v11

    move/from16 p2, v12

    move/from16 p3, v7

    move/from16 p4, v8

    move-object/from16 p5, v0

    invoke-virtual/range {p0 .. p5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 696
    return-void
.end method

.method private static st(Ldev/flexy/controlcenter/Module;)Ldev/flexy/controlcenter/TileAnim$St;
    .registers 4

    .line 339
    sget-object v0, Ldev/flexy/controlcenter/TileAnim;->STATES:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/TileAnim$St;

    .line 340
    if-nez v0, :cond_33

    .line 341
    new-instance v0, Ldev/flexy/controlcenter/TileAnim$St;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ldev/flexy/controlcenter/TileAnim$St;-><init>(Ldev/flexy/controlcenter/TileAnim$1;)V

    .line 342
    invoke-virtual {p0}, Ldev/flexy/controlcenter/Module;->active()Z

    move-result v1

    iput-boolean v1, v0, Ldev/flexy/controlcenter/TileAnim$St;->on:Z

    .line 343
    iget-boolean v1, v0, Ldev/flexy/controlcenter/TileAnim$St;->on:Z

    if-eqz v1, :cond_1d

    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_1e

    :cond_1d
    const/4 v1, 0x0

    :goto_1e
    iput v1, v0, Ldev/flexy/controlcenter/TileAnim$St;->rot:F

    iput v1, v0, Ldev/flexy/controlcenter/TileAnim$St;->glyph:F

    iput v1, v0, Ldev/flexy/controlcenter/TileAnim$St;->bg:F

    .line 344
    const-wide/16 v1, 0x0

    iput-wide v1, v0, Ldev/flexy/controlcenter/TileAnim$St;->flipNs:J

    .line 345
    invoke-static {}, Ldev/flexy/controlcenter/TileAnim;->now()J

    move-result-wide v1

    iput-wide v1, v0, Ldev/flexy/controlcenter/TileAnim$St;->onNs:J

    .line 346
    sget-object v1, Ldev/flexy/controlcenter/TileAnim;->STATES:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0, v0}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 348
    :cond_33
    return-object v0
.end method

.method static states(Landroid/graphics/Canvas;Ljava/lang/String;Ljava/lang/String;FFFIFFLdev/flexy/controlcenter/ToggleModule;)V
    .registers 20

    .line 477
    move-object v8, p1

    move-object v9, p2

    sget-boolean v0, Ldev/flexy/controlcenter/Motion;->legacy:Z

    if-eqz v0, :cond_a

    .line 478
    invoke-static/range {p0 .. p8}, Ldev/flexy/controlcenter/ToggleModule;->drawStates(Landroid/graphics/Canvas;Ljava/lang/String;Ljava/lang/String;FFFIFF)V

    .line 479
    return-void

    .line 482
    :cond_a
    :try_start_a
    const-string v0, "rotation"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e

    const-string v0, "rotation.locked"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 483
    invoke-static/range {p0 .. p9}, Ldev/flexy/controlcenter/TileAnim;->rotationLock(Landroid/graphics/Canvas;Ljava/lang/String;Ljava/lang/String;FFFIFFLdev/flexy/controlcenter/ToggleModule;)V

    .line 484
    return-void

    .line 486
    :cond_1e
    const-string v0, "bell"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3e

    const-string v0, "bell.slash"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3e

    .line 487
    move-object v0, p0

    move v1, p3

    move v2, p4

    move v3, p5

    move/from16 v4, p6

    move/from16 v5, p7

    move/from16 v6, p8

    move-object/from16 v7, p9

    invoke-static/range {v0 .. v7}, Ldev/flexy/controlcenter/TileAnim;->bell(Landroid/graphics/Canvas;FFFIFFLdev/flexy/controlcenter/ToggleModule;)V

    .line 488
    return-void

    .line 490
    :cond_3e
    const-string v0, "darkmode"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_55

    .line 491
    invoke-static/range {p6 .. p7}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v6

    move-object v1, p0

    move-object v2, p1

    move v3, p3

    move v4, p4

    move v5, p5

    move-object/from16 v7, p9

    invoke-static/range {v1 .. v7}, Ldev/flexy/controlcenter/TileAnim;->darkMode(Landroid/graphics/Canvas;Ljava/lang/String;FFFILdev/flexy/controlcenter/ToggleModule;)V

    .line 492
    return-void

    .line 494
    :cond_55
    invoke-static/range {p0 .. p8}, Ldev/flexy/controlcenter/TileAnim;->crossfade(Landroid/graphics/Canvas;Ljava/lang/String;Ljava/lang/String;FFFIFF)V

    .line 495
    const-string v0, "record.on"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_bb

    invoke-virtual/range {p9 .. p9}, Ldev/flexy/controlcenter/ToggleModule;->active()Z

    move-result v0

    if-eqz v0, :cond_bb

    .line 496
    sget-object v0, Ldev/flexy/controlcenter/TileAnim;->STATES:Ljava/util/WeakHashMap;

    move-object/from16 v1, p9

    invoke-virtual {v0, v1}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/flexy/controlcenter/TileAnim$St;

    .line 497
    if-eqz v0, :cond_bb

    iget v1, v0, Ldev/flexy/controlcenter/TileAnim$St;->bg:F

    const v2, 0x3f7fbe77    # 0.999f

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_bb

    .line 498
    invoke-static {}, Ldev/flexy/controlcenter/TileAnim;->now()J

    move-result-wide v1

    iget-wide v3, v0, Ldev/flexy/controlcenter/TileAnim$St;->onNs:J

    sub-long/2addr v1, v3

    long-to-float v0, v1

    const v1, 0x4e6e6b28    # 1.0E9f

    div-float/2addr v0, v1

    invoke-static {v0}, Ldev/flexy/controlcenter/TileAnim;->pulse(F)F

    move-result v0

    .line 499
    const v1, 0x3b03126f    # 0.002f

    cmpl-float v1, v0, v1

    if-lez v1, :cond_ae

    .line 500
    sget-object v1, Ldev/flexy/controlcenter/TileAnim;->DOT:Landroid/graphics/Paint;

    const v2, 0x3eeb851f    # 0.46f

    mul-float/2addr v0, v2

    mul-float v0, v0, p7

    const/4 v2, -0x1

    invoke-static {v2, v0}, Ldev/flexy/controlcenter/Style;->alpha(IF)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 501
    const/high16 v0, 0x40c00000    # 6.0f

    mul-float/2addr v0, p5

    sget-object v1, Ldev/flexy/controlcenter/TileAnim;->DOT:Landroid/graphics/Paint;
    :try_end_a7
    .catchall {:try_start_a .. :try_end_a7} :catchall_bc

    move-object v2, p0

    move v3, p3

    move v4, p4

    :try_start_aa
    invoke-virtual {p0, p3, p4, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_b1

    .line 499
    :cond_ae
    move-object v2, p0

    move v3, p3

    move v4, p4

    .line 503
    :goto_b1
    sget-object v0, Ldev/flexy/controlcenter/TileAnim;->lastView:Ldev/flexy/controlcenter/CCView;

    .line 504
    if-eqz v0, :cond_bb

    .line 505
    invoke-virtual {v0}, Ldev/flexy/controlcenter/CCView;->postInvalidateOnAnimation()V
    :try_end_b8
    .catchall {:try_start_aa .. :try_end_b8} :catchall_b9

    goto :goto_bb

    .line 509
    :catchall_b9
    move-exception v0

    goto :goto_c0

    .line 512
    :cond_bb
    :goto_bb
    goto :goto_c8

    .line 509
    :catchall_bc
    move-exception v0

    move-object v2, p0

    move v3, p3

    move v4, p4

    .line 510
    :goto_c0
    const-string v1, "tile glyph"

    invoke-static {v1, v0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 511
    invoke-static/range {p0 .. p8}, Ldev/flexy/controlcenter/ToggleModule;->drawStates(Landroid/graphics/Canvas;Ljava/lang/String;Ljava/lang/String;FFFIFF)V

    .line 513
    :goto_c8
    return-void
.end method

.method private static stiffness(F)F
    .registers 5

    .line 209
    const-wide v0, 0x401921fb54442d18L    # 6.283185307179586

    float-to-double v2, p0

    div-double/2addr v0, v2

    .line 210
    mul-double/2addr v0, v0

    double-to-float p0, v0

    return p0
.end method

.method private static tab([FF)F
    .registers 5

    .line 829
    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    if-gtz v0, :cond_9

    .line 830
    const/4 p1, 0x0

    aget p0, p0, p1

    return p0

    .line 832
    :cond_9
    float-to-int v0, p1

    .line 833
    array-length v1, p0

    add-int/lit8 v1, v1, -0x1

    if-lt v0, v1, :cond_15

    .line 834
    array-length p1, p0

    add-int/lit8 p1, p1, -0x1

    aget p0, p0, p1

    return p0

    .line 836
    :cond_15
    aget v1, p0, v0

    add-int/lit8 v2, v0, 0x1

    aget v2, p0, v2

    aget p0, p0, v0

    sub-float/2addr v2, p0

    int-to-float p0, v0

    sub-float/2addr p1, p0

    mul-float/2addr v2, p1

    add-float/2addr v1, v2

    return v1
.end method

.method static tapped(Ldev/flexy/controlcenter/ToggleModule;)V
    .registers 6

    .line 326
    :try_start_0
    invoke-static {p0}, Ldev/flexy/controlcenter/TileAnim;->st(Ldev/flexy/controlcenter/Module;)Ldev/flexy/controlcenter/TileAnim$St;

    move-result-object v0

    .line 327
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    const-wide/32 v3, 0xf4240

    mul-long/2addr v1, v3

    iput-wide v1, v0, Ldev/flexy/controlcenter/TileAnim$St;->tapNs:J

    .line 328
    sget-boolean v1, Ldev/flexy/controlcenter/Motion;->legacy:Z

    if-nez v1, :cond_2b

    const-string v1, "record.on"

    iget-object p0, p0, Ldev/flexy/controlcenter/ToggleModule;->glyphOn:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2b

    .line 330
    iget-boolean p0, v0, Ldev/flexy/controlcenter/TileAnim$St;->on:Z

    if-nez p0, :cond_22

    const/4 p0, 0x1

    goto :goto_23

    :cond_22
    const/4 p0, 0x0

    :goto_23
    iput-boolean p0, v0, Ldev/flexy/controlcenter/TileAnim$St;->want:Z

    .line 331
    invoke-static {}, Ldev/flexy/controlcenter/TileAnim;->now()J

    move-result-wide v1

    iput-wide v1, v0, Ldev/flexy/controlcenter/TileAnim$St;->wantNs:J
    :try_end_2b
    .catchall {:try_start_0 .. :try_end_2b} :catchall_2c

    .line 335
    :cond_2b
    goto :goto_32

    .line 333
    :catchall_2c
    move-exception p0

    .line 334
    const-string v0, "tile tap"

    invoke-static {v0, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 336
    :goto_32
    return-void
.end method

.method private static tick(Ldev/flexy/controlcenter/ToggleModule;Ldev/flexy/controlcenter/CCView;)Ldev/flexy/controlcenter/TileAnim$St;
    .registers 18

    .line 364
    move-object/from16 v0, p0

    invoke-static/range {p0 .. p0}, Ldev/flexy/controlcenter/TileAnim;->st(Ldev/flexy/controlcenter/Module;)Ldev/flexy/controlcenter/TileAnim$St;

    move-result-object v1

    .line 365
    invoke-static {}, Ldev/flexy/controlcenter/TileAnim;->now()J

    move-result-wide v2

    .line 366
    invoke-virtual/range {p0 .. p0}, Ldev/flexy/controlcenter/ToggleModule;->active()Z

    move-result v4

    .line 367
    nop

    .line 368
    iget-wide v5, v1, Ldev/flexy/controlcenter/TileAnim$St;->wantNs:J

    const-wide/16 v7, 0x0

    cmp-long v5, v5, v7

    if-eqz v5, :cond_2e

    .line 369
    iget-boolean v5, v1, Ldev/flexy/controlcenter/TileAnim$St;->want:Z

    if-eq v4, v5, :cond_2c

    iget-wide v5, v1, Ldev/flexy/controlcenter/TileAnim$St;->wantNs:J

    sub-long v5, v2, v5

    const-wide v9, 0xb2d05e00L

    cmp-long v5, v5, v9

    if-lez v5, :cond_29

    goto :goto_2c

    .line 372
    :cond_29
    iget-boolean v4, v1, Ldev/flexy/controlcenter/TileAnim$St;->want:Z

    goto :goto_2e

    .line 370
    :cond_2c
    :goto_2c
    iput-wide v7, v1, Ldev/flexy/controlcenter/TileAnim$St;->wantNs:J

    .line 376
    :cond_2e
    :goto_2e
    iget-wide v5, v1, Ldev/flexy/controlcenter/TileAnim$St;->seenNs:J

    cmp-long v5, v5, v7

    const/4 v6, 0x1

    if-eqz v5, :cond_42

    iget-wide v9, v1, Ldev/flexy/controlcenter/TileAnim$St;->seenNs:J

    sub-long v9, v2, v9

    const-wide/32 v11, 0x1dcd6500

    cmp-long v5, v9, v11

    if-gez v5, :cond_42

    move v5, v6

    goto :goto_43

    :cond_42
    const/4 v5, 0x0

    .line 377
    :goto_43
    iput-wide v2, v1, Ldev/flexy/controlcenter/TileAnim$St;->seenNs:J

    .line 378
    iget-boolean v9, v1, Ldev/flexy/controlcenter/TileAnim$St;->on:Z

    if-eq v4, v9, :cond_8d

    .line 379
    iput-boolean v4, v1, Ldev/flexy/controlcenter/TileAnim$St;->on:Z

    .line 380
    if-eqz v4, :cond_4f

    .line 381
    iput-wide v2, v1, Ldev/flexy/controlcenter/TileAnim$St;->onNs:J

    .line 383
    :cond_4f
    if-eqz v5, :cond_8b

    .line 384
    iget v5, v1, Ldev/flexy/controlcenter/TileAnim$St;->bg:F

    iput v5, v1, Ldev/flexy/controlcenter/TileAnim$St;->bgFrom:F

    .line 385
    iget v5, v1, Ldev/flexy/controlcenter/TileAnim$St;->glyph:F

    iput v5, v1, Ldev/flexy/controlcenter/TileAnim$St;->glyphFrom:F

    .line 386
    iget v5, v1, Ldev/flexy/controlcenter/TileAnim$St;->rot:F

    iput v5, v1, Ldev/flexy/controlcenter/TileAnim$St;->rotFrom:F

    .line 387
    iput-wide v2, v1, Ldev/flexy/controlcenter/TileAnim$St;->flipNs:J

    .line 388
    iget-wide v9, v1, Ldev/flexy/controlcenter/TileAnim$St;->tapNs:J

    .line 389
    iput-wide v7, v1, Ldev/flexy/controlcenter/TileAnim$St;->tapNs:J

    .line 390
    cmp-long v5, v9, v7

    if-eqz v5, :cond_8a

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v11

    const-wide/32 v13, 0xf4240

    mul-long/2addr v11, v13

    sub-long/2addr v11, v9

    const-wide v9, 0x9502f900L

    cmp-long v5, v11, v9

    if-gez v5, :cond_8a

    iget-object v5, v0, Ldev/flexy/controlcenter/ToggleModule;->glyphOn:Ljava/lang/String;

    .line 391
    const-string v9, "record.on"

    invoke-virtual {v9, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_8a

    .line 392
    invoke-static {v0, v4}, Ldev/flexy/controlcenter/TileAnim;->caption(Ldev/flexy/controlcenter/ToggleModule;Z)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ldev/flexy/controlcenter/Caption;->show(Ljava/lang/String;)V

    .line 394
    :cond_8a
    goto :goto_8d

    .line 395
    :cond_8b
    iput-wide v7, v1, Ldev/flexy/controlcenter/TileAnim$St;->flipNs:J

    .line 398
    :cond_8d
    :goto_8d
    const/high16 v5, 0x3f800000    # 1.0f

    if-eqz v4, :cond_93

    move v9, v5

    goto :goto_94

    :cond_93
    const/4 v9, 0x0

    .line 399
    :goto_94
    iget-wide v10, v1, Ldev/flexy/controlcenter/TileAnim$St;->flipNs:J

    cmp-long v10, v10, v7

    if-nez v10, :cond_a1

    .line 400
    iput v9, v1, Ldev/flexy/controlcenter/TileAnim$St;->rot:F

    iput v9, v1, Ldev/flexy/controlcenter/TileAnim$St;->glyph:F

    iput v9, v1, Ldev/flexy/controlcenter/TileAnim$St;->bg:F

    .line 401
    return-object v1

    .line 403
    :cond_a1
    iget-wide v10, v1, Ldev/flexy/controlcenter/TileAnim$St;->flipNs:J

    sub-long/2addr v2, v10

    long-to-float v2, v2

    const v3, 0x4e6e6b28    # 1.0E9f

    div-float/2addr v2, v3

    .line 404
    const v3, 0x3d99999a    # 0.075f

    div-float v3, v2, v3

    invoke-static {v3}, Ldev/flexy/controlcenter/TileAnim;->easeOut(F)F

    move-result v3

    .line 406
    if-eqz v4, :cond_cf

    .line 407
    const v10, 0x3cf5c28f    # 0.03f

    sub-float v10, v2, v10

    const v11, 0x3e2e147b    # 0.17f

    div-float/2addr v10, v11

    invoke-static {v10}, Ldev/flexy/controlcenter/TileAnim;->clamp(F)F

    move-result v10

    .line 408
    const/high16 v11, 0x3f000000    # 0.5f

    mul-float/2addr v11, v10

    mul-float v12, v11, v10

    const/high16 v13, 0x40000000    # 2.0f

    mul-float/2addr v10, v13

    const/high16 v13, 0x40400000    # 3.0f

    sub-float/2addr v13, v10

    mul-float/2addr v12, v13

    add-float/2addr v11, v12

    .line 409
    goto :goto_dc

    .line 410
    :cond_cf
    const v10, 0x3dc28f5c    # 0.095f

    sub-float v10, v2, v10

    const v11, 0x3e19999a    # 0.15f

    div-float/2addr v10, v11

    invoke-static {v10}, Ldev/flexy/controlcenter/TileAnim;->easeOut(F)F

    move-result v11

    .line 412
    :goto_dc
    invoke-static/range {p0 .. p0}, Ldev/flexy/controlcenter/TileAnim;->kind(Ldev/flexy/controlcenter/ToggleModule;)I

    move-result v0

    .line 413
    if-eqz v0, :cond_10e

    .line 415
    const/high16 v3, 0x42700000    # 60.0f

    mul-float/2addr v3, v2

    .line 416
    if-eqz v4, :cond_102

    .line 417
    sget-object v4, Ldev/flexy/controlcenter/TileAnim;->BG_ON:[F

    invoke-static {v4, v3}, Ldev/flexy/controlcenter/TileAnim;->tab([FF)F

    move-result v11

    .line 418
    if-ne v0, v6, :cond_f6

    const v0, 0x40b33333    # 5.6f

    const v4, 0x4099999a    # 4.8f

    goto :goto_fc

    :cond_f6
    const v0, 0x40be6666    # 5.95f

    const v4, 0x40666666    # 3.6f

    :goto_fc
    invoke-static {v3, v0, v4}, Ldev/flexy/controlcenter/TileAnim;->expFrom(FFF)F

    move-result v0

    move v3, v0

    goto :goto_10e

    .line 420
    :cond_102
    sget-object v0, Ldev/flexy/controlcenter/TileAnim;->BG_OFF:[F

    invoke-static {v0, v3}, Ldev/flexy/controlcenter/TileAnim;->tab([FF)F

    move-result v11

    .line 421
    sget-object v0, Ldev/flexy/controlcenter/TileAnim;->GLYPH_OFF:[F

    invoke-static {v0, v3}, Ldev/flexy/controlcenter/TileAnim;->tab([FF)F

    move-result v3

    .line 424
    :cond_10e
    :goto_10e
    iget v0, v1, Ldev/flexy/controlcenter/TileAnim$St;->glyphFrom:F

    iget v4, v1, Ldev/flexy/controlcenter/TileAnim$St;->glyphFrom:F

    sub-float v4, v9, v4

    mul-float/2addr v4, v3

    add-float/2addr v0, v4

    iput v0, v1, Ldev/flexy/controlcenter/TileAnim$St;->glyph:F

    .line 425
    iget v0, v1, Ldev/flexy/controlcenter/TileAnim$St;->bgFrom:F

    iget v3, v1, Ldev/flexy/controlcenter/TileAnim$St;->bgFrom:F

    sub-float v3, v9, v3

    mul-float/2addr v3, v11

    add-float/2addr v0, v3

    iput v0, v1, Ldev/flexy/controlcenter/TileAnim$St;->bg:F

    .line 426
    nop

    .line 427
    const v0, 0x3fcccccd    # 1.6f

    cmpg-float v0, v2, v0

    if-gez v0, :cond_152

    .line 428
    float-to-double v2, v2

    const-wide v4, -0x3fe769e32d90c8c2L    # -6.146594322240899

    mul-double/2addr v4, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->exp(D)D

    move-result-wide v4

    .line 429
    sget-wide v10, Ldev/flexy/controlcenter/TileAnim;->ROT_WD:D

    mul-double/2addr v10, v2

    invoke-static {v10, v11}, Ljava/lang/Math;->cos(D)D

    move-result-wide v10

    const-wide v12, 0x4006818efa33c3d1L    # 2.8132609889075657

    sget-wide v14, Ldev/flexy/controlcenter/TileAnim;->ROT_WD:D

    div-double/2addr v12, v14

    sget-wide v14, Ldev/flexy/controlcenter/TileAnim;->ROT_WD:D

    mul-double/2addr v14, v2

    invoke-static {v14, v15}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    mul-double/2addr v12, v2

    add-double/2addr v10, v12

    mul-double/2addr v4, v10

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v2, v4

    double-to-float v5, v2

    .line 431
    :cond_152
    iget v2, v1, Ldev/flexy/controlcenter/TileAnim$St;->rotFrom:F

    iget v3, v1, Ldev/flexy/controlcenter/TileAnim$St;->rotFrom:F

    sub-float v3, v9, v3

    mul-float/2addr v3, v5

    add-float/2addr v2, v3

    iput v2, v1, Ldev/flexy/controlcenter/TileAnim$St;->rot:F

    .line 432
    if-gez v0, :cond_162

    .line 433
    invoke-virtual/range {p1 .. p1}, Ldev/flexy/controlcenter/CCView;->postInvalidateOnAnimation()V

    goto :goto_16a

    .line 435
    :cond_162
    iput-wide v7, v1, Ldev/flexy/controlcenter/TileAnim$St;->flipNs:J

    .line 436
    iput v9, v1, Ldev/flexy/controlcenter/TileAnim$St;->rot:F

    iput v9, v1, Ldev/flexy/controlcenter/TileAnim$St;->glyph:F

    iput v9, v1, Ldev/flexy/controlcenter/TileAnim$St;->bg:F

    .line 438
    :goto_16a
    return-object v1
.end method

.method static top(Ljava/util/List;Ldev/flexy/controlcenter/Module;)Ldev/flexy/controlcenter/Module;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldev/flexy/controlcenter/Module;",
            ">;",
            "Ldev/flexy/controlcenter/Module;",
            ")",
            "Ldev/flexy/controlcenter/Module;"
        }
    .end annotation

    .line 250
    if-nez p1, :cond_50

    if-nez p0, :cond_5

    goto :goto_50

    .line 254
    :cond_5
    nop

    .line 255
    nop

    .line 256
    const p1, 0x3a83126f    # 0.001f

    const/4 v0, 0x0

    const/4 v1, 0x0

    move v3, p1

    move-object v2, v0

    :goto_e
    :try_start_e
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v1, v4, :cond_48

    .line 257
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ldev/flexy/controlcenter/Module;

    .line 258
    if-nez v4, :cond_1d

    .line 259
    goto :goto_45

    .line 261
    :cond_1d
    iget-object v5, v4, Ldev/flexy/controlcenter/Module;->press:Ldev/flexy/controlcenter/Glass$Press;

    iget-object v5, v5, Ldev/flexy/controlcenter/Glass$Press;->progress:Ldev/flexy/controlcenter/Glass$Spring;

    iget v5, v5, Ldev/flexy/controlcenter/Glass$Spring;->value:F

    .line 262
    instance-of v6, v4, Ldev/flexy/controlcenter/SliderModule;

    if-eqz v6, :cond_3e

    cmpl-float v6, v5, p1

    if-gtz v6, :cond_3b

    iget v6, v4, Ldev/flexy/controlcenter/Module;->stretchY:F

    const/high16 v7, 0x3f800000    # 1.0f

    sub-float/2addr v6, v7

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6
    :try_end_34
    .catchall {:try_start_e .. :try_end_34} :catchall_49

    const v7, 0x3a03126f    # 5.0E-4f

    cmpl-float v6, v6, v7

    if-lez v6, :cond_3e

    .line 263
    :cond_3b
    const/high16 v6, 0x40000000    # 2.0f

    add-float/2addr v5, v6

    .line 265
    :cond_3e
    cmpl-float v6, v5, v3

    if-lez v6, :cond_45

    .line 266
    nop

    .line 267
    move-object v2, v4

    move v3, v5

    .line 256
    :cond_45
    :goto_45
    add-int/lit8 v1, v1, 0x1

    goto :goto_e

    .line 270
    :cond_48
    return-object v2

    .line 271
    :catchall_49
    move-exception p0

    .line 272
    const-string p1, "tile top"

    invoke-static {p1, p0}, Ldev/flexy/controlcenter/XLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 273
    return-object v0

    .line 251
    :cond_50
    :goto_50
    return-object p1
.end method

.method static up(Ldev/flexy/controlcenter/Glass$Press;)V
    .registers 3

    .line 287
    iget-boolean v0, p0, Ldev/flexy/controlcenter/Glass$Press;->bounce:Z

    if-eqz v0, :cond_11

    .line 288
    iget-object v0, p0, Ldev/flexy/controlcenter/Glass$Press;->progress:Ldev/flexy/controlcenter/Glass$Spring;

    sget v1, Ldev/flexy/controlcenter/TileAnim;->RELEASE_K:F

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Spring;->stiffness:F

    .line 289
    iget-object p0, p0, Ldev/flexy/controlcenter/Glass$Press;->progress:Ldev/flexy/controlcenter/Glass$Spring;

    const v0, 0x3eb851ec    # 0.36f

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Spring;->damping:F

    .line 291
    :cond_11
    return-void
.end method
