.class final Lcom/quranoffline/preview/WorshipTimes;
.super Ljava/lang/Object;
.source "WorshipTimes.java"


# static fields
.field static final DEFAULTS:[Ljava/lang/String;

.field static final KEYS:[Ljava/lang/String;

.field static final WINDOW:I = 0x44aa20


# direct methods
.method static constructor <clinit>()V
    .registers 8

    .line 9
    const-string v5, "garden"

    const-string v6, "reading"

    const-string v0, "morning"

    const-string v1, "duas"

    const-string v2, "hawqala"

    const-string v3, "evening"

    const-string v4, "tasbih"

    filled-new-array/range {v0 .. v6}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/quranoffline/preview/WorshipTimes;->KEYS:[Ljava/lang/String;

    .line 10
    const-string v6, "20:15"

    const-string v7, "21:15"

    const-string v1, "07:00"

    const-string v2, "10:30"

    const-string v3, "13:15"

    const-string v4, "17:00"

    const-string v5, "19:00"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/quranoffline/preview/WorshipTimes;->DEFAULTS:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static day(JLjava/util/TimeZone;)Ljava/lang/String;
    .registers 5

    .line 15
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {p2, v0}, Ljava/util/Calendar;->getInstance(Ljava/util/TimeZone;Ljava/util/Locale;)Ljava/util/Calendar;

    move-result-object p2

    invoke-virtual {p2, p0, p1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 16
    sget-object p0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const/4 p1, 0x1

    invoke-virtual {p2, p1}, Ljava/util/Calendar;->get(I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {p2, v1}, Ljava/util/Calendar;->get(I)I

    move-result v1

    add-int/2addr v1, p1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v1, 0x5

    invoke-virtual {p2, v1}, Ljava/util/Calendar;->get(I)I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {v0, p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "%04d-%02d-%02d"

    invoke-static {p0, p2, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static index(Ljava/lang/String;)I
    .registers 4

    const/4 v0, 0x0

    .line 13
    :goto_1
    sget-object v1, Lcom/quranoffline/preview/WorshipTimes;->KEYS:[Ljava/lang/String;

    array-length v2, v1

    if-lt v0, v2, :cond_8

    const/4 p0, -0x1

    return p0

    :cond_8
    aget-object v1, v1, v0

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11

    return v0

    :cond_11
    add-int/lit8 v0, v0, 0x1

    goto :goto_1
.end method

.method static next(JLjava/lang/String;Ljava/util/TimeZone;Ljava/lang/String;)J
    .registers 16

    .line 19
    invoke-static {p2}, Lcom/quranoffline/preview/WorshipTimes;->valid(Ljava/lang/String;)Z

    move-result v0

    const-wide/16 v1, 0x0

    if-nez v0, :cond_9

    return-wide v1

    :cond_9
    const/4 v0, 0x2

    const/4 v3, 0x0

    .line 20
    invoke-virtual {p2, v3, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    const/4 v4, 0x3

    invoke-virtual {p2, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    .line 21
    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {p3, v5}, Ljava/util/Calendar;->getInstance(Ljava/util/TimeZone;Ljava/util/Locale;)Ljava/util/Calendar;

    move-result-object v5

    invoke-virtual {v5, p0, p1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    const/16 v6, 0xb

    const/16 v7, 0xc

    .line 22
    invoke-virtual {v5, v6, v7}, Ljava/util/Calendar;->set(II)V

    invoke-virtual {v5, v7, v3}, Ljava/util/Calendar;->set(II)V

    const/16 v8, 0xd

    invoke-virtual {v5, v8, v3}, Ljava/util/Calendar;->set(II)V

    const/16 v8, 0xe

    invoke-virtual {v5, v8, v3}, Ljava/util/Calendar;->set(II)V

    :goto_39
    if-lt v3, v4, :cond_3c

    return-wide v1

    .line 24
    :cond_3c
    invoke-virtual {v5}, Ljava/util/Calendar;->clone()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/Calendar;

    invoke-virtual {v8, v6, v0}, Ljava/util/Calendar;->set(II)V

    invoke-virtual {v8, v7, p2}, Ljava/util/Calendar;->set(II)V

    .line 25
    invoke-virtual {v8}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v8

    cmp-long v10, v8, p0

    if-lez v10, :cond_5b

    .line 26
    invoke-static {v8, v9, p3}, Lcom/quranoffline/preview/WorshipTimes;->day(JLjava/util/TimeZone;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_5b

    return-wide v8

    :cond_5b
    add-int/lit8 v3, v3, 0x1

    const/4 v8, 0x5

    const/4 v9, 0x1

    .line 23
    invoke-virtual {v5, v8, v9}, Ljava/util/Calendar;->add(II)V

    goto :goto_39
.end method

.method static shouldDeliver(JJLjava/util/TimeZone;Ljava/lang/String;)Z
    .registers 10

    const-wide/16 v0, 0x0

    cmp-long v0, p2, v0

    if-lez v0, :cond_2d

    cmp-long v0, p0, p2

    if-ltz v0, :cond_2d

    sub-long v0, p0, p2

    const-wide/32 v2, 0x44aa20

    cmp-long v0, v0, v2

    if-gtz v0, :cond_2d

    .line 31
    invoke-static {p0, p1, p4}, Lcom/quranoffline/preview/WorshipTimes;->day(JLjava/util/TimeZone;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, p3, p4}, Lcom/quranoffline/preview/WorshipTimes;->day(JLjava/util/TimeZone;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2d

    invoke-static {p0, p1, p4}, Lcom/quranoffline/preview/WorshipTimes;->day(JLjava/util/TimeZone;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, p5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2d

    const/4 p0, 0x1

    return p0

    :cond_2d
    const/4 p0, 0x0

    return p0
.end method

.method static valid(Ljava/lang/String;)Z
    .registers 2

    if-eqz p0, :cond_c

    .line 12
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
