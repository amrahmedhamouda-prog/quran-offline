.class public final synthetic Lcom/quranoffline/preview/RecitationPlaybackService$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/quranoffline/preview/RecitationPlaybackService;

.field public final synthetic f$1:Ljava/util/function/Consumer;


# direct methods
.method public synthetic constructor <init>(Lcom/quranoffline/preview/RecitationPlaybackService;Ljava/util/function/Consumer;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/quranoffline/preview/RecitationPlaybackService$$ExternalSyntheticLambda7;->f$0:Lcom/quranoffline/preview/RecitationPlaybackService;

    iput-object p2, p0, Lcom/quranoffline/preview/RecitationPlaybackService$$ExternalSyntheticLambda7;->f$1:Ljava/util/function/Consumer;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService$$ExternalSyntheticLambda7;->f$0:Lcom/quranoffline/preview/RecitationPlaybackService;

    iget-object v1, p0, Lcom/quranoffline/preview/RecitationPlaybackService$$ExternalSyntheticLambda7;->f$1:Ljava/util/function/Consumer;

    invoke-static {v0, v1}, Lcom/quranoffline/preview/RecitationPlaybackService;->lambda$perform$0(Lcom/quranoffline/preview/RecitationPlaybackService;Ljava/util/function/Consumer;)V

    return-void
.end method
