.class public final synthetic Lcom/quranoffline/preview/MushafiTools$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:Lcom/getcapacitor/PluginCall;

.field public final synthetic f$2:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Lcom/getcapacitor/PluginCall;Landroid/app/Activity;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/quranoffline/preview/MushafiTools$$ExternalSyntheticLambda4;->f$0:Ljava/lang/String;

    iput-object p2, p0, Lcom/quranoffline/preview/MushafiTools$$ExternalSyntheticLambda4;->f$1:Lcom/getcapacitor/PluginCall;

    iput-object p3, p0, Lcom/quranoffline/preview/MushafiTools$$ExternalSyntheticLambda4;->f$2:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/quranoffline/preview/MushafiTools$$ExternalSyntheticLambda4;->f$0:Ljava/lang/String;

    iget-object v1, p0, Lcom/quranoffline/preview/MushafiTools$$ExternalSyntheticLambda4;->f$1:Lcom/getcapacitor/PluginCall;

    iget-object v2, p0, Lcom/quranoffline/preview/MushafiTools$$ExternalSyntheticLambda4;->f$2:Landroid/app/Activity;

    invoke-static {v0, v1, v2}, Lcom/quranoffline/preview/MushafiTools;->lambda$4(Ljava/lang/String;Lcom/getcapacitor/PluginCall;Landroid/app/Activity;)V

    return-void
.end method
