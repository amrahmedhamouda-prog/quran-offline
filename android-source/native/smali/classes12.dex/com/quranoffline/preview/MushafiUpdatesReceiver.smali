.class public final Lcom/quranoffline/preview/MushafiUpdatesReceiver;
.super Landroid/content/BroadcastReceiver;
.source "MushafiUpdatesReceiver.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 9
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 7

    .line 11
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 13
    :try_start_4
    const-string v1, "com.quranoffline.preview.WORSHIP_REMINDER"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1f

    const-string v0, "slot"

    const/4 v1, -0x1

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    const-string v1, "at"

    const-wide/16 v2, 0x0

    invoke-virtual {p2, v1, v2, v3}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v1

    invoke-static {p1, v0, v1, v2}, Lcom/quranoffline/preview/WorshipReminders;->fire(Landroid/content/Context;IJ)V

    return-void

    .line 14
    :cond_1f
    const-string p2, "com.quranoffline.preview.PRAYER_WIDGET_REFRESH"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2b

    invoke-static {p1}, Lcom/quranoffline/preview/PrayerWidget;->render(Landroid/content/Context;)V

    return-void

    .line 15
    :cond_2b
    const-string p2, "android.intent.action.TIME_SET"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_60

    const-string p2, "android.intent.action.TIMEZONE_CHANGED"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_60

    const-string p2, "android.intent.action.BOOT_COMPLETED"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_60

    const-string p2, "android.intent.action.MY_PACKAGE_REPLACED"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_4c

    goto :goto_60

    .line 17
    :cond_4c
    const-string p2, "android.intent.action.LOCALE_CHANGED"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_5c

    const-string p2, "android.app.action.SCHEDULE_EXACT_ALARM_PERMISSION_STATE_CHANGED"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_81

    :cond_5c
    invoke-static {p1}, Lcom/quranoffline/preview/PrayerWidget;->render(Landroid/content/Context;)V
    :try_end_5f
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_5f} :catch_79

    return-void

    :cond_60
    :goto_60
    const/4 p2, 0x1

    .line 16
    :try_start_61
    invoke-static {p1, p2}, Lcom/quranoffline/preview/WorshipReminders;->refresh(Landroid/content/Context;Z)V
    :try_end_64
    .catchall {:try_start_61 .. :try_end_64} :catchall_6e

    :try_start_64
    invoke-static {p1}, Lcom/quranoffline/preview/PrayerWidget;->render(Landroid/content/Context;)V

    invoke-static {p1}, Lcom/quranoffline/preview/ResumeWidget;->render(Landroid/content/Context;)V

    invoke-static {p1}, Lcom/quranoffline/preview/PortionWidget;->render(Landroid/content/Context;)V

    return-void

    :catchall_6e
    move-exception p2

    invoke-static {p1}, Lcom/quranoffline/preview/PrayerWidget;->render(Landroid/content/Context;)V

    invoke-static {p1}, Lcom/quranoffline/preview/ResumeWidget;->render(Landroid/content/Context;)V

    invoke-static {p1}, Lcom/quranoffline/preview/PortionWidget;->render(Landroid/content/Context;)V

    throw p2
    :try_end_79
    .catch Ljava/lang/RuntimeException; {:try_start_64 .. :try_end_79} :catch_79

    :catch_79
    move-exception p1

    .line 18
    const-string p2, "MushafiUpdates"

    const-string v0, "Could not update local scheduling"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_81
    return-void
.end method
