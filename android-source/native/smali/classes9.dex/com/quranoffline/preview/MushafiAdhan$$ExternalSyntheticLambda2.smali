.class public final synthetic Lcom/quranoffline/preview/MushafiAdhan$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/quranoffline/preview/MushafiAdhan;

.field public final synthetic f$1:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final synthetic f$2:Lcom/quranoffline/preview/AdhanMedia$Source;

.field public final synthetic f$3:Lcom/getcapacitor/PluginCall;


# direct methods
.method public synthetic constructor <init>(Lcom/quranoffline/preview/MushafiAdhan;Ljava/util/concurrent/atomic/AtomicBoolean;Lcom/quranoffline/preview/AdhanMedia$Source;Lcom/getcapacitor/PluginCall;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/quranoffline/preview/MushafiAdhan$$ExternalSyntheticLambda2;->f$0:Lcom/quranoffline/preview/MushafiAdhan;

    iput-object p2, p0, Lcom/quranoffline/preview/MushafiAdhan$$ExternalSyntheticLambda2;->f$1:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p3, p0, Lcom/quranoffline/preview/MushafiAdhan$$ExternalSyntheticLambda2;->f$2:Lcom/quranoffline/preview/AdhanMedia$Source;

    iput-object p4, p0, Lcom/quranoffline/preview/MushafiAdhan$$ExternalSyntheticLambda2;->f$3:Lcom/getcapacitor/PluginCall;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/quranoffline/preview/MushafiAdhan$$ExternalSyntheticLambda2;->f$0:Lcom/quranoffline/preview/MushafiAdhan;

    iget-object v1, p0, Lcom/quranoffline/preview/MushafiAdhan$$ExternalSyntheticLambda2;->f$1:Ljava/util/concurrent/atomic/AtomicBoolean;

    iget-object v2, p0, Lcom/quranoffline/preview/MushafiAdhan$$ExternalSyntheticLambda2;->f$2:Lcom/quranoffline/preview/AdhanMedia$Source;

    iget-object v3, p0, Lcom/quranoffline/preview/MushafiAdhan$$ExternalSyntheticLambda2;->f$3:Lcom/getcapacitor/PluginCall;

    invoke-virtual {v0, v1, v2, v3}, Lcom/quranoffline/preview/MushafiAdhan;->lambda$0$com-quranoffline-preview-MushafiAdhan(Ljava/util/concurrent/atomic/AtomicBoolean;Lcom/quranoffline/preview/AdhanMedia$Source;Lcom/getcapacitor/PluginCall;)V

    return-void
.end method
