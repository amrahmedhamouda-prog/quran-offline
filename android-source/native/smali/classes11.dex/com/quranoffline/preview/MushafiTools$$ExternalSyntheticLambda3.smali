.class public final synthetic Lcom/quranoffline/preview/MushafiTools$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/quranoffline/preview/MushafiTools$Operation;


# instance fields
.field public final synthetic f$0:Lcom/getcapacitor/PluginCall;


# direct methods
.method public synthetic constructor <init>(Lcom/getcapacitor/PluginCall;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/quranoffline/preview/MushafiTools$$ExternalSyntheticLambda3;->f$0:Lcom/getcapacitor/PluginCall;

    return-void
.end method


# virtual methods
.method public final run(Landroid/content/Context;)Lcom/getcapacitor/JSObject;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/quranoffline/preview/MushafiTools$$ExternalSyntheticLambda3;->f$0:Lcom/getcapacitor/PluginCall;

    invoke-static {v0, p1}, Lcom/quranoffline/preview/MushafiTools;->lambda$2(Lcom/getcapacitor/PluginCall;Landroid/content/Context;)Lcom/getcapacitor/JSObject;

    move-result-object p1

    return-object p1
.end method
