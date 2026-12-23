.class public final Lcom/quranoffline/preview/RecitationPlaybackService;
.super Landroid/app/Service;
.source "RecitationPlaybackService.java"


# static fields
.field static final CHANNEL:Ljava/lang/String; = "mushafi-recitation"

.field static final NOTIFICATION:I = 0x1bc6

.field static final PAUSE:Ljava/lang/String; = "mushafi.PAUSE"

.field static final PLAY:Ljava/lang/String; = "mushafi.PLAY"

.field static final PLAY_TRACK:Ljava/lang/String; = "mushafi.PLAY_TRACK"

.field static final STOP:Ljava/lang/String; = "mushafi.STOP"

.field private static volatile active:Lcom/quranoffline/preview/RecitationPlaybackService;


# instance fields
.field private final attributes:Landroid/media/AudioAttributes;

.field private audio:Landroid/media/AudioManager;

.field private chapter:I

.field private continuationFile:Ljava/lang/String;

.field private durationMs:J

.field private ended:Z

.field private failed:Z

.field private final focus:Lcom/quranoffline/preview/RecitationFocus;

.field private focusDucked:Z

.field private focusEvents:Landroid/media/AudioManager$OnAudioFocusChangeListener;

.field private focusRequested:Z

.field private foreground:Z

.field private initialMs:J

.field private local:Z

.field private final main:Landroid/os/Handler;

.field private final mediaIo:Ljava/util/concurrent/ExecutorService;

.field private nextQueue:Lcom/quranoffline/preview/NativeRecitationQueue;

.field private owner:Ljava/lang/String;

.field private playbackFile:Lcom/quranoffline/preview/RecitationRangeFile;

.field private player:Landroid/media/MediaPlayer;

.field private positionMs:J

.field private prepared:Z

.field private receiverReady:Z

.field private reciterId:Ljava/lang/String;

.field private reciterLabel:Ljava/lang/String;

.field private request:Landroid/media/AudioFocusRequest;

.field private session:Landroid/media/session/MediaSession;

.field private shuttingDown:Z

.field private source:Ljava/lang/String;

.field private final stale:Ljava/lang/Runnable;

.field private started:Z

.field private surahLabel:Ljava/lang/String;

.field private final tick:Ljava/lang/Runnable;

.field private token:Ljava/lang/String;

.field private final unplugged:Landroid/content/BroadcastReceiver;


# direct methods
.method public static synthetic $r8$lambda$91_WLvnyDOEwGreFePUypjssCvY(Lcom/quranoffline/preview/RecitationPlaybackService;Landroid/media/MediaPlayer;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/quranoffline/preview/RecitationPlaybackService;->lambda$playTrack$1(Landroid/media/MediaPlayer;)V

    return-void
.end method

.method public static synthetic $r8$lambda$KTIURNEmvqqQdnuH1trlCI-FdDM(Lcom/quranoffline/preview/RecitationPlaybackService;Landroid/media/MediaPlayer;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/quranoffline/preview/RecitationPlaybackService;->lambda$playTrack$2(Landroid/media/MediaPlayer;)V

    return-void
.end method

.method public static synthetic $r8$lambda$N2apV0Yp-cDPE9I8VWq3gs9cIcU(Lcom/quranoffline/preview/RecitationPlaybackService;Landroid/media/MediaPlayer;II)Z
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/quranoffline/preview/RecitationPlaybackService;->lambda$playTrack$4(Landroid/media/MediaPlayer;II)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$ZyqcFX_8JpyMjoYGQgVdcDEq8BM(Lcom/quranoffline/preview/RecitationPlaybackService;ZLcom/quranoffline/preview/RecitationRangeFile;Landroid/media/MediaPlayer;Ljava/lang/String;)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/quranoffline/preview/RecitationPlaybackService;->lambda$playTrack$6(ZLcom/quranoffline/preview/RecitationRangeFile;Landroid/media/MediaPlayer;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$rUJX2O578iGnxaWv-ixY48EeeB4(Lcom/quranoffline/preview/RecitationPlaybackService;Landroid/media/MediaPlayer;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/quranoffline/preview/RecitationPlaybackService;->lambda$playTrack$3(Landroid/media/MediaPlayer;)V

    return-void
.end method

.method public static synthetic $r8$lambda$wBKSiyY4TyGTuEU2hlWzgD1oXsY(Lcom/quranoffline/preview/RecitationPlaybackService;Landroid/media/MediaPlayer;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/quranoffline/preview/RecitationPlaybackService;->lambda$playTrack$5(Landroid/media/MediaPlayer;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetfocusEvents(Lcom/quranoffline/preview/RecitationPlaybackService;)Landroid/media/AudioManager$OnAudioFocusChangeListener;
    .registers 1

    iget-object p0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->focusEvents:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmain(Lcom/quranoffline/preview/RecitationPlaybackService;)Landroid/os/Handler;
    .registers 1

    iget-object p0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetshuttingDown(Lcom/quranoffline/preview/RecitationPlaybackService;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->shuttingDown:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetstarted(Lcom/quranoffline/preview/RecitationPlaybackService;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->started:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$mhandleFocus(Lcom/quranoffline/preview/RecitationPlaybackService;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/quranoffline/preview/RecitationPlaybackService;->handleFocus(I)V

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .line 15
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 20
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->main:Landroid/os/Handler;

    .line 21
    new-instance v0, Lcom/quranoffline/preview/RecitationFocus;

    invoke-direct {v0}, Lcom/quranoffline/preview/RecitationFocus;-><init>()V

    iput-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->focus:Lcom/quranoffline/preview/RecitationFocus;

    .line 22
    invoke-static {}, Ljava/util/concurrent/Executors;->newCachedThreadPool()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->mediaIo:Ljava/util/concurrent/ExecutorService;

    .line 23
    new-instance v0, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v0}, Landroid/media/AudioAttributes$Builder;-><init>()V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v0

    .line 24
    invoke-virtual {v0, v1}, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v0

    iput-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->attributes:Landroid/media/AudioAttributes;

    .line 33
    const-string v0, ""

    iput-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->token:Ljava/lang/String;

    iput-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->owner:Ljava/lang/String;

    iput-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->reciterId:Ljava/lang/String;

    iput-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->surahLabel:Ljava/lang/String;

    iput-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->reciterLabel:Ljava/lang/String;

    iput-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->source:Ljava/lang/String;

    .line 36
    new-instance v0, Lcom/quranoffline/preview/RecitationPlaybackService$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0}, Lcom/quranoffline/preview/RecitationPlaybackService$$ExternalSyntheticLambda5;-><init>(Lcom/quranoffline/preview/RecitationPlaybackService;)V

    iput-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->stale:Ljava/lang/Runnable;

    .line 37
    new-instance v0, Lcom/quranoffline/preview/RecitationPlaybackService$1;

    invoke-direct {v0, p0}, Lcom/quranoffline/preview/RecitationPlaybackService$1;-><init>(Lcom/quranoffline/preview/RecitationPlaybackService;)V

    iput-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->unplugged:Landroid/content/BroadcastReceiver;

    .line 40
    new-instance v0, Lcom/quranoffline/preview/RecitationPlaybackService$2;

    invoke-direct {v0, p0}, Lcom/quranoffline/preview/RecitationPlaybackService$2;-><init>(Lcom/quranoffline/preview/RecitationPlaybackService;)V

    iput-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->tick:Ljava/lang/Runnable;

    return-void
.end method

.method private advanceQueued()Z
    .registers 5

    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->nextQueue:Lcom/quranoffline/preview/NativeRecitationQueue;

    if-eqz v0, :cond_2b

    iget-boolean v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->shuttingDown:Z

    if-nez v1, :cond_2b

    iget-boolean v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->started:Z

    if-eqz v1, :cond_13

    iget-object v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->focus:Lcom/quranoffline/preview/RecitationFocus;

    invoke-virtual {v1}, Lcom/quranoffline/preview/RecitationFocus;->shouldPlay()Z

    move-result v1

    goto :goto_14

    :cond_13
    const/4 v1, 0x0

    :goto_14
    invoke-static {}, Lcom/quranoffline/preview/SleepStop;->dueForRecitation()Z

    move-result v2

    invoke-virtual {v0, p0, v1, v2}, Lcom/quranoffline/preview/NativeRecitationQueue;->next(Landroid/content/Context;ZZ)Landroid/content/Intent;

    move-result-object v3

    if-eqz v3, :cond_26

    invoke-direct {p0}, Lcom/quranoffline/preview/RecitationPlaybackService;->preserveCurrentSpool()V

    invoke-virtual {p0, v3}, Lcom/quranoffline/preview/RecitationPlaybackService;->playTrack(Landroid/content/Intent;)V

    const/4 v0, 0x1

    return v0

    :cond_26
    if-eqz v2, :cond_2b

    invoke-static {p0}, Lcom/quranoffline/preview/SleepStop;->expire(Landroid/content/Context;)V

    :cond_2b
    const/4 v0, 0x0

    return v0
.end method

.method private applyFocusVolume()V
    .registers 3

    iget-boolean v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->prepared:Z

    if-eqz v0, :cond_17

    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->player:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_17

    iget-boolean v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->focusDucked:Z

    if-eqz v1, :cond_10

    const v1, 0x3eb33333    # 0.35f

    goto :goto_12

    :cond_10
    const/high16 v1, 0x3f800000    # 1.0f

    :goto_12
    :try_start_12
    invoke-virtual {v0, v1, v1}, Landroid/media/MediaPlayer;->setVolume(FF)V
    :try_end_15
    .catch Ljava/lang/IllegalStateException; {:try_start_12 .. :try_end_15} :catch_16

    return-void

    :catch_16
    move-exception v0

    :cond_17
    return-void
.end method

.method private clearQueued()V
    .registers 3

    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->nextQueue:Lcom/quranoffline/preview/NativeRecitationQueue;

    if-eqz v0, :cond_a

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->nextQueue:Lcom/quranoffline/preview/NativeRecitationQueue;

    invoke-virtual {v0}, Lcom/quranoffline/preview/NativeRecitationQueue;->close()V

    :cond_a
    return-void
.end method

.method private clearSpool()V
    .registers 3

    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->continuationFile:Ljava/lang/String;

    if-eqz v0, :cond_a

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->continuationFile:Ljava/lang/String;

    invoke-static {v0}, Lcom/quranoffline/preview/NativeRecitationQueue;->deleteCurrent(Ljava/lang/String;)V

    :cond_a
    return-void
.end method

.method private command(Ljava/lang/String;I)Landroid/app/PendingIntent;
    .registers 5
    .param p1, "cmd"    # Ljava/lang/String;
    .param p2, "id"    # I

    .line 197
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/quranoffline/preview/RecitationPlaybackService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const/high16 v1, 0xc000000

    invoke-static {p0, p2, v0, v1}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    return-object v0
.end method

.method private compactTransport(Landroid/app/Notification$Builder;)[I
    .registers 7

    invoke-direct {p0}, Lcom/quranoffline/preview/RecitationPlaybackService;->transportMask()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    and-int/lit8 v3, v0, 0x10

    if-eqz v3, :cond_12

    const-string v3, "mushafi.PREVIOUS_SURAH"

    const/16 v4, 0x1a8

    invoke-direct {p0, v3, v4}, Lcom/quranoffline/preview/RecitationPlaybackService;->command(Ljava/lang/String;I)Landroid/app/PendingIntent;

    move-result-object v1

    :cond_12
    and-int/lit8 v3, v0, 0x20

    if-eqz v3, :cond_1e

    const-string v3, "mushafi.NEXT_SURAH"

    const/16 v4, 0x1a9

    invoke-direct {p0, v3, v4}, Lcom/quranoffline/preview/RecitationPlaybackService;->command(Ljava/lang/String;I)Landroid/app/PendingIntent;

    move-result-object v2

    :cond_1e
    invoke-static {p1, v1, v2}, Lcom/quranoffline/preview/LockRecitationCard;->compactActions(Landroid/app/Notification$Builder;Landroid/app/PendingIntent;Landroid/app/PendingIntent;)I

    move-result v0

    invoke-static {v0}, Lcom/quranoffline/preview/LockRecitationCard;->slots(I)[I

    move-result-object v0

    return-object v0
.end method

.method private disposePlayer()V
    .registers 4

    .line 181
    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-direct {p0}, Lcom/quranoffline/preview/RecitationPlaybackService;->clearSpool()V

    .line 182
    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->player:Landroid/media/MediaPlayer;

    .local v0, "prior":Landroid/media/MediaPlayer;
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->player:Landroid/media/MediaPlayer;

    .line 183
    iget-object v2, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->playbackFile:Lcom/quranoffline/preview/RecitationRangeFile;

    if-eqz v2, :cond_1a

    iget-object v2, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->playbackFile:Lcom/quranoffline/preview/RecitationRangeFile;

    invoke-virtual {v2}, Lcom/quranoffline/preview/RecitationRangeFile;->close()V

    iput-object v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->playbackFile:Lcom/quranoffline/preview/RecitationRangeFile;

    .line 184
    :cond_1a
    if-eqz v0, :cond_26

    iget-object v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->mediaIo:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/quranoffline/preview/RecitationPlaybackService$$ExternalSyntheticLambda8;

    invoke-direct {v2, v0}, Lcom/quranoffline/preview/RecitationPlaybackService$$ExternalSyntheticLambda8;-><init>(Landroid/media/MediaPlayer;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 185
    :cond_26
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->prepared:Z

    iput-boolean v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->started:Z

    .line 186
    return-void
.end method

.method private failure()V
    .registers 5

    .line 166
    invoke-direct {p0}, Lcom/quranoffline/preview/RecitationPlaybackService;->clearQueued()V

    invoke-direct {p0}, Lcom/quranoffline/preview/RecitationPlaybackService;->clearSpool()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->failed:Z

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->started:Z

    iget-object v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->focus:Lcom/quranoffline/preview/RecitationFocus;

    invoke-virtual {v1}, Lcom/quranoffline/preview/RecitationFocus;->clear()V

    invoke-direct {p0}, Lcom/quranoffline/preview/RecitationPlaybackService;->releaseFocus()V

    invoke-direct {p0}, Lcom/quranoffline/preview/RecitationPlaybackService;->disposePlayer()V

    invoke-virtual {p0, v0}, Lcom/quranoffline/preview/RecitationPlaybackService;->publish(Z)V

    .line 167
    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->stale:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->stale:Ljava/lang/Runnable;

    const-wide/16 v2, 0x7530

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 168
    return-void
.end method

.method private handleFocus(I)V
    .registers 6
    .param p1, "change"    # I

    .line 134
    iget-boolean v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->shuttingDown:Z

    if-eqz v0, :cond_5

    return-void

    .line 135
    :cond_5
    const/4 v0, 0x1

    if-ne p1, v0, :cond_1f

    iget-object v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->focus:Lcom/quranoffline/preview/RecitationFocus;

    invoke-virtual {v1}, Lcom/quranoffline/preview/RecitationFocus;->granted()V

    const/4 v1, 0x0

    invoke-direct {p0, v1}, Lcom/quranoffline/preview/RecitationPlaybackService;->setFocusDucked(Z)V

    iget-object v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->main:Landroid/os/Handler;

    iget-object v2, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->stale:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-direct {p0}, Lcom/quranoffline/preview/RecitationPlaybackService;->maybeStart()V

    invoke-virtual {p0, v0}, Lcom/quranoffline/preview/RecitationPlaybackService;->publish(Z)V

    goto :goto_6d

    .line 136
    :cond_1f
    const/4 v1, -0x2

    const-wide/32 v2, 0xdbba0

    if-eq p1, v1, :cond_54

    const/4 v1, -0x3

    if-ne p1, v1, :cond_34

    iget-object v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->focus:Lcom/quranoffline/preview/RecitationFocus;

    invoke-virtual {v1}, Lcom/quranoffline/preview/RecitationFocus;->shouldPlay()Z

    move-result v1

    if-eqz v1, :cond_33

    invoke-direct {p0, v0}, Lcom/quranoffline/preview/RecitationPlaybackService;->setFocusDucked(Z)V

    :cond_33
    return-void

    .line 139
    :cond_34
    const/4 v1, -0x1

    if-ne p1, v1, :cond_6d

    .line 140
    iget-object v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->focus:Lcom/quranoffline/preview/RecitationFocus;

    invoke-virtual {v1}, Lcom/quranoffline/preview/RecitationFocus;->permanentLoss()V

    invoke-direct {p0}, Lcom/quranoffline/preview/RecitationPlaybackService;->pauseEngine()V

    invoke-direct {p0}, Lcom/quranoffline/preview/RecitationPlaybackService;->releaseFocus()V

    invoke-virtual {p0, v0}, Lcom/quranoffline/preview/RecitationPlaybackService;->publish(Z)V

    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->stale:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->stale:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_6d

    .line 137
    :cond_54
    iget-object v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->focus:Lcom/quranoffline/preview/RecitationFocus;

    invoke-virtual {v1}, Lcom/quranoffline/preview/RecitationFocus;->transientLoss()V

    invoke-direct {p0}, Lcom/quranoffline/preview/RecitationPlaybackService;->pauseEngine()V

    invoke-virtual {p0, v0}, Lcom/quranoffline/preview/RecitationPlaybackService;->publish(Z)V

    .line 138
    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->stale:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->stale:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 142
    :cond_6d
    :goto_6d
    return-void
.end method

.method static synthetic lambda$disposePlayer$7(Landroid/media/MediaPlayer;)V
    .registers 2
    .param p0, "prior"    # Landroid/media/MediaPlayer;

    .line 184
    :try_start_0
    invoke-virtual {p0}, Landroid/media/MediaPlayer;->release()V
    :try_end_3
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_3} :catch_4

    goto :goto_5

    :catch_4
    move-exception v0

    :goto_5
    return-void
.end method

.method static synthetic lambda$perform$0(Lcom/quranoffline/preview/RecitationPlaybackService;Ljava/util/function/Consumer;)V
    .registers 3
    .param p0, "s"    # Lcom/quranoffline/preview/RecitationPlaybackService;
    .param p1, "action"    # Ljava/util/function/Consumer;

    .line 45
    iget-boolean v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->shuttingDown:Z

    if-nez v0, :cond_7

    invoke-interface {p1, p0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    :cond_7
    return-void
.end method

.method private synthetic lambda$playTrack$1(Landroid/media/MediaPlayer;)V
    .registers 7
    .param p1, "m"    # Landroid/media/MediaPlayer;

    .line 88
    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->player:Landroid/media/MediaPlayer;

    if-ne v0, p1, :cond_34

    iget-boolean v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->shuttingDown:Z

    if-eqz v0, :cond_9

    goto :goto_34

    :cond_9
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->prepared:Z

    const/4 v1, 0x0

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getDuration()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-long v1, v1

    iput-wide v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->durationMs:J

    iget-object v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->session:Landroid/media/session/MediaSession;

    invoke-direct {p0}, Lcom/quranoffline/preview/RecitationPlaybackService;->metadata()Landroid/media/MediaMetadata;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/media/session/MediaSession;->setMetadata(Landroid/media/MediaMetadata;)V

    iget-wide v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->initialMs:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-lez v1, :cond_2e

    iget-wide v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->initialMs:J

    invoke-virtual {p0, v1, v2}, Lcom/quranoffline/preview/RecitationPlaybackService;->seek(J)V

    :cond_2e
    invoke-direct {p0}, Lcom/quranoffline/preview/RecitationPlaybackService;->maybeStart()V

    invoke-virtual {p0, v0}, Lcom/quranoffline/preview/RecitationPlaybackService;->publish(Z)V

    :cond_34
    :goto_34
    return-void
.end method

.method private synthetic lambda$playTrack$2(Landroid/media/MediaPlayer;)V
    .registers 3
    .param p1, "m"    # Landroid/media/MediaPlayer;

    .line 89
    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->player:Landroid/media/MediaPlayer;

    if-ne v0, p1, :cond_8

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/quranoffline/preview/RecitationPlaybackService;->publish(Z)V

    :cond_8
    return-void
.end method

.method private synthetic lambda$playTrack$3(Landroid/media/MediaPlayer;)V
    .registers 6
    .param p1, "m"    # Landroid/media/MediaPlayer;

    .line 90
    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->player:Landroid/media/MediaPlayer;

    if-eq v0, p1, :cond_5

    return-void

    :cond_5
    invoke-direct {p0}, Lcom/quranoffline/preview/RecitationPlaybackService;->advanceQueued()Z

    move-result v0

    if-eqz v0, :cond_c

    return-void

    :cond_c
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->started:Z

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->ended:Z

    iget-wide v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->durationMs:J

    iput-wide v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->positionMs:J

    iget-object v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->focus:Lcom/quranoffline/preview/RecitationFocus;

    invoke-virtual {v1}, Lcom/quranoffline/preview/RecitationFocus;->clear()V

    invoke-direct {p0}, Lcom/quranoffline/preview/RecitationPlaybackService;->releaseFocus()V

    invoke-virtual {p0, v0}, Lcom/quranoffline/preview/RecitationPlaybackService;->publish(Z)V

    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->stale:Ljava/lang/Runnable;

    const-wide/16 v2, 0x7530

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private synthetic lambda$playTrack$4(Landroid/media/MediaPlayer;II)Z
    .registers 5
    .param p1, "m"    # Landroid/media/MediaPlayer;
    .param p2, "what"    # I
    .param p3, "extra"    # I

    .line 91
    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->player:Landroid/media/MediaPlayer;

    if-ne v0, p1, :cond_7

    invoke-direct {p0}, Lcom/quranoffline/preview/RecitationPlaybackService;->failure()V

    :cond_7
    const/4 v0, 0x1

    return v0
.end method

.method private synthetic lambda$playTrack$5(Landroid/media/MediaPlayer;)V
    .registers 3
    .param p1, "p"    # Landroid/media/MediaPlayer;

    .line 105
    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->player:Landroid/media/MediaPlayer;

    if-ne v0, p1, :cond_b

    iget-boolean v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->shuttingDown:Z

    if-nez v0, :cond_b

    invoke-direct {p0}, Lcom/quranoffline/preview/RecitationPlaybackService;->failure()V

    :cond_b
    return-void
.end method

.method private synthetic lambda$playTrack$6(ZLcom/quranoffline/preview/RecitationRangeFile;Landroid/media/MediaPlayer;Ljava/lang/String;)V
    .registers 8
    .param p1, "fromDisk"    # Z
    .param p2, "ranges"    # Lcom/quranoffline/preview/RecitationRangeFile;
    .param p3, "p"    # Landroid/media/MediaPlayer;
    .param p4, "input"    # Ljava/lang/String;

    .line 96
    if-eqz p1, :cond_10

    .line 97
    if-eqz p2, :cond_8

    .line 98
    :try_start_4
    invoke-virtual {p2, p3}, Lcom/quranoffline/preview/RecitationRangeFile;->openForPlayback(Landroid/media/MediaPlayer;)V

    goto :goto_13

    .line 97
    :cond_8
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Offline session unavailable"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local p1    # "fromDisk":Z
    .end local p2    # "ranges":Lcom/quranoffline/preview/RecitationRangeFile;
    .end local p3    # "p":Landroid/media/MediaPlayer;
    .end local p4    # "input":Ljava/lang/String;
    throw v0

    .line 103
    .restart local p1    # "fromDisk":Z
    .restart local p2    # "ranges":Lcom/quranoffline/preview/RecitationRangeFile;
    .restart local p3    # "p":Landroid/media/MediaPlayer;
    .restart local p4    # "input":Ljava/lang/String;
    :cond_10
    invoke-static {p3, p4}, Lcom/quranoffline/preview/NativeRecitationQueue;->openSource(Landroid/media/MediaPlayer;Ljava/lang/String;)V

    .line 104
    :goto_13
    invoke-virtual {p3}, Landroid/media/MediaPlayer;->prepareAsync()V
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_16} :catch_17

    .line 105
    goto :goto_22

    :catch_17
    move-exception v0

    .local v0, "e":Ljava/lang/Exception;
    iget-object v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->main:Landroid/os/Handler;

    new-instance v2, Lcom/quranoffline/preview/RecitationPlaybackService$$ExternalSyntheticLambda6;

    invoke-direct {v2, p0, p3}, Lcom/quranoffline/preview/RecitationPlaybackService$$ExternalSyntheticLambda6;-><init>(Lcom/quranoffline/preview/RecitationPlaybackService;Landroid/media/MediaPlayer;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .end local v0    # "e":Ljava/lang/Exception;
    :goto_22
    return-void
.end method

.method private maybeStart()V
    .registers 4

    .line 149
    iget-boolean v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->prepared:Z

    if-eqz v0, :cond_3a

    iget-boolean v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->started:Z

    if-nez v0, :cond_3a

    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->focus:Lcom/quranoffline/preview/RecitationFocus;

    invoke-virtual {v0}, Lcom/quranoffline/preview/RecitationFocus;->shouldPlay()Z

    move-result v0

    if-eqz v0, :cond_3a

    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->player:Landroid/media/MediaPlayer;

    if-nez v0, :cond_15

    goto :goto_3a

    .line 150
    :cond_15
    :try_start_15
    invoke-direct {p0}, Lcom/quranoffline/preview/RecitationPlaybackService;->applyFocusVolume()V

    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->player:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->started:Z

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->ended:Z

    iget-object v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->main:Landroid/os/Handler;

    iget-object v2, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->tick:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->main:Landroid/os/Handler;

    iget-object v2, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->tick:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    invoke-virtual {p0, v0}, Lcom/quranoffline/preview/RecitationPlaybackService;->publish(Z)V
    :try_end_34
    .catch Ljava/lang/IllegalStateException; {:try_start_15 .. :try_end_34} :catch_35

    goto :goto_39

    :catch_35
    move-exception v0

    .local v0, "e":Ljava/lang/IllegalStateException;
    invoke-direct {p0}, Lcom/quranoffline/preview/RecitationPlaybackService;->failure()V

    .line 151
    .end local v0    # "e":Ljava/lang/IllegalStateException;
    :goto_39
    return-void

    .line 149
    :cond_3a
    :goto_3a
    return-void
.end method

.method private metadata()Landroid/media/MediaMetadata;
    .registers 5

    .line 188
    new-instance v0, Landroid/media/MediaMetadata$Builder;

    invoke-direct {v0}, Landroid/media/MediaMetadata$Builder;-><init>()V

    const-string v1, "android.media.metadata.TITLE"

    iget-object v2, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->surahLabel:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaMetadata$Builder;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/media/MediaMetadata$Builder;

    move-result-object v0

    const-string v1, "android.media.metadata.DISPLAY_TITLE"

    iget-object v2, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->surahLabel:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaMetadata$Builder;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/media/MediaMetadata$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->reciterLabel:Ljava/lang/String;

    .line 189
    const-string v2, "android.media.metadata.ARTIST"

    invoke-virtual {v0, v2, v1}, Landroid/media/MediaMetadata$Builder;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/media/MediaMetadata$Builder;

    move-result-object v0

    const-string v1, "android.media.metadata.DISPLAY_SUBTITLE"

    iget-object v2, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->reciterLabel:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaMetadata$Builder;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/media/MediaMetadata$Builder;

    move-result-object v0

    iget-wide v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->durationMs:J

    .line 190
    const-string v3, "android.media.metadata.DURATION"

    invoke-virtual {v0, v3, v1, v2}, Landroid/media/MediaMetadata$Builder;->putLong(Ljava/lang/String;J)Landroid/media/MediaMetadata$Builder;

    move-result-object v0

    invoke-static {v0, p0}, Lcom/quranoffline/preview/LockRecitationCard;->metadata(Landroid/media/MediaMetadata$Builder;Landroid/content/Context;)V

    invoke-virtual {v0}, Landroid/media/MediaMetadata$Builder;->build()Landroid/media/MediaMetadata;

    move-result-object v0

    .line 188
    return-object v0
.end method

.method private notification()Landroid/app/Notification;
    .registers 10

    .line 200
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_e

    new-instance v0, Landroid/app/Notification$Builder;

    const-string v1, "mushafi-recitation"

    invoke-direct {v0, p0, v1}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_13

    :cond_e
    new-instance v0, Landroid/app/Notification$Builder;

    invoke-direct {v0, p0}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V

    .line 201
    .local v0, "n":Landroid/app/Notification$Builder;
    :goto_13
    new-instance v1, Landroid/app/Notification$Action$Builder;

    iget-boolean v2, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->started:Z

    if-eqz v2, :cond_1d

    const v2, 0x1080023

    goto :goto_20

    :cond_1d
    const v2, 0x1080024

    .line 202
    :goto_20
    iget-boolean v3, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->started:Z

    if-eqz v3, :cond_27

    const-string v3, "\u0625\u064a\u0642\u0627\u0641 \u0645\u0624\u0642\u062a"

    goto :goto_29

    :cond_27
    const-string v3, "\u062a\u0634\u063a\u064a\u0644"

    :goto_29
    iget-boolean v4, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->started:Z

    if-eqz v4, :cond_30

    const-string v4, "mushafi.PAUSE"

    goto :goto_32

    :cond_30
    const-string v4, "mushafi.PLAY"

    :goto_32
    iget-boolean v5, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->started:Z

    if-eqz v5, :cond_39

    const/16 v5, 0x1a6

    goto :goto_3b

    :cond_39
    const/16 v5, 0x1a5

    :goto_3b
    invoke-direct {p0, v4, v5}, Lcom/quranoffline/preview/RecitationPlaybackService;->command(Ljava/lang/String;I)Landroid/app/PendingIntent;

    move-result-object v4

    invoke-direct {v1, v2, v3, v4}, Landroid/app/Notification$Action$Builder;-><init>(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)V

    invoke-virtual {v1}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object v1

    .line 203
    .local v1, "toggle":Landroid/app/Notification$Action;
    sget v2, Lcom/quranoffline/preview/R$drawable;->ic_recitation_notification:I

    invoke-virtual {v0, v2}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v2

    iget-object v3, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->surahLabel:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v2

    iget-object v3, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->reciterLabel:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v2

    invoke-direct {p0}, Lcom/quranoffline/preview/RecitationPlaybackService;->openApp()Landroid/app/PendingIntent;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v2

    .line 204
    const-string v3, "transport"

    invoke-virtual {v2, v3}, Landroid/app/Notification$Builder;->setCategory(Ljava/lang/String;)Landroid/app/Notification$Builder;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/app/Notification$Builder;->setVisibility(I)Landroid/app/Notification$Builder;

    move-result-object v2

    iget-boolean v4, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->started:Z

    const/4 v5, 0x0

    if-nez v4, :cond_7b

    iget-object v4, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->focus:Lcom/quranoffline/preview/RecitationFocus;

    invoke-virtual {v4}, Lcom/quranoffline/preview/RecitationFocus;->shouldPlay()Z

    move-result v4

    if-eqz v4, :cond_79

    goto :goto_7b

    :cond_79
    move v4, v5

    goto :goto_7c

    :cond_7b
    :goto_7b
    move v4, v3

    :goto_7c
    invoke-virtual {v2, v4}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object v2

    .line 205
    invoke-virtual {v2, v3}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    move-result-object v2

    invoke-virtual {v2, v5}, Landroid/app/Notification$Builder;->setShowWhen(Z)Landroid/app/Notification$Builder;

    move-result-object v2

    const-string v4, "mushafi.STOP"

    const/16 v6, 0x1a7

    invoke-direct {p0, v4, v6}, Lcom/quranoffline/preview/RecitationPlaybackService;->command(Ljava/lang/String;I)Landroid/app/PendingIntent;

    move-result-object v7

    invoke-virtual {v2, v7}, Landroid/app/Notification$Builder;->setDeleteIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v2

    .line 206
    invoke-virtual {v2, v1}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    move-result-object v2

    new-instance v7, Landroid/app/Notification$Action$Builder;

    const-string v8, "\u0625\u063a\u0644\u0627\u0642"

    invoke-direct {p0, v4, v6}, Lcom/quranoffline/preview/RecitationPlaybackService;->command(Ljava/lang/String;I)Landroid/app/PendingIntent;

    move-result-object v4

    const v6, 0x1080038

    invoke-direct {v7, v6, v8, v4}, Landroid/app/Notification$Action$Builder;-><init>(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)V

    invoke-virtual {v7}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    move-result-object v2

    new-instance v4, Landroid/app/Notification$MediaStyle;

    invoke-direct {v4}, Landroid/app/Notification$MediaStyle;-><init>()V

    iget-object v6, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->session:Landroid/media/session/MediaSession;

    .line 207
    invoke-virtual {v6}, Landroid/media/session/MediaSession;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/app/Notification$MediaStyle;->setMediaSession(Landroid/media/session/MediaSession$Token;)Landroid/app/Notification$MediaStyle;

    move-result-object v4

    invoke-static {v2, p0}, Lcom/quranoffline/preview/LockRecitationCard;->notificationArt(Landroid/app/Notification$Builder;Landroid/content/Context;)V

    invoke-direct {p0, v2}, Lcom/quranoffline/preview/RecitationPlaybackService;->compactTransport(Landroid/app/Notification$Builder;)[I

    move-result-object v3

    invoke-virtual {v4, v3}, Landroid/app/Notification$MediaStyle;->setShowActionsInCompactView([I)Landroid/app/Notification$MediaStyle;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v2

    .line 203
    return-object v2
.end method

.method private openApp()Landroid/app/PendingIntent;
    .registers 4

    .line 193
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/quranoffline/preview/MainActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x24000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    .line 194
    .local v0, "i":Landroid/content/Intent;
    const/16 v1, 0x1a4

    const/high16 v2, 0xc000000

    invoke-static {p0, v1, v0, v2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    return-object v1
.end method

.method private pauseEngine()V
    .registers 3

    .line 153
    iget-boolean v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->started:Z

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->player:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_f

    :try_start_8
    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->player:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->pause()V
    :try_end_d
    .catch Ljava/lang/IllegalStateException; {:try_start_8 .. :try_end_d} :catch_e

    goto :goto_f

    :catch_e
    move-exception v0

    .line 154
    :cond_f
    :goto_f
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->started:Z

    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 155
    return-void
.end method

.method static perform(Ljava/util/function/Consumer;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Lcom/quranoffline/preview/RecitationPlaybackService;",
            ">;)Z"
        }
    .end annotation

    .line 43
    .local p0, "action":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Lcom/quranoffline/preview/RecitationPlaybackService;>;"
    sget-object v0, Lcom/quranoffline/preview/RecitationPlaybackService;->active:Lcom/quranoffline/preview/RecitationPlaybackService;

    .line 44
    .local v0, "s":Lcom/quranoffline/preview/RecitationPlaybackService;
    if-eqz v0, :cond_15

    iget-boolean v1, v0, Lcom/quranoffline/preview/RecitationPlaybackService;->shuttingDown:Z

    if-eqz v1, :cond_9

    goto :goto_15

    .line 45
    :cond_9
    iget-object v1, v0, Lcom/quranoffline/preview/RecitationPlaybackService;->main:Landroid/os/Handler;

    new-instance v2, Lcom/quranoffline/preview/RecitationPlaybackService$$ExternalSyntheticLambda7;

    invoke-direct {v2, v0, p0}, Lcom/quranoffline/preview/RecitationPlaybackService$$ExternalSyntheticLambda7;-><init>(Lcom/quranoffline/preview/RecitationPlaybackService;Ljava/util/function/Consumer;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    const/4 v1, 0x1

    return v1

    .line 44
    :cond_15
    :goto_15
    const/4 v1, 0x0

    return v1
.end method

.method private preserveCurrentSpool()V
    .registers 4

    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->nextQueue:Lcom/quranoffline/preview/NativeRecitationQueue;

    if-eqz v0, :cond_1f

    iget v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->chapter:I

    iget-object v2, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->playbackFile:Lcom/quranoffline/preview/RecitationRangeFile;

    if-eqz v2, :cond_14

    invoke-virtual {v0, p0, v1, v2}, Lcom/quranoffline/preview/NativeRecitationQueue;->preserveSelected(Landroid/content/Context;ILcom/quranoffline/preview/RecitationRangeFile;)Z

    move-result v2

    if-eqz v2, :cond_1f

    const/4 v2, 0x0

    iput-object v2, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->playbackFile:Lcom/quranoffline/preview/RecitationRangeFile;

    return-void

    :cond_14
    iget-object v2, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->continuationFile:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/quranoffline/preview/NativeRecitationQueue;->preserve(ILjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1f

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->continuationFile:Ljava/lang/String;

    :cond_1f
    return-void
.end method

.method static queueFromBridge(Lcom/getcapacitor/PluginCall;)V
    .registers 3

    sget-object v0, Lcom/quranoffline/preview/RecitationPlaybackService;->active:Lcom/quranoffline/preview/RecitationPlaybackService;

    if-eqz v0, :cond_a

    iget-object v1, v0, Lcom/quranoffline/preview/RecitationPlaybackService;->main:Landroid/os/Handler;

    invoke-static {v1, v0, p0}, Lcom/quranoffline/preview/NativeRecitationQueue;->postEnqueue(Landroid/os/Handler;Lcom/quranoffline/preview/RecitationPlaybackService;Lcom/getcapacitor/PluginCall;)V

    return-void

    :cond_a
    const-string v0, "No active recitation"

    invoke-virtual {p0, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    return-void
.end method

.method private refreshMediaNotification(Landroid/app/Notification;)V
    .registers 4
    .param p1, "notification"    # Landroid/app/Notification;

    .line 212
    const-class v0, Landroid/app/NotificationManager;

    invoke-virtual {p0, v0}, Lcom/quranoffline/preview/RecitationPlaybackService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    const/16 v1, 0x1bc6

    invoke-virtual {v0, v1, p1}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    .line 213
    return-void
.end method

.method private releaseFocus()V
    .registers 5

    .line 144
    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->focusEvents:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    .local v0, "old":Landroid/media/AudioManager$OnAudioFocusChangeListener;
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->focusEvents:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    invoke-direct {p0, v1}, Lcom/quranoffline/preview/RecitationPlaybackService;->setFocusDucked(Z)V

    .line 145
    iget-boolean v2, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->focusRequested:Z

    if-eqz v2, :cond_25

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1a

    if-lt v2, v3, :cond_1e

    iget-object v2, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->request:Landroid/media/AudioFocusRequest;

    if-eqz v2, :cond_1e

    iget-object v2, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->audio:Landroid/media/AudioManager;

    iget-object v3, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->request:Landroid/media/AudioFocusRequest;

    invoke-virtual {v2, v3}, Landroid/media/AudioManager;->abandonAudioFocusRequest(Landroid/media/AudioFocusRequest;)I

    goto :goto_25

    :cond_1e
    if-eqz v0, :cond_25

    iget-object v2, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->audio:Landroid/media/AudioManager;

    invoke-virtual {v2, v0}, Landroid/media/AudioManager;->abandonAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;)I

    .line 146
    :cond_25
    :goto_25
    iput-object v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->request:Landroid/media/AudioFocusRequest;

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->focusRequested:Z

    .line 147
    return-void
.end method

.method private rememberSpool(Landroid/content/Intent;)V
    .registers 4

    const-string v0, "mushafi.continuity.child"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_11

    const-string v0, "mushafi.continuity.file"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->continuationFile:Ljava/lang/String;

    :cond_11
    return-void
.end method

.method private requestFocus()V
    .registers 8

    .line 118
    new-instance v0, Lcom/quranoffline/preview/RecitationPlaybackService$5;

    invoke-direct {v0, p0}, Lcom/quranoffline/preview/RecitationPlaybackService$5;-><init>(Lcom/quranoffline/preview/RecitationPlaybackService;)V

    .line 121
    .local v0, "listener":Landroid/media/AudioManager$OnAudioFocusChangeListener;
    iput-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->focusEvents:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    .line 123
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v2, 0x1

    const/16 v3, 0x1a

    if-lt v1, v3, :cond_37

    .line 124
    new-instance v1, Landroid/media/AudioFocusRequest$Builder;

    invoke-direct {v1, v2}, Landroid/media/AudioFocusRequest$Builder;-><init>(I)V

    iget-object v4, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->attributes:Landroid/media/AudioAttributes;

    invoke-virtual {v1, v4}, Landroid/media/AudioFocusRequest$Builder;->setAudioAttributes(Landroid/media/AudioAttributes;)Landroid/media/AudioFocusRequest$Builder;

    move-result-object v1

    .line 125
    invoke-virtual {v1, v2}, Landroid/media/AudioFocusRequest$Builder;->setAcceptsDelayedFocusGain(Z)Landroid/media/AudioFocusRequest$Builder;

    move-result-object v1

    const/4 v5, 0x0

    invoke-virtual {v1, v5}, Landroid/media/AudioFocusRequest$Builder;->setWillPauseWhenDucked(Z)Landroid/media/AudioFocusRequest$Builder;

    move-result-object v1

    iget-object v4, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->main:Landroid/os/Handler;

    invoke-virtual {v1, v0, v4}, Landroid/media/AudioFocusRequest$Builder;->setOnAudioFocusChangeListener(Landroid/media/AudioManager$OnAudioFocusChangeListener;Landroid/os/Handler;)Landroid/media/AudioFocusRequest$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/media/AudioFocusRequest$Builder;->build()Landroid/media/AudioFocusRequest;

    move-result-object v1

    iput-object v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->request:Landroid/media/AudioFocusRequest;

    .line 126
    iget-object v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->audio:Landroid/media/AudioManager;

    iget-object v4, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->request:Landroid/media/AudioFocusRequest;

    invoke-virtual {v1, v4}, Landroid/media/AudioManager;->requestAudioFocus(Landroid/media/AudioFocusRequest;)I

    move-result v1

    .local v1, "result":I
    goto :goto_3e

    .line 127
    .end local v1    # "result":I
    :cond_37
    iget-object v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->audio:Landroid/media/AudioManager;

    const/4 v4, 0x3

    invoke-virtual {v1, v0, v4, v2}, Landroid/media/AudioManager;->requestAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;II)I

    move-result v1

    .line 128
    .restart local v1    # "result":I
    :goto_3e
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v5, 0x0

    if-lt v4, v3, :cond_48

    const/4 v3, 0x2

    if-ne v1, v3, :cond_48

    move v3, v2

    goto :goto_49

    :cond_48
    move v3, v5

    .line 129
    .local v3, "delayed":Z
    :goto_49
    if-eq v1, v2, :cond_4d

    if-eqz v3, :cond_4e

    :cond_4d
    move v5, v2

    :cond_4e
    iput-boolean v5, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->focusRequested:Z

    .line 130
    if-ne v1, v2, :cond_58

    iget-object v2, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->focus:Lcom/quranoffline/preview/RecitationFocus;

    invoke-virtual {v2}, Lcom/quranoffline/preview/RecitationFocus;->granted()V

    goto :goto_6c

    .line 131
    :cond_58
    if-nez v3, :cond_6c

    iget-object v4, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->focus:Lcom/quranoffline/preview/RecitationFocus;

    invoke-virtual {v4}, Lcom/quranoffline/preview/RecitationFocus;->clear()V

    invoke-virtual {p0, v2}, Lcom/quranoffline/preview/RecitationPlaybackService;->publish(Z)V

    iget-object v2, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->main:Landroid/os/Handler;

    iget-object v4, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->stale:Ljava/lang/Runnable;

    const-wide/32 v5, 0xdbba0

    invoke-virtual {v2, v4, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 132
    :cond_6c
    :goto_6c
    return-void
.end method

.method private setFocusDucked(Z)V
    .registers 3

    iget-boolean v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->focusDucked:Z

    if-eq v0, p1, :cond_9

    iput-boolean p1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->focusDucked:Z

    invoke-direct {p0}, Lcom/quranoffline/preview/RecitationPlaybackService;->applyFocusVolume()V

    :cond_9
    return-void
.end method

.method private startQueue(Landroid/content/Intent;)V
    .registers 4

    const-string v0, "mushafi.continuity.child"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_12

    invoke-direct {p0}, Lcom/quranoffline/preview/RecitationPlaybackService;->clearQueued()V

    invoke-static {p1}, Lcom/quranoffline/preview/NativeRecitationQueue;->parse(Landroid/content/Intent;)Lcom/quranoffline/preview/NativeRecitationQueue;

    move-result-object v0

    iput-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->nextQueue:Lcom/quranoffline/preview/NativeRecitationQueue;

    :cond_12
    return-void
.end method

.method private transportMask()I
    .registers 2

    iget-boolean v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->prepared:Z

    if-eqz v0, :cond_15

    iget-boolean v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->shuttingDown:Z

    if-nez v0, :cond_15

    iget-boolean v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->failed:Z

    if-nez v0, :cond_15

    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->nextQueue:Lcom/quranoffline/preview/NativeRecitationQueue;

    if-eqz v0, :cond_15

    invoke-virtual {v0, p0}, Lcom/quranoffline/preview/NativeRecitationQueue;->mask(Landroid/content/Context;)I

    move-result v0

    return v0

    :cond_15
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method explicitSurah(I)V
    .registers 4

    invoke-direct {p0}, Lcom/quranoffline/preview/RecitationPlaybackService;->transportMask()I

    move-result v0

    if-eqz v0, :cond_20

    invoke-static {}, Lcom/quranoffline/preview/SleepStop;->dueForRecitation()Z

    move-result v0

    if-eqz v0, :cond_10

    invoke-static {p0}, Lcom/quranoffline/preview/SleepStop;->expire(Landroid/content/Context;)V

    return-void

    :cond_10
    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->nextQueue:Lcom/quranoffline/preview/NativeRecitationQueue;

    if-eqz v0, :cond_20

    invoke-virtual {v0, p0, p1}, Lcom/quranoffline/preview/NativeRecitationQueue;->skip(Landroid/content/Context;I)Landroid/content/Intent;

    move-result-object v1

    if-eqz v1, :cond_20

    invoke-direct {p0}, Lcom/quranoffline/preview/RecitationPlaybackService;->preserveCurrentSpool()V

    invoke-virtual {p0, v1}, Lcom/quranoffline/preview/RecitationPlaybackService;->playTrack(Landroid/content/Intent;)V

    :cond_20
    return-void
.end method

.method manualPause()V
    .registers 5

    .line 157
    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->focus:Lcom/quranoffline/preview/RecitationFocus;

    invoke-virtual {v0}, Lcom/quranoffline/preview/RecitationFocus;->clear()V

    invoke-direct {p0}, Lcom/quranoffline/preview/RecitationPlaybackService;->pauseEngine()V

    invoke-direct {p0}, Lcom/quranoffline/preview/RecitationPlaybackService;->releaseFocus()V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/quranoffline/preview/RecitationPlaybackService;->publish(Z)V

    .line 158
    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->stale:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->stale:Ljava/lang/Runnable;

    const-wide/32 v2, 0xdbba0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 159
    return-void
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 3
    .param p1, "i"    # Landroid/content/Intent;

    .line 75
    const/4 v0, 0x0

    return-object v0
.end method

.method public onCreate()V
    .registers 5

    .line 48
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    invoke-static {p0}, Lcom/quranoffline/preview/NativeRecitationQueue;->cleanOnce(Landroid/content/Context;)V

    sput-object p0, Lcom/quranoffline/preview/RecitationPlaybackService;->active:Lcom/quranoffline/preview/RecitationPlaybackService;

    const-class v0, Landroid/media/AudioManager;

    invoke-virtual {p0, v0}, Lcom/quranoffline/preview/RecitationPlaybackService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    iput-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->audio:Landroid/media/AudioManager;

    .line 49
    new-instance v0, Landroid/media/session/MediaSession;

    const-string v1, "MushafiRecitation"

    invoke-direct {v0, p0, v1}, Landroid/media/session/MediaSession;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->session:Landroid/media/session/MediaSession;

    .line 50
    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->session:Landroid/media/session/MediaSession;

    invoke-direct {p0}, Lcom/quranoffline/preview/RecitationPlaybackService;->openApp()Landroid/app/PendingIntent;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/media/session/MediaSession;->setSessionActivity(Landroid/app/PendingIntent;)V

    .line 51
    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->session:Landroid/media/session/MediaSession;

    new-instance v1, Lcom/quranoffline/preview/RecitationPlaybackService$3;

    invoke-direct {v1, p0}, Lcom/quranoffline/preview/RecitationPlaybackService$3;-><init>(Lcom/quranoffline/preview/RecitationPlaybackService;)V

    iget-object v2, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->main:Landroid/os/Handler;

    invoke-virtual {v0, v1, v2}, Landroid/media/session/MediaSession;->setCallback(Landroid/media/session/MediaSession$Callback;Landroid/os/Handler;)V

    .line 57
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_54

    .line 58
    new-instance v0, Landroid/app/NotificationChannel;

    const-string v1, "\u062a\u0634\u063a\u064a\u0644 \u062a\u0644\u0627\u0648\u0627\u062a \u0645\u0635\u062d\u0641\u064a \u0627\u0644\u0634\u0627\u0645\u0644"

    const/4 v2, 0x2

    const-string v3, "mushafi-recitation"

    invoke-direct {v0, v3, v1, v2}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 59
    .local v0, "channel":Landroid/app/NotificationChannel;
    const-string v1, "\u0627\u0644\u062a\u062d\u0643\u0645 \u0641\u064a \u0627\u0644\u062a\u0644\u0627\u0648\u0629 \u0623\u062b\u0646\u0627\u0621 \u062a\u0634\u063a\u064a\u0644\u0647\u0627 \u0641\u064a \u0627\u0644\u062e\u0644\u0641\u064a\u0629"

    invoke-virtual {v0, v1}, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/NotificationChannel;->setShowBadge(Z)V

    .line 60
    const-class v1, Landroid/app/NotificationManager;

    invoke-virtual {p0, v1}, Lcom/quranoffline/preview/RecitationPlaybackService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/NotificationManager;

    invoke-virtual {v1, v0}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 62
    .end local v0    # "channel":Landroid/app/NotificationChannel;
    :cond_54
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.media.AUDIO_BECOMING_NOISY"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 63
    .local v0, "filter":Landroid/content/IntentFilter;
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    if-lt v1, v2, :cond_68

    iget-object v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->unplugged:Landroid/content/BroadcastReceiver;

    const/4 v2, 0x4

    invoke-virtual {p0, v1, v0, v2}, Lcom/quranoffline/preview/RecitationPlaybackService;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    goto :goto_6d

    :cond_68
    iget-object v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->unplugged:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Lcom/quranoffline/preview/RecitationPlaybackService;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 64
    :goto_6d
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->receiverReady:Z

    .line 65
    return-void
.end method

.method public onDestroy()V
    .registers 3

    .line 175
    invoke-direct {p0}, Lcom/quranoffline/preview/RecitationPlaybackService;->clearQueued()V

    sget-object v0, Lcom/quranoffline/preview/RecitationPlaybackService;->active:Lcom/quranoffline/preview/RecitationPlaybackService;

    const/4 v1, 0x0

    if-ne v0, p0, :cond_a

    sput-object v1, Lcom/quranoffline/preview/RecitationPlaybackService;->active:Lcom/quranoffline/preview/RecitationPlaybackService;

    .line 176
    :cond_a
    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->main:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    invoke-direct {p0}, Lcom/quranoffline/preview/RecitationPlaybackService;->releaseFocus()V

    invoke-direct {p0}, Lcom/quranoffline/preview/RecitationPlaybackService;->disposePlayer()V

    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->mediaIo:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 177
    iget-boolean v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->receiverReady:Z

    if-eqz v0, :cond_23

    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->unplugged:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lcom/quranoffline/preview/RecitationPlaybackService;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 178
    :cond_23
    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->session:Landroid/media/session/MediaSession;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/media/session/MediaSession;->setActive(Z)V

    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->session:Landroid/media/session/MediaSession;

    invoke-virtual {v0}, Landroid/media/session/MediaSession;->release()V

    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    .line 179
    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .registers 7
    .param p1, "i"    # Landroid/content/Intent;
    .param p2, "flags"    # I
    .param p3, "id"    # I

    .line 67
    const/4 v0, 0x2

    if-nez p1, :cond_7

    invoke-virtual {p0}, Lcom/quranoffline/preview/RecitationPlaybackService;->stopSelf()V

    return v0

    .line 68
    :cond_7
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/quranoffline/preview/LockRecitationCard;->direction(Ljava/lang/String;)I

    move-result v2

    if-eqz v2, :cond_15

    invoke-virtual {p0, v2}, Lcom/quranoffline/preview/RecitationPlaybackService;->explicitSurah(I)V

    return v0

    .line 69
    .local v1, "action":Ljava/lang/String;
    :cond_15
    const-string v2, "mushafi.PLAY_TRACK"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_24

    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->shuttingDown:Z

    invoke-virtual {p0, p1}, Lcom/quranoffline/preview/RecitationPlaybackService;->playTrack(Landroid/content/Intent;)V

    goto :goto_47

    .line 70
    :cond_24
    const-string v2, "mushafi.PLAY"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_30

    invoke-virtual {p0}, Lcom/quranoffline/preview/RecitationPlaybackService;->resumePlayback()V

    goto :goto_47

    .line 71
    :cond_30
    const-string v2, "mushafi.PAUSE"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3c

    invoke-virtual {p0}, Lcom/quranoffline/preview/RecitationPlaybackService;->manualPause()V

    goto :goto_47

    .line 72
    :cond_3c
    const-string v2, "mushafi.STOP"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_47

    invoke-virtual {p0}, Lcom/quranoffline/preview/RecitationPlaybackService;->stopPlayback()V

    .line 73
    :cond_47
    :goto_47
    return v0
.end method

.method playTrack(Landroid/content/Intent;)V
    .registers 10
    .param p1, "i"    # Landroid/content/Intent;

    .line 78
    invoke-direct {p0, p1}, Lcom/quranoffline/preview/RecitationPlaybackService;->startQueue(Landroid/content/Intent;)V

    invoke-direct {p0}, Lcom/quranoffline/preview/RecitationPlaybackService;->disposePlayer()V

    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->stale:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const-string v0, "mushafi.continuity.child"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_1e

    invoke-direct {p0}, Lcom/quranoffline/preview/RecitationPlaybackService;->releaseFocus()V

    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->focus:Lcom/quranoffline/preview/RecitationFocus;

    invoke-virtual {v0}, Lcom/quranoffline/preview/RecitationFocus;->clear()V

    :cond_1e
    invoke-direct {p0, p1}, Lcom/quranoffline/preview/RecitationPlaybackService;->rememberSpool(Landroid/content/Intent;)V

    .line 79
    const-string v0, "token"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->token:Ljava/lang/String;

    const-string v0, "owner"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->owner:Ljava/lang/String;

    const-string v0, "rid"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->reciterId:Ljava/lang/String;

    const-string v0, "chapter"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->chapter:I

    .line 80
    const-string v0, "title"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->surahLabel:Ljava/lang/String;

    const-string v0, "artist"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->reciterLabel:Ljava/lang/String;

    const-string v0, "source"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->source:Ljava/lang/String;

    .line 81
    const-string v0, "local"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->local:Z

    const-string v0, "position"

    const-wide/16 v2, 0x0

    invoke-virtual {p1, v0, v2, v3}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v4

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    iput-wide v4, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->initialMs:J

    iget-wide v4, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->initialMs:J

    iput-wide v4, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->positionMs:J

    iput-wide v2, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->durationMs:J

    .line 82
    iput-boolean v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->failed:Z

    iput-boolean v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->ended:Z

    iput-boolean v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->started:Z

    iput-boolean v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->prepared:Z

    .line 83
    iget-boolean v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->local:Z

    if-eqz v0, :cond_96

    const-string v0, "rangeId"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .local v0, "rangeId":Ljava/lang/String;
    if-nez v0, :cond_8c

    const/4 v1, 0x0

    goto :goto_94

    :cond_8c
    sget-object v1, Lcom/quranoffline/preview/RecitationPlugin;->ranges:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/quranoffline/preview/RecitationRangeFile;

    :goto_94
    iput-object v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->playbackFile:Lcom/quranoffline/preview/RecitationRangeFile;

    .line 84
    .end local v0    # "rangeId":Ljava/lang/String;
    :cond_96
    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->session:Landroid/media/session/MediaSession;

    invoke-direct {p0}, Lcom/quranoffline/preview/RecitationPlaybackService;->metadata()Landroid/media/MediaMetadata;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/media/session/MediaSession;->setMetadata(Landroid/media/MediaMetadata;)V

    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->session:Landroid/media/session/MediaSession;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/media/session/MediaSession;->setActive(Z)V

    .line 85
    invoke-virtual {p0, v1}, Lcom/quranoffline/preview/RecitationPlaybackService;->publish(Z)V

    .line 87
    :try_start_a8
    new-instance v0, Landroid/media/MediaPlayer;

    invoke-direct {v0}, Landroid/media/MediaPlayer;-><init>()V

    move-object v6, v0

    .local v6, "p":Landroid/media/MediaPlayer;
    iput-object v6, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->player:Landroid/media/MediaPlayer;

    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->attributes:Landroid/media/AudioAttributes;

    invoke-virtual {v6, v0}, Landroid/media/MediaPlayer;->setAudioAttributes(Landroid/media/AudioAttributes;)V

    invoke-virtual {v6, p0, v1}, Landroid/media/MediaPlayer;->setWakeMode(Landroid/content/Context;I)V

    .line 88
    new-instance v0, Lcom/quranoffline/preview/RecitationPlaybackService$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/quranoffline/preview/RecitationPlaybackService$$ExternalSyntheticLambda0;-><init>(Lcom/quranoffline/preview/RecitationPlaybackService;)V

    invoke-virtual {v6, v0}, Landroid/media/MediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    .line 89
    new-instance v0, Lcom/quranoffline/preview/RecitationPlaybackService$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/quranoffline/preview/RecitationPlaybackService$$ExternalSyntheticLambda1;-><init>(Lcom/quranoffline/preview/RecitationPlaybackService;)V

    invoke-virtual {v6, v0}, Landroid/media/MediaPlayer;->setOnSeekCompleteListener(Landroid/media/MediaPlayer$OnSeekCompleteListener;)V

    .line 90
    new-instance v0, Lcom/quranoffline/preview/RecitationPlaybackService$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/quranoffline/preview/RecitationPlaybackService$$ExternalSyntheticLambda2;-><init>(Lcom/quranoffline/preview/RecitationPlaybackService;)V

    invoke-virtual {v6, v0}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 91
    new-instance v0, Lcom/quranoffline/preview/RecitationPlaybackService$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/quranoffline/preview/RecitationPlaybackService$$ExternalSyntheticLambda3;-><init>(Lcom/quranoffline/preview/RecitationPlaybackService;)V

    invoke-virtual {v6, v0}, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    .line 92
    iget-boolean v4, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->local:Z

    .local v4, "fromDisk":Z
    iget-object v5, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->playbackFile:Lcom/quranoffline/preview/RecitationRangeFile;

    .local v5, "ranges":Lcom/quranoffline/preview/RecitationRangeFile;
    iget-object v7, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->source:Ljava/lang/String;

    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->continuationFile:Ljava/lang/String;

    if-eqz v0, :cond_e4

    const/4 v4, 0x0

    move-object v7, v0

    .line 95
    .local v7, "input":Ljava/lang/String;
    :cond_e4
    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->mediaIo:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/quranoffline/preview/RecitationPlaybackService$$ExternalSyntheticLambda4;

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Lcom/quranoffline/preview/RecitationPlaybackService$$ExternalSyntheticLambda4;-><init>(Lcom/quranoffline/preview/RecitationPlaybackService;ZLcom/quranoffline/preview/RecitationRangeFile;Landroid/media/MediaPlayer;Ljava/lang/String;)V

    invoke-interface {v0, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 106
    invoke-virtual {p0}, Lcom/quranoffline/preview/RecitationPlaybackService;->resumePlayback()V
    :try_end_f2
    .catch Ljava/lang/Exception; {:try_start_a8 .. :try_end_f2} :catch_f3

    .line 107
    .end local v4    # "fromDisk":Z
    .end local v5    # "ranges":Lcom/quranoffline/preview/RecitationRangeFile;
    .end local v6    # "p":Landroid/media/MediaPlayer;
    .end local v7    # "input":Ljava/lang/String;
    goto :goto_f7

    :catch_f3
    move-exception v0

    .local v0, "e":Ljava/lang/Exception;
    invoke-direct {p0}, Lcom/quranoffline/preview/RecitationPlaybackService;->failure()V

    .line 108
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_f7
    return-void
.end method

.method publish(Z)V
    .registers 15
    .param p1, "notify"    # Z

    .line 215
    iget-boolean v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->shuttingDown:Z

    if-nez v0, :cond_12d

    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->token:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_e

    goto/16 :goto_12d

    .line 216
    :cond_e
    iget-boolean v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->prepared:Z

    if-eqz v0, :cond_21

    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->player:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_21

    :try_start_16
    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->player:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v0

    int-to-long v0, v0

    iput-wide v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->positionMs:J
    :try_end_1f
    .catch Ljava/lang/IllegalStateException; {:try_start_16 .. :try_end_1f} :catch_20

    goto :goto_21

    :catch_20
    move-exception v0

    .line 217
    :cond_21
    :goto_21
    iget-boolean v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->failed:Z

    const-string v1, "loading"

    if-eqz v0, :cond_2a

    const-string v0, "error"

    goto :goto_53

    :cond_2a
    iget-boolean v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->ended:Z

    if-eqz v0, :cond_31

    const-string v0, "ended"

    goto :goto_53

    :cond_31
    iget-boolean v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->started:Z

    if-eqz v0, :cond_38

    const-string v0, "playing"

    goto :goto_53

    :cond_38
    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->focus:Lcom/quranoffline/preview/RecitationFocus;

    invoke-virtual {v0}, Lcom/quranoffline/preview/RecitationFocus;->awaiting()Z

    move-result v0

    if-eqz v0, :cond_43

    const-string v0, "interrupted"

    goto :goto_53

    :cond_43
    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->focus:Lcom/quranoffline/preview/RecitationFocus;

    invoke-virtual {v0}, Lcom/quranoffline/preview/RecitationFocus;->shouldPlay()Z

    move-result v0

    if-eqz v0, :cond_51

    iget-boolean v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->prepared:Z

    if-nez v0, :cond_51

    move-object v0, v1

    goto :goto_53

    :cond_51
    const-string v0, "paused"

    .line 218
    .local v0, "status":Ljava/lang/String;
    :goto_53
    iget-boolean v2, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->failed:Z

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v2, :cond_5b

    const/4 v1, 0x7

    goto :goto_70

    :cond_5b
    iget-boolean v2, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->ended:Z

    if-eqz v2, :cond_61

    move v1, v4

    goto :goto_70

    :cond_61
    iget-boolean v2, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->started:Z

    if-eqz v2, :cond_67

    const/4 v1, 0x3

    goto :goto_70

    :cond_67
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6f

    const/4 v1, 0x6

    goto :goto_70

    :cond_6f
    move v1, v3

    :goto_70
    move v6, v1

    .line 219
    .local v6, "state":I
    const-wide/16 v1, 0x207

    .line 220
    .local v1, "actions":J
    iget-boolean v5, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->prepared:Z

    if-eqz v5, :cond_7a

    const-wide/16 v7, 0x100

    or-long/2addr v1, v7

    .line 221
    :cond_7a
    invoke-direct {p0}, Lcom/quranoffline/preview/RecitationPlaybackService;->transportMask()I

    move-result v7

    int-to-long v7, v7

    or-long/2addr v1, v7

    iget-object v12, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->session:Landroid/media/session/MediaSession;

    new-instance v5, Landroid/media/session/PlaybackState$Builder;

    invoke-direct {v5}, Landroid/media/session/PlaybackState$Builder;-><init>()V

    invoke-virtual {v5, v1, v2}, Landroid/media/session/PlaybackState$Builder;->setActions(J)Landroid/media/session/PlaybackState$Builder;

    move-result-object v5

    iget-wide v7, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->positionMs:J

    iget-boolean v9, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->started:Z

    if-eqz v9, :cond_94

    const/high16 v9, 0x3f800000    # 1.0f

    goto :goto_95

    :cond_94
    const/4 v9, 0x0

    :goto_95
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v10

    invoke-virtual/range {v5 .. v11}, Landroid/media/session/PlaybackState$Builder;->setState(IJFJ)Landroid/media/session/PlaybackState$Builder;

    move-result-object v5

    invoke-static {v5}, Lcom/quranoffline/preview/LockRecitationCard;->expandedStop(Landroid/media/session/PlaybackState$Builder;)V

    invoke-virtual {v5}, Landroid/media/session/PlaybackState$Builder;->build()Landroid/media/session/PlaybackState;

    move-result-object v5

    invoke-virtual {v12, v5}, Landroid/media/session/MediaSession;->setPlaybackState(Landroid/media/session/PlaybackState;)V

    .line 222
    if-eqz p1, :cond_c6

    .line 223
    invoke-direct {p0}, Lcom/quranoffline/preview/RecitationPlaybackService;->notification()Landroid/app/Notification;

    move-result-object v5

    .line 224
    .local v5, "n":Landroid/app/Notification;
    iget-boolean v7, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->foreground:Z

    if-nez v7, :cond_c3

    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v8, 0x1d

    const/16 v9, 0x1bc6

    if-lt v7, v8, :cond_bd

    invoke-virtual {p0, v9, v5, v3}, Lcom/quranoffline/preview/RecitationPlaybackService;->startForeground(ILandroid/app/Notification;I)V

    goto :goto_c0

    :cond_bd
    invoke-virtual {p0, v9, v5}, Lcom/quranoffline/preview/RecitationPlaybackService;->startForeground(ILandroid/app/Notification;)V

    :goto_c0
    iput-boolean v4, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->foreground:Z

    goto :goto_c6

    .line 225
    :cond_c3
    invoke-direct {p0, v5}, Lcom/quranoffline/preview/RecitationPlaybackService;->refreshMediaNotification(Landroid/app/Notification;)V

    .line 227
    .end local v5    # "n":Landroid/app/Notification;
    :cond_c6
    :goto_c6
    new-instance v3, Lcom/getcapacitor/JSObject;

    invoke-direct {v3}, Lcom/getcapacitor/JSObject;-><init>()V

    const-string v4, "token"

    iget-object v5, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->token:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    move-result-object v3

    const-string v4, "owner"

    iget-object v5, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->owner:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    move-result-object v3

    const-string v4, "rid"

    iget-object v5, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->reciterId:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    move-result-object v3

    const-string v4, "s"

    iget v5, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->chapter:I

    invoke-virtual {v3, v4, v5}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;I)Lcom/getcapacitor/JSObject;

    move-result-object v3

    const-string v4, "local"

    iget-boolean v5, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->local:Z

    invoke-virtual {v3, v4, v5}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    move-result-object v3

    .line 228
    iget-object v4, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->playbackFile:Lcom/quranoffline/preview/RecitationRangeFile;

    if-nez v4, :cond_f9

    const/4 v4, 0x0

    goto :goto_fd

    :cond_f9
    iget-object v4, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->playbackFile:Lcom/quranoffline/preview/RecitationRangeFile;

    iget-object v4, v4, Lcom/quranoffline/preview/RecitationRangeFile;->id:Ljava/lang/String;

    :goto_fd
    const-string v5, "rangeId"

    invoke-virtual {v3, v5, v4}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    move-result-object v3

    const-string v4, "status"

    invoke-virtual {v3, v4, v0}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    move-result-object v3

    iget-wide v4, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->positionMs:J

    long-to-double v4, v4

    const-wide v7, 0x408f400000000000L    # 1000.0

    div-double/2addr v4, v7

    const-string v9, "position"

    invoke-virtual {v3, v9, v4, v5}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;D)Lcom/getcapacitor/JSObject;

    move-result-object v3

    iget-wide v4, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->durationMs:J

    long-to-double v4, v4

    div-double/2addr v4, v7

    const-string v7, "duration"

    invoke-virtual {v3, v7, v4, v5}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;D)Lcom/getcapacitor/JSObject;

    move-result-object v3

    .line 227
    iget-object v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->nextQueue:Lcom/quranoffline/preview/NativeRecitationQueue;

    if-eqz v1, :cond_129

    invoke-virtual {v1, v3}, Lcom/quranoffline/preview/NativeRecitationQueue;->writeState(Lcom/getcapacitor/JSObject;)V

    :cond_129
    invoke-static {v3}, Lcom/quranoffline/preview/RecitationPlugin;->stateChanged(Lcom/getcapacitor/JSObject;)V

    .line 229
    return-void

    .line 215
    .end local v0    # "status":Ljava/lang/String;
    .end local v1    # "actions":J
    .end local v6    # "state":I
    :cond_12d
    :goto_12d
    return-void
.end method

.method queueLocal(Lcom/getcapacitor/PluginCall;)V
    .registers 4

    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->nextQueue:Lcom/quranoffline/preview/NativeRecitationQueue;

    if-eqz v0, :cond_1c

    iget-boolean v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->shuttingDown:Z

    if-nez v1, :cond_1c

    iget-boolean v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->ended:Z

    if-nez v1, :cond_1c

    iget-object v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->playbackFile:Lcom/quranoffline/preview/RecitationRangeFile;

    if-eqz v1, :cond_13

    iget-object v1, v1, Lcom/quranoffline/preview/RecitationRangeFile;->id:Ljava/lang/String;

    goto :goto_14

    :cond_13
    const/4 v1, 0x0

    :goto_14
    invoke-virtual {v0, p0, p1, v1}, Lcom/quranoffline/preview/NativeRecitationQueue;->enqueue(Landroid/content/Context;Lcom/getcapacitor/PluginCall;Ljava/lang/String;)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/quranoffline/preview/RecitationPlaybackService;->publish(Z)V

    return-void

    :cond_1c
    const-string v0, "Recitation changed or stopped"

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    return-void
.end method

.method resumePlayback()V
    .registers 3

    .line 111
    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->player:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_34

    iget-boolean v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->shuttingDown:Z

    if-nez v0, :cond_34

    iget-boolean v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->failed:Z

    if-eqz v0, :cond_d

    goto :goto_34

    .line 112
    :cond_d
    iget-boolean v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->ended:Z

    if-eqz v0, :cond_19

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->ended:Z

    const-wide/16 v0, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/quranoffline/preview/RecitationPlaybackService;->seek(J)V

    .line 113
    :cond_19
    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->stale:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->focus:Lcom/quranoffline/preview/RecitationFocus;

    invoke-virtual {v0}, Lcom/quranoffline/preview/RecitationFocus;->userPlay()V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/quranoffline/preview/RecitationPlaybackService;->publish(Z)V

    .line 114
    iget-boolean v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->focusRequested:Z

    if-nez v0, :cond_30

    invoke-direct {p0}, Lcom/quranoffline/preview/RecitationPlaybackService;->requestFocus()V

    .line 115
    :cond_30
    invoke-direct {p0}, Lcom/quranoffline/preview/RecitationPlaybackService;->maybeStart()V

    .line 116
    return-void

    .line 111
    :cond_34
    :goto_34
    return-void
.end method

.method seek(J)V
    .registers 8
    .param p1, "ms"    # J

    .line 161
    iget-boolean v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->prepared:Z

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_2d

    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->player:Landroid/media/MediaPlayer;

    if-nez v0, :cond_b

    goto :goto_2d

    .line 162
    :cond_b
    iget-wide v3, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->durationMs:J

    invoke-static {v3, v4, p1, p2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    .local v0, "to":J
    iput-wide v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->positionMs:J

    .line 163
    :try_start_17
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1a

    if-lt v2, v3, :cond_24

    iget-object v2, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->player:Landroid/media/MediaPlayer;

    const/4 v3, 0x3

    invoke-virtual {v2, v0, v1, v3}, Landroid/media/MediaPlayer;->seekTo(JI)V

    goto :goto_2c

    :cond_24
    iget-object v2, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->player:Landroid/media/MediaPlayer;

    long-to-int v3, v0

    invoke-virtual {v2, v3}, Landroid/media/MediaPlayer;->seekTo(I)V
    :try_end_2a
    .catch Ljava/lang/IllegalStateException; {:try_start_17 .. :try_end_2a} :catch_2b

    goto :goto_2c

    :catch_2b
    move-exception v2

    .line 164
    :goto_2c
    return-void

    .line 161
    .end local v0    # "to":J
    :cond_2d
    :goto_2d
    invoke-static {v1, v2, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->initialMs:J

    return-void
.end method

.method stopPlayback()V
    .registers 5

    .line 170
    iget-boolean v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->shuttingDown:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->shuttingDown:Z

    invoke-direct {p0}, Lcom/quranoffline/preview/RecitationPlaybackService;->clearQueued()V

    iget-object v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->focus:Lcom/quranoffline/preview/RecitationFocus;

    invoke-virtual {v1}, Lcom/quranoffline/preview/RecitationFocus;->clear()V

    invoke-direct {p0}, Lcom/quranoffline/preview/RecitationPlaybackService;->releaseFocus()V

    invoke-direct {p0}, Lcom/quranoffline/preview/RecitationPlaybackService;->disposePlayer()V

    .line 171
    new-instance v1, Lcom/getcapacitor/JSObject;

    invoke-direct {v1}, Lcom/getcapacitor/JSObject;-><init>()V

    const-string v2, "status"

    const-string v3, "closed"

    invoke-virtual {v1, v2, v3}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    move-result-object v1

    const-string v2, "token"

    iget-object v3, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->token:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    move-result-object v1

    const-string v2, "owner"

    iget-object v3, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->owner:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    move-result-object v1

    invoke-static {v1}, Lcom/quranoffline/preview/RecitationPlugin;->stateChanged(Lcom/getcapacitor/JSObject;)V

    .line 172
    iget-object v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->session:Landroid/media/session/MediaSession;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/media/session/MediaSession;->setActive(Z)V

    invoke-virtual {p0, v0}, Lcom/quranoffline/preview/RecitationPlaybackService;->stopForeground(I)V

    iput-boolean v2, p0, Lcom/quranoffline/preview/RecitationPlaybackService;->foreground:Z

    invoke-virtual {p0}, Lcom/quranoffline/preview/RecitationPlaybackService;->stopSelf()V

    .line 173
    return-void
.end method
