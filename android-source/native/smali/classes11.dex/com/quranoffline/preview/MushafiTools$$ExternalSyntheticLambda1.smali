.class public final synthetic Lcom/quranoffline/preview/MushafiTools$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/quranoffline/preview/MushafiTools$Operation;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run(Landroid/content/Context;)Lcom/getcapacitor/JSObject;
    .registers 2

    .line 0
    invoke-static {p1}, Lcom/quranoffline/preview/SleepStop;->cancel(Landroid/content/Context;)Lcom/getcapacitor/JSObject;

    move-result-object p1

    return-object p1
.end method
