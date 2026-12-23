.class public final synthetic Lcom/quranoffline/preview/RecitationPlugin$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/quranoffline/preview/RecitationPlugin;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:J


# direct methods
.method public synthetic constructor <init>(Lcom/quranoffline/preview/RecitationPlugin;Ljava/lang/String;J)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/quranoffline/preview/RecitationPlugin$$ExternalSyntheticLambda4;->f$0:Lcom/quranoffline/preview/RecitationPlugin;

    iput-object p2, p0, Lcom/quranoffline/preview/RecitationPlugin$$ExternalSyntheticLambda4;->f$1:Ljava/lang/String;

    iput-wide p3, p0, Lcom/quranoffline/preview/RecitationPlugin$$ExternalSyntheticLambda4;->f$2:J

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlugin$$ExternalSyntheticLambda4;->f$0:Lcom/quranoffline/preview/RecitationPlugin;

    iget-object v1, p0, Lcom/quranoffline/preview/RecitationPlugin$$ExternalSyntheticLambda4;->f$1:Ljava/lang/String;

    iget-wide v2, p0, Lcom/quranoffline/preview/RecitationPlugin$$ExternalSyntheticLambda4;->f$2:J

    invoke-static {v0, v1, v2, v3}, Lcom/quranoffline/preview/RecitationPlugin;->lambda$rangeRequested$0(Lcom/quranoffline/preview/RecitationPlugin;Ljava/lang/String;J)V

    return-void
.end method
