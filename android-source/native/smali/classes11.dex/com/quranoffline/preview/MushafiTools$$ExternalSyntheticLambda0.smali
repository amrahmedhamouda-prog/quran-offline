.class public final synthetic Lcom/quranoffline/preview/MushafiTools$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;

.field public final synthetic f$1:Landroid/net/Uri;

.field public final synthetic f$2:Lcom/getcapacitor/PluginCall;

.field public final synthetic f$3:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Landroid/net/Uri;Lcom/getcapacitor/PluginCall;Ljava/io/File;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/quranoffline/preview/MushafiTools$$ExternalSyntheticLambda0;->f$0:Landroid/app/Activity;

    iput-object p2, p0, Lcom/quranoffline/preview/MushafiTools$$ExternalSyntheticLambda0;->f$1:Landroid/net/Uri;

    iput-object p3, p0, Lcom/quranoffline/preview/MushafiTools$$ExternalSyntheticLambda0;->f$2:Lcom/getcapacitor/PluginCall;

    iput-object p4, p0, Lcom/quranoffline/preview/MushafiTools$$ExternalSyntheticLambda0;->f$3:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/quranoffline/preview/MushafiTools$$ExternalSyntheticLambda0;->f$0:Landroid/app/Activity;

    iget-object v1, p0, Lcom/quranoffline/preview/MushafiTools$$ExternalSyntheticLambda0;->f$1:Landroid/net/Uri;

    iget-object v2, p0, Lcom/quranoffline/preview/MushafiTools$$ExternalSyntheticLambda0;->f$2:Lcom/getcapacitor/PluginCall;

    iget-object v3, p0, Lcom/quranoffline/preview/MushafiTools$$ExternalSyntheticLambda0;->f$3:Ljava/io/File;

    invoke-static {v0, v1, v2, v3}, Lcom/quranoffline/preview/MushafiTools;->lambda$5(Landroid/app/Activity;Landroid/net/Uri;Lcom/getcapacitor/PluginCall;Ljava/io/File;)V

    return-void
.end method
