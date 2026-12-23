.class Lcom/quranoffline/preview/RecitationPlaybackService$5;
.super Ljava/lang/Object;
.source "RecitationPlaybackService.java"

# interfaces
.implements Landroid/media/AudioManager$OnAudioFocusChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/quranoffline/preview/RecitationPlaybackService;->requestFocus()V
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

    .line 118
    iput-object p1, p0, Lcom/quranoffline/preview/RecitationPlaybackService$5;->this$0:Lcom/quranoffline/preview/RecitationPlaybackService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAudioFocusChange(I)V
    .registers 3
    .param p1, "change"    # I

    .line 119
    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService$5;->this$0:Lcom/quranoffline/preview/RecitationPlaybackService;

    invoke-static {v0}, Lcom/quranoffline/preview/RecitationPlaybackService;->-$$Nest$fgetfocusEvents(Lcom/quranoffline/preview/RecitationPlaybackService;)Landroid/media/AudioManager$OnAudioFocusChangeListener;

    move-result-object v0

    if-eq p0, v0, :cond_9

    return-void

    :cond_9
    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService$5;->this$0:Lcom/quranoffline/preview/RecitationPlaybackService;

    invoke-static {v0, p1}, Lcom/quranoffline/preview/RecitationPlaybackService;->-$$Nest$mhandleFocus(Lcom/quranoffline/preview/RecitationPlaybackService;I)V

    return-void
.end method
