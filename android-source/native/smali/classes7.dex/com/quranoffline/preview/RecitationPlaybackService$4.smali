.class Lcom/quranoffline/preview/RecitationPlaybackService$4;
.super Landroid/media/MediaDataSource;
.source "RecitationPlaybackService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/quranoffline/preview/RecitationPlaybackService;->playTrack(Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ranges:Lcom/quranoffline/preview/RecitationRangeFile;


# direct methods
.method constructor <init>(Lcom/quranoffline/preview/RecitationPlaybackService;Lcom/quranoffline/preview/RecitationRangeFile;)V
    .registers 3
    .param p1, "this$0"    # Lcom/quranoffline/preview/RecitationPlaybackService;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 98
    iput-object p2, p0, Lcom/quranoffline/preview/RecitationPlaybackService$4;->val$ranges:Lcom/quranoffline/preview/RecitationRangeFile;

    invoke-direct {p0}, Landroid/media/MediaDataSource;-><init>()V

    return-void
.end method


# virtual methods
.method public close()V
    .registers 2

    .line 101
    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService$4;->val$ranges:Lcom/quranoffline/preview/RecitationRangeFile;

    invoke-virtual {v0}, Lcom/quranoffline/preview/RecitationRangeFile;->close()V

    return-void
.end method

.method public getSize()J
    .registers 3

    .line 100
    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService$4;->val$ranges:Lcom/quranoffline/preview/RecitationRangeFile;

    iget-wide v0, v0, Lcom/quranoffline/preview/RecitationRangeFile;->length:J

    return-wide v0
.end method

.method public readAt(J[BII)I
    .registers 12
    .param p1, "pos"    # J
    .param p3, "into"    # [B
    .param p4, "offset"    # I
    .param p5, "size"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 99
    iget-object v0, p0, Lcom/quranoffline/preview/RecitationPlaybackService$4;->val$ranges:Lcom/quranoffline/preview/RecitationRangeFile;

    move-wide v1, p1

    move-object v3, p3

    move v4, p4

    move v5, p5

    .end local p1    # "pos":J
    .end local p3    # "into":[B
    .end local p4    # "offset":I
    .end local p5    # "size":I
    .local v1, "pos":J
    .local v3, "into":[B
    .local v4, "offset":I
    .local v5, "size":I
    invoke-virtual/range {v0 .. v5}, Lcom/quranoffline/preview/RecitationRangeFile;->read(J[BII)I

    move-result p1

    return p1
.end method
