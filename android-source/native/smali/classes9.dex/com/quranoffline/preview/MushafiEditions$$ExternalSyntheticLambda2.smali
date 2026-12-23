.class public final synthetic Lcom/quranoffline/preview/MushafiEditions$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/quranoffline/preview/MushafiEditions;

.field public final synthetic f$1:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final synthetic f$2:Lcom/getcapacitor/PluginCall;


# direct methods
.method public synthetic constructor <init>(Lcom/quranoffline/preview/MushafiEditions;Ljava/util/concurrent/atomic/AtomicBoolean;Lcom/getcapacitor/PluginCall;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/quranoffline/preview/MushafiEditions$$ExternalSyntheticLambda2;->f$0:Lcom/quranoffline/preview/MushafiEditions;

    iput-object p2, p0, Lcom/quranoffline/preview/MushafiEditions$$ExternalSyntheticLambda2;->f$1:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p3, p0, Lcom/quranoffline/preview/MushafiEditions$$ExternalSyntheticLambda2;->f$2:Lcom/getcapacitor/PluginCall;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/quranoffline/preview/MushafiEditions$$ExternalSyntheticLambda2;->f$0:Lcom/quranoffline/preview/MushafiEditions;

    iget-object v1, p0, Lcom/quranoffline/preview/MushafiEditions$$ExternalSyntheticLambda2;->f$1:Ljava/util/concurrent/atomic/AtomicBoolean;

    iget-object v2, p0, Lcom/quranoffline/preview/MushafiEditions$$ExternalSyntheticLambda2;->f$2:Lcom/getcapacitor/PluginCall;

    invoke-virtual {v0, v1, v2}, Lcom/quranoffline/preview/MushafiEditions;->lambda$0$com-quranoffline-preview-MushafiEditions(Ljava/util/concurrent/atomic/AtomicBoolean;Lcom/getcapacitor/PluginCall;)V

    return-void
.end method
