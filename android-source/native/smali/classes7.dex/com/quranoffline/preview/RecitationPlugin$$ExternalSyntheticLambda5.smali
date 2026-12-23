.class public final synthetic Lcom/quranoffline/preview/RecitationPlugin$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Landroid/content/Intent;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Intent;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/quranoffline/preview/RecitationPlugin$$ExternalSyntheticLambda5;->f$0:Landroid/content/Intent;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlugin$$ExternalSyntheticLambda5;->f$0:Landroid/content/Intent;

    check-cast p1, Lcom/quranoffline/preview/RecitationPlaybackService;

    invoke-static {v0, p1}, Lcom/quranoffline/preview/RecitationPlugin;->lambda$start$3(Landroid/content/Intent;Lcom/quranoffline/preview/RecitationPlaybackService;)V

    return-void
.end method
