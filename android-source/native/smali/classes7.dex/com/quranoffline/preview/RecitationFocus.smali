.class final Lcom/quranoffline/preview/RecitationFocus;
.super Ljava/lang/Object;
.source "RecitationFocus.java"


# instance fields
.field private granted:Z

.field private wantPlayback:Z


# direct methods
.method constructor <init>()V
    .registers 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method awaiting()Z
    .registers 2

    .line 12
    iget-boolean v0, p0, Lcom/quranoffline/preview/RecitationFocus;->wantPlayback:Z

    if-eqz v0, :cond_a

    iget-boolean v0, p0, Lcom/quranoffline/preview/RecitationFocus;->granted:Z

    if-nez v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method clear()V
    .registers 2

    .line 10
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/quranoffline/preview/RecitationFocus;->wantPlayback:Z

    iput-boolean v0, p0, Lcom/quranoffline/preview/RecitationFocus;->granted:Z

    return-void
.end method

.method granted()V
    .registers 2

    .line 7
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/quranoffline/preview/RecitationFocus;->granted:Z

    return-void
.end method

.method permanentLoss()V
    .registers 1

    .line 9
    invoke-virtual {p0}, Lcom/quranoffline/preview/RecitationFocus;->clear()V

    return-void
.end method

.method shouldPlay()Z
    .registers 2

    .line 11
    iget-boolean v0, p0, Lcom/quranoffline/preview/RecitationFocus;->wantPlayback:Z

    if-eqz v0, :cond_a

    iget-boolean v0, p0, Lcom/quranoffline/preview/RecitationFocus;->granted:Z

    if-eqz v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method transientLoss()V
    .registers 2

    .line 8
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/quranoffline/preview/RecitationFocus;->granted:Z

    return-void
.end method

.method userPlay()V
    .registers 2

    .line 6
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/quranoffline/preview/RecitationFocus;->wantPlayback:Z

    return-void
.end method
