.class final Lcom/quranoffline/preview/DailyCalendar;
.super Ljava/lang/Object;
.source "DailyCalendar.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/quranoffline/preview/DailyCalendar$Seen;,
        Lcom/quranoffline/preview/DailyCalendar$Slot;
    }
.end annotation


# static fields
.field static final DAY:J = 0x5265c00L

.field static final EDITION_ROWS:I = 0x30

.field static final EPOCH:I = 0x5153

.field static final GRACE_DAYS:I = 0x20


# direct methods
.method constructor <init>()V
    .registers 1

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static dayAt(JLjava/util/TimeZone;)I
    .registers 5

    .line 22
    new-instance v0, Ljava/util/GregorianCalendar;

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-direct {v0, p2, v1}, Ljava/util/GregorianCalendar;-><init>(Ljava/util/TimeZone;Ljava/util/Locale;)V

    .line 23
    invoke-virtual {v0, p0, p1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 24
    new-instance p0, Ljava/util/GregorianCalendar;

    const-string p1, "UTC"

    invoke-static {p1}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object p1

    sget-object p2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-direct {p0, p1, p2}, Ljava/util/GregorianCalendar;-><init>(Ljava/util/TimeZone;Ljava/util/Locale;)V

    .line 25
    invoke-virtual {p0}, Ljava/util/Calendar;->clear()V

    const/4 p1, 0x1

    .line 26
    invoke-virtual {v0, p1}, Ljava/util/Calendar;->get(I)I

    move-result p1

    const/4 p2, 0x2

    invoke-virtual {v0, p2}, Ljava/util/Calendar;->get(I)I

    move-result p2

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v0

    invoke-virtual {p0, p1, p2, v0}, Ljava/util/Calendar;->set(III)V

    .line 27
    invoke-virtual {p0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide p0

    const-wide/32 v0, 0x5265c00

    invoke-static {p0, p1, v0, v1}, Ljava/lang/Math;->floorDiv(JJ)J

    move-result-wide p0

    long-to-int p0, p0

    return p0
.end method

.method static due(JJILjava/util/TimeZone;Z)Z
    .registers 9

    if-nez p6, :cond_14

    const-wide/16 v0, 0x0

    cmp-long p6, p2, v0

    if-lez p6, :cond_14

    cmp-long p2, p0, p2

    if-ltz p2, :cond_14

    .line 47
    invoke-static {p0, p1, p5}, Lcom/quranoffline/preview/DailyCalendar;->dayAt(JLjava/util/TimeZone;)I

    move-result p0

    if-ne p0, p4, :cond_14

    const/4 p0, 0x1

    return p0

    :cond_14
    const/4 p0, 0x0

    return p0
.end method

.method static index(I)I
    .registers 2

    add-int/lit16 p0, p0, -0x5153

    const/16 v0, 0x30

    .line 20
    invoke-static {p0, v0}, Ljava/lang/Math;->floorMod(II)I

    move-result p0

    return p0
.end method

.method static next(JLjava/util/TimeZone;Ljava/lang/String;Lcom/quranoffline/preview/DailyCalendar$Seen;)Lcom/quranoffline/preview/DailyCalendar$Slot;
    .registers 16

    .line 30
    invoke-static {p3}, Lcom/quranoffline/preview/DailyCalendar;->validTime(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_70

    const/4 v0, 0x0

    const/4 v1, 0x2

    .line 31
    invoke-virtual {p3, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    const/4 v2, 0x3

    invoke-virtual {p3, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    .line 32
    new-instance p3, Ljava/util/GregorianCalendar;

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-direct {p3, p2, v2}, Ljava/util/GregorianCalendar;-><init>(Ljava/util/TimeZone;Ljava/util/Locale;)V

    .line 33
    invoke-virtual {p3, p0, p1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    const/16 v2, 0xb

    const/16 v3, 0xc

    .line 35
    invoke-virtual {p3, v2, v3}, Ljava/util/Calendar;->set(II)V

    :goto_2a
    const/16 v2, 0x22

    if-gt v0, v2, :cond_68

    .line 37
    new-instance v3, Ljava/util/GregorianCalendar;

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-direct {v3, p2, v2}, Ljava/util/GregorianCalendar;-><init>(Ljava/util/TimeZone;Ljava/util/Locale;)V

    .line 38
    invoke-virtual {v3}, Ljava/util/Calendar;->clear()V

    const/4 v2, 0x1

    .line 39
    invoke-virtual {p3, v2}, Ljava/util/Calendar;->get(I)I

    move-result v4

    invoke-virtual {p3, v1}, Ljava/util/Calendar;->get(I)I

    move-result v5

    const/4 v10, 0x5

    invoke-virtual {p3, v10}, Ljava/util/Calendar;->get(I)I

    move-result v6

    const/4 v9, 0x0

    invoke-virtual/range {v3 .. v9}, Ljava/util/Calendar;->set(IIIIII)V

    .line 40
    invoke-virtual {v3}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v3

    .line 41
    invoke-static {v3, v4, p2}, Lcom/quranoffline/preview/DailyCalendar;->dayAt(JLjava/util/TimeZone;)I

    move-result v5

    cmp-long v6, v3, p0

    if-lez v6, :cond_62

    .line 42
    invoke-interface {p4, v5}, Lcom/quranoffline/preview/DailyCalendar$Seen;->contains(I)Z

    move-result v6

    if-nez v6, :cond_62

    new-instance p0, Lcom/quranoffline/preview/DailyCalendar$Slot;

    invoke-direct {p0, v5, v3, v4}, Lcom/quranoffline/preview/DailyCalendar$Slot;-><init>(IJ)V

    return-object p0

    :cond_62
    add-int/lit8 v0, v0, 0x1

    .line 36
    invoke-virtual {p3, v10, v2}, Ljava/util/Calendar;->add(II)V

    goto :goto_2a

    .line 44
    :cond_68
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "No reminder slot"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 30
    :cond_70
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Invalid time"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static validTime(Ljava/lang/String;)Z
    .registers 2

    if-eqz p0, :cond_c

    .line 19
    const-string v0, "(?:[01][0-9]|2[0-3]):[0-5][0-9]"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method
