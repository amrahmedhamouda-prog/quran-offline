.class final Lcom/quranoffline/preview/AndroidStartup;
.super Ljava/lang/Object;
.source "AndroidStartup.java"


# static fields
.field private static final CHECK_INTERVAL_MS:J = 0x30L

.field static final MAX_HOLD_MS:J = 0x708L

.field static final READY:Ljava/lang/String; = "Boolean(location.origin === \'https://localhost\' && document.body && document.body.dataset.mglassView && !document.documentElement.hasAttribute(\'data-mshf-boot\') && document.querySelector(\'#view\')?.firstElementChild)"


# instance fields
.field private final activity:Lcom/quranoffline/preview/MainActivity;

.field private cover:Landroid/window/SplashScreenView;

.field private done:Z

.field private final inspect:Ljava/lang/Runnable;

.field private final main:Landroid/os/Handler;

.field private final system:Landroid/window/SplashScreen;

.field private final timeout:Ljava/lang/Runnable;

.field private web:Landroid/webkit/WebView;


# direct methods
.method public static synthetic $r8$lambda$HDEXPrkF_7mbSMu3eGnOcZct2Yc(Lcom/quranoffline/preview/AndroidStartup;Landroid/window/SplashScreenView;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/quranoffline/preview/AndroidStartup;->start(Landroid/window/SplashScreenView;)V

    return-void
.end method

.method public static synthetic $r8$lambda$T1yDi2Lcmv_1n3F41OtaoM74jTI(Lcom/quranoffline/preview/AndroidStartup;)V
    .registers 1

    invoke-direct {p0}, Lcom/quranoffline/preview/AndroidStartup;->inspect()V

    return-void
.end method

.method public static synthetic $r8$lambda$zr7CTLBPJhZgOWn-pE_oEc7KvQE(Lcom/quranoffline/preview/AndroidStartup;)V
    .registers 1

    invoke-direct {p0}, Lcom/quranoffline/preview/AndroidStartup;->finish()V

    return-void
.end method

.method private constructor <init>(Lcom/quranoffline/preview/MainActivity;)V
    .registers 4

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/quranoffline/preview/AndroidStartup;->main:Landroid/os/Handler;

    .line 23
    new-instance v0, Lcom/quranoffline/preview/AndroidStartup$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/quranoffline/preview/AndroidStartup$$ExternalSyntheticLambda1;-><init>(Lcom/quranoffline/preview/AndroidStartup;)V

    iput-object v0, p0, Lcom/quranoffline/preview/AndroidStartup;->timeout:Ljava/lang/Runnable;

    .line 24
    new-instance v0, Lcom/quranoffline/preview/AndroidStartup$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/quranoffline/preview/AndroidStartup$$ExternalSyntheticLambda3;-><init>(Lcom/quranoffline/preview/AndroidStartup;)V

    iput-object v0, p0, Lcom/quranoffline/preview/AndroidStartup;->inspect:Ljava/lang/Runnable;

    .line 41
    iput-object p1, p0, Lcom/quranoffline/preview/AndroidStartup;->activity:Lcom/quranoffline/preview/MainActivity;

    .line 42
    invoke-virtual {p1}, Lcom/quranoffline/preview/MainActivity;->getSplashScreen()Landroid/window/SplashScreen;

    move-result-object p1

    iput-object p1, p0, Lcom/quranoffline/preview/AndroidStartup;->system:Landroid/window/SplashScreen;

    return-void
.end method

.method static synthetic access$0(Lcom/quranoffline/preview/AndroidStartup;)Z
    .registers 1

    .line 27
    iget-boolean p0, p0, Lcom/quranoffline/preview/AndroidStartup;->done:Z

    return p0
.end method

.method static synthetic access$1(Lcom/quranoffline/preview/AndroidStartup;)Landroid/webkit/WebView;
    .registers 1

    .line 26
    iget-object p0, p0, Lcom/quranoffline/preview/AndroidStartup;->web:Landroid/webkit/WebView;

    return-object p0
.end method

.method static synthetic access$2(Lcom/quranoffline/preview/AndroidStartup;)Ljava/lang/Runnable;
    .registers 1

    .line 23
    iget-object p0, p0, Lcom/quranoffline/preview/AndroidStartup;->timeout:Ljava/lang/Runnable;

    return-object p0
.end method

.method static attach(Lcom/quranoffline/preview/MainActivity;)Ljava/lang/Runnable;
    .registers 3

    .line 31
    :try_start_0
    new-instance v0, Lcom/quranoffline/preview/AndroidStartup;

    invoke-direct {v0, p0}, Lcom/quranoffline/preview/AndroidStartup;-><init>(Lcom/quranoffline/preview/MainActivity;)V

    .line 32
    iget-object p0, v0, Lcom/quranoffline/preview/AndroidStartup;->system:Landroid/window/SplashScreen;

    new-instance v1, Lcom/quranoffline/preview/AndroidStartup$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0}, Lcom/quranoffline/preview/AndroidStartup$$ExternalSyntheticLambda0;-><init>(Lcom/quranoffline/preview/AndroidStartup;)V

    invoke-interface {p0, v1}, Landroid/window/SplashScreen;->setOnExitAnimationListener(Landroid/window/SplashScreen$OnExitAnimationListener;)V

    .line 33
    new-instance p0, Lcom/quranoffline/preview/AndroidStartup$$ExternalSyntheticLambda1;

    invoke-direct {p0, v0}, Lcom/quranoffline/preview/AndroidStartup$$ExternalSyntheticLambda1;-><init>(Lcom/quranoffline/preview/AndroidStartup;)V
    :try_end_14
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_14} :catch_15

    return-object p0

    :catch_15
    const/4 p0, 0x0

    return-object p0
.end method

.method private finish()V
    .registers 3

    .line 80
    iget-boolean v0, p0, Lcom/quranoffline/preview/AndroidStartup;->done:Z

    if-eqz v0, :cond_5

    goto :goto_33

    :cond_5
    const/4 v0, 0x1

    .line 81
    iput-boolean v0, p0, Lcom/quranoffline/preview/AndroidStartup;->done:Z

    .line 82
    iget-object v0, p0, Lcom/quranoffline/preview/AndroidStartup;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/quranoffline/preview/AndroidStartup;->timeout:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 83
    iget-object v0, p0, Lcom/quranoffline/preview/AndroidStartup;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/quranoffline/preview/AndroidStartup;->inspect:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 84
    iget-object v0, p0, Lcom/quranoffline/preview/AndroidStartup;->cover:Landroid/window/SplashScreenView;

    const/4 v1, 0x0

    .line 85
    iput-object v1, p0, Lcom/quranoffline/preview/AndroidStartup;->cover:Landroid/window/SplashScreenView;

    .line 86
    iput-object v1, p0, Lcom/quranoffline/preview/AndroidStartup;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_2c

    .line 87
    :try_start_1f
    invoke-virtual {v0}, Landroid/window/SplashScreenView;->remove()V
    :try_end_22
    .catchall {:try_start_1f .. :try_end_22} :catchall_23

    goto :goto_2c

    :catchall_23
    move-exception v1

    if-nez v0, :cond_2b

    .line 91
    iget-object v0, p0, Lcom/quranoffline/preview/AndroidStartup;->system:Landroid/window/SplashScreen;

    invoke-interface {v0}, Landroid/window/SplashScreen;->clearOnExitAnimationListener()V

    .line 92
    :cond_2b
    throw v1

    :cond_2c
    :goto_2c
    if-nez v0, :cond_33

    .line 91
    iget-object v0, p0, Lcom/quranoffline/preview/AndroidStartup;->system:Landroid/window/SplashScreen;

    invoke-interface {v0}, Landroid/window/SplashScreen;->clearOnExitAnimationListener()V

    :cond_33
    :goto_33
    return-void
.end method

.method private inspect()V
    .registers 4

    .line 56
    iget-boolean v0, p0, Lcom/quranoffline/preview/AndroidStartup;->done:Z

    if-eqz v0, :cond_5

    goto :goto_15

    .line 58
    :cond_5
    :try_start_5
    iget-object v0, p0, Lcom/quranoffline/preview/AndroidStartup;->web:Landroid/webkit/WebView;

    const-string v1, "Boolean(location.origin === \'https://localhost\' && document.body && document.body.dataset.mglassView && !document.documentElement.hasAttribute(\'data-mshf-boot\') && document.querySelector(\'#view\')?.firstElementChild)"

    new-instance v2, Lcom/quranoffline/preview/AndroidStartup$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0}, Lcom/quranoffline/preview/AndroidStartup$$ExternalSyntheticLambda2;-><init>(Lcom/quranoffline/preview/AndroidStartup;)V

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    :try_end_11
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_11} :catch_12

    return-void

    .line 63
    :catch_12
    invoke-direct {p0}, Lcom/quranoffline/preview/AndroidStartup;->finish()V

    :goto_15
    return-void
.end method

.method private start(Landroid/window/SplashScreenView;)V
    .registers 5

    .line 46
    iget-boolean v0, p0, Lcom/quranoffline/preview/AndroidStartup;->done:Z

    if-eqz v0, :cond_8

    invoke-virtual {p1}, Landroid/window/SplashScreenView;->remove()V

    return-void

    .line 47
    :cond_8
    iput-object p1, p0, Lcom/quranoffline/preview/AndroidStartup;->cover:Landroid/window/SplashScreenView;

    .line 48
    iget-object p1, p0, Lcom/quranoffline/preview/AndroidStartup;->main:Landroid/os/Handler;

    iget-object v0, p0, Lcom/quranoffline/preview/AndroidStartup;->timeout:Ljava/lang/Runnable;

    const-wide/16 v1, 0x708

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 49
    iget-object p1, p0, Lcom/quranoffline/preview/AndroidStartup;->activity:Lcom/quranoffline/preview/MainActivity;

    invoke-virtual {p1}, Lcom/quranoffline/preview/MainActivity;->getBridge()Lcom/getcapacitor/Bridge;

    move-result-object p1

    if-nez p1, :cond_1d

    const/4 p1, 0x0

    goto :goto_21

    .line 50
    :cond_1d
    invoke-virtual {p1}, Lcom/getcapacitor/Bridge;->getWebView()Landroid/webkit/WebView;

    move-result-object p1

    :goto_21
    iput-object p1, p0, Lcom/quranoffline/preview/AndroidStartup;->web:Landroid/webkit/WebView;

    if-nez p1, :cond_29

    .line 51
    invoke-direct {p0}, Lcom/quranoffline/preview/AndroidStartup;->finish()V

    return-void

    .line 52
    :cond_29
    invoke-direct {p0}, Lcom/quranoffline/preview/AndroidStartup;->inspect()V

    return-void
.end method

.method private waitForDraw()V
    .registers 5

    .line 68
    :try_start_0
    iget-object v0, p0, Lcom/quranoffline/preview/AndroidStartup;->web:Landroid/webkit/WebView;

    new-instance v1, Lcom/quranoffline/preview/AndroidStartup$1;

    invoke-direct {v1, p0}, Lcom/quranoffline/preview/AndroidStartup$1;-><init>(Lcom/quranoffline/preview/AndroidStartup;)V

    const-wide/16 v2, 0x0

    invoke-virtual {v0, v2, v3, v1}, Landroid/webkit/WebView;->postVisualStateCallback(JLandroid/webkit/WebView$VisualStateCallback;)V
    :try_end_c
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_c} :catch_d

    return-void

    .line 76
    :catch_d
    invoke-direct {p0}, Lcom/quranoffline/preview/AndroidStartup;->finish()V

    return-void
.end method


# virtual methods
.method synthetic lambda$4$com-quranoffline-preview-AndroidStartup(Ljava/lang/String;)V
    .registers 5

    .line 59
    iget-boolean v0, p0, Lcom/quranoffline/preview/AndroidStartup;->done:Z

    if-eqz v0, :cond_5

    return-void

    .line 60
    :cond_5
    const-string v0, "true"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_11

    invoke-direct {p0}, Lcom/quranoffline/preview/AndroidStartup;->waitForDraw()V

    return-void

    .line 61
    :cond_11
    iget-object p1, p0, Lcom/quranoffline/preview/AndroidStartup;->main:Landroid/os/Handler;

    iget-object v0, p0, Lcom/quranoffline/preview/AndroidStartup;->inspect:Ljava/lang/Runnable;

    const-wide/16 v1, 0x30

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
