.class public final synthetic Lcom/quranoffline/preview/AndroidStartup$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/webkit/ValueCallback;


# instance fields
.field public final synthetic f$0:Lcom/quranoffline/preview/AndroidStartup;


# direct methods
.method public synthetic constructor <init>(Lcom/quranoffline/preview/AndroidStartup;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/quranoffline/preview/AndroidStartup$$ExternalSyntheticLambda2;->f$0:Lcom/quranoffline/preview/AndroidStartup;

    return-void
.end method


# virtual methods
.method public final onReceiveValue(Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/quranoffline/preview/AndroidStartup$$ExternalSyntheticLambda2;->f$0:Lcom/quranoffline/preview/AndroidStartup;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, p1}, Lcom/quranoffline/preview/AndroidStartup;->lambda$4$com-quranoffline-preview-AndroidStartup(Ljava/lang/String;)V

    return-void
.end method
