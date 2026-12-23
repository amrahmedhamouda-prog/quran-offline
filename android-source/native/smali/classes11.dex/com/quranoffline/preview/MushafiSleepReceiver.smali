.class public final Lcom/quranoffline/preview/MushafiSleepReceiver;
.super Landroid/content/BroadcastReceiver;
.source "MushafiSleepReceiver.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 6
    const-string v0, "com.quranoffline.preview.STOP_RECITATION_ONCE"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_13

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/quranoffline/preview/SleepStop;->expire(Landroid/content/Context;)V

    :cond_13
    return-void
.end method
