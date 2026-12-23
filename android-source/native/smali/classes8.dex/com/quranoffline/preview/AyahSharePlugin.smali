.class public final Lcom/quranoffline/preview/AyahSharePlugin;
.super Lcom/getcapacitor/Plugin;
.source "AyahSharePlugin.java"


# annotations
.annotation runtime Lcom/getcapacitor/annotation/CapacitorPlugin;
    name = "AyahShare"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 12
    invoke-direct {p0}, Lcom/getcapacitor/Plugin;-><init>()V

    return-void
.end method

.method static synthetic lambda$0(Landroid/app/Activity;Lcom/getcapacitor/PluginCall;Ljava/lang/String;)V
    .registers 6

    .line 22
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    const-string v1, "Sharing screen unavailable"

    if-nez v0, :cond_31

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_f

    goto :goto_31

    .line 26
    :cond_f
    new-instance v0, Landroid/content/Intent;

    const-string v2, "android.intent.action.SEND"

    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 27
    const-string v2, "text/plain"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 28
    const-string v2, "android.intent.extra.TEXT"

    invoke-virtual {v0, v2, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 30
    :try_start_20
    const-string p2, "\ufffd\ufffd\ufffd\ufffd\ufffd\ufffd\ufffd\ufffd\ufffd\ufffd\ufffd\ufffd \ufffd\ufffd\ufffd\ufffd\ufffd\ufffd\ufffd\ufffd\ufffd\ufffd"

    invoke-static {v0, p2}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p2

    invoke-virtual {p0, p2}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 31
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->resolve()V
    :try_end_2c
    .catch Landroid/content/ActivityNotFoundException; {:try_start_20 .. :try_end_2c} :catch_2d
    .catch Ljava/lang/SecurityException; {:try_start_20 .. :try_end_2c} :catch_2d

    goto :goto_30

    .line 33
    :catch_2d
    invoke-virtual {p1, v1}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    :goto_30
    return-void

    .line 23
    :cond_31
    :goto_31
    invoke-virtual {p1, v1}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public open(Lcom/getcapacitor/PluginCall;)V
    .registers 6
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 15
    const-string v0, "text"

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 16
    invoke-virtual {p0}, Lcom/quranoffline/preview/AyahSharePlugin;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v1

    if-eqz v0, :cond_26

    .line 17
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_26

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x1f40

    if-gt v2, v3, :cond_26

    if-nez v1, :cond_1d

    goto :goto_26

    .line 21
    :cond_1d
    new-instance v2, Lcom/quranoffline/preview/AyahSharePlugin$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1, p1, v0}, Lcom/quranoffline/preview/AyahSharePlugin$$ExternalSyntheticLambda0;-><init>(Landroid/app/Activity;Lcom/getcapacitor/PluginCall;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    .line 18
    :cond_26
    :goto_26
    const-string v0, "No ayah to share"

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    return-void
.end method
