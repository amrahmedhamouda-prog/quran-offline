.class public final Lcom/quranoffline/preview/ResumeWidget;
.super Landroid/appwidget/AppWidgetProvider;
.source "ResumeWidget.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Landroid/appwidget/AppWidgetProvider;-><init>()V

    return-void
.end method

.method static reading(Landroid/content/Context;IILjava/lang/String;)Landroid/widget/RemoteViews;
    .registers 7

    .line 28
    new-instance v0, Landroid/widget/RemoteViews;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    .line 29
    invoke-static {p0}, Lcom/quranoffline/preview/WidgetData;->en(Landroid/content/Context;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    const v1, 0x7f0800e3

    const-string v2, "setLayoutDirection"

    invoke-virtual {v0, v1, v2, p1}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    .line 30
    invoke-static {p0, p2, p3}, Lcom/quranoffline/preview/WidgetData;->tap(Landroid/content/Context;ILjava/lang/String;)Landroid/app/PendingIntent;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    return-object v0
.end method

.method static declared-synchronized render(Landroid/content/Context;)V
    .registers 10

    const-class v0, Lcom/quranoffline/preview/ResumeWidget;

    monitor-enter v0

    .line 13
    :try_start_3
    const-class v1, Lcom/quranoffline/preview/ResumeWidget;

    invoke-static {p0, v1}, Lcom/quranoffline/preview/WidgetData;->ids(Landroid/content/Context;Ljava/lang/Class;)[I

    move-result-object v1

    array-length v2, v1
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_bf

    if-nez v2, :cond_e

    monitor-exit v0

    return-void

    .line 14
    :cond_e
    :try_start_e
    const-string v2, "resume"

    invoke-static {p0, v2}, Lcom/quranoffline/preview/WidgetData;->data(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 15
    const-string v3, "continue"

    const v4, 0x7f0b002f

    const/4 v5, 0x2

    invoke-static {p0, v4, v5, v3}, Lcom/quranoffline/preview/ResumeWidget;->reading(Landroid/content/Context;IILjava/lang/String;)Landroid/widget/RemoteViews;

    move-result-object v3

    .line 16
    const-string v4, "\u062a\u0627\u0628\u0639 \u0627\u0644\u0642\u0631\u0627\u0621\u0629"

    const-string v5, "Continue reading"

    invoke-static {p0, v4, v5}, Lcom/quranoffline/preview/WidgetData;->l(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const v5, 0x7f0800e2

    invoke-virtual {v3, v5, v4}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 17
    const-string v4, "verse"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    const-string v5, "page"

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v5

    if-gtz v4, :cond_40

    if-lez v5, :cond_3d

    goto :goto_40

    :cond_3d
    const/16 v6, 0x8

    goto :goto_41

    :cond_40
    :goto_40
    const/4 v6, 0x0

    :goto_41
    const v7, 0x7f0800df

    .line 18
    invoke-virtual {v3, v7, v6}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    const v6, 0x7f0800e0

    if-gtz v4, :cond_5b

    if-lez v5, :cond_4f

    goto :goto_5b

    .line 24
    :cond_4f
    const-string v2, "\u0627\u0628\u062f\u0623 \u0627\u0644\u0642\u0631\u0627\u0621\u0629"

    const-string v4, "Start reading"

    invoke-static {p0, v2, v4}, Lcom/quranoffline/preview/WidgetData;->l(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v6, v2}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    goto :goto_b6

    .line 20
    :cond_5b
    :goto_5b
    invoke-static {p0}, Lcom/quranoffline/preview/WidgetData;->en(Landroid/content/Context;)Z

    move-result v8

    if-eqz v8, :cond_64

    const-string v8, "en"

    goto :goto_66

    :cond_64
    const-string v8, "ar"

    :goto_66
    invoke-virtual {v2, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 21
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_78

    const-string v2, "\u0627\u0644\u0645\u0635\u062d\u0641"

    const-string v8, "Quran"

    invoke-static {p0, v2, v8}, Lcom/quranoffline/preview/WidgetData;->l(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :cond_78
    invoke-virtual {v3, v6, v2}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    if-lez v4, :cond_9a

    .line 22
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "\u0627\u0644\u0622\u064a\u0629 "

    const-string v6, "Verse "

    invoke-static {p0, v5, v6}, Lcom/quranoffline/preview/WidgetData;->l(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0, v4}, Lcom/quranoffline/preview/WidgetData;->number(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_95
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_b3

    :cond_9a
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "\u0627\u0644\u0635\u0641\u062d\u0629 "

    const-string v6, "Page "

    invoke-static {p0, v4, v6}, Lcom/quranoffline/preview/WidgetData;->l(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0, v5}, Lcom/quranoffline/preview/WidgetData;->number(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_95

    .line 23
    :goto_b3
    invoke-virtual {v3, v7, v2}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 25
    :goto_b6
    invoke-static {p0}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object p0

    invoke-virtual {p0, v1, v3}, Landroid/appwidget/AppWidgetManager;->updateAppWidget([ILandroid/widget/RemoteViews;)V
    :try_end_bd
    .catchall {:try_start_e .. :try_end_bd} :catchall_bf

    .line 26
    monitor-exit v0

    return-void

    :catchall_bf
    move-exception p0

    :try_start_c0
    monitor-exit v0
    :try_end_c1
    .catchall {:try_start_c0 .. :try_end_c1} :catchall_bf

    throw p0
.end method


# virtual methods
.method public onUpdate(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;[I)V
    .registers 4

    .line 11
    invoke-static {p1}, Lcom/quranoffline/preview/ResumeWidget;->render(Landroid/content/Context;)V

    return-void
.end method
