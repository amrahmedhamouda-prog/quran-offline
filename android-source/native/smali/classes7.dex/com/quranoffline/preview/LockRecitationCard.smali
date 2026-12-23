.class final Lcom/quranoffline/preview/LockRecitationCard;
.super Ljava/lang/Object;
.source "LockRecitationCard.java"


# static fields
.field static final NEXT:Ljava/lang/String; = "mushafi.NEXT_SURAH"

.field static final PREVIOUS:Ljava/lang/String; = "mushafi.PREVIOUS_SURAH"

.field static final STOP:Ljava/lang/String; = "mushafi.STOP"

.field private static artwork:Landroid/graphics/Bitmap;

.field private static attempted:Z


# direct methods
.method constructor <init>()V
    .registers 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static declared-synchronized art(Landroid/content/Context;)Landroid/graphics/Bitmap;
    .registers 4

    const-class v0, Lcom/quranoffline/preview/LockRecitationCard;

    monitor-enter v0

    .line 17
    :try_start_3
    sget-boolean v1, Lcom/quranoffline/preview/LockRecitationCard;->attempted:Z

    if-nez v1, :cond_38

    .line 18
    const/4 v1, 0x1

    sput-boolean v1, Lcom/quranoffline/preview/LockRecitationCard;->attempted:Z
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_3c

    .line 19
    const/4 v1, 0x0

    :try_start_b
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    const-string v2, "public/mushafi-icon-512.png"

    invoke-virtual {p0, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_15
    .catchall {:try_start_b .. :try_end_15} :catchall_2a

    :try_start_15
    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v2

    sput-object v2, Lcom/quranoffline/preview/LockRecitationCard;->artwork:Landroid/graphics/Bitmap;
    :try_end_1b
    .catchall {:try_start_15 .. :try_end_1b} :catchall_21

    if-eqz p0, :cond_38

    :try_start_1d
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_20
    .catchall {:try_start_1d .. :try_end_20} :catchall_2a

    goto :goto_38

    :catchall_21
    move-exception v2

    if-eqz p0, :cond_27

    :try_start_24
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    :cond_27
    throw v2
    :try_end_28
    .catchall {:try_start_24 .. :try_end_28} :catchall_28

    :catchall_28
    move-exception p0

    goto :goto_2c

    :catchall_2a
    move-exception p0

    move-object v2, v1

    :goto_2c
    if-eqz v2, :cond_34

    if-eq v2, p0, :cond_33

    :try_start_30
    invoke-virtual {v2, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_33
    move-object p0, v2

    :cond_34
    throw p0
    :try_end_35
    .catch Ljava/lang/Exception; {:try_start_30 .. :try_end_35} :catch_35
    .catchall {:try_start_30 .. :try_end_35} :catchall_3c

    .line 20
    :catch_35
    move-exception p0

    :try_start_36
    sput-object v1, Lcom/quranoffline/preview/LockRecitationCard;->artwork:Landroid/graphics/Bitmap;

    .line 22
    :cond_38
    :goto_38
    sget-object p0, Lcom/quranoffline/preview/LockRecitationCard;->artwork:Landroid/graphics/Bitmap;
    :try_end_3a
    .catchall {:try_start_36 .. :try_end_3a} :catchall_3c

    monitor-exit v0

    return-object p0

    .line 16
    :catchall_3c
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static compactActions(Landroid/app/Notification$Builder;Landroid/app/PendingIntent;Landroid/app/PendingIntent;)I
    .registers 6

    .line 31
    if-eqz p1, :cond_13

    new-instance v0, Landroid/app/Notification$Action$Builder;

    const v1, 0x1080025

    const-string v2, "\u0627\u0644\u0633\u0648\u0631\u0629 \u0627\u0644\u0633\u0627\u0628\u0642\u0629"

    invoke-direct {v0, v1, v2, p1}, Landroid/app/Notification$Action$Builder;-><init>(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)V

    invoke-virtual {v0}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    .line 32
    :cond_13
    if-eqz p2, :cond_26

    new-instance v0, Landroid/app/Notification$Action$Builder;

    const v1, 0x1080022

    const-string v2, "\u0627\u0644\u0633\u0648\u0631\u0629 \u0627\u0644\u062a\u0627\u0644\u064a\u0629"

    invoke-direct {v0, v1, v2, p2}, Landroid/app/Notification$Action$Builder;-><init>(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)V

    invoke-virtual {v0}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    .line 33
    :cond_26
    const/4 p0, 0x0

    if-eqz p1, :cond_2b

    const/4 p1, 0x1

    goto :goto_2c

    :cond_2b
    move p1, p0

    :goto_2c
    if-eqz p2, :cond_2f

    const/4 p0, 0x2

    :cond_2f
    or-int/2addr p0, p1

    return p0
.end method

.method static direction(Ljava/lang/String;)I
    .registers 2

    .line 38
    const-string v0, "mushafi.PREVIOUS_SURAH"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 p0, -0x1

    goto :goto_15

    :cond_a
    const-string v0, "mushafi.NEXT_SURAH"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_14

    const/4 p0, 0x1

    goto :goto_15

    :cond_14
    const/4 p0, 0x0

    :goto_15
    return p0
.end method

.method static expandedStop(Landroid/media/session/PlaybackState$Builder;)V
    .registers 4

    .line 29
    const-string v0, "\u0625\u063a\u0644\u0627\u0642"

    const v1, 0x1080038

    const-string v2, "mushafi.STOP"

    invoke-virtual {p0, v2, v0, v1}, Landroid/media/session/PlaybackState$Builder;->addCustomAction(Ljava/lang/String;Ljava/lang/String;I)Landroid/media/session/PlaybackState$Builder;

    return-void
.end method

.method static metadata(Landroid/media/MediaMetadata$Builder;Landroid/content/Context;)V
    .registers 3

    .line 25
    invoke-static {p1}, Lcom/quranoffline/preview/LockRecitationCard;->art(Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 26
    if-eqz p1, :cond_15

    const-string v0, "android.media.metadata.DISPLAY_ICON"

    invoke-virtual {p0, v0, p1}, Landroid/media/MediaMetadata$Builder;->putBitmap(Ljava/lang/String;Landroid/graphics/Bitmap;)Landroid/media/MediaMetadata$Builder;

    const-string v0, "android.media.metadata.ART"

    invoke-virtual {p0, v0, p1}, Landroid/media/MediaMetadata$Builder;->putBitmap(Ljava/lang/String;Landroid/graphics/Bitmap;)Landroid/media/MediaMetadata$Builder;

    const-string v0, "android.media.metadata.ALBUM_ART"

    invoke-virtual {p0, v0, p1}, Landroid/media/MediaMetadata$Builder;->putBitmap(Ljava/lang/String;Landroid/graphics/Bitmap;)Landroid/media/MediaMetadata$Builder;

    .line 27
    :cond_15
    return-void
.end method

.method static notificationArt(Landroid/app/Notification$Builder;Landroid/content/Context;)V
    .registers 2

    .line 28
    invoke-static {p1}, Lcom/quranoffline/preview/LockRecitationCard;->art(Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object p1

    if-eqz p1, :cond_9

    invoke-virtual {p0, p1}, Landroid/app/Notification$Builder;->setLargeIcon(Landroid/graphics/Bitmap;)Landroid/app/Notification$Builder;

    :cond_9
    return-void
.end method

.method static slots(I)[I
    .registers 5

    .line 36
    const/4 v0, 0x0

    const/4 v1, 0x3

    const/4 v2, 0x1

    const/4 v3, 0x2

    packed-switch p0, :pswitch_data_22

    new-array p0, v3, [I

    aput v2, p0, v2

    return-object p0

    :pswitch_c
    new-array p0, v1, [I

    aput v3, p0, v0

    aput v1, p0, v3

    return-object p0

    :pswitch_13
    new-array p0, v1, [I

    aput v3, p0, v2

    aput v2, p0, v3

    return-object p0

    :pswitch_1a
    new-array p0, v1, [I

    aput v3, p0, v0

    aput v2, p0, v3

    return-object p0

    nop

    :pswitch_data_22
    .packed-switch 0x1
        :pswitch_1a
        :pswitch_13
        :pswitch_c
    .end packed-switch
.end method
