.class public final Lcom/quranoffline/preview/PrayerWidget;
.super Landroid/appwidget/AppWidgetProvider;
.source "PrayerWidget.java"


# static fields
.field private static final AR:[Ljava/lang/String;

.field private static final DOT:[I

.field private static final EN:[Ljava/lang/String;

.field private static final NAME:[I

.field private static final POS:[I

.field private static final TIME:[I

.field static final UPDATE:Ljava/lang/String; = "com.quranoffline.preview.PRAYER_WIDGET_REFRESH"


# direct methods
.method static constructor <clinit>()V
    .registers 5

    const v0, 0x7f0800cb

    const v1, 0x7f0800ca

    const v2, 0x7f0800c9

    const v3, 0x7f0800c8

    const v4, 0x7f0800c7

    .line 24
    filled-new-array {v2, v3, v4, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/quranoffline/preview/PrayerWidget;->DOT:[I

    const v0, 0x7f0800d5

    const v1, 0x7f0800d4

    const v2, 0x7f0800d3

    const v3, 0x7f0800d2

    const v4, 0x7f0800d1

    .line 25
    filled-new-array {v2, v3, v4, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/quranoffline/preview/PrayerWidget;->NAME:[I

    const v0, 0x7f0800dd

    const v1, 0x7f0800dc

    const v2, 0x7f0800db

    const v3, 0x7f0800da

    const v4, 0x7f0800d9

    .line 26
    filled-new-array {v2, v3, v4, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/quranoffline/preview/PrayerWidget;->TIME:[I

    const/4 v0, 0x5

    .line 27
    new-array v1, v0, [I

    const/4 v2, 0x1

    const/4 v3, 0x2

    aput v3, v1, v2

    const/4 v2, 0x3

    aput v2, v1, v3

    const/4 v3, 0x4

    aput v3, v1, v2

    aput v0, v1, v3

    sput-object v1, Lcom/quranoffline/preview/PrayerWidget;->POS:[I

    .line 28
    const-string v0, "\u0627\u0644\u0645\u063a\u0631\u0628"

    const-string v1, "\u0627\u0644\u0639\u0634\u0627\u0621"

    const-string v2, "\u0627\u0644\u0641\u062c\u0631"

    const-string v3, "\u0627\u0644\u0638\u0647\u0631"

    const-string v4, "\u0627\u0644\u0639\u0635\u0631"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/quranoffline/preview/PrayerWidget;->AR:[Ljava/lang/String;

    const-string v0, "Maghrib"

    const-string v1, "Isha"

    const-string v2, "Fajr"

    const-string v3, "Dhuhr"

    const-string v4, "Asr"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/quranoffline/preview/PrayerWidget;->EN:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 22
    invoke-direct {p0}, Landroid/appwidget/AppWidgetProvider;-><init>()V

    return-void
.end method

.method private static alarm(Landroid/content/Context;Z)Landroid/app/PendingIntent;
    .registers 4

    .line 32
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/quranoffline/preview/MushafiUpdatesReceiver;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "com.quranoffline.preview.PRAYER_WIDGET_REFRESH"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    if-eqz p1, :cond_12

    const/high16 p1, 0x20000000

    goto :goto_14

    :cond_12
    const/high16 p1, 0x8000000

    :goto_14
    const/high16 v1, 0x4000000

    or-int/2addr p1, v1

    const v1, 0xa3ab

    invoke-static {p0, v1, v0, p1}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    return-object p0
.end method

.method private static hijri(JLjava/lang/String;Ljava/util/Locale;)Ljava/lang/String;
    .registers 6

    .line 44
    invoke-static {p3}, Landroid/icu/util/ULocale;->forLocale(Ljava/util/Locale;)Landroid/icu/util/ULocale;

    move-result-object p3

    .line 45
    new-instance v0, Landroid/icu/util/IslamicCalendar;

    invoke-static {p2}, Landroid/icu/util/TimeZone;->getTimeZone(Ljava/lang/String;)Landroid/icu/util/TimeZone;

    move-result-object p2

    invoke-direct {v0, p2, p3}, Landroid/icu/util/IslamicCalendar;-><init>(Landroid/icu/util/TimeZone;Landroid/icu/util/ULocale;)V

    .line 46
    sget-object p2, Landroid/icu/util/IslamicCalendar$CalculationType;->ISLAMIC_UMALQURA:Landroid/icu/util/IslamicCalendar$CalculationType;

    invoke-virtual {v0, p2}, Landroid/icu/util/IslamicCalendar;->setCalculationType(Landroid/icu/util/IslamicCalendar$CalculationType;)V

    invoke-virtual {v0, p0, p1}, Landroid/icu/util/IslamicCalendar;->setTimeInMillis(J)V

    .line 47
    new-instance p2, Landroid/icu/text/SimpleDateFormat;

    const-string v1, "d MMMM yyyy G"

    invoke-direct {p2, v1, p3}, Landroid/icu/text/SimpleDateFormat;-><init>(Ljava/lang/String;Landroid/icu/util/ULocale;)V

    invoke-virtual {p2, v0}, Landroid/icu/text/SimpleDateFormat;->setCalendar(Landroid/icu/util/Calendar;)V

    .line 48
    new-instance p3, Ljava/util/Date;

    invoke-direct {p3, p0, p1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {p2, p3}, Landroid/icu/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static midnight(JLjava/util/TimeZone;)J
    .registers 4

    .line 51
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {p2, v0}, Ljava/util/Calendar;->getInstance(Ljava/util/TimeZone;Ljava/util/Locale;)Ljava/util/Calendar;

    move-result-object p2

    invoke-virtual {p2, p0, p1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    const/4 p0, 0x5

    const/4 p1, 0x1

    invoke-virtual {p2, p0, p1}, Ljava/util/Calendar;->add(II)V

    const/16 p0, 0xb

    const/4 p1, 0x0

    invoke-virtual {p2, p0, p1}, Ljava/util/Calendar;->set(II)V

    const/16 p0, 0xc

    invoke-virtual {p2, p0, p1}, Ljava/util/Calendar;->set(II)V

    const/16 p0, 0xd

    invoke-virtual {p2, p0, p1}, Ljava/util/Calendar;->set(II)V

    const/16 p0, 0xe

    invoke-virtual {p2, p0, p1}, Ljava/util/Calendar;->set(II)V

    invoke-virtual {p2}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide p0

    return-wide p0
.end method

.method static next(Lorg/json/JSONArray;Lorg/json/JSONArray;J)[J
    .registers 13

    const-wide/16 v0, -0x1

    const/4 v2, 0x2

    const/4 v3, 0x0

    if-nez p0, :cond_b

    .line 54
    new-array p0, v2, [J

    aput-wide v0, p0, v3

    return-object p0

    :cond_b
    move v4, v3

    .line 55
    :goto_c
    sget-object v5, Lcom/quranoffline/preview/PrayerWidget;->POS:[I

    array-length v6, v5

    const/4 v7, 0x1

    if-lt v4, v6, :cond_29

    if-nez p1, :cond_17

    const-wide/16 p0, 0x0

    goto :goto_1b

    .line 56
    :cond_17
    invoke-virtual {p1, v3}, Lorg/json/JSONArray;->optLong(I)J

    move-result-wide p0

    :goto_1b
    cmp-long p2, p0, p2

    if-lez p2, :cond_24

    new-array p2, v2, [J

    aput-wide p0, p2, v7

    return-object p2

    :cond_24
    new-array p0, v2, [J

    aput-wide v0, p0, v3

    return-object p0

    .line 55
    :cond_29
    aget v5, v5, v4

    invoke-virtual {p0, v5}, Lorg/json/JSONArray;->optLong(I)J

    move-result-wide v5

    cmp-long v8, v5, p2

    if-lez v8, :cond_3b

    int-to-long p0, v4

    new-array p2, v2, [J

    aput-wide p0, p2, v3

    aput-wide v5, p2, v7

    return-object p2

    :cond_3b
    add-int/lit8 v4, v4, 0x1

    goto :goto_c
.end method

.method static declared-synchronized render(Landroid/content/Context;)V
    .registers 31

    move-object/from16 v0, p0

    const-class v1, Lcom/quranoffline/preview/PrayerWidget;

    monitor-enter v1

    .line 59
    :try_start_5
    const-class v2, Lcom/quranoffline/preview/PrayerWidget;

    invoke-static {v0, v2}, Lcom/quranoffline/preview/WidgetData;->ids(Landroid/content/Context;Ljava/lang/Class;)[I

    move-result-object v2

    array-length v3, v2

    const-wide/16 v4, 0x0

    if-nez v3, :cond_15

    invoke-static {v0, v4, v5}, Lcom/quranoffline/preview/PrayerWidget;->schedule(Landroid/content/Context;J)V
    :try_end_13
    .catchall {:try_start_5 .. :try_end_13} :catchall_2cd

    monitor-exit v1

    return-void

    .line 60
    :cond_15
    :try_start_15
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-static {v0}, Lcom/quranoffline/preview/WidgetData;->locale(Landroid/content/Context;)Ljava/util/Locale;

    move-result-object v3

    invoke-static {v0}, Lcom/quranoffline/preview/WidgetData;->en(Landroid/content/Context;)Z

    move-result v8

    .line 61
    const-string v9, "prayer"

    invoke-static {v0, v9}, Lcom/quranoffline/preview/WidgetData;->data(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v9

    const-string v10, "days"

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v10

    .line 62
    const-string v11, "zone"

    invoke-virtual {v9, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lcom/quranoffline/preview/WidgetData;->validZone(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_3e

    .line 63
    invoke-static {v11}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v13

    goto :goto_42

    :cond_3e
    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v13

    .line 64
    :goto_42
    invoke-static {v6, v7, v13}, Lcom/quranoffline/preview/PrayerWidget;->midnight(JLjava/util/TimeZone;)J

    move-result-wide v14

    const/16 v16, 0x0

    if-eqz v12, :cond_57

    if-eqz v10, :cond_57

    move-wide/from16 v17, v4

    .line 65
    invoke-static {v6, v7, v13}, Lcom/quranoffline/preview/WorshipTimes;->day(JLjava/util/TimeZone;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v10, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    goto :goto_5b

    :cond_57
    move-wide/from16 v17, v4

    move-object/from16 v4, v16

    :goto_5b
    if-eqz v12, :cond_6f

    if-eqz v10, :cond_6f

    const-wide/32 v19, 0xea60

    move-wide/from16 v21, v14

    add-long v14, v21, v19

    .line 66
    invoke-static {v14, v15, v13}, Lcom/quranoffline/preview/WorshipTimes;->day(JLjava/util/TimeZone;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v10, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v16

    goto :goto_71

    :cond_6f
    move-wide/from16 v21, v14

    :goto_71
    move-object/from16 v5, v16

    .line 67
    new-instance v10, Landroid/widget/RemoteViews;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v14

    const v15, 0x7f0b002e

    invoke-direct {v10, v14, v15}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    .line 68
    const-string v14, "setLayoutDirection"

    const/16 v19, 0x1

    xor-int/lit8 v15, v8, 0x1

    move/from16 v20, v8

    const v8, 0x7f0800e3

    invoke-virtual {v10, v8, v14, v15}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    .line 69
    const-string v14, "prayer"

    move/from16 v15, v19

    invoke-static {v0, v15, v14}, Lcom/quranoffline/preview/WidgetData;->tap(Landroid/content/Context;ILjava/lang/String;)Landroid/app/PendingIntent;

    move-result-object v14

    invoke-virtual {v10, v8, v14}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    if-eqz v4, :cond_9c

    const/4 v8, 0x1

    goto :goto_9d

    :cond_9c
    const/4 v8, 0x0

    :goto_9d
    const v14, 0x7f0800d0

    .line 70
    invoke-static {v10, v14, v8}, Lcom/quranoffline/preview/PrayerWidget;->show(Landroid/widget/RemoteViews;IZ)V

    if-nez v4, :cond_a7

    const/4 v8, 0x1

    goto :goto_a8

    :cond_a7
    const/4 v8, 0x0

    :goto_a8
    const v15, 0x7f0800cc

    invoke-static {v10, v15, v8}, Lcom/quranoffline/preview/PrayerWidget;->show(Landroid/widget/RemoteViews;IZ)V

    if-eqz v4, :cond_b2

    const/4 v8, 0x1

    goto :goto_b3

    :cond_b2
    const/4 v8, 0x0

    :goto_b3
    const v14, 0x7f0800d7

    .line 71
    invoke-static {v10, v14, v8}, Lcom/quranoffline/preview/PrayerWidget;->show(Landroid/widget/RemoteViews;IZ)V

    if-eqz v4, :cond_bd

    const/4 v8, 0x1

    goto :goto_be

    :cond_bd
    const/4 v8, 0x0

    :goto_be
    const v14, 0x7f0800cd

    invoke-static {v10, v14, v8}, Lcom/quranoffline/preview/PrayerWidget;->show(Landroid/widget/RemoteViews;IZ)V

    const v8, 0x7f0800de

    const/4 v14, 0x0

    .line 72
    invoke-static {v10, v8, v14}, Lcom/quranoffline/preview/PrayerWidget;->show(Landroid/widget/RemoteViews;IZ)V

    const v8, 0x7f0800c6

    invoke-static {v10, v8, v14}, Lcom/quranoffline/preview/PrayerWidget;->show(Landroid/widget/RemoteViews;IZ)V

    .line 73
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v25

    const/16 v27, 0x0

    const/16 v28, 0x0

    const v24, 0x7f0800c6

    move-object/from16 v23, v10

    invoke-virtual/range {v23 .. v28}, Landroid/widget/RemoteViews;->setChronometer(IJLjava/lang/String;Z)V

    const v14, 0x7f0800ce

    if-nez v4, :cond_108

    .line 75
    const-string v3, "\u0645\u0648\u0627\u0642\u064a\u062a \u0627\u0644\u0635\u0644\u0627\u0629"

    const-string v5, "Prayer times"

    invoke-static {v0, v3, v5}, Lcom/quranoffline/preview/WidgetData;->l(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v10, v14, v3}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    if-eqz v12, :cond_fc

    .line 76
    const-string v3, "\u0627\u0641\u062a\u062d \u0645\u0635\u062d\u0641\u064a \u0644\u062a\u062d\u062f\u064a\u062b \u0627\u0644\u0645\u0648\u0627\u0642\u064a\u062a"

    const-string v5, "Open Mushafi to refresh prayer times"

    :goto_f7
    invoke-static {v0, v3, v5}, Lcom/quranoffline/preview/WidgetData;->l(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_101

    :cond_fc
    const-string v3, "\u0627\u0636\u063a\u0637 \u0644\u062a\u0636\u0628\u0637 \u0645\u0648\u0642\u0639 \u0627\u0644\u0635\u0644\u0627\u0629"

    const-string v5, "Tap to set your prayer location"

    goto :goto_f7

    :goto_101
    invoke-virtual {v10, v15, v3}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    move-wide/from16 v14, v21

    goto/16 :goto_226

    .line 78
    :cond_108
    invoke-static {v0}, Landroid/text/format/DateFormat;->is24HourFormat(Landroid/content/Context;)Z

    move-result v12

    .line 79
    new-instance v15, Ljava/text/SimpleDateFormat;

    const-string v8, "EEE\u060c d MMM yyyy"

    const-string v14, "\u060c"

    if-eqz v20, :cond_117

    const-string v24, ","

    goto :goto_119

    :cond_117
    const-string v24, "\u060c"

    :goto_119
    move/from16 v25, v12

    move-object/from16 v12, v24

    invoke-virtual {v8, v14, v12}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v15, v8, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    invoke-virtual {v15, v13}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 80
    new-instance v8, Ljava/text/SimpleDateFormat;

    if-eqz v25, :cond_12e

    const-string v12, "HH:mm"

    goto :goto_130

    :cond_12e
    const-string v12, "h:mm a"

    :goto_130
    invoke-direct {v8, v12, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    invoke-virtual {v8, v13}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 81
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    invoke-virtual {v15, v12}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    const v13, 0x7f0800ce

    invoke-virtual {v10, v13, v12}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    invoke-static {v6, v7, v11, v3}, Lcom/quranoffline/preview/PrayerWidget;->hijri(JLjava/lang/String;Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    const v11, 0x7f0800d0

    invoke-virtual {v10, v11, v3}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 82
    invoke-static {v4, v5, v6, v7}, Lcom/quranoffline/preview/PrayerWidget;->next(Lorg/json/JSONArray;Lorg/json/JSONArray;J)[J

    move-result-object v3

    const/16 v16, 0x0

    aget-wide v11, v3, v16

    long-to-int v5, v11

    const/16 v19, 0x1

    aget-wide v11, v3, v19

    if-eqz v20, :cond_160

    .line 83
    sget-object v3, Lcom/quranoffline/preview/PrayerWidget;->EN:[Ljava/lang/String;

    goto :goto_162

    :cond_160
    sget-object v3, Lcom/quranoffline/preview/PrayerWidget;->AR:[Ljava/lang/String;

    :goto_162
    move/from16 v14, v16

    .line 84
    :goto_164
    sget-object v13, Lcom/quranoffline/preview/PrayerWidget;->NAME:[I

    array-length v15, v13

    if-lt v14, v15, :cond_23b

    if-ltz v5, :cond_1cc

    cmp-long v13, v11, v21

    if-ltz v13, :cond_171

    const/4 v15, 0x1

    goto :goto_173

    :cond_171
    move/from16 v15, v16

    .line 93
    :goto_173
    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "\u062d\u062a\u0649 "

    move-object/from16 v20, v3

    const-string v3, "Until "

    invoke-static {v0, v14, v3}, Lcom/quranoffline/preview/WidgetData;->l(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v13, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v3, v20, v5

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v15, :cond_196

    const-string v3, " \u063a\u062f\u064b\u0627"

    const-string v5, " tomorrow"

    invoke-static {v0, v3, v5}, Lcom/quranoffline/preview/WidgetData;->l(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_198

    :cond_196
    const-string v3, ""

    :goto_198
    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const v5, 0x7f0800d6

    invoke-virtual {v10, v5, v3}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    const v3, 0x7f0800c6

    const/4 v15, 0x1

    .line 94
    invoke-virtual {v10, v3, v15}, Landroid/widget/RemoteViews;->setChronometerCountDown(IZ)V

    .line 95
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v13

    sub-long v19, v11, v6

    add-long v25, v13, v19

    const/16 v27, 0x0

    const/16 v28, 0x1

    const v24, 0x7f0800c6

    move-object/from16 v23, v10

    invoke-virtual/range {v23 .. v28}, Landroid/widget/RemoteViews;->setChronometer(IJLjava/lang/String;Z)V

    const v3, 0x7f0800de

    .line 96
    invoke-static {v10, v3, v15}, Lcom/quranoffline/preview/PrayerWidget;->show(Landroid/widget/RemoteViews;IZ)V

    const v3, 0x7f0800c6

    invoke-static {v10, v3, v15}, Lcom/quranoffline/preview/PrayerWidget;->show(Landroid/widget/RemoteViews;IZ)V

    :cond_1cc
    const/4 v15, 0x1

    .line 98
    invoke-virtual {v4, v15}, Lorg/json/JSONArray;->optLong(I)J

    move-result-wide v13

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "\u0627\u0644\u0634\u0631\u0648\u0642 "

    const-string v15, "Sunrise "

    invoke-static {v0, v5, v15}, Lcom/quranoffline/preview/WidgetData;->l(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    cmp-long v5, v13, v17

    if-lez v5, :cond_1ef

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v8, v5}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    goto :goto_1f1

    :cond_1ef
    const-string v5, "\u2013"

    :goto_1f1
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const v5, 0x7f0800d8

    invoke-virtual {v10, v5, v3}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 99
    const-string v3, "name"

    invoke-virtual {v9, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_212

    const-string v3, "\u0645\u0648\u0642\u0639\u0643 \u0627\u0644\u0645\u062d\u0641\u0648\u0638"

    const-string v5, "Saved location"

    invoke-static {v0, v3, v5}, Lcom/quranoffline/preview/WidgetData;->l(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :cond_212
    const v5, 0x7f0800c5

    invoke-virtual {v10, v5, v3}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    cmp-long v3, v11, v6

    if-lez v3, :cond_223

    move-wide/from16 v5, v21

    .line 100
    invoke-static {v5, v6, v11, v12}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    goto :goto_225

    :cond_223
    move-wide/from16 v5, v21

    :goto_225
    move-wide v14, v5

    .line 102
    :goto_226
    invoke-static {v0}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v3

    invoke-virtual {v3, v2, v10}, Landroid/appwidget/AppWidgetManager;->updateAppWidget([ILandroid/widget/RemoteViews;)V

    if-nez v4, :cond_232

    move-wide/from16 v4, v17

    goto :goto_236

    :cond_232
    const-wide/16 v2, 0x1f4

    add-long v4, v14, v2

    .line 103
    :goto_236
    invoke-static {v0, v4, v5}, Lcom/quranoffline/preview/PrayerWidget;->schedule(Landroid/content/Context;J)V
    :try_end_239
    .catchall {:try_start_15 .. :try_end_239} :catchall_2cd

    .line 104
    monitor-exit v1

    return-void

    :cond_23b
    move-object/from16 v20, v3

    const v3, 0x7f0800de

    const/4 v15, 0x1

    const v29, 0x7f0800c6

    .line 85
    :try_start_244
    sget-object v19, Lcom/quranoffline/preview/PrayerWidget;->POS:[I

    aget v3, v19, v14

    invoke-virtual {v4, v3}, Lorg/json/JSONArray;->optLong(I)J

    move-result-wide v23

    if-ne v5, v14, :cond_250

    move v3, v15

    goto :goto_252

    :cond_250
    move/from16 v3, v16

    .line 86
    :goto_252
    aget v15, v13, v14

    move-object/from16 v25, v2

    aget-object v2, v20, v14

    invoke-virtual {v10, v15, v2}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    sget-object v2, Lcom/quranoffline/preview/PrayerWidget;->TIME:[I

    aget v15, v2, v14

    cmp-long v26, v23, v17

    if-lez v26, :cond_26e

    move-object/from16 v26, v2

    invoke-static/range {v23 .. v24}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v8, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    goto :goto_272

    :cond_26e
    move-object/from16 v26, v2

    const-string v2, "\u2013"

    :goto_272
    invoke-virtual {v10, v15, v2}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 87
    aget v2, v13, v14

    if-eqz v3, :cond_27c

    const/16 v15, -0x339b

    goto :goto_281

    :cond_27c
    const v23, -0x3f3420

    move/from16 v15, v23

    :goto_281
    invoke-virtual {v10, v2, v15}, Landroid/widget/RemoteViews;->setTextColor(II)V

    aget v2, v26, v14

    if-eqz v3, :cond_28b

    const/16 v15, -0x339b

    goto :goto_28e

    :cond_28b
    const v15, -0xd0a01

    :goto_28e
    invoke-virtual {v10, v2, v15}, Landroid/widget/RemoteViews;->setTextColor(II)V

    .line 88
    sget-object v2, Lcom/quranoffline/preview/PrayerWidget;->DOT:[I

    aget v2, v2, v14

    if-eqz v3, :cond_29b

    const v15, 0x7f070075

    goto :goto_29e

    :cond_29b
    const v15, 0x7f070074

    :goto_29e
    invoke-virtual {v10, v2, v15}, Landroid/widget/RemoteViews;->setImageViewResource(II)V

    .line 89
    aget v2, v13, v14

    if-eqz v3, :cond_2c0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v13, "\u0627\u0644\u0635\u0644\u0627\u0629 \u0627\u0644\u0642\u0627\u062f\u0645\u0629: "

    const-string v15, "Next prayer: "

    invoke-static {v0, v13, v15}, Lcom/quranoffline/preview/WidgetData;->l(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    invoke-direct {v3, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v13, v20, v14

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_2c2

    :cond_2c0
    aget-object v3, v20, v14

    :goto_2c2
    invoke-virtual {v10, v2, v3}, Landroid/widget/RemoteViews;->setContentDescription(ILjava/lang/CharSequence;)V

    add-int/lit8 v14, v14, 0x1

    move-object/from16 v3, v20

    move-object/from16 v2, v25

    goto/16 :goto_164

    :catchall_2cd
    move-exception v0

    monitor-exit v1
    :try_end_2cf
    .catchall {:try_start_244 .. :try_end_2cf} :catchall_2cd

    throw v0
.end method

.method private static schedule(Landroid/content/Context;J)V
    .registers 7

    .line 34
    const-class v0, Landroid/app/AlarmManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    const-wide/16 v1, 0x0

    cmp-long v1, p1, v1

    if-gtz v1, :cond_1c

    const/4 p1, 0x1

    .line 35
    invoke-static {p0, p1}, Lcom/quranoffline/preview/PrayerWidget;->alarm(Landroid/content/Context;Z)Landroid/app/PendingIntent;

    move-result-object p0

    if-eqz p0, :cond_1b

    invoke-virtual {v0, p0}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V

    invoke-virtual {p0}, Landroid/app/PendingIntent;->cancel()V

    :cond_1b
    return-void

    :cond_1c
    const/4 v1, 0x0

    .line 36
    invoke-static {p0, v1}, Lcom/quranoffline/preview/PrayerWidget;->alarm(Landroid/content/Context;Z)Landroid/app/PendingIntent;

    move-result-object p0

    .line 38
    :try_start_21
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1f

    if-lt v2, v3, :cond_2d

    invoke-virtual {v0}, Landroid/app/AlarmManager;->canScheduleExactAlarms()Z

    move-result v2

    if-eqz v2, :cond_31

    .line 39
    :cond_2d
    invoke-virtual {v0, v1, p1, p2, p0}, Landroid/app/AlarmManager;->setExactAndAllowWhileIdle(IJLandroid/app/PendingIntent;)V
    :try_end_30
    .catch Ljava/lang/SecurityException; {:try_start_21 .. :try_end_30} :catch_31

    return-void

    .line 41
    :catch_31
    :cond_31
    invoke-virtual {v0, v1, p1, p2, p0}, Landroid/app/AlarmManager;->setAndAllowWhileIdle(IJLandroid/app/PendingIntent;)V

    return-void
.end method

.method private static show(Landroid/widget/RemoteViews;IZ)V
    .registers 3

    if-eqz p2, :cond_4

    const/4 p2, 0x0

    goto :goto_6

    :cond_4
    const/16 p2, 0x8

    .line 31
    :goto_6
    invoke-virtual {p0, p1, p2}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    return-void
.end method


# virtual methods
.method public onDisabled(Landroid/content/Context;)V
    .registers 4

    const-wide/16 v0, 0x0

    .line 30
    invoke-static {p1, v0, v1}, Lcom/quranoffline/preview/PrayerWidget;->schedule(Landroid/content/Context;J)V

    return-void
.end method

.method public onUpdate(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;[I)V
    .registers 4

    .line 29
    invoke-static {p1}, Lcom/quranoffline/preview/PrayerWidget;->render(Landroid/content/Context;)V

    return-void
.end method
