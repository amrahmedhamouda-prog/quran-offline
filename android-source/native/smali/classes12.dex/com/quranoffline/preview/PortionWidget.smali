.class public final Lcom/quranoffline/preview/PortionWidget;
.super Landroid/appwidget/AppWidgetProvider;
.source "PortionWidget.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 11
    invoke-direct {p0}, Landroid/appwidget/AppWidgetProvider;-><init>()V

    return-void
.end method

.method static declared-synchronized render(Landroid/content/Context;)V
    .registers 13

    const-class v0, Lcom/quranoffline/preview/PortionWidget;

    monitor-enter v0

    .line 14
    :try_start_3
    const-class v1, Lcom/quranoffline/preview/PortionWidget;

    invoke-static {p0, v1}, Lcom/quranoffline/preview/WidgetData;->ids(Landroid/content/Context;Ljava/lang/Class;)[I

    move-result-object v1

    array-length v2, v1
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_cd

    if-nez v2, :cond_e

    monitor-exit v0

    return-void

    .line 15
    :cond_e
    :try_start_e
    const-string v2, "portion"

    invoke-static {p0, v2}, Lcom/quranoffline/preview/WidgetData;->data(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 16
    const-string v3, "portion"

    const v4, 0x7f0b002d

    const/4 v5, 0x3

    invoke-static {p0, v4, v5, v3}, Lcom/quranoffline/preview/ResumeWidget;->reading(Landroid/content/Context;IILjava/lang/String;)Landroid/widget/RemoteViews;

    move-result-object v3

    .line 17
    const-string v4, "\u0648\u0631\u062f \u0627\u0644\u064a\u0648\u0645"

    const-string v5, "Today\u2019s portion"

    invoke-static {p0, v4, v5}, Lcom/quranoffline/preview/WidgetData;->l(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const v5, 0x7f0800e2

    invoke-virtual {v3, v5, v4}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 18
    const-string v4, "percent"

    const/4 v5, -0x1

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    const/16 v5, 0x8

    const/4 v6, 0x0

    if-ltz v4, :cond_3a

    move v7, v6

    goto :goto_3b

    :cond_3a
    move v7, v5

    :goto_3b
    const v8, 0x7f0800df

    .line 20
    invoke-virtual {v3, v8, v7}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    if-ltz v4, :cond_44

    move v5, v6

    :cond_44
    const v7, 0x7f0800e1

    invoke-virtual {v3, v7, v5}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    if-gez v4, :cond_55

    .line 21
    const-string v2, "\u0627\u0636\u0628\u0637 \u062e\u0637\u0629 \u0627\u0644\u062e\u062a\u0645\u0629"

    const-string v4, "Set a reading plan"

    invoke-static {p0, v2, v4}, Lcom/quranoffline/preview/WidgetData;->l(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_be

    .line 23
    :cond_55
    const-string v5, "zone"

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v9, "due"

    invoke-virtual {v2, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 24
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    invoke-static {v5}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v5

    invoke-static {v9, v10, v5}, Lcom/quranoffline/preview/WorshipTimes;->day(JLjava/util/TimeZone;)Ljava/lang/String;

    move-result-object v5

    .line 25
    invoke-virtual {v2, v5}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v2

    const/16 v5, 0x64

    if-ne v4, v5, :cond_7e

    .line 26
    const-string v2, "\u062a\u0645\u0651\u062a \u0627\u0644\u062e\u062a\u0645\u0629"

    const-string v9, "Khatma complete"

    :goto_79
    invoke-static {p0, v2, v9}, Lcom/quranoffline/preview/WidgetData;->l(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_91

    :cond_7e
    if-gez v2, :cond_85

    const-string v2, "\u0627\u0644\u0648\u0631\u062f \u0627\u0644\u0641\u0627\u0626\u062a"

    const-string v9, "Past-due portion"

    goto :goto_79

    :cond_85
    if-lez v2, :cond_8c

    const-string v2, "\u0627\u0644\u0648\u0631\u062f \u0627\u0644\u0642\u0627\u062f\u0645"

    const-string v9, "Next portion"

    goto :goto_79

    :cond_8c
    const-string v2, "\u062a\u0627\u0628\u0639 \u0648\u0631\u062f \u0627\u0644\u064a\u0648\u0645"

    const-string v9, "Continue today\u2019s portion"

    goto :goto_79

    .line 27
    :goto_91
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "\u062a\u0642\u062f\u0651\u0645 \u0627\u0644\u062e\u062a\u0645\u0629: "

    const-string v11, "Khatma progress: "

    invoke-static {p0, v10, v11}, Lcom/quranoffline/preview/WidgetData;->l(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0, v4}, Lcom/quranoffline/preview/WidgetData;->number(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, "\u066a"

    const-string v11, "%"

    invoke-static {p0, v10, v11}, Lcom/quranoffline/preview/WidgetData;->l(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v8, v9}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 28
    invoke-virtual {v3, v7, v5, v4, v6}, Landroid/widget/RemoteViews;->setProgressBar(IIIZ)V

    :goto_be
    const v4, 0x7f0800e0

    .line 30
    invoke-virtual {v3, v4, v2}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    invoke-static {p0}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object p0

    invoke-virtual {p0, v1, v3}, Landroid/appwidget/AppWidgetManager;->updateAppWidget([ILandroid/widget/RemoteViews;)V
    :try_end_cb
    .catchall {:try_start_e .. :try_end_cb} :catchall_cd

    .line 31
    monitor-exit v0

    return-void

    :catchall_cd
    move-exception p0

    :try_start_ce
    monitor-exit v0
    :try_end_cf
    .catchall {:try_start_ce .. :try_end_cf} :catchall_cd

    throw p0
.end method


# virtual methods
.method public onUpdate(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;[I)V
    .registers 4

    .line 12
    invoke-static {p1}, Lcom/quranoffline/preview/PortionWidget;->render(Landroid/content/Context;)V

    return-void
.end method
