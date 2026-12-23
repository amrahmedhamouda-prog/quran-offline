.class public final synthetic Lcom/quranoffline/preview/AdhanPlaybackService$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/media/MediaPlayer$OnErrorListener;


# instance fields
.field public final synthetic f$0:Lcom/quranoffline/preview/AdhanPlaybackService;


# direct methods
.method public synthetic constructor <init>(Lcom/quranoffline/preview/AdhanPlaybackService;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/quranoffline/preview/AdhanPlaybackService$$ExternalSyntheticLambda2;->f$0:Lcom/quranoffline/preview/AdhanPlaybackService;

    return-void
.end method


# virtual methods
.method public final onError(Landroid/media/MediaPlayer;II)Z
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/quranoffline/preview/AdhanPlaybackService$$ExternalSyntheticLambda2;->f$0:Lcom/quranoffline/preview/AdhanPlaybackService;

    invoke-virtual {v0, p1, p2, p3}, Lcom/quranoffline/preview/AdhanPlaybackService;->lambda$5$com-quranoffline-preview-AdhanPlaybackService(Landroid/media/MediaPlayer;II)Z

    move-result p1

    return p1
.end method
