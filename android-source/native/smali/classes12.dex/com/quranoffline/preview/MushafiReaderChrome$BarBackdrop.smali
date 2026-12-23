.class final Lcom/quranoffline/preview/MushafiReaderChrome$BarBackdrop;
.super Landroid/graphics/drawable/Drawable;
.source "MushafiReaderChrome.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/quranoffline/preview/MushafiReaderChrome;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "BarBackdrop"
.end annotation


# instance fields
.field bottom:I

.field final brush:Landroid/graphics/Paint;

.field top:I

.field final view:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;)V
    .registers 3

    .line 80
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 79
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/quranoffline/preview/MushafiReaderChrome$BarBackdrop;->brush:Landroid/graphics/Paint;

    .line 80
    iput-object p1, p0, Lcom/quranoffline/preview/MushafiReaderChrome$BarBackdrop;->view:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .registers 12

    .line 83
    invoke-virtual {p0}, Lcom/quranoffline/preview/MushafiReaderChrome$BarBackdrop;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 84
    iget-object v1, p0, Lcom/quranoffline/preview/MushafiReaderChrome$BarBackdrop;->brush:Landroid/graphics/Paint;

    iget v2, p0, Lcom/quranoffline/preview/MushafiReaderChrome$BarBackdrop;->top:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, p0, Lcom/quranoffline/preview/MushafiReaderChrome$BarBackdrop;->brush:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 85
    iget-object v1, p0, Lcom/quranoffline/preview/MushafiReaderChrome$BarBackdrop;->view:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getPaddingBottom()I

    move-result v1

    .line 86
    iget-object v3, p0, Lcom/quranoffline/preview/MushafiReaderChrome$BarBackdrop;->view:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object v3

    if-eqz v3, :cond_36

    .line 87
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x1e

    if-lt v4, v5, :cond_36

    .line 88
    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v1

    invoke-virtual {v3, v1}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object v1

    .line 89
    iget v3, v1, Landroid/graphics/Insets;->bottom:I

    iget v4, v1, Landroid/graphics/Insets;->left:I

    iget v1, v1, Landroid/graphics/Insets;->right:I

    move v8, v1

    move v1, v3

    move v9, v4

    goto :goto_39

    :cond_36
    const/4 v4, 0x0

    move v8, v4

    move v9, v8

    .line 91
    :goto_39
    iget-object v3, p0, Lcom/quranoffline/preview/MushafiReaderChrome$BarBackdrop;->brush:Landroid/graphics/Paint;

    iget v4, p0, Lcom/quranoffline/preview/MushafiReaderChrome$BarBackdrop;->bottom:I

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    if-lez v1, :cond_5b

    .line 92
    iget v3, v0, Landroid/graphics/Rect;->left:I

    int-to-float v3, v3

    iget v4, v0, Landroid/graphics/Rect;->top:I

    iget v5, v0, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v5, v1

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float v4, v1

    iget v1, v0, Landroid/graphics/Rect;->right:I

    int-to-float v5, v1

    iget v1, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v6, v1

    iget-object v7, p0, Lcom/quranoffline/preview/MushafiReaderChrome$BarBackdrop;->brush:Landroid/graphics/Paint;

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    :cond_5b
    if-lez v9, :cond_76

    .line 93
    iget v1, v0, Landroid/graphics/Rect;->left:I

    int-to-float v3, v1

    iget v1, v0, Landroid/graphics/Rect;->top:I

    int-to-float v4, v1

    iget v1, v0, Landroid/graphics/Rect;->right:I

    iget v2, v0, Landroid/graphics/Rect;->left:I

    add-int/2addr v2, v9

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    int-to-float v5, v1

    iget v1, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v6, v1

    iget-object v7, p0, Lcom/quranoffline/preview/MushafiReaderChrome$BarBackdrop;->brush:Landroid/graphics/Paint;

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    :cond_76
    if-lez v8, :cond_91

    .line 94
    iget v1, v0, Landroid/graphics/Rect;->left:I

    iget v2, v0, Landroid/graphics/Rect;->right:I

    sub-int/2addr v2, v8

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float v3, v1

    iget v1, v0, Landroid/graphics/Rect;->top:I

    int-to-float v4, v1

    iget v1, v0, Landroid/graphics/Rect;->right:I

    int-to-float v5, v1

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v6, v0

    iget-object v7, p0, Lcom/quranoffline/preview/MushafiReaderChrome$BarBackdrop;->brush:Landroid/graphics/Paint;

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    :cond_91
    return-void
.end method

.method public getOpacity()I
    .registers 2

    const/4 v0, -0x1

    return v0
.end method

.method public setAlpha(I)V
    .registers 2

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .registers 2

    return-void
.end method

.method update(II)V
    .registers 3

    .line 81
    iput p1, p0, Lcom/quranoffline/preview/MushafiReaderChrome$BarBackdrop;->top:I

    iput p2, p0, Lcom/quranoffline/preview/MushafiReaderChrome$BarBackdrop;->bottom:I

    invoke-virtual {p0}, Lcom/quranoffline/preview/MushafiReaderChrome$BarBackdrop;->invalidateSelf()V

    return-void
.end method
