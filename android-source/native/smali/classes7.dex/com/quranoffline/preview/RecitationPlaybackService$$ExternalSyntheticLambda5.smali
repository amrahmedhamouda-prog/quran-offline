.class public final synthetic Lcom/quranoffline/preview/RecitationPlaybackService$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/quranoffline/preview/RecitationPlaybackService;


# direct methods
.method public synthetic constructor <init>(Lcom/quranoffline/preview/RecitationPlaybackService;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/quranoffline/preview/RecitationPlaybackService$$ExternalSyntheticLambda5;->f$0:Lcom/quranoffline/preview/RecitationPlaybackService;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService$$ExternalSyntheticLambda5;->f$0:Lcom/quranoffline/preview/RecitationPlaybackService;

    invoke-virtual {v0}, Lcom/quranoffline/preview/RecitationPlaybackService;->stopPlayback()V

    return-void
.end method
