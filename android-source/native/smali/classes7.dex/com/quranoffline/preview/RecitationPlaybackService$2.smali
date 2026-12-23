.class Lcom/quranoffline/preview/RecitationPlaybackService$2;
.super Ljava/lang/Object;
.source "RecitationPlaybackService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/quranoffline/preview/RecitationPlaybackService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/quranoffline/preview/RecitationPlaybackService;


# direct methods
.method constructor <init>(Lcom/quranoffline/preview/RecitationPlaybackService;)V
    .registers 2
    .param p1, "this$0"    # Lcom/quranoffline/preview/RecitationPlaybackService;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 40
    iput-object p1, p0, Lcom/quranoffline/preview/RecitationPlaybackService$2;->this$0:Lcom/quranoffline/preview/RecitationPlaybackService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 40
    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService$2;->this$0:Lcom/quranoffline/preview/RecitationPlaybackService;

    invoke-static {v0}, Lcom/quranoffline/preview/RecitationPlaybackService;->-$$Nest$fgetstarted(Lcom/quranoffline/preview/RecitationPlaybackService;)Z

    move-result v0

    if-eqz v0, :cond_21

    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService$2;->this$0:Lcom/quranoffline/preview/RecitationPlaybackService;

    invoke-static {v0}, Lcom/quranoffline/preview/RecitationPlaybackService;->-$$Nest$fgetshuttingDown(Lcom/quranoffline/preview/RecitationPlaybackService;)Z

    move-result v0

    if-nez v0, :cond_21

    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService$2;->this$0:Lcom/quranoffline/preview/RecitationPlaybackService;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/quranoffline/preview/RecitationPlaybackService;->publish(Z)V

    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService$2;->this$0:Lcom/quranoffline/preview/RecitationPlaybackService;

    invoke-static {v0}, Lcom/quranoffline/preview/RecitationPlaybackService;->-$$Nest$fgetmain(Lcom/quranoffline/preview/RecitationPlaybackService;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x1c2

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_21
    return-void
.end method
