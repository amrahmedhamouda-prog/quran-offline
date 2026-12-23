.class final Lcom/quranoffline/preview/AdhanUserVoices;
.super Ljava/lang/Object;
.source "AdhanUserVoices.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/quranoffline/preview/AdhanUserVoices$Entry;
    }
.end annotation


# static fields
.field static final ALL:[Lcom/quranoffline/preview/AdhanUserVoices$Entry;


# direct methods
.method static constructor <clinit>()V
    .registers 11

    const/4 v0, 0x3

    .line 10
    new-array v0, v0, [Lcom/quranoffline/preview/AdhanUserVoices$Entry;

    .line 11
    new-instance v1, Lcom/quranoffline/preview/AdhanUserVoices$Entry;

    const-string v6, "c8b276c3c6e41759c94eaaa462b555bb9b8b9190e88da8b099d2b46812e8c726"

    const-string v7, "https://amrahmedhamouda-prog.github.io/quran-offline/hamdy-std-v1.m4a"

    const-string v2, "hamdy-std-v1"

    const-string v3, "\u062d\u0645\u062f\u064a \u0628\u0646 \u0623\u062d\u0645\u062f \u0627\u0644\u062f\u063a\u0631\u064a\u0631\u064a"

    const-wide/32 v4, 0x2ea778

    invoke-direct/range {v1 .. v7}, Lcom/quranoffline/preview/AdhanUserVoices$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    .line 12
    new-instance v3, Lcom/quranoffline/preview/AdhanUserVoices$Entry;

    const-string v8, "6b86f658cd5e7967e28df45e678f566f9d87d744e0c8265d11a693aba4b40bb1"

    const-string v9, "https://amrahmedhamouda-prog.github.io/quran-offline/shaker-std-v1.m4a"

    const-string v4, "shaker-std-v1"

    const-string v5, "\u0645\u062d\u0645\u062f \u0639\u0644\u064a \u0634\u0627\u0643\u0631"

    const-wide/32 v6, 0x26de28

    invoke-direct/range {v3 .. v9}, Lcom/quranoffline/preview/AdhanUserVoices$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x1

    aput-object v3, v0, v1

    .line 13
    new-instance v4, Lcom/quranoffline/preview/AdhanUserVoices$Entry;

    const-string v9, "50633b4357d6dfbf1b2e18662dfd3446481b4a17125511587785b2c3f7d6ba3c"

    const-string v10, "https://amrahmedhamouda-prog.github.io/quran-offline/makkah-selected-std-v1.m4a"

    const-string v5, "makkah-selected-std-v1"

    const-string v6, "\u0623\u0630\u0627\u0646 \u0645\u0643\u0629"

    const-wide/32 v7, 0x2eafbc

    invoke-direct/range {v4 .. v10}, Lcom/quranoffline/preview/AdhanUserVoices$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x2

    aput-object v4, v0, v1

    .line 10
    sput-object v0, Lcom/quranoffline/preview/AdhanUserVoices;->ALL:[Lcom/quranoffline/preview/AdhanUserVoices$Entry;

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static approved(Ljava/lang/String;)Lcom/quranoffline/preview/AdhanUserVoices$Entry;
    .registers 7

    .line 15
    sget-object v0, Lcom/quranoffline/preview/AdhanUserVoices;->ALL:[Lcom/quranoffline/preview/AdhanUserVoices$Entry;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_4
    if-lt v2, v1, :cond_8

    const/4 p0, 0x0

    return-object p0

    :cond_8
    aget-object v3, v0, v2

    iget-object v4, v3, Lcom/quranoffline/preview/AdhanUserVoices$Entry;->id:Ljava/lang/String;

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_21

    iget-object v4, v3, Lcom/quranoffline/preview/AdhanUserVoices$Entry;->url:Ljava/lang/String;

    if-eqz v4, :cond_21

    iget-object v4, v3, Lcom/quranoffline/preview/AdhanUserVoices$Entry;->url:Ljava/lang/String;

    const-string v5, "https://"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_21

    return-object v3

    :cond_21
    add-int/lit8 v2, v2, 0x1

    goto :goto_4
.end method
