.class final Lcom/quranoffline/preview/WorshipReminders;
.super Ljava/lang/Object;
.source "WorshipReminders.java"


# static fields
.field private static final AR:[[Ljava/lang/String;

.field static final BASE:I = 0xa35c

.field static final CHANNEL:Ljava/lang/String; = "mushafi_worship_v1"

.field private static final EN:[[Ljava/lang/String;

.field static final FIRE:Ljava/lang/String; = "com.quranoffline.preview.WORSHIP_REMINDER"

.field static final TAP:Ljava/lang/String; = "com.quranoffline.preview.WORSHIP_OPEN"


# direct methods
.method static constructor <clinit>()V
    .registers 9

    .line 24
    const-string v0, "\u0623\u0630\u0643\u0627\u0631 \u0627\u0644\u0635\u0628\u0627\u062d"

    const-string v1, "\u0627\u0628\u062f\u0623 \u064a\u0648\u0645\u0643 \u0628\u0642\u0631\u0627\u0621\u0629 \u0623\u0630\u0643\u0627\u0631 \u0627\u0644\u0635\u0628\u0627\u062d."

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v2

    .line 25
    const-string v0, "\u062a\u0630\u0643\u064a\u0631 \u0628\u0627\u0644\u062f\u0639\u0627\u0621"

    const-string v1, "\u062e\u064f\u062f \u0644\u062d\u0638\u0629 \u0644\u0644\u062f\u0639\u0627\u0621. \u0627\u0641\u062a\u062d \u0627\u0644\u0623\u062f\u0639\u064a\u0629 \u0648\u0627\u062e\u062a\u0631 \u0645\u0627 \u062a\u062d\u0628."

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v3

    .line 26
    const-string v0, "\u0627\u0644\u062d\u0648\u0642\u0644\u0629"

    const-string v1, "\u0631\u062f\u0651\u062f: \u0644\u0627 \u062d\u0648\u0644 \u0648\u0644\u0627 \u0642\u0648\u0629 \u0625\u0644\u0627 \u0628\u0627\u0644\u0644\u0647."

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v4

    .line 27
    const-string v0, "\u0623\u0630\u0643\u0627\u0631 \u0627\u0644\u0645\u0633\u0627\u0621"

    const-string v1, "\u062e\u064f\u062f \u0644\u062d\u0638\u0629 \u0644\u0642\u0631\u0627\u0621\u0629 \u0623\u0630\u0643\u0627\u0631 \u0627\u0644\u0645\u0633\u0627\u0621."

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v5

    .line 28
    const-string v0, "\u062a\u0630\u0643\u064a\u0631 \u0628\u0627\u0644\u062a\u0633\u0628\u064a\u062d"

    const-string v1, "\u062e\u064f\u062f \u0644\u062d\u0638\u0629 \u0644\u0644\u062a\u0633\u0628\u064a\u062d: \u0633\u0628\u062d\u0627\u0646 \u0627\u0644\u0644\u0647."

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v6

    .line 29
    const-string v0, "\u0627\u0628\u0646\u064a \u062c\u0646\u062a\u0643"

    const-string v1, "\u0627\u0641\u062a\u062d \u062c\u0646\u062a\u0643 \u0641\u064a \u0645\u0635\u062d\u0641\u064a\u060c \u0648\u0633\u062c\u0651\u0644 \u0645\u0627 \u0642\u0644\u062a\u0647 \u0645\u0646 \u0627\u0644\u0630\u0643\u0631."

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v7

    .line 30
    const-string v0, "\u0648\u0631\u062f\u0643 \u0627\u0644\u064a\u0648\u0645\u064a"

    const-string v1, "\u062d\u062a\u0649 \u0644\u0648 \u0622\u064a\u0627\u062a \u0642\u0644\u064a\u0644\u0629\u060c \u0643\u0644 \u064a\u0648\u0645 \u0628\u064a\u0641\u0631\u0642. \u0643\u0645\u0651\u0644 \u0648\u0631\u062f\u0643 \u0645\u0646 \u062d\u064a\u062b \u062a\u0648\u0642\u0651\u0641\u062a."

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v8

    filled-new-array/range {v2 .. v8}, [[Ljava/lang/String;

    move-result-object v0

    .line 23
    sput-object v0, Lcom/quranoffline/preview/WorshipReminders;->AR:[[Ljava/lang/String;

    .line 33
    const-string v0, "Morning adhkar"

    const-string v1, "Start your day with the morning remembrances."

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v2

    .line 34
    const-string v0, "A moment for dua"

    const-string v1, "Take a moment to make dua. Open the supplications and choose one."

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v3

    .line 35
    const-string v0, "Hawqala reminder"

    const-string v1, "Say: La hawla wa la quwwata illa billah."

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v4

    .line 36
    const-string v0, "Evening adhkar"

    const-string v1, "Take a moment for the evening remembrances."

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v5

    .line 37
    const-string v0, "Tasbih reminder"

    const-string v1, "Take a moment to say Subhan Allah."

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v6

    .line 38
    const-string v0, "Build your garden"

    const-string v1, "Open your garden in Mushafi and log the remembrance you said."

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v7

    .line 39
    const-string v0, "Your daily Quran reading"

    const-string v1, "Even a few verses count. Pick up where you left off."

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v8

    filled-new-array/range {v2 .. v8}, [[Ljava/lang/String;

    move-result-object v0

    .line 32
    sput-object v0, Lcom/quranoffline/preview/WorshipReminders;->EN:[[Ljava/lang/String;

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static active([Ljava/lang/String;)Z
    .registers 5

    .line 70
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_3
    if-lt v2, v0, :cond_6

    return v1

    :cond_6
    aget-object v3, p0, v2

    invoke-static {v3}, Lcom/quranoffline/preview/WorshipTimes;->valid(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_10

    const/4 p0, 0x1

    return p0

    :cond_10
    add-int/lit8 v2, v2, 0x1

    goto :goto_3
.end method

.method private static arm(Landroid/content/Context;IJ)V
    .registers 7

    const-wide/16 v0, 0x0

    cmp-long v0, p2, v0

    if-gtz v0, :cond_a

    .line 102
    invoke-static {p0, p1}, Lcom/quranoffline/preview/WorshipReminders;->cancel(Landroid/content/Context;I)V

    return-void

    .line 103
    :cond_a
    const-class v0, Landroid/app/AlarmManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    const/4 v1, 0x0

    invoke-static {p0, p1, p2, p3, v1}, Lcom/quranoffline/preview/WorshipReminders;->token(Landroid/content/Context;IJZ)Landroid/app/PendingIntent;

    move-result-object v2

    .line 106
    :try_start_17
    invoke-virtual {v0, v1, p2, p3, v2}, Landroid/app/AlarmManager;->setAndAllowWhileIdle(IJLandroid/app/PendingIntent;)V

    .line 107
    invoke-static {p0}, Lcom/quranoffline/preview/WorshipReminders;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "at"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_37
    .catch Ljava/lang/RuntimeException; {:try_start_17 .. :try_end_37} :catch_38

    return-void

    :catch_38
    move-exception p2

    .line 108
    invoke-static {p0, p1}, Lcom/quranoffline/preview/WorshipReminders;->cancel(Landroid/content/Context;I)V

    throw p2
.end method

.method static body(IZ)Ljava/lang/String;
    .registers 2

    if-eqz p1, :cond_5

    .line 42
    sget-object p1, Lcom/quranoffline/preview/WorshipReminders;->EN:[[Ljava/lang/String;

    goto :goto_7

    :cond_5
    sget-object p1, Lcom/quranoffline/preview/WorshipReminders;->AR:[[Ljava/lang/String;

    :goto_7
    aget-object p0, p1, p0

    const/4 p1, 0x1

    aget-object p0, p0, p1

    return-object p0
.end method

.method private static cancel(Landroid/content/Context;I)V
    .registers 5

    const-wide/16 v0, 0x0

    const/4 v2, 0x1

    .line 98
    invoke-static {p0, p1, v0, v1, v2}, Lcom/quranoffline/preview/WorshipReminders;->token(Landroid/content/Context;IJZ)Landroid/app/PendingIntent;

    move-result-object v0

    if-eqz v0, :cond_17

    const-class v1, Landroid/app/AlarmManager;

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/AlarmManager;

    invoke-virtual {v1, v0}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V

    invoke-virtual {v0}, Landroid/app/PendingIntent;->cancel()V

    .line 99
    :cond_17
    invoke-static {p0}, Lcom/quranoffline/preview/WorshipReminders;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "at"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method static channel(Landroid/content/Context;Z)V
    .registers 6

    .line 52
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_26

    .line 53
    new-instance v0, Landroid/app/NotificationChannel;

    if-eqz p1, :cond_d

    const-string v1, "Worship reminders"

    goto :goto_f

    :cond_d
    const-string v1, "\u062a\u0630\u0643\u064a\u0631\u0627\u062a \u0627\u0644\u0639\u0628\u0627\u062f\u0629"

    :goto_f
    const/4 v2, 0x3

    const-string v3, "mushafi_worship_v1"

    invoke-direct {v0, v3, v1, v2}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    if-eqz p1, :cond_1a

    .line 54
    const-string p1, "Adhkar, supplications, tasbih, garden and daily Quran reading"

    goto :goto_1c

    :cond_1a
    const-string p1, "\u0627\u0644\u0623\u0630\u0643\u0627\u0631 \u0648\u0627\u0644\u0623\u062f\u0639\u064a\u0629 \u0648\u0627\u0644\u062a\u0633\u0628\u064a\u062d \u0648\u062c\u0646\u062a\u0643 \u0648\u0627\u0644\u0648\u0631\u062f \u0627\u0644\u064a\u0648\u0645\u064a"

    :goto_1c
    invoke-virtual {v0, p1}, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V

    .line 55
    invoke-static {p0}, Lcom/quranoffline/preview/WorshipReminders;->manager(Landroid/content/Context;)Landroid/app/NotificationManager;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    :cond_26
    return-void
.end method

.method static declared-synchronized claimPermissionPrompt(Landroid/content/Context;)Z
    .registers 5

    const-class v0, Lcom/quranoffline/preview/WorshipReminders;

    monitor-enter v0

    .line 73
    :try_start_3
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    const/4 v3, 0x0

    if-lt v1, v2, :cond_5e

    invoke-static {p0}, Lcom/quranoffline/preview/WorshipReminders;->times(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/quranoffline/preview/WorshipReminders;->active([Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5e

    const-string v1, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {p0, v1}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_1d

    goto :goto_5e

    .line 74
    :cond_1d
    invoke-static {p0}, Lcom/quranoffline/preview/WorshipReminders;->manager(Landroid/content/Context;)Landroid/app/NotificationManager;

    move-result-object v1
    :try_end_21
    .catchall {:try_start_3 .. :try_end_21} :catchall_60

    if-nez v1, :cond_25

    .line 75
    monitor-exit v0

    return v3

    .line 76
    :cond_25
    :try_start_25
    const-string v2, "mushafi_worship_v1"

    invoke-virtual {v1, v2}, Landroid/app/NotificationManager;->getNotificationChannel(Ljava/lang/String;)Landroid/app/NotificationChannel;

    move-result-object v1

    if-eqz v1, :cond_35

    .line 77
    invoke-virtual {v1}, Landroid/app/NotificationChannel;->getImportance()I

    move-result v1
    :try_end_31
    .catchall {:try_start_25 .. :try_end_31} :catchall_60

    if-nez v1, :cond_35

    monitor-exit v0

    return v3

    .line 78
    :cond_35
    :try_start_35
    invoke-static {p0}, Lcom/quranoffline/preview/WorshipReminders;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 79
    const-string v1, "slots"

    invoke-interface {p0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5c

    const-string v1, "autoPermissionPrompted"

    invoke-interface {p0, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_5c

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v1, "autoPermissionPrompted"

    const/4 v2, 0x1

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p0
    :try_end_58
    .catchall {:try_start_35 .. :try_end_58} :catchall_60

    if-eqz p0, :cond_5c

    monitor-exit v0

    return v2

    :cond_5c
    monitor-exit v0

    return v3

    .line 73
    :cond_5e
    :goto_5e
    monitor-exit v0

    return v3

    :catchall_60
    move-exception p0

    :try_start_61
    monitor-exit v0
    :try_end_62
    .catchall {:try_start_61 .. :try_end_62} :catchall_60

    throw p0
.end method

.method static english(Landroid/content/Context;)Z
    .registers 3

    .line 71
    invoke-static {p0}, Lcom/quranoffline/preview/WorshipReminders;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "en"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method static declared-synchronized fire(Landroid/content/Context;IJ)V
    .registers 14

    const-class v1, Lcom/quranoffline/preview/WorshipReminders;

    monitor-enter v1

    if-ltz p1, :cond_10a

    .line 129
    :try_start_5
    sget-object v0, Lcom/quranoffline/preview/WorshipTimes;->KEYS:[Ljava/lang/String;

    array-length v0, v0

    if-ge p1, v0, :cond_10a

    const-wide/16 v2, 0x0

    cmp-long v0, p2, v2

    if-gtz v0, :cond_12

    goto/16 :goto_10a

    .line 130
    :cond_12
    invoke-static {p0}, Lcom/quranoffline/preview/WorshipReminders;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 131
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "at"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v2
    :try_end_28
    .catchall {:try_start_5 .. :try_end_28} :catchall_106

    cmp-long v2, v2, p2

    if-eqz v2, :cond_2e

    monitor-exit v1

    return-void

    .line 132
    :cond_2e
    :try_start_2e
    invoke-static {p0}, Lcom/quranoffline/preview/WorshipReminders;->times(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object v2

    aget-object v2, v2, p1

    .line 133
    invoke-static {v2}, Lcom/quranoffline/preview/WorshipTimes;->valid(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_101

    invoke-static {p0}, Lcom/quranoffline/preview/WorshipReminders;->permitted(Landroid/content/Context;)Z

    move-result v3

    if-nez v3, :cond_42

    goto/16 :goto_101

    .line 134
    :cond_42
    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v8

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v6, "sent"

    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v6, ""

    invoke-interface {v0, v3, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    move-wide v6, p2

    .line 135
    invoke-static/range {v4 .. v9}, Lcom/quranoffline/preview/WorshipTimes;->shouldDeliver(JJLjava/util/TimeZone;Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_83

    .line 136
    invoke-static {v4, v5, v8}, Lcom/quranoffline/preview/WorshipTimes;->day(JLjava/util/TimeZone;)Ljava/lang/String;

    move-result-object v9

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "sent"

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-interface {p2, p3, v9}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p2

    .line 137
    :cond_83
    invoke-static {v4, v5, v2, v8, v9}, Lcom/quranoffline/preview/WorshipTimes;->next(JLjava/lang/String;Ljava/util/TimeZone;Ljava/lang/String;)J

    move-result-wide v2

    invoke-static {p0, p1, v2, v3}, Lcom/quranoffline/preview/WorshipReminders;->arm(Landroid/content/Context;IJ)V

    if-eqz p2, :cond_ff

    .line 139
    invoke-static {p0}, Lcom/quranoffline/preview/WorshipReminders;->english(Landroid/content/Context;)Z

    move-result p2

    invoke-static {p0, p2}, Lcom/quranoffline/preview/WorshipReminders;->channel(Landroid/content/Context;Z)V

    .line 140
    sget p3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1a

    if-lt p3, v0, :cond_a1

    new-instance p3, Landroid/app/Notification$Builder;

    const-string v0, "mushafi_worship_v1"

    invoke-direct {p3, p0, v0}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_a6

    :cond_a1
    new-instance p3, Landroid/app/Notification$Builder;

    invoke-direct {p3, p0}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V

    :goto_a6
    const v0, 0xa35c

    add-int/2addr v0, p1

    .line 141
    sget-object v2, Lcom/quranoffline/preview/WorshipTimes;->KEYS:[Ljava/lang/String;

    aget-object v2, v2, p1

    invoke-static {p0, v2}, Lcom/quranoffline/preview/WorshipReminders;->open(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    const/high16 v3, 0xc000000

    invoke-static {p0, v0, v2, v3}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v2

    .line 142
    invoke-static {p0}, Lcom/quranoffline/preview/WorshipReminders;->manager(Landroid/content/Context;)Landroid/app/NotificationManager;

    move-result-object p0

    const v3, 0x108005e

    invoke-virtual {p3, v3}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object p3

    invoke-static {p1, p2}, Lcom/quranoffline/preview/WorshipReminders;->title(IZ)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p3, v3}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p3

    invoke-static {p1, p2}, Lcom/quranoffline/preview/WorshipReminders;->body(IZ)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p3, v3}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p3

    .line 143
    new-instance v3, Landroid/app/Notification$BigTextStyle;

    invoke-direct {v3}, Landroid/app/Notification$BigTextStyle;-><init>()V

    invoke-static {p1, p2}, Lcom/quranoffline/preview/WorshipReminders;->body(IZ)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Landroid/app/Notification$BigTextStyle;->bigText(Ljava/lang/CharSequence;)Landroid/app/Notification$BigTextStyle;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object p1

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 144
    const-string p2, "reminder"

    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setCategory(Ljava/lang/String;)Landroid/app/Notification$Builder;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setVisibility(I)Landroid/app/Notification$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p1

    .line 142
    invoke-virtual {p0, v0, p1}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V
    :try_end_ff
    .catchall {:try_start_2e .. :try_end_ff} :catchall_106

    .line 146
    :cond_ff
    monitor-exit v1

    return-void

    .line 133
    :cond_101
    :goto_101
    :try_start_101
    invoke-static {p0, p1}, Lcom/quranoffline/preview/WorshipReminders;->cancel(Landroid/content/Context;I)V
    :try_end_104
    .catchall {:try_start_101 .. :try_end_104} :catchall_106

    monitor-exit v1

    return-void

    :catchall_106
    move-exception v0

    move-object p0, v0

    :try_start_108
    monitor-exit v1
    :try_end_109
    .catchall {:try_start_108 .. :try_end_109} :catchall_106

    throw p0

    .line 129
    :cond_10a
    :goto_10a
    monitor-exit v1

    return-void
.end method

.method static declared-synchronized language(Landroid/content/Context;Z)V
    .registers 5

    const-class v0, Lcom/quranoffline/preview/WorshipReminders;

    monitor-enter v0

    .line 110
    :try_start_3
    invoke-static {p0}, Lcom/quranoffline/preview/WorshipReminders;->english(Landroid/content/Context;)Z

    move-result v1

    if-eq p1, v1, :cond_27

    invoke-static {p0}, Lcom/quranoffline/preview/WorshipReminders;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "en"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-static {p0}, Lcom/quranoffline/preview/WorshipReminders;->times(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/quranoffline/preview/WorshipReminders;->active([Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_27

    invoke-static {p0, p1}, Lcom/quranoffline/preview/WorshipReminders;->channel(Landroid/content/Context;Z)V
    :try_end_27
    .catchall {:try_start_3 .. :try_end_27} :catchall_29

    :cond_27
    monitor-exit v0

    return-void

    :catchall_29
    move-exception p0

    :try_start_2a
    monitor-exit v0
    :try_end_2b
    .catchall {:try_start_2a .. :try_end_2b} :catchall_29

    throw p0
.end method

.method static manager(Landroid/content/Context;)Landroid/app/NotificationManager;
    .registers 2

    .line 43
    const-class v0, Landroid/app/NotificationManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/NotificationManager;

    return-object p0
.end method

.method static open(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;
    .registers 5

    .line 86
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, ".MainActivity"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "com.quranoffline.preview.WORSHIP_OPEN"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const/high16 v1, 0x24000000

    .line 87
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "destination"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const-string v0, "tapToken"

    invoke-static {p0}, Lcom/quranoffline/preview/WorshipReminders;->secret(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, v0, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p0

    return-object p0
.end method

.method static permitted(Landroid/content/Context;)Z
    .registers 4

    .line 46
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    const/4 v2, 0x0

    if-lt v0, v1, :cond_10

    const-string v0, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {p0, v0}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_10

    return v2

    .line 47
    :cond_10
    invoke-static {p0}, Lcom/quranoffline/preview/WorshipReminders;->manager(Landroid/content/Context;)Landroid/app/NotificationManager;

    move-result-object p0

    if-eqz p0, :cond_34

    invoke-virtual {p0}, Landroid/app/NotificationManager;->areNotificationsEnabled()Z

    move-result v0

    if-nez v0, :cond_1d

    goto :goto_34

    .line 48
    :cond_1d
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_32

    const-string v0, "mushafi_worship_v1"

    invoke-virtual {p0, v0}, Landroid/app/NotificationManager;->getNotificationChannel(Ljava/lang/String;)Landroid/app/NotificationChannel;

    move-result-object p0

    if-eqz p0, :cond_32

    invoke-virtual {p0}, Landroid/app/NotificationChannel;->getImportance()I

    move-result p0

    if-nez p0, :cond_32

    return v2

    :cond_32
    const/4 p0, 0x1

    return p0

    :cond_34
    :goto_34
    return v2
.end method

.method static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 3

    .line 44
    const-string v0, "mushafi_worship_reminders_v1"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method static declared-synchronized refresh(Landroid/content/Context;Z)V
    .registers 23

    move-object/from16 v0, p0

    const-class v1, Lcom/quranoffline/preview/WorshipReminders;

    monitor-enter v1

    .line 112
    :try_start_5
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v6

    invoke-static {v0}, Lcom/quranoffline/preview/WorshipReminders;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v8

    .line 113
    invoke-static {v0}, Lcom/quranoffline/preview/WorshipReminders;->times(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object v9

    invoke-static {v0}, Lcom/quranoffline/preview/WorshipReminders;->manager(Landroid/content/Context;)Landroid/app/NotificationManager;

    move-result-object v10

    .line 114
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x1a

    if-lt v4, v5, :cond_36

    if-eqz v10, :cond_36

    invoke-static {v9}, Lcom/quranoffline/preview/WorshipReminders;->active([Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_36

    const-string v4, "mushafi_worship_v1"

    invoke-virtual {v10, v4}, Landroid/app/NotificationManager;->getNotificationChannel(Ljava/lang/String;)Landroid/app/NotificationChannel;

    move-result-object v4

    if-nez v4, :cond_36

    invoke-static {v0}, Lcom/quranoffline/preview/WorshipReminders;->english(Landroid/content/Context;)Z

    move-result v4

    invoke-static {v0, v4}, Lcom/quranoffline/preview/WorshipReminders;->channel(Landroid/content/Context;Z)V

    .line 115
    :cond_36
    invoke-static {v0}, Lcom/quranoffline/preview/WorshipReminders;->permitted(Landroid/content/Context;)Z

    move-result v11

    invoke-static {v2, v3, v6}, Lcom/quranoffline/preview/WorshipTimes;->day(JLjava/util/TimeZone;)Ljava/lang/String;

    move-result-object v12

    const/4 v4, 0x0

    move v13, v4

    .line 116
    :goto_40
    array-length v4, v9
    :try_end_41
    .catchall {:try_start_5 .. :try_end_41} :catchall_dc

    if-lt v13, v4, :cond_45

    .line 127
    monitor-exit v1

    return-void

    .line 117
    :cond_45
    :try_start_45
    aget-object v14, v9, v13

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "at"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    move-wide v15, v2

    const-wide/16 v2, 0x0

    invoke-interface {v8, v4, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v4

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v2, "sent"

    invoke-direct {v7, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, ""

    invoke-interface {v8, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const/4 v2, 0x1

    if-eqz v11, :cond_b2

    .line 118
    invoke-static {v14}, Lcom/quranoffline/preview/WorshipTimes;->valid(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_7b

    move-object v7, v6

    goto :goto_b4

    :cond_7b
    if-nez p1, :cond_9e

    move-wide/from16 v17, v4

    const-wide/16 v3, 0x0

    .line 124
    invoke-static {v0, v13, v3, v4, v2}, Lcom/quranoffline/preview/WorshipReminders;->token(Landroid/content/Context;IJZ)Landroid/app/PendingIntent;

    move-result-object v2

    if-eqz v2, :cond_9e

    cmp-long v2, v17, v15

    if-gtz v2, :cond_9a

    move-wide v2, v15

    move-wide/from16 v4, v17

    invoke-static/range {v2 .. v7}, Lcom/quranoffline/preview/WorshipTimes;->shouldDeliver(JJLjava/util/TimeZone;Ljava/lang/String;)Z

    move-result v4

    move-wide/from16 v19, v2

    move-object v3, v6

    move-wide/from16 v5, v19

    if-eqz v4, :cond_a0

    goto :goto_9c

    :cond_9a
    move-object v3, v6

    move-wide v5, v15

    :goto_9c
    move-object v7, v3

    goto :goto_d6

    :cond_9e
    move-object v3, v6

    move-wide v5, v15

    .line 125
    :cond_a0
    invoke-virtual {v7, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a8

    move-object v2, v12

    goto :goto_aa

    :cond_a8
    const-string v2, ""

    :goto_aa
    invoke-static {v5, v6, v14, v3, v2}, Lcom/quranoffline/preview/WorshipTimes;->next(JLjava/lang/String;Ljava/util/TimeZone;Ljava/lang/String;)J

    move-result-wide v14

    invoke-static {v0, v13, v14, v15}, Lcom/quranoffline/preview/WorshipReminders;->arm(Landroid/content/Context;IJ)V

    goto :goto_9c

    :cond_b2
    move-object v3, v6

    move-object v7, v3

    :goto_b4
    move-wide/from16 v17, v4

    move-wide v5, v15

    const-wide/16 v2, 0x0

    cmp-long v15, v17, v2

    if-nez v15, :cond_c4

    const/4 v4, 0x1

    .line 119
    invoke-static {v0, v13, v2, v3, v4}, Lcom/quranoffline/preview/WorshipReminders;->token(Landroid/content/Context;IJZ)Landroid/app/PendingIntent;

    move-result-object v2

    if-eqz v2, :cond_c7

    :cond_c4
    invoke-static {v0, v13}, Lcom/quranoffline/preview/WorshipReminders;->cancel(Landroid/content/Context;I)V

    .line 120
    :cond_c7
    invoke-static {v14}, Lcom/quranoffline/preview/WorshipTimes;->valid(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_d6

    if-eqz v10, :cond_d6

    const v2, 0xa35c

    add-int/2addr v2, v13

    invoke-virtual {v10, v2}, Landroid/app/NotificationManager;->cancel(I)V

    :cond_d6
    :goto_d6
    add-int/lit8 v13, v13, 0x1

    move-wide v2, v5

    move-object v6, v7

    goto/16 :goto_40

    :catchall_dc
    move-exception v0

    monitor-exit v1
    :try_end_de
    .catchall {:try_start_45 .. :try_end_de} :catchall_dc

    throw v0
.end method

.method static route(Landroid/content/Context;Landroid/content/Intent;)Ljava/lang/String;
    .registers 5

    .line 89
    const-string v0, ""

    if-eqz p1, :cond_4e

    const-string v1, "com.quranoffline.preview.WORSHIP_OPEN"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4e

    invoke-static {p0}, Lcom/quranoffline/preview/WorshipReminders;->secret(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "tapToken"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_21

    goto :goto_4e

    .line 90
    :cond_21
    const-string p0, "destination"

    invoke-virtual {p1, p0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, p0}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 91
    invoke-static {v2}, Lcom/quranoffline/preview/WorshipTimes;->index(Ljava/lang/String;)I

    move-result p0

    if-gez p0, :cond_4d

    const-string p0, "prayer"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4d

    const-string p0, "continue"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4d

    const-string p0, "portion"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4c

    goto :goto_4d

    :cond_4c
    return-object v0

    :cond_4d
    :goto_4d
    return-object v2

    :cond_4e
    :goto_4e
    return-object v0
.end method

.method private static declared-synchronized secret(Landroid/content/Context;)Ljava/lang/String;
    .registers 4

    const-class v0, Lcom/quranoffline/preview/WorshipReminders;

    monitor-enter v0

    .line 82
    :try_start_3
    invoke-static {p0}, Lcom/quranoffline/preview/WorshipReminders;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "tapToken"

    const-string v2, ""

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 83
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2a

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v2, "tapToken"

    invoke-interface {p0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_2a
    .catchall {:try_start_3 .. :try_end_2a} :catchall_2c

    .line 84
    :cond_2a
    monitor-exit v0

    return-object v1

    :catchall_2c
    move-exception p0

    :try_start_2d
    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_2d .. :try_end_2e} :catchall_2c

    throw p0
.end method

.method private static times(Landroid/content/Context;)[Ljava/lang/String;
    .registers 6

    .line 61
    invoke-static {p0}, Lcom/quranoffline/preview/WorshipReminders;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 62
    const-string v0, "slots"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_15

    sget-object p0, Lcom/quranoffline/preview/WorshipTimes;->DEFAULTS:[Ljava/lang/String;

    invoke-virtual {p0}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    return-object p0

    .line 63
    :cond_15
    sget-object v1, Lcom/quranoffline/preview/WorshipTimes;->KEYS:[Ljava/lang/String;

    array-length v1, v1

    new-array v2, v1, [Ljava/lang/String;

    .line 65
    :try_start_1a
    new-instance v3, Lorg/json/JSONObject;

    const-string v4, "{}"

    invoke-interface {p0, v0, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v3, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const/4 p0, 0x0

    :goto_26
    if-lt p0, v1, :cond_29

    goto :goto_38

    .line 66
    :cond_29
    sget-object v0, Lcom/quranoffline/preview/WorshipTimes;->KEYS:[Ljava/lang/String;

    aget-object v0, v0, p0

    const-string v4, ""

    invoke-virtual {v3, v0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v2, p0
    :try_end_35
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_35} :catch_38

    add-int/lit8 p0, p0, 0x1

    goto :goto_26

    :catch_38
    :goto_38
    return-object v2
.end method

.method static title(IZ)Ljava/lang/String;
    .registers 2

    if-eqz p1, :cond_5

    .line 41
    sget-object p1, Lcom/quranoffline/preview/WorshipReminders;->EN:[[Ljava/lang/String;

    goto :goto_7

    :cond_5
    sget-object p1, Lcom/quranoffline/preview/WorshipReminders;->AR:[[Ljava/lang/String;

    :goto_7
    aget-object p0, p1, p0

    const/4 p1, 0x0

    aget-object p0, p0, p1

    return-object p0
.end method

.method private static token(Landroid/content/Context;IJZ)Landroid/app/PendingIntent;
    .registers 7

    .line 94
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/quranoffline/preview/MushafiUpdatesReceiver;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "com.quranoffline.preview.WORSHIP_REMINDER"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "slot"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "at"

    invoke-virtual {v0, v1, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    move-result-object p2

    const p3, 0xa35c

    add-int/2addr p1, p3

    if-eqz p4, :cond_22

    const/high16 p3, 0x20000000

    goto :goto_24

    :cond_22
    const/high16 p3, 0x8000000

    :goto_24
    const/high16 p4, 0x4000000

    or-int/2addr p3, p4

    .line 95
    invoke-static {p0, p1, p2, p3}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    return-object p0
.end method
