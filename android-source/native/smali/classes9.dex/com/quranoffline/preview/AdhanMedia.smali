.class final Lcom/quranoffline/preview/AdhanMedia;
.super Ljava/lang/Object;
.source "AdhanMedia.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/quranoffline/preview/AdhanMedia$Source;
    }
.end annotation


# static fields
.field private static final ADAM:Lcom/quranoffline/preview/AdhanMedia$Source;

.field static final DEFAULT_ASSET:Ljava/lang/String; = "adhan/aaqib-standard-clean-v2.mp3"

.field private static final MALMO:Lcom/quranoffline/preview/AdhanMedia$Source;


# direct methods
.method static constructor <clinit>()V
    .registers 9

    .line 23
    new-instance v0, Lcom/quranoffline/preview/AdhanMedia$Source;

    const-string v6, "35fe06b08fe80505c550c33fed8a783fa9901ddc81ac884958b4be048f5b2a79"

    const-string v7, "application/ogg"

    const-string v1, "adam-std-v1"

    const-string v2, "beautiful.ogg"

    const-string v3, "asset:adhan/beautiful.ogg"

    const-wide/32 v4, 0x12c0e8

    invoke-direct/range {v0 .. v7}, Lcom/quranoffline/preview/AdhanMedia$Source;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/quranoffline/preview/AdhanMedia;->ADAM:Lcom/quranoffline/preview/AdhanMedia$Source;

    .line 24
    new-instance v1, Lcom/quranoffline/preview/AdhanMedia$Source;

    const-string v7, "a7c0ade2f03adcba2c817679b8c762b198c7f66f4e2ea34e3dc157c09484109c"

    const-string v8, "audio/mp4"

    const-string v2, "malmo-fajr-v1"

    const-string v3, "malmo-fajr-clean-v2.m4a"

    const-string v4, "asset:adhan/malmo-fajr-clean-v2.m4a"

    const-wide/32 v5, 0x34d7f7

    invoke-direct/range {v1 .. v8}, Lcom/quranoffline/preview/AdhanMedia$Source;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;)V

    sput-object v1, Lcom/quranoffline/preview/AdhanMedia;->MALMO:Lcom/quranoffline/preview/AdhanMedia$Source;

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static checkCodec(Ljava/io/File;)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 43
    const-string v0, "durationUs"

    new-instance v1, Landroid/media/MediaExtractor;

    invoke-direct {v1}, Landroid/media/MediaExtractor;-><init>()V

    :try_start_7
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroid/media/MediaExtractor;->setDataSource(Ljava/lang/String;)V

    const/4 p0, 0x0

    :goto_f
    invoke-virtual {v1}, Landroid/media/MediaExtractor;->getTrackCount()I

    move-result v2

    if-ge p0, v2, :cond_49

    invoke-virtual {v1, p0}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object v2

    const-string v3, "mime"

    invoke-virtual {v2, v3}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v0}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v4

    const-wide/16 v5, 0x0

    if-eqz v4, :cond_2c

    invoke-virtual {v2, v0}, Landroid/media/MediaFormat;->getLong(Ljava/lang/String;)J

    move-result-wide v7

    goto :goto_2d

    :cond_2c
    move-wide v7, v5

    :goto_2d
    if-eqz v3, :cond_46

    const-string v2, "audio/"

    invoke-virtual {v3, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2
    :try_end_35
    .catchall {:try_start_7 .. :try_end_35} :catchall_51

    if-eqz v2, :cond_46

    cmp-long v2, v7, v5

    if-lez v2, :cond_46

    const-wide/32 v2, 0x11e1a300

    cmp-long v2, v7, v2

    if-gtz v2, :cond_46

    invoke-virtual {v1}, Landroid/media/MediaExtractor;->release()V

    return-void

    :cond_46
    add-int/lit8 p0, p0, 0x1

    goto :goto_f

    :cond_49
    :try_start_49
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Audio format not supported on this device"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_51
    .catchall {:try_start_49 .. :try_end_51} :catchall_51

    :catchall_51
    move-exception p0

    invoke-virtual {v1}, Landroid/media/MediaExtractor;->release()V

    throw p0
.end method

.method private static dir(Landroid/content/Context;)Ljava/io/File;
    .registers 3

    .line 26
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "mushafi-adhan-v1"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method static download(Landroid/content/Context;Lcom/quranoffline/preview/AdhanMedia$Source;Ljava/util/concurrent/atomic/AtomicBoolean;)V
    .registers 5

    iget-object v0, p1, Lcom/quranoffline/preview/AdhanMedia$Source;->id:Ljava/lang/String;

    invoke-static {p0, v0}, Lcom/quranoffline/preview/BundledAdhan;->ready(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_10

    new-instance v0, Ljava/io/IOException;

    const-string v1, "Bundled adhan recording not available"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_10
    return-void
.end method

.method private static file(Landroid/content/Context;Lcom/quranoffline/preview/AdhanMedia$Source;)Ljava/io/File;
    .registers 3

    .line 27
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lcom/quranoffline/preview/AdhanMedia;->dir(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    iget-object p1, p1, Lcom/quranoffline/preview/AdhanMedia$Source;->file:Ljava/lang/String;

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method static listenUrl(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    invoke-static {p0, p1}, Lcom/quranoffline/preview/BundledAdhan;->listenUrl(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static ready(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 2

    invoke-static {p0, p1}, Lcom/quranoffline/preview/BundledAdhan;->ready(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static setDataSource(Landroid/content/Context;Landroid/media/MediaPlayer;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    invoke-static {p0, p1, p2}, Lcom/quranoffline/preview/BundledAdhan;->setDataSource(Landroid/content/Context;Landroid/media/MediaPlayer;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static source(Ljava/lang/String;)Lcom/quranoffline/preview/AdhanMedia$Source;
    .registers 9

    .line 25
    const-string v0, "adam-std-v1"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    sget-object p0, Lcom/quranoffline/preview/AdhanMedia;->ADAM:Lcom/quranoffline/preview/AdhanMedia$Source;

    return-object p0

    :cond_b
    const-string v0, "malmo-fajr-v1"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    sget-object p0, Lcom/quranoffline/preview/AdhanMedia;->MALMO:Lcom/quranoffline/preview/AdhanMedia$Source;

    return-object p0

    :cond_16
    invoke-static {p0}, Lcom/quranoffline/preview/AdhanUserVoices;->approved(Ljava/lang/String;)Lcom/quranoffline/preview/AdhanUserVoices$Entry;

    move-result-object p0

    if-nez p0, :cond_1e

    const/4 p0, 0x0

    return-object p0

    :cond_1e
    new-instance v0, Lcom/quranoffline/preview/AdhanMedia$Source;

    iget-object v1, p0, Lcom/quranoffline/preview/AdhanUserVoices$Entry;->id:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/quranoffline/preview/AdhanUserVoices$Entry;->filename()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/quranoffline/preview/AdhanUserVoices$Entry;->url:Ljava/lang/String;

    iget-wide v4, p0, Lcom/quranoffline/preview/AdhanUserVoices$Entry;->bytes:J

    iget-object v6, p0, Lcom/quranoffline/preview/AdhanUserVoices$Entry;->sha:Ljava/lang/String;

    const-string v7, "audio/mp4"

    invoke-direct/range {v0 .. v7}, Lcom/quranoffline/preview/AdhanMedia$Source;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method
