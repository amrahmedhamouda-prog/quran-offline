.class public final synthetic Lcom/quranoffline/preview/NativeRecitationQueue$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/quranoffline/preview/RecitationPlaybackService;

.field public final synthetic f$1:Lcom/getcapacitor/PluginCall;


# direct methods
.method public synthetic constructor <init>(Lcom/quranoffline/preview/RecitationPlaybackService;Lcom/getcapacitor/PluginCall;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/quranoffline/preview/NativeRecitationQueue$$ExternalSyntheticLambda0;->f$0:Lcom/quranoffline/preview/RecitationPlaybackService;

    iput-object p2, p0, Lcom/quranoffline/preview/NativeRecitationQueue$$ExternalSyntheticLambda0;->f$1:Lcom/getcapacitor/PluginCall;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/quranoffline/preview/NativeRecitationQueue$$ExternalSyntheticLambda0;->f$0:Lcom/quranoffline/preview/RecitationPlaybackService;

    iget-object v1, p0, Lcom/quranoffline/preview/NativeRecitationQueue$$ExternalSyntheticLambda0;->f$1:Lcom/getcapacitor/PluginCall;

    invoke-static {v0, v1}, Lcom/quranoffline/preview/NativeRecitationQueue;->lambda$0(Lcom/quranoffline/preview/RecitationPlaybackService;Lcom/getcapacitor/PluginCall;)V

    return-void
.end method
