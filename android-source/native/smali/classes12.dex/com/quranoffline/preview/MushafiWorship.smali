.class public final Lcom/quranoffline/preview/MushafiWorship;
.super Lcom/getcapacitor/Plugin;
.source "MushafiWorship.java"


# annotations
.annotation runtime Lcom/getcapacitor/annotation/CapacitorPlugin;
    name = "MushafiWorship"
    permissions = {
        .subannotation Lcom/getcapacitor/annotation/Permission;
            alias = "worshipNotifications"
            strings = {
                "android.permission.POST_NOTIFICATIONS"
            }
        .end subannotation
    }
.end annotation


# instance fields
.field private final pending:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 21
    invoke-direct {p0}, Lcom/getcapacitor/Plugin;-><init>()V

    .line 22
    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    const-string v1, ""

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/quranoffline/preview/MushafiWorship;->pending:Ljava/util/concurrent/atomic/AtomicReference;

    return-void
.end method

.method private notice(Landroid/content/Intent;Z)V
    .registers 4

    .line 27
    invoke-virtual {p0}, Lcom/quranoffline/preview/MushafiWorship;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/quranoffline/preview/WorshipReminders;->route(Landroid/content/Context;Landroid/content/Intent;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1f

    .line 28
    iget-object v0, p0, Lcom/quranoffline/preview/MushafiWorship;->pending:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    if-eqz p2, :cond_1f

    new-instance p1, Lcom/getcapacitor/JSObject;

    invoke-direct {p1}, Lcom/getcapacitor/JSObject;-><init>()V

    const-string p2, "worshipTap"

    invoke-virtual {p0, p2, p1}, Lcom/quranoffline/preview/MushafiWorship;->notifyListeners(Ljava/lang/String;Lcom/getcapacitor/JSObject;)V

    :cond_1f
    return-void
.end method

.method private static parse(Ljava/lang/String;I)Lorg/json/JSONObject;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    if-eqz p0, :cond_e

    .line 49
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-gt v0, p1, :cond_e

    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    return-object p1

    :cond_e
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0
.end method

.method private permissionDone(Lcom/getcapacitor/PluginCall;)V
    .registers 4
    .annotation runtime Lcom/getcapacitor/annotation/PermissionCallback;
    .end annotation

    .line 43
    :try_start_0
    invoke-virtual {p0}, Lcom/quranoffline/preview/MushafiWorship;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/quranoffline/preview/WorshipReminders;->refresh(Landroid/content/Context;Z)V

    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->resolve()V
    :try_end_b
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_b} :catch_c

    return-void

    :catch_c
    move-exception v0

    .line 44
    const-string v1, "Could not refresh automatic reminders"

    invoke-virtual {p1, v1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;Ljava/lang/Exception;)V

    return-void
.end method

.method private static validDay(Ljava/lang/String;)Z
    .registers 2

    .line 50
    const-string v0, "[0-9]{4}-[0-9]{2}-[0-9]{2}"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method protected handleOnNewIntent(Landroid/content/Intent;)V
    .registers 3

    const/4 v0, 0x1

    .line 24
    invoke-direct {p0, p1, v0}, Lcom/quranoffline/preview/MushafiWorship;->notice(Landroid/content/Intent;Z)V

    return-void
.end method

.method protected handleOnResume()V
    .registers 4

    .line 25
    :try_start_0
    invoke-virtual {p0}, Lcom/quranoffline/preview/MushafiWorship;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/quranoffline/preview/WorshipReminders;->refresh(Landroid/content/Context;Z)V

    invoke-virtual {p0}, Lcom/quranoffline/preview/MushafiWorship;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/quranoffline/preview/PrayerWidget;->render(Landroid/content/Context;)V
    :try_end_f
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_f} :catch_10

    return-void

    :catch_10
    move-exception v0

    .line 26
    const-string v1, "MushafiWorship"

    const-string v2, "Could not refresh reminder state"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public initializeReminders(Lcom/getcapacitor/PluginCall;)V
    .registers 5
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 32
    :try_start_0
    invoke-virtual {p0}, Lcom/quranoffline/preview/MushafiWorship;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 33
    const-string v1, "en"

    const-string v2, "lang"

    invoke-virtual {p1, v2}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    invoke-static {v0, v1}, Lcom/quranoffline/preview/WorshipReminders;->language(Landroid/content/Context;Z)V

    const/4 v1, 0x0

    .line 34
    invoke-static {v0, v1}, Lcom/quranoffline/preview/WorshipReminders;->refresh(Landroid/content/Context;Z)V

    .line 35
    invoke-virtual {p0}, Lcom/quranoffline/preview/MushafiWorship;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v1

    const-string v2, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AppCompatActivity;->shouldShowRequestPermissionRationale(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_31

    .line 36
    invoke-static {v0}, Lcom/quranoffline/preview/WorshipReminders;->claimPermissionPrompt(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_31

    .line 37
    const-string v0, "worshipNotifications"

    const-string v1, "permissionDone"

    invoke-virtual {p0, v0, p1, v1}, Lcom/quranoffline/preview/MushafiWorship;->requestPermissionForAlias(Ljava/lang/String;Lcom/getcapacitor/PluginCall;Ljava/lang/String;)V

    return-void

    .line 39
    :cond_31
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->resolve()V
    :try_end_34
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_34} :catch_35

    return-void

    :catch_35
    move-exception v0

    .line 40
    const-string v1, "Could not initialize automatic reminders"

    invoke-virtual {p1, v1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;Ljava/lang/Exception;)V

    return-void
.end method

.method public load()V
    .registers 3

    .line 23
    invoke-virtual {p0}, Lcom/quranoffline/preview/MushafiWorship;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/quranoffline/preview/MushafiWorship;->notice(Landroid/content/Intent;Z)V

    return-void
.end method

.method public publishPrayer(Lcom/getcapacitor/PluginCall;)V
    .registers 13
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 53
    :try_start_0
    invoke-virtual {p0}, Lcom/quranoffline/preview/MushafiWorship;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "data"

    invoke-virtual {p1, v1}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const v2, 0x15f90

    invoke-static {v1, v2}, Lcom/quranoffline/preview/MushafiWorship;->parse(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v1

    .line 54
    invoke-virtual {v1}, Lorg/json/JSONObject;->length()I

    move-result v2

    if-lez v2, :cond_ab

    .line 55
    const-string v2, "zone"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/quranoffline/preview/WidgetData;->validZone(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_a5

    const-string v2, "name"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x2a

    if-gt v2, v3, :cond_a5

    const-string v2, "fingerprint"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x12c

    if-gt v2, v3, :cond_a5

    const-string v2, "generated"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/quranoffline/preview/MushafiWorship;->validDay(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_a5

    .line 56
    const-string v2, "days"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v2}, Lorg/json/JSONObject;->length()I

    move-result v3

    const/4 v4, 0x1

    if-lt v3, v4, :cond_9f

    invoke-virtual {v2}, Lorg/json/JSONObject;->length()I

    move-result v3

    const/16 v4, 0x19a

    if-gt v3, v4, :cond_9f

    .line 57
    invoke-virtual {v2}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v3

    :goto_64
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_6b

    goto :goto_ab

    .line 58
    :cond_6b
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    invoke-static {v4}, Lcom/quranoffline/preview/MushafiWorship;->validDay(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_99

    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v4

    const/4 v6, 0x6

    if-ne v4, v6, :cond_99

    const/4 v4, 0x0

    :goto_83
    if-lt v4, v6, :cond_86

    goto :goto_64

    .line 59
    :cond_86
    invoke-virtual {v5, v4}, Lorg/json/JSONArray;->getLong(I)J

    move-result-wide v7

    const-wide/16 v9, 0x0

    cmp-long v7, v7, v9

    if-ltz v7, :cond_93

    add-int/lit8 v4, v4, 0x1

    goto :goto_83

    :cond_93
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0

    .line 58
    :cond_99
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0

    .line 56
    :cond_9f
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0

    .line 55
    :cond_a5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0

    .line 62
    :cond_ab
    :goto_ab
    const-string v2, "prayer"

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v2, v1}, Lcom/quranoffline/preview/WidgetData;->set(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_ba

    invoke-static {v0}, Lcom/quranoffline/preview/PrayerWidget;->render(Landroid/content/Context;)V

    :cond_ba
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->resolve()V
    :try_end_bd
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_bd} :catch_be

    return-void

    :catch_be
    move-exception v0

    .line 63
    const-string v1, "Could not update prayer widget"

    invoke-virtual {p1, v1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;Ljava/lang/Exception;)V

    return-void
.end method

.method public publishReading(Lcom/getcapacitor/PluginCall;)V
    .registers 8
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 67
    const-string v0, "portion"

    const-string v1, "resume"

    :try_start_4
    invoke-virtual {p0}, Lcom/quranoffline/preview/MushafiWorship;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "kind"

    invoke-virtual {p1, v3}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "data"

    invoke-virtual {p1, v4}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0x800

    invoke-static {v4, v5}, Lcom/quranoffline/preview/MushafiWorship;->parse(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v4

    .line 68
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6d

    .line 69
    invoke-virtual {v4}, Lorg/json/JSONObject;->length()I

    move-result v0

    if-lez v0, :cond_5f

    const-string v0, "verse"

    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    const-string v3, "page"

    invoke-virtual {v4, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    if-lez v0, :cond_38

    const/16 v5, 0x11e

    if-le v0, v5, :cond_3e

    :cond_38
    if-lez v3, :cond_59

    const/16 v0, 0x25c

    if-gt v3, v0, :cond_59

    .line 70
    :cond_3e
    const-string v0, "ar"

    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v3, 0x5a

    if-gt v0, v3, :cond_59

    const-string v0, "en"

    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-gt v0, v3, :cond_59

    goto :goto_5f

    :cond_59
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0

    .line 71
    :cond_5f
    :goto_5f
    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v1, v0}, Lcom/quranoffline/preview/WidgetData;->set(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b3

    invoke-static {v2}, Lcom/quranoffline/preview/ResumeWidget;->render(Landroid/content/Context;)V

    goto :goto_b3

    .line 72
    :cond_6d
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b7

    .line 73
    invoke-virtual {v4}, Lorg/json/JSONObject;->length()I

    move-result v1

    if-lez v1, :cond_a6

    const-string v1, "percent"

    invoke-virtual {v4, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_a0

    const/16 v3, 0x64

    if-gt v1, v3, :cond_a0

    const-string v5, "zone"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/quranoffline/preview/WidgetData;->validZone(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_a0

    if-ge v1, v3, :cond_a6

    const-string v1, "due"

    invoke-virtual {v4, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/quranoffline/preview/MushafiWorship;->validDay(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_a0

    goto :goto_a6

    :cond_a0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0

    .line 74
    :cond_a6
    :goto_a6
    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v0, v1}, Lcom/quranoffline/preview/WidgetData;->set(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b3

    invoke-static {v2}, Lcom/quranoffline/preview/PortionWidget;->render(Landroid/content/Context;)V

    .line 76
    :cond_b3
    :goto_b3
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->resolve()V

    return-void

    .line 75
    :cond_b7
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0
    :try_end_bd
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_bd} :catch_bd

    :catch_bd
    move-exception v0

    .line 77
    const-string v1, "Could not update reading widget"

    invoke-virtual {p1, v1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;Ljava/lang/Exception;)V

    return-void
.end method

.method public setLanguage(Lcom/getcapacitor/PluginCall;)V
    .registers 7
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 80
    invoke-virtual {p0}, Lcom/quranoffline/preview/MushafiWorship;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "lang"

    invoke-virtual {p1, v1}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "en"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    invoke-static {v0}, Lcom/quranoffline/preview/WidgetData;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    .line 82
    :try_start_14
    invoke-static {v0, v1}, Lcom/quranoffline/preview/WorshipReminders;->language(Landroid/content/Context;Z)V

    .line 83
    invoke-interface {v3, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_23

    invoke-static {v0}, Lcom/quranoffline/preview/WidgetData;->en(Landroid/content/Context;)Z

    move-result v4

    if-eq v4, v1, :cond_37

    :cond_23
    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-static {v0}, Lcom/quranoffline/preview/PrayerWidget;->render(Landroid/content/Context;)V

    invoke-static {v0}, Lcom/quranoffline/preview/ResumeWidget;->render(Landroid/content/Context;)V

    invoke-static {v0}, Lcom/quranoffline/preview/PortionWidget;->render(Landroid/content/Context;)V

    .line 84
    :cond_37
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->resolve()V
    :try_end_3a
    .catch Ljava/lang/RuntimeException; {:try_start_14 .. :try_end_3a} :catch_3b

    return-void

    :catch_3b
    move-exception v0

    .line 85
    const-string v1, "Could not update widget language"

    invoke-virtual {p1, v1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;Ljava/lang/Exception;)V

    return-void
.end method

.method public takeTap(Lcom/getcapacitor/PluginCall;)V
    .registers 5
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 29
    new-instance v0, Lcom/getcapacitor/JSObject;

    invoke-direct {v0}, Lcom/getcapacitor/JSObject;-><init>()V

    iget-object v1, p0, Lcom/quranoffline/preview/MushafiWorship;->pending:Ljava/util/concurrent/atomic/AtomicReference;

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v2, "route"

    invoke-virtual {v0, v2, v1}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V

    return-void
.end method

.method public widgetState(Lcom/getcapacitor/PluginCall;)V
    .registers 6
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 47
    invoke-virtual {p0}, Lcom/quranoffline/preview/MushafiWorship;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "prayer"

    invoke-static {v0, v1}, Lcom/quranoffline/preview/WidgetData;->data(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    new-instance v1, Lcom/getcapacitor/JSObject;

    invoke-direct {v1}, Lcom/getcapacitor/JSObject;-><init>()V

    const-string v2, "fingerprint"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    move-result-object v1

    const-string v2, "generated"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V

    return-void
.end method
