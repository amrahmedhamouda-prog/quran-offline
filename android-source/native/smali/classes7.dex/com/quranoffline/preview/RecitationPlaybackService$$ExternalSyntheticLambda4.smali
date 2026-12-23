.class public final synthetic Lcom/quranoffline/preview/RecitationPlaybackService$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/quranoffline/preview/RecitationPlaybackService;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Lcom/quranoffline/preview/RecitationRangeFile;

.field public final synthetic f$3:Landroid/media/MediaPlayer;

.field public final synthetic f$4:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/quranoffline/preview/RecitationPlaybackService;ZLcom/quranoffline/preview/RecitationRangeFile;Landroid/media/MediaPlayer;Ljava/lang/String;)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/quranoffline/preview/RecitationPlaybackService$$ExternalSyntheticLambda4;->f$0:Lcom/quranoffline/preview/RecitationPlaybackService;

    iput-boolean p2, p0, Lcom/quranoffline/preview/RecitationPlaybackService$$ExternalSyntheticLambda4;->f$1:Z

    iput-object p3, p0, Lcom/quranoffline/preview/RecitationPlaybackService$$ExternalSyntheticLambda4;->f$2:Lcom/quranoffline/preview/RecitationRangeFile;

    iput-object p4, p0, Lcom/quranoffline/preview/RecitationPlaybackService$$ExternalSyntheticLambda4;->f$3:Landroid/media/MediaPlayer;

    iput-object p5, p0, Lcom/quranoffline/preview/RecitationPlaybackService$$ExternalSyntheticLambda4;->f$4:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    .line 0
    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService$$ExternalSyntheticLambda4;->f$0:Lcom/quranoffline/preview/RecitationPlaybackService;

    iget-boolean v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService$$ExternalSyntheticLambda4;->f$1:Z

    iget-object v2, p0, Lcom/quranoffline/preview/RecitationPlaybackService$$ExternalSyntheticLambda4;->f$2:Lcom/quranoffline/preview/RecitationRangeFile;

    iget-object v3, p0, Lcom/quranoffline/preview/RecitationPlaybackService$$ExternalSyntheticLambda4;->f$3:Landroid/media/MediaPlayer;

    iget-object v4, p0, Lcom/quranoffline/preview/RecitationPlaybackService$$ExternalSyntheticLambda4;->f$4:Ljava/lang/String;

    invoke-static {v0, v1, v2, v3, v4}, Lcom/quranoffline/preview/RecitationPlaybackService;->$r8$lambda$ZyqcFX_8JpyMjoYGQgVdcDEq8BM(Lcom/quranoffline/preview/RecitationPlaybackService;ZLcom/quranoffline/preview/RecitationRangeFile;Landroid/media/MediaPlayer;Ljava/lang/String;)V

    return-void
.end method
