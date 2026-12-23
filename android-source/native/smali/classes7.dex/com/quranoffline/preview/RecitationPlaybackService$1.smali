.class Lcom/quranoffline/preview/RecitationPlaybackService$1;
.super Landroid/content/BroadcastReceiver;
.source "RecitationPlaybackService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/quranoffline/preview/RecitationPlaybackService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/quranoffline/preview/RecitationPlaybackService;


# direct methods
.method constructor <init>(Lcom/quranoffline/preview/RecitationPlaybackService;)V
    .registers 2
    .param p1, "this$0"    # Lcom/quranoffline/preview/RecitationPlaybackService;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 37
    iput-object p1, p0, Lcom/quranoffline/preview/RecitationPlaybackService$1;->this$0:Lcom/quranoffline/preview/RecitationPlaybackService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5
    .param p1, "c"    # Landroid/content/Context;
    .param p2, "i"    # Landroid/content/Intent;

    .line 38
    const-string v0, "android.media.AUDIO_BECOMING_NOISY"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService$1;->this$0:Lcom/quranoffline/preview/RecitationPlaybackService;

    invoke-virtual {v0}, Lcom/quranoffline/preview/RecitationPlaybackService;->manualPause()V

    :cond_11
    return-void
.end method
