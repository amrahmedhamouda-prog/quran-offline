.class final Lcom/quranoffline/preview/AdhanPlan;
.super Ljava/lang/Object;
.source "AdhanPlan.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/quranoffline/preview/AdhanPlan$Event;
    }
.end annotation


# static fields
.field static final ADAM:Ljava/lang/String; = "adam-std-v1"

.field static final DAY:J = 0x5265c00L

.field static final FRESH:J = 0x15f90L

.field static final MALMO:Ljava/lang/String; = "malmo-fajr-v1"

.field static final MAX_LEAD:J = 0x77170f800L

.field static final PRAYERS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static final RECORDING:Ljava/lang/String; = "aaqib-std-v1"


# direct methods
.method static constructor <clinit>()V
    .registers 6

    .line 21
    new-instance v0, Ljava/util/HashSet;

    const-string v1, "maghrib"

    const-string v2, "isha"

    const-string v3, "fajr"

    const-string v4, "dhuhr"

    const-string v5, "asr"

    filled-new-array {v3, v4, v5, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/quranoffline/preview/AdhanPlan;->PRAYERS:Ljava/util/Set;

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static audio(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 13
    sget-object v0, Lcom/quranoffline/preview/AdhanPlan;->PRAYERS:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    return-object v1

    .line 14
    :cond_a
    const-string v0, "fajr"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1c

    invoke-static {p0}, Lcom/quranoffline/preview/AdhanPlan;->fajr(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1b

    const-string p0, "malmo-fajr-clean-v2.m4a"

    return-object p0

    :cond_1b
    return-object v1

    .line 15
    :cond_1c
    const-string p1, "adam-std-v1"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_27

    const-string p0, "beautiful.ogg"

    return-object p0

    .line 16
    :cond_27
    invoke-static {p0}, Lcom/quranoffline/preview/AdhanUserVoices;->approved(Ljava/lang/String;)Lcom/quranoffline/preview/AdhanUserVoices$Entry;

    move-result-object p1

    if-eqz p1, :cond_32

    invoke-virtual {p1}, Lcom/quranoffline/preview/AdhanUserVoices$Entry;->filename()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 17
    :cond_32
    const-string p1, "aaqib-std-v1"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3d

    const-string p0, "adhan/aaqib-standard-clean-v2.mp3"

    return-object p0

    :cond_3d
    return-object v1
.end method

.method static check(Ljava/util/List;J)Ljava/util/List;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/quranoffline/preview/AdhanPlan$Event;",
            ">;J)",
            "Ljava/util/List<",
            "Lcom/quranoffline/preview/AdhanPlan$Event;",
            ">;"
        }
    .end annotation

    .line 24
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0x5dc

    if-gt v0, v1, :cond_54

    .line 25
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 26
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const-wide/16 v1, 0x0

    :cond_13
    :goto_13
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_1e

    .line 27
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 26
    :cond_1e
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/quranoffline/preview/AdhanPlan$Event;

    iget-wide v4, v3, Lcom/quranoffline/preview/AdhanPlan$Event;->at:J

    cmp-long v1, v4, v1

    if-lez v1, :cond_4c

    iget-wide v1, v3, Lcom/quranoffline/preview/AdhanPlan$Event;->at:J

    const-wide v4, 0x77170f800L

    add-long/2addr v4, p1

    cmp-long v1, v1, v4

    if-gtz v1, :cond_4c

    sget-object v1, Lcom/quranoffline/preview/AdhanPlan;->PRAYERS:Ljava/util/Set;

    iget-object v2, v3, Lcom/quranoffline/preview/AdhanPlan$Event;->prayer:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4c

    iget-wide v1, v3, Lcom/quranoffline/preview/AdhanPlan$Event;->at:J

    iget-wide v4, v3, Lcom/quranoffline/preview/AdhanPlan$Event;->at:J

    cmp-long v4, v4, p1

    if-lez v4, :cond_13

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_13

    :cond_4c
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Invalid scheduled time"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 24
    :cond_54
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Too many scheduled times"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static credit(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 19
    const-string v0, "adam-std-v1"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const-string p0, "\u0627\u0644\u0623\u0630\u0627\u0646 \u0627\u0644\u062c\u0645\u064a\u0644"

    return-object p0

    :cond_b
    const-string v0, "malmo-fajr-v1"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    const-string p0, "\u0623\u0630\u0627\u0646 \u0627\u0644\u0641\u062c\u0631"

    return-object p0

    :cond_16
    invoke-static {p0}, Lcom/quranoffline/preview/AdhanUserVoices;->approved(Ljava/lang/String;)Lcom/quranoffline/preview/AdhanUserVoices$Entry;

    move-result-object p0

    if-eqz p0, :cond_1f

    iget-object p0, p0, Lcom/quranoffline/preview/AdhanUserVoices$Entry;->label:Ljava/lang/String;

    return-object p0

    :cond_1f
    const-string p0, "\u0639\u0627\u0642\u0628 \u0639\u0632\u064a\u0632"

    return-object p0
.end method

.method static fajr(Ljava/lang/String;)Z
    .registers 2

    .line 11
    const-string v0, "malmo-fajr-v1"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static fresh(Lcom/quranoffline/preview/AdhanPlan$Event;J)Z
    .registers 5

    if-eqz p0, :cond_14

    .line 30
    iget-wide v0, p0, Lcom/quranoffline/preview/AdhanPlan$Event;->at:J

    cmp-long v0, p1, v0

    if-ltz v0, :cond_14

    iget-wide v0, p0, Lcom/quranoffline/preview/AdhanPlan$Event;->at:J

    sub-long/2addr p1, v0

    const-wide/32 v0, 0x15f90

    cmp-long p0, p1, v0

    if-gtz p0, :cond_14

    const/4 p0, 0x1

    return p0

    :cond_14
    const/4 p0, 0x0

    return p0
.end method

.method static next(Ljava/util/List;J)Lcom/quranoffline/preview/AdhanPlan$Event;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/quranoffline/preview/AdhanPlan$Event;",
            ">;J)",
            "Lcom/quranoffline/preview/AdhanPlan$Event;"
        }
    .end annotation

    .line 29
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_c

    const/4 p0, 0x0

    return-object p0

    :cond_c
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/quranoffline/preview/AdhanPlan$Event;

    iget-wide v1, v0, Lcom/quranoffline/preview/AdhanPlan$Event;->at:J

    cmp-long v1, v1, p1

    if-lez v1, :cond_4

    return-object v0
.end method

.method static standard(Ljava/lang/String;)Z
    .registers 2

    .line 10
    const-string v0, "aaqib-std-v1"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_18

    const-string v0, "adam-std-v1"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_18

    invoke-static {p0}, Lcom/quranoffline/preview/AdhanUserVoices;->approved(Ljava/lang/String;)Lcom/quranoffline/preview/AdhanUserVoices$Entry;

    move-result-object p0

    if-nez p0, :cond_18

    const/4 p0, 0x0

    return p0

    :cond_18
    const/4 p0, 0x1

    return p0
.end method

.method static watchdog(I)J
    .registers 5

    if-lez p0, :cond_c

    const v0, 0x493e0

    if-gt p0, v0, :cond_c

    int-to-long v0, p0

    const-wide/16 v2, 0x1388

    add-long/2addr v0, v2

    return-wide v0

    :cond_c
    const-wide/16 v0, -0x1

    return-wide v0
.end method
