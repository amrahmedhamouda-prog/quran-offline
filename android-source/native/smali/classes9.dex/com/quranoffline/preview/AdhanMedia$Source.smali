.class final Lcom/quranoffline/preview/AdhanMedia$Source;
.super Ljava/lang/Object;
.source "AdhanMedia.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/quranoffline/preview/AdhanMedia;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Source"
.end annotation


# instance fields
.field final bytes:J

.field final contentType:Ljava/lang/String;

.field final file:Ljava/lang/String;

.field final id:Ljava/lang/String;

.field final sha:Ljava/lang/String;

.field final url:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;)V
    .registers 8

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/quranoffline/preview/AdhanMedia$Source;->id:Ljava/lang/String;

    iput-object p2, p0, Lcom/quranoffline/preview/AdhanMedia$Source;->file:Ljava/lang/String;

    iput-object p3, p0, Lcom/quranoffline/preview/AdhanMedia$Source;->url:Ljava/lang/String;

    iput-wide p4, p0, Lcom/quranoffline/preview/AdhanMedia$Source;->bytes:J

    iput-object p6, p0, Lcom/quranoffline/preview/AdhanMedia$Source;->sha:Ljava/lang/String;

    iput-object p7, p0, Lcom/quranoffline/preview/AdhanMedia$Source;->contentType:Ljava/lang/String;

    return-void
.end method
