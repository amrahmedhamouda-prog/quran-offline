.class final Lcom/quranoffline/preview/AdhanPlan$Event;
.super Ljava/lang/Object;
.source "AdhanPlan.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/quranoffline/preview/AdhanPlan;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Event"
.end annotation


# instance fields
.field final at:J

.field final prayer:Ljava/lang/String;


# direct methods
.method constructor <init>(JLjava/lang/String;)V
    .registers 4

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/quranoffline/preview/AdhanPlan$Event;->at:J

    iput-object p3, p0, Lcom/quranoffline/preview/AdhanPlan$Event;->prayer:Ljava/lang/String;

    return-void
.end method
