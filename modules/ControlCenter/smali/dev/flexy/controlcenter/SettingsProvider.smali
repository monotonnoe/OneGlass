.class public final Ldev/flexy/controlcenter/SettingsProvider;
.super Landroid/content/ContentProvider;
.source "SettingsProvider.java"


# static fields
.field static final BACKDROP:Ljava/lang/String; = "backdrop"

.field static final BACKDROP_CAPTURE:I = 0x1

.field static final BACKDROP_SYSTEM:I = 0x0

.field static final COL_APPS:Ljava/lang/String; = "apps"

.field static final COL_BACKDROP:Ljava/lang/String; = "backdrop"

.field static final COL_LANG:Ljava/lang/String; = "lang"

.field static final COL_MOTION:Ljava/lang/String; = "ios_motion"

.field static final COL_REFRACT:Ljava/lang/String; = "glass_refract"

.field static final FONT_NAME:Ljava/lang/String; = "font_name"

.field static final FONT_URI:Landroid/net/Uri;

.field static final LANG:Ljava/lang/String; = "lang"

.field static final MOTION:Ljava/lang/String; = "ios_motion"

.field static final MOTION_DEFAULT:I = 0x1

.field static final PREFS:Ljava/lang/String; = "controlcenter"

.field static final REFRACT:Ljava/lang/String; = "glass_refract"

.field static final REFRACT_DEFAULT:I

.field static final URI:Landroid/net/Uri;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 25
    const-string v0, "content://dev.flexy.controlcenter.settings"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/SettingsProvider;->URI:Landroid/net/Uri;

    .line 26
    const-string v0, "content://dev.flexy.controlcenter.settings/font"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Ldev/flexy/controlcenter/SettingsProvider;->FONT_URI:Landroid/net/Uri;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .prologue
    .line 24
    invoke-direct {p0}, Landroid/content/ContentProvider;-><init>()V

    return-void
.end method

.method static fontFile(Landroid/content/Context;)Ljava/io/File;
    .registers 4

    .prologue
    .line 59
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "symbols.font"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .registers 5

    .prologue
    .line 113
    const/4 v0, 0x0

    return v0
.end method

.method public getType(Landroid/net/Uri;)Ljava/lang/String;
    .registers 3

    .prologue
    .line 103
    const/4 v0, 0x0

    return-object v0
.end method

.method public insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .registers 4

    .prologue
    .line 108
    const/4 v0, 0x0

    return-object v0
.end method

.method public onCreate()Z
    .registers 2

    .prologue
    .line 64
    const/4 v0, 0x1

    return v0
.end method

.method public openFile(Landroid/net/Uri;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;
        }
    .end annotation

    .prologue
    .line 96
    invoke-virtual {p0}, Ldev/flexy/controlcenter/SettingsProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/SettingsProvider;->fontFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    .line 97
    const-string v1, "/font"

    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1a

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_20

    :cond_1a
    new-instance v0, Ljava/io/FileNotFoundException;

    invoke-direct {v0}, Ljava/io/FileNotFoundException;-><init>()V

    throw v0

    .line 98
    :cond_20
    const/high16 v1, 0x10000000

    invoke-static {v0, v1}, Landroid/os/ParcelFileDescriptor;->open(Ljava/io/File;I)Landroid/os/ParcelFileDescriptor;

    move-result-object v0

    return-object v0
.end method

.method public query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .registers 16

    .prologue
    invoke-virtual {p0}, Ldev/flexy/controlcenter/SettingsProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Ldev/flexy/controlcenter/Haptics;->query(Landroid/content/Context;Landroid/net/Uri;)Landroid/database/Cursor;

    move-result-object v0

    if-eqz v0, :haptics_not_haptic

    return-object v0

    :haptics_not_haptic
    .line 70
    new-instance v5, Landroid/database/MatrixCursor;

    const/4 v0, 0x6

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "font"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "lang"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "apps"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "backdrop"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "ios_motion"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "glass_refract"

    aput-object v2, v0, v1

    invoke-direct {v5, v0}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    .line 72
    invoke-virtual {p0}, Ldev/flexy/controlcenter/SettingsProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ldev/flexy/controlcenter/SettingsProvider;->fontFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v6

    .line 74
    const-string v3, ""

    .line 75
    const/4 v2, 0x0

    .line 76
    const/4 v1, 0x1

    .line 77
    const/4 v0, 0x0

    .line 80
    :try_start_33
    invoke-virtual {p0}, Ldev/flexy/controlcenter/SettingsProvider;->getContext()Landroid/content/Context;

    move-result-object v4

    const-string v7, "controlcenter"

    const/4 v8, 0x0

    invoke-virtual {v4, v7, v8}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v7

    .line 81
    const-string v4, "lang"

    const/4 v8, 0x0

    invoke-interface {v7, v4, v8}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    .line 82
    const-string v8, "backdrop"

    const/4 v9, 0x0

    invoke-interface {v7, v8, v9}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    .line 83
    const-string v8, "ios_motion"

    const/4 v9, 0x1

    invoke-interface {v7, v8, v9}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    if-eqz v1, :cond_9f

    const/4 v1, 0x1

    .line 84
    :goto_56
    const-string v8, "glass_refract"

    const/4 v9, 0x0

    invoke-interface {v7, v8, v9}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_a1

    const/4 v0, 0x1

    .line 85
    :goto_60
    invoke-interface {v7}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v7

    invoke-static {v7}, Ldev/flexy/controlcenter/CtlApps;->encode(Ljava/util/Map;)Ljava/lang/String;
    :try_end_67
    .catch Ljava/lang/Throwable; {:try_start_33 .. :try_end_67} :catch_a3

    move-result-object v3

    .line 89
    :goto_68
    const/4 v7, 0x6

    new-array v8, v7, [Ljava/lang/Object;

    const/4 v9, 0x0

    invoke-virtual {v6}, Ljava/io/File;->isFile()Z

    move-result v7

    if-eqz v7, :cond_a6

    invoke-virtual {v6}, Ljava/io/File;->lastModified()J

    move-result-wide v6

    :goto_76
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    aput-object v6, v8, v9

    const/4 v6, 0x1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v8, v6

    const/4 v4, 0x2

    aput-object v3, v8, v4

    const/4 v3, 0x3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v8, v3

    const/4 v2, 0x4

    # 2.94: bits of ios_motion: 4 = iOS 27 edge, 8..15 = glass transparency + 1 (GlassLook)
    invoke-virtual {p0}, Ldev/flexy/controlcenter/SettingsProvider;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-static {v6, v1}, Ldev/flexy/controlcenter/GlassLook;->packWith(Landroid/content/Context;I)I

    move-result v1

    .line 90
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v8, v2

    const/4 v1, 0x5

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v8, v1

    .line 89
    invoke-virtual {v5, v8}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 91
    return-object v5

    .line 83
    :cond_9f
    const/4 v1, 0x0

    goto :goto_56

    .line 84
    :cond_a1
    const/4 v0, 0x0

    goto :goto_60

    .line 86
    :catch_a3
    move-exception v4

    .line 87
    const/4 v4, 0x0

    goto :goto_68

    .line 89
    :cond_a6
    const-wide/16 v6, 0x0

    goto :goto_76
.end method

.method public update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .registers 7

    .prologue
    .line 118
    invoke-virtual {p0}, Ldev/flexy/controlcenter/SettingsProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    # 2.94: glass settings from the shell (GlassLook.update)
    invoke-static {v0, p2}, Ldev/flexy/controlcenter/GlassLook;->update(Landroid/content/Context;Landroid/content/ContentValues;)Z

    move-result v1

    if-eqz v1, :glass_no

    const/4 v1, 0x1

    return v1

    :glass_no
    invoke-static {v0, p1, p2}, Ldev/flexy/controlcenter/NcIcons;->update(Landroid/content/Context;Landroid/net/Uri;Landroid/content/ContentValues;)I

    move-result v0

    return v0
.end method

# 3.69: Glass by Owegv activation IPC (Owegv.call)
.method public call(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    .registers 5

    invoke-static {p0, p1, p2, p3}, Ldev/flexy/controlcenter/Owegv;->call(Landroid/content/ContentProvider;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v0

    return-object v0
.end method
