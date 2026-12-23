.class public Lcom/quranoffline/preview/MainActivity;
.super Lcom/getcapacitor/BridgeActivity;
.source "MainActivity.java"


# instance fields
.field private stopStartup:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 8
    invoke-direct {p0}, Lcom/getcapacitor/BridgeActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 4

    .line 12
    const-class v0, Lcom/quranoffline/preview/RecitationPlugin;

    invoke-virtual {p0, v0}, Lcom/quranoffline/preview/MainActivity;->registerPlugin(Ljava/lang/Class;)V

    .line 13
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_11

    .line 14
    invoke-static {p0}, Lcom/quranoffline/preview/AndroidStartup;->attach(Lcom/quranoffline/preview/MainActivity;)Ljava/lang/Runnable;

    move-result-object v0

    iput-object v0, p0, Lcom/quranoffline/preview/MainActivity;->stopStartup:Ljava/lang/Runnable;

    .line 16
    :cond_11
    invoke-super {p0, p1}, Lcom/getcapacitor/BridgeActivity;->onCreate(Landroid/os/Bundle;)V

    invoke-static {p0}, Lcom/quranoffline/preview/NativeRecitationQueue;->cleanOnce(Landroid/content/Context;)V

    return-void
.end method

.method public onDestroy()V
    .registers 2

    .line 20
    iget-object v0, p0, Lcom/quranoffline/preview/MainActivity;->stopStartup:Ljava/lang/Runnable;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 21
    :cond_7
    invoke-super {p0}, Lcom/getcapacitor/BridgeActivity;->onDestroy()V

    return-void
.end method
