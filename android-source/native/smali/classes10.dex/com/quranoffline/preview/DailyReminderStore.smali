.class final Lcom/quranoffline/preview/DailyReminderStore;
.super Ljava/lang/Object;
.source "DailyReminderStore.java"


# static fields
.field static final ALARM:Ljava/lang/String; = "com.quranoffline.preview.DAILY_MESSAGE_ALARM"

.field static final ALARM_CODE:I = 0x84d65

.field private static final AT:Ljava/lang/String; = "at"

.field private static final BOOKED_DAY:Ljava/lang/String; = "booked-day"

.field static final CHANNEL:Ljava/lang/String; = "mushafi_daily_message_v1"

.field static final DAY:Ljava/lang/String; = "daily-message-day"

.field private static final ENABLED:Ljava/lang/String; = "enabled"

.field private static final LANG:Ljava/lang/String; = "lang"

.field static final NOTIFICATION_ID:I = 0x84d67

.field private static final POSTED:Ljava/lang/String; = "posted-days"

.field private static final SETTINGS:Ljava/lang/String; = "daily-message-v1"

.field private static final TAG:Ljava/lang/String; = "MushafiDaily"

.field static final TAP:Ljava/lang/String; = "com.quranoffline.preview.DAILY_MESSAGE_OPEN"

.field static final TAP_CODE:I = 0x84d66

.field private static final TIME:Ljava/lang/String; = "time"

.field private static final ZONE:Ljava/lang/String; = "zone"

.field private static edition:Lorg/json/JSONArray;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static alarm(Landroid/content/Context;I)Landroid/app/PendingIntent;
    .registers 4

    .line 54
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/quranoffline/preview/DailyReminderReceiver;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "com.quranoffline.preview.DAILY_MESSAGE_ALARM"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const/high16 v1, 0x4000000

    or-int/2addr p1, v1

    const v1, 0x84d65

    invoke-static {p0, v1, v0, p1}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    return-object p0
.end method

.method private static builder(Landroid/content/Context;)Landroid/app/Notification$Builder;
    .registers 3

    .line 118
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_e

    new-instance v0, Landroid/app/Notification$Builder;

    const-string v1, "mushafi_daily_message_v1"

    invoke-direct {v0, p0, v1}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    return-object v0

    :cond_e
    new-instance v0, Landroid/app/Notification$Builder;

    invoke-direct {v0, p0}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V

    const/4 p0, -0x1

    invoke-virtual {v0, p0}, Landroid/app/Notification$Builder;->setPriority(I)Landroid/app/Notification$Builder;

    move-result-object p0

    return-object p0
.end method

.method private static cancel(Landroid/content/Context;)V
    .registers 3

    const/high16 v0, 0x20000000

    .line 71
    invoke-static {p0, v0}, Lcom/quranoffline/preview/DailyReminderStore;->alarm(Landroid/content/Context;I)Landroid/app/PendingIntent;

    move-result-object v0

    if-eqz v0, :cond_16

    .line 72
    const-class v1, Landroid/app/AlarmManager;

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/AlarmManager;

    invoke-virtual {p0, v0}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V

    invoke-virtual {v0}, Landroid/app/PendingIntent;->cancel()V

    :cond_16
    return-void
.end method

.method static channel(Landroid/content/Context;Z)V
    .registers 6

    .line 46
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_2a

    .line 47
    new-instance v0, Landroid/app/NotificationChannel;

    if-eqz p1, :cond_d

    const-string v1, "Your Message Today"

    goto :goto_f

    :cond_d
    const-string v1, "\u0631\u0633\u0627\u0644\u062a\u0643 \u0627\u0644\u064a\u0648\u0645"

    :goto_f
    const/4 v2, 0x2

    const-string v3, "mushafi_daily_message_v1"

    invoke-direct {v0, v3, v1, v2}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    const/4 v1, 0x0

    .line 48
    invoke-virtual {v0, v1}, Landroid/app/NotificationChannel;->setLockscreenVisibility(I)V

    if-eqz p1, :cond_1e

    .line 49
    const-string p1, "Optional daily Quran verse and Tafsir al-Muyassar"

    goto :goto_20

    :cond_1e
    const-string p1, "\u0625\u0634\u0639\u0627\u0631 \u0627\u062e\u062a\u064a\u0627\u0631\u064a \u0628\u0622\u064a\u0629 \u0645\u0646 \u0627\u0644\u0642\u0631\u0622\u0646 \u0648\u062a\u0641\u0633\u064a\u0631\u0647\u0627 \u0627\u0644\u0645\u064a\u0633\u0651\u0631"

    :goto_20
    invoke-virtual {v0, p1}, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V

    .line 50
    invoke-static {p0}, Lcom/quranoffline/preview/DailyReminderStore;->manager(Landroid/content/Context;)Landroid/app/NotificationManager;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    :cond_2a
    return-void
.end method

.method private static claim(Landroid/content/SharedPreferences;I)Z
    .registers 10

    .line 98
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 99
    sget-object v1, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    const-string v2, "posted-days"

    invoke-interface {p0, v2, v1}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :catch_11
    :cond_11
    :goto_11
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_2b

    .line 102
    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 103
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v2, v0}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p0

    return p0

    .line 99
    :cond_2b
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    int-to-long v4, p1

    .line 100
    :try_start_32
    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    int-to-long v6, v6

    sub-long/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->abs(J)J

    move-result-wide v4

    const-wide/16 v6, 0x20

    cmp-long v4, v4, v6

    if-gtz v4, :cond_11

    invoke-virtual {v0, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    :try_end_45
    .catch Ljava/lang/NumberFormatException; {:try_start_32 .. :try_end_45} :catch_11

    goto :goto_11
.end method

.method static declared-synchronized disable(Landroid/content/Context;)V
    .registers 5

    const-class v0, Lcom/quranoffline/preview/DailyReminderStore;

    monitor-enter v0

    .line 65
    :try_start_3
    invoke-static {p0}, Lcom/quranoffline/preview/DailyReminderStore;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 66
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "enabled"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "at"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "booked-day"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "zone"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v1

    if-eqz v1, :cond_39

    .line 67
    invoke-static {p0}, Lcom/quranoffline/preview/DailyReminderStore;->cancel(Landroid/content/Context;)V

    .line 68
    invoke-static {p0}, Lcom/quranoffline/preview/DailyReminderStore;->manager(Landroid/content/Context;)Landroid/app/NotificationManager;

    move-result-object p0

    const v1, 0x84d67

    invoke-virtual {p0, v1}, Landroid/app/NotificationManager;->cancel(I)V
    :try_end_37
    .catchall {:try_start_3 .. :try_end_37} :catchall_41

    .line 69
    monitor-exit v0

    return-void

    .line 66
    :cond_39
    :try_start_39
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v1, "Could not save settings"

    invoke-direct {p0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :catchall_41
    move-exception p0

    monitor-exit v0
    :try_end_43
    .catchall {:try_start_39 .. :try_end_43} :catchall_41

    throw p0
.end method

.method private static english(Landroid/content/SharedPreferences;)Z
    .registers 3

    .line 37
    const-string v0, "lang"

    const-string v1, "ar"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "en"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static declared-synchronized ensure(Landroid/content/Context;)V
    .registers 8

    const-class v0, Lcom/quranoffline/preview/DailyReminderStore;

    monitor-enter v0

    .line 75
    :try_start_3
    invoke-static {p0}, Lcom/quranoffline/preview/DailyReminderStore;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 76
    const-string v2, "enabled"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_4f

    if-nez v2, :cond_12

    monitor-exit v0

    return-void

    .line 77
    :cond_12
    :try_start_12
    invoke-static {p0}, Lcom/quranoffline/preview/DailyReminderStore;->permitted(Landroid/content/Context;)Z

    move-result v2
    :try_end_16
    .catchall {:try_start_12 .. :try_end_16} :catchall_4f

    if-nez v2, :cond_1a

    monitor-exit v0

    return-void

    .line 79
    :cond_1a
    :try_start_1a
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v2

    invoke-static {v4, v5, v2}, Lcom/quranoffline/preview/DailyCalendar;->dayAt(JLjava/util/TimeZone;)I

    move-result v2

    .line 80
    invoke-static {p0}, Lcom/quranoffline/preview/DailyReminderStore;->scheduled(Landroid/content/Context;)Z

    move-result v4

    if-eqz v4, :cond_4a

    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/TimeZone;->getID()Ljava/lang/String;

    move-result-object v4

    const-string v5, "zone"

    const-string v6, ""

    invoke-interface {v1, v5, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4a

    const-string v4, "booked-day"

    invoke-interface {v1, v4, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    if-ge v1, v2, :cond_4d

    :cond_4a
    invoke-static {p0}, Lcom/quranoffline/preview/DailyReminderStore;->rebuild(Landroid/content/Context;)V
    :try_end_4d
    .catchall {:try_start_1a .. :try_end_4d} :catchall_4f

    .line 81
    :cond_4d
    monitor-exit v0

    return-void

    :catchall_4f
    move-exception p0

    :try_start_50
    monitor-exit v0
    :try_end_51
    .catchall {:try_start_50 .. :try_end_51} :catchall_4f

    throw p0
.end method

.method static declared-synchronized fire(Landroid/content/Context;)V
    .registers 13

    const-class v1, Lcom/quranoffline/preview/DailyReminderStore;

    monitor-enter v1

    .line 120
    :try_start_3
    invoke-static {p0}, Lcom/quranoffline/preview/DailyReminderStore;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 121
    const-string v2, "enabled"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_163

    if-nez v2, :cond_12

    monitor-exit v1

    return-void

    .line 122
    :cond_12
    :try_start_12
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    const-string v2, "at"

    const-wide/16 v6, 0x0

    invoke-interface {v0, v2, v6, v7}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v6

    .line 123
    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v9

    const-string v2, "booked-day"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v8

    .line 124
    invoke-virtual {v9}, Ljava/util/TimeZone;->getID()Ljava/lang/String;

    move-result-object v2

    const-string v10, "zone"

    const-string v11, ""

    invoke-interface {v0, v10, v11}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_46

    cmp-long v10, v6, v4

    if-lez v10, :cond_46

    .line 125
    invoke-static {v4, v5, v9}, Lcom/quranoffline/preview/DailyCalendar;->dayAt(JLjava/util/TimeZone;)I

    move-result v10
    :try_end_42
    .catchall {:try_start_12 .. :try_end_42} :catchall_163

    if-ne v10, v8, :cond_46

    monitor-exit v1

    return-void

    :cond_46
    if-eqz v2, :cond_154

    .line 127
    :try_start_48
    invoke-static {v0, v8}, Lcom/quranoffline/preview/DailyReminderStore;->seen(Landroid/content/SharedPreferences;I)Z

    move-result v10

    invoke-static/range {v4 .. v10}, Lcom/quranoffline/preview/DailyCalendar;->due(JJILjava/util/TimeZone;Z)Z

    move-result v2

    if-eqz v2, :cond_154

    invoke-static {p0}, Lcom/quranoffline/preview/DailyReminderStore;->permitted(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_5a

    goto/16 :goto_154

    .line 128
    :cond_5a
    invoke-static {v0}, Lcom/quranoffline/preview/DailyReminderStore;->english(Landroid/content/SharedPreferences;)Z

    move-result v2

    invoke-static {p0, v2}, Lcom/quranoffline/preview/DailyReminderStore;->channel(Landroid/content/Context;Z)V

    .line 129
    invoke-static {p0, v8}, Lcom/quranoffline/preview/DailyReminderStore;->row(Landroid/content/Context;I)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v2, :cond_6a

    .line 130
    const-string v5, "Your Message Today"

    goto :goto_6c

    :cond_6a
    const-string v5, "\u0631\u0633\u0627\u0644\u062a\u0643 \u0627\u0644\u064a\u0648\u0645"

    .line 131
    :goto_6c
    new-instance v6, Ljava/lang/StringBuilder;

    if-eqz v2, :cond_77

    const-string v7, "en"

    :goto_72
    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    goto :goto_7a

    :cond_77
    const-string v7, "name"

    goto :goto_72

    :goto_7a
    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz v2, :cond_86

    const-string v7, " \u00b7 Verse "

    goto :goto_88

    :cond_86
    const-string v7, " \u00b7 \u0627\u0644\u0622\u064a\u0629 "

    :goto_88
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "a"

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    if-eqz v2, :cond_9d

    .line 132
    const-string v6, "Tap to read the verse and its tafsir"

    goto :goto_9f

    :cond_9d
    const-string v6, "\u0627\u0636\u063a\u0637 \u0644\u0642\u0631\u0627\u0621\u0629 \u0627\u0644\u0622\u064a\u0629 \u0648\u062a\u0641\u0633\u064a\u0631\u0647\u0627"

    .line 134
    :goto_9f
    new-instance v7, Landroid/content/Intent;

    const-string v9, "com.quranoffline.preview.DAILY_MESSAGE_OPEN"

    invoke-direct {v7, v9}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v9, "com.quranoffline.preview.MainActivity"

    invoke-virtual {v7, p0, v9}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v7

    const/high16 v9, 0x24000000

    .line 135
    invoke-virtual {v7, v9}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v7

    const-string v9, "daily-message-day"

    invoke-virtual {v7, v9, v8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v7

    const v9, 0x84d66

    const/high16 v10, 0xc000000

    .line 136
    invoke-static {p0, v9, v7, v10}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v7

    .line 137
    invoke-static {p0}, Lcom/quranoffline/preview/DailyReminderStore;->builder(Landroid/content/Context;)Landroid/app/Notification$Builder;

    move-result-object v9

    const v10, 0x108009b

    invoke-virtual {v9, v10}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v9

    invoke-virtual {v9, v5}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v9

    if-eqz v2, :cond_d5

    .line 138
    const-string v2, "Open Mushafi Al-Shamel to read"

    goto :goto_d7

    :cond_d5
    const-string v2, "\u0627\u0641\u062a\u062d \u0645\u0635\u062d\u0641\u064a \u0627\u0644\u0634\u0627\u0645\u0644 \u0644\u0644\u0642\u0631\u0627\u0621\u0629"

    :goto_d7
    invoke-virtual {v9, v2}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v2

    const/4 v9, 0x1

    invoke-virtual {v2, v9}, Landroid/app/Notification$Builder;->setVisibility(I)Landroid/app/Notification$Builder;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v2

    .line 139
    invoke-static {p0}, Lcom/quranoffline/preview/DailyReminderStore;->builder(Landroid/content/Context;)Landroid/app/Notification$Builder;

    move-result-object v11

    invoke-virtual {v11, v10}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v10

    invoke-virtual {v10, v5}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v4

    invoke-virtual {v4, v6}, Landroid/app/Notification$Builder;->setSubText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/app/Notification$Builder;->setVisibility(I)Landroid/app/Notification$Builder;

    move-result-object v4

    .line 140
    invoke-virtual {v4, v2}, Landroid/app/Notification$Builder;->setPublicVersion(Landroid/app/Notification;)Landroid/app/Notification$Builder;

    move-result-object v2

    invoke-virtual {v2, v7}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v2

    invoke-virtual {v2, v9}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/app/Notification$Builder;->setShowWhen(Z)Landroid/app/Notification$Builder;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v2

    .line 142
    invoke-static {v0, v8}, Lcom/quranoffline/preview/DailyReminderStore;->claim(Landroid/content/SharedPreferences;I)Z

    move-result v0

    if-eqz v0, :cond_120

    invoke-static {p0}, Lcom/quranoffline/preview/DailyReminderStore;->manager(Landroid/content/Context;)Landroid/app/NotificationManager;

    move-result-object v0

    const v3, 0x84d67

    invoke-virtual {v0, v3, v2}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V
    :try_end_120
    .catch Ljava/lang/Exception; {:try_start_48 .. :try_end_120} :catch_131
    .catchall {:try_start_48 .. :try_end_120} :catchall_12e

    .line 144
    :cond_120
    :try_start_120
    invoke-static {p0}, Lcom/quranoffline/preview/DailyReminderStore;->rebuild(Landroid/content/Context;)V
    :try_end_123
    .catch Ljava/lang/RuntimeException; {:try_start_120 .. :try_end_123} :catch_124
    .catchall {:try_start_120 .. :try_end_123} :catchall_163

    goto :goto_144

    :catch_124
    move-exception v0

    move-object p0, v0

    :try_start_126
    const-string v0, "MushafiDaily"

    const-string v2, "Could not schedule next daily message"

    :goto_12a
    invoke-static {v0, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_12d
    .catchall {:try_start_126 .. :try_end_12d} :catchall_163

    goto :goto_144

    :catchall_12e
    move-exception v0

    move-object v2, v0

    goto :goto_146

    :catch_131
    move-exception v0

    .line 143
    :try_start_132
    const-string v2, "MushafiDaily"

    const-string v3, "Could not post daily message"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_139
    .catchall {:try_start_132 .. :try_end_139} :catchall_12e

    .line 144
    :try_start_139
    invoke-static {p0}, Lcom/quranoffline/preview/DailyReminderStore;->rebuild(Landroid/content/Context;)V
    :try_end_13c
    .catch Ljava/lang/RuntimeException; {:try_start_139 .. :try_end_13c} :catch_13d
    .catchall {:try_start_139 .. :try_end_13c} :catchall_163

    goto :goto_144

    :catch_13d
    move-exception v0

    move-object p0, v0

    :try_start_13f
    const-string v0, "MushafiDaily"

    const-string v2, "Could not schedule next daily message"
    :try_end_143
    .catchall {:try_start_13f .. :try_end_143} :catchall_163

    goto :goto_12a

    .line 145
    :goto_144
    monitor-exit v1

    return-void

    .line 144
    :goto_146
    :try_start_146
    invoke-static {p0}, Lcom/quranoffline/preview/DailyReminderStore;->rebuild(Landroid/content/Context;)V
    :try_end_149
    .catch Ljava/lang/RuntimeException; {:try_start_146 .. :try_end_149} :catch_14a
    .catchall {:try_start_146 .. :try_end_149} :catchall_163

    goto :goto_153

    :catch_14a
    move-exception v0

    move-object p0, v0

    :try_start_14c
    const-string v0, "MushafiDaily"

    const-string v3, "Could not schedule next daily message"

    invoke-static {v0, v3, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_153
    throw v2
    :try_end_154
    .catchall {:try_start_14c .. :try_end_154} :catchall_163

    :cond_154
    :goto_154
    :try_start_154
    invoke-static {p0}, Lcom/quranoffline/preview/DailyReminderStore;->rebuild(Landroid/content/Context;)V
    :try_end_157
    .catch Ljava/lang/RuntimeException; {:try_start_154 .. :try_end_157} :catch_158
    .catchall {:try_start_154 .. :try_end_157} :catchall_163

    goto :goto_161

    :catch_158
    move-exception v0

    move-object p0, v0

    :try_start_15a
    const-string v0, "MushafiDaily"

    const-string v2, "Could not schedule next daily message"

    invoke-static {v0, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_161
    .catchall {:try_start_15a .. :try_end_161} :catchall_163

    .line 127
    :goto_161
    monitor-exit v1

    return-void

    :catchall_163
    move-exception v0

    move-object p0, v0

    :try_start_165
    monitor-exit v1
    :try_end_166
    .catchall {:try_start_165 .. :try_end_166} :catchall_163

    throw p0
.end method

.method static synthetic lambda$0(Landroid/content/SharedPreferences;I)Z
    .registers 2

    .line 90
    invoke-static {p0, p1}, Lcom/quranoffline/preview/DailyReminderStore;->seen(Landroid/content/SharedPreferences;I)Z

    move-result p0

    return p0
.end method

.method static manager(Landroid/content/Context;)Landroid/app/NotificationManager;
    .registers 2

    .line 36
    const-class v0, Landroid/app/NotificationManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/NotificationManager;

    return-object p0
.end method

.method static permitted(Landroid/content/Context;)Z
    .registers 4

    .line 39
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    const/4 v2, 0x0

    if-lt v0, v1, :cond_10

    const-string v0, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {p0, v0}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_10

    return v2

    .line 40
    :cond_10
    invoke-static {p0}, Lcom/quranoffline/preview/DailyReminderStore;->manager(Landroid/content/Context;)Landroid/app/NotificationManager;

    move-result-object p0

    if-eqz p0, :cond_34

    .line 41
    invoke-virtual {p0}, Landroid/app/NotificationManager;->areNotificationsEnabled()Z

    move-result v0

    if-nez v0, :cond_1d

    goto :goto_34

    .line 42
    :cond_1d
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_32

    const-string v0, "mushafi_daily_message_v1"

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

    .line 35
    const-string v0, "daily-message-v1"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method static declared-synchronized rebuild(Landroid/content/Context;)V
    .registers 10

    const-class v0, Lcom/quranoffline/preview/DailyReminderStore;

    monitor-enter v0

    .line 83
    :try_start_3
    invoke-static {p0}, Lcom/quranoffline/preview/DailyReminderStore;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 84
    invoke-static {p0}, Lcom/quranoffline/preview/DailyReminderStore;->cancel(Landroid/content/Context;)V

    .line 85
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "at"

    invoke-interface {v2, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "booked-day"

    invoke-interface {v2, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "zone"

    invoke-interface {v2, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v2

    if-eqz v2, :cond_b9

    .line 86
    const-string v2, "enabled"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_b7

    invoke-static {p0}, Lcom/quranoffline/preview/DailyReminderStore;->permitted(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_37

    goto/16 :goto_b7

    .line 87
    :cond_37
    const-string v2, "time"

    const-string v4, ""

    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 88
    invoke-static {v2}, Lcom/quranoffline/preview/DailyCalendar;->validTime(Ljava/lang/String;)Z

    move-result v4
    :try_end_43
    .catchall {:try_start_3 .. :try_end_43} :catchall_c1

    if-nez v4, :cond_47

    monitor-exit v0

    return-void

    .line 89
    :cond_47
    :try_start_47
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v6

    .line 90
    new-instance v7, Lcom/quranoffline/preview/DailyReminderStore$$ExternalSyntheticLambda0;

    invoke-direct {v7, v1}, Lcom/quranoffline/preview/DailyReminderStore$$ExternalSyntheticLambda0;-><init>(Landroid/content/SharedPreferences;)V

    invoke-static {v4, v5, v6, v2, v7}, Lcom/quranoffline/preview/DailyCalendar;->next(JLjava/util/TimeZone;Ljava/lang/String;Lcom/quranoffline/preview/DailyCalendar$Seen;)Lcom/quranoffline/preview/DailyCalendar$Slot;

    move-result-object v2

    .line 91
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    const-string v5, "at"

    iget-wide v7, v2, Lcom/quranoffline/preview/DailyCalendar$Slot;->time:J

    invoke-interface {v4, v5, v7, v8}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    const-string v5, "booked-day"

    iget v7, v2, Lcom/quranoffline/preview/DailyCalendar$Slot;->day:I

    invoke-interface {v4, v5, v7}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    const-string v5, "zone"

    invoke-virtual {v6}, Ljava/util/TimeZone;->getID()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v4, v5, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v4

    if-eqz v4, :cond_af

    const/high16 v4, 0x8000000

    .line 92
    invoke-static {p0, v4}, Lcom/quranoffline/preview/DailyReminderStore;->alarm(Landroid/content/Context;I)Landroid/app/PendingIntent;

    move-result-object v4
    :try_end_82
    .catchall {:try_start_47 .. :try_end_82} :catchall_c1

    .line 93
    :try_start_82
    const-class v5, Landroid/app/AlarmManager;

    invoke-virtual {p0, v5}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/app/AlarmManager;

    iget-wide v6, v2, Lcom/quranoffline/preview/DailyCalendar$Slot;->time:J

    invoke-virtual {v5, v3, v6, v7, v4}, Landroid/app/AlarmManager;->setAndAllowWhileIdle(IJLandroid/app/PendingIntent;)V
    :try_end_8f
    .catch Ljava/lang/RuntimeException; {:try_start_82 .. :try_end_8f} :catch_91
    .catchall {:try_start_82 .. :try_end_8f} :catchall_c1

    .line 95
    monitor-exit v0

    return-void

    :catch_91
    move-exception v2

    .line 94
    :try_start_92
    invoke-static {p0}, Lcom/quranoffline/preview/DailyReminderStore;->cancel(Landroid/content/Context;)V

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v1, "at"

    invoke-interface {p0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v1, "booked-day"

    invoke-interface {p0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v1, "zone"

    invoke-interface {p0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    throw v2

    .line 91
    :cond_af
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v1, "Could not store schedule"

    invoke-direct {p0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_b7
    .catchall {:try_start_92 .. :try_end_b7} :catchall_c1

    .line 86
    :cond_b7
    :goto_b7
    monitor-exit v0

    return-void

    .line 85
    :cond_b9
    :try_start_b9
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v1, "Could not reset schedule"

    invoke-direct {p0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :catchall_c1
    move-exception p0

    monitor-exit v0
    :try_end_c3
    .catchall {:try_start_b9 .. :try_end_c3} :catchall_c1

    throw p0
.end method

.method private static declared-synchronized row(Landroid/content/Context;I)Lorg/json/JSONObject;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-class v0, Lcom/quranoffline/preview/DailyReminderStore;

    monitor-enter v0

    .line 106
    :try_start_3
    sget-object v1, Lcom/quranoffline/preview/DailyReminderStore;->edition:Lorg/json/JSONArray;
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_9e

    if-nez v1, :cond_92

    const/4 v1, 0x0

    .line 107
    :try_start_8
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    const-string v2, "public/daily/edition.json"

    invoke-virtual {p0, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_12
    .catchall {:try_start_8 .. :try_end_12} :catchall_88

    :try_start_12
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_17
    .catchall {:try_start_12 .. :try_end_17} :catchall_78

    const/16 v3, 0x1000

    .line 108
    :try_start_19
    new-array v3, v3, [B

    .line 109
    :goto_1b
    invoke-virtual {p0, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    const/4 v5, -0x1

    if-ne v4, v5, :cond_5c

    .line 110
    new-instance v3, Lorg/json/JSONObject;

    new-instance v4, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v5

    sget-object v6, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v4, v5, v6}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v3, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 111
    const-string v4, "rows"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    .line 112
    const-string v5, "version"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    const/4 v5, 0x1

    if-ne v3, v5, :cond_54

    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v3

    const/16 v5, 0x30

    if-ne v3, v5, :cond_54

    .line 113
    sput-object v4, Lcom/quranoffline/preview/DailyReminderStore;->edition:Lorg/json/JSONArray;
    :try_end_4b
    .catchall {:try_start_19 .. :try_end_4b} :catchall_72

    .line 114
    :try_start_4b
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_4e
    .catchall {:try_start_4b .. :try_end_4e} :catchall_78

    if-eqz p0, :cond_92

    :try_start_50
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_53
    .catchall {:try_start_50 .. :try_end_53} :catchall_88

    goto :goto_92

    .line 112
    :cond_54
    :try_start_54
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v1, "Invalid daily edition"

    invoke-direct {p1, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_5c
    const/4 v5, 0x0

    .line 109
    invoke-virtual {v2, v3, v5, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v4

    const v5, 0x30d40

    if-gt v4, v5, :cond_6a

    goto :goto_1b

    :cond_6a
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v1, "Daily text too large"

    invoke-direct {p1, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_72
    .catchall {:try_start_54 .. :try_end_72} :catchall_72

    :catchall_72
    move-exception p1

    move-object v1, p1

    .line 114
    :try_start_74
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->close()V

    throw v1
    :try_end_78
    .catchall {:try_start_74 .. :try_end_78} :catchall_78

    :catchall_78
    move-exception p1

    if-nez v1, :cond_7d

    move-object v1, p1

    goto :goto_82

    :cond_7d
    if-eq v1, p1, :cond_82

    :try_start_7f
    invoke-virtual {v1, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_82
    :goto_82
    if-eqz p0, :cond_87

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    :cond_87
    throw v1
    :try_end_88
    .catchall {:try_start_7f .. :try_end_88} :catchall_88

    :catchall_88
    move-exception p0

    if-eqz v1, :cond_91

    if-eq v1, p0, :cond_90

    :try_start_8d
    invoke-virtual {v1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_90
    move-object p0, v1

    :cond_91
    throw p0

    .line 116
    :cond_92
    :goto_92
    sget-object p0, Lcom/quranoffline/preview/DailyReminderStore;->edition:Lorg/json/JSONArray;

    invoke-static {p1}, Lcom/quranoffline/preview/DailyCalendar;->index(I)I

    move-result p1

    invoke-virtual {p0, p1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object p0
    :try_end_9c
    .catchall {:try_start_8d .. :try_end_9c} :catchall_9e

    monitor-exit v0

    return-object p0

    :catchall_9e
    move-exception p0

    :try_start_9f
    monitor-exit v0
    :try_end_a0
    .catchall {:try_start_9f .. :try_end_a0} :catchall_9e

    throw p0
.end method

.method static scheduled(Landroid/content/Context;)Z
    .registers 5

    .line 56
    invoke-static {p0}, Lcom/quranoffline/preview/DailyReminderStore;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "at"

    const-wide/16 v2, 0x0

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    cmp-long v0, v0, v2

    if-lez v0, :cond_1a

    const/high16 v0, 0x20000000

    invoke-static {p0, v0}, Lcom/quranoffline/preview/DailyReminderStore;->alarm(Landroid/content/Context;I)Landroid/app/PendingIntent;

    move-result-object p0

    if-eqz p0, :cond_1a

    const/4 p0, 0x1

    return p0

    :cond_1a
    const/4 p0, 0x0

    return p0
.end method

.method private static seen(Landroid/content/SharedPreferences;I)Z
    .registers 4

    .line 96
    const-string v0, "posted-days"

    sget-object v1, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object p0

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static declared-synchronized set(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .registers 8

    const-class v0, Lcom/quranoffline/preview/DailyReminderStore;

    monitor-enter v0

    .line 58
    :try_start_3
    invoke-static {p1}, Lcom/quranoffline/preview/DailyCalendar;->validTime(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4b

    .line 59
    invoke-static {p0}, Lcom/quranoffline/preview/DailyReminderStore;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 60
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "enabled"

    const/4 v4, 0x1

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "time"

    invoke-interface {v2, v3, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v2, "lang"

    const-string v3, "en"

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2b

    const-string p2, "en"

    goto :goto_2d

    :cond_2b
    const-string p2, "ar"

    :goto_2d
    invoke-interface {p1, v2, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p1

    if-eqz p1, :cond_43

    .line 61
    invoke-static {v1}, Lcom/quranoffline/preview/DailyReminderStore;->english(Landroid/content/SharedPreferences;)Z

    move-result p1

    invoke-static {p0, p1}, Lcom/quranoffline/preview/DailyReminderStore;->channel(Landroid/content/Context;Z)V

    .line 62
    invoke-static {p0}, Lcom/quranoffline/preview/DailyReminderStore;->rebuild(Landroid/content/Context;)V
    :try_end_41
    .catchall {:try_start_3 .. :try_end_41} :catchall_53

    .line 63
    monitor-exit v0

    return-void

    .line 60
    :cond_43
    :try_start_43
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Could not save settings"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 58
    :cond_4b
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Invalid time"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :catchall_53
    move-exception p0

    monitor-exit v0
    :try_end_55
    .catchall {:try_start_43 .. :try_end_55} :catchall_53

    throw p0
.end method

.method static takeDay(Landroid/content/Context;Landroid/content/Intent;)I
    .registers 6

    const/4 v0, 0x0

    if-eqz p1, :cond_52

    .line 147
    const-string v1, "com.quranoffline.preview.DAILY_MESSAGE_OPEN"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_10

    goto :goto_52

    .line 149
    :cond_10
    :try_start_10
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v1
    :try_end_14
    .catch Ljava/lang/RuntimeException; {:try_start_10 .. :try_end_14} :catch_22

    const-string v2, "daily-message-day"

    if-eqz v1, :cond_1d

    :try_start_18
    invoke-virtual {v1, v2, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v1
    :try_end_1c
    .catch Ljava/lang/RuntimeException; {:try_start_18 .. :try_end_1c} :catch_22

    goto :goto_1e

    :cond_1d
    move v1, v0

    :goto_1e
    :try_start_1e
    invoke-virtual {p1, v2}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V
    :try_end_21
    .catch Ljava/lang/RuntimeException; {:try_start_1e .. :try_end_21} :catch_23

    goto :goto_23

    :catch_22
    move v1, v0

    .line 150
    :catch_23
    :goto_23
    const-string v2, "android.intent.action.MAIN"

    invoke-virtual {p1, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 151
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object p1

    invoke-static {v2, v3, p1}, Lcom/quranoffline/preview/DailyCalendar;->dayAt(JLjava/util/TimeZone;)I

    move-result p1

    const/16 v2, 0x2acd

    if-lt v1, v2, :cond_52

    const v2, 0x14826

    if-ge v1, v2, :cond_52

    sub-int p1, v1, p1

    .line 152
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    const/16 v2, 0x20

    if-gt p1, v2, :cond_52

    invoke-static {p0}, Lcom/quranoffline/preview/DailyReminderStore;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-static {p0, v1}, Lcom/quranoffline/preview/DailyReminderStore;->seen(Landroid/content/SharedPreferences;I)Z

    move-result p0

    if-eqz p0, :cond_52

    move v0, v1

    :cond_52
    :goto_52
    return v0
.end method
