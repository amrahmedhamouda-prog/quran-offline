.class final Lcom/quranoffline/preview/RecitationRangeFile;
.super Ljava/lang/Object;
.source "RecitationRangeFile.java"

# interfaces
.implements Ljava/io/Closeable;


# static fields
.field static final BLOCK:I = 0x40000

.field static final LIMIT:J = 0x15e00000L

.field private static cleanupDone:Z


# instance fields
.field private closed:Z

.field private final disk:Ljava/io/RandomAccessFile;

.field private final file:Ljava/io/File;

.field final id:Ljava/lang/String;

.field final length:J

.field private final onClose:Ljava/lang/Runnable;

.field private final present:Ljava/util/BitSet;

.field private sealed:Z


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/io/File;JLjava/util/function/LongConsumer;Ljava/lang/Runnable;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    new-instance p5, Ljava/util/BitSet;

    invoke-direct {p5}, Ljava/util/BitSet;-><init>()V

    iput-object p5, p0, Lcom/quranoffline/preview/RecitationRangeFile;->present:Ljava/util/BitSet;

    const-wide/16 v0, 0xfa

    cmp-long p5, p3, v0

    if-ltz p5, :cond_29

    const-wide/32 v0, 0x15e00000

    cmp-long p5, p3, v0

    if-gtz p5, :cond_29

    .line 30
    iput-object p2, p0, Lcom/quranoffline/preview/RecitationRangeFile;->file:Ljava/io/File;

    .line 31
    iput-object p1, p0, Lcom/quranoffline/preview/RecitationRangeFile;->id:Ljava/lang/String;

    .line 32
    iput-wide p3, p0, Lcom/quranoffline/preview/RecitationRangeFile;->length:J

    .line 33
    iput-object p6, p0, Lcom/quranoffline/preview/RecitationRangeFile;->onClose:Ljava/lang/Runnable;

    .line 34
    new-instance p1, Ljava/io/RandomAccessFile;

    const-string p3, "rw"

    invoke-direct {p1, p2, p3}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/quranoffline/preview/RecitationRangeFile;->disk:Ljava/io/RandomAccessFile;

    return-void

    .line 28
    :cond_29
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Invalid offline recording size"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static declared-synchronized clearAbandonedCopies(Ljava/io/File;)V
    .registers 7

    const-class v0, Lcom/quranoffline/preview/RecitationRangeFile;

    monitor-enter v0

    .line 39
    :try_start_3
    sget-boolean v1, Lcom/quranoffline/preview/RecitationRangeFile;->cleanupDone:Z
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_34

    if-eqz v1, :cond_9

    monitor-exit v0

    return-void

    :cond_9
    const/4 v1, 0x1

    .line 40
    :try_start_a
    sput-boolean v1, Lcom/quranoffline/preview/RecitationRangeFile;->cleanupDone:Z

    .line 41
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0
    :try_end_10
    .catchall {:try_start_a .. :try_end_10} :catchall_34

    if-nez p0, :cond_14

    .line 42
    monitor-exit v0

    return-void

    .line 43
    :cond_14
    :try_start_14
    array-length v1, p0
    :try_end_15
    .catchall {:try_start_14 .. :try_end_15} :catchall_34

    const/4 v2, 0x0

    :goto_16
    if-lt v2, v1, :cond_1a

    .line 47
    monitor-exit v0

    return-void

    .line 43
    :cond_1a
    :try_start_1a
    aget-object v3, p0, v2

    .line 44
    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    .line 45
    const-string v5, "recitation-range-[0-9]+\\.tmp"

    invoke-virtual {v4, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_31

    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_31

    invoke-virtual {v3}, Ljava/io/File;->delete()Z
    :try_end_31
    .catchall {:try_start_1a .. :try_end_31} :catchall_34

    :cond_31
    add-int/lit8 v2, v2, 0x1

    goto :goto_16

    :catchall_34
    move-exception p0

    monitor-exit v0

    throw p0
.end method


# virtual methods
.method public close()V
    .registers 2

    .line 104
    monitor-enter p0

    .line 105
    :try_start_1
    iget-boolean v0, p0, Lcom/quranoffline/preview/RecitationRangeFile;->closed:Z

    if-eqz v0, :cond_7

    .line 106
    monitor-exit p0

    return-void

    :cond_7
    const/4 v0, 0x1

    .line 108
    iput-boolean v0, p0, Lcom/quranoffline/preview/RecitationRangeFile;->closed:Z
    :try_end_a
    .catchall {:try_start_1 .. :try_end_a} :catchall_1b

    .line 110
    :try_start_a
    iget-object v0, p0, Lcom/quranoffline/preview/RecitationRangeFile;->disk:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V
    :try_end_f
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_f} :catch_f
    .catchall {:try_start_a .. :try_end_f} :catchall_1b

    .line 113
    :catch_f
    :try_start_f
    iget-object v0, p0, Lcom/quranoffline/preview/RecitationRangeFile;->file:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 114
    iget-object v0, p0, Lcom/quranoffline/preview/RecitationRangeFile;->onClose:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 104
    monitor-exit p0

    return-void

    :catchall_1b
    move-exception v0

    monitor-exit p0
    :try_end_1d
    .catchall {:try_start_f .. :try_end_1d} :catchall_1b

    throw v0
.end method

.method openForPlayback(Landroid/media/MediaPlayer;)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 58
    monitor-enter p0

    .line 59
    :try_start_1
    invoke-virtual {p0}, Lcom/quranoffline/preview/RecitationRangeFile;->readyForPlayback()Z

    move-result v0

    if-eqz v0, :cond_43

    iget-object v0, p0, Lcom/quranoffline/preview/RecitationRangeFile;->disk:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/quranoffline/preview/RecitationRangeFile;->length:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_43

    .line 62
    new-instance v0, Ljava/io/FileInputStream;

    iget-object v1, p0, Lcom/quranoffline/preview/RecitationRangeFile;->file:Ljava/io/File;

    invoke-direct {v0, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/4 v1, 0x1

    .line 63
    iput-boolean v1, p0, Lcom/quranoffline/preview/RecitationRangeFile;->sealed:Z

    .line 58
    monitor-exit p0
    :try_end_1e
    .catchall {:try_start_1 .. :try_end_1e} :catchall_4b

    .line 67
    :try_start_1e
    invoke-virtual {v0}, Ljava/io/FileInputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v3

    iget-wide v6, p0, Lcom/quranoffline/preview/RecitationRangeFile;->length:J

    const-wide/16 v4, 0x0

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/media/MediaPlayer;->setDataSource(Ljava/io/FileDescriptor;JJ)V
    :try_end_2a
    .catchall {:try_start_1e .. :try_end_2a} :catchall_31

    .line 68
    :try_start_2a
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_2d
    .catchall {:try_start_2a .. :try_end_2d} :catchall_2e

    return-void

    :catchall_2e
    move-exception p1

    const/4 v0, 0x0

    goto :goto_3a

    :catchall_31
    move-exception p1

    :try_start_32
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    throw p1
    :try_end_36
    .catchall {:try_start_32 .. :try_end_36} :catchall_36

    :catchall_36
    move-exception v0

    move-object v8, v0

    move-object v0, p1

    move-object p1, v8

    :goto_3a
    if-eqz v0, :cond_42

    if-eq v0, p1, :cond_41

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_41
    move-object p1, v0

    :cond_42
    throw p1

    .line 60
    :cond_43
    :try_start_43
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Offline recitation file is incomplete"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :catchall_4b
    move-exception p1

    .line 58
    monitor-exit p0
    :try_end_4d
    .catchall {:try_start_43 .. :try_end_4d} :catchall_4b

    throw p1
.end method

.method declared-synchronized read(J[BII)I
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-ltz v0, :cond_40

    if-ltz p4, :cond_40

    if-ltz p5, :cond_40

    .line 88
    :try_start_b
    array-length v0, p3

    sub-int/2addr v0, p5

    if-gt p4, v0, :cond_40

    .line 91
    iget-boolean v0, p0, Lcom/quranoffline/preview/RecitationRangeFile;->closed:Z

    if-nez v0, :cond_38

    iget-boolean v0, p0, Lcom/quranoffline/preview/RecitationRangeFile;->sealed:Z
    :try_end_15
    .catchall {:try_start_b .. :try_end_15} :catchall_48

    if-eqz v0, :cond_38

    if-nez p5, :cond_1c

    .line 92
    monitor-exit p0

    const/4 p1, 0x0

    return p1

    .line 93
    :cond_1c
    :try_start_1c
    iget-wide v0, p0, Lcom/quranoffline/preview/RecitationRangeFile;->length:J
    :try_end_1e
    .catchall {:try_start_1c .. :try_end_1e} :catchall_48

    cmp-long v2, p1, v0

    if-ltz v2, :cond_25

    monitor-exit p0

    const/4 p1, -0x1

    return p1

    :cond_25
    int-to-long v2, p5

    sub-long/2addr v0, p1

    .line 94
    :try_start_27
    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int p5, v0

    .line 95
    iget-object v0, p0, Lcom/quranoffline/preview/RecitationRangeFile;->disk:Ljava/io/RandomAccessFile;

    invoke-virtual {v0, p1, p2}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 96
    iget-object p1, p0, Lcom/quranoffline/preview/RecitationRangeFile;->disk:Ljava/io/RandomAccessFile;

    invoke-virtual {p1, p3, p4, p5}, Ljava/io/RandomAccessFile;->readFully([BII)V
    :try_end_36
    .catchall {:try_start_27 .. :try_end_36} :catchall_48

    .line 97
    monitor-exit p0

    return p5

    .line 91
    :cond_38
    :try_start_38
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Offline session is not sealed"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 89
    :cond_40
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Invalid native read"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_48
    .catchall {:try_start_38 .. :try_end_48} :catchall_48

    :catchall_48
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method declared-synchronized readyForPlayback()Z
    .registers 5

    monitor-enter p0

    .line 50
    :try_start_1
    iget-wide v0, p0, Lcom/quranoffline/preview/RecitationRangeFile;->length:J

    const-wide/32 v2, 0x3ffff

    add-long/2addr v0, v2

    const-wide/32 v2, 0x40000

    div-long/2addr v0, v2

    long-to-int v0, v0

    .line 51
    iget-boolean v1, p0, Lcom/quranoffline/preview/RecitationRangeFile;->closed:Z

    const/4 v2, 0x0

    if-nez v1, :cond_20

    iget-boolean v1, p0, Lcom/quranoffline/preview/RecitationRangeFile;->sealed:Z

    if-nez v1, :cond_20

    iget-object v1, p0, Lcom/quranoffline/preview/RecitationRangeFile;->present:Ljava/util/BitSet;

    invoke-virtual {v1, v2}, Ljava/util/BitSet;->nextClearBit(I)I

    move-result v1
    :try_end_1b
    .catchall {:try_start_1 .. :try_end_1b} :catchall_22

    if-lt v1, v0, :cond_20

    monitor-exit p0

    const/4 v0, 0x1

    return v0

    :cond_20
    monitor-exit p0

    return v2

    :catchall_22
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method replayPending()V
    .registers 1

    return-void
.end method

.method stagingPath()Ljava/io/File;
    .registers 2

    iget-object v0, p0, Lcom/quranoffline/preview/RecitationRangeFile;->file:Ljava/io/File;

    return-object v0
.end method

.method supply(J[B)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-ltz v2, :cond_47

    .line 72
    iget-wide v2, p0, Lcom/quranoffline/preview/RecitationRangeFile;->length:J

    cmp-long v4, p1, v2

    if-gez v4, :cond_47

    const-wide/32 v4, 0x40000

    rem-long v6, p1, v4

    cmp-long v0, v6, v0

    if-nez v0, :cond_47

    array-length v0, p3

    int-to-long v0, v0

    sub-long/2addr v2, p1

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-nez v0, :cond_47

    .line 75
    monitor-enter p0

    .line 76
    :try_start_21
    iget-boolean v0, p0, Lcom/quranoffline/preview/RecitationRangeFile;->closed:Z

    if-nez v0, :cond_3c

    iget-boolean v0, p0, Lcom/quranoffline/preview/RecitationRangeFile;->sealed:Z

    if-nez v0, :cond_3c

    .line 79
    iget-object v0, p0, Lcom/quranoffline/preview/RecitationRangeFile;->disk:Ljava/io/RandomAccessFile;

    invoke-virtual {v0, p1, p2}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 80
    iget-object v0, p0, Lcom/quranoffline/preview/RecitationRangeFile;->disk:Ljava/io/RandomAccessFile;

    invoke-virtual {v0, p3}, Ljava/io/RandomAccessFile;->write([B)V

    .line 81
    div-long/2addr p1, v4

    long-to-int p1, p1

    .line 82
    iget-object p2, p0, Lcom/quranoffline/preview/RecitationRangeFile;->present:Ljava/util/BitSet;

    invoke-virtual {p2, p1}, Ljava/util/BitSet;->set(I)V

    .line 75
    monitor-exit p0

    return-void

    .line 77
    :cond_3c
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Offline session ended"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :catchall_44
    move-exception p1

    .line 75
    monitor-exit p0
    :try_end_46
    .catchall {:try_start_21 .. :try_end_46} :catchall_44

    throw p1

    .line 73
    :cond_47
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Invalid recitation range"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
