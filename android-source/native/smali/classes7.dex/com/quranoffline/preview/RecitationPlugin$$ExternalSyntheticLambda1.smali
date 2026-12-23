.class public final synthetic Lcom/quranoffline/preview/RecitationPlugin$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:D


# direct methods
.method public synthetic constructor <init>(D)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/quranoffline/preview/RecitationPlugin$$ExternalSyntheticLambda1;->f$0:D

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 4

    .line 0
    iget-wide v0, p0, Lcom/quranoffline/preview/RecitationPlugin$$ExternalSyntheticLambda1;->f$0:D

    check-cast p1, Lcom/quranoffline/preview/RecitationPlaybackService;

    invoke-static {v0, v1, p1}, Lcom/quranoffline/preview/RecitationPlugin;->lambda$seek$4(DLcom/quranoffline/preview/RecitationPlaybackService;)V

    return-void
.end method
