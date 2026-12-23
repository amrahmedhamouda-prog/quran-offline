.class final Lcom/quranoffline/preview/NativeRecitationQueue;
.super Ljava/lang/Object;
.source "NativeRecitationQueue.java"


# static fields
.field static final CHILD:Ljava/lang/String; = "mushafi.continuity.child"

.field static final PLAN:Ljava/lang/String; = "mushafi.continuity.plan"

.field static final PREVIOUS_PLAN:Ljava/lang/String; = "mushafi.continuity.before"

.field private static swept:Z


# instance fields
.field final artist:Ljava/lang/String;

.field automatic:Z

.field chapter:I

.field epoch:I

.field final local:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field final owner:Ljava/lang/String;

.field final prefix:Ljava/lang/String;

.field final rid:Ljava/lang/String;

.field stop:Ljava/lang/String;

.field final titles:[Ljava/lang/String;

.field final token:Ljava/lang/String;


# direct methods
.method private constructor <init>(Landroid/content/Intent;Ljava/lang/String;I)V
    .registers 5

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    const/16 v0, 0x73

    new-array v0, v0, [Ljava/lang/String;

    iput-object v0, p0, Lcom/quranoffline/preview/NativeRecitationQueue;->titles:[Ljava/lang/String;

    .line 29
    const-string v0, ""

    iput-object v0, p0, Lcom/quranoffline/preview/NativeRecitationQueue;->stop:Ljava/lang/String;

    .line 30
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/quranoffline/preview/NativeRecitationQueue;->local:Ljava/util/HashMap;

    .line 33
    const-string v0, "token"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/quranoffline/preview/NativeRecitationQueue;->token:Ljava/lang/String;

    const-string v0, "owner"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/quranoffline/preview/NativeRecitationQueue;->owner:Ljava/lang/String;

    .line 34
    const-string v0, "rid"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/quranoffline/preview/NativeRecitationQueue;->rid:Ljava/lang/String;

    const-string v0, "artist"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/quranoffline/preview/NativeRecitationQueue;->artist:Ljava/lang/String;

    .line 35
    iput-object p2, p0, Lcom/quranoffline/preview/NativeRecitationQueue;->prefix:Ljava/lang/String;

    iput p3, p0, Lcom/quranoffline/preview/NativeRecitationQueue;->chapter:I

    .line 36
    return-void
.end method

.method static allowRange(Landroid/content/Context;Lcom/getcapacitor/PluginCall;)Z
    .registers 8

    .line 181
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v1, "lookahead"

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p1, v1, v2}, Lcom/getcapacitor/PluginCall;->getBoolean(Ljava/lang/String;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_12

    return v1

    .line 182
    :cond_12
    const-string v0, "length"

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->getInt(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    .line 183
    const/4 v0, 0x0

    if-eqz p1, :cond_4b

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-gtz v2, :cond_22

    goto :goto_4b

    .line 184
    :cond_22
    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p0

    .line 185
    invoke-virtual {p0}, Ljava/io/File;->getUsableSpace()J

    move-result-wide v2

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    int-to-long v4, p1

    sub-long/2addr v2, v4

    .line 186
    invoke-virtual {p0}, Ljava/io/File;->getTotalSpace()J

    move-result-wide p0

    const-wide/16 v4, 0x64

    div-long/2addr p0, v4

    const-wide/32 v4, 0x10000000

    invoke-static {v4, v5, p0, p1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p0

    const-wide/32 v4, 0x4000000

    invoke-static {v4, v5, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    .line 187
    cmp-long p0, v2, p0

    if-ltz p0, :cond_4a

    return v1

    :cond_4a
    return v0

    .line 183
    :cond_4b
    :goto_4b
    return v0
.end method

.method private available(IZ)Z
    .registers 5

    .line 137
    iget-object v0, p0, Lcom/quranoffline/preview/NativeRecitationQueue;->local:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    invoke-virtual {p0, p1}, Lcom/quranoffline/preview/NativeRecitationQueue;->has(I)Z

    move-result p1

    if-eqz p1, :cond_1e

    if-nez p2, :cond_1c

    if-eqz v0, :cond_1e

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result p1

    if-eqz p1, :cond_1e

    :cond_1c
    const/4 p1, 0x1

    return p1

    :cond_1e
    const/4 p1, 0x0

    return p1
.end method

.method static declared-synchronized cleanOnce(Landroid/content/Context;)V
    .registers 7

    const-class v0, Lcom/quranoffline/preview/NativeRecitationQueue;

    monitor-enter v0

    .line 168
    :try_start_3
    sget-boolean v1, Lcom/quranoffline/preview/NativeRecitationQueue;->swept:Z
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_38

    if-eqz v1, :cond_9

    monitor-exit v0

    return-void

    .line 169
    :cond_9
    const/4 v1, 0x1

    :try_start_a
    sput-boolean v1, Lcom/quranoffline/preview/NativeRecitationQueue;->swept:Z

    .line 170
    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0
    :try_end_14
    .catchall {:try_start_a .. :try_end_14} :catchall_38

    .line 171
    if-nez p0, :cond_18

    monitor-exit v0

    return-void

    .line 172
    :cond_18
    :try_start_18
    array-length v1, p0
    :try_end_19
    .catchall {:try_start_18 .. :try_end_19} :catchall_38

    const/4 v2, 0x0

    :goto_1a
    if-lt v2, v1, :cond_1e

    .line 173
    monitor-exit v0

    return-void

    .line 172
    :cond_1e
    :try_start_1e
    aget-object v3, p0, v2

    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_35

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "mushafi-recitation-[0-9]+\\.bin"

    invoke-virtual {v4, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_35

    invoke-virtual {v3}, Ljava/io/File;->delete()Z
    :try_end_35
    .catchall {:try_start_1e .. :try_end_35} :catchall_38

    :cond_35
    add-int/lit8 v2, v2, 0x1

    goto :goto_1a

    .line 167
    :catchall_38
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static deleteCurrent(Ljava/lang/String;)V
    .registers 2

    .line 179
    if-eqz p0, :cond_a

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    :cond_a
    return-void
.end method

.method static enqueueFromBridge(Lcom/getcapacitor/PluginCall;)V
    .registers 1

    .line 193
    invoke-static {p0}, Lcom/quranoffline/preview/RecitationPlaybackService;->queueFromBridge(Lcom/getcapacitor/PluginCall;)V

    .line 194
    return-void
.end method

.method static fileName(I)Ljava/lang/String;
    .registers 3

    .line 81
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v1, "%03d.mp3"

    invoke-static {v0, v1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$0(Lcom/quranoffline/preview/RecitationPlaybackService;Lcom/getcapacitor/PluginCall;)V
    .registers 2

    .line 190
    invoke-virtual {p0, p1}, Lcom/quranoffline/preview/RecitationPlaybackService;->queueLocal(Lcom/getcapacitor/PluginCall;)V

    return-void
.end method

.method static online(Landroid/content/Context;)Z
    .registers 4

    .line 161
    const/4 v0, 0x0

    :try_start_1
    const-class v1, Landroid/net/ConnectivityManager;

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/ConnectivityManager;

    .line 162
    const/4 v1, 0x0

    if-nez p0, :cond_e

    move-object v2, v1

    goto :goto_12

    :cond_e
    invoke-virtual {p0}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v2

    .line 163
    :goto_12
    if-nez v2, :cond_15

    goto :goto_19

    :cond_15
    invoke-virtual {p0, v2}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v1

    .line 164
    :goto_19
    if-eqz v1, :cond_2d

    const/16 p0, 0xc

    invoke-virtual {v1, p0}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result p0

    if-eqz p0, :cond_2d

    const/16 p0, 0x10

    invoke-virtual {v1, p0}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result p0
    :try_end_29
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_29} :catch_2e

    if-eqz p0, :cond_2d

    const/4 p0, 0x1

    return p0

    :cond_2d
    return v0

    .line 165
    :catch_2e
    move-exception p0

    return v0
.end method

.method static openSource(Landroid/media/MediaPlayer;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 175
    if-eqz p1, :cond_2b

    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2b

    .line 176
    const/4 v0, 0x0

    :try_start_b
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V
    :try_end_10
    .catchall {:try_start_b .. :try_end_10} :catchall_21

    :try_start_10
    invoke-virtual {v1}, Ljava/io/FileInputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/media/MediaPlayer;->setDataSource(Ljava/io/FileDescriptor;)V
    :try_end_17
    .catchall {:try_start_10 .. :try_end_17} :catchall_1b

    :try_start_17
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    goto :goto_2e

    :catchall_1b
    move-exception p0

    move-object v0, p0

    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    throw v0
    :try_end_21
    .catchall {:try_start_17 .. :try_end_21} :catchall_21

    :catchall_21
    move-exception p0

    if-eqz v0, :cond_2a

    if-eq v0, p0, :cond_29

    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_29
    move-object p0, v0

    :cond_2a
    throw p0

    .line 177
    :cond_2b
    invoke-virtual {p0, p1}, Landroid/media/MediaPlayer;->setDataSource(Ljava/lang/String;)V

    .line 178
    :goto_2e
    return-void
.end method

.method static parse(Landroid/content/Intent;)Lcom/quranoffline/preview/NativeRecitationQueue;
    .registers 12

    .line 46
    const-string v0, "mushafi.continuity.plan"

    invoke-virtual {p0, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "rid"

    invoke-virtual {p0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "source"

    invoke-virtual {p0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 47
    const-string v3, "chapter"

    const/4 v4, 0x0

    invoke-virtual {p0, v3, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    .line 48
    const/4 v5, 0x0

    if-eqz v0, :cond_131

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v6

    const/16 v7, 0x4000

    if-gt v6, v7, :cond_131

    const/4 v6, 0x1

    if-lt v3, v6, :cond_131

    const/16 v8, 0x72

    if-gt v3, v8, :cond_131

    if-eqz v1, :cond_131

    const-string v8, "ram_"

    invoke-virtual {v1, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_131

    if-eqz v2, :cond_131

    invoke-static {v2}, Lcom/quranoffline/preview/RecitationPlugin;->allowedSource(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3f

    goto/16 :goto_131

    .line 49
    :cond_3f
    invoke-static {v3}, Lcom/quranoffline/preview/NativeRecitationQueue;->fileName(I)Ljava/lang/String;

    move-result-object v1

    .line 50
    invoke-virtual {v2, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_4a

    return-object v5

    .line 51
    :cond_4a
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v8

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v8, v1

    invoke-virtual {v2, v4, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 52
    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_130

    const/16 v2, 0x3f

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-gez v2, :cond_130

    const/16 v2, 0x23

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-ltz v2, :cond_71

    goto/16 :goto_130

    .line 54
    :cond_71
    :try_start_71
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2, v0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 55
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v0

    rsub-int/lit8 v8, v3, 0x72

    if-le v0, v8, :cond_7f

    return-object v5

    .line 56
    :cond_7f
    new-instance v0, Lcom/quranoffline/preview/NativeRecitationQueue;

    invoke-direct {v0, p0, v1, v3}, Lcom/quranoffline/preview/NativeRecitationQueue;-><init>(Landroid/content/Intent;Ljava/lang/String;I)V

    .line 57
    iget-object v1, v0, Lcom/quranoffline/preview/NativeRecitationQueue;->token:Ljava/lang/String;

    if-eqz v1, :cond_12d

    iget-object v8, v0, Lcom/quranoffline/preview/NativeRecitationQueue;->owner:Ljava/lang/String;

    if-eqz v8, :cond_12d

    iget-object v8, v0, Lcom/quranoffline/preview/NativeRecitationQueue;->artist:Ljava/lang/String;

    if-eqz v8, :cond_12d

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_12d

    iget-object v1, v0, Lcom/quranoffline/preview/NativeRecitationQueue;->owner:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_a0

    goto/16 :goto_12d

    .line 58
    :cond_a0
    const-string v1, "title"

    invoke-virtual {p0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 59
    if-eqz v1, :cond_12c

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_12c

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v8

    const/16 v9, 0xa0

    if-le v8, v9, :cond_bc

    goto/16 :goto_12c

    .line 60
    :cond_bc
    iget-object v8, v0, Lcom/quranoffline/preview/NativeRecitationQueue;->titles:[Ljava/lang/String;

    aput-object v1, v8, v3

    .line 61
    const-string v1, "mushafi.continuity.before"

    invoke-virtual {p0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 62
    if-eqz p0, :cond_104

    .line 63
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-le v1, v7, :cond_cf

    return-object v5

    .line 64
    :cond_cf
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1, p0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 65
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result p0

    add-int/lit8 v7, v3, -0x1

    if-le p0, v7, :cond_dd

    return-object v5

    .line 66
    :cond_dd
    move p0, v4

    :goto_de
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-lt p0, v7, :cond_e5

    goto :goto_104

    .line 67
    :cond_e5
    invoke-virtual {v1, p0}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    .line 68
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_103

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    if-le v8, v9, :cond_fa

    goto :goto_103

    .line 69
    :cond_fa
    iget-object v8, v0, Lcom/quranoffline/preview/NativeRecitationQueue;->titles:[Ljava/lang/String;

    add-int/lit8 p0, p0, 0x1

    sub-int v10, v3, p0

    aput-object v7, v8, v10

    .line 66
    goto :goto_de

    .line 68
    :cond_103
    :goto_103
    return-object v5

    .line 72
    :cond_104
    :goto_104
    nop

    :goto_105
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result p0

    if-lt v4, p0, :cond_10c

    .line 77
    return-object v0

    .line 73
    :cond_10c
    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 74
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_12b

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-le v1, v9, :cond_121

    goto :goto_12b

    .line 75
    :cond_121
    iget-object v1, v0, Lcom/quranoffline/preview/NativeRecitationQueue;->titles:[Ljava/lang/String;

    add-int v7, v3, v4

    add-int/2addr v7, v6

    aput-object p0, v1, v7
    :try_end_128
    .catch Ljava/lang/Exception; {:try_start_71 .. :try_end_128} :catch_12e

    .line 72
    add-int/lit8 v4, v4, 0x1

    goto :goto_105

    .line 74
    :cond_12b
    :goto_12b
    return-object v5

    .line 59
    :cond_12c
    :goto_12c
    return-object v5

    .line 57
    :cond_12d
    :goto_12d
    return-object v5

    .line 78
    :catch_12e
    move-exception p0

    return-object v5

    .line 52
    :cond_130
    :goto_130
    return-object v5

    .line 48
    :cond_131
    :goto_131
    return-object v5
.end method

.method static postEnqueue(Landroid/os/Handler;Lcom/quranoffline/preview/RecitationPlaybackService;Lcom/getcapacitor/PluginCall;)V
    .registers 4

    .line 190
    new-instance v0, Lcom/quranoffline/preview/NativeRecitationQueue$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1, p2}, Lcom/quranoffline/preview/NativeRecitationQueue$$ExternalSyntheticLambda0;-><init>(Lcom/quranoffline/preview/RecitationPlaybackService;Lcom/getcapacitor/PluginCall;)V

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    move-result p0

    if-nez p0, :cond_10

    const-string p0, "No active recitation"

    invoke-virtual {p2, p0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    .line 191
    :cond_10
    return-void
.end method

.method static putPlan(Lcom/getcapacitor/PluginCall;Landroid/content/Intent;)V
    .registers 6

    .line 39
    const-string v0, "queue"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 40
    const/16 v2, 0x4000

    if-eqz v0, :cond_1d

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1d

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-gt v3, v2, :cond_1d

    const-string v3, "mushafi.continuity.plan"

    invoke-virtual {p1, v3, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 41
    :cond_1d
    const-string v0, "queueBefore"

    invoke-virtual {p0, v0, v1}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 42
    if-eqz p0, :cond_36

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_36

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-gt v0, v2, :cond_36

    const-string v0, "mushafi.continuity.before"

    invoke-virtual {p1, v0, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 43
    :cond_36
    return-void
.end method

.method private transition(Landroid/content/Context;IZZZ)Landroid/content/Intent;
    .registers 10

    .line 110
    const-string v0, ""

    iput-object v0, p0, Lcom/quranoffline/preview/NativeRecitationQueue;->stop:Ljava/lang/String;

    .line 111
    const/4 v0, 0x0

    if-eqz p4, :cond_c

    const-string p1, "sleep"

    iput-object p1, p0, Lcom/quranoffline/preview/NativeRecitationQueue;->stop:Ljava/lang/String;

    return-object v0

    .line 112
    :cond_c
    if-nez p3, :cond_13

    const-string p1, "interrupted"

    iput-object p1, p0, Lcom/quranoffline/preview/NativeRecitationQueue;->stop:Ljava/lang/String;

    return-object v0

    .line 113
    :cond_13
    const/4 p3, -0x1

    const/4 p4, 0x1

    if-eq p2, p3, :cond_1a

    if-eq p2, p4, :cond_1a

    return-object v0

    .line 114
    :cond_1a
    iget p3, p0, Lcom/quranoffline/preview/NativeRecitationQueue;->chapter:I

    const/16 v1, 0x72

    if-lt p3, v1, :cond_27

    if-ne p2, p4, :cond_27

    const-string p1, "final"

    iput-object p1, p0, Lcom/quranoffline/preview/NativeRecitationQueue;->stop:Ljava/lang/String;

    return-object v0

    .line 115
    :cond_27
    add-int/2addr p3, p2

    .line 116
    invoke-virtual {p0, p3}, Lcom/quranoffline/preview/NativeRecitationQueue;->has(I)Z

    move-result p2

    const-string v1, "coverage"

    if-nez p2, :cond_33

    iput-object v1, p0, Lcom/quranoffline/preview/NativeRecitationQueue;->stop:Ljava/lang/String;

    return-object v0

    .line 117
    :cond_33
    iget-object p2, p0, Lcom/quranoffline/preview/NativeRecitationQueue;->local:Ljava/util/HashMap;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/io/File;

    .line 118
    if-eqz p2, :cond_54

    invoke-virtual {p2}, Ljava/io/File;->isFile()Z

    move-result v2

    if-nez v2, :cond_54

    iget-object v2, p0, Lcom/quranoffline/preview/NativeRecitationQueue;->local:Ljava/util/HashMap;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p2}, Ljava/io/File;->delete()Z

    move-object p2, v0

    .line 119
    :cond_54
    if-nez p2, :cond_61

    invoke-static {p1}, Lcom/quranoffline/preview/NativeRecitationQueue;->online(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_61

    const-string p1, "offline"

    iput-object p1, p0, Lcom/quranoffline/preview/NativeRecitationQueue;->stop:Ljava/lang/String;

    return-object v0

    .line 120
    :cond_61
    new-instance p1, Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/quranoffline/preview/NativeRecitationQueue;->prefix:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p3}, Lcom/quranoffline/preview/NativeRecitationQueue;->fileName(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 121
    invoke-static {p1}, Lcom/quranoffline/preview/RecitationPlugin;->allowedSource(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_81

    iput-object v1, p0, Lcom/quranoffline/preview/NativeRecitationQueue;->stop:Ljava/lang/String;

    return-object v0

    .line 122
    :cond_81
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "mushafi.continuity.child"

    invoke-virtual {v0, v1, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "token"

    iget-object v2, p0, Lcom/quranoffline/preview/NativeRecitationQueue;->token:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "owner"

    iget-object v2, p0, Lcom/quranoffline/preview/NativeRecitationQueue;->owner:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 123
    const-string v1, "rid"

    iget-object v2, p0, Lcom/quranoffline/preview/NativeRecitationQueue;->rid:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "artist"

    iget-object v2, p0, Lcom/quranoffline/preview/NativeRecitationQueue;->artist:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    iget-object v1, p0, Lcom/quranoffline/preview/NativeRecitationQueue;->titles:[Ljava/lang/String;

    aget-object v1, v1, p3

    const-string v2, "title"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 124
    const-string v1, "chapter"

    invoke-virtual {v0, v1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "source"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    if-eqz p2, :cond_c6

    move v0, p4

    goto :goto_c7

    :cond_c6
    const/4 v0, 0x0

    :goto_c7
    const-string v1, "local"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object p1

    const-string v0, "position"

    const-wide/16 v1, 0x0

    invoke-virtual {p1, v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    move-result-object p1

    .line 122
    nop

    .line 125
    if-eqz p2, :cond_ea

    const-string v0, "mushafi.continuity.file"

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    iget-object p2, p0, Lcom/quranoffline/preview/NativeRecitationQueue;->local:Ljava/util/HashMap;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 126
    :cond_ea
    iput p3, p0, Lcom/quranoffline/preview/NativeRecitationQueue;->chapter:I

    .line 127
    iput-boolean p5, p0, Lcom/quranoffline/preview/NativeRecitationQueue;->automatic:Z

    .line 128
    iget p2, p0, Lcom/quranoffline/preview/NativeRecitationQueue;->epoch:I

    add-int/2addr p2, p4

    iput p2, p0, Lcom/quranoffline/preview/NativeRecitationQueue;->epoch:I

    .line 129
    iget-object p2, p0, Lcom/quranoffline/preview/NativeRecitationQueue;->local:Ljava/util/HashMap;

    invoke-virtual {p2}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_fd
    :goto_fd
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-nez p3, :cond_104

    .line 133
    return-object p1

    .line 130
    :cond_104
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/util/Map$Entry;

    .line 131
    invoke-interface {p3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Ljava/lang/Integer;

    invoke-virtual {p5}, Ljava/lang/Integer;->intValue()I

    move-result p5

    iget v0, p0, Lcom/quranoffline/preview/NativeRecitationQueue;->chapter:I

    sub-int/2addr v0, p4

    if-ge p5, v0, :cond_fd

    invoke-interface {p3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/io/File;

    invoke-virtual {p3}, Ljava/io/File;->delete()Z

    invoke-interface {p2}, Ljava/util/Iterator;->remove()V

    goto :goto_fd
.end method


# virtual methods
.method close()V
    .registers 3

    .line 158
    iget-object v0, p0, Lcom/quranoffline/preview/NativeRecitationQueue;->local:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_16

    iget-object v0, p0, Lcom/quranoffline/preview/NativeRecitationQueue;->local:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    return-void

    :cond_16
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    goto :goto_a
.end method

.method enqueue(Landroid/content/Context;Lcom/getcapacitor/PluginCall;Ljava/lang/String;)V
    .registers 11

    .line 85
    const-string v0, "Next offline copy could not be committed"

    const-string v1, "token"

    const-string v2, ""

    invoke-virtual {p2, v1, v2}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "owner"

    invoke-virtual {p2, v3, v2}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 86
    const-string v4, "rid"

    invoke-virtual {p2, v4, v2}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "localId"

    invoke-virtual {p2, v5, v2}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 87
    const-string v5, "s"

    invoke-virtual {p2, v5}, Lcom/getcapacitor/PluginCall;->getInt(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v5

    .line 88
    iget-object v6, p0, Lcom/quranoffline/preview/NativeRecitationQueue;->token:Ljava/lang/String;

    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d3

    iget-object v1, p0, Lcom/quranoffline/preview/NativeRecitationQueue;->owner:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d3

    iget-object v1, p0, Lcom/quranoffline/preview/NativeRecitationQueue;->rid:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d3

    if-eqz v5, :cond_d3

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iget v3, p0, Lcom/quranoffline/preview/NativeRecitationQueue;->chapter:I

    add-int/lit8 v3, v3, -0x1

    if-lt v1, v3, :cond_d3

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iget v3, p0, Lcom/quranoffline/preview/NativeRecitationQueue;->chapter:I

    if-eq v1, v3, :cond_d3

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/16 v3, 0x72

    if-gt v1, v3, :cond_d3

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/quranoffline/preview/NativeRecitationQueue;->has(I)Z

    move-result v1

    if-eqz v1, :cond_d3

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_d3

    invoke-virtual {v2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_d3

    iget-object p3, p0, Lcom/quranoffline/preview/NativeRecitationQueue;->local:Ljava/util/HashMap;

    invoke-virtual {p3, v5}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_75

    goto :goto_d3

    .line 91
    :cond_75
    sget-object p3, Lcom/quranoffline/preview/RecitationPlugin;->ranges:Ljava/util/Map;

    invoke-interface {p3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/quranoffline/preview/RecitationRangeFile;

    .line 92
    if-eqz p3, :cond_cd

    invoke-virtual {p3}, Lcom/quranoffline/preview/RecitationRangeFile;->readyForPlayback()Z

    move-result v1

    if-nez v1, :cond_86

    goto :goto_cd

    .line 93
    :cond_86
    invoke-static {p1}, Lcom/quranoffline/preview/NativeRecitationQueue;->cleanOnce(Landroid/content/Context;)V

    .line 94
    nop

    .line 96
    :try_start_8a
    const-string v1, "mushafi-recitation-"

    const-string v2, ".bin"

    invoke-virtual {p1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p1

    invoke-static {v1, v2, p1}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object p1
    :try_end_96
    .catch Ljava/io/IOException; {:try_start_8a .. :try_end_96} :catch_c2
    .catch Ljava/lang/SecurityException; {:try_start_8a .. :try_end_96} :catch_c0

    .line 97
    :try_start_96
    invoke-virtual {p3}, Lcom/quranoffline/preview/RecitationRangeFile;->stagingPath()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v1

    if-eqz v1, :cond_b6

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v1

    iget-wide v3, p3, Lcom/quranoffline/preview/RecitationRangeFile;->length:J

    cmp-long v1, v1, v3

    if-nez v1, :cond_b6

    .line 98
    invoke-virtual {p3}, Lcom/quranoffline/preview/RecitationRangeFile;->close()V

    .line 99
    iget-object p3, p0, Lcom/quranoffline/preview/NativeRecitationQueue;->local:Ljava/util/HashMap;

    invoke-virtual {p3, v5, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 100
    invoke-virtual {p2}, Lcom/getcapacitor/PluginCall;->resolve()V

    .line 101
    goto :goto_cc

    .line 97
    :cond_b6
    new-instance p3, Ljava/io/IOException;

    invoke-direct {p3, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p3
    :try_end_bc
    .catch Ljava/io/IOException; {:try_start_96 .. :try_end_bc} :catch_be
    .catch Ljava/lang/SecurityException; {:try_start_96 .. :try_end_bc} :catch_bc

    .line 101
    :catch_bc
    move-exception p3

    goto :goto_c4

    :catch_be
    move-exception p3

    goto :goto_c4

    :catch_c0
    move-exception p1

    goto :goto_c3

    :catch_c2
    move-exception p1

    .line 102
    :goto_c3
    const/4 p1, 0x0

    :goto_c4
    if-eqz p1, :cond_c9

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 103
    :cond_c9
    invoke-virtual {p2, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    .line 105
    :goto_cc
    return-void

    .line 92
    :cond_cd
    :goto_cd
    const-string p1, "Incomplete next recitation"

    invoke-virtual {p2, p1}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    return-void

    .line 89
    :cond_d3
    :goto_d3
    const-string p1, "Stale or invalid next recitation"

    invoke-virtual {p2, p1}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    return-void
.end method

.method has(I)Z
    .registers 4

    .line 82
    const/4 v0, 0x1

    if-lt p1, v0, :cond_e

    const/16 v1, 0x72

    if-gt p1, v1, :cond_e

    iget-object v1, p0, Lcom/quranoffline/preview/NativeRecitationQueue;->titles:[Ljava/lang/String;

    aget-object p1, v1, p1

    if-eqz p1, :cond_e

    return v0

    :cond_e
    const/4 p1, 0x0

    return p1
.end method

.method mask(Landroid/content/Context;)I
    .registers 5

    .line 136
    invoke-static {p1}, Lcom/quranoffline/preview/NativeRecitationQueue;->online(Landroid/content/Context;)Z

    move-result p1

    iget v0, p0, Lcom/quranoffline/preview/NativeRecitationQueue;->chapter:I

    add-int/lit8 v0, v0, -0x1

    invoke-direct {p0, v0, p1}, Lcom/quranoffline/preview/NativeRecitationQueue;->available(IZ)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_12

    const/16 v0, 0x10

    goto :goto_13

    :cond_12
    move v0, v1

    :goto_13
    iget v2, p0, Lcom/quranoffline/preview/NativeRecitationQueue;->chapter:I

    add-int/lit8 v2, v2, 0x1

    invoke-direct {p0, v2, p1}, Lcom/quranoffline/preview/NativeRecitationQueue;->available(IZ)Z

    move-result p1

    if-eqz p1, :cond_1f

    const/16 v1, 0x20

    :cond_1f
    or-int p1, v0, v1

    return p1
.end method

.method next(Landroid/content/Context;ZZ)Landroid/content/Intent;
    .registers 10

    .line 107
    const/4 v2, 0x1

    const/4 v5, 0x1

    move-object v0, p0

    move-object v1, p1

    move v3, p2

    move v4, p3

    invoke-direct/range {v0 .. v5}, Lcom/quranoffline/preview/NativeRecitationQueue;->transition(Landroid/content/Context;IZZZ)Landroid/content/Intent;

    move-result-object p1

    return-object p1
.end method

.method preserve(ILjava/lang/String;)Z
    .registers 7

    .line 139
    const/4 v0, 0x0

    if-eqz p2, :cond_31

    iget v1, p0, Lcom/quranoffline/preview/NativeRecitationQueue;->chapter:I

    sub-int/2addr v1, p1

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_e

    goto :goto_31

    .line 140
    :cond_e
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 141
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result p2

    if-eqz p2, :cond_30

    iget-object p2, p0, Lcom/quranoffline/preview/NativeRecitationQueue;->local:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p2, v3}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_26

    goto :goto_30

    .line 142
    :cond_26
    iget-object p2, p0, Lcom/quranoffline/preview/NativeRecitationQueue;->local:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p2, p1, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 143
    return v2

    .line 141
    :cond_30
    :goto_30
    return v0

    .line 139
    :cond_31
    :goto_31
    return v0
.end method

.method preserveSelected(Landroid/content/Context;ILcom/quranoffline/preview/RecitationRangeFile;)Z
    .registers 11

    .line 146
    const/4 v0, 0x0

    if-eqz p3, :cond_61

    iget v1, p0, Lcom/quranoffline/preview/NativeRecitationQueue;->chapter:I

    sub-int/2addr v1, p2

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_61

    iget-object v1, p0, Lcom/quranoffline/preview/NativeRecitationQueue;->local:Ljava/util/HashMap;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1a

    goto :goto_61

    .line 147
    :cond_1a
    invoke-virtual {p3}, Lcom/quranoffline/preview/RecitationRangeFile;->stagingPath()Ljava/io/File;

    move-result-object v1

    .line 149
    :try_start_1e
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_56

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v3

    iget-wide v5, p3, Lcom/quranoffline/preview/RecitationRangeFile;->length:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_2f

    goto :goto_56

    .line 150
    :cond_2f
    const-string v3, "mushafi-recitation-"

    const-string v4, ".bin"

    invoke-virtual {p1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p1

    invoke-static {v3, v4, p1}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object p1
    :try_end_3b
    .catch Ljava/io/IOException; {:try_start_1e .. :try_end_3b} :catch_59
    .catch Ljava/lang/SecurityException; {:try_start_1e .. :try_end_3b} :catch_57

    .line 151
    :try_start_3b
    invoke-virtual {v1, p1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v1

    if-nez v1, :cond_45

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    return v0

    .line 152
    :cond_45
    invoke-virtual {p3}, Lcom/quranoffline/preview/RecitationRangeFile;->close()V

    .line 153
    iget-object p3, p0, Lcom/quranoffline/preview/NativeRecitationQueue;->local:Ljava/util/HashMap;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p3, p2, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_51
    .catch Ljava/io/IOException; {:try_start_3b .. :try_end_51} :catch_54
    .catch Ljava/lang/SecurityException; {:try_start_3b .. :try_end_51} :catch_52

    .line 154
    return v2

    .line 155
    :catch_52
    move-exception p2

    goto :goto_5b

    :catch_54
    move-exception p2

    goto :goto_5b

    .line 149
    :cond_56
    :goto_56
    return v0

    .line 155
    :catch_57
    move-exception p1

    goto :goto_5a

    :catch_59
    move-exception p1

    :goto_5a
    const/4 p1, 0x0

    :goto_5b
    if-eqz p1, :cond_60

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    :cond_60
    return v0

    .line 146
    :cond_61
    :goto_61
    return v0
.end method

.method skip(Landroid/content/Context;I)Landroid/content/Intent;
    .registers 10

    .line 108
    iget-object v0, p0, Lcom/quranoffline/preview/NativeRecitationQueue;->stop:Ljava/lang/String;

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    invoke-direct/range {v1 .. v6}, Lcom/quranoffline/preview/NativeRecitationQueue;->transition(Landroid/content/Context;IZZZ)Landroid/content/Intent;

    move-result-object p1

    if-nez p1, :cond_10

    iput-object v0, p0, Lcom/quranoffline/preview/NativeRecitationQueue;->stop:Ljava/lang/String;

    :cond_10
    return-object p1
.end method

.method writeState(Lcom/getcapacitor/JSObject;)V
    .registers 4

    .line 157
    const-string v0, "nativeQueue"

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    const-string v0, "queueStop"

    iget-object v1, p0, Lcom/quranoffline/preview/NativeRecitationQueue;->stop:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    const-string v0, "queueEpoch"

    iget v1, p0, Lcom/quranoffline/preview/NativeRecitationQueue;->epoch:I

    invoke-virtual {p1, v0, v1}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;I)Lcom/getcapacitor/JSObject;

    const-string v0, "queueAutomatic"

    iget-boolean v1, p0, Lcom/quranoffline/preview/NativeRecitationQueue;->automatic:Z

    invoke-virtual {p1, v0, v1}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    return-void
.end method
