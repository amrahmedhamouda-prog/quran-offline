.class public final synthetic Lcom/quranoffline/preview/MushafiTools$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/quranoffline/preview/MushafiTools;

.field public final synthetic f$1:Lcom/getcapacitor/PluginCall;

.field public final synthetic f$2:Lcom/quranoffline/preview/MushafiTools$Operation;

.field public final synthetic f$3:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Lcom/quranoffline/preview/MushafiTools;Lcom/getcapacitor/PluginCall;Lcom/quranoffline/preview/MushafiTools$Operation;Landroid/content/Context;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/quranoffline/preview/MushafiTools$$ExternalSyntheticLambda2;->f$0:Lcom/quranoffline/preview/MushafiTools;

    iput-object p2, p0, Lcom/quranoffline/preview/MushafiTools$$ExternalSyntheticLambda2;->f$1:Lcom/getcapacitor/PluginCall;

    iput-object p3, p0, Lcom/quranoffline/preview/MushafiTools$$ExternalSyntheticLambda2;->f$2:Lcom/quranoffline/preview/MushafiTools$Operation;

    iput-object p4, p0, Lcom/quranoffline/preview/MushafiTools$$ExternalSyntheticLambda2;->f$3:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/quranoffline/preview/MushafiTools$$ExternalSyntheticLambda2;->f$0:Lcom/quranoffline/preview/MushafiTools;

    iget-object v1, p0, Lcom/quranoffline/preview/MushafiTools$$ExternalSyntheticLambda2;->f$1:Lcom/getcapacitor/PluginCall;

    iget-object v2, p0, Lcom/quranoffline/preview/MushafiTools$$ExternalSyntheticLambda2;->f$2:Lcom/quranoffline/preview/MushafiTools$Operation;

    iget-object v3, p0, Lcom/quranoffline/preview/MushafiTools$$ExternalSyntheticLambda2;->f$3:Landroid/content/Context;

    invoke-virtual {v0, v1, v2, v3}, Lcom/quranoffline/preview/MushafiTools;->lambda$0$com-quranoffline-preview-MushafiTools(Lcom/getcapacitor/PluginCall;Lcom/quranoffline/preview/MushafiTools$Operation;Landroid/content/Context;)V

    return-void
.end method
