.class public final synthetic Lcom/quranoffline/preview/MushafiAdhan$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/quranoffline/preview/MushafiAdhan;

.field public final synthetic f$1:Lcom/getcapacitor/PluginCall;


# direct methods
.method public synthetic constructor <init>(Lcom/quranoffline/preview/MushafiAdhan;Lcom/getcapacitor/PluginCall;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/quranoffline/preview/MushafiAdhan$$ExternalSyntheticLambda1;->f$0:Lcom/quranoffline/preview/MushafiAdhan;

    iput-object p2, p0, Lcom/quranoffline/preview/MushafiAdhan$$ExternalSyntheticLambda1;->f$1:Lcom/getcapacitor/PluginCall;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/quranoffline/preview/MushafiAdhan$$ExternalSyntheticLambda1;->f$0:Lcom/quranoffline/preview/MushafiAdhan;

    iget-object v1, p0, Lcom/quranoffline/preview/MushafiAdhan$$ExternalSyntheticLambda1;->f$1:Lcom/getcapacitor/PluginCall;

    invoke-virtual {v0, v1}, Lcom/quranoffline/preview/MushafiAdhan;->lambda$1$com-quranoffline-preview-MushafiAdhan(Lcom/getcapacitor/PluginCall;)V

    return-void
.end method
