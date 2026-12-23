.class public final synthetic Lcom/quranoffline/preview/MushafiReaderChrome$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/quranoffline/preview/MushafiReaderChrome;

.field public final synthetic f$1:Landroid/app/Activity;

.field public final synthetic f$2:I

.field public final synthetic f$3:I

.field public final synthetic f$4:Lcom/getcapacitor/PluginCall;


# direct methods
.method public synthetic constructor <init>(Lcom/quranoffline/preview/MushafiReaderChrome;Landroid/app/Activity;IILcom/getcapacitor/PluginCall;)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/quranoffline/preview/MushafiReaderChrome$$ExternalSyntheticLambda0;->f$0:Lcom/quranoffline/preview/MushafiReaderChrome;

    iput-object p2, p0, Lcom/quranoffline/preview/MushafiReaderChrome$$ExternalSyntheticLambda0;->f$1:Landroid/app/Activity;

    iput p3, p0, Lcom/quranoffline/preview/MushafiReaderChrome$$ExternalSyntheticLambda0;->f$2:I

    iput p4, p0, Lcom/quranoffline/preview/MushafiReaderChrome$$ExternalSyntheticLambda0;->f$3:I

    iput-object p5, p0, Lcom/quranoffline/preview/MushafiReaderChrome$$ExternalSyntheticLambda0;->f$4:Lcom/getcapacitor/PluginCall;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    .line 0
    iget-object v0, p0, Lcom/quranoffline/preview/MushafiReaderChrome$$ExternalSyntheticLambda0;->f$0:Lcom/quranoffline/preview/MushafiReaderChrome;

    iget-object v1, p0, Lcom/quranoffline/preview/MushafiReaderChrome$$ExternalSyntheticLambda0;->f$1:Landroid/app/Activity;

    iget v2, p0, Lcom/quranoffline/preview/MushafiReaderChrome$$ExternalSyntheticLambda0;->f$2:I

    iget v3, p0, Lcom/quranoffline/preview/MushafiReaderChrome$$ExternalSyntheticLambda0;->f$3:I

    iget-object v4, p0, Lcom/quranoffline/preview/MushafiReaderChrome$$ExternalSyntheticLambda0;->f$4:Lcom/getcapacitor/PluginCall;

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/quranoffline/preview/MushafiReaderChrome;->lambda$0$com-quranoffline-preview-MushafiReaderChrome(Landroid/app/Activity;IILcom/getcapacitor/PluginCall;)V

    return-void
.end method
