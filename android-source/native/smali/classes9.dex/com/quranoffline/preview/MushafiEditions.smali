.class public final Lcom/quranoffline/preview/MushafiEditions;
.super Lcom/getcapacitor/Plugin;
.source "MushafiEditions.java"


# annotations
.annotation runtime Lcom/getcapacitor/annotation/CapacitorPlugin;
    name = "MushafiEditions"
.end annotation


# static fields
.field private static final ORIGINS:[Ljava/lang/String;

.field private static final PAGES:I = 0x20a

.field private static final PATH:Ljava/lang/String; = "/4/items/mushaf-shamrley/%D9%85%D8%B5%D8%AD%D9%81%20%D8%A7%D9%84%D8%B4%D9%85%D8%B1%D9%84%D9%8A%20%D8%A7%D9%84%D8%A7%D8%B5%D8%AF%D8%A7%D8%B1%20%D8%A7%D9%84%D8%AB%D8%A7%D9%86%D9%8A.pdf"

.field private static final SHA:Ljava/lang/String; = "31a1dc0d0bc1019dfc0f488f9a48c585d0754dbf6fb735d6ac91807819d26aad"

.field private static final SIZE:J = 0x7ab8ffaL


# instance fields
.field private final active:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "Ljava/util/concurrent/atomic/AtomicBoolean;",
            ">;"
        }
    .end annotation
.end field

.field private final work:Ljava/util/concurrent/ExecutorService;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 38
    const-string v0, "https://ia600500.us.archive.org"

    const-string v1, "https://ia800500.us.archive.org"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/quranoffline/preview/MushafiEditions;->ORIGINS:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 33
    invoke-direct {p0}, Lcom/getcapacitor/Plugin;-><init>()V

    .line 39
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/quranoffline/preview/MushafiEditions;->work:Ljava/util/concurrent/ExecutorService;

    .line 40
    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    iput-object v0, p0, Lcom/quranoffline/preview/MushafiEditions;->active:Ljava/util/concurrent/atomic/AtomicReference;

    return-void
.end method

.method private approved()Z
    .registers 9

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 44
    :try_start_2
    invoke-virtual {p0}, Lcom/quranoffline/preview/MushafiEditions;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    const-string v3, "distribution/shamrli-second-noncommercial-v1.allow"

    invoke-virtual {v2, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2
    :try_end_10
    .catchall {:try_start_2 .. :try_end_10} :catchall_4c

    const/16 v3, 0x41

    .line 45
    :try_start_12
    new-array v4, v3, [B

    move v5, v0

    :goto_15
    if-ge v5, v3, :cond_22

    rsub-int/lit8 v6, v5, 0x41

    invoke-virtual {v2, v4, v5, v6}, Ljava/io/InputStream;->read([BII)I

    move-result v6

    if-gtz v6, :cond_20

    goto :goto_22

    :cond_20
    add-int/2addr v5, v6

    goto :goto_15

    :cond_22
    :goto_22
    const/16 v3, 0x40

    if-ne v5, v3, :cond_3e

    .line 46
    invoke-virtual {v2}, Ljava/io/InputStream;->read()I

    move-result v3

    const/4 v6, -0x1

    if-ne v3, v6, :cond_3e

    const-string v3, "31a1dc0d0bc1019dfc0f488f9a48c585d0754dbf6fb735d6ac91807819d26aad"

    new-instance v6, Ljava/lang/String;

    sget-object v7, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v6, v4, v0, v5, v7}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_3a
    .catchall {:try_start_12 .. :try_end_3a} :catchall_45

    if-eqz v3, :cond_3e

    const/4 v3, 0x1

    goto :goto_3f

    :cond_3e
    move v3, v0

    :goto_3f
    if-eqz v2, :cond_44

    .line 47
    :try_start_41
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    :cond_44
    return v3

    :catchall_45
    move-exception v1

    if-eqz v2, :cond_4b

    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    :cond_4b
    throw v1
    :try_end_4c
    .catchall {:try_start_41 .. :try_end_4c} :catchall_4c

    :catchall_4c
    move-exception v2

    if-eqz v1, :cond_55

    if-eq v1, v2, :cond_56

    :try_start_51
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_56

    :cond_55
    move-object v1, v2

    :cond_56
    :goto_56
    throw v1
    :try_end_57
    .catch Ljava/io/IOException; {:try_start_51 .. :try_end_57} :catch_57

    :catch_57
    return v0
.end method

.method private destination()Ljava/io/File;
    .registers 4

    .line 49
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lcom/quranoffline/preview/MushafiEditions;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "mushafi-shamrli-1431-v1.pdf"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private static hex([B)Ljava/lang/String;
    .registers 7

    .line 51
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    array-length v1, p0

    const/4 v2, 0x0

    :goto_7
    if-lt v2, v1, :cond_e

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_e
    aget-byte v3, p0, v2

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    and-int/lit16 v3, v3, 0xff

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v5, "%02x"

    invoke-static {v4, v5, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_7
.end method

.method static synthetic lambda$2(Ljava/io/File;Ljava/lang/String;)Z
    .registers 2

    .line 100
    const-string p0, "page-[0-9]+-(fit|detail)\\.png"

    invoke-virtual {p1, p0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static openPdf(Ljava/io/File;)Landroid/graphics/pdf/PdfRenderer;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/high16 v0, 0x10000000

    .line 105
    invoke-static {p0, v0}, Landroid/os/ParcelFileDescriptor;->open(Ljava/io/File;I)Landroid/os/ParcelFileDescriptor;

    move-result-object p0

    .line 106
    :try_start_6
    new-instance v0, Landroid/graphics/pdf/PdfRenderer;

    invoke-direct {v0, p0}, Landroid/graphics/pdf/PdfRenderer;-><init>(Landroid/os/ParcelFileDescriptor;)V
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_b} :catch_e
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_b} :catch_c

    return-object v0

    :catch_c
    move-exception v0

    goto :goto_f

    :catch_e
    move-exception v0

    :goto_f
    :try_start_f
    invoke-virtual {p0}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_12
    .catch Ljava/io/IOException; {:try_start_f .. :try_end_12} :catch_12

    :catch_12
    throw v0
.end method

.method private static pdfError(Ljava/lang/Throwable;)Ljava/lang/String;
    .registers 4

    instance-of v0, p0, Ljava/net/UnknownHostException;

    if-eqz v0, :cond_7

    const-string v0, "PDF_DNS"

    return-object v0

    :cond_7
    instance-of v0, p0, Ljavax/net/ssl/SSLException;

    if-eqz v0, :cond_e

    const-string v0, "PDF_TLS"

    return-object v0

    :cond_e
    instance-of v0, p0, Ljava/net/SocketTimeoutException;

    if-eqz v0, :cond_15

    const-string v0, "PDF_TIMEOUT"

    return-object v0

    :cond_15
    instance-of v0, p0, Ljava/net/SocketException;

    if-eqz v0, :cond_1c

    const-string v0, "PDF_CONNECTION"

    return-object v0

    :cond_1c
    instance-of v0, p0, Ljava/lang/SecurityException;

    if-nez v0, :cond_49

    instance-of v0, p0, Ljava/io/FileNotFoundException;

    if-nez v0, :cond_49

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4c

    const-string v1, "Insufficient space"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_35

    const-string v0, "PDF_STORAGE"

    return-object v0

    :cond_35
    const-string v1, "PDF_HTTP_"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3e

    return-object v0

    :cond_3e
    const-string v1, "Unexpected PDF"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4c

    const-string v0, "PDF_VERIFY"

    return-object v0

    :cond_49
    const-string v0, "PDF_PRIVATE_STORAGE"

    return-object v0

    :cond_4c
    const-string v0, "PDF_INCOMPLETE"

    return-object v0
.end method

.method private static probe(Ljava/lang/String;)V
    .registers 6

    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljavax/net/ssl/HttpsURLConnection;

    :try_start_b
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljavax/net/ssl/HttpsURLConnection;->setInstanceFollowRedirects(Z)V

    const/16 v1, 0x1f40

    invoke-virtual {v0, v1}, Ljavax/net/ssl/HttpsURLConnection;->setConnectTimeout(I)V

    invoke-virtual {v0, v1}, Ljavax/net/ssl/HttpsURLConnection;->setReadTimeout(I)V

    const-string v1, "Range"

    const-string v2, "bytes=0-0"

    invoke-virtual {v0, v1, v2}, Ljavax/net/ssl/HttpsURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "Accept-Encoding"

    const-string v2, "identity"

    invoke-virtual {v0, v1, v2}, Ljavax/net/ssl/HttpsURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "User-Agent"

    const-string v2, "Mushafi Android (optional Internet Archive PDF download)"

    invoke-virtual {v0, v1, v2}, Ljavax/net/ssl/HttpsURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljavax/net/ssl/HttpsURLConnection;->getResponseCode()I

    move-result v1

    const/16 v2, 0xc8

    if-eq v1, v2, :cond_4c

    const/16 v2, 0xce

    if-eq v1, v2, :cond_4c

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "PDF_HTTP_"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v1, Ljava/io/IOException;

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_4c
    invoke-virtual {v0}, Ljavax/net/ssl/HttpsURLConnection;->getContentType()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_60

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "application/pdf"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_68

    :cond_60
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Unexpected PDF source"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_68
    .catchall {:try_start_b .. :try_end_68} :catchall_6c

    :cond_68
    invoke-virtual {v0}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V

    return-void

    :catchall_6c
    move-exception v1

    invoke-virtual {v0}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V

    throw v1
.end method

.method private progress(Lcom/getcapacitor/JSObject;)V
    .registers 7

    invoke-virtual {p0}, Lcom/quranoffline/preview/MushafiEditions;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    const-string v2, "mushafi-shamrli-1431-v1.part"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    const-string v4, "receivedBytes"

    invoke-virtual {p1, v4, v2, v3}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;J)Lcom/getcapacitor/JSObject;

    invoke-virtual {v0}, Ljava/io/File;->getUsableSpace()J

    move-result-wide v2

    const-string v4, "availableBytes"

    invoke-virtual {p1, v4, v2, v3}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;J)Lcom/getcapacitor/JSObject;

    iget-object v0, p0, Lcom/quranoffline/preview/MushafiEditions;->active:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_2b

    const/4 v0, 0x1

    goto :goto_2c

    :cond_2b
    const/4 v0, 0x0

    :goto_2c
    const-string v1, "downloading"

    invoke-virtual {p1, v1, v0}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    return-void
.end method

.method private ready()Z
    .registers 5

    .line 50
    invoke-direct {p0}, Lcom/quranoffline/preview/MushafiEditions;->destination()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_17

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/32 v2, 0x7ab8ffa

    cmp-long v0, v0, v2

    if-nez v0, :cond_17

    const/4 v0, 0x1

    return v0

    :cond_17
    const/4 v0, 0x0

    return v0
.end method

.method private static receive(Ljava/lang/String;Ljava/io/File;JLjava/util/concurrent/atomic/AtomicBoolean;)V
    .registers 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-wide/from16 v0, p2

    const-string v2, "-128684025/128684026"

    const/4 v3, 0x0

    .line 78
    :try_start_5
    new-instance v4, Ljava/net/URL;

    move-object/from16 v5, p0

    invoke-direct {v4, v5}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v4

    check-cast v4, Ljavax/net/ssl/HttpsURLConnection;
    :try_end_12
    .catchall {:try_start_5 .. :try_end_12} :catchall_147

    const/4 v5, 0x0

    :try_start_13
    invoke-virtual {v4, v5}, Ljavax/net/ssl/HttpsURLConnection;->setInstanceFollowRedirects(Z)V

    const/16 v6, 0x2ee0

    invoke-virtual {v4, v6}, Ljavax/net/ssl/HttpsURLConnection;->setConnectTimeout(I)V

    const/16 v6, 0x61a8

    invoke-virtual {v4, v6}, Ljavax/net/ssl/HttpsURLConnection;->setReadTimeout(I)V

    .line 79
    const-string v6, "User-Agent"

    const-string v7, "Mushafi Android (optional Internet Archive PDF download)"

    invoke-virtual {v4, v6, v7}, Ljavax/net/ssl/HttpsURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v6, "Accept-Encoding"

    const-string v7, "identity"

    invoke-virtual {v4, v6, v7}, Ljavax/net/ssl/HttpsURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-wide/16 v6, 0x0

    cmp-long v8, v0, v6

    if-lez v8, :cond_4c

    .line 80
    const-string v9, "Range"

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "bytes="

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v11, "-"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v4, v9, v10}, Ljavax/net/ssl/HttpsURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 81
    :cond_4c
    invoke-virtual {v4}, Ljavax/net/ssl/HttpsURLConnection;->getResponseCode()I

    move-result v9

    const/16 v10, 0xc8

    if-ne v9, v10, :cond_56

    move-wide v0, v6

    goto :goto_79

    :cond_56
    const/16 v10, 0xce

    if-ne v9, v10, :cond_13c

    if-eqz v8, :cond_13c

    .line 83
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "bytes "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v8, "Content-Range"

    invoke-virtual {v4, v8}, Ljavax/net/ssl/HttpsURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_13c

    .line 84
    :goto_79
    invoke-virtual {v4}, Ljavax/net/ssl/HttpsURLConnection;->getContentType()Ljava/lang/String;

    move-result-object v2

    const-string v8, "Content-Length"

    invoke-virtual {v4, v8}, Ljavax/net/ssl/HttpsURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-eqz v2, :cond_134

    .line 85
    const-string v9, ";"

    invoke-virtual {v2, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    aget-object v2, v2, v5

    const-string v9, "application/pdf"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_134

    const-wide/32 v9, 0x7ab8ffa

    if-eqz v8, :cond_a6

    sub-long v11, v9, v0

    invoke-static {v11, v12}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_134

    .line 86
    :cond_a6
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v11

    const-wide/32 v13, 0xdbba0

    add-long/2addr v11, v13

    const/high16 v2, 0x10000

    new-array v2, v2, [B
    :try_end_b2
    .catchall {:try_start_13 .. :try_end_b2} :catchall_144

    .line 87
    :try_start_b2
    invoke-virtual {v4}, Ljavax/net/ssl/HttpsURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v8
    :try_end_b6
    .catchall {:try_start_b2 .. :try_end_b6} :catchall_12a

    :try_start_b6
    new-instance v13, Ljava/io/FileOutputStream;

    cmp-long v6, v0, v6

    if-lez v6, :cond_be

    const/4 v6, 0x1

    goto :goto_bf

    :cond_be
    move v6, v5

    :goto_bf
    move-object/from16 v7, p1

    invoke-direct {v13, v7, v6}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_c4
    .catchall {:try_start_b6 .. :try_end_c4} :catchall_11a

    .line 88
    :goto_c4
    :try_start_c4
    invoke-virtual {v8, v2}, Ljava/io/InputStream;->read([B)I

    move-result v6

    const/4 v7, -0x1

    if-ne v6, v7, :cond_ec

    invoke-virtual {v13}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/FileDescriptor;->sync()V
    :try_end_d2
    .catchall {:try_start_c4 .. :try_end_d2} :catchall_114

    .line 89
    :try_start_d2
    invoke-virtual {v13}, Ljava/io/FileOutputStream;->close()V
    :try_end_d5
    .catchall {:try_start_d2 .. :try_end_d5} :catchall_11a

    if-eqz v8, :cond_da

    :try_start_d7
    invoke-virtual {v8}, Ljava/io/InputStream;->close()V
    :try_end_da
    .catchall {:try_start_d7 .. :try_end_da} :catchall_12a

    :cond_da
    cmp-long v0, v0, v9

    if-nez v0, :cond_e4

    if-eqz v4, :cond_e3

    .line 91
    invoke-virtual {v4}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V

    :cond_e3
    return-void

    .line 90
    :cond_e4
    :try_start_e4
    new-instance v0, Ljava/io/IOException;

    const-string v1, "PDF download incomplete"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_ec
    .catchall {:try_start_e4 .. :try_end_ec} :catchall_144

    .line 88
    :cond_ec
    :try_start_ec
    invoke-virtual/range {p4 .. p4}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v7

    if-nez v7, :cond_10c

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v14

    cmp-long v7, v14, v11

    if-gtz v7, :cond_10c

    int-to-long v14, v6

    add-long/2addr v0, v14

    cmp-long v7, v0, v9

    if-gtz v7, :cond_104

    invoke-virtual {v13, v2, v5, v6}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_c4

    :cond_104
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Unexpected size"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_10c
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Interrupted"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_114
    .catchall {:try_start_ec .. :try_end_114} :catchall_114

    :catchall_114
    move-exception v0

    move-object v3, v0

    .line 89
    :try_start_116
    invoke-virtual {v13}, Ljava/io/FileOutputStream;->close()V

    throw v3
    :try_end_11a
    .catchall {:try_start_116 .. :try_end_11a} :catchall_11a

    :catchall_11a
    move-exception v0

    if-nez v3, :cond_11f

    move-object v3, v0

    goto :goto_124

    :cond_11f
    if-eq v3, v0, :cond_124

    :try_start_121
    invoke-virtual {v3, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_124
    :goto_124
    if-eqz v8, :cond_129

    invoke-virtual {v8}, Ljava/io/InputStream;->close()V

    :cond_129
    throw v3
    :try_end_12a
    .catchall {:try_start_121 .. :try_end_12a} :catchall_12a

    :catchall_12a
    move-exception v0

    if-eqz v3, :cond_133

    if-eq v3, v0, :cond_132

    :try_start_12f
    invoke-virtual {v3, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_132
    move-object v0, v3

    :cond_133
    throw v0

    .line 85
    :cond_134
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Unexpected PDF source"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 83
    :cond_13c
    new-instance v0, Ljava/io/IOException;

    const-string v1, "PDF response range changed"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_144
    .catchall {:try_start_12f .. :try_end_144} :catchall_144

    :catchall_144
    move-exception v0

    move-object v3, v4

    goto :goto_148

    :catchall_147
    move-exception v0

    :goto_148
    if-eqz v3, :cond_14d

    .line 91
    invoke-virtual {v3}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V

    :cond_14d
    throw v0
.end method

.method private renderPage(IZLjava/io/File;)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 109
    const-string v0, ".tmp"

    invoke-virtual {p3}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    const-string v2, "page-"

    invoke-static {v2, v0, v1}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    const/4 v1, 0x0

    .line 110
    :try_start_d
    invoke-direct {p0}, Lcom/quranoffline/preview/MushafiEditions;->destination()Ljava/io/File;

    move-result-object v2

    invoke-static {v2}, Lcom/quranoffline/preview/MushafiEditions;->openPdf(Ljava/io/File;)Landroid/graphics/pdf/PdfRenderer;

    move-result-object v2
    :try_end_15
    .catchall {:try_start_d .. :try_end_15} :catchall_cc

    const/4 v3, 0x1

    sub-int/2addr p1, v3

    :try_start_17
    invoke-virtual {v2, p1}, Landroid/graphics/pdf/PdfRenderer;->openPage(I)Landroid/graphics/pdf/PdfRenderer$Page;

    move-result-object p1
    :try_end_1b
    .catchall {:try_start_17 .. :try_end_1b} :catchall_bc

    if-eqz p2, :cond_20

    const/high16 p2, 0x44fa0000    # 2000.0f

    goto :goto_22

    :cond_20
    const/high16 p2, 0x44960000    # 1200.0f

    .line 111
    :goto_22
    :try_start_22
    invoke-virtual {p1}, Landroid/graphics/pdf/PdfRenderer$Page;->getWidth()I

    move-result v4

    invoke-virtual {p1}, Landroid/graphics/pdf/PdfRenderer$Page;->getHeight()I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    int-to-float v4, v4

    div-float/2addr p2, v4

    invoke-virtual {p1}, Landroid/graphics/pdf/PdfRenderer$Page;->getWidth()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, p2

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-virtual {p1}, Landroid/graphics/pdf/PdfRenderer$Page;->getHeight()I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v5, p2

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-static {v3, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 112
    sget-object v6, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v4, v5, v6}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v4
    :try_end_52
    .catchall {:try_start_22 .. :try_end_52} :catchall_b4

    .line 113
    :try_start_52
    new-instance v5, Landroid/graphics/Canvas;

    invoke-direct {v5, v4}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/4 v6, -0x1

    invoke-virtual {v5, v6}, Landroid/graphics/Canvas;->drawColor(I)V

    new-instance v5, Landroid/graphics/Matrix;

    invoke-direct {v5}, Landroid/graphics/Matrix;-><init>()V

    invoke-virtual {v5, p2, p2}, Landroid/graphics/Matrix;->setScale(FF)V

    invoke-virtual {p1, v4, v1, v5, v3}, Landroid/graphics/pdf/PdfRenderer$Page;->render(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Matrix;I)V
    :try_end_66
    .catchall {:try_start_52 .. :try_end_66} :catchall_af

    .line 114
    :try_start_66
    new-instance p2, Ljava/io/FileOutputStream;

    invoke-direct {p2, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_6b
    .catchall {:try_start_66 .. :try_end_6b} :catchall_a5

    :try_start_6b
    sget-object v3, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v5, 0x64

    invoke-virtual {v4, v3, v5, p2}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    move-result v3
    :try_end_73
    .catchall {:try_start_6b .. :try_end_73} :catchall_9f

    if-eqz v3, :cond_97

    :try_start_75
    invoke-virtual {p2}, Ljava/io/FileOutputStream;->close()V
    :try_end_78
    .catchall {:try_start_75 .. :try_end_78} :catchall_a5

    .line 115
    :try_start_78
    invoke-virtual {v0, p3}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p2
    :try_end_7c
    .catchall {:try_start_78 .. :try_end_7c} :catchall_af

    if-eqz p2, :cond_8f

    .line 116
    :try_start_7e
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_81
    .catchall {:try_start_7e .. :try_end_81} :catchall_b4

    if-eqz p1, :cond_86

    .line 117
    :try_start_83
    invoke-virtual {p1}, Landroid/graphics/pdf/PdfRenderer$Page;->close()V
    :try_end_86
    .catchall {:try_start_83 .. :try_end_86} :catchall_bc

    :cond_86
    if-eqz v2, :cond_8b

    :try_start_88
    invoke-virtual {v2}, Landroid/graphics/pdf/PdfRenderer;->close()V
    :try_end_8b
    .catchall {:try_start_88 .. :try_end_8b} :catchall_cc

    :cond_8b
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    return-void

    .line 115
    :cond_8f
    :try_start_8f
    new-instance p2, Ljava/io/IOException;

    const-string p3, "Could not cache page"

    invoke-direct {p2, p3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2
    :try_end_97
    .catchall {:try_start_8f .. :try_end_97} :catchall_af

    .line 114
    :cond_97
    :try_start_97
    new-instance p3, Ljava/io/IOException;

    const-string v1, "Could not render page"

    invoke-direct {p3, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p3
    :try_end_9f
    .catchall {:try_start_97 .. :try_end_9f} :catchall_9f

    :catchall_9f
    move-exception p3

    move-object v1, p3

    :try_start_a1
    invoke-virtual {p2}, Ljava/io/FileOutputStream;->close()V

    throw v1
    :try_end_a5
    .catchall {:try_start_a1 .. :try_end_a5} :catchall_a5

    :catchall_a5
    move-exception p2

    if-eqz v1, :cond_ae

    if-eq v1, p2, :cond_ad

    :try_start_aa
    invoke-virtual {v1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_ad
    move-object p2, v1

    :cond_ae
    throw p2
    :try_end_af
    .catchall {:try_start_aa .. :try_end_af} :catchall_af

    :catchall_af
    move-exception p2

    .line 116
    :try_start_b0
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->recycle()V

    throw p2
    :try_end_b4
    .catchall {:try_start_b0 .. :try_end_b4} :catchall_b4

    :catchall_b4
    move-exception p2

    move-object v1, p2

    if-eqz p1, :cond_bb

    .line 117
    :try_start_b8
    invoke-virtual {p1}, Landroid/graphics/pdf/PdfRenderer$Page;->close()V

    :cond_bb
    throw v1
    :try_end_bc
    .catchall {:try_start_b8 .. :try_end_bc} :catchall_bc

    :catchall_bc
    move-exception p1

    if-nez v1, :cond_c1

    move-object v1, p1

    goto :goto_c6

    :cond_c1
    if-eq v1, p1, :cond_c6

    :try_start_c3
    invoke-virtual {v1, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_c6
    :goto_c6
    if-eqz v2, :cond_cb

    invoke-virtual {v2}, Landroid/graphics/pdf/PdfRenderer;->close()V

    :cond_cb
    throw v1
    :try_end_cc
    .catchall {:try_start_c3 .. :try_end_cc} :catchall_cc

    :catchall_cc
    move-exception p1

    if-eqz v1, :cond_d5

    if-eq v1, p1, :cond_d4

    :try_start_d1
    invoke-virtual {v1, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_d4
    move-object p1, v1

    :cond_d5
    throw p1
    :try_end_d6
    .catchall {:try_start_d1 .. :try_end_d6} :catchall_d6

    :catchall_d6
    move-exception p1

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    throw p1
.end method

.method private save(Ljava/lang/String;Ljava/io/File;Ljava/util/concurrent/atomic/AtomicBoolean;)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 67
    invoke-virtual {p2}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-ltz v2, :cond_bd

    const-wide/32 v2, 0x7ab8ffa

    cmp-long v4, v0, v2

    if-gtz v4, :cond_bd

    if-gez v4, :cond_16

    .line 68
    invoke-static {p1, p2, v0, v1, p3}, Lcom/quranoffline/preview/MushafiEditions;->receive(Ljava/lang/String;Ljava/io/File;JLjava/util/concurrent/atomic/AtomicBoolean;)V

    .line 69
    :cond_16
    const-string p1, "SHA-256"

    invoke-static {p1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object p1

    const/high16 v0, 0x10000

    new-array v0, v0, [B

    const/4 v1, 0x0

    .line 70
    :try_start_21
    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, p2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_26
    .catchall {:try_start_21 .. :try_end_26} :catchall_b3

    :goto_26
    :try_start_26
    invoke-virtual {v4, v0}, Ljava/io/InputStream;->read([B)I

    move-result v5
    :try_end_2a
    .catchall {:try_start_26 .. :try_end_2a} :catchall_ad

    const/4 v6, -0x1

    if-ne v5, v6, :cond_9a

    :try_start_2d
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_30
    .catchall {:try_start_2d .. :try_end_30} :catchall_b3

    .line 71
    invoke-virtual {p2}, Ljava/io/File;->length()J

    move-result-wide v4

    cmp-long v0, v4, v2

    if-nez v0, :cond_8f

    invoke-virtual {p1}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p1

    invoke-static {p1}, Lcom/quranoffline/preview/MushafiEditions;->hex([B)Ljava/lang/String;

    move-result-object p1

    const-string v0, "31a1dc0d0bc1019dfc0f488f9a48c585d0754dbf6fb735d6ac91807819d26aad"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8f

    .line 72
    :try_start_48
    invoke-static {p2}, Lcom/quranoffline/preview/MushafiEditions;->openPdf(Ljava/io/File;)Landroid/graphics/pdf/PdfRenderer;

    move-result-object p1
    :try_end_4c
    .catchall {:try_start_48 .. :try_end_4c} :catchall_85

    :try_start_4c
    invoke-virtual {p1}, Landroid/graphics/pdf/PdfRenderer;->getPageCount()I

    move-result v0
    :try_end_50
    .catchall {:try_start_4c .. :try_end_50} :catchall_7d

    const/16 v2, 0x20a

    if-ne v0, v2, :cond_72

    if-eqz p1, :cond_59

    :try_start_56
    invoke-virtual {p1}, Landroid/graphics/pdf/PdfRenderer;->close()V
    :try_end_59
    .catchall {:try_start_56 .. :try_end_59} :catchall_85

    .line 73
    :cond_59
    invoke-virtual {p3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-nez p1, :cond_6a

    invoke-direct {p0}, Lcom/quranoffline/preview/MushafiEditions;->destination()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p1

    if-eqz p1, :cond_6a

    return-void

    :cond_6a
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Could not save"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 72
    :cond_72
    :try_start_72
    invoke-virtual {p2}, Ljava/io/File;->delete()Z

    new-instance p2, Ljava/io/IOException;

    const-string p3, "Invalid page count"

    invoke-direct {p2, p3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2
    :try_end_7d
    .catchall {:try_start_72 .. :try_end_7d} :catchall_7d

    :catchall_7d
    move-exception p2

    move-object v1, p2

    if-eqz p1, :cond_84

    :try_start_81
    invoke-virtual {p1}, Landroid/graphics/pdf/PdfRenderer;->close()V

    :cond_84
    throw v1
    :try_end_85
    .catchall {:try_start_81 .. :try_end_85} :catchall_85

    :catchall_85
    move-exception p1

    if-eqz v1, :cond_8e

    if-eq v1, p1, :cond_8d

    invoke-virtual {v1, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_8d
    move-object p1, v1

    :cond_8e
    throw p1

    .line 71
    :cond_8f
    invoke-virtual {p2}, Ljava/io/File;->delete()Z

    new-instance p1, Ljava/io/IOException;

    const-string p2, "Unexpected PDF edition"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 70
    :cond_9a
    :try_start_9a
    invoke-virtual {p3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v6

    if-nez v6, :cond_a5

    const/4 v6, 0x0

    invoke-virtual {p1, v0, v6, v5}, Ljava/security/MessageDigest;->update([BII)V

    goto :goto_26

    :cond_a5
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Cancelled"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_ad
    .catchall {:try_start_9a .. :try_end_ad} :catchall_ad

    :catchall_ad
    move-exception p1

    move-object v1, p1

    :try_start_af
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    throw v1
    :try_end_b3
    .catchall {:try_start_af .. :try_end_b3} :catchall_b3

    :catchall_b3
    move-exception p1

    if-eqz v1, :cond_bc

    if-eq v1, p1, :cond_bb

    invoke-virtual {v1, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_bb
    move-object p1, v1

    :cond_bc
    throw p1

    .line 67
    :cond_bd
    invoke-virtual {p2}, Ljava/io/File;->delete()Z

    new-instance p1, Ljava/io/IOException;

    const-string p2, "Invalid partial file"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public cancelPdf(Lcom/getcapacitor/PluginCall;)V
    .registers 4
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 53
    iget-object v0, p0, Lcom/quranoffline/preview/MushafiEditions;->active:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    if-eqz v0, :cond_e

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    :cond_e
    invoke-virtual {p0, p1}, Lcom/quranoffline/preview/MushafiEditions;->status(Lcom/getcapacitor/PluginCall;)V

    return-void
.end method

.method public downloadPdf(Lcom/getcapacitor/PluginCall;)V
    .registers 5
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 55
    invoke-direct {p0}, Lcom/quranoffline/preview/MushafiEditions;->approved()Z

    move-result v0

    if-nez v0, :cond_c

    const-string v0, "Distribution not enabled"

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    return-void

    :cond_c
    invoke-direct {p0}, Lcom/quranoffline/preview/MushafiEditions;->ready()Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-virtual {p0, p1}, Lcom/quranoffline/preview/MushafiEditions;->status(Lcom/getcapacitor/PluginCall;)V

    return-void

    .line 56
    :cond_16
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iget-object v1, p0, Lcom/quranoffline/preview/MushafiEditions;->active:Ljava/util/concurrent/atomic/AtomicReference;

    const/4 v2, 0x0

    invoke-static {v1, v2, v0}, Lcom/quranoffline/preview/MushafiAdhan$$ExternalSyntheticBackportWithForwarding0;->m(Ljava/util/concurrent/atomic/AtomicReference;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2a

    const-string v0, "A download is already in progress"

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    return-void

    .line 57
    :cond_2a
    iget-object v1, p0, Lcom/quranoffline/preview/MushafiEditions;->work:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/quranoffline/preview/MushafiEditions$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, v0, p1}, Lcom/quranoffline/preview/MushafiEditions$$ExternalSyntheticLambda2;-><init>(Lcom/quranoffline/preview/MushafiEditions;Ljava/util/concurrent/atomic/AtomicBoolean;Lcom/getcapacitor/PluginCall;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$0$com-quranoffline-preview-MushafiEditions(Ljava/util/concurrent/atomic/AtomicBoolean;Lcom/getcapacitor/PluginCall;)V
    .registers 14

    .line 58
    const-string v0, "Cancelled"

    const-string v1, "mushafi-shamrli-1431-v1.part"

    const/4 v2, 0x0

    :try_start_5
    invoke-virtual {p0}, Lcom/quranoffline/preview/MushafiEditions;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v3

    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v3, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 59
    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v5

    const-wide/32 v7, 0x7ab8ffa

    cmp-long v5, v5, v7

    if-lez v5, :cond_20

    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 60
    :cond_20
    invoke-virtual {v3}, Ljava/io/File;->getUsableSpace()J

    move-result-wide v5

    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v9

    sub-long/2addr v7, v9

    const-wide/16 v9, 0x0

    invoke-static {v9, v10, v7, v8}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v7

    const-wide/32 v9, 0xb71b00

    add-long/2addr v7, v9

    cmp-long v3, v5, v7

    if-ltz v3, :cond_7d

    .line 61
    sget-object v3, Lcom/quranoffline/preview/MushafiEditions;->ORIGINS:[Ljava/lang/String;

    array-length v5, v3

    const/4 v6, 0x0

    move-object v7, v2

    const/4 v9, 0x0

    :goto_3d
    if-lt v6, v5, :cond_40

    goto :goto_61

    :cond_40
    aget-object v7, v3, v6
    :try_end_42
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_42} :catch_85

    :try_start_42
    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v8

    if-nez v8, :cond_70

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v8, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v7, "/4/items/mushaf-shamrley/%D9%85%D8%B5%D8%AD%D9%81%20%D8%A7%D9%84%D8%B4%D9%85%D8%B1%D9%84%D9%8A%20%D8%A7%D9%84%D8%A7%D8%B5%D8%AF%D8%A7%D8%B1%20%D8%A7%D9%84%D8%AB%D8%A7%D9%86%D9%8A.pdf"

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/quranoffline/preview/MushafiEditions;->probe(Ljava/lang/String;)V

    invoke-direct {p0, v7, v4, p1}, Lcom/quranoffline/preview/MushafiEditions;->save(Ljava/lang/String;Ljava/io/File;Ljava/util/concurrent/atomic/AtomicBoolean;)V
    :try_end_60
    .catch Ljava/io/IOException; {:try_start_42 .. :try_end_60} :catch_76
    .catch Ljava/lang/Exception; {:try_start_42 .. :try_end_60} :catch_85

    move-object v7, v2

    :goto_61
    if-nez v7, :cond_6c

    .line 64
    iget-object v0, p0, Lcom/quranoffline/preview/MushafiEditions;->active:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-static {v0, p1, v2}, Lcom/quranoffline/preview/MushafiAdhan$$ExternalSyntheticBackportWithForwarding0;->m(Ljava/util/concurrent/atomic/AtomicReference;Ljava/lang/Object;Ljava/lang/Object;)Z

    invoke-virtual {p0, p2}, Lcom/quranoffline/preview/MushafiEditions;->status(Lcom/getcapacitor/PluginCall;)V

    return-void

    .line 62
    :cond_6c
    :try_start_6c
    if-eqz v9, :cond_6f

    throw v9

    :cond_6f
    throw v7
    :try_end_70
    .catch Ljava/lang/Exception; {:try_start_6c .. :try_end_70} :catch_85

    .line 61
    :cond_70
    :try_start_70
    new-instance v7, Ljava/io/IOException;

    invoke-direct {v7, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v7
    :try_end_76
    .catch Ljava/io/IOException; {:try_start_70 .. :try_end_76} :catch_76
    .catch Ljava/lang/Exception; {:try_start_70 .. :try_end_76} :catch_85

    :catch_76
    move-exception v7

    if-nez v9, :cond_7a

    move-object v9, v7

    :cond_7a
    add-int/lit8 v6, v6, 0x1

    goto :goto_3d

    .line 60
    :cond_7d
    :try_start_7d
    new-instance v3, Ljava/io/IOException;

    const-string v4, "Insufficient space"

    invoke-direct {v3, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v3
    :try_end_85
    .catch Ljava/lang/Exception; {:try_start_7d .. :try_end_85} :catch_85

    .line 63
    :catch_85
    move-exception v10

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v3

    if-eqz v3, :cond_9c

    new-instance v3, Ljava/io/File;

    invoke-virtual {p0}, Lcom/quranoffline/preview/MushafiEditions;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v4

    invoke-direct {v3, v4, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    :cond_9c
    iget-object v1, p0, Lcom/quranoffline/preview/MushafiEditions;->active:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-static {v1, p1, v2}, Lcom/quranoffline/preview/MushafiAdhan$$ExternalSyntheticBackportWithForwarding0;->m(Ljava/util/concurrent/atomic/AtomicReference;Ljava/lang/Object;Ljava/lang/Object;)Z

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-eqz p1, :cond_a8

    goto :goto_ac

    :cond_a8
    invoke-static {v10}, Lcom/quranoffline/preview/MushafiEditions;->pdfError(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    :goto_ac
    invoke-virtual {p2, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$1$com-quranoffline-preview-MushafiEditions(Ljava/lang/Integer;ZLcom/getcapacitor/PluginCall;)V
    .registers 10

    .line 98
    :try_start_0
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lcom/quranoffline/preview/MushafiEditions;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "mushafi-shamrli-pdf-v1"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_2a

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-nez v1, :cond_2a

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_22

    goto :goto_2a

    :cond_22
    new-instance p1, Ljava/io/IOException;

    const-string p2, "No cache"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 99
    :cond_2a
    :goto_2a
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "page-"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, "-"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p2, :cond_40

    const-string v3, "detail"

    goto :goto_42

    :cond_40
    const-string v3, "fit"

    :goto_42
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ".png"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-nez v2, :cond_5e

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-direct {p0, v2, p2, v1}, Lcom/quranoffline/preview/MushafiEditions;->renderPage(IZLjava/io/File;)V

    :cond_5e
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/io/File;->setLastModified(J)Z

    .line 100
    new-instance p2, Lcom/quranoffline/preview/MushafiEditions$$ExternalSyntheticLambda0;

    invoke-direct {p2}, Lcom/quranoffline/preview/MushafiEditions$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {v0, p2}, Ljava/io/File;->listFiles(Ljava/io/FilenameFilter;)[Ljava/io/File;

    move-result-object p2

    if-eqz p2, :cond_9c

    array-length v0, p2

    const/4 v2, 0x6

    if-le v0, v2, :cond_9c

    new-instance v0, Lcom/quranoffline/preview/MushafiEditions$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/quranoffline/preview/MushafiEditions$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {v0}, Ljava/util/Comparator;->comparingLong(Ljava/util/function/ToLongFunction;)Ljava/util/Comparator;

    move-result-object v0

    invoke-static {p2, v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    array-length v0, p2

    sub-int/2addr v0, v2

    array-length v2, p2

    const/4 v3, 0x0

    :goto_84
    if-lt v3, v2, :cond_87

    goto :goto_9c

    :cond_87
    aget-object v4, p2, v3

    if-lez v0, :cond_99

    invoke-virtual {v4, v1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_99

    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    move-result v4

    if-eqz v4, :cond_99

    add-int/lit8 v0, v0, -0x1

    :cond_99
    add-int/lit8 v3, v3, 0x1

    goto :goto_84

    .line 101
    :cond_9c
    :goto_9c
    new-instance p2, Lcom/getcapacitor/JSObject;

    invoke-direct {p2}, Lcom/getcapacitor/JSObject;-><init>()V

    const-string v0, "file"

    invoke-static {v1}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v0, v1}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    move-result-object p2

    const-string v0, "page"

    invoke-virtual {p2, v0, p1}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/getcapacitor/JSObject;

    move-result-object p1

    invoke-virtual {p3, p1}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V
    :try_end_b8
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_b8} :catch_b9
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_b8} :catch_b9

    return-void

    .line 102
    :catch_b9
    const-string p1, "Could not render this page"

    invoke-virtual {p3, p1}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    return-void
.end method

.method public renderPdfPage(Lcom/getcapacitor/PluginCall;)V
    .registers 6
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 95
    invoke-direct {p0}, Lcom/quranoffline/preview/MushafiEditions;->approved()Z

    move-result v0

    if-eqz v0, :cond_42

    invoke-direct {p0}, Lcom/quranoffline/preview/MushafiEditions;->ready()Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_42

    .line 96
    :cond_d
    const-string v0, "page"

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->getInt(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v2, "detail"

    invoke-virtual {p1, v2}, Lcom/getcapacitor/PluginCall;->getBoolean(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v0, :cond_3c

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/4 v3, 0x1

    if-lt v2, v3, :cond_3c

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/16 v3, 0x20a

    if-le v2, v3, :cond_31

    goto :goto_3c

    .line 97
    :cond_31
    iget-object v2, p0, Lcom/quranoffline/preview/MushafiEditions;->work:Ljava/util/concurrent/ExecutorService;

    new-instance v3, Lcom/quranoffline/preview/MushafiEditions$$ExternalSyntheticLambda3;

    invoke-direct {v3, p0, v0, v1, p1}, Lcom/quranoffline/preview/MushafiEditions$$ExternalSyntheticLambda3;-><init>(Lcom/quranoffline/preview/MushafiEditions;Ljava/lang/Integer;ZLcom/getcapacitor/PluginCall;)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void

    .line 96
    :cond_3c
    :goto_3c
    const-string v0, "Invalid PDF page"

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    return-void

    .line 95
    :cond_42
    :goto_42
    const-string v0, "PDF not saved"

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    return-void
.end method

.method public status(Lcom/getcapacitor/PluginCall;)V
    .registers 6
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 52
    invoke-direct {p0}, Lcom/quranoffline/preview/MushafiEditions;->approved()Z

    move-result v0

    new-instance v1, Lcom/getcapacitor/JSObject;

    invoke-direct {v1}, Lcom/getcapacitor/JSObject;-><init>()V

    const-string v2, "allowed"

    invoke-virtual {v1, v2, v0}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    move-result-object v1

    if-eqz v0, :cond_19

    invoke-direct {p0}, Lcom/quranoffline/preview/MushafiEditions;->ready()Z

    move-result v0

    if-eqz v0, :cond_19

    const/4 v0, 0x1

    goto :goto_1a

    :cond_19
    const/4 v0, 0x0

    :goto_1a
    const-string v2, "saved"

    invoke-virtual {v1, v2, v0}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    move-result-object v0

    const-string v1, "bytes"

    const-wide/32 v2, 0x7ab8ffa

    invoke-virtual {v0, v1, v2, v3}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;J)Lcom/getcapacitor/JSObject;

    move-result-object v0

    const-string v1, "pages"

    const/16 v2, 0x20a

    invoke-virtual {v0, v1, v2}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;I)Lcom/getcapacitor/JSObject;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/quranoffline/preview/MushafiEditions;->progress(Lcom/getcapacitor/JSObject;)V

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V

    return-void
.end method
