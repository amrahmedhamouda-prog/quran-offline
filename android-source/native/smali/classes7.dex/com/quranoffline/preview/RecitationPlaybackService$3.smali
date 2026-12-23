.class Lcom/quranoffline/preview/RecitationPlaybackService$3;
.super Landroid/media/session/MediaSession$Callback;
.source "RecitationPlaybackService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/quranoffline/preview/RecitationPlaybackService;->onCreate()V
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

    .line 51
    iput-object p1, p0, Lcom/quranoffline/preview/RecitationPlaybackService$3;->this$0:Lcom/quranoffline/preview/RecitationPlaybackService;

    invoke-direct {p0}, Landroid/media/session/MediaSession$Callback;-><init>()V

    return-void
.end method


# virtual methods
.method public onCustomAction(Ljava/lang/String;Landroid/os/Bundle;)V
    .registers 4

    const-string v0, "mushafi.STOP"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService$3;->this$0:Lcom/quranoffline/preview/RecitationPlaybackService;

    invoke-virtual {v0}, Lcom/quranoffline/preview/RecitationPlaybackService;->stopPlayback()V

    :cond_d
    return-void
.end method

.method public onPause()V
    .registers 2

    .line 53
    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService$3;->this$0:Lcom/quranoffline/preview/RecitationPlaybackService;

    invoke-virtual {v0}, Lcom/quranoffline/preview/RecitationPlaybackService;->manualPause()V

    return-void
.end method

.method public onPlay()V
    .registers 2

    .line 52
    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService$3;->this$0:Lcom/quranoffline/preview/RecitationPlaybackService;

    invoke-virtual {v0}, Lcom/quranoffline/preview/RecitationPlaybackService;->resumePlayback()V

    return-void
.end method

.method public onSeekTo(J)V
    .registers 4
    .param p1, "ms"    # J

    .line 55
    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService$3;->this$0:Lcom/quranoffline/preview/RecitationPlaybackService;

    invoke-virtual {v0, p1, p2}, Lcom/quranoffline/preview/RecitationPlaybackService;->seek(J)V

    return-void
.end method

.method public onSkipToNext()V
    .registers 3

    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService$3;->this$0:Lcom/quranoffline/preview/RecitationPlaybackService;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/quranoffline/preview/RecitationPlaybackService;->explicitSurah(I)V

    return-void
.end method

.method public onSkipToPrevious()V
    .registers 3

    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService$3;->this$0:Lcom/quranoffline/preview/RecitationPlaybackService;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Lcom/quranoffline/preview/RecitationPlaybackService;->explicitSurah(I)V

    return-void
.end method

.method public onStop()V
    .registers 2

    .line 54
    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService$3;->this$0:Lcom/quranoffline/preview/RecitationPlaybackService;

    invoke-virtual {v0}, Lcom/quranoffline/preview/RecitationPlaybackService;->stopPlayback()V

    return-void
.end method
