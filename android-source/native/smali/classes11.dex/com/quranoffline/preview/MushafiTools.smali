.class public final Lcom/quranoffline/preview/MushafiTools;
.super Lcom/getcapacitor/Plugin;
.source "MushafiTools.java"


# annotations
.annotation runtime Lcom/getcapacitor/annotation/CapacitorPlugin;
    name = "MushafiTools"
    permissions = {}
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/quranoffline/preview/MushafiTools$Operation;
    }
.end annotation


# static fields
.field static final IMAGE:Ljava/util/concurrent/ExecutorService;

.field static final MAX_PNG:I = 0x300000


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 24
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/quranoffline/preview/MushafiTools;->IMAGE:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 22
    invoke-direct {p0}, Lcom/getcapacitor/Plugin;-><init>()V

    return-void
.end method

.method static synthetic lambda$2(Lcom/getcapacitor/PluginCall;Landroid/content/Context;)Lcom/getcapacitor/JSObject;
    .registers 3

    .line 30
    const-string v0, "minutes"

    invoke-virtual {p0, v0}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/quranoffline/preview/SleepClock;->duration(Ljava/lang/String;)I

    move-result p0

    invoke-static {p1, p0}, Lcom/quranoffline/preview/SleepStop;->start(Landroid/content/Context;I)Lcom/getcapacitor/JSObject;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$4(Ljava/lang/String;Lcom/getcapacitor/PluginCall;Landroid/app/Activity;)V
    .registers 7

    const/4 v0, 0x2

    const/4 v1, 0x0

    .line 52
    :try_start_2
    invoke-static {p0, v0}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p0

    invoke-static {p0}, Lcom/quranoffline/preview/MushafiTools;->validPng([B)Z

    move-result v0

    if-nez v0, :cond_12

    const-string p0, "Invalid verse image"

    invoke-virtual {p1, p0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    return-void

    .line 53
    :cond_12
    new-instance v0, Ljava/io/File;

    invoke-virtual {p2}, Landroid/app/Activity;->getCacheDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "mushafi-ayah-shares"

    invoke-direct {v0, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/quranoffline/preview/MushafiTools;->prepare(Ljava/io/File;)V

    .line 54
    const-string v2, "mushafi-ayah-"

    const-string v3, ".png"

    invoke-static {v2, v3, v0}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v0
    :try_end_28
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_28} :catch_68

    .line 55
    :try_start_28
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_2d
    .catchall {:try_start_28 .. :try_end_2d} :catchall_5b

    :try_start_2d
    invoke-virtual {v2, p0}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_30
    .catchall {:try_start_2d .. :try_end_30} :catchall_56

    :try_start_30
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_33
    .catchall {:try_start_30 .. :try_end_33} :catchall_5b

    .line 56
    :try_start_33
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, ".fileprovider"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p2, p0, v0}, Landroidx/core/content/FileProvider;->getUriForFile(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;

    move-result-object p0

    .line 58
    new-instance v1, Lcom/quranoffline/preview/MushafiTools$$ExternalSyntheticLambda0;

    invoke-direct {v1, p2, p0, p1, v0}, Lcom/quranoffline/preview/MushafiTools$$ExternalSyntheticLambda0;-><init>(Landroid/app/Activity;Landroid/net/Uri;Lcom/getcapacitor/PluginCall;Ljava/io/File;)V

    invoke-virtual {p2, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_55
    .catch Ljava/lang/Exception; {:try_start_33 .. :try_end_55} :catch_65

    return-void

    :catchall_56
    move-exception v1

    .line 55
    :try_start_57
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    throw v1
    :try_end_5b
    .catchall {:try_start_57 .. :try_end_5b} :catchall_5b

    :catchall_5b
    move-exception p0

    if-eqz v1, :cond_64

    if-eq v1, p0, :cond_63

    :try_start_60
    invoke-virtual {v1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_63
    move-object p0, v1

    :cond_64
    throw p0
    :try_end_65
    .catch Ljava/lang/Exception; {:try_start_60 .. :try_end_65} :catch_65

    :catch_65
    move-exception p0

    move-object v1, v0

    goto :goto_69

    :catch_68
    move-exception p0

    :goto_69
    if-eqz v1, :cond_6e

    .line 67
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    :cond_6e
    const-string p2, "Verse image could not be shared"

    invoke-virtual {p1, p2, p0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;Ljava/lang/Exception;)V

    return-void
.end method

.method static synthetic lambda$5(Landroid/app/Activity;Landroid/net/Uri;Lcom/getcapacitor/PluginCall;Ljava/io/File;)V
    .registers 7

    .line 60
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_3c

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_3c

    .line 61
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.SEND"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "image/png"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "android.intent.extra.STREAM"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    move-result-object v0

    .line 62
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "Quran verse"

    invoke-static {v1, v2, p1}, Landroid/content/ClipData;->newUri(Landroid/content/ContentResolver;Ljava/lang/CharSequence;Landroid/net/Uri;)Landroid/content/ClipData;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setClipData(Landroid/content/ClipData;)V

    const/4 p1, 0x1

    .line 63
    invoke-virtual {v0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const/4 p1, 0x0

    .line 64
    invoke-static {v0, p1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    invoke-virtual {p2}, Lcom/getcapacitor/PluginCall;->resolve()V

    return-void

    .line 60
    :cond_3c
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "App closed"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_44
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_44} :catch_44

    :catch_44
    move-exception p0

    .line 65
    invoke-virtual {p3}, Ljava/io/File;->delete()Z

    const-string p1, "Share panel could not be opened"

    invoke-virtual {p2, p1, p0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;Ljava/lang/Exception;)V

    return-void
.end method

.method private static prepare(Ljava/io/File;)V
    .registers 9

    .line 40
    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-nez v0, :cond_15

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_15

    :cond_d
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Share cache unavailable"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 41
    :cond_15
    :goto_15
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_1c

    goto :goto_3c

    .line 42
    :cond_1c
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const-wide/32 v3, 0x5265c00

    sub-long/2addr v1, v3

    .line 43
    array-length v3, v0

    const/4 v4, 0x0

    :goto_26
    if-lt v4, v3, :cond_3d

    .line 44
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_3c

    array-length p0, p0

    const/16 v0, 0x20

    if-ge p0, v0, :cond_34

    goto :goto_3c

    :cond_34
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Share cache limit reached"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3c
    :goto_3c
    return-void

    .line 43
    :cond_3d
    aget-object v5, v0, v4

    invoke-virtual {v5}, Ljava/io/File;->isFile()Z

    move-result v6

    if-eqz v6, :cond_5c

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    const-string v7, "mushafi-ayah-"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_5c

    invoke-virtual {v5}, Ljava/io/File;->lastModified()J

    move-result-wide v6

    cmp-long v6, v6, v1

    if-gez v6, :cond_5c

    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    :cond_5c
    add-int/lit8 v4, v4, 0x1

    goto :goto_26
.end method

.method private timer(Lcom/getcapacitor/PluginCall;Lcom/quranoffline/preview/MushafiTools$Operation;)V
    .registers 6

    .line 26
    invoke-virtual {p0}, Lcom/quranoffline/preview/MushafiTools;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0}, Lcom/quranoffline/preview/MushafiTools;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v1

    new-instance v2, Lcom/quranoffline/preview/MushafiTools$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, p1, p2, v0}, Lcom/quranoffline/preview/MushafiTools$$ExternalSyntheticLambda2;-><init>(Lcom/quranoffline/preview/MushafiTools;Lcom/getcapacitor/PluginCall;Lcom/quranoffline/preview/MushafiTools$Operation;Landroid/content/Context;)V

    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AppCompatActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static validPng([B)Z
    .registers 6

    .line 35
    array-length v0, p0

    const/16 v1, 0x28

    const/4 v2, 0x0

    if-lt v0, v1, :cond_45

    array-length v0, p0

    const/high16 v1, 0x300000

    if-le v0, v1, :cond_c

    goto :goto_45

    .line 36
    :cond_c
    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getLong()J

    move-result-wide v0

    const-wide v3, -0x76afb1b8f2f5e5f6L    # -8.091055181950927E-264

    cmp-long v0, v0, v3

    if-nez v0, :cond_45

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    const/16 v1, 0xd

    if-ne v0, v1, :cond_45

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    const v1, 0x49484452

    if-eq v0, v1, :cond_2f

    goto :goto_45

    .line 37
    :cond_2f
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p0

    const/16 v1, 0x438

    if-ne v0, v1, :cond_45

    const/16 v0, 0x384

    if-lt p0, v0, :cond_45

    const/16 v0, 0x1000

    if-gt p0, v0, :cond_45

    const/4 p0, 0x1

    return p0

    :cond_45
    :goto_45
    return v2
.end method


# virtual methods
.method protected handleOnResume()V
    .registers 2

    .line 33
    invoke-static {p0}, Lcom/quranoffline/preview/SleepStop;->listen(Lcom/quranoffline/preview/MushafiTools;)V

    invoke-virtual {p0}, Lcom/quranoffline/preview/MushafiTools;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/quranoffline/preview/SleepStop;->status(Landroid/content/Context;)Lcom/getcapacitor/JSObject;

    return-void
.end method

.method synthetic lambda$0$com-quranoffline-preview-MushafiTools(Lcom/getcapacitor/PluginCall;Lcom/quranoffline/preview/MushafiTools$Operation;Landroid/content/Context;)V
    .registers 4

    .line 27
    :try_start_0
    invoke-static {p0}, Lcom/quranoffline/preview/SleepStop;->listen(Lcom/quranoffline/preview/MushafiTools;)V

    invoke-interface {p2, p3}, Lcom/quranoffline/preview/MushafiTools$Operation;->run(Landroid/content/Context;)Lcom/getcapacitor/JSObject;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_a} :catch_b

    return-void

    :catch_b
    move-exception p2

    const-string p3, "Sleep timer could not be updated"

    invoke-virtual {p1, p3, p2}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;Ljava/lang/Exception;)V

    return-void
.end method

.method onTimerExpired(Lcom/getcapacitor/JSObject;)V
    .registers 3

    .line 32
    const-string v0, "sleepExpired"

    invoke-virtual {p0, v0, p1}, Lcom/quranoffline/preview/MushafiTools;->notifyListeners(Ljava/lang/String;Lcom/getcapacitor/JSObject;)V

    return-void
.end method

.method public shareAyahPng(Lcom/getcapacitor/PluginCall;)V
    .registers 6
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 47
    const-string v0, "png"

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/quranoffline/preview/MushafiTools;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v1

    if-eqz v0, :cond_23

    if-eqz v1, :cond_23

    .line 48
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    const v3, 0x400004

    if-le v2, v3, :cond_18

    goto :goto_23

    .line 49
    :cond_18
    sget-object v2, Lcom/quranoffline/preview/MushafiTools;->IMAGE:Ljava/util/concurrent/ExecutorService;

    new-instance v3, Lcom/quranoffline/preview/MushafiTools$$ExternalSyntheticLambda4;

    invoke-direct {v3, v0, p1, v1}, Lcom/quranoffline/preview/MushafiTools$$ExternalSyntheticLambda4;-><init>(Ljava/lang/String;Lcom/getcapacitor/PluginCall;Landroid/app/Activity;)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void

    .line 48
    :cond_23
    :goto_23
    const-string v0, "Invalid verse image"

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    return-void
.end method

.method public sleepCancel(Lcom/getcapacitor/PluginCall;)V
    .registers 3
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 31
    new-instance v0, Lcom/quranoffline/preview/MushafiTools$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/quranoffline/preview/MushafiTools$$ExternalSyntheticLambda1;-><init>()V

    invoke-direct {p0, p1, v0}, Lcom/quranoffline/preview/MushafiTools;->timer(Lcom/getcapacitor/PluginCall;Lcom/quranoffline/preview/MushafiTools$Operation;)V

    return-void
.end method

.method public sleepStart(Lcom/getcapacitor/PluginCall;)V
    .registers 3
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 30
    new-instance v0, Lcom/quranoffline/preview/MushafiTools$$ExternalSyntheticLambda3;

    invoke-direct {v0, p1}, Lcom/quranoffline/preview/MushafiTools$$ExternalSyntheticLambda3;-><init>(Lcom/getcapacitor/PluginCall;)V

    invoke-direct {p0, p1, v0}, Lcom/quranoffline/preview/MushafiTools;->timer(Lcom/getcapacitor/PluginCall;Lcom/quranoffline/preview/MushafiTools$Operation;)V

    return-void
.end method

.method public sleepStatus(Lcom/getcapacitor/PluginCall;)V
    .registers 3
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 29
    new-instance v0, Lcom/quranoffline/preview/MushafiTools$$ExternalSyntheticLambda5;

    invoke-direct {v0}, Lcom/quranoffline/preview/MushafiTools$$ExternalSyntheticLambda5;-><init>()V

    invoke-direct {p0, p1, v0}, Lcom/quranoffline/preview/MushafiTools;->timer(Lcom/getcapacitor/PluginCall;Lcom/quranoffline/preview/MushafiTools$Operation;)V

    return-void
.end method
