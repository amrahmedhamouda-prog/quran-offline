.class public final synthetic Lcom/quranoffline/preview/AdhanPlaybackService$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;


# instance fields
.field public final synthetic f$0:Lcom/quranoffline/preview/AdhanPlaybackService;


# direct methods
.method public synthetic constructor <init>(Lcom/quranoffline/preview/AdhanPlaybackService;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/quranoffline/preview/AdhanPlaybackService$$ExternalSyntheticLambda1;->f$0:Lcom/quranoffline/preview/AdhanPlaybackService;

    return-void
.end method


# virtual methods
.method public final onCompletion(Landroid/media/MediaPlayer;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/quranoffline/preview/AdhanPlaybackService$$ExternalSyntheticLambda1;->f$0:Lcom/quranoffline/preview/AdhanPlaybackService;

    invoke-virtual {v0, p1}, Lcom/quranoffline/preview/AdhanPlaybackService;->lambda$4$com-quranoffline-preview-AdhanPlaybackService(Landroid/media/MediaPlayer;)V

    return-void
.end method
