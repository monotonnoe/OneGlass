.class final Ldev/flexy/controlcenter/Glass$Look;
.super Ljava/lang/Object;
.source "Glass.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/flexy/controlcenter/Glass;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Look"
.end annotation


# instance fields
.field static CONN:Ldev/flexy/controlcenter/Glass$Look;

.field static CONN_PILL:Ldev/flexy/controlcenter/Glass$Look;

.field adapt:F

.field ambient:F

.field amountShare:F

.field brightness:F

.field contrast:F

.field depthEffect:F

.field dispersion:F

.field edgeBand:F

.field edgeRefract:Z

.field edgeWidth:F

.field erase:F

.field eraseExact:Z

.field gain:F

.field glowAlpha:F

.field glowAway:F

.field glowFalloff:F

.field heightShare:F

.field innerAlpha:F

.field innerOffsetY:F

.field innerRadius:F

.field refractionAmount:F

.field refractionHeight:F

.field rimAlpha:F

.field rimBlur:F

.field rimFalloff:F

.field rimStyle:I

.field rimWidth:F

.field ringAlpha:F

.field ringFade:F

.field ringWidth:F

.field saturation:F

.field shadowAlpha:F

.field shadowOffsetY:F

.field shadowRadius:F

.field solid:I

.field surface:I

.field tint:I

.field veil:I

.field zoom:F


# direct methods
.method constructor <init>()V
    .registers 6

    .prologue
    const v4, 0x3f99999a    # 1.2f

    const/4 v3, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    .line 992
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 996
    const/high16 v0, 0x40c00000    # 6.0f

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->refractionHeight:F

    .line 997
    const/high16 v0, 0x42200000    # 40.0f

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->refractionAmount:F

    .line 998
    const v0, 0x3ecccccd    # 0.4f

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->heightShare:F

    .line 999
    iput v4, p0, Ldev/flexy/controlcenter/Glass$Look;->amountShare:F

    .line 1000
    iput v2, p0, Ldev/flexy/controlcenter/Glass$Look;->depthEffect:F

    .line 1001
    iput v1, p0, Ldev/flexy/controlcenter/Glass$Look;->dispersion:F

    .line 1002
    iput v2, p0, Ldev/flexy/controlcenter/Glass$Look;->zoom:F

    .line 1005
    iput v1, p0, Ldev/flexy/controlcenter/Glass$Look;->brightness:F

    .line 1006
    iput v2, p0, Ldev/flexy/controlcenter/Glass$Look;->contrast:F

    .line 1007
    iput v4, p0, Ldev/flexy/controlcenter/Glass$Look;->saturation:F

    .line 1008
    iput v2, p0, Ldev/flexy/controlcenter/Glass$Look;->gain:F

    .line 1014
    iput v2, p0, Ldev/flexy/controlcenter/Glass$Look;->adapt:F

    .line 1016
    iput v3, p0, Ldev/flexy/controlcenter/Glass$Look;->tint:I

    .line 1018
    const v0, 0xfffffff

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->surface:I

    .line 1020
    const v0, 0x3f2b851f    # 0.67f

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->rimWidth:F

    .line 1021
    const/high16 v0, 0x3e800000    # 0.25f

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->rimBlur:F

    .line 1022
    const v0, 0x3f19999a    # 0.6f

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->rimAlpha:F

    .line 1023
    const/high16 v0, 0x40600000    # 3.5f

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->rimFalloff:F

    .line 1024
    iput v1, p0, Ldev/flexy/controlcenter/Glass$Look;->ambient:F

    .line 1026
    iput v3, p0, Ldev/flexy/controlcenter/Glass$Look;->rimStyle:I

    .line 1028
    const v0, 0x3e19999a    # 0.15f

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->glowAlpha:F

    .line 1029
    const/high16 v0, 0x40800000    # 4.0f

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->glowFalloff:F

    .line 1030
    const/high16 v0, 0x3f000000    # 0.5f

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->glowAway:F

    .line 1032
    const v0, 0x3eb33333    # 0.35f

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->ringAlpha:F

    .line 1033
    iput v2, p0, Ldev/flexy/controlcenter/Glass$Look;->ringWidth:F

    .line 1034
    iput v2, p0, Ldev/flexy/controlcenter/Glass$Look;->ringFade:F

    .line 1036
    iput v1, p0, Ldev/flexy/controlcenter/Glass$Look;->shadowRadius:F

    .line 1037
    iput v1, p0, Ldev/flexy/controlcenter/Glass$Look;->shadowOffsetY:F

    .line 1038
    iput v1, p0, Ldev/flexy/controlcenter/Glass$Look;->shadowAlpha:F

    .line 1039
    iput v1, p0, Ldev/flexy/controlcenter/Glass$Look;->innerRadius:F

    .line 1040
    iput v1, p0, Ldev/flexy/controlcenter/Glass$Look;->innerOffsetY:F

    .line 1041
    iput v1, p0, Ldev/flexy/controlcenter/Glass$Look;->innerAlpha:F

    .line 1047
    const v0, 0x3f666666    # 0.9f

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->erase:F

    .line 1055
    iput v3, p0, Ldev/flexy/controlcenter/Glass$Look;->veil:I

    .line 1057
    const v0, -0xcdcdca

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->solid:I

    .line 1062
    const v0, 0x3d75c28f    # 0.06f

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->edgeBand:F

    .line 1063
    const/high16 v0, 0x40000000    # 2.0f

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->edgeWidth:F

    return-void
.end method

.method static chrome()Ldev/flexy/controlcenter/Glass$Look;
    .registers 3

    .prologue
    const/4 v2, 0x0

    .line 1238
    invoke-static {}, Ldev/flexy/controlcenter/Glass$Look;->module()Ldev/flexy/controlcenter/Glass$Look;

    move-result-object v0

    .line 1242
    const v1, 0x27ffffff

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->surface:I

    .line 1243
    const v1, 0x3e3851ec    # 0.18f

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->erase:F

    .line 1244
    const v1, 0x3f07ae14    # 0.53f

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->gain:F

    .line 1245
    iput v2, v0, Ldev/flexy/controlcenter/Glass$Look;->rimAlpha:F

    .line 1246
    iput v2, v0, Ldev/flexy/controlcenter/Glass$Look;->glowAlpha:F

    .line 1247
    iput v2, v0, Ldev/flexy/controlcenter/Glass$Look;->ringAlpha:F

    .line 1248
    iput v2, v0, Ldev/flexy/controlcenter/Glass$Look;->edgeBand:F

    .line 1250
    const/4 v1, 0x0

    iput-boolean v1, v0, Ldev/flexy/controlcenter/Glass$Look;->edgeRefract:Z

    .line 1251
    return-object v0
.end method

.method static kyantButton(I)Ldev/flexy/controlcenter/Glass$Look;
    .registers 4

    .prologue
    const/high16 v2, 0x41c00000    # 24.0f

    .line 1337
    invoke-static {}, Ldev/flexy/controlcenter/Glass$Look;->kyantControlCenter()Ldev/flexy/controlcenter/Glass$Look;

    move-result-object v0

    .line 1338
    const/high16 v1, 0x41400000    # 12.0f

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->refractionHeight:F

    .line 1339
    iput v2, v0, Ldev/flexy/controlcenter/Glass$Look;->refractionAmount:F

    .line 1340
    const/4 v1, 0x0

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->depthEffect:F

    .line 1341
    const/4 v1, 0x0

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->surface:I

    .line 1342
    iput p0, v0, Ldev/flexy/controlcenter/Glass$Look;->tint:I

    .line 1343
    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->rimFalloff:F

    .line 1344
    iput v2, v0, Ldev/flexy/controlcenter/Glass$Look;->shadowRadius:F

    .line 1345
    const/high16 v1, 0x40800000    # 4.0f

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->shadowOffsetY:F

    .line 1346
    const v1, 0x3dcccccd    # 0.1f

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->shadowAlpha:F

    .line 1347
    return-object v0
.end method

.method static kyantControlCenter()Ldev/flexy/controlcenter/Glass$Look;
    .registers 5

    .prologue
    const/high16 v4, 0x41200000    # 10.0f

    const/high16 v3, 0x3f000000    # 0.5f

    const/4 v2, 0x0

    .line 1319
    new-instance v0, Ldev/flexy/controlcenter/Glass$Look;

    invoke-direct {v0}, Ldev/flexy/controlcenter/Glass$Look;-><init>()V

    .line 1320
    const/high16 v1, 0x41c00000    # 24.0f

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->refractionHeight:F

    .line 1321
    const/high16 v1, 0x42400000    # 48.0f

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->refractionAmount:F

    .line 1322
    iput v4, v0, Ldev/flexy/controlcenter/Glass$Look;->heightShare:F

    .line 1323
    iput v4, v0, Ldev/flexy/controlcenter/Glass$Look;->amountShare:F

    .line 1324
    const/high16 v1, 0x3fc00000    # 1.5f

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->saturation:F

    .line 1325
    const/high16 v1, 0xd000000

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->surface:I

    .line 1326
    iput v3, v0, Ldev/flexy/controlcenter/Glass$Look;->rimWidth:F

    .line 1327
    const/high16 v1, 0x3e800000    # 0.25f

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->rimBlur:F

    .line 1328
    iput v3, v0, Ldev/flexy/controlcenter/Glass$Look;->rimAlpha:F

    .line 1329
    const/high16 v1, 0x40000000    # 2.0f

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->rimFalloff:F

    .line 1330
    iput v2, v0, Ldev/flexy/controlcenter/Glass$Look;->glowAlpha:F

    .line 1331
    iput v2, v0, Ldev/flexy/controlcenter/Glass$Look;->ringAlpha:F

    .line 1332
    return-object v0
.end method

.method static menu()Ldev/flexy/controlcenter/Glass$Look;
    .registers 3

    .prologue
    const/high16 v2, 0x41c00000    # 24.0f

    .line 1300
    new-instance v0, Ldev/flexy/controlcenter/Glass$Look;

    invoke-direct {v0}, Ldev/flexy/controlcenter/Glass$Look;-><init>()V

    .line 1301
    const v1, 0x26ffffff

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->surface:I

    .line 1302
    const/high16 v1, 0x41000000    # 8.0f

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->refractionHeight:F

    .line 1303
    iput v2, v0, Ldev/flexy/controlcenter/Glass$Look;->refractionAmount:F

    .line 1304
    iput v2, v0, Ldev/flexy/controlcenter/Glass$Look;->shadowRadius:F

    .line 1305
    const/high16 v1, 0x40800000    # 4.0f

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->shadowOffsetY:F

    .line 1306
    const v1, 0x3dcccccd    # 0.1f

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->shadowAlpha:F

    .line 1307
    const/high16 v1, 0x3e800000    # 0.25f

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->dispersion:F

    .line 1311
    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->erase:F

    .line 1312
    const v1, 0x42737373

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->veil:I

    .line 1313
    const v1, -0xbcbcb9

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->solid:I

    .line 1314
    return-object v0
.end method

.method static module()Ldev/flexy/controlcenter/Glass$Look;
    .registers 3

    .prologue
    const/high16 v2, 0x3f800000    # 1.0f

    .line 1193
    new-instance v0, Ldev/flexy/controlcenter/Glass$Look;

    invoke-direct {v0}, Ldev/flexy/controlcenter/Glass$Look;-><init>()V

    .line 1195
    const v1, 0x3e4ccccd    # 0.2f

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->erase:F

    .line 1196
    const v1, 0x29ffffff

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->surface:I

    .line 1197
    const v1, 0x3f0a3d71    # 0.54f

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->gain:F

    .line 1198
    const v1, -0xe9e9e6

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->solid:I

    .line 1199
    const v1, 0x3e92f1aa    # 0.287f

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->rimWidth:F

    const v1, 0x3e970a3d    # 0.295f

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->rimBlur:F

    const v1, 0x40c428f6    # 6.13f

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->rimFalloff:F

    const v1, 0x3dc49ba6    # 0.096f

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->ambient:F

    .line 1200
    const v1, 0x3eb78d50    # 0.3585f

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->rimAlpha:F

    .line 1201
    const/high16 v1, 0x3e800000    # 0.25f

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->glowAlpha:F

    .line 1202
    const v1, 0x3f87ae14    # 1.06f

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->glowFalloff:F

    .line 1203
    iput v2, v0, Ldev/flexy/controlcenter/Glass$Look;->glowAway:F

    .line 1204
    iput v2, v0, Ldev/flexy/controlcenter/Glass$Look;->ringAlpha:F

    .line 1205
    const v1, 0x3f19999a    # 0.6f

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->ringWidth:F

    .line 1207
    const/4 v1, 0x1

    iput-boolean v1, v0, Ldev/flexy/controlcenter/Glass$Look;->edgeRefract:Z

    .line 1208
    return-object v0
.end method

# 3.29: the connectivity page's glass rim, fitted to the iOS 26 Connectivity screenshot (tiles and pills at once)
.method static conn()Ldev/flexy/controlcenter/Glass$Look;
    .registers 3

    invoke-static {}, Ldev/flexy/controlcenter/Glass$Look;->module()Ldev/flexy/controlcenter/Glass$Look;

    move-result-object v0

    const v1, 0x40a1eb85    # 5.06f

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->rimFalloff:F

    const v1, 0x3ec9374c    # 0.393f

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->rimAlpha:F

    const v1, 0x3e83126f    # 0.256f

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->glowAlpha:F

    const v1, 0x3f866666    # 1.05f

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->glowFalloff:F

    return-object v0
.end method

# 3.31: the Connectivity page's pills, fitted to the user's iOS 26 Airplane/VPN crops: area and peak of the rim, 0-90 deg, top and bottom apart
.method static connPill()Ldev/flexy/controlcenter/Glass$Look;
    .registers 3

    invoke-static {}, Ldev/flexy/controlcenter/Glass$Look;->module()Ldev/flexy/controlcenter/Glass$Look;

    move-result-object v0

    const v1, 0x3dc9ba5e    # 0.0985f

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->ambient:F

    const v1, 0x40ad9097    # 5.4239f

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->rimFalloff:F

    const v1, 0x3ea7381d    # 0.3266f

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->rimAlpha:F

    const v1, 0x3e200d1b    # 0.1563f

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->glowAlpha:F

    const v1, 0x3fbab368    # 1.4586f

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->glowFalloff:F

    const v1, 0x3f0db22d    # 0.5535f

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->glowAway:F

    const v1, 0x3e872b02    # 0.264f

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->rimWidth:F

    const v1, 0x3d4ccccd    # 0.05f

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->rimBlur:F

    return-object v0
.end method

.method static connPillShared()Ldev/flexy/controlcenter/Glass$Look;
    .registers 1

    sget-object v0, Ldev/flexy/controlcenter/Glass$Look;->CONN_PILL:Ldev/flexy/controlcenter/Glass$Look;

    if-nez v0, :done

    invoke-static {}, Ldev/flexy/controlcenter/Glass$Look;->connPill()Ldev/flexy/controlcenter/Glass$Look;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/Glass$Look;->CONN_PILL:Ldev/flexy/controlcenter/Glass$Look;

    :done
    return-object v0
.end method

.method static connShared()Ldev/flexy/controlcenter/Glass$Look;
    .registers 1

    sget-object v0, Ldev/flexy/controlcenter/Glass$Look;->CONN:Ldev/flexy/controlcenter/Glass$Look;

    if-nez v0, :done

    invoke-static {}, Ldev/flexy/controlcenter/Glass$Look;->conn()Ldev/flexy/controlcenter/Glass$Look;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/Glass$Look;->CONN:Ldev/flexy/controlcenter/Glass$Look;

    :done
    return-object v0
.end method

.method static searchField()Ldev/flexy/controlcenter/Glass$Look;
    .registers 3

    .prologue
    const/4 v2, 0x0

    .line 1218
    invoke-static {}, Ldev/flexy/controlcenter/Glass$Look;->module()Ldev/flexy/controlcenter/Glass$Look;

    move-result-object v0

    .line 1219
    const/4 v1, 0x0

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->erase:F

    .line 1220
    const/4 v1, 0x1

    iput-boolean v1, v0, Ldev/flexy/controlcenter/Glass$Look;->eraseExact:Z

    .line 1221
    const v1, 0xffffff

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->surface:I

    .line 1222
    iput v2, v0, Ldev/flexy/controlcenter/Glass$Look;->solid:I

    .line 1223
    iput-boolean v2, v0, Ldev/flexy/controlcenter/Glass$Look;->edgeRefract:Z

    .line 1227
    const v1, 0x3e666666    # 0.225f

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->rimAlpha:F

    .line 1228
    const/high16 v1, 0x3e000000    # 0.125f

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->glowAlpha:F

    .line 1229
    return-object v0
.end method

.method static selectedColor(I)Ldev/flexy/controlcenter/Glass$Look;
    .registers 5

    .prologue
    const/high16 v3, 0x3fc00000    # 1.5f

    const/high16 v2, 0x3f800000    # 1.0f

    .line 1283
    new-instance v0, Ldev/flexy/controlcenter/Glass$Look;

    invoke-direct {v0}, Ldev/flexy/controlcenter/Glass$Look;-><init>()V

    .line 1284
    const/high16 v1, -0x1000000

    or-int/2addr v1, p0

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->tint:I

    .line 1285
    const v1, 0x14ffffff

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->surface:I

    .line 1286
    iput v3, v0, Ldev/flexy/controlcenter/Glass$Look;->saturation:F

    .line 1288
    iput v2, v0, Ldev/flexy/controlcenter/Glass$Look;->ringAlpha:F

    .line 1289
    const v1, 0x3f19999a    # 0.6f

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->ringWidth:F

    .line 1290
    const/high16 v1, 0x3f400000    # 0.75f

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->rimWidth:F

    .line 1291
    iput v3, v0, Ldev/flexy/controlcenter/Glass$Look;->glowFalloff:F

    .line 1292
    iput v2, v0, Ldev/flexy/controlcenter/Glass$Look;->glowAway:F

    .line 1294
    const/4 v1, 0x1

    iput-boolean v1, v0, Ldev/flexy/controlcenter/Glass$Look;->edgeRefract:Z

    .line 1295
    return-object v0
.end method

.method static selectedWhite()Ldev/flexy/controlcenter/Glass$Look;
    .registers 3

    .prologue
    const/high16 v2, 0x3f800000    # 1.0f

    .line 1260
    new-instance v0, Ldev/flexy/controlcenter/Glass$Look;

    invoke-direct {v0}, Ldev/flexy/controlcenter/Glass$Look;-><init>()V

    .line 1261
    const v1, -0x7000001

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->surface:I

    .line 1262
    const v1, 0x3d4ccccd    # 0.05f

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->glowAlpha:F

    .line 1264
    const/4 v1, 0x0

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->erase:F

    .line 1265
    const v1, 0x3ca3d70a    # 0.02f

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->edgeBand:F

    .line 1268
    iput v2, v0, Ldev/flexy/controlcenter/Glass$Look;->ringAlpha:F

    .line 1269
    const v1, 0x3f19999a    # 0.6f

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->ringWidth:F

    .line 1272
    const/high16 v1, 0x3f400000    # 0.75f

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->rimWidth:F

    .line 1273
    const/high16 v1, 0x3fc00000    # 1.5f

    iput v1, v0, Ldev/flexy/controlcenter/Glass$Look;->glowFalloff:F

    .line 1274
    iput v2, v0, Ldev/flexy/controlcenter/Glass$Look;->glowAway:F

    .line 1277
    const/4 v1, 0x1

    iput-boolean v1, v0, Ldev/flexy/controlcenter/Glass$Look;->edgeRefract:Z

    .line 1278
    return-object v0
.end method


# virtual methods
.method copy()Ldev/flexy/controlcenter/Glass$Look;
    .registers 2

    .prologue
    .line 1073
    new-instance v0, Ldev/flexy/controlcenter/Glass$Look;

    invoke-direct {v0}, Ldev/flexy/controlcenter/Glass$Look;-><init>()V

    .line 1074
    invoke-virtual {v0, p0}, Ldev/flexy/controlcenter/Glass$Look;->set(Ldev/flexy/controlcenter/Glass$Look;)Ldev/flexy/controlcenter/Glass$Look;

    .line 1075
    return-object v0
.end method

.method lerp(Ldev/flexy/controlcenter/Glass$Look;Ldev/flexy/controlcenter/Glass$Look;F)Ldev/flexy/controlcenter/Glass$Look;
    .registers 8

    .prologue
    const/4 v2, 0x0

    .line 1123
    invoke-virtual {p0, p1}, Ldev/flexy/controlcenter/Glass$Look;->set(Ldev/flexy/controlcenter/Glass$Look;)Ldev/flexy/controlcenter/Glass$Look;

    .line 1124
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->refractionHeight:F

    iget v1, p2, Ldev/flexy/controlcenter/Glass$Look;->refractionHeight:F

    # invokes: Ldev/flexy/controlcenter/Glass;->mix(FFF)F
    invoke-static {v0, v1, p3}, Ldev/flexy/controlcenter/Glass;->access$000(FFF)F

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->refractionHeight:F

    .line 1125
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->refractionAmount:F

    iget v1, p2, Ldev/flexy/controlcenter/Glass$Look;->refractionAmount:F

    # invokes: Ldev/flexy/controlcenter/Glass;->mix(FFF)F
    invoke-static {v0, v1, p3}, Ldev/flexy/controlcenter/Glass;->access$000(FFF)F

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->refractionAmount:F

    .line 1126
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->depthEffect:F

    iget v1, p2, Ldev/flexy/controlcenter/Glass$Look;->depthEffect:F

    # invokes: Ldev/flexy/controlcenter/Glass;->mix(FFF)F
    invoke-static {v0, v1, p3}, Ldev/flexy/controlcenter/Glass;->access$000(FFF)F

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->depthEffect:F

    .line 1127
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->dispersion:F

    iget v1, p2, Ldev/flexy/controlcenter/Glass$Look;->dispersion:F

    # invokes: Ldev/flexy/controlcenter/Glass;->mix(FFF)F
    invoke-static {v0, v1, p3}, Ldev/flexy/controlcenter/Glass;->access$000(FFF)F

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->dispersion:F

    .line 1128
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->zoom:F

    iget v1, p2, Ldev/flexy/controlcenter/Glass$Look;->zoom:F

    # invokes: Ldev/flexy/controlcenter/Glass;->mix(FFF)F
    invoke-static {v0, v1, p3}, Ldev/flexy/controlcenter/Glass;->access$000(FFF)F

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->zoom:F

    .line 1129
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->brightness:F

    iget v1, p2, Ldev/flexy/controlcenter/Glass$Look;->brightness:F

    # invokes: Ldev/flexy/controlcenter/Glass;->mix(FFF)F
    invoke-static {v0, v1, p3}, Ldev/flexy/controlcenter/Glass;->access$000(FFF)F

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->brightness:F

    .line 1130
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->contrast:F

    iget v1, p2, Ldev/flexy/controlcenter/Glass$Look;->contrast:F

    # invokes: Ldev/flexy/controlcenter/Glass;->mix(FFF)F
    invoke-static {v0, v1, p3}, Ldev/flexy/controlcenter/Glass;->access$000(FFF)F

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->contrast:F

    .line 1131
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->saturation:F

    iget v1, p2, Ldev/flexy/controlcenter/Glass$Look;->saturation:F

    # invokes: Ldev/flexy/controlcenter/Glass;->mix(FFF)F
    invoke-static {v0, v1, p3}, Ldev/flexy/controlcenter/Glass;->access$000(FFF)F

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->saturation:F

    .line 1132
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->gain:F

    iget v1, p2, Ldev/flexy/controlcenter/Glass$Look;->gain:F

    # invokes: Ldev/flexy/controlcenter/Glass;->mix(FFF)F
    invoke-static {v0, v1, p3}, Ldev/flexy/controlcenter/Glass;->access$000(FFF)F

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->gain:F

    .line 1133
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->adapt:F

    iget v1, p2, Ldev/flexy/controlcenter/Glass$Look;->adapt:F

    # invokes: Ldev/flexy/controlcenter/Glass;->mix(FFF)F
    invoke-static {v0, v1, p3}, Ldev/flexy/controlcenter/Glass;->access$000(FFF)F

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->adapt:F

    .line 1134
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->tint:I

    iget v1, p2, Ldev/flexy/controlcenter/Glass$Look;->tint:I

    # invokes: Ldev/flexy/controlcenter/Glass;->mixColor(IIF)I
    invoke-static {v0, v1, p3}, Ldev/flexy/controlcenter/Glass;->access$100(IIF)I

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->tint:I

    .line 1135
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->surface:I

    iget v1, p2, Ldev/flexy/controlcenter/Glass$Look;->surface:I

    # invokes: Ldev/flexy/controlcenter/Glass;->mixColor(IIF)I
    invoke-static {v0, v1, p3}, Ldev/flexy/controlcenter/Glass;->access$100(IIF)I

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->surface:I

    .line 1136
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->rimAlpha:F

    iget v1, p2, Ldev/flexy/controlcenter/Glass$Look;->rimAlpha:F

    # invokes: Ldev/flexy/controlcenter/Glass;->mix(FFF)F
    invoke-static {v0, v1, p3}, Ldev/flexy/controlcenter/Glass;->access$000(FFF)F

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->rimAlpha:F

    .line 1137
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->glowAlpha:F

    iget v1, p2, Ldev/flexy/controlcenter/Glass$Look;->glowAlpha:F

    # invokes: Ldev/flexy/controlcenter/Glass;->mix(FFF)F
    invoke-static {v0, v1, p3}, Ldev/flexy/controlcenter/Glass;->access$000(FFF)F

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->glowAlpha:F

    .line 1138
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->ringAlpha:F

    iget v1, p2, Ldev/flexy/controlcenter/Glass$Look;->ringAlpha:F

    # invokes: Ldev/flexy/controlcenter/Glass;->mix(FFF)F
    invoke-static {v0, v1, p3}, Ldev/flexy/controlcenter/Glass;->access$000(FFF)F

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->ringAlpha:F

    .line 1139
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->shadowAlpha:F

    iget v1, p2, Ldev/flexy/controlcenter/Glass$Look;->shadowAlpha:F

    # invokes: Ldev/flexy/controlcenter/Glass;->mix(FFF)F
    invoke-static {v0, v1, p3}, Ldev/flexy/controlcenter/Glass;->access$000(FFF)F

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->shadowAlpha:F

    .line 1140
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->innerAlpha:F

    iget v1, p2, Ldev/flexy/controlcenter/Glass$Look;->innerAlpha:F

    # invokes: Ldev/flexy/controlcenter/Glass;->mix(FFF)F
    invoke-static {v0, v1, p3}, Ldev/flexy/controlcenter/Glass;->access$000(FFF)F

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->innerAlpha:F

    .line 1141
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->erase:F

    iget v1, p2, Ldev/flexy/controlcenter/Glass$Look;->erase:F

    # invokes: Ldev/flexy/controlcenter/Glass;->mix(FFF)F
    invoke-static {v0, v1, p3}, Ldev/flexy/controlcenter/Glass;->access$000(FFF)F

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->erase:F

    .line 1143
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->veil:I

    if-eqz v0, :cond_ef

    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->veil:I

    .line 1144
    :goto_be
    iget v1, p2, Ldev/flexy/controlcenter/Glass$Look;->veil:I

    if-eqz v1, :cond_f2

    iget v1, p2, Ldev/flexy/controlcenter/Glass$Look;->veil:I

    .line 1145
    :goto_c4
    iget v3, p1, Ldev/flexy/controlcenter/Glass$Look;->veil:I

    if-nez v3, :cond_f5

    iget v3, p2, Ldev/flexy/controlcenter/Glass$Look;->veil:I

    if-nez v3, :cond_f5

    move v0, v2

    :goto_cd
    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->veil:I

    .line 1146
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->solid:I

    iget v1, p2, Ldev/flexy/controlcenter/Glass$Look;->solid:I

    # invokes: Ldev/flexy/controlcenter/Glass;->mixColor(IIF)I
    invoke-static {v0, v1, p3}, Ldev/flexy/controlcenter/Glass;->access$100(IIF)I

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->solid:I

    .line 1147
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->edgeBand:F

    iget v1, p2, Ldev/flexy/controlcenter/Glass$Look;->edgeBand:F

    # invokes: Ldev/flexy/controlcenter/Glass;->mix(FFF)F
    invoke-static {v0, v1, p3}, Ldev/flexy/controlcenter/Glass;->access$000(FFF)F

    move-result v0

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->edgeBand:F

    .line 1151
    iget-boolean v0, p1, Ldev/flexy/controlcenter/Glass$Look;->edgeRefract:Z

    if-eqz v0, :cond_ec

    iget-boolean v0, p2, Ldev/flexy/controlcenter/Glass$Look;->edgeRefract:Z

    if-eqz v0, :cond_ec

    const/4 v2, 0x1

    :cond_ec
    iput-boolean v2, p0, Ldev/flexy/controlcenter/Glass$Look;->edgeRefract:Z

    .line 1152
    return-object p0

    .line 1143
    :cond_ef
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->surface:I

    goto :goto_be

    .line 1144
    :cond_f2
    iget v1, p2, Ldev/flexy/controlcenter/Glass$Look;->surface:I

    goto :goto_c4

    .line 1145
    :cond_f5
    # invokes: Ldev/flexy/controlcenter/Glass;->mixColor(IIF)I
    invoke-static {v0, v1, p3}, Ldev/flexy/controlcenter/Glass;->access$100(IIF)I

    move-result v0

    goto :goto_cd
.end method

.method set(Ldev/flexy/controlcenter/Glass$Look;)Ldev/flexy/controlcenter/Glass$Look;
    .registers 3

    .prologue
    .line 1079
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->refractionHeight:F

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->refractionHeight:F

    .line 1080
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->refractionAmount:F

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->refractionAmount:F

    .line 1081
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->heightShare:F

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->heightShare:F

    .line 1082
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->amountShare:F

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->amountShare:F

    .line 1083
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->depthEffect:F

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->depthEffect:F

    .line 1084
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->dispersion:F

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->dispersion:F

    .line 1085
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->zoom:F

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->zoom:F

    .line 1086
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->brightness:F

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->brightness:F

    .line 1087
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->contrast:F

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->contrast:F

    .line 1088
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->saturation:F

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->saturation:F

    .line 1089
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->gain:F

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->gain:F

    .line 1090
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->adapt:F

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->adapt:F

    .line 1091
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->tint:I

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->tint:I

    .line 1092
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->surface:I

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->surface:I

    .line 1093
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->rimWidth:F

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->rimWidth:F

    .line 1094
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->rimBlur:F

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->rimBlur:F

    .line 1095
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->rimAlpha:F

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->rimAlpha:F

    .line 1096
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->rimFalloff:F

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->rimFalloff:F

    .line 1097
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->ambient:F

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->ambient:F

    .line 1098
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->rimStyle:I

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->rimStyle:I

    .line 1099
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->glowAlpha:F

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->glowAlpha:F

    .line 1100
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->glowFalloff:F

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->glowFalloff:F

    .line 1101
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->glowAway:F

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->glowAway:F

    .line 1102
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->ringAlpha:F

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->ringAlpha:F

    .line 1103
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->ringWidth:F

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->ringWidth:F

    .line 1104
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->ringFade:F

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->ringFade:F

    .line 1105
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->shadowRadius:F

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->shadowRadius:F

    .line 1106
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->shadowOffsetY:F

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->shadowOffsetY:F

    .line 1107
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->shadowAlpha:F

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->shadowAlpha:F

    .line 1108
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->innerRadius:F

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->innerRadius:F

    .line 1109
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->innerOffsetY:F

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->innerOffsetY:F

    .line 1110
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->innerAlpha:F

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->innerAlpha:F

    .line 1111
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->erase:F

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->erase:F

    .line 1112
    iget-boolean v0, p1, Ldev/flexy/controlcenter/Glass$Look;->eraseExact:Z

    iput-boolean v0, p0, Ldev/flexy/controlcenter/Glass$Look;->eraseExact:Z

    .line 1113
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->veil:I

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->veil:I

    .line 1114
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->solid:I

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->solid:I

    .line 1115
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->edgeBand:F

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->edgeBand:F

    .line 1116
    iget v0, p1, Ldev/flexy/controlcenter/Glass$Look;->edgeWidth:F

    iput v0, p0, Ldev/flexy/controlcenter/Glass$Look;->edgeWidth:F

    .line 1117
    iget-boolean v0, p1, Ldev/flexy/controlcenter/Glass$Look;->edgeRefract:Z

    iput-boolean v0, p0, Ldev/flexy/controlcenter/Glass$Look;->edgeRefract:Z

    .line 1118
    return-object p0
.end method
