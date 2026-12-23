.class public final synthetic Lcom/quranoffline/preview/DailyReminderStore$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/quranoffline/preview/DailyCalendar$Seen;


# instance fields
.field public final synthetic f$0:Landroid/content/SharedPreferences;


# direct methods
.method public synthetic constructor <init>(Landroid/content/SharedPreferences;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/quranoffline/preview/DailyReminderStore$$ExternalSyntheticLambda0;->f$0:Landroid/content/SharedPreferences;

    return-void
.end method


# virtual methods
.method public final contains(I)Z
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/quranoffline/preview/DailyReminderStore$$ExternalSyntheticLambda0;->f$0:Landroid/content/SharedPreferences;

    invoke-static {v0, p1}, Lcom/quranoffline/preview/DailyReminderStore;->lambda$0(Landroid/content/SharedPreferences;I)Z

    move-result p1

    return p1
.end method
