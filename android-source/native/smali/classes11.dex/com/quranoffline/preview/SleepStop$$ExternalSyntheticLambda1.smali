.class public final synthetic Lcom/quranoffline/preview/SleepStop$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/quranoffline/preview/SleepStop$$ExternalSyntheticLambda1;->f$0:I

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget v0, p0, Lcom/quranoffline/preview/SleepStop$$ExternalSyntheticLambda1;->f$0:I

    check-cast p1, Lcom/quranoffline/preview/RecitationPlaybackService;

    invoke-static {v0, p1}, Lcom/quranoffline/preview/SleepStop;->lambda$1(ILcom/quranoffline/preview/RecitationPlaybackService;)V

    return-void
.end method
