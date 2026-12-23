.class final Lcom/quranoffline/preview/BundledAdhan;
.super Ljava/lang/Object;
.source "BundledAdhan.java"


# static fields
.field private static final ADAM_GAIN:F = 0.6308594f

.field private static final DIRECTORY:Ljava/lang/String; = "adhan/"


# direct methods
.method constructor <init>()V
    .registers 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static legacyFajrCached(Landroid/content/Context;)Z
    .registers 5

    .line 37
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v2, "mushafi-adhan-v1"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string p0, "malmo-240.webm"

    invoke-direct {v0, v1, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 38
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_25

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/32 v2, 0xc6f8e6

    cmp-long p0, v0, v2

    if-nez p0, :cond_25

    const/4 p0, 0x1

    return p0

    :cond_25
    const/4 p0, 0x0

    return p0
.end method

.method static declared-synchronized listenUrl(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-class v0, Lcom/quranoffline/preview/BundledAdhan;

    monitor-enter v0

    .line 50
    :try_start_3
    invoke-static {p1}, Lcom/quranoffline/preview/BundledAdhan;->name(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_105

    .line 52
    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v1

    .line 53
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "mushafi-adhan-bundled-v2-"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_20
    .catchall {:try_start_3 .. :try_end_20} :catchall_10d

    const/4 v3, 0x0

    .line 55
    :try_start_21
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "adhan/"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/content/res/AssetManager;->openFd(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object v4
    :try_end_37
    .catchall {:try_start_21 .. :try_end_37} :catchall_fb

    .line 56
    :try_start_37
    invoke-virtual {v4}, Landroid/content/res/AssetFileDescriptor;->getLength()J

    move-result-wide v5
    :try_end_3b
    .catchall {:try_start_37 .. :try_end_3b} :catchall_f4

    if-eqz v4, :cond_40

    .line 57
    :try_start_3d
    invoke-virtual {v4}, Landroid/content/res/AssetFileDescriptor;->close()V
    :try_end_40
    .catchall {:try_start_3d .. :try_end_40} :catchall_fb

    :cond_40
    const-wide/16 v7, 0x0

    cmp-long v4, v5, v7

    if-lez v4, :cond_ec

    .line 59
    :try_start_46
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_5e

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v9

    cmp-long v4, v9, v5

    if-nez v4, :cond_5e

    invoke-static {v2}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_5c
    .catchall {:try_start_46 .. :try_end_5c} :catchall_10d

    monitor-exit v0

    return-object p0

    .line 60
    :cond_5e
    :try_start_5e
    const-string v4, "mushafi-adhan-preview-"

    const-string v9, ".tmp"

    invoke-static {v4, v9, v1}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v1
    :try_end_66
    .catchall {:try_start_5e .. :try_end_66} :catchall_10d

    .line 63
    :try_start_66
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v9, "adhan/"

    invoke-direct {v4, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_7c
    .catchall {:try_start_66 .. :try_end_7c} :catchall_dd

    .line 64
    :try_start_7c
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_81
    .catchall {:try_start_7c .. :try_end_81} :catchall_cd

    const v4, 0x8000

    .line 65
    :try_start_84
    new-array v4, v4, [B

    .line 66
    :goto_86
    invoke-virtual {p0, v4}, Ljava/io/InputStream;->read([B)I

    move-result v9
    :try_end_8a
    .catchall {:try_start_84 .. :try_end_8a} :catchall_c7

    const/4 v10, -0x1

    if-ne v9, v10, :cond_b4

    .line 71
    :try_start_8d
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_90
    .catchall {:try_start_8d .. :try_end_90} :catchall_cd

    if-eqz p0, :cond_95

    :try_start_92
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_95
    .catchall {:try_start_92 .. :try_end_95} :catchall_dd

    :cond_95
    cmp-long p0, v7, v5

    if-nez p0, :cond_ac

    .line 72
    :try_start_99
    invoke-virtual {v1, v2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p0

    if-eqz p0, :cond_ac

    .line 73
    invoke-static {v2}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_a7
    .catchall {:try_start_99 .. :try_end_a7} :catchall_e7

    .line 75
    :try_start_a7
    invoke-virtual {v1}, Ljava/io/File;->delete()Z
    :try_end_aa
    .catchall {:try_start_a7 .. :try_end_aa} :catchall_10d

    .line 73
    monitor-exit v0

    return-object p0

    .line 72
    :cond_ac
    :try_start_ac
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Adhan preview unavailable"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_b4
    .catchall {:try_start_ac .. :try_end_b4} :catchall_e7

    :cond_b4
    int-to-long v10, v9

    add-long/2addr v7, v10

    cmp-long v10, v7, v5

    if-gtz v10, :cond_bf

    const/4 v10, 0x0

    .line 69
    :try_start_bb
    invoke-virtual {p1, v4, v10, v9}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_86

    .line 68
    :cond_bf
    new-instance v2, Ljava/io/IOException;

    const-string v3, "Invalid adhan recording length"

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_c7
    .catchall {:try_start_bb .. :try_end_c7} :catchall_c7

    :catchall_c7
    move-exception v2

    move-object v3, v2

    .line 71
    :try_start_c9
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V

    throw v3
    :try_end_cd
    .catchall {:try_start_c9 .. :try_end_cd} :catchall_cd

    :catchall_cd
    move-exception p1

    if-nez v3, :cond_d2

    move-object v3, p1

    goto :goto_d7

    :cond_d2
    if-eq v3, p1, :cond_d7

    :try_start_d4
    invoke-virtual {v3, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_d7
    :goto_d7
    if-eqz p0, :cond_dc

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    :cond_dc
    throw v3
    :try_end_dd
    .catchall {:try_start_d4 .. :try_end_dd} :catchall_dd

    :catchall_dd
    move-exception p0

    if-eqz v3, :cond_e6

    if-eq v3, p0, :cond_e5

    :try_start_e2
    invoke-virtual {v3, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_e5
    move-object p0, v3

    :cond_e6
    throw p0
    :try_end_e7
    .catchall {:try_start_e2 .. :try_end_e7} :catchall_e7

    :catchall_e7
    move-exception p0

    .line 75
    :try_start_e8
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 76
    throw p0

    .line 58
    :cond_ec
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Invalid adhan recording length"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_f4
    .catchall {:try_start_e8 .. :try_end_f4} :catchall_10d

    :catchall_f4
    move-exception v3

    if-eqz v4, :cond_fa

    .line 57
    :try_start_f7
    invoke-virtual {v4}, Landroid/content/res/AssetFileDescriptor;->close()V

    :cond_fa
    throw v3
    :try_end_fb
    .catchall {:try_start_f7 .. :try_end_fb} :catchall_fb

    :catchall_fb
    move-exception p0

    if-eqz v3, :cond_104

    if-eq v3, p0, :cond_103

    :try_start_100
    invoke-virtual {v3, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_103
    move-object p0, v3

    :cond_104
    throw p0

    .line 51
    :cond_105
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Unknown adhan recording"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :catchall_10d
    move-exception p0

    monitor-exit v0
    :try_end_10f
    .catchall {:try_start_100 .. :try_end_10f} :catchall_10d

    throw p0
.end method

.method private static name(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 17
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_56

    goto :goto_54

    :sswitch_c
    const-string v1, "adam-std-v1"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_15

    goto :goto_54

    .line 19
    :cond_15
    const-string p0, "beautiful.ogg"

    return-object p0

    .line 17
    :sswitch_18
    const-string v1, "makkah-selected-std-v1"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_21

    goto :goto_54

    .line 23
    :cond_21
    const-string p0, "makkah-selected-std-v1.m4a"

    return-object p0

    .line 17
    :sswitch_24
    const-string v1, "aaqib-std-v1"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2d

    goto :goto_54

    .line 18
    :cond_2d
    const-string p0, "aaqib-standard-clean-v2.mp3"

    return-object p0

    .line 17
    :sswitch_30
    const-string v1, "hamdy-std-v1"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_39

    goto :goto_54

    .line 21
    :cond_39
    const-string p0, "hamdy-std-v1.m4a"

    return-object p0

    .line 17
    :sswitch_3c
    const-string v1, "shaker-std-v1"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_45

    goto :goto_54

    .line 22
    :cond_45
    const-string p0, "shaker-std-v1.m4a"

    return-object p0

    .line 17
    :sswitch_48
    const-string v1, "malmo-fajr-v1"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_51

    goto :goto_54

    .line 20
    :cond_51
    const-string p0, "malmo-fajr-clean-v2.m4a"

    return-object p0

    :goto_54
    return-object v0

    nop

    :sswitch_data_56
    .sparse-switch
        -0x6899048e -> :sswitch_48
        -0x5d128eda -> :sswitch_3c
        -0x5677cd77 -> :sswitch_30
        -0x2b126b98 -> :sswitch_24
        0x4d105525 -> :sswitch_18
        0x576ca263 -> :sswitch_c
    .end sparse-switch
.end method

.method static ready(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 8

    .line 28
    invoke-static {p1}, Lcom/quranoffline/preview/BundledAdhan;->name(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_8

    return v0

    :cond_8
    const/4 v1, 0x0

    .line 30
    :try_start_9
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "adhan/"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->openFd(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object p0
    :try_end_1f
    .catchall {:try_start_9 .. :try_end_1f} :catchall_39

    .line 31
    :try_start_1f
    invoke-virtual {p0}, Landroid/content/res/AssetFileDescriptor;->getLength()J

    move-result-wide v2
    :try_end_23
    .catchall {:try_start_1f .. :try_end_23} :catchall_32

    const-wide/16 v4, 0x0

    cmp-long p1, v2, v4

    if-lez p1, :cond_2b

    const/4 p1, 0x1

    goto :goto_2c

    :cond_2b
    move p1, v0

    :goto_2c
    if-eqz p0, :cond_31

    .line 32
    :try_start_2e
    invoke-virtual {p0}, Landroid/content/res/AssetFileDescriptor;->close()V

    :cond_31
    return p1

    :catchall_32
    move-exception v1

    if-eqz p0, :cond_38

    invoke-virtual {p0}, Landroid/content/res/AssetFileDescriptor;->close()V

    :cond_38
    throw v1
    :try_end_39
    .catchall {:try_start_2e .. :try_end_39} :catchall_39

    :catchall_39
    move-exception p0

    if-eqz v1, :cond_42

    if-eq v1, p0, :cond_41

    :try_start_3e
    invoke-virtual {v1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_41
    move-object p0, v1

    :cond_42
    throw p0
    :try_end_43
    .catch Ljava/io/IOException; {:try_start_3e .. :try_end_43} :catch_43

    :catch_43
    return v0
.end method

.method static setDataSource(Landroid/content/Context;Landroid/media/MediaPlayer;Ljava/lang/String;)Ljava/lang/String;
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 41
    const-string v0, "adhan/"

    invoke-static {p2}, Lcom/quranoffline/preview/BundledAdhan;->name(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_61

    const/4 v2, 0x0

    .line 43
    :try_start_9
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Landroid/content/res/AssetManager;->openFd(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object p0
    :try_end_1d
    .catchall {:try_start_9 .. :try_end_1d} :catchall_56

    .line 44
    :try_start_1d
    invoke-virtual {p0}, Landroid/content/res/AssetFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v4

    invoke-virtual {p0}, Landroid/content/res/AssetFileDescriptor;->getStartOffset()J

    move-result-wide v5

    invoke-virtual {p0}, Landroid/content/res/AssetFileDescriptor;->getLength()J

    move-result-wide v7

    move-object v3, p1

    invoke-virtual/range {v3 .. v8}, Landroid/media/MediaPlayer;->setDataSource(Ljava/io/FileDescriptor;JJ)V
    :try_end_2d
    .catchall {:try_start_1d .. :try_end_2d} :catchall_4d

    if-eqz p0, :cond_32

    .line 45
    :try_start_2f
    invoke-virtual {p0}, Landroid/content/res/AssetFileDescriptor;->close()V
    :try_end_32
    .catchall {:try_start_2f .. :try_end_32} :catchall_56

    .line 46
    :cond_32
    const-string p0, "adam-std-v1"

    invoke-virtual {p0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_40

    const p0, 0x3f218000

    invoke-virtual {v3, p0, p0}, Landroid/media/MediaPlayer;->setVolume(FF)V

    .line 47
    :cond_40
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :catchall_4d
    move-exception v0

    move-object p1, v0

    move-object v2, p1

    if-eqz p0, :cond_55

    .line 45
    :try_start_52
    invoke-virtual {p0}, Landroid/content/res/AssetFileDescriptor;->close()V

    :cond_55
    throw v2
    :try_end_56
    .catchall {:try_start_52 .. :try_end_56} :catchall_56

    :catchall_56
    move-exception v0

    move-object p0, v0

    if-eqz v2, :cond_60

    if-eq v2, p0, :cond_5f

    invoke-virtual {v2, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5f
    move-object p0, v2

    :cond_60
    throw p0

    .line 42
    :cond_61
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Unknown adhan recording"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
