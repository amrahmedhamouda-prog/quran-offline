.class final Lcom/quranoffline/preview/DailyCalendar$Slot;
.super Ljava/lang/Object;
.source "DailyCalendar.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/quranoffline/preview/DailyCalendar;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Slot"
.end annotation


# instance fields
.field final day:I

.field final time:J


# direct methods
.method constructor <init>(IJ)V
    .registers 4

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/quranoffline/preview/DailyCalendar$Slot;->day:I

    iput-wide p2, p0, Lcom/quranoffline/preview/DailyCalendar$Slot;->time:J

    return-void
.end method
