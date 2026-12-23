.class Lcom/quranoffline/preview/AndroidStartup$1;
.super Landroid/webkit/WebView$VisualStateCallback;
.source "AndroidStartup.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/quranoffline/preview/AndroidStartup;->waitForDraw()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/quranoffline/preview/AndroidStartup;


# direct methods
.method constructor <init>(Lcom/quranoffline/preview/AndroidStartup;)V
    .registers 2

    .line 68
    iput-object p1, p0, Lcom/quranoffline/preview/AndroidStartup$1;->this$0:Lcom/quranoffline/preview/AndroidStartup;

    invoke-direct {p0}, Landroid/webkit/WebView$VisualStateCallback;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$0$com-quranoffline-preview-AndroidStartup$1()V
    .registers 3

    .line 73
    iget-object v0, p0, Lcom/quranoffline/preview/AndroidStartup$1;->this$0:Lcom/quranoffline/preview/AndroidStartup;

    # getter for: Lcom/quranoffline/preview/AndroidStartup;->done:Z
    invoke-static {v0}, Lcom/quranoffline/preview/AndroidStartup;->access$0(Lcom/quranoffline/preview/AndroidStartup;)Z

    move-result v0

    if-nez v0, :cond_17

    iget-object v0, p0, Lcom/quranoffline/preview/AndroidStartup$1;->this$0:Lcom/quranoffline/preview/AndroidStartup;

    # getter for: Lcom/quranoffline/preview/AndroidStartup;->web:Landroid/webkit/WebView;
    invoke-static {v0}, Lcom/quranoffline/preview/AndroidStartup;->access$1(Lcom/quranoffline/preview/AndroidStartup;)Landroid/webkit/WebView;

    move-result-object v0

    iget-object v1, p0, Lcom/quranoffline/preview/AndroidStartup$1;->this$0:Lcom/quranoffline/preview/AndroidStartup;

    # getter for: Lcom/quranoffline/preview/AndroidStartup;->timeout:Ljava/lang/Runnable;
    invoke-static {v1}, Lcom/quranoffline/preview/AndroidStartup;->access$2(Lcom/quranoffline/preview/AndroidStartup;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->postOnAnimation(Ljava/lang/Runnable;)V

    :cond_17
    return-void
.end method

.method public onComplete(J)V
    .registers 3

    .line 70
    iget-object p1, p0, Lcom/quranoffline/preview/AndroidStartup$1;->this$0:Lcom/quranoffline/preview/AndroidStartup;

    # getter for: Lcom/quranoffline/preview/AndroidStartup;->done:Z
    invoke-static {p1}, Lcom/quranoffline/preview/AndroidStartup;->access$0(Lcom/quranoffline/preview/AndroidStartup;)Z

    move-result p1

    if-eqz p1, :cond_9

    return-void

    .line 72
    :cond_9
    iget-object p1, p0, Lcom/quranoffline/preview/AndroidStartup$1;->this$0:Lcom/quranoffline/preview/AndroidStartup;

    # getter for: Lcom/quranoffline/preview/AndroidStartup;->web:Landroid/webkit/WebView;
    invoke-static {p1}, Lcom/quranoffline/preview/AndroidStartup;->access$1(Lcom/quranoffline/preview/AndroidStartup;)Landroid/webkit/WebView;

    move-result-object p1

    invoke-virtual {p1}, Landroid/webkit/WebView;->invalidate()V

    .line 73
    iget-object p1, p0, Lcom/quranoffline/preview/AndroidStartup$1;->this$0:Lcom/quranoffline/preview/AndroidStartup;

    # getter for: Lcom/quranoffline/preview/AndroidStartup;->web:Landroid/webkit/WebView;
    invoke-static {p1}, Lcom/quranoffline/preview/AndroidStartup;->access$1(Lcom/quranoffline/preview/AndroidStartup;)Landroid/webkit/WebView;

    move-result-object p1

    new-instance p2, Lcom/quranoffline/preview/AndroidStartup$1$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Lcom/quranoffline/preview/AndroidStartup$1$$ExternalSyntheticLambda0;-><init>(Lcom/quranoffline/preview/AndroidStartup$1;)V

    invoke-virtual {p1, p2}, Landroid/webkit/WebView;->postOnAnimation(Ljava/lang/Runnable;)V

    return-void
.end method
