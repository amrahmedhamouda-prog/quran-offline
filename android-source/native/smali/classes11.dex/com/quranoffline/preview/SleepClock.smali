.class final Lcom/quranoffline/preview/SleepClock;
.super Ljava/lang/Object;
.source "SleepClock.java"


# static fields
.field static final MAX_MINUTES:I = 0x5a0


# direct methods
.method constructor <init>()V
    .registers 1

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static checked(I)I
    .registers 2

    const/4 v0, 0x1

    if-lt p0, v0, :cond_8

    const/16 v0, 0x5a0

    if-gt p0, v0, :cond_8

    return p0

    .line 16
    :cond_8
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Invalid timer duration"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static deadline(JI)J
    .registers 7

    .line 17
    invoke-static {p2}, Lcom/quranoffline/preview/SleepClock;->checked(I)I

    move-result p2

    int-to-long v0, p2

    const-wide/32 v2, 0xea60

    mul-long/2addr v0, v2

    add-long/2addr p0, v0

    return-wide p0
.end method

.method static duration(Ljava/lang/String;)I
    .registers 7

    .line 5
    const-string v0, "Invalid timer duration"

    if-eqz p0, :cond_5d

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_5d

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x4

    if-gt v1, v2, :cond_5d

    const/4 v1, 0x0

    .line 6
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x30

    if-lt v2, v3, :cond_1f

    const/16 v4, 0x39

    if-gt v2, v4, :cond_1f

    goto :goto_32

    :cond_1f
    const/16 v3, 0x660

    if-lt v2, v3, :cond_28

    const/16 v4, 0x669

    if-gt v2, v4, :cond_28

    goto :goto_32

    :cond_28
    const/16 v3, 0x6f0

    if-lt v2, v3, :cond_31

    const/16 v4, 0x6f9

    if-gt v2, v4, :cond_31

    goto :goto_32

    :cond_31
    const/4 v3, -0x1

    :goto_32
    if-ltz v3, :cond_57

    move v2, v1

    .line 9
    :goto_35
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    if-lt v1, v4, :cond_40

    .line 14
    invoke-static {v2}, Lcom/quranoffline/preview/SleepClock;->checked(I)I

    move-result p0

    return p0

    .line 10
    :cond_40
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-lt v4, v3, :cond_51

    add-int/lit8 v5, v3, 0x9

    if-gt v4, v5, :cond_51

    mul-int/lit8 v2, v2, 0xa

    add-int/2addr v2, v4

    sub-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_35

    .line 11
    :cond_51
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 7
    :cond_57
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 5
    :cond_5d
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static remaining(JJ)I
    .registers 6

    cmp-long v0, p2, p0

    if-gtz v0, :cond_6

    const/4 p0, 0x0

    return p0

    :cond_6
    sub-long/2addr p2, p0

    const-wide/32 p0, 0x5265c00

    .line 18
    invoke-static {p0, p1, p2, p3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p0

    const-wide/16 p2, 0x1

    sub-long/2addr p0, p2

    const-wide/16 v0, 0x3e8

    div-long/2addr p0, v0

    add-long/2addr p0, p2

    long-to-int p0, p0

    return p0
.end method
