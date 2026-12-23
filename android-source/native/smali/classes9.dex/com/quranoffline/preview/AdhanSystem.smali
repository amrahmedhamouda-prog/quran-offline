.class final Lcom/quranoffline/preview/AdhanSystem;
.super Ljava/lang/Object;
.source "AdhanSystem.java"


# static fields
.field static final CHANNEL:Ljava/lang/String; = "mushafi-prayer-adhan"

.field static final DAILY:[Ljava/lang/String;

.field static final DUE:Ljava/lang/String; = "mushafi.AD_HAN_DUE"


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 32
    const-string v0, "maghrib"

    const-string v1, "isha"

    const-string v2, "fajr"

    const-string v3, "dhuhr"

    const-string v4, "asr"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/quranoffline/preview/AdhanSystem;->DAILY:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static appNotifications(Landroid/content/Context;)Z
    .registers 3

    .line 26
    const-class v0, Landroid/app/NotificationManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    if-eqz v0, :cond_20

    invoke-virtual {v0}, Landroid/app/NotificationManager;->areNotificationsEnabled()Z

    move-result v0

    if-eqz v0, :cond_20

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_1e

    const-string v0, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {p0, v0}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result p0

    if-nez p0, :cond_20

    :cond_1e
    const/4 p0, 0x1

    return p0

    :cond_20
    const/4 p0, 0x0

    return p0
.end method

.method private static cancel(Landroid/content/Context;)V
    .registers 6

    .line 85
    invoke-static {p0}, Lcom/quranoffline/preview/AdhanSystem;->manager(Landroid/content/Context;)Landroid/app/AlarmManager;

    move-result-object v0

    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    const/high16 v4, 0x20000000

    invoke-static {p0, v4, v1, v2, v3}, Lcom/quranoffline/preview/AdhanSystem;->intent(Landroid/content/Context;ILjava/lang/String;J)Landroid/app/PendingIntent;

    move-result-object p0

    if-eqz v0, :cond_17

    if-eqz p0, :cond_17

    invoke-virtual {v0, p0}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V

    invoke-virtual {p0}, Landroid/app/PendingIntent;->cancel()V

    :cond_17
    return-void
.end method

.method static checkedVoices(Lorg/json/JSONObject;)Ljava/util/Map;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONObject;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    if-eqz p0, :cond_4b

    .line 40
    invoke-virtual {p0}, Lorg/json/JSONObject;->length()I

    move-result v0

    sget-object v1, Lcom/quranoffline/preview/AdhanSystem;->DAILY:[Ljava/lang/String;

    array-length v2, v1

    if-ne v0, v2, :cond_4b

    .line 41
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 42
    array-length v2, v1

    const/4 v3, 0x0

    :goto_12
    if-lt v3, v2, :cond_15

    return-object v0

    :cond_15
    aget-object v4, v1, v3

    .line 43
    invoke-virtual {p0, v4}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    instance-of v6, v5, Ljava/lang/String;

    if-eqz v6, :cond_43

    .line 44
    check-cast v5, Ljava/lang/String;

    .line 45
    const-string v6, "fajr"

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2f

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_35

    :cond_2f
    invoke-static {v5, v4}, Lcom/quranoffline/preview/AdhanPlan;->audio(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_3b

    .line 46
    :cond_35
    invoke-interface {v0, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    goto :goto_12

    .line 45
    :cond_3b
    new-instance p0, Lorg/json/JSONException;

    const-string v0, "Recording is not allowed for that prayer"

    invoke-direct {p0, v0}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 43
    :cond_43
    new-instance p0, Lorg/json/JSONException;

    const-string v0, "Invalid Adhan recording"

    invoke-direct {p0, v0}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 40
    :cond_4b
    new-instance p0, Lorg/json/JSONException;

    const-string v0, "Expected one recording per prayer"

    invoke-direct {p0, v0}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static declared-synchronized disable(Landroid/content/Context;)V
    .registers 5

    const-class v0, Lcom/quranoffline/preview/AdhanSystem;

    monitor-enter v0

    .line 82
    :try_start_3
    invoke-static {p0}, Lcom/quranoffline/preview/AdhanSystem;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "enabled"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "tag"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "times"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    invoke-static {p0}, Lcom/quranoffline/preview/AdhanSystem;->cancel(Landroid/content/Context;)V

    .line 83
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/quranoffline/preview/AdhanPlaybackService;

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v1}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z
    :try_end_2e
    .catchall {:try_start_3 .. :try_end_2e} :catchall_30

    .line 84
    monitor-exit v0

    return-void

    :catchall_30
    move-exception p0

    :try_start_31
    monitor-exit v0
    :try_end_32
    .catchall {:try_start_31 .. :try_end_32} :catchall_30

    throw p0
.end method

.method static exact(Landroid/content/Context;)Z
    .registers 3

    .line 25
    invoke-static {p0}, Lcom/quranoffline/preview/AdhanSystem;->manager(Landroid/content/Context;)Landroid/app/AlarmManager;

    move-result-object p0

    if-eqz p0, :cond_14

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_12

    invoke-virtual {p0}, Landroid/app/AlarmManager;->canScheduleExactAlarms()Z

    move-result p0

    if-eqz p0, :cond_14

    :cond_12
    const/4 p0, 0x1

    return p0

    :cond_14
    const/4 p0, 0x0

    return p0
.end method

.method static fromJson(Lorg/json/JSONArray;)Ljava/util/List;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            ")",
            "Ljava/util/List<",
            "Lcom/quranoffline/preview/AdhanPlan$Event;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    if-eqz p0, :cond_3f

    .line 57
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v0

    const/16 v1, 0x5dc

    if-gt v0, v1, :cond_3f

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    .line 58
    :goto_11
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-lt v2, v3, :cond_18

    return-object v0

    :cond_18
    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->getJSONArray(I)Lorg/json/JSONArray;

    move-result-object v3

    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v4

    const/4 v5, 0x2

    if-ne v4, v5, :cond_37

    new-instance v4, Lcom/quranoffline/preview/AdhanPlan$Event;

    invoke-virtual {v3, v1}, Lorg/json/JSONArray;->getLong(I)J

    move-result-wide v5

    const/4 v7, 0x1

    invoke-virtual {v3, v7}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v4, v5, v6, v3}, Lcom/quranoffline/preview/AdhanPlan$Event;-><init>(JLjava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_11

    :cond_37
    new-instance p0, Lorg/json/JSONException;

    const-string v0, "Invalid alarm event"

    invoke-direct {p0, v0}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 57
    :cond_3f
    new-instance p0, Lorg/json/JSONException;

    const-string v0, "Invalid alarm plan"

    invoke-direct {p0, v0}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static intent(Landroid/content/Context;ILjava/lang/String;J)Landroid/app/PendingIntent;
    .registers 7

    .line 78
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/quranoffline/preview/AdhanScheduleReceiver;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "mushafi.AD_HAN_DUE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    if-eqz p2, :cond_1a

    const-string v1, "tag"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p2

    const-string v1, "at"

    invoke-virtual {p2, v1, p3, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    :cond_1a
    const/high16 p2, 0x4000000

    or-int/2addr p1, p2

    const/16 p2, 0x189d

    .line 79
    invoke-static {p0, p2, v0, p1}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    return-object p0
.end method

.method static declared-synchronized isCurrent(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 6

    const-class v0, Lcom/quranoffline/preview/AdhanSystem;

    monitor-enter v0

    .line 31
    :try_start_3
    invoke-static {p0}, Lcom/quranoffline/preview/AdhanSystem;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const/4 v1, 0x0

    if-eqz p1, :cond_23

    const-string v2, "enabled"

    invoke-interface {p0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_23

    const-string v2, "tag"

    const-string v3, ""

    invoke-interface {p0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_1e
    .catchall {:try_start_3 .. :try_end_1e} :catchall_25

    if-eqz p0, :cond_23

    monitor-exit v0

    const/4 p0, 0x1

    return p0

    :cond_23
    monitor-exit v0

    return v1

    :catchall_25
    move-exception p0

    :try_start_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_26 .. :try_end_27} :catchall_25

    throw p0
.end method

.method private static manager(Landroid/content/Context;)Landroid/app/AlarmManager;
    .registers 2

    .line 24
    const-class v0, Landroid/app/AlarmManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/AlarmManager;

    return-object p0
.end method

.method static notifications(Landroid/content/Context;)Z
    .registers 5

    .line 28
    invoke-static {p0}, Lcom/quranoffline/preview/AdhanSystem;->appNotifications(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    :cond_8
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    const/4 v3, 0x1

    if-ge v0, v2, :cond_10

    return v3

    .line 29
    :cond_10
    const-class v0, Landroid/app/NotificationManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/NotificationManager;

    const-string v0, "mushafi-prayer-adhan"

    invoke-virtual {p0, v0}, Landroid/app/NotificationManager;->getNotificationChannel(Ljava/lang/String;)Landroid/app/NotificationChannel;

    move-result-object p0

    if-eqz p0, :cond_27

    invoke-virtual {p0}, Landroid/app/NotificationChannel;->getImportance()I

    move-result p0

    if-nez p0, :cond_27

    return v1

    :cond_27
    return v3
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 3

    .line 23
    const-string v0, "mushafi-adhan-plan-v1"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method static quietAllowed(Landroid/content/Context;)Z
    .registers 2

    .line 100
    const-class v0, Landroid/app/NotificationManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/NotificationManager;

    if-eqz p0, :cond_12

    invoke-virtual {p0}, Landroid/app/NotificationManager;->getCurrentInterruptionFilter()I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_12

    return v0

    :cond_12
    const/4 p0, 0x0

    return p0
.end method

.method private static read(Landroid/content/SharedPreferences;)Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/SharedPreferences;",
            ")",
            "Ljava/util/List<",
            "Lcom/quranoffline/preview/AdhanPlan$Event;",
            ">;"
        }
    .end annotation

    .line 60
    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    const-string v1, "times"

    const-string v2, "[]"

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/quranoffline/preview/AdhanSystem;->fromJson(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object p0
    :try_end_11
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_11} :catch_12

    return-object p0

    :catch_12
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method private static readVoice(Landroid/content/SharedPreferences;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 34
    sget-object v0, Lcom/quranoffline/preview/AdhanPlan;->PRAYERS:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    const/4 p0, 0x0

    return-object p0

    .line 35
    :cond_a
    const-string v0, "fajr"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    const-string v0, "fajrVoice"

    const-string v1, ""

    goto :goto_1b

    :cond_17
    const-string v0, "voice"

    const-string v1, "aaqib-std-v1"

    :goto_1b
    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 36
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "voice."

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static declared-synchronized rearm(Landroid/content/Context;)Z
    .registers 10

    const-class v0, Lcom/quranoffline/preview/AdhanSystem;

    monitor-enter v0

    .line 87
    :try_start_3
    invoke-static {p0}, Lcom/quranoffline/preview/AdhanSystem;->cancel(Landroid/content/Context;)V

    invoke-static {p0}, Lcom/quranoffline/preview/AdhanSystem;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 88
    const-string v2, "enabled"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_58

    invoke-static {p0}, Lcom/quranoffline/preview/AdhanSystem;->exact(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_58

    invoke-static {p0}, Lcom/quranoffline/preview/AdhanSystem;->notifications(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_20

    goto :goto_58

    .line 89
    :cond_20
    invoke-static {v1}, Lcom/quranoffline/preview/AdhanSystem;->read(Landroid/content/SharedPreferences;)Ljava/util/List;

    move-result-object v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    const-string v6, "playedThrough"

    const-wide/16 v7, 0x0

    invoke-interface {v1, v6, v7, v8}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v6

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    invoke-static {v2, v4, v5}, Lcom/quranoffline/preview/AdhanPlan;->next(Ljava/util/List;J)Lcom/quranoffline/preview/AdhanPlan$Event;

    move-result-object v2
    :try_end_38
    .catchall {:try_start_3 .. :try_end_38} :catchall_5a

    if-nez v2, :cond_3c

    monitor-exit v0

    return v3

    .line 90
    :cond_3c
    :try_start_3c
    const-string v4, "tag"

    const-string v5, ""

    invoke-interface {v1, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-wide v4, v2, Lcom/quranoffline/preview/AdhanPlan$Event;->at:J

    const/high16 v6, 0x8000000

    invoke-static {p0, v6, v1, v4, v5}, Lcom/quranoffline/preview/AdhanSystem;->intent(Landroid/content/Context;ILjava/lang/String;J)Landroid/app/PendingIntent;

    move-result-object v1

    .line 91
    invoke-static {p0}, Lcom/quranoffline/preview/AdhanSystem;->manager(Landroid/content/Context;)Landroid/app/AlarmManager;

    move-result-object p0

    iget-wide v4, v2, Lcom/quranoffline/preview/AdhanPlan$Event;->at:J

    invoke-virtual {p0, v3, v4, v5, v1}, Landroid/app/AlarmManager;->setExactAndAllowWhileIdle(IJLandroid/app/PendingIntent;)V
    :try_end_55
    .catchall {:try_start_3c .. :try_end_55} :catchall_5a

    monitor-exit v0

    const/4 p0, 0x1

    return p0

    .line 88
    :cond_58
    :goto_58
    monitor-exit v0

    return v3

    :catchall_5a
    move-exception p0

    :try_start_5b
    monitor-exit v0
    :try_end_5c
    .catchall {:try_start_5b .. :try_end_5c} :catchall_5a

    throw p0
.end method

.method static declared-synchronized save(Landroid/content/Context;Lorg/json/JSONObject;Lorg/json/JSONArray;)Lcom/getcapacitor/JSObject;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-class v0, Lcom/quranoffline/preview/AdhanSystem;

    monitor-enter v0

    .line 62
    :try_start_3
    invoke-static {p1}, Lcom/quranoffline/preview/AdhanSystem;->checkedVoices(Lorg/json/JSONObject;)Ljava/util/Map;

    move-result-object p1

    .line 63
    invoke-static {p0}, Lcom/quranoffline/preview/AdhanSystem;->exact(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_128

    invoke-static {p0}, Lcom/quranoffline/preview/AdhanSystem;->notifications(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_128

    .line 64
    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1b
    :goto_1b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_10c

    .line 65
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    invoke-static {p2}, Lcom/quranoffline/preview/AdhanSystem;->fromJson(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object p2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {p2, v2, v3}, Lcom/quranoffline/preview/AdhanPlan;->check(Ljava/util/List;J)Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_36
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_d8

    .line 69
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result p2

    if-eqz p2, :cond_d0

    .line 70
    invoke-static {p0}, Lcom/quranoffline/preview/AdhanSystem;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p2

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "playedThrough"

    const-wide/16 v4, 0x0

    invoke-interface {p2, v3, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v3

    .line 71
    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string v5, "enabled"

    const/4 v6, 0x1

    invoke-interface {p2, v5, v6}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string v5, "times"

    invoke-virtual {v1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p2, v5, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string v1, "tag"

    invoke-interface {p2, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string v1, "playedThrough"

    invoke-interface {p2, v1, v3, v4}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    .line 72
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_7f
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_ac

    .line 73
    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p1
    :try_end_89
    .catchall {:try_start_3 .. :try_end_89} :catchall_130

    if-eqz p1, :cond_a4

    .line 74
    :try_start_8b
    invoke-static {p0}, Lcom/quranoffline/preview/AdhanSystem;->rearm(Landroid/content/Context;)Z

    move-result p1
    :try_end_8f
    .catch Ljava/lang/RuntimeException; {:try_start_8b .. :try_end_8f} :catch_9f
    .catchall {:try_start_8b .. :try_end_8f} :catchall_130

    if-eqz p1, :cond_97

    .line 75
    :try_start_91
    invoke-static {p0}, Lcom/quranoffline/preview/AdhanSystem;->status(Landroid/content/Context;)Lcom/getcapacitor/JSObject;

    move-result-object p0
    :try_end_95
    .catchall {:try_start_91 .. :try_end_95} :catchall_130

    monitor-exit v0

    return-object p0

    .line 74
    :cond_97
    :try_start_97
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Could not set Adhan alarm"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_9f
    .catch Ljava/lang/RuntimeException; {:try_start_97 .. :try_end_9f} :catch_9f
    .catchall {:try_start_97 .. :try_end_9f} :catchall_130

    :catch_9f
    move-exception p1

    :try_start_a0
    invoke-static {p0}, Lcom/quranoffline/preview/AdhanSystem;->disable(Landroid/content/Context;)V

    throw p1

    .line 73
    :cond_a4
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Could not store Adhan plan"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 72
    :cond_ac
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "voice."

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {p2, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_7f

    .line 69
    :cond_d0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "No upcoming prayer times to schedule"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 65
    :cond_d8
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/quranoffline/preview/AdhanPlan$Event;

    .line 66
    iget-object v3, v2, Lcom/quranoffline/preview/AdhanPlan$Event;->prayer:Ljava/lang/String;

    invoke-interface {p1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_104

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_104

    .line 67
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    iget-wide v4, v2, Lcom/quranoffline/preview/AdhanPlan$Event;->at:J

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONArray;->put(J)Lorg/json/JSONArray;

    move-result-object v3

    iget-object v2, v2, Lcom/quranoffline/preview/AdhanPlan$Event;->prayer:Ljava/lang/String;

    invoke-virtual {v3, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto/16 :goto_36

    .line 66
    :cond_104
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Missing voice for scheduled prayer"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 64
    :cond_10c
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1b

    invoke-static {p0, v2}, Lcom/quranoffline/preview/AdhanMedia;->ready(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_120

    goto/16 :goto_1b

    :cond_120
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Download the chosen recording first"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 63
    :cond_128
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Adhan requires permissions"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :catchall_130
    move-exception p0

    monitor-exit v0
    :try_end_132
    .catchall {:try_start_a0 .. :try_end_132} :catchall_130

    throw p0
.end method

.method static declared-synchronized status(Landroid/content/Context;)Lcom/getcapacitor/JSObject;
    .registers 16

    const-class v0, Lcom/quranoffline/preview/AdhanSystem;

    monitor-enter v0

    .line 51
    :try_start_3
    invoke-static {p0}, Lcom/quranoffline/preview/AdhanSystem;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "enabled"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    const/4 v4, 0x0

    const-wide/16 v5, 0x0

    if-eqz v2, :cond_2a

    invoke-static {v1}, Lcom/quranoffline/preview/AdhanSystem;->read(Landroid/content/SharedPreferences;)Ljava/util/List;

    move-result-object v7

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    const-string v10, "playedThrough"

    invoke-interface {v1, v10, v5, v6}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v10

    invoke-static {v8, v9, v10, v11}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v8

    invoke-static {v7, v8, v9}, Lcom/quranoffline/preview/AdhanPlan;->next(Ljava/util/List;J)Lcom/quranoffline/preview/AdhanPlan$Event;

    move-result-object v7

    goto :goto_2b

    :cond_2a
    move-object v7, v4

    .line 52
    :goto_2b
    new-instance v8, Lcom/getcapacitor/JSObject;

    invoke-direct {v8}, Lcom/getcapacitor/JSObject;-><init>()V

    sget-object v9, Lcom/quranoffline/preview/AdhanUserVoices;->ALL:[Lcom/quranoffline/preview/AdhanUserVoices$Entry;

    array-length v10, v9

    move v11, v3

    :goto_34
    if-lt v11, v10, :cond_c8

    .line 53
    new-instance v9, Lcom/getcapacitor/JSObject;

    invoke-direct {v9}, Lcom/getcapacitor/JSObject;-><init>()V

    if-eqz v2, :cond_50

    sget-object v10, Lcom/quranoffline/preview/AdhanSystem;->DAILY:[Ljava/lang/String;

    array-length v11, v10

    move v12, v3

    :goto_41
    if-lt v12, v11, :cond_44

    goto :goto_50

    :cond_44
    aget-object v13, v10, v12

    invoke-static {v1, v13}, Lcom/quranoffline/preview/AdhanSystem;->readVoice(Landroid/content/SharedPreferences;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v9, v13, v14}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    add-int/lit8 v12, v12, 0x1

    goto :goto_41

    .line 54
    :cond_50
    :goto_50
    new-instance v1, Lcom/getcapacitor/JSObject;

    invoke-direct {v1}, Lcom/getcapacitor/JSObject;-><init>()V

    const-string v10, "activeRecordings"

    invoke-virtual {v1, v10, v9}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/getcapacitor/JSObject;

    move-result-object v1

    const-string v9, "userVoices"

    invoke-virtual {v1, v9, v8}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/getcapacitor/JSObject;

    move-result-object v1

    const-string v8, "readyAdam"

    const-string v9, "adam-std-v1"

    invoke-static {p0, v9}, Lcom/quranoffline/preview/AdhanMedia;->ready(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v9

    invoke-virtual {v1, v8, v9}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    move-result-object v1

    const-string v8, "readyMalmo"

    const-string v9, "malmo-fajr-v1"

    invoke-static {p0, v9}, Lcom/quranoffline/preview/AdhanMedia;->ready(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v9

    invoke-virtual {v1, v8, v9}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    move-result-object v1

    const-string v8, "legacyFajrCached"

    invoke-static {p0}, Lcom/quranoffline/preview/BundledAdhan;->legacyFajrCached(Landroid/content/Context;)Z

    move-result v9

    invoke-virtual {v1, v8, v9}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    move-result-object v1

    const-string v8, "enabled"

    invoke-virtual {v1, v8, v2}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    move-result-object v1

    const-string v2, "exact"

    invoke-static {p0}, Lcom/quranoffline/preview/AdhanSystem;->exact(Landroid/content/Context;)Z

    move-result v8

    invoke-virtual {v1, v2, v8}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    move-result-object v1

    const-string v2, "notifications"

    invoke-static {p0}, Lcom/quranoffline/preview/AdhanSystem;->notifications(Landroid/content/Context;)Z

    move-result v8

    invoke-virtual {v1, v2, v8}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    move-result-object v1

    const-string v2, "next"

    if-nez v7, :cond_a3

    move-wide v8, v5

    goto :goto_a5

    :cond_a3
    iget-wide v8, v7, Lcom/quranoffline/preview/AdhanPlan$Event;->at:J

    :goto_a5
    invoke-virtual {v1, v2, v8, v9}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;J)Lcom/getcapacitor/JSObject;

    move-result-object v1

    const-string v2, "armed"

    if-eqz v7, :cond_c2

    invoke-static {p0}, Lcom/quranoffline/preview/AdhanSystem;->exact(Landroid/content/Context;)Z

    move-result v7

    if-eqz v7, :cond_c2

    invoke-static {p0}, Lcom/quranoffline/preview/AdhanSystem;->notifications(Landroid/content/Context;)Z

    move-result v7

    if-eqz v7, :cond_c2

    const/high16 v7, 0x20000000

    invoke-static {p0, v7, v4, v5, v6}, Lcom/quranoffline/preview/AdhanSystem;->intent(Landroid/content/Context;ILjava/lang/String;J)Landroid/app/PendingIntent;

    move-result-object p0

    if-eqz p0, :cond_c2

    const/4 v3, 0x1

    :cond_c2
    invoke-virtual {v1, v2, v3}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    move-result-object p0
    :try_end_c6
    .catchall {:try_start_3 .. :try_end_c6} :catchall_e1

    monitor-exit v0

    return-object p0

    .line 52
    :cond_c8
    :try_start_c8
    aget-object v12, v9, v11

    iget-object v13, v12, Lcom/quranoffline/preview/AdhanUserVoices$Entry;->id:Ljava/lang/String;

    invoke-static {v13}, Lcom/quranoffline/preview/AdhanUserVoices;->approved(Ljava/lang/String;)Lcom/quranoffline/preview/AdhanUserVoices$Entry;

    move-result-object v13

    if-eqz v13, :cond_dd

    iget-object v13, v12, Lcom/quranoffline/preview/AdhanUserVoices$Entry;->id:Ljava/lang/String;

    iget-object v12, v12, Lcom/quranoffline/preview/AdhanUserVoices$Entry;->id:Ljava/lang/String;

    invoke-static {p0, v12}, Lcom/quranoffline/preview/AdhanMedia;->ready(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v12

    invoke-virtual {v8, v13, v12}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    :cond_dd
    add-int/lit8 v11, v11, 0x1

    goto/16 :goto_34

    :catchall_e1
    move-exception p0

    monitor-exit v0
    :try_end_e3
    .catchall {:try_start_c8 .. :try_end_e3} :catchall_e1

    throw p0
.end method

.method static declared-synchronized take(Landroid/content/Context;Landroid/content/Intent;)Lcom/quranoffline/preview/AdhanPlan$Event;
    .registers 12

    const-class v0, Lcom/quranoffline/preview/AdhanSystem;

    monitor-enter v0

    .line 94
    :try_start_3
    invoke-static {p0}, Lcom/quranoffline/preview/AdhanSystem;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "enabled"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_78

    const-string v2, "tag"

    const-string v4, ""

    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "tag"

    invoke-virtual {p1, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_78

    invoke-static {p0}, Lcom/quranoffline/preview/AdhanSystem;->notifications(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_78

    invoke-static {p0}, Lcom/quranoffline/preview/AdhanSystem;->exact(Landroid/content/Context;)Z

    move-result p0

    if-nez p0, :cond_32

    goto :goto_78

    .line 95
    :cond_32
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    const-string p0, "at"

    const-wide/16 v6, 0x0

    invoke-virtual {p1, p0, v6, v7}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide p0

    .line 96
    invoke-static {v1}, Lcom/quranoffline/preview/AdhanSystem;->read(Landroid/content/SharedPreferences;)Ljava/util/List;

    move-result-object v2

    const-wide/16 v8, 0x1

    sub-long v8, p0, v8

    invoke-static {v2, v8, v9}, Lcom/quranoffline/preview/AdhanPlan;->next(Ljava/util/List;J)Lcom/quranoffline/preview/AdhanPlan$Event;

    move-result-object v2

    if-eqz v2, :cond_76

    .line 97
    iget-wide v8, v2, Lcom/quranoffline/preview/AdhanPlan$Event;->at:J

    cmp-long v8, v8, p0

    if-nez v8, :cond_76

    const-string v8, "playedThrough"

    invoke-interface {v1, v8, v6, v7}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v6

    cmp-long v6, p0, v6

    if-lez v6, :cond_76

    invoke-static {v2, v4, v5}, Lcom/quranoffline/preview/AdhanPlan;->fresh(Lcom/quranoffline/preview/AdhanPlan$Event;J)Z

    move-result v4

    if-nez v4, :cond_63

    goto :goto_76

    .line 98
    :cond_63
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v4, "playedThrough"

    invoke-interface {v1, v4, p0, p1}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p0
    :try_end_71
    .catchall {:try_start_3 .. :try_end_71} :catchall_7a

    monitor-exit v0

    if-nez p0, :cond_75

    return-object v3

    :cond_75
    return-object v2

    .line 97
    :cond_76
    :goto_76
    monitor-exit v0

    return-object v3

    .line 94
    :cond_78
    :goto_78
    monitor-exit v0

    return-object v3

    :catchall_7a
    move-exception p0

    :try_start_7b
    monitor-exit v0
    :try_end_7c
    .catchall {:try_start_7b .. :try_end_7c} :catchall_7a

    throw p0
.end method

.method static declared-synchronized voiceFor(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    const-class v0, Lcom/quranoffline/preview/AdhanSystem;

    monitor-enter v0

    .line 38
    :try_start_3
    invoke-static {p0, p2}, Lcom/quranoffline/preview/AdhanSystem;->isCurrent(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_12

    invoke-static {p0}, Lcom/quranoffline/preview/AdhanSystem;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/quranoffline/preview/AdhanSystem;->readVoice(Landroid/content/SharedPreferences;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_15

    goto :goto_13

    :cond_12
    const/4 p0, 0x0

    :goto_13
    monitor-exit v0

    return-object p0

    :catchall_15
    move-exception p0

    :try_start_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_16 .. :try_end_17} :catchall_15

    throw p0
.end method
