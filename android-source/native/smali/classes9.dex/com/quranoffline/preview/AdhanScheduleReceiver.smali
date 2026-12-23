.class public final Lcom/quranoffline/preview/AdhanScheduleReceiver;
.super Landroid/content/BroadcastReceiver;
.source "AdhanScheduleReceiver.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 6
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 6

    if-nez p2, :cond_4

    goto/16 :goto_75

    .line 9
    :cond_4
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 10
    const-string v1, "mushafi.AD_HAN_DUE"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_31

    const-string v2, "android.intent.action.BOOT_COMPLETED"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_31

    const-string v2, "android.intent.action.MY_PACKAGE_REPLACED"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_31

    const-string v2, "android.intent.action.TIME_SET"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_31

    const-string v2, "android.app.action.SCHEDULE_EXACT_ALARM_PERMISSION_STATE_CHANGED"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_31

    goto :goto_75

    .line 11
    :cond_31
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3c

    invoke-static {p1, p2}, Lcom/quranoffline/preview/AdhanSystem;->take(Landroid/content/Context;Landroid/content/Intent;)Lcom/quranoffline/preview/AdhanPlan$Event;

    move-result-object v0

    goto :goto_3d

    :cond_3c
    const/4 v0, 0x0

    .line 12
    :goto_3d
    :try_start_3d
    invoke-static {p1}, Lcom/quranoffline/preview/AdhanSystem;->rearm(Landroid/content/Context;)Z
    :try_end_40
    .catch Ljava/lang/RuntimeException; {:try_start_3d .. :try_end_40} :catch_40

    :catch_40
    if-eqz v0, :cond_75

    .line 13
    invoke-static {p1}, Lcom/quranoffline/preview/AdhanSystem;->quietAllowed(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_49

    goto :goto_75

    .line 14
    :cond_49
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/quranoffline/preview/AdhanPlaybackService;

    invoke-direct {v1, p1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "mushafi.PLAY_ADHAN"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    const-string v2, "prayer"

    iget-object v0, v0, Lcom/quranoffline/preview/AdhanPlan$Event;->prayer:Ljava/lang/String;

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "tag"

    invoke-virtual {p2, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p2

    .line 15
    :try_start_68
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_72

    invoke-virtual {p1, p2}, Landroid/content/Context;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_75

    :cond_72
    invoke-virtual {p1, p2}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_75
    .catch Ljava/lang/RuntimeException; {:try_start_68 .. :try_end_75} :catch_75

    :catch_75
    :cond_75
    :goto_75
    return-void
.end method
