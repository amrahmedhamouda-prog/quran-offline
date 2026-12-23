.class final Lcom/quranoffline/preview/AdhanUserVoices$Entry;
.super Ljava/lang/Object;
.source "AdhanUserVoices.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/quranoffline/preview/AdhanUserVoices;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Entry"
.end annotation


# instance fields
.field final bytes:J

.field final id:Ljava/lang/String;

.field final label:Ljava/lang/String;

.field final sha:Ljava/lang/String;

.field final url:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;)V
    .registers 7

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/quranoffline/preview/AdhanUserVoices$Entry;->id:Ljava/lang/String;

    iput-object p2, p0, Lcom/quranoffline/preview/AdhanUserVoices$Entry;->label:Ljava/lang/String;

    iput-wide p3, p0, Lcom/quranoffline/preview/AdhanUserVoices$Entry;->bytes:J

    iput-object p5, p0, Lcom/quranoffline/preview/AdhanUserVoices$Entry;->sha:Ljava/lang/String;

    iput-object p6, p0, Lcom/quranoffline/preview/AdhanUserVoices$Entry;->url:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method filename()Ljava/lang/String;
    .registers 3

    .line 8
    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/quranoffline/preview/AdhanUserVoices$Entry;->id:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, ".m4a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
