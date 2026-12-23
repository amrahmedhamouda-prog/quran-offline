.class public final Lcom/quranoffline/preview/DailyReminderReceiver;
.super Landroid/content/BroadcastReceiver;
.source "DailyReminderReceiver.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 8
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    if-nez p2, :cond_3

    goto :goto_3f

    .line 11
    :cond_3
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    .line 13
    :try_start_7
    const-string v0, "com.quranoffline.preview.DAILY_MESSAGE_ALARM"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    invoke-static {p1}, Lcom/quranoffline/preview/DailyReminderStore;->fire(Landroid/content/Context;)V

    return-void

    .line 14
    :cond_13
    const-string v0, "android.intent.action.BOOT_COMPLETED"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_33

    const-string v0, "android.intent.action.TIME_SET"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_33

    .line 15
    const-string v0, "android.intent.action.TIMEZONE_CHANGED"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_33

    const-string v0, "android.intent.action.MY_PACKAGE_REPLACED"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3f

    :cond_33
    invoke-static {p1}, Lcom/quranoffline/preview/DailyReminderStore;->rebuild(Landroid/content/Context;)V
    :try_end_36
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_36} :catch_37

    return-void

    :catch_37
    move-exception p1

    .line 16
    const-string p2, "MushafiDaily"

    const-string v0, "Daily reminder unavailable"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_3f
    :goto_3f
    return-void
.end method
