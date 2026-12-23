.class final Lcom/quranoffline/preview/SleepStop;
.super Ljava/lang/Object;
.source "SleepStop.java"


# static fields
.field static final ACTION:Ljava/lang/String; = "com.quranoffline.preview.STOP_RECITATION_ONCE"

.field private static final MAIN:Landroid/os/Handler;

.field private static callback:Ljava/lang/Runnable;

.field private static deadline:J

.field private static elapsed:Z

.field private static listeners:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/quranoffline/preview/MushafiTools;",
            ">;"
        }
    .end annotation
.end field

.field private static rev:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 17
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/quranoffline/preview/SleepStop;->MAIN:Landroid/os/Handler;

    .line 22
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/quranoffline/preview/SleepStop;->listeners:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static alarms(Landroid/content/Context;)Landroid/app/AlarmManager;
    .registers 2

    .line 25
    const-string v0, "alarm"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/AlarmManager;

    return-object p0
.end method

.method private static arrange(Landroid/content/Context;)V
    .registers 7

    .line 31
    invoke-static {p0}, Lcom/quranoffline/preview/SleepStop;->clearWake(Landroid/content/Context;)V

    const/high16 v0, 0x8000000

    invoke-static {p0, v0}, Lcom/quranoffline/preview/SleepStop;->pending(Landroid/content/Context;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 32
    invoke-static {p0}, Lcom/quranoffline/preview/SleepStop;->alarms(Landroid/content/Context;)Landroid/app/AlarmManager;

    move-result-object v1

    const/4 v2, 0x2

    sget-wide v3, Lcom/quranoffline/preview/SleepStop;->deadline:J

    invoke-virtual {v1, v2, v3, v4, v0}, Landroid/app/AlarmManager;->setAndAllowWhileIdle(IJLandroid/app/PendingIntent;)V

    .line 33
    sget v0, Lcom/quranoffline/preview/SleepStop;->rev:I

    new-instance v1, Lcom/quranoffline/preview/SleepStop$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0, p0}, Lcom/quranoffline/preview/SleepStop$$ExternalSyntheticLambda0;-><init>(ILandroid/content/Context;)V

    sput-object v1, Lcom/quranoffline/preview/SleepStop;->callback:Ljava/lang/Runnable;

    sget-object p0, Lcom/quranoffline/preview/SleepStop;->MAIN:Landroid/os/Handler;

    sget-wide v2, Lcom/quranoffline/preview/SleepStop;->deadline:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x1

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    invoke-virtual {p0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method static cancel(Landroid/content/Context;)Lcom/getcapacitor/JSObject;
    .registers 3

    const-wide/16 v0, 0x0

    .line 40
    sput-wide v0, Lcom/quranoffline/preview/SleepStop;->deadline:J

    const/4 v0, 0x0

    sput-boolean v0, Lcom/quranoffline/preview/SleepStop;->elapsed:Z

    sget v0, Lcom/quranoffline/preview/SleepStop;->rev:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/quranoffline/preview/SleepStop;->rev:I

    invoke-static {p0}, Lcom/quranoffline/preview/SleepStop;->clearWake(Landroid/content/Context;)V

    invoke-static {}, Lcom/quranoffline/preview/SleepStop;->snapshot()Lcom/getcapacitor/JSObject;

    move-result-object p0

    return-object p0
.end method

.method private static clearWake(Landroid/content/Context;)V
    .registers 3

    .line 27
    sget-object v0, Lcom/quranoffline/preview/SleepStop;->callback:Ljava/lang/Runnable;

    if-eqz v0, :cond_c

    sget-object v1, Lcom/quranoffline/preview/SleepStop;->MAIN:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    sput-object v0, Lcom/quranoffline/preview/SleepStop;->callback:Ljava/lang/Runnable;

    :cond_c
    const/high16 v0, 0x20000000

    .line 28
    invoke-static {p0, v0}, Lcom/quranoffline/preview/SleepStop;->pending(Landroid/content/Context;I)Landroid/app/PendingIntent;

    move-result-object v0

    if-eqz v0, :cond_1e

    invoke-static {p0}, Lcom/quranoffline/preview/SleepStop;->alarms(Landroid/content/Context;)Landroid/app/AlarmManager;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V

    invoke-virtual {v0}, Landroid/app/PendingIntent;->cancel()V

    :cond_1e
    return-void
.end method

.method static dueForRecitation()Z
    .registers 5

    sget-wide v0, Lcom/quranoffline/preview/SleepStop;->deadline:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_12

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    cmp-long v4, v2, v0

    if-ltz v4, :cond_12

    const/4 v4, 0x1

    return v4

    :cond_12
    const/4 v4, 0x0

    return v4
.end method

.method static expire(Landroid/content/Context;)V
    .registers 7

    .line 42
    sget-wide v0, Lcom/quranoffline/preview/SleepStop;->deadline:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_39

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sget-wide v4, Lcom/quranoffline/preview/SleepStop;->deadline:J

    cmp-long v0, v0, v4

    if-gez v0, :cond_13

    goto :goto_39

    .line 43
    :cond_13
    sput-wide v2, Lcom/quranoffline/preview/SleepStop;->deadline:J

    const/4 v0, 0x1

    sput-boolean v0, Lcom/quranoffline/preview/SleepStop;->elapsed:Z

    sget v1, Lcom/quranoffline/preview/SleepStop;->rev:I

    add-int/2addr v1, v0

    sput v1, Lcom/quranoffline/preview/SleepStop;->rev:I

    invoke-static {p0}, Lcom/quranoffline/preview/SleepStop;->clearWake(Landroid/content/Context;)V

    .line 45
    new-instance p0, Lcom/quranoffline/preview/SleepStop$$ExternalSyntheticLambda1;

    invoke-direct {p0, v1}, Lcom/quranoffline/preview/SleepStop$$ExternalSyntheticLambda1;-><init>(I)V

    invoke-static {p0}, Lcom/quranoffline/preview/RecitationPlaybackService;->perform(Ljava/util/function/Consumer;)Z

    .line 46
    sget-object p0, Lcom/quranoffline/preview/SleepStop;->listeners:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/quranoffline/preview/MushafiTools;

    if-eqz p0, :cond_39

    invoke-static {}, Lcom/quranoffline/preview/SleepStop;->snapshot()Lcom/getcapacitor/JSObject;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/quranoffline/preview/MushafiTools;->onTimerExpired(Lcom/getcapacitor/JSObject;)V

    :cond_39
    :goto_39
    return-void
.end method

.method static synthetic lambda$0(ILandroid/content/Context;)V
    .registers 3

    .line 33
    sget v0, Lcom/quranoffline/preview/SleepStop;->rev:I

    if-ne p0, v0, :cond_7

    invoke-static {p1}, Lcom/quranoffline/preview/SleepStop;->expire(Landroid/content/Context;)V

    :cond_7
    return-void
.end method

.method static synthetic lambda$1(ILcom/quranoffline/preview/RecitationPlaybackService;)V
    .registers 3

    .line 45
    sget v0, Lcom/quranoffline/preview/SleepStop;->rev:I

    if-ne p0, v0, :cond_7

    invoke-virtual {p1}, Lcom/quranoffline/preview/RecitationPlaybackService;->stopPlayback()V

    :cond_7
    return-void
.end method

.method static listen(Lcom/quranoffline/preview/MushafiTools;)V
    .registers 2

    .line 23
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/quranoffline/preview/SleepStop;->listeners:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method private static pending(Landroid/content/Context;I)Landroid/app/PendingIntent;
    .registers 4

    .line 24
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/quranoffline/preview/MushafiSleepReceiver;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "com.quranoffline.preview.STOP_RECITATION_ONCE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const/high16 v1, 0x4000000

    or-int/2addr p1, v1

    const/16 v1, 0x1bf4

    invoke-static {p0, v1, v0, p1}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    return-object p0
.end method

.method private static snapshot()Lcom/getcapacitor/JSObject;
    .registers 5

    .line 48
    new-instance v0, Lcom/getcapacitor/JSObject;

    invoke-direct {v0}, Lcom/getcapacitor/JSObject;-><init>()V

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    sget-wide v3, Lcom/quranoffline/preview/SleepStop;->deadline:J

    invoke-static {v1, v2, v3, v4}, Lcom/quranoffline/preview/SleepClock;->remaining(JJ)I

    move-result v1

    const-string v2, "seconds"

    invoke-virtual {v0, v2, v1}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;I)Lcom/getcapacitor/JSObject;

    move-result-object v0

    const-string v1, "rev"

    sget v2, Lcom/quranoffline/preview/SleepStop;->rev:I

    invoke-virtual {v0, v1, v2}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;I)Lcom/getcapacitor/JSObject;

    move-result-object v0

    const-string v1, "elapsed"

    sget-boolean v2, Lcom/quranoffline/preview/SleepStop;->elapsed:Z

    invoke-virtual {v0, v1, v2}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    move-result-object v0

    return-object v0
.end method

.method static start(Landroid/content/Context;I)Lcom/getcapacitor/JSObject;
    .registers 4

    .line 36
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    invoke-static {v0, v1, p1}, Lcom/quranoffline/preview/SleepClock;->deadline(JI)J

    move-result-wide v0

    sput-wide v0, Lcom/quranoffline/preview/SleepStop;->deadline:J

    const/4 p1, 0x0

    sput-boolean p1, Lcom/quranoffline/preview/SleepStop;->elapsed:Z

    sget p1, Lcom/quranoffline/preview/SleepStop;->rev:I

    add-int/lit8 p1, p1, 0x1

    sput p1, Lcom/quranoffline/preview/SleepStop;->rev:I

    .line 37
    :try_start_13
    invoke-static {p0}, Lcom/quranoffline/preview/SleepStop;->arrange(Landroid/content/Context;)V
    :try_end_16
    .catch Ljava/lang/RuntimeException; {:try_start_13 .. :try_end_16} :catch_1b

    .line 38
    invoke-static {}, Lcom/quranoffline/preview/SleepStop;->snapshot()Lcom/getcapacitor/JSObject;

    move-result-object p0

    return-object p0

    :catch_1b
    move-exception p1

    const-wide/16 v0, 0x0

    .line 37
    sput-wide v0, Lcom/quranoffline/preview/SleepStop;->deadline:J

    invoke-static {p0}, Lcom/quranoffline/preview/SleepStop;->clearWake(Landroid/content/Context;)V

    throw p1
.end method

.method static status(Landroid/content/Context;)Lcom/getcapacitor/JSObject;
    .registers 1

    .line 49
    invoke-static {p0}, Lcom/quranoffline/preview/SleepStop;->expire(Landroid/content/Context;)V

    invoke-static {}, Lcom/quranoffline/preview/SleepStop;->snapshot()Lcom/getcapacitor/JSObject;

    move-result-object p0

    return-object p0
.end method
