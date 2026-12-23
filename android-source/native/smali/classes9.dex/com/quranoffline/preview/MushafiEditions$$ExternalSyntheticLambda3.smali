.class public final synthetic Lcom/quranoffline/preview/MushafiEditions$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/quranoffline/preview/MushafiEditions;

.field public final synthetic f$1:Ljava/lang/Integer;

.field public final synthetic f$2:Z

.field public final synthetic f$3:Lcom/getcapacitor/PluginCall;


# direct methods
.method public synthetic constructor <init>(Lcom/quranoffline/preview/MushafiEditions;Ljava/lang/Integer;ZLcom/getcapacitor/PluginCall;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/quranoffline/preview/MushafiEditions$$ExternalSyntheticLambda3;->f$0:Lcom/quranoffline/preview/MushafiEditions;

    iput-object p2, p0, Lcom/quranoffline/preview/MushafiEditions$$ExternalSyntheticLambda3;->f$1:Ljava/lang/Integer;

    iput-boolean p3, p0, Lcom/quranoffline/preview/MushafiEditions$$ExternalSyntheticLambda3;->f$2:Z

    iput-object p4, p0, Lcom/quranoffline/preview/MushafiEditions$$ExternalSyntheticLambda3;->f$3:Lcom/getcapacitor/PluginCall;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/quranoffline/preview/MushafiEditions$$ExternalSyntheticLambda3;->f$0:Lcom/quranoffline/preview/MushafiEditions;

    iget-object v1, p0, Lcom/quranoffline/preview/MushafiEditions$$ExternalSyntheticLambda3;->f$1:Ljava/lang/Integer;

    iget-boolean v2, p0, Lcom/quranoffline/preview/MushafiEditions$$ExternalSyntheticLambda3;->f$2:Z

    iget-object v3, p0, Lcom/quranoffline/preview/MushafiEditions$$ExternalSyntheticLambda3;->f$3:Lcom/getcapacitor/PluginCall;

    invoke-virtual {v0, v1, v2, v3}, Lcom/quranoffline/preview/MushafiEditions;->lambda$1$com-quranoffline-preview-MushafiEditions(Ljava/lang/Integer;ZLcom/getcapacitor/PluginCall;)V

    return-void
.end method
