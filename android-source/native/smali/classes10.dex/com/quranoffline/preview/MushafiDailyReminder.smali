.class public final Lcom/quranoffline/preview/MushafiDailyReminder;
.super Lcom/getcapacitor/Plugin;
.source "MushafiDailyReminder.java"


# annotations
.annotation runtime Lcom/getcapacitor/annotation/CapacitorPlugin;
    name = "MushafiDailyReminder"
    permissions = {
        .subannotation Lcom/getcapacitor/annotation/Permission;
            alias = "dailyNotifications"
            strings = {
                "android.permission.POST_NOTIFICATIONS"
            }
        .end subannotation
    }
.end annotation


# instance fields
.field private final pendingDay:Ljava/util/concurrent/atomic/AtomicInteger;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 19
    invoke-direct {p0}, Lcom/getcapacitor/Plugin;-><init>()V

    .line 20
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v0, p0, Lcom/quranoffline/preview/MushafiDailyReminder;->pendingDay:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method

.method private notificationPermission(Lcom/getcapacitor/PluginCall;)V
    .registers 5
    .annotation runtime Lcom/getcapacitor/annotation/PermissionCallback;
    .end annotation

    .line 44
    :try_start_0
    invoke-virtual {p0}, Lcom/quranoffline/preview/MushafiDailyReminder;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/quranoffline/preview/DailyReminderStore;->permitted(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1d

    invoke-virtual {p0}, Lcom/quranoffline/preview/MushafiDailyReminder;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "time"

    invoke-virtual {p1, v1}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "lang"

    invoke-virtual {p1, v2}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/quranoffline/preview/DailyReminderStore;->set(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1d
    invoke-direct {p0}, Lcom/quranoffline/preview/MushafiDailyReminder;->state()Lcom/getcapacitor/JSObject;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V
    :try_end_24
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_24} :catch_25

    return-void

    :catch_25
    move-exception v0

    .line 45
    const-string v1, "Could not save the daily reminder"

    invoke-virtual {p1, v1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;Ljava/lang/Exception;)V

    return-void
.end method

.method private state()Lcom/getcapacitor/JSObject;
    .registers 5

    .line 22
    invoke-virtual {p0}, Lcom/quranoffline/preview/MushafiDailyReminder;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/quranoffline/preview/DailyReminderStore;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 23
    new-instance v1, Lcom/getcapacitor/JSObject;

    invoke-direct {v1}, Lcom/getcapacitor/JSObject;-><init>()V

    const/4 v2, 0x0

    const-string v3, "enabled"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v1, v3, v2}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    move-result-object v1

    const-string v2, ""

    const-string v3, "time"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v3, v0}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    move-result-object v0

    .line 24
    invoke-virtual {p0}, Lcom/quranoffline/preview/MushafiDailyReminder;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/quranoffline/preview/DailyReminderStore;->permitted(Landroid/content/Context;)Z

    move-result v1

    const-string v2, "canNotify"

    invoke-virtual {v0, v2, v1}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    move-result-object v0

    invoke-virtual {p0}, Lcom/quranoffline/preview/MushafiDailyReminder;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/quranoffline/preview/DailyReminderStore;->scheduled(Landroid/content/Context;)Z

    move-result v1

    const-string v2, "scheduled"

    invoke-virtual {v0, v2, v1}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public disable(Lcom/getcapacitor/PluginCall;)V
    .registers 4
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 48
    :try_start_0
    invoke-virtual {p0}, Lcom/quranoffline/preview/MushafiDailyReminder;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/quranoffline/preview/DailyReminderStore;->disable(Landroid/content/Context;)V

    invoke-direct {p0}, Lcom/quranoffline/preview/MushafiDailyReminder;->state()Lcom/getcapacitor/JSObject;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V
    :try_end_e
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_e} :catch_f

    return-void

    :catch_f
    move-exception v0

    const-string v1, "Could not turn off the daily reminder"

    invoke-virtual {p1, v1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;Ljava/lang/Exception;)V

    return-void
.end method

.method public enable(Lcom/getcapacitor/PluginCall;)V
    .registers 4
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 37
    const-string v0, "time"

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/quranoffline/preview/DailyCalendar;->validTime(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_12

    const-string v0, "Choose a valid local time"

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    return-void

    .line 38
    :cond_12
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_2c

    invoke-virtual {p0}, Lcom/quranoffline/preview/MushafiDailyReminder;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_2c

    .line 39
    const-string v0, "dailyNotifications"

    const-string v1, "notificationPermission"

    invoke-virtual {p0, v0, p1, v1}, Lcom/quranoffline/preview/MushafiDailyReminder;->requestPermissionForAlias(Ljava/lang/String;Lcom/getcapacitor/PluginCall;Ljava/lang/String;)V

    return-void

    .line 41
    :cond_2c
    invoke-direct {p0, p1}, Lcom/quranoffline/preview/MushafiDailyReminder;->notificationPermission(Lcom/getcapacitor/PluginCall;)V

    return-void
.end method

.method protected handleOnNewIntent(Landroid/content/Intent;)V
    .registers 4

    .line 28
    invoke-virtual {p0}, Lcom/quranoffline/preview/MushafiDailyReminder;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/quranoffline/preview/DailyReminderStore;->takeDay(Landroid/content/Context;Landroid/content/Intent;)I

    move-result p1

    if-eqz p1, :cond_1f

    .line 29
    iget-object v0, p0, Lcom/quranoffline/preview/MushafiDailyReminder;->pendingDay:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    new-instance v0, Lcom/getcapacitor/JSObject;

    invoke-direct {v0}, Lcom/getcapacitor/JSObject;-><init>()V

    const-string v1, "day"

    invoke-virtual {v0, v1, p1}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;I)Lcom/getcapacitor/JSObject;

    move-result-object p1

    const-string v0, "dailyTap"

    invoke-virtual {p0, v0, p1}, Lcom/quranoffline/preview/MushafiDailyReminder;->notifyListeners(Ljava/lang/String;Lcom/getcapacitor/JSObject;)V

    :cond_1f
    return-void
.end method

.method protected handleOnResume()V
    .registers 4

    .line 32
    :try_start_0
    invoke-virtual {p0}, Lcom/quranoffline/preview/MushafiDailyReminder;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/quranoffline/preview/DailyReminderStore;->ensure(Landroid/content/Context;)V
    :try_end_7
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_7} :catch_8

    return-void

    :catch_8
    move-exception v0

    const-string v1, "MushafiDaily"

    const-string v2, "Could not refresh daily schedule"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public load()V
    .registers 3

    .line 26
    invoke-virtual {p0}, Lcom/quranoffline/preview/MushafiDailyReminder;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0}, Lcom/quranoffline/preview/MushafiDailyReminder;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/quranoffline/preview/DailyReminderStore;->takeDay(Landroid/content/Context;Landroid/content/Intent;)I

    move-result v0

    if-eqz v0, :cond_17

    iget-object v1, p0, Lcom/quranoffline/preview/MushafiDailyReminder;->pendingDay:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    :cond_17
    return-void
.end method

.method public openSettings(Lcom/getcapacitor/PluginCall;)V
    .registers 7
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 52
    const-string v0, "android.provider.extra.APP_PACKAGE"

    const-string v1, "mushafi_daily_message_v1"

    :try_start_4
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.settings.APP_NOTIFICATION_SETTINGS"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/quranoffline/preview/MushafiDailyReminder;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    .line 53
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1a

    if-lt v3, v4, :cond_56

    invoke-virtual {p0}, Lcom/quranoffline/preview/MushafiDailyReminder;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/quranoffline/preview/DailyReminderStore;->manager(Landroid/content/Context;)Landroid/app/NotificationManager;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/app/NotificationManager;->getNotificationChannel(Ljava/lang/String;)Landroid/app/NotificationChannel;

    move-result-object v3

    if-eqz v3, :cond_56

    invoke-virtual {p0}, Lcom/quranoffline/preview/MushafiDailyReminder;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/quranoffline/preview/DailyReminderStore;->manager(Landroid/content/Context;)Landroid/app/NotificationManager;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/app/NotificationManager;->getNotificationChannel(Ljava/lang/String;)Landroid/app/NotificationChannel;

    move-result-object v3

    invoke-virtual {v3}, Landroid/app/NotificationChannel;->getImportance()I

    move-result v3

    if-nez v3, :cond_56

    .line 54
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.settings.CHANNEL_NOTIFICATION_SETTINGS"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/quranoffline/preview/MushafiDailyReminder;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v2, "android.provider.extra.CHANNEL_ID"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    .line 56
    :cond_56
    invoke-virtual {p0}, Lcom/quranoffline/preview/MushafiDailyReminder;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroidx/appcompat/app/AppCompatActivity;->startActivity(Landroid/content/Intent;)V

    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->resolve()V
    :try_end_60
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_60} :catch_61

    return-void

    :catch_61
    move-exception v0

    .line 57
    const-string v1, "Could not open notification settings"

    invoke-virtual {p1, v1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;Ljava/lang/Exception;)V

    return-void
.end method

.method public status(Lcom/getcapacitor/PluginCall;)V
    .registers 3
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 34
    invoke-direct {p0}, Lcom/quranoffline/preview/MushafiDailyReminder;->state()Lcom/getcapacitor/JSObject;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V

    return-void
.end method

.method public takeTap(Lcom/getcapacitor/PluginCall;)V
    .registers 5
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 35
    new-instance v0, Lcom/getcapacitor/JSObject;

    invoke-direct {v0}, Lcom/getcapacitor/JSObject;-><init>()V

    iget-object v1, p0, Lcom/quranoffline/preview/MushafiDailyReminder;->pendingDay:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndSet(I)I

    move-result v1

    const-string v2, "day"

    invoke-virtual {v0, v2, v1}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;I)Lcom/getcapacitor/JSObject;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V

    return-void
.end method
