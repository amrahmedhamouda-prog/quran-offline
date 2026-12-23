.class public final Lcom/quranoffline/preview/MushafiReaderChrome;
.super Lcom/getcapacitor/Plugin;
.source "MushafiReaderChrome.java"


# annotations
.annotation runtime Lcom/getcapacitor/annotation/CapacitorPlugin;
    name = "MushafiReaderChrome"
    permissions = {}
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/quranoffline/preview/MushafiReaderChrome$BarBackdrop;
    }
.end annotation


# instance fields
.field private backdrop:Lcom/quranoffline/preview/MushafiReaderChrome$BarBackdrop;

.field private bottom:I

.field private ready:Z

.field private top:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 23
    invoke-direct {p0}, Lcom/getcapacitor/Plugin;-><init>()V

    return-void
.end method

.method private apply(Landroid/view/Window;)V
    .registers 12

    .line 48
    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 49
    iget v1, p0, Lcom/quranoffline/preview/MushafiReaderChrome;->top:I

    invoke-static {v1}, Lcom/quranoffline/preview/MushafiReaderChrome;->darkIcons(I)Z

    move-result v1

    iget v2, p0, Lcom/quranoffline/preview/MushafiReaderChrome;->bottom:I

    invoke-static {v2}, Lcom/quranoffline/preview/MushafiReaderChrome;->darkIcons(I)Z

    move-result v2

    .line 50
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1a

    if-ge v3, v4, :cond_1c

    if-eqz v2, :cond_1c

    const v3, -0xd9cdd2

    goto :goto_1e

    :cond_1c
    iget v3, p0, Lcom/quranoffline/preview/MushafiReaderChrome;->bottom:I

    .line 51
    :goto_1e
    iget-object v5, p0, Lcom/quranoffline/preview/MushafiReaderChrome;->backdrop:Lcom/quranoffline/preview/MushafiReaderChrome$BarBackdrop;

    if-nez v5, :cond_59

    .line 52
    new-instance v5, Lcom/quranoffline/preview/MushafiReaderChrome$BarBackdrop;

    invoke-direct {v5, v0}, Lcom/quranoffline/preview/MushafiReaderChrome$BarBackdrop;-><init>(Landroid/view/View;)V

    iput-object v5, p0, Lcom/quranoffline/preview/MushafiReaderChrome;->backdrop:Lcom/quranoffline/preview/MushafiReaderChrome$BarBackdrop;

    .line 53
    invoke-virtual {v0}, Landroid/view/View;->getPaddingLeft()I

    move-result v5

    invoke-virtual {v0}, Landroid/view/View;->getPaddingTop()I

    move-result v6

    invoke-virtual {v0}, Landroid/view/View;->getPaddingRight()I

    move-result v7

    invoke-virtual {v0}, Landroid/view/View;->getPaddingBottom()I

    move-result v8

    .line 54
    iget-object v9, p0, Lcom/quranoffline/preview/MushafiReaderChrome;->backdrop:Lcom/quranoffline/preview/MushafiReaderChrome$BarBackdrop;

    invoke-virtual {p1, v9}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 55
    invoke-virtual {v0}, Landroid/view/View;->getPaddingLeft()I

    move-result v9

    if-ne v5, v9, :cond_56

    invoke-virtual {v0}, Landroid/view/View;->getPaddingTop()I

    move-result v9

    if-ne v6, v9, :cond_56

    invoke-virtual {v0}, Landroid/view/View;->getPaddingRight()I

    move-result v9

    if-ne v7, v9, :cond_56

    invoke-virtual {v0}, Landroid/view/View;->getPaddingBottom()I

    move-result v9

    if-eq v8, v9, :cond_59

    :cond_56
    invoke-virtual {v0, v5, v6, v7, v8}, Landroid/view/View;->setPadding(IIII)V

    .line 57
    :cond_59
    iget-object v5, p0, Lcom/quranoffline/preview/MushafiReaderChrome;->backdrop:Lcom/quranoffline/preview/MushafiReaderChrome$BarBackdrop;

    iget v6, p0, Lcom/quranoffline/preview/MushafiReaderChrome;->top:I

    invoke-virtual {v5, v6, v3}, Lcom/quranoffline/preview/MushafiReaderChrome$BarBackdrop;->update(II)V

    .line 58
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x23

    if-ge v5, v6, :cond_7c

    const/high16 v5, -0x80000000

    .line 59
    invoke-virtual {p1, v5}, Landroid/view/Window;->addFlags(I)V

    .line 60
    iget v5, p0, Lcom/quranoffline/preview/MushafiReaderChrome;->top:I

    invoke-virtual {p1, v5}, Landroid/view/Window;->setStatusBarColor(I)V

    invoke-virtual {p1, v3}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 61
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x1c

    if-lt v5, v6, :cond_7c

    invoke-virtual {p1, v3}, Landroid/view/Window;->setNavigationBarDividerColor(I)V

    .line 63
    :cond_7c
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x1d

    const/4 v6, 0x0

    if-lt v3, v5, :cond_89

    invoke-virtual {p1, v6}, Landroid/view/Window;->setStatusBarContrastEnforced(Z)V

    invoke-virtual {p1, v6}, Landroid/view/Window;->setNavigationBarContrastEnforced(Z)V

    .line 64
    :cond_89
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x1e

    const/16 v7, 0x10

    if-lt v3, v5, :cond_a7

    .line 65
    invoke-virtual {p1}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object p1

    if-eqz p1, :cond_a6

    if-eqz v1, :cond_9c

    const/16 v0, 0x8

    goto :goto_9d

    :cond_9c
    move v0, v6

    :goto_9d
    if-eqz v2, :cond_a0

    move v6, v7

    :cond_a0
    or-int/2addr v0, v6

    const/16 v1, 0x18

    .line 68
    invoke-interface {p1, v0, v1}, Landroid/view/WindowInsetsController;->setSystemBarsAppearance(II)V

    :cond_a6
    return-void

    .line 71
    :cond_a7
    invoke-virtual {v0}, Landroid/view/View;->getSystemUiVisibility()I

    move-result p1

    and-int/lit16 p1, p1, -0x2001

    if-eqz v1, :cond_b2

    const/16 v1, 0x2000

    goto :goto_b3

    :cond_b2
    move v1, v6

    :goto_b3
    or-int/2addr p1, v1

    .line 73
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v1, v4, :cond_be

    and-int/lit8 p1, p1, -0x11

    if-eqz v2, :cond_bd

    move v6, v7

    :cond_bd
    or-int/2addr p1, v6

    .line 74
    :cond_be
    invoke-virtual {v0, p1}, Landroid/view/View;->setSystemUiVisibility(I)V

    return-void
.end method

.method private static channel(I)D
    .registers 5

    int-to-double v0, p0

    const-wide v2, 0x406fe00000000000L    # 255.0

    div-double/2addr v0, v2

    const-wide v2, 0x3fa4b5dcc63f1412L    # 0.04045

    cmpg-double p0, v0, v2

    if-gtz p0, :cond_17

    const-wide v2, 0x4029d70a3d70a3d7L    # 12.92

    div-double/2addr v0, v2

    return-wide v0

    :cond_17
    const-wide v2, 0x3fac28f5c28f5c29L    # 0.055

    add-double/2addr v0, v2

    const-wide v2, 0x3ff0e147ae147ae1L    # 1.055

    div-double/2addr v0, v2

    const-wide v2, 0x4003333333333333L    # 2.4

    .line 46
    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    return-wide v0
.end method

.method static color(Ljava/lang/String;)I
    .registers 2

    if-eqz p0, :cond_19

    .line 41
    const-string v0, "#[0-9a-fA-F]{6}"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_19

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x10

    invoke-static {p0, v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result p0

    const/high16 v0, -0x1000000

    or-int/2addr p0, v0

    return p0

    :cond_19
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0
.end method

.method static darkIcons(I)Z
    .registers 9

    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    .line 43
    invoke-static {v0}, Lcom/quranoffline/preview/MushafiReaderChrome;->channel(I)D

    move-result-wide v0

    shr-int/lit8 v2, p0, 0x8

    and-int/lit16 v2, v2, 0xff

    invoke-static {v2}, Lcom/quranoffline/preview/MushafiReaderChrome;->channel(I)D

    move-result-wide v2

    and-int/lit16 p0, p0, 0xff

    invoke-static {p0}, Lcom/quranoffline/preview/MushafiReaderChrome;->channel(I)D

    move-result-wide v4

    const-wide v6, 0x3fcb367a0f9096bcL    # 0.2126

    mul-double/2addr v0, v6

    const-wide v6, 0x3fe6e2eb1c432ca5L    # 0.7152

    mul-double/2addr v2, v6

    add-double/2addr v0, v2

    const-wide v2, 0x3fb27bb2fec56d5dL    # 0.0722

    mul-double/2addr v4, v2

    add-double/2addr v0, v4

    const-wide v2, 0x3fc6e978d4fdf3b6L    # 0.179

    cmpl-double p0, v0, v2

    if-lez p0, :cond_35

    const/4 p0, 0x1

    return p0

    :cond_35
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public apply(Lcom/getcapacitor/PluginCall;)V
    .registers 9
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 30
    :try_start_0
    const-string v0, "top"

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/quranoffline/preview/MushafiReaderChrome;->color(Ljava/lang/String;)I

    move-result v4

    const-string v0, "bottom"

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/quranoffline/preview/MushafiReaderChrome;->color(Ljava/lang/String;)I

    move-result v5

    .line 31
    invoke-virtual {p0}, Lcom/quranoffline/preview/MushafiReaderChrome;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v3

    new-instance v1, Lcom/quranoffline/preview/MushafiReaderChrome$$ExternalSyntheticLambda0;
    :try_end_1a
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_1a} :catch_25

    move-object v2, p0

    move-object v6, p1

    :try_start_1c
    invoke-direct/range {v1 .. v6}, Lcom/quranoffline/preview/MushafiReaderChrome$$ExternalSyntheticLambda0;-><init>(Lcom/quranoffline/preview/MushafiReaderChrome;Landroid/app/Activity;IILcom/getcapacitor/PluginCall;)V

    invoke-virtual {v3, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_22
    .catch Ljava/lang/RuntimeException; {:try_start_1c .. :try_end_22} :catch_23

    return-void

    :catch_23
    move-exception v0

    goto :goto_27

    :catch_25
    move-exception v0

    move-object v6, p1

    :goto_27
    move-object p1, v0

    .line 36
    const-string v0, "Invalid system bar colors"

    invoke-virtual {v6, v0, p1}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;Ljava/lang/Exception;)V

    return-void
.end method

.method protected handleOnResume()V
    .registers 4

    .line 39
    iget-boolean v0, p0, Lcom/quranoffline/preview/MushafiReaderChrome;->ready:Z

    if-eqz v0, :cond_18

    invoke-virtual {p0}, Lcom/quranoffline/preview/MushafiReaderChrome;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    new-instance v2, Lcom/quranoffline/preview/MushafiReaderChrome$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, v0}, Lcom/quranoffline/preview/MushafiReaderChrome$$ExternalSyntheticLambda1;-><init>(Lcom/quranoffline/preview/MushafiReaderChrome;Landroid/view/Window;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_18
    return-void
.end method

.method synthetic lambda$0$com-quranoffline-preview-MushafiReaderChrome(Landroid/app/Activity;IILcom/getcapacitor/PluginCall;)V
    .registers 6

    .line 32
    :try_start_0
    invoke-virtual {p1}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_1a

    invoke-virtual {p1}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1a

    .line 33
    iput p2, p0, Lcom/quranoffline/preview/MushafiReaderChrome;->top:I

    iput p3, p0, Lcom/quranoffline/preview/MushafiReaderChrome;->bottom:I

    const/4 p2, 0x1

    iput-boolean p2, p0, Lcom/quranoffline/preview/MushafiReaderChrome;->ready:Z

    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/quranoffline/preview/MushafiReaderChrome;->apply(Landroid/view/Window;)V

    .line 34
    :cond_1a
    invoke-virtual {p4}, Lcom/getcapacitor/PluginCall;->resolve()V
    :try_end_1d
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_1d} :catch_1e

    return-void

    :catch_1e
    move-exception p1

    const-string p2, "Could not update system bars"

    invoke-virtual {p4, p2, p1}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;Ljava/lang/Exception;)V

    return-void
.end method

.method synthetic lambda$1$com-quranoffline-preview-MushafiReaderChrome(Landroid/view/Window;)V
    .registers 3

    .line 39
    iget-boolean v0, p0, Lcom/quranoffline/preview/MushafiReaderChrome;->ready:Z

    if-eqz v0, :cond_11

    invoke-virtual {p0}, Lcom/quranoffline/preview/MushafiReaderChrome;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_11

    invoke-direct {p0, p1}, Lcom/quranoffline/preview/MushafiReaderChrome;->apply(Landroid/view/Window;)V

    :cond_11
    return-void
.end method
