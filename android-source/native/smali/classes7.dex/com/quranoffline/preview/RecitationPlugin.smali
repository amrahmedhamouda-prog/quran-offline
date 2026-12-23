.class public final Lcom/quranoffline/preview/RecitationPlugin;
.super Lcom/getcapacitor/Plugin;
.source "RecitationPlugin.java"


# annotations
.annotation runtime Lcom/getcapacitor/annotation/CapacitorPlugin;
    name = "Recitation"
.end annotation


# static fields
.field private static volatile current:Lcom/getcapacitor/JSObject;

.field static final ranges:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/quranoffline/preview/RecitationRangeFile;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile subscriber:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/quranoffline/preview/RecitationPlugin;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 16
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/quranoffline/preview/RecitationPlugin;->subscriber:Ljava/lang/ref/WeakReference;

    .line 17
    new-instance v0, Lcom/getcapacitor/JSObject;

    invoke-direct {v0}, Lcom/getcapacitor/JSObject;-><init>()V

    const-string v1, "status"

    const-string v2, "closed"

    invoke-virtual {v0, v1, v2}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    move-result-object v0

    sput-object v0, Lcom/quranoffline/preview/RecitationPlugin;->current:Lcom/getcapacitor/JSObject;

    .line 18
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/quranoffline/preview/RecitationPlugin;->ranges:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 15
    invoke-direct {p0}, Lcom/getcapacitor/Plugin;-><init>()V

    return-void
.end method

.method static allowedSource(Ljava/lang/String;)Z
    .registers 6
    .param p0, "source"    # Ljava/lang/String;

    .line 61
    const/4 v0, 0x0

    :try_start_1
    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .local v1, "u":Landroid/net/Uri;
    invoke-virtual {v1}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v2

    .line 62
    .local v2, "h":Ljava/lang/String;
    const-string v3, "https"

    invoke-virtual {v1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_46

    invoke-virtual {v1}, Landroid/net/Uri;->getUserInfo()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_46

    invoke-virtual {v1}, Landroid/net/Uri;->getPort()I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_2a

    invoke-virtual {v1}, Landroid/net/Uri;->getPort()I

    move-result v3

    const/16 v4, 0x1bb

    if-ne v3, v4, :cond_46

    :cond_2a
    if-eqz v2, :cond_46

    const-string v3, "cdn.mp3quran.net"

    .line 63
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_44

    const-string v3, ".mp3quran.net"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_44

    const-string v3, "download.quranicaudio.com"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_42
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_42} :catch_48

    if-eqz v3, :cond_46

    :cond_44
    const/4 v0, 0x1

    goto :goto_47

    :cond_46
    nop

    .line 62
    :goto_47
    return v0

    .line 64
    .end local v1    # "u":Landroid/net/Uri;
    .end local v2    # "h":Ljava/lang/String;
    :catch_48
    move-exception v1

    .local v1, "e":Ljava/lang/Exception;
    return v0
.end method

.method static synthetic lambda$beginRange$1(Ljava/lang/String;J)V
    .registers 3
    .param p0, "id"    # Ljava/lang/String;
    .param p1, "offset"    # J

    .line 33
    invoke-static {p0, p1, p2}, Lcom/quranoffline/preview/RecitationPlugin;->rangeRequested(Ljava/lang/String;J)V

    return-void
.end method

.method static synthetic lambda$beginRange$2(Ljava/lang/String;)V
    .registers 2
    .param p0, "id"    # Ljava/lang/String;

    .line 33
    sget-object v0, Lcom/quranoffline/preview/RecitationPlugin;->ranges:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method static synthetic lambda$rangeRequested$0(Lcom/quranoffline/preview/RecitationPlugin;Ljava/lang/String;J)V
    .registers 6
    .param p0, "p"    # Lcom/quranoffline/preview/RecitationPlugin;
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "offset"    # J

    .line 24
    new-instance v0, Lcom/getcapacitor/JSObject;

    invoke-direct {v0}, Lcom/getcapacitor/JSObject;-><init>()V

    const-string v1, "id"

    invoke-virtual {v0, v1, p1}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    move-result-object v0

    const-string v1, "offset"

    invoke-virtual {v0, v1, p2, p3}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;J)Lcom/getcapacitor/JSObject;

    move-result-object v0

    const-string v1, "range"

    invoke-virtual {p0, v1, v0}, Lcom/quranoffline/preview/RecitationPlugin;->notifyListeners(Ljava/lang/String;Lcom/getcapacitor/JSObject;)V

    return-void
.end method

.method static synthetic lambda$seek$4(DLcom/quranoffline/preview/RecitationPlaybackService;)V
    .registers 7
    .param p0, "pos"    # D
    .param p2, "s"    # Lcom/quranoffline/preview/RecitationPlaybackService;

    .line 69
    const-wide v0, 0x408f400000000000L    # 1000.0

    mul-double/2addr v0, p0

    double-to-long v0, v0

    const-wide/16 v2, 0x0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    invoke-virtual {p2, v0, v1}, Lcom/quranoffline/preview/RecitationPlaybackService;->seek(J)V

    return-void
.end method

.method static synthetic lambda$start$3(Landroid/content/Intent;Lcom/quranoffline/preview/RecitationPlaybackService;)V
    .registers 2
    .param p0, "intent"    # Landroid/content/Intent;
    .param p1, "s"    # Lcom/quranoffline/preview/RecitationPlaybackService;

    .line 55
    invoke-virtual {p1, p0}, Lcom/quranoffline/preview/RecitationPlaybackService;->playTrack(Landroid/content/Intent;)V

    return-void
.end method

.method static rangeRequested(Ljava/lang/String;J)V
    .registers 6
    .param p0, "id"    # Ljava/lang/String;
    .param p1, "offset"    # J

    .line 23
    sget-object v0, Lcom/quranoffline/preview/RecitationPlugin;->subscriber:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/quranoffline/preview/RecitationPlugin;

    .local v0, "p":Lcom/quranoffline/preview/RecitationPlugin;
    if-eqz v0, :cond_1e

    invoke-virtual {v0}, Lcom/quranoffline/preview/RecitationPlugin;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v1

    if-nez v1, :cond_11

    goto :goto_1e

    .line 24
    :cond_11
    invoke-virtual {v0}, Lcom/quranoffline/preview/RecitationPlugin;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v1

    new-instance v2, Lcom/quranoffline/preview/RecitationPlugin$$ExternalSyntheticLambda4;

    invoke-direct {v2, v0, p0, p1, p2}, Lcom/quranoffline/preview/RecitationPlugin$$ExternalSyntheticLambda4;-><init>(Lcom/quranoffline/preview/RecitationPlugin;Ljava/lang/String;J)V

    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AppCompatActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 25
    return-void

    .line 23
    :cond_1e
    :goto_1e
    return-void
.end method

.method static stateChanged(Lcom/getcapacitor/JSObject;)V
    .registers 3
    .param p0, "state"    # Lcom/getcapacitor/JSObject;

    .line 21
    sput-object p0, Lcom/quranoffline/preview/RecitationPlugin;->current:Lcom/getcapacitor/JSObject;

    sget-object v0, Lcom/quranoffline/preview/RecitationPlugin;->subscriber:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/quranoffline/preview/RecitationPlugin;

    .local v0, "p":Lcom/quranoffline/preview/RecitationPlugin;
    if-eqz v0, :cond_11

    const-string v1, "state"

    invoke-virtual {v0, v1, p0}, Lcom/quranoffline/preview/RecitationPlugin;->notifyListeners(Ljava/lang/String;Lcom/getcapacitor/JSObject;)V

    :cond_11
    return-void
.end method


# virtual methods
.method public beginRange(Lcom/getcapacitor/PluginCall;)V
    .registers 12
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    invoke-virtual {p0}, Lcom/quranoffline/preview/RecitationPlugin;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/quranoffline/preview/NativeRecitationQueue;->allowRange(Landroid/content/Context;Lcom/getcapacitor/PluginCall;)Z

    move-result v0

    if-nez v0, :cond_10

    const-string v0, "Not enough private storage to prepare the next recitations"

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    return-void

    .line 28
    :cond_10
    const-string v0, "length"

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->getInt(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    .line 29
    .local v1, "length":Ljava/lang/Integer;
    if-eqz v1, :cond_93

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v2, 0xfa

    if-lt v0, v2, :cond_93

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    int-to-long v2, v0

    const-wide/32 v4, 0x15e00000

    cmp-long v0, v2, v4

    if-gtz v0, :cond_93

    sget-object v0, Lcom/quranoffline/preview/RecitationPlugin;->ranges:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    const/4 v2, 0x4

    if-lt v0, v2, :cond_36

    goto :goto_93

    .line 30
    :cond_36
    const/4 v2, 0x0

    .line 32
    .local v2, "file":Ljava/io/File;
    :try_start_37
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v4, v0

    .local v4, "id":Ljava/lang/String;
    const-string v0, "recitation-range-"

    const-string v3, ".tmp"

    invoke-virtual {p0}, Lcom/quranoffline/preview/RecitationPlugin;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v5

    invoke-static {v5}, Lcom/quranoffline/preview/RecitationRangeFile;->clearAbandonedCopies(Ljava/io/File;)V

    invoke-static {v0, v3, v5}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v5
    :try_end_53
    .catch Ljava/io/IOException; {:try_start_37 .. :try_end_53} :catch_86

    .line 33
    .end local v2    # "file":Ljava/io/File;
    .local v5, "file":Ljava/io/File;
    :try_start_53
    new-instance v3, Lcom/quranoffline/preview/RecitationRangeFile;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    int-to-long v6, v0

    new-instance v8, Lcom/quranoffline/preview/RecitationPlugin$$ExternalSyntheticLambda2;

    invoke-direct {v8, v4}, Lcom/quranoffline/preview/RecitationPlugin$$ExternalSyntheticLambda2;-><init>(Ljava/lang/String;)V

    new-instance v9, Lcom/quranoffline/preview/RecitationPlugin$$ExternalSyntheticLambda3;

    invoke-direct {v9, v4}, Lcom/quranoffline/preview/RecitationPlugin$$ExternalSyntheticLambda3;-><init>(Ljava/lang/String;)V

    invoke-direct/range {v3 .. v9}, Lcom/quranoffline/preview/RecitationRangeFile;-><init>(Ljava/lang/String;Ljava/io/File;JLjava/util/function/LongConsumer;Ljava/lang/Runnable;)V

    .local v3, "f":Lcom/quranoffline/preview/RecitationRangeFile;
    sget-object v0, Lcom/quranoffline/preview/RecitationPlugin;->ranges:Ljava/util/Map;

    invoke-interface {v0, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 34
    new-instance v0, Lcom/getcapacitor/JSObject;

    invoke-direct {v0}, Lcom/getcapacitor/JSObject;-><init>()V

    const-string v2, "id"

    invoke-virtual {v0, v2, v4}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    move-result-object v0

    const-string v2, "block"

    const/high16 v6, 0x40000

    invoke-virtual {v0, v2, v6}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;I)Lcom/getcapacitor/JSObject;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V
    :try_end_82
    .catch Ljava/io/IOException; {:try_start_53 .. :try_end_82} :catch_83

    .line 35
    .end local v3    # "f":Lcom/quranoffline/preview/RecitationRangeFile;
    .end local v4    # "id":Ljava/lang/String;
    goto :goto_92

    :catch_83
    move-exception v0

    move-object v2, v5

    goto :goto_87

    .end local v5    # "file":Ljava/io/File;
    .restart local v2    # "file":Ljava/io/File;
    :catch_86
    move-exception v0

    .local v0, "e":Ljava/io/IOException;
    :goto_87
    if-eqz v2, :cond_8c

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    :cond_8c
    const-string v3, "Couldn\'t open saved recitation"

    invoke-virtual {p1, v3, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;Ljava/lang/Exception;)V

    move-object v5, v2

    .line 36
    .end local v0    # "e":Ljava/io/IOException;
    .end local v2    # "file":Ljava/io/File;
    .restart local v5    # "file":Ljava/io/File;
    :goto_92
    return-void

    .line 29
    .end local v5    # "file":Ljava/io/File;
    :cond_93
    :goto_93
    const-string v0, "Invalid saved recitation size"

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    return-void
.end method

.method public discardRange(Lcom/getcapacitor/PluginCall;)V
    .registers 5
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 43
    sget-object v0, Lcom/quranoffline/preview/RecitationPlugin;->ranges:Ljava/util/Map;

    const-string v1, "id"

    const-string v2, ""

    invoke-virtual {p1, v1, v2}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/quranoffline/preview/RecitationRangeFile;

    .local v0, "f":Lcom/quranoffline/preview/RecitationRangeFile;
    if-eqz v0, :cond_15

    invoke-virtual {v0}, Lcom/quranoffline/preview/RecitationRangeFile;->close()V

    :cond_15
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->resolve()V

    return-void
.end method

.method public getState(Lcom/getcapacitor/PluginCall;)V
    .registers 3
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 26
    sget-object v0, Lcom/quranoffline/preview/RecitationPlugin;->current:Lcom/getcapacitor/JSObject;

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V

    return-void
.end method

.method protected handleOnDestroy()V
    .registers 2

    .line 20
    sget-object v0, Lcom/quranoffline/preview/RecitationPlugin;->subscriber:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p0, :cond_d

    sget-object v0, Lcom/quranoffline/preview/RecitationPlugin;->subscriber:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->clear()V

    :cond_d
    return-void
.end method

.method public load()V
    .registers 2

    .line 19
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/quranoffline/preview/RecitationPlugin;->subscriber:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public pause(Lcom/getcapacitor/PluginCall;)V
    .registers 3
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 67
    new-instance v0, Lcom/quranoffline/preview/RecitationPlugin$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/quranoffline/preview/RecitationPlugin$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0}, Lcom/quranoffline/preview/RecitationPlaybackService;->perform(Ljava/util/function/Consumer;)Z

    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->resolve()V

    return-void
.end method

.method public pushRange(Lcom/getcapacitor/PluginCall;)V
    .registers 9
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 38
    const-string v0, "id"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .local v0, "id":Ljava/lang/String;
    const-string v2, "bytes"

    invoke-virtual {p1, v2, v1}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .local v1, "bytes":Ljava/lang/String;
    const-string v2, "offset"

    invoke-virtual {p1, v2}, Lcom/getcapacitor/PluginCall;->getInt(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    .line 39
    .local v2, "offset":Ljava/lang/Integer;
    sget-object v3, Lcom/quranoffline/preview/RecitationPlugin;->ranges:Ljava/util/Map;

    invoke-interface {v3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/quranoffline/preview/RecitationRangeFile;

    .local v3, "f":Lcom/quranoffline/preview/RecitationRangeFile;
    if-eqz v3, :cond_4a

    if-eqz v2, :cond_4a

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_4a

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    const v5, 0x55730

    if-le v4, v5, :cond_30

    goto :goto_4a

    .line 40
    :cond_30
    :try_start_30
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v4

    int-to-long v4, v4

    const/4 v6, 0x0

    invoke-static {v1, v6}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v6

    invoke-virtual {v3, v4, v5, v6}, Lcom/quranoffline/preview/RecitationRangeFile;->supply(J[B)V

    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->resolve()V
    :try_end_40
    .catch Ljava/lang/IllegalArgumentException; {:try_start_30 .. :try_end_40} :catch_43
    .catch Ljava/io/IOException; {:try_start_30 .. :try_end_40} :catch_41

    goto :goto_49

    :catch_41
    move-exception v4

    goto :goto_44

    :catch_43
    move-exception v4

    .local v4, "e":Ljava/lang/Exception;
    :goto_44
    const-string v5, "Could not read the saved data"

    invoke-virtual {p1, v5, v4}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;Ljava/lang/Exception;)V

    .line 41
    .end local v4    # "e":Ljava/lang/Exception;
    :goto_49
    return-void

    .line 39
    :cond_4a
    :goto_4a
    const-string v4, "Invalid recitation range"

    invoke-virtual {p1, v4}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    return-void
.end method

.method public queueLocal(Lcom/getcapacitor/PluginCall;)V
    .registers 2
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    invoke-static {p1}, Lcom/quranoffline/preview/NativeRecitationQueue;->enqueueFromBridge(Lcom/getcapacitor/PluginCall;)V

    return-void
.end method

.method public refreshRange(Lcom/getcapacitor/PluginCall;)V
    .registers 5
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 42
    sget-object v0, Lcom/quranoffline/preview/RecitationPlugin;->ranges:Ljava/util/Map;

    const-string v1, "id"

    const-string v2, ""

    invoke-virtual {p1, v1, v2}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/quranoffline/preview/RecitationRangeFile;

    .local v0, "f":Lcom/quranoffline/preview/RecitationRangeFile;
    if-eqz v0, :cond_15

    invoke-virtual {v0}, Lcom/quranoffline/preview/RecitationRangeFile;->replayPending()V

    :cond_15
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->resolve()V

    return-void
.end method

.method public resume(Lcom/getcapacitor/PluginCall;)V
    .registers 3
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 66
    new-instance v0, Lcom/quranoffline/preview/RecitationPlugin$$ExternalSyntheticLambda6;

    invoke-direct {v0}, Lcom/quranoffline/preview/RecitationPlugin$$ExternalSyntheticLambda6;-><init>()V

    invoke-static {v0}, Lcom/quranoffline/preview/RecitationPlaybackService;->perform(Ljava/util/function/Consumer;)Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->resolve()V

    goto :goto_14

    :cond_f
    const-string v0, "No active recitation"

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    :goto_14
    return-void
.end method

.method public seek(Lcom/getcapacitor/PluginCall;)V
    .registers 5
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 69
    const-wide/16 v0, 0x0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    const-string v1, "position"

    invoke-virtual {p1, v1, v0}, Lcom/getcapacitor/PluginCall;->getDouble(Ljava/lang/String;Ljava/lang/Double;)Ljava/lang/Double;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    .local v0, "pos":D
    invoke-static {v0, v1}, Ljava/lang/Double;->isFinite(D)Z

    move-result v2

    if-eqz v2, :cond_1e

    new-instance v2, Lcom/quranoffline/preview/RecitationPlugin$$ExternalSyntheticLambda1;

    invoke-direct {v2, v0, v1}, Lcom/quranoffline/preview/RecitationPlugin$$ExternalSyntheticLambda1;-><init>(D)V

    invoke-static {v2}, Lcom/quranoffline/preview/RecitationPlaybackService;->perform(Ljava/util/function/Consumer;)Z

    :cond_1e
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->resolve()V

    return-void
.end method

.method public start(Lcom/getcapacitor/PluginCall;)V
    .registers 24
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 45
    move-object/from16 v1, p1

    const-string v0, "token"

    const-string v2, ""

    invoke-virtual {v1, v0, v2}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .local v3, "token":Ljava/lang/String;
    const-string v4, "owner"

    invoke-virtual {v1, v4, v2}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .local v5, "owner":Ljava/lang/String;
    const-string v6, "rid"

    invoke-virtual {v1, v6, v2}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .local v7, "rid":Ljava/lang/String;
    const-string v8, "title"

    invoke-virtual {v1, v8, v2}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .local v9, "title":Ljava/lang/String;
    const-string v10, "artist"

    invoke-virtual {v1, v10, v2}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .local v11, "artist":Ljava/lang/String;
    const-string v12, "url"

    invoke-virtual {v1, v12, v2}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .local v2, "url":Ljava/lang/String;
    const-string v12, "localId"

    invoke-virtual {v1, v12}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 46
    .local v12, "id":Ljava/lang/String;
    const/4 v13, 0x0

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    const-string v15, "s"

    invoke-virtual {v1, v15, v14}, Lcom/getcapacitor/PluginCall;->getInt(Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/Integer;->intValue()I

    move-result v14

    .local v14, "chapter":I
    const-wide/16 v15, 0x0

    invoke-static/range {v15 .. v16}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v15

    const-string v13, "position"

    invoke-virtual {v1, v13, v15}, Lcom/getcapacitor/PluginCall;->getDouble(Ljava/lang/String;Ljava/lang/Double;)Ljava/lang/Double;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v17

    .line 47
    .local v17, "elapsed":D
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v15

    if-nez v15, :cond_14d

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v15

    move-object/from16 v19, v13

    const/16 v13, 0x64

    if-gt v15, v13, :cond_14d

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v15

    if-nez v15, :cond_14d

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v15

    if-gt v15, v13, :cond_14d

    const-string v13, "[a-z0-9_-]{1,60}"

    invoke-virtual {v7, v13}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_14d

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-nez v13, :cond_14d

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v13

    const/16 v15, 0xb4

    if-gt v13, v15, :cond_14d

    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-nez v13, :cond_14d

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v13

    if-gt v13, v15, :cond_14d

    const/4 v13, 0x1

    if-lt v14, v13, :cond_14d

    const/16 v15, 0x72

    if-gt v14, v15, :cond_14d

    invoke-static/range {v17 .. v18}, Ljava/lang/Double;->isFinite(D)Z

    move-result v15

    if-nez v15, :cond_9d

    move-object v8, v2

    move-object v6, v3

    move-object v3, v1

    goto/16 :goto_150

    .line 48
    :cond_9d
    if-nez v12, :cond_a1

    const/4 v15, 0x0

    goto :goto_a9

    :cond_a1
    sget-object v15, Lcom/quranoffline/preview/RecitationPlugin;->ranges:Ljava/util/Map;

    invoke-interface {v15, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/quranoffline/preview/RecitationRangeFile;

    .line 49
    .local v15, "file":Lcom/quranoffline/preview/RecitationRangeFile;
    :goto_a9
    if-eqz v12, :cond_b9

    if-eqz v15, :cond_b3

    invoke-virtual {v15}, Lcom/quranoffline/preview/RecitationRangeFile;->readyForPlayback()Z

    move-result v20

    if-nez v20, :cond_b9

    :cond_b3
    const-string v0, "Incomplete offline recitation"

    invoke-virtual {v1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    return-void

    .line 50
    :cond_b9
    if-nez v15, :cond_c7

    invoke-static {v2}, Lcom/quranoffline/preview/RecitationPlugin;->allowedSource(Ljava/lang/String;)Z

    move-result v20

    if-nez v20, :cond_c7

    const-string v0, "Invalid recitation source"

    invoke-virtual {v1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    return-void

    .line 51
    :cond_c7
    new-instance v13, Landroid/content/Intent;

    move-object/from16 v21, v15

    .end local v15    # "file":Lcom/quranoffline/preview/RecitationRangeFile;
    .local v21, "file":Lcom/quranoffline/preview/RecitationRangeFile;
    invoke-virtual/range {p0 .. p0}, Lcom/quranoffline/preview/RecitationPlugin;->getContext()Landroid/content/Context;

    move-result-object v15

    const-class v1, Lcom/quranoffline/preview/RecitationPlaybackService;

    invoke-direct {v13, v15, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "mushafi.PLAY_TRACK"

    invoke-virtual {v13, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    .line 52
    invoke-virtual {v1, v0, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0, v6, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "chapter"

    invoke-virtual {v0, v1, v14}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v0

    .line 53
    invoke-virtual {v0, v8, v9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0, v10, v11}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "source"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "rangeId"

    invoke-virtual {v0, v1, v12}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    if-eqz v21, :cond_104

    const/4 v13, 0x1

    goto :goto_105

    :cond_104
    const/4 v13, 0x0

    :goto_105
    const-string v1, "local"

    invoke-virtual {v0, v1, v13}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object v0

    const-wide v15, 0x408f400000000000L    # 1000.0

    move-object v4, v2

    .end local v2    # "url":Ljava/lang/String;
    .local v4, "url":Ljava/lang/String;
    mul-double v1, v17, v15

    double-to-long v1, v1

    move-object v6, v3

    move-object v8, v4

    .end local v3    # "token":Ljava/lang/String;
    .end local v4    # "url":Ljava/lang/String;
    .local v6, "token":Ljava/lang/String;
    .local v8, "url":Ljava/lang/String;
    const-wide/16 v3, 0x0

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    move-object/from16 v3, v19

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    move-result-object v1

    move-object/from16 v0, p1

    invoke-static {v0, v1}, Lcom/quranoffline/preview/NativeRecitationQueue;->putPlan(Lcom/getcapacitor/PluginCall;Landroid/content/Intent;)V

    .line 55
    .local v1, "intent":Landroid/content/Intent;
    :try_start_127
    new-instance v0, Lcom/quranoffline/preview/RecitationPlugin$$ExternalSyntheticLambda5;

    invoke-direct {v0, v1}, Lcom/quranoffline/preview/RecitationPlugin$$ExternalSyntheticLambda5;-><init>(Landroid/content/Intent;)V

    invoke-static {v0}, Lcom/quranoffline/preview/RecitationPlaybackService;->perform(Ljava/util/function/Consumer;)Z

    move-result v0

    if-nez v0, :cond_139

    invoke-virtual/range {p0 .. p0}, Lcom/quranoffline/preview/RecitationPlugin;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->startForegroundService(Landroid/content/Context;Landroid/content/Intent;)V

    .line 56
    :cond_139
    invoke-virtual/range {p1 .. p1}, Lcom/getcapacitor/PluginCall;->resolve()V
    :try_end_13c
    .catch Ljava/lang/RuntimeException; {:try_start_127 .. :try_end_13c} :catch_13f

    .line 57
    move-object/from16 v3, p1

    goto :goto_14c

    :catch_13f
    move-exception v0

    .local v0, "e":Ljava/lang/RuntimeException;
    if-eqz v21, :cond_145

    invoke-virtual/range {v21 .. v21}, Lcom/quranoffline/preview/RecitationRangeFile;->close()V

    :cond_145
    const-string v2, "Cannot start background audio"

    move-object/from16 v3, p1

    invoke-virtual {v3, v2, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;Ljava/lang/Exception;)V

    .line 58
    .end local v0    # "e":Ljava/lang/RuntimeException;
    :goto_14c
    return-void

    .line 47
    .end local v1    # "intent":Landroid/content/Intent;
    .end local v6    # "token":Ljava/lang/String;
    .end local v8    # "url":Ljava/lang/String;
    .end local v21    # "file":Lcom/quranoffline/preview/RecitationRangeFile;
    .restart local v2    # "url":Ljava/lang/String;
    .restart local v3    # "token":Ljava/lang/String;
    :cond_14d
    move-object v8, v2

    move-object v6, v3

    move-object v3, v1

    .end local v2    # "url":Ljava/lang/String;
    .end local v3    # "token":Ljava/lang/String;
    .restart local v6    # "token":Ljava/lang/String;
    .restart local v8    # "url":Ljava/lang/String;
    :goto_150
    const-string v0, "Invalid recitation metadata"

    invoke-virtual {v3, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    return-void
.end method

.method public stop(Lcom/getcapacitor/PluginCall;)V
    .registers 3
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 68
    new-instance v0, Lcom/quranoffline/preview/RecitationPlugin$$ExternalSyntheticLambda7;

    invoke-direct {v0}, Lcom/quranoffline/preview/RecitationPlugin$$ExternalSyntheticLambda7;-><init>()V

    invoke-static {v0}, Lcom/quranoffline/preview/RecitationPlaybackService;->perform(Ljava/util/function/Consumer;)Z

    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->resolve()V

    return-void
.end method
