.class public final Lcom/quranoffline/preview/MushafiAdhan;
.super Lcom/getcapacitor/Plugin;
.source "MushafiAdhan.java"


# annotations
.annotation runtime Lcom/getcapacitor/annotation/CapacitorPlugin;
    name = "MushafiAdhan"
    permissions = {
        .subannotation Lcom/getcapacitor/annotation/Permission;
            alias = "notify"
            strings = {
                "android.permission.POST_NOTIFICATIONS"
            }
        .end subannotation
    }
.end annotation


# instance fields
.field private asked:Z

.field private final mediaJob:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "Ljava/util/concurrent/atomic/AtomicBoolean;",
            ">;"
        }
    .end annotation
.end field

.field private final mediaWorker:Ljava/util/concurrent/ExecutorService;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 22
    invoke-direct {p0}, Lcom/getcapacitor/Plugin;-><init>()V

    .line 23
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/quranoffline/preview/MushafiAdhan;->mediaWorker:Ljava/util/concurrent/ExecutorService;

    .line 24
    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    iput-object v0, p0, Lcom/quranoffline/preview/MushafiAdhan;->mediaJob:Ljava/util/concurrent/atomic/AtomicReference;

    return-void
.end method

.method private afterNotify(Lcom/getcapacitor/PluginCall;)V
    .registers 2
    .annotation runtime Lcom/getcapacitor/annotation/PermissionCallback;
    .end annotation

    .line 48
    invoke-virtual {p0, p1}, Lcom/quranoffline/preview/MushafiAdhan;->status(Lcom/getcapacitor/PluginCall;)V

    return-void
.end method


# virtual methods
.method public cancelVoiceDownload(Lcom/getcapacitor/PluginCall;)V
    .registers 4
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 31
    iget-object v0, p0, Lcom/quranoffline/preview/MushafiAdhan;->mediaJob:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    if-eqz v0, :cond_e

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    :cond_e
    invoke-virtual {p0, p1}, Lcom/quranoffline/preview/MushafiAdhan;->status(Lcom/getcapacitor/PluginCall;)V

    return-void
.end method

.method public disable(Lcom/getcapacitor/PluginCall;)V
    .registers 3
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 54
    invoke-virtual {p0}, Lcom/quranoffline/preview/MushafiAdhan;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/quranoffline/preview/AdhanSystem;->disable(Landroid/content/Context;)V

    invoke-virtual {p0, p1}, Lcom/quranoffline/preview/MushafiAdhan;->status(Lcom/getcapacitor/PluginCall;)V

    return-void
.end method

.method public downloadVoice(Lcom/getcapacitor/PluginCall;)V
    .registers 6
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 27
    const-string v0, "id"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/quranoffline/preview/AdhanMedia;->source(Ljava/lang/String;)Lcom/quranoffline/preview/AdhanMedia$Source;

    move-result-object v0

    if-nez v0, :cond_14

    const-string v0, "Recording not available"

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    return-void

    .line 28
    :cond_14
    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iget-object v2, p0, Lcom/quranoffline/preview/MushafiAdhan;->mediaJob:Ljava/util/concurrent/atomic/AtomicReference;

    const/4 v3, 0x0

    invoke-static {v2, v3, v1}, Lcom/quranoffline/preview/MushafiAdhan$$ExternalSyntheticBackportWithForwarding0;->m(Ljava/util/concurrent/atomic/AtomicReference;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_28

    const-string v0, "Another recording is downloading"

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    return-void

    .line 29
    :cond_28
    iget-object v2, p0, Lcom/quranoffline/preview/MushafiAdhan;->mediaWorker:Ljava/util/concurrent/ExecutorService;

    new-instance v3, Lcom/quranoffline/preview/MushafiAdhan$$ExternalSyntheticLambda2;

    invoke-direct {v3, p0, v1, v0, p1}, Lcom/quranoffline/preview/MushafiAdhan$$ExternalSyntheticLambda2;-><init>(Lcom/quranoffline/preview/MushafiAdhan;Ljava/util/concurrent/atomic/AtomicBoolean;Lcom/quranoffline/preview/AdhanMedia$Source;Lcom/getcapacitor/PluginCall;)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public enable(Lcom/getcapacitor/PluginCall;)V
    .registers 6
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 50
    const-string v0, ""

    :try_start_2
    const-string v1, "times"

    invoke-virtual {p1, v1, v0}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_47

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const v3, 0xf618

    if-gt v2, v3, :cond_47

    .line 51
    const-string v2, "recordings"

    invoke-virtual {p1, v2, v0}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_41

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x400

    if-gt v2, v3, :cond_41

    .line 52
    invoke-virtual {p0}, Lcom/quranoffline/preview/MushafiAdhan;->getContext()Landroid/content/Context;

    move-result-object v2

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0, v1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    invoke-static {v2, v3, v0}, Lcom/quranoffline/preview/AdhanSystem;->save(Landroid/content/Context;Lorg/json/JSONObject;Lorg/json/JSONArray;)Lcom/getcapacitor/JSObject;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V

    return-void

    .line 51
    :cond_41
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0

    .line 50
    :cond_47
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0
    :try_end_4d
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_4d} :catch_4d

    .line 53
    :catch_4d
    const-string v0, "Could not schedule the adhan"

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    return-void
.end method

.method public exactSettings(Lcom/getcapacitor/PluginCall;)V
    .registers 7
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 35
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-ge v0, v1, :cond_a

    invoke-virtual {p0, p1}, Lcom/quranoffline/preview/MushafiAdhan;->status(Lcom/getcapacitor/PluginCall;)V

    return-void

    .line 36
    :cond_a
    :try_start_a
    invoke-virtual {p0}, Lcom/quranoffline/preview/MushafiAdhan;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.REQUEST_SCHEDULE_EXACT_ALARM"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "package:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/quranoffline/preview/MushafiAdhan;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AppCompatActivity;->startActivity(Landroid/content/Intent;)V

    invoke-virtual {p0, p1}, Lcom/quranoffline/preview/MushafiAdhan;->status(Lcom/getcapacitor/PluginCall;)V
    :try_end_35
    .catch Ljava/lang/RuntimeException; {:try_start_a .. :try_end_35} :catch_36

    return-void

    :catch_36
    const-string v0, "Could not open alarms settings"

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$0$com-quranoffline-preview-MushafiAdhan(Ljava/util/concurrent/atomic/AtomicBoolean;Lcom/quranoffline/preview/AdhanMedia$Source;Lcom/getcapacitor/PluginCall;)V
    .registers 6

    .line 0
    const/4 v0, 0x0

    .line 29
    :try_start_1
    invoke-virtual {p0}, Lcom/quranoffline/preview/MushafiAdhan;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, p2, p1}, Lcom/quranoffline/preview/AdhanMedia;->download(Landroid/content/Context;Lcom/quranoffline/preview/AdhanMedia$Source;Ljava/util/concurrent/atomic/AtomicBoolean;)V

    invoke-virtual {p0, p3}, Lcom/quranoffline/preview/MushafiAdhan;->status(Lcom/getcapacitor/PluginCall;)V
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_b} :catch_13
    .catchall {:try_start_1 .. :try_end_b} :catchall_11

    iget-object p2, p0, Lcom/quranoffline/preview/MushafiAdhan;->mediaJob:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-static {p2, p1, v0}, Lcom/quranoffline/preview/MushafiAdhan$$ExternalSyntheticBackportWithForwarding0;->m(Ljava/util/concurrent/atomic/AtomicReference;Ljava/lang/Object;Ljava/lang/Object;)Z

    return-void

    :catchall_11
    move-exception p2

    goto :goto_27

    :catch_13
    :try_start_13
    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p2

    if-eqz p2, :cond_1c

    const-string p2, "Download cancelled"

    goto :goto_1e

    :cond_1c
    const-string p2, "Could not download this recording"

    :goto_1e
    invoke-virtual {p3, p2}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V
    :try_end_21
    .catchall {:try_start_13 .. :try_end_21} :catchall_11

    iget-object p2, p0, Lcom/quranoffline/preview/MushafiAdhan;->mediaJob:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-static {p2, p1, v0}, Lcom/quranoffline/preview/MushafiAdhan$$ExternalSyntheticBackportWithForwarding0;->m(Ljava/util/concurrent/atomic/AtomicReference;Ljava/lang/Object;Ljava/lang/Object;)Z

    return-void

    :goto_27
    iget-object p3, p0, Lcom/quranoffline/preview/MushafiAdhan;->mediaJob:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-static {p3, p1, v0}, Lcom/quranoffline/preview/MushafiAdhan$$ExternalSyntheticBackportWithForwarding0;->m(Ljava/util/concurrent/atomic/AtomicReference;Ljava/lang/Object;Ljava/lang/Object;)Z

    throw p2
.end method

.method synthetic lambda$1$com-quranoffline-preview-MushafiAdhan(Lcom/getcapacitor/PluginCall;)V
    .registers 7

    .line 32
    :try_start_0
    new-instance v0, Lcom/getcapacitor/JSObject;

    invoke-direct {v0}, Lcom/getcapacitor/JSObject;-><init>()V

    const-string v1, "file"

    invoke-virtual {p0}, Lcom/quranoffline/preview/MushafiAdhan;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "id"

    const-string v4, ""

    invoke-virtual {p1, v3, v4}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/quranoffline/preview/AdhanMedia;->listenUrl(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V
    :try_end_1e
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_1e} :catch_1f

    return-void

    :catch_1f
    const-string v0, "Recording not available"

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    return-void
.end method

.method public localVoiceSource(Lcom/getcapacitor/PluginCall;)V
    .registers 4
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 32
    iget-object v0, p0, Lcom/quranoffline/preview/MushafiAdhan;->mediaWorker:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/quranoffline/preview/MushafiAdhan$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lcom/quranoffline/preview/MushafiAdhan$$ExternalSyntheticLambda1;-><init>(Lcom/quranoffline/preview/MushafiAdhan;Lcom/getcapacitor/PluginCall;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public notifications(Lcom/getcapacitor/PluginCall;)V
    .registers 6
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 39
    invoke-virtual {p0}, Lcom/quranoffline/preview/MushafiAdhan;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/quranoffline/preview/AdhanSystem;->notifications(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-virtual {p0, p1}, Lcom/quranoffline/preview/MushafiAdhan;->status(Lcom/getcapacitor/PluginCall;)V

    return-void

    .line 41
    :cond_e
    :try_start_e
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    const/4 v2, 0x1

    if-lt v0, v1, :cond_2f

    iget-boolean v0, p0, Lcom/quranoffline/preview/MushafiAdhan;->asked:Z

    if-nez v0, :cond_2f

    invoke-virtual {p0}, Lcom/quranoffline/preview/MushafiAdhan;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_2f

    iput-boolean v2, p0, Lcom/quranoffline/preview/MushafiAdhan;->asked:Z

    const-string v0, "notify"

    const-string v1, "afterNotify"

    invoke-virtual {p0, v0, p1, v1}, Lcom/quranoffline/preview/MushafiAdhan;->requestPermissionForAlias(Ljava/lang/String;Lcom/getcapacitor/PluginCall;Ljava/lang/String;)V

    return-void

    .line 42
    :cond_2f
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_40

    invoke-virtual {p0}, Lcom/quranoffline/preview/MushafiAdhan;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/quranoffline/preview/AdhanSystem;->appNotifications(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_40

    goto :goto_41

    :cond_40
    const/4 v2, 0x0

    .line 43
    :goto_41
    new-instance v0, Landroid/content/Intent;

    if-eqz v2, :cond_48

    const-string v3, "android.settings.CHANNEL_NOTIFICATION_SETTINGS"

    goto :goto_51

    :cond_48
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v1, :cond_4f

    const-string v3, "android.settings.APP_NOTIFICATION_SETTINGS"

    goto :goto_51

    :cond_4f
    const-string v3, "android.settings.APPLICATION_DETAILS_SETTINGS"

    :goto_51
    invoke-direct {v0, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    if-eqz v2, :cond_5d

    const-string v2, "android.provider.extra.CHANNEL_ID"

    const-string v3, "mushafi-prayer-adhan"

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 44
    :cond_5d
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v2, v1, :cond_6f

    const-string v1, "android.provider.extra.APP_PACKAGE"

    invoke-virtual {p0}, Lcom/quranoffline/preview/MushafiAdhan;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    goto :goto_8c

    :cond_6f
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "package:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/quranoffline/preview/MushafiAdhan;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    :goto_8c
    invoke-virtual {p0}, Lcom/quranoffline/preview/MushafiAdhan;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroidx/appcompat/app/AppCompatActivity;->startActivity(Landroid/content/Intent;)V

    invoke-virtual {p0, p1}, Lcom/quranoffline/preview/MushafiAdhan;->status(Lcom/getcapacitor/PluginCall;)V
    :try_end_96
    .catch Ljava/lang/RuntimeException; {:try_start_e .. :try_end_96} :catch_97

    return-void

    .line 45
    :catch_97
    const-string v0, "Could not open notifications settings"

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    return-void
.end method

.method public status(Lcom/getcapacitor/PluginCall;)V
    .registers 3
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 25
    invoke-virtual {p0}, Lcom/quranoffline/preview/MushafiAdhan;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/quranoffline/preview/AdhanSystem;->status(Landroid/content/Context;)Lcom/getcapacitor/JSObject;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V

    return-void
.end method
