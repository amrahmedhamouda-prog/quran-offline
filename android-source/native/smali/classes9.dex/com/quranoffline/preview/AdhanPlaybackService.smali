.class public final Lcom/quranoffline/preview/AdhanPlaybackService;
.super Landroid/app/Service;
.source "AdhanPlaybackService.java"


# static fields
.field private static final CHANNEL:Ljava/lang/String; = "mushafi-prayer-adhan"

.field private static final ID:I = 0x1417

.field static final PLAY:Ljava/lang/String; = "mushafi.PLAY_ADHAN"

.field static final STOP:Ljava/lang/String; = "mushafi.STOP_ADHAN"


# instance fields
.field private final attrs:Landroid/media/AudioAttributes;

.field private audio:Landroid/media/AudioManager;

.field private final expiry:Ljava/lang/Runnable;

.field private focus:Landroid/media/AudioFocusRequest;

.field private final h:Landroid/os/Handler;

.field private final loss:Landroid/media/AudioManager$OnAudioFocusChangeListener;

.field private player:Landroid/media/MediaPlayer;


# direct methods
.method public static synthetic $r8$lambda$rj8hTZhqWSPf2tNcJFf_kv6AWTU(Lcom/quranoffline/preview/AdhanPlaybackService;)V
    .registers 1

    invoke-direct {p0}, Lcom/quranoffline/preview/AdhanPlaybackService;->close()V

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .line 13
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 20
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/quranoffline/preview/AdhanPlaybackService;->h:Landroid/os/Handler;

    .line 21
    new-instance v0, Lcom/quranoffline/preview/AdhanPlaybackService$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/quranoffline/preview/AdhanPlaybackService$$ExternalSyntheticLambda3;-><init>(Lcom/quranoffline/preview/AdhanPlaybackService;)V

    iput-object v0, p0, Lcom/quranoffline/preview/AdhanPlaybackService;->expiry:Ljava/lang/Runnable;

    .line 22
    new-instance v0, Lcom/quranoffline/preview/AdhanPlaybackService$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lcom/quranoffline/preview/AdhanPlaybackService$$ExternalSyntheticLambda4;-><init>(Lcom/quranoffline/preview/AdhanPlaybackService;)V

    iput-object v0, p0, Lcom/quranoffline/preview/AdhanPlaybackService;->loss:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    .line 23
    new-instance v0, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v0}, Landroid/media/AudioAttributes$Builder;-><init>()V

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v0

    iput-object v0, p0, Lcom/quranoffline/preview/AdhanPlaybackService;->attrs:Landroid/media/AudioAttributes;

    return-void
.end method

.method private close()V
    .registers 1

    .line 51
    invoke-direct {p0}, Lcom/quranoffline/preview/AdhanPlaybackService;->reset()V

    invoke-virtual {p0}, Lcom/quranoffline/preview/AdhanPlaybackService;->stopSelf()V

    return-void
.end method

.method private static label(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 49
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_48

    goto :goto_44

    :sswitch_8
    const-string v0, "maghrib"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_11

    goto :goto_44

    :cond_11
    const-string p0, "\u0627\u0644\u0645\u063a\u0631\u0628"

    return-object p0

    :sswitch_14
    const-string v0, "dhuhr"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1d

    goto :goto_44

    :cond_1d
    const-string p0, "\u0627\u0644\u0638\u0647\u0631"

    return-object p0

    :sswitch_20
    const-string v0, "isha"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_29

    goto :goto_44

    :cond_29
    const-string p0, "\u0627\u0644\u0639\u0634\u0627\u0621"

    return-object p0

    :sswitch_2c
    const-string v0, "fajr"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_35

    goto :goto_44

    :cond_35
    const-string p0, "\u0627\u0644\u0641\u062c\u0631"

    return-object p0

    :sswitch_38
    const-string v0, "asr"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_41

    goto :goto_44

    :cond_41
    const-string p0, "\u0627\u0644\u0639\u0635\u0631"

    return-object p0

    :goto_44
    const-string p0, ""

    return-object p0

    nop

    :sswitch_data_48
    .sparse-switch
        0x17a80 -> :sswitch_38
        0x2fd743 -> :sswitch_2c
        0x3177a3 -> :sswitch_20
        0x5b2393b -> :sswitch_14
        0x3169c376 -> :sswitch_8
    .end sparse-switch
.end method

.method private reset()V
    .registers 4

    .line 50
    iget-object v0, p0, Lcom/quranoffline/preview/AdhanPlaybackService;->h:Landroid/os/Handler;

    iget-object v1, p0, Lcom/quranoffline/preview/AdhanPlaybackService;->expiry:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/quranoffline/preview/AdhanPlaybackService;->player:Landroid/media/MediaPlayer;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/quranoffline/preview/AdhanPlaybackService;->player:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_11

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    :cond_11
    iget-object v0, p0, Lcom/quranoffline/preview/AdhanPlaybackService;->audio:Landroid/media/AudioManager;

    if-eqz v0, :cond_2c

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v0, v2, :cond_25

    iget-object v0, p0, Lcom/quranoffline/preview/AdhanPlaybackService;->focus:Landroid/media/AudioFocusRequest;

    if-eqz v0, :cond_2c

    iget-object v2, p0, Lcom/quranoffline/preview/AdhanPlaybackService;->audio:Landroid/media/AudioManager;

    invoke-virtual {v2, v0}, Landroid/media/AudioManager;->abandonAudioFocusRequest(Landroid/media/AudioFocusRequest;)I

    goto :goto_2c

    :cond_25
    iget-object v0, p0, Lcom/quranoffline/preview/AdhanPlaybackService;->audio:Landroid/media/AudioManager;

    iget-object v2, p0, Lcom/quranoffline/preview/AdhanPlaybackService;->loss:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    invoke-virtual {v0, v2}, Landroid/media/AudioManager;->abandonAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;)I

    :cond_2c
    :goto_2c
    iput-object v1, p0, Lcom/quranoffline/preview/AdhanPlaybackService;->focus:Landroid/media/AudioFocusRequest;

    iput-object v1, p0, Lcom/quranoffline/preview/AdhanPlaybackService;->audio:Landroid/media/AudioManager;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/quranoffline/preview/AdhanPlaybackService;->stopForeground(Z)V

    return-void
.end method


# virtual methods
.method synthetic lambda$1$com-quranoffline-preview-AdhanPlaybackService(I)V
    .registers 3

    .line 0
    if-gez p1, :cond_c

    .line 22
    iget-object p1, p0, Lcom/quranoffline/preview/AdhanPlaybackService;->h:Landroid/os/Handler;

    new-instance v0, Lcom/quranoffline/preview/AdhanPlaybackService$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/quranoffline/preview/AdhanPlaybackService$$ExternalSyntheticLambda3;-><init>(Lcom/quranoffline/preview/AdhanPlaybackService;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_c
    return-void
.end method

.method synthetic lambda$3$com-quranoffline-preview-AdhanPlaybackService(Landroid/media/MediaPlayer;)V
    .registers 6

    .line 44
    iget-object v0, p0, Lcom/quranoffline/preview/AdhanPlaybackService;->player:Landroid/media/MediaPlayer;

    if-ne p1, v0, :cond_31

    :try_start_4
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getDuration()I

    move-result v0

    invoke-static {v0}, Lcom/quranoffline/preview/AdhanPlan;->watchdog(I)J

    move-result-wide v0

    iget-object v2, p0, Lcom/quranoffline/preview/AdhanPlaybackService;->h:Landroid/os/Handler;

    iget-object v3, p0, Lcom/quranoffline/preview/AdhanPlaybackService;->expiry:Ljava/lang/Runnable;

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-lez v2, :cond_2a

    invoke-static {p0}, Lcom/quranoffline/preview/AdhanSystem;->quietAllowed(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_2a

    iget-object v2, p0, Lcom/quranoffline/preview/AdhanPlaybackService;->h:Landroid/os/Handler;

    iget-object v3, p0, Lcom/quranoffline/preview/AdhanPlaybackService;->expiry:Ljava/lang/Runnable;

    invoke-virtual {v2, v3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->start()V

    return-void

    :cond_2a
    invoke-direct {p0}, Lcom/quranoffline/preview/AdhanPlaybackService;->close()V
    :try_end_2d
    .catch Ljava/lang/IllegalStateException; {:try_start_4 .. :try_end_2d} :catch_2e

    return-void

    :catch_2e
    invoke-direct {p0}, Lcom/quranoffline/preview/AdhanPlaybackService;->close()V

    :cond_31
    return-void
.end method

.method synthetic lambda$4$com-quranoffline-preview-AdhanPlaybackService(Landroid/media/MediaPlayer;)V
    .registers 2

    .line 44
    invoke-direct {p0}, Lcom/quranoffline/preview/AdhanPlaybackService;->close()V

    return-void
.end method

.method synthetic lambda$5$com-quranoffline-preview-AdhanPlaybackService(Landroid/media/MediaPlayer;II)Z
    .registers 4

    .line 44
    invoke-direct {p0}, Lcom/quranoffline/preview/AdhanPlaybackService;->close()V

    const/4 p1, 0x1

    return p1
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 2

    const/4 p1, 0x0

    return-object p1
.end method

.method public onDestroy()V
    .registers 1

    .line 52
    invoke-direct {p0}, Lcom/quranoffline/preview/AdhanPlaybackService;->reset()V

    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .registers 12

    if-nez p1, :cond_4

    const/4 p2, 0x0

    goto :goto_8

    .line 26
    :cond_4
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    :goto_8
    const-string p3, "mushafi.STOP_ADHAN"

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x2

    if-eqz v0, :cond_15

    invoke-direct {p0}, Lcom/quranoffline/preview/AdhanPlaybackService;->close()V

    return v1

    .line 27
    :cond_15
    const-string v0, "mushafi.PLAY_ADHAN"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_21

    invoke-direct {p0}, Lcom/quranoffline/preview/AdhanPlaybackService;->close()V

    return v1

    .line 28
    :cond_21
    iget-object p2, p0, Lcom/quranoffline/preview/AdhanPlaybackService;->player:Landroid/media/MediaPlayer;

    if-eqz p2, :cond_26

    return v1

    .line 29
    :cond_26
    const-string p2, "prayer"

    invoke-virtual {p1, p2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 30
    const-string v0, "tag"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/quranoffline/preview/AdhanSystem;->isCurrent(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1b5

    sget-object v2, Lcom/quranoffline/preview/AdhanPlan;->PRAYERS:Ljava/util/Set;

    invoke-interface {v2, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1b5

    invoke-static {p0}, Lcom/quranoffline/preview/AdhanSystem;->quietAllowed(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_1b5

    invoke-static {p0}, Lcom/quranoffline/preview/AdhanSystem;->notifications(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_4e

    goto/16 :goto_1b5

    .line 31
    :cond_4e
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p2, p1}, Lcom/quranoffline/preview/AdhanSystem;->voiceFor(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p2}, Lcom/quranoffline/preview/AdhanPlan;->audio(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_60

    invoke-direct {p0}, Lcom/quranoffline/preview/AdhanPlaybackService;->close()V

    return v1

    .line 32
    :cond_60
    const-string v0, "audio"

    invoke-virtual {p0, v0}, Lcom/quranoffline/preview/AdhanPlaybackService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    iput-object v0, p0, Lcom/quranoffline/preview/AdhanPlaybackService;->audio:Landroid/media/AudioManager;

    if-eqz v0, :cond_1b1

    invoke-virtual {v0}, Landroid/media/AudioManager;->getRingerMode()I

    move-result v0

    if-ne v0, v1, :cond_1b1

    iget-object v0, p0, Lcom/quranoffline/preview/AdhanPlaybackService;->audio:Landroid/media/AudioManager;

    const/4 v2, 0x4

    invoke-virtual {v0, v2}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v0

    if-eqz v0, :cond_1b1

    iget-object v0, p0, Lcom/quranoffline/preview/AdhanPlaybackService;->audio:Landroid/media/AudioManager;

    invoke-virtual {v0}, Landroid/media/AudioManager;->getMode()I

    move-result v0

    if-eq v0, v1, :cond_1b1

    iget-object v0, p0, Lcom/quranoffline/preview/AdhanPlaybackService;->audio:Landroid/media/AudioManager;

    invoke-virtual {v0}, Landroid/media/AudioManager;->getMode()I

    move-result v0

    const/4 v3, 0x3

    if-ne v0, v3, :cond_8e

    goto/16 :goto_1b1

    .line 34
    :cond_8e
    :try_start_8e
    const-class v0, Landroid/app/NotificationManager;

    invoke-virtual {p0, v0}, Lcom/quranoffline/preview/AdhanPlaybackService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 35
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_98
    .catch Ljava/lang/Exception; {:try_start_8e .. :try_end_98} :catch_1ad

    const-string v4, "\u0623\u0630\u0627\u0646 \u0645\u0635\u062d\u0641\u064a \u0627\u0644\u0634\u0627\u0645\u0644"

    const-string v5, "mushafi-prayer-adhan"

    const/16 v6, 0x1a

    if-lt v3, v6, :cond_a8

    :try_start_a0
    new-instance v3, Landroid/app/NotificationChannel;

    invoke-direct {v3, v5, v4, v1}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    invoke-virtual {v0, v3}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 36
    :cond_a8
    new-instance v0, Landroid/content/Intent;

    const-class v3, Lcom/quranoffline/preview/AdhanPlaybackService;

    invoke-direct {v0, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, p3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p3

    const/high16 v0, 0xc000000

    const/16 v3, 0x18a6

    invoke-static {p0, v3, p3, v0}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p3

    .line 37
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, v6, :cond_c5

    new-instance v0, Landroid/app/Notification$Builder;

    invoke-direct {v0, p0, v5}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_ca

    :cond_c5
    new-instance v0, Landroid/app/Notification$Builder;

    invoke-direct {v0, p0}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V

    :goto_ca
    const v3, 0x108002e

    .line 38
    invoke-virtual {v0, v3}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v3

    invoke-virtual {v3, v4}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v3

    const-string v4, "malmo-fajr-v1"

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_e2

    invoke-static {p1}, Lcom/quranoffline/preview/AdhanPlan;->credit(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    goto :goto_ff

    :cond_e2
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-static {p2}, Lcom/quranoffline/preview/AdhanPlaybackService;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {v4, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p2, " \u00b7 "

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/quranoffline/preview/AdhanPlan;->credit(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :goto_ff
    invoke-virtual {v3, p2}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p2

    const/4 v3, 0x1

    invoke-virtual {p2, v3}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    move-result-object p2

    invoke-virtual {p2, v3}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object p2

    new-instance v4, Landroid/app/Notification$Action$Builder;

    const-string v5, "\u0625\u064a\u0642\u0627\u0641 \u0627\u0644\u0623\u0630\u0627\u0646"

    const v7, 0x1080023

    invoke-direct {v4, v7, v5, p3}, Landroid/app/Notification$Action$Builder;-><init>(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)V

    invoke-virtual {v4}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    .line 39
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p3, 0x1d

    const/16 v4, 0x1417

    if-lt p2, p3, :cond_12d

    invoke-virtual {v0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p2

    invoke-virtual {p0, v4, p2, v1}, Lcom/quranoffline/preview/AdhanPlaybackService;->startForeground(ILandroid/app/Notification;I)V

    goto :goto_134

    :cond_12d
    invoke-virtual {v0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p2

    invoke-virtual {p0, v4, p2}, Lcom/quranoffline/preview/AdhanPlaybackService;->startForeground(ILandroid/app/Notification;)V

    .line 40
    :goto_134
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt p2, v6, :cond_15c

    new-instance p2, Landroid/media/AudioFocusRequest$Builder;

    invoke-direct {p2, v1}, Landroid/media/AudioFocusRequest$Builder;-><init>(I)V

    iget-object p3, p0, Lcom/quranoffline/preview/AdhanPlaybackService;->loss:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    iget-object v0, p0, Lcom/quranoffline/preview/AdhanPlaybackService;->h:Landroid/os/Handler;

    invoke-virtual {p2, p3, v0}, Landroid/media/AudioFocusRequest$Builder;->setOnAudioFocusChangeListener(Landroid/media/AudioManager$OnAudioFocusChangeListener;Landroid/os/Handler;)Landroid/media/AudioFocusRequest$Builder;

    move-result-object p2

    iget-object p3, p0, Lcom/quranoffline/preview/AdhanPlaybackService;->attrs:Landroid/media/AudioAttributes;

    invoke-virtual {p2, p3}, Landroid/media/AudioFocusRequest$Builder;->setAudioAttributes(Landroid/media/AudioAttributes;)Landroid/media/AudioFocusRequest$Builder;

    move-result-object p2

    invoke-virtual {p2, v3}, Landroid/media/AudioFocusRequest$Builder;->setWillPauseWhenDucked(Z)Landroid/media/AudioFocusRequest$Builder;

    move-result-object p2

    invoke-virtual {p2}, Landroid/media/AudioFocusRequest$Builder;->build()Landroid/media/AudioFocusRequest;

    move-result-object p2

    iput-object p2, p0, Lcom/quranoffline/preview/AdhanPlaybackService;->focus:Landroid/media/AudioFocusRequest;

    iget-object p3, p0, Lcom/quranoffline/preview/AdhanPlaybackService;->audio:Landroid/media/AudioManager;

    invoke-virtual {p3, p2}, Landroid/media/AudioManager;->requestAudioFocus(Landroid/media/AudioFocusRequest;)I

    move-result p2

    goto :goto_164

    :cond_15c
    iget-object p2, p0, Lcom/quranoffline/preview/AdhanPlaybackService;->audio:Landroid/media/AudioManager;

    iget-object p3, p0, Lcom/quranoffline/preview/AdhanPlaybackService;->loss:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    invoke-virtual {p2, p3, v2, v1}, Landroid/media/AudioManager;->requestAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;II)I

    move-result p2

    :goto_164
    if-eq p2, v3, :cond_16a

    .line 41
    invoke-direct {p0}, Lcom/quranoffline/preview/AdhanPlaybackService;->close()V

    return v1

    .line 42
    :cond_16a
    new-instance p2, Landroid/media/MediaPlayer;

    invoke-direct {p2}, Landroid/media/MediaPlayer;-><init>()V

    iput-object p2, p0, Lcom/quranoffline/preview/AdhanPlaybackService;->player:Landroid/media/MediaPlayer;

    iget-object p3, p0, Lcom/quranoffline/preview/AdhanPlaybackService;->attrs:Landroid/media/AudioAttributes;

    invoke-virtual {p2, p3}, Landroid/media/MediaPlayer;->setAudioAttributes(Landroid/media/AudioAttributes;)V

    iget-object p2, p0, Lcom/quranoffline/preview/AdhanPlaybackService;->player:Landroid/media/MediaPlayer;

    invoke-virtual {p2, p0, v3}, Landroid/media/MediaPlayer;->setWakeMode(Landroid/content/Context;I)V

    .line 43
    iget-object p2, p0, Lcom/quranoffline/preview/AdhanPlaybackService;->player:Landroid/media/MediaPlayer;

    invoke-static {p0, p2, p1}, Lcom/quranoffline/preview/AdhanMedia;->setDataSource(Landroid/content/Context;Landroid/media/MediaPlayer;Ljava/lang/String;)Ljava/lang/String;

    .line 44
    iget-object p1, p0, Lcom/quranoffline/preview/AdhanPlaybackService;->player:Landroid/media/MediaPlayer;

    new-instance p2, Lcom/quranoffline/preview/AdhanPlaybackService$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Lcom/quranoffline/preview/AdhanPlaybackService$$ExternalSyntheticLambda0;-><init>(Lcom/quranoffline/preview/AdhanPlaybackService;)V

    invoke-virtual {p1, p2}, Landroid/media/MediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    iget-object p1, p0, Lcom/quranoffline/preview/AdhanPlaybackService;->player:Landroid/media/MediaPlayer;

    new-instance p2, Lcom/quranoffline/preview/AdhanPlaybackService$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0}, Lcom/quranoffline/preview/AdhanPlaybackService$$ExternalSyntheticLambda1;-><init>(Lcom/quranoffline/preview/AdhanPlaybackService;)V

    invoke-virtual {p1, p2}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    iget-object p1, p0, Lcom/quranoffline/preview/AdhanPlaybackService;->player:Landroid/media/MediaPlayer;

    new-instance p2, Lcom/quranoffline/preview/AdhanPlaybackService$$ExternalSyntheticLambda2;

    invoke-direct {p2, p0}, Lcom/quranoffline/preview/AdhanPlaybackService$$ExternalSyntheticLambda2;-><init>(Lcom/quranoffline/preview/AdhanPlaybackService;)V

    invoke-virtual {p1, p2}, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    .line 45
    iget-object p1, p0, Lcom/quranoffline/preview/AdhanPlaybackService;->h:Landroid/os/Handler;

    iget-object p2, p0, Lcom/quranoffline/preview/AdhanPlaybackService;->expiry:Ljava/lang/Runnable;

    const-wide/16 v2, 0x7530

    invoke-virtual {p1, p2, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    iget-object p1, p0, Lcom/quranoffline/preview/AdhanPlaybackService;->player:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->prepareAsync()V
    :try_end_1ac
    .catch Ljava/lang/Exception; {:try_start_a0 .. :try_end_1ac} :catch_1ad

    goto :goto_1b0

    .line 46
    :catch_1ad
    invoke-direct {p0}, Lcom/quranoffline/preview/AdhanPlaybackService;->close()V

    :goto_1b0
    return v1

    .line 32
    :cond_1b1
    :goto_1b1
    invoke-direct {p0}, Lcom/quranoffline/preview/AdhanPlaybackService;->close()V

    return v1

    .line 30
    :cond_1b5
    :goto_1b5
    invoke-direct {p0}, Lcom/quranoffline/preview/AdhanPlaybackService;->close()V

    return v1
.end method
