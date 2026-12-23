.class public final synthetic Lcom/quranoffline/preview/MushafiReaderChrome$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/quranoffline/preview/MushafiReaderChrome;

.field public final synthetic f$1:Landroid/view/Window;


# direct methods
.method public synthetic constructor <init>(Lcom/quranoffline/preview/MushafiReaderChrome;Landroid/view/Window;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/quranoffline/preview/MushafiReaderChrome$$ExternalSyntheticLambda1;->f$0:Lcom/quranoffline/preview/MushafiReaderChrome;

    iput-object p2, p0, Lcom/quranoffline/preview/MushafiReaderChrome$$ExternalSyntheticLambda1;->f$1:Landroid/view/Window;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/quranoffline/preview/MushafiReaderChrome$$ExternalSyntheticLambda1;->f$0:Lcom/quranoffline/preview/MushafiReaderChrome;

    iget-object v1, p0, Lcom/quranoffline/preview/MushafiReaderChrome$$ExternalSyntheticLambda1;->f$1:Landroid/view/Window;

    invoke-virtual {v0, v1}, Lcom/quranoffline/preview/MushafiReaderChrome;->lambda$1$com-quranoffline-preview-MushafiReaderChrome(Landroid/view/Window;)V

    return-void
.end method
