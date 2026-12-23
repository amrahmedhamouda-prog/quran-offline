.class public final synthetic Lcom/quranoffline/preview/RecitationPlaybackService$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/media/MediaPlayer;


# direct methods
.method public synthetic constructor <init>(Landroid/media/MediaPlayer;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/quranoffline/preview/RecitationPlaybackService$$ExternalSyntheticLambda8;->f$0:Landroid/media/MediaPlayer;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService$$ExternalSyntheticLambda8;->f$0:Landroid/media/MediaPlayer;

    invoke-static {v0}, Lcom/quranoffline/preview/RecitationPlaybackService;->lambda$disposePlayer$7(Landroid/media/MediaPlayer;)V

    return-void
.end method
