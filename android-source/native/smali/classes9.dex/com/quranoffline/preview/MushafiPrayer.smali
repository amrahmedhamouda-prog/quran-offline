.class public final Lcom/quranoffline/preview/MushafiPrayer;
.super Lcom/getcapacitor/Plugin;
.source "MushafiPrayer.java"

# interfaces
.implements Landroid/hardware/SensorEventListener;


# annotations
.annotation runtime Lcom/getcapacitor/annotation/CapacitorPlugin;
    name = "MushafiPrayer"
    permissions = {
        .subannotation Lcom/getcapacitor/annotation/Permission;
            alias = "position"
            strings = {
                "android.permission.ACCESS_COARSE_LOCATION",
                "android.permission.ACCESS_FINE_LOCATION"
            }
        .end subannotation
    }
.end annotation


# instance fields
.field private declination:F

.field private lastHeading:J

.field private listen:Landroid/location/LocationListener;

.field private locations:Landroid/location/LocationManager;

.field private final main:Landroid/os/Handler;

.field private pending:Lcom/getcapacitor/PluginCall;

.field private rotation:Landroid/hardware/Sensor;

.field private sensors:Landroid/hardware/SensorManager;

.field private final timeout:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 28
    invoke-direct {p0}, Lcom/getcapacitor/Plugin;-><init>()V

    .line 29
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/quranoffline/preview/MushafiPrayer;->main:Landroid/os/Handler;

    .line 32
    new-instance v0, Lcom/quranoffline/preview/MushafiPrayer$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/quranoffline/preview/MushafiPrayer$$ExternalSyntheticLambda2;-><init>(Lcom/quranoffline/preview/MushafiPrayer;)V

    iput-object v0, p0, Lcom/quranoffline/preview/MushafiPrayer;->timeout:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic access$0(Landroid/location/Location;)Z
    .registers 1

    .line 61
    invoke-static {p0}, Lcom/quranoffline/preview/MushafiPrayer;->fresh(Landroid/location/Location;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1(Lcom/quranoffline/preview/MushafiPrayer;Landroid/location/Location;)V
    .registers 2

    .line 62
    invoke-direct {p0, p1}, Lcom/quranoffline/preview/MushafiPrayer;->finishLocation(Landroid/location/Location;)V

    return-void
.end method

.method private afterLocationPermission(Lcom/getcapacitor/PluginCall;)V
    .registers 4
    .annotation runtime Lcom/getcapacitor/annotation/PermissionCallback;
    .end annotation

    .line 41
    iget-object v0, p0, Lcom/quranoffline/preview/MushafiPrayer;->main:Landroid/os/Handler;

    new-instance v1, Lcom/quranoffline/preview/MushafiPrayer$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1}, Lcom/quranoffline/preview/MushafiPrayer$$ExternalSyntheticLambda3;-><init>(Lcom/quranoffline/preview/MushafiPrayer;Lcom/getcapacitor/PluginCall;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private closeCompass()V
    .registers 3

    .line 79
    iget-object v0, p0, Lcom/quranoffline/preview/MushafiPrayer;->sensors:Landroid/hardware/SensorManager;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    :cond_7
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/quranoffline/preview/MushafiPrayer;->rotation:Landroid/hardware/Sensor;

    iput-object v0, p0, Lcom/quranoffline/preview/MushafiPrayer;->sensors:Landroid/hardware/SensorManager;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/quranoffline/preview/MushafiPrayer;->lastHeading:J

    return-void
.end method

.method private findLocation(Lcom/getcapacitor/PluginCall;)V
    .registers 12

    .line 48
    invoke-virtual {p0}, Lcom/quranoffline/preview/MushafiPrayer;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "location"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/location/LocationManager;

    iput-object v0, p0, Lcom/quranoffline/preview/MushafiPrayer;->locations:Landroid/location/LocationManager;

    if-nez v0, :cond_16

    const-string v0, "Location unavailable"

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    return-void

    .line 49
    :cond_16
    iput-object p1, p0, Lcom/quranoffline/preview/MushafiPrayer;->pending:Lcom/getcapacitor/PluginCall;

    new-instance p1, Lcom/quranoffline/preview/MushafiPrayer$1;

    invoke-direct {p1, p0}, Lcom/quranoffline/preview/MushafiPrayer$1;-><init>(Lcom/quranoffline/preview/MushafiPrayer;)V

    iput-object p1, p0, Lcom/quranoffline/preview/MushafiPrayer;->listen:Landroid/location/LocationListener;

    .line 55
    const-string p1, "network"

    const-string v0, "gps"

    filled-new-array {p1, v0}, [Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    move v2, v1

    :goto_29
    const/4 v3, 0x2

    if-lt v1, v3, :cond_3d

    if-eqz v2, :cond_38

    .line 59
    iget-object p1, p0, Lcom/quranoffline/preview/MushafiPrayer;->main:Landroid/os/Handler;

    iget-object v0, p0, Lcom/quranoffline/preview/MushafiPrayer;->timeout:Ljava/lang/Runnable;

    const-wide/16 v1, 0x4650

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_3c

    :cond_38
    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/quranoffline/preview/MushafiPrayer;->finishLocation(Landroid/location/Location;)V

    :goto_3c
    return-void

    .line 55
    :cond_3d
    aget-object v4, p1, v1

    .line 56
    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4e

    const-string v3, "android.permission.ACCESS_FINE_LOCATION"

    invoke-direct {p0, v3}, Lcom/quranoffline/preview/MushafiPrayer;->has(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_4e

    goto :goto_66

    .line 57
    :cond_4e
    :try_start_4e
    iget-object v3, p0, Lcom/quranoffline/preview/MushafiPrayer;->locations:Landroid/location/LocationManager;

    invoke-virtual {v3, v4}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_57

    goto :goto_66

    :cond_57
    iget-object v3, p0, Lcom/quranoffline/preview/MushafiPrayer;->locations:Landroid/location/LocationManager;

    iget-object v8, p0, Lcom/quranoffline/preview/MushafiPrayer;->listen:Landroid/location/LocationListener;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v9

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v3 .. v9}, Landroid/location/LocationManager;->requestLocationUpdates(Ljava/lang/String;JFLandroid/location/LocationListener;Landroid/os/Looper;)V
    :try_end_65
    .catch Ljava/lang/RuntimeException; {:try_start_4e .. :try_end_65} :catch_66

    const/4 v2, 0x1

    :catch_66
    :goto_66
    add-int/lit8 v1, v1, 0x1

    goto :goto_29
.end method

.method private finishLocation(Landroid/location/Location;)V
    .registers 7

    .line 63
    iget-object v0, p0, Lcom/quranoffline/preview/MushafiPrayer;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/quranoffline/preview/MushafiPrayer;->timeout:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/quranoffline/preview/MushafiPrayer;->locations:Landroid/location/LocationManager;

    if-eqz v0, :cond_12

    iget-object v1, p0, Lcom/quranoffline/preview/MushafiPrayer;->listen:Landroid/location/LocationListener;

    if-eqz v1, :cond_12

    :try_start_f
    invoke-virtual {v0, v1}, Landroid/location/LocationManager;->removeUpdates(Landroid/location/LocationListener;)V
    :try_end_12
    .catch Ljava/lang/RuntimeException; {:try_start_f .. :try_end_12} :catch_12

    :catch_12
    :cond_12
    const/4 v0, 0x0

    .line 64
    iput-object v0, p0, Lcom/quranoffline/preview/MushafiPrayer;->listen:Landroid/location/LocationListener;

    iput-object v0, p0, Lcom/quranoffline/preview/MushafiPrayer;->locations:Landroid/location/LocationManager;

    iget-object v1, p0, Lcom/quranoffline/preview/MushafiPrayer;->pending:Lcom/getcapacitor/PluginCall;

    iput-object v0, p0, Lcom/quranoffline/preview/MushafiPrayer;->pending:Lcom/getcapacitor/PluginCall;

    if-nez v1, :cond_1e

    return-void

    :cond_1e
    if-nez p1, :cond_26

    .line 65
    const-string p1, "Location unavailable"

    invoke-virtual {v1, p1}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    goto :goto_42

    :cond_26
    new-instance v0, Lcom/getcapacitor/JSObject;

    invoke-direct {v0}, Lcom/getcapacitor/JSObject;-><init>()V

    const-string v2, "lat"

    invoke-virtual {p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v3

    invoke-virtual {v0, v2, v3, v4}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;D)Lcom/getcapacitor/JSObject;

    move-result-object v0

    const-string v2, "lon"

    invoke-virtual {p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v3

    invoke-virtual {v0, v2, v3, v4}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;D)Lcom/getcapacitor/JSObject;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V

    :goto_42
    return-void
.end method

.method private static fresh(Landroid/location/Location;)Z
    .registers 6

    const/4 v0, 0x0

    if-eqz p0, :cond_2f

    .line 61
    invoke-virtual {p0}, Landroid/location/Location;->hasAccuracy()Z

    move-result v1

    if-eqz v1, :cond_2f

    invoke-virtual {p0}, Landroid/location/Location;->getAccuracy()F

    move-result v1

    const v2, 0x45bb8000    # 6000.0f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_15

    goto :goto_2f

    :cond_15
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v1

    invoke-virtual {p0}, Landroid/location/Location;->getElapsedRealtimeNanos()J

    move-result-wide v3

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x0

    cmp-long p0, v1, v3

    if-ltz p0, :cond_2f

    const-wide v3, 0x1bf08eb000L

    cmp-long p0, v1, v3

    if-gez p0, :cond_2f

    const/4 p0, 0x1

    return p0

    :cond_2f
    :goto_2f
    return v0
.end method

.method private has(Ljava/lang/String;)Z
    .registers 3

    .line 33
    invoke-virtual {p0}, Lcom/quranoffline/preview/MushafiPrayer;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_c

    const/4 p1, 0x1

    return p1

    :cond_c
    const/4 p1, 0x0

    return p1
.end method


# virtual methods
.method protected handleOnDestroy()V
    .registers 2

    .line 81
    invoke-direct {p0}, Lcom/quranoffline/preview/MushafiPrayer;->closeCompass()V

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/quranoffline/preview/MushafiPrayer;->finishLocation(Landroid/location/Location;)V

    return-void
.end method

.method protected handleOnPause()V
    .registers 2

    .line 80
    invoke-direct {p0}, Lcom/quranoffline/preview/MushafiPrayer;->closeCompass()V

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/quranoffline/preview/MushafiPrayer;->finishLocation(Landroid/location/Location;)V

    return-void
.end method

.method synthetic lambda$0$com-quranoffline-preview-MushafiPrayer()V
    .registers 2

    .line 0
    const/4 v0, 0x0

    .line 32
    invoke-direct {p0, v0}, Lcom/quranoffline/preview/MushafiPrayer;->finishLocation(Landroid/location/Location;)V

    return-void
.end method

.method synthetic lambda$1$com-quranoffline-preview-MushafiPrayer(Lcom/getcapacitor/PluginCall;)V
    .registers 4

    .line 35
    iget-object v0, p0, Lcom/quranoffline/preview/MushafiPrayer;->pending:Lcom/getcapacitor/PluginCall;

    if-eqz v0, :cond_a

    const-string v0, "Location is already being requested"

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    return-void

    .line 36
    :cond_a
    const-string v0, "android.permission.ACCESS_COARSE_LOCATION"

    invoke-direct {p0, v0}, Lcom/quranoffline/preview/MushafiPrayer;->has(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_29

    const-string v0, "android.permission.ACCESS_FINE_LOCATION"

    invoke-direct {p0, v0}, Lcom/quranoffline/preview/MushafiPrayer;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1b

    goto :goto_29

    .line 37
    :cond_1b
    :try_start_1b
    const-string v0, "position"

    const-string v1, "afterLocationPermission"

    invoke-virtual {p0, v0, p1, v1}, Lcom/quranoffline/preview/MushafiPrayer;->requestPermissionForAlias(Ljava/lang/String;Lcom/getcapacitor/PluginCall;Ljava/lang/String;)V
    :try_end_22
    .catch Ljava/lang/RuntimeException; {:try_start_1b .. :try_end_22} :catch_23

    goto :goto_2c

    :catch_23
    const-string v0, "Could not request location permission"

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    goto :goto_2c

    .line 36
    :cond_29
    :goto_29
    invoke-direct {p0, p1}, Lcom/quranoffline/preview/MushafiPrayer;->findLocation(Lcom/getcapacitor/PluginCall;)V

    :goto_2c
    return-void
.end method

.method synthetic lambda$2$com-quranoffline-preview-MushafiPrayer(Lcom/getcapacitor/PluginCall;)V
    .registers 3

    .line 42
    iget-object v0, p0, Lcom/quranoffline/preview/MushafiPrayer;->pending:Lcom/getcapacitor/PluginCall;

    if-eqz v0, :cond_a

    const-string v0, "Location is already being requested"

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    return-void

    .line 43
    :cond_a
    const-string v0, "android.permission.ACCESS_COARSE_LOCATION"

    invoke-direct {p0, v0}, Lcom/quranoffline/preview/MushafiPrayer;->has(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_21

    const-string v0, "android.permission.ACCESS_FINE_LOCATION"

    invoke-direct {p0, v0}, Lcom/quranoffline/preview/MushafiPrayer;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1b

    goto :goto_21

    .line 44
    :cond_1b
    const-string v0, "Location not allowed"

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    goto :goto_24

    .line 43
    :cond_21
    :goto_21
    invoke-direct {p0, p1}, Lcom/quranoffline/preview/MushafiPrayer;->findLocation(Lcom/getcapacitor/PluginCall;)V

    :goto_24
    return-void
.end method

.method synthetic lambda$3$com-quranoffline-preview-MushafiPrayer(Lcom/getcapacitor/PluginCall;)V
    .registers 16

    .line 68
    invoke-direct {p0}, Lcom/quranoffline/preview/MushafiPrayer;->closeCompass()V

    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    const-string v1, "lat"

    invoke-virtual {p1, v1, v0}, Lcom/getcapacitor/PluginCall;->getDouble(Ljava/lang/String;Ljava/lang/Double;)Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    const-string v3, "lon"

    invoke-virtual {p1, v3, v0}, Lcom/getcapacitor/PluginCall;->getDouble(Ljava/lang/String;Ljava/lang/Double;)Ljava/lang/Double;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v3

    .line 69
    invoke-static {v1, v2}, Ljava/lang/Double;->isFinite(D)Z

    move-result v0

    if-eqz v0, :cond_c3

    invoke-static {v3, v4}, Ljava/lang/Double;->isFinite(D)Z

    move-result v0

    if-eqz v0, :cond_c3

    invoke-static {v1, v2}, Ljava/lang/Math;->abs(D)D

    move-result-wide v5

    const-wide v7, 0x4056800000000000L    # 90.0

    cmpl-double v0, v5, v7

    if-gtz v0, :cond_c3

    invoke-static {v3, v4}, Ljava/lang/Math;->abs(D)D

    move-result-wide v5

    const-wide v7, 0x4066800000000000L    # 180.0

    cmpl-double v0, v5, v7

    if-lez v0, :cond_45

    goto/16 :goto_c3

    .line 70
    :cond_45
    invoke-virtual {p0}, Lcom/quranoffline/preview/MushafiPrayer;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v5, "sensor"

    invoke-virtual {v0, v5}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/SensorManager;

    iput-object v0, p0, Lcom/quranoffline/preview/MushafiPrayer;->sensors:Landroid/hardware/SensorManager;

    const/4 v5, 0x0

    .line 71
    const-string v6, "available"

    if-eqz v0, :cond_b6

    const/4 v7, 0x2

    invoke-virtual {v0, v7}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v0

    if-nez v0, :cond_60

    goto :goto_b6

    .line 72
    :cond_60
    iget-object v0, p0, Lcom/quranoffline/preview/MushafiPrayer;->sensors:Landroid/hardware/SensorManager;

    const/16 v8, 0xb

    invoke-virtual {v0, v8}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v0

    iput-object v0, p0, Lcom/quranoffline/preview/MushafiPrayer;->rotation:Landroid/hardware/Sensor;

    if-nez v0, :cond_76

    iget-object v0, p0, Lcom/quranoffline/preview/MushafiPrayer;->sensors:Landroid/hardware/SensorManager;

    const/16 v8, 0x14

    invoke-virtual {v0, v8}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v0

    iput-object v0, p0, Lcom/quranoffline/preview/MushafiPrayer;->rotation:Landroid/hardware/Sensor;

    .line 73
    :cond_76
    iget-object v0, p0, Lcom/quranoffline/preview/MushafiPrayer;->rotation:Landroid/hardware/Sensor;

    if-nez v0, :cond_87

    new-instance v0, Lcom/getcapacitor/JSObject;

    invoke-direct {v0}, Lcom/getcapacitor/JSObject;-><init>()V

    invoke-virtual {v0, v6, v5}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V

    return-void

    .line 74
    :cond_87
    new-instance v0, Landroid/hardware/GeomagneticField;

    double-to-float v9, v1

    double-to-float v10, v3

    const/4 v11, 0x0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    move-object v8, v0

    invoke-direct/range {v8 .. v13}, Landroid/hardware/GeomagneticField;-><init>(FFFJ)V

    invoke-virtual {v0}, Landroid/hardware/GeomagneticField;->getDeclination()F

    move-result v0

    iput v0, p0, Lcom/quranoffline/preview/MushafiPrayer;->declination:F

    .line 75
    iget-object v0, p0, Lcom/quranoffline/preview/MushafiPrayer;->sensors:Landroid/hardware/SensorManager;

    iget-object v1, p0, Lcom/quranoffline/preview/MushafiPrayer;->rotation:Landroid/hardware/Sensor;

    iget-object v2, p0, Lcom/quranoffline/preview/MushafiPrayer;->main:Landroid/os/Handler;

    invoke-virtual {v0, p0, v1, v7, v2}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;ILandroid/os/Handler;)Z

    move-result v0

    if-nez v0, :cond_a9

    invoke-direct {p0}, Lcom/quranoffline/preview/MushafiPrayer;->closeCompass()V

    .line 76
    :cond_a9
    new-instance v1, Lcom/getcapacitor/JSObject;

    invoke-direct {v1}, Lcom/getcapacitor/JSObject;-><init>()V

    invoke-virtual {v1, v6, v0}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V

    return-void

    .line 71
    :cond_b6
    :goto_b6
    new-instance v0, Lcom/getcapacitor/JSObject;

    invoke-direct {v0}, Lcom/getcapacitor/JSObject;-><init>()V

    invoke-virtual {v0, v6, v5}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V

    return-void

    .line 69
    :cond_c3
    :goto_c3
    const-string v0, "Invalid compass coordinates"

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$4$com-quranoffline-preview-MushafiPrayer(Lcom/getcapacitor/PluginCall;)V
    .registers 3

    .line 78
    invoke-direct {p0}, Lcom/quranoffline/preview/MushafiPrayer;->closeCompass()V

    new-instance v0, Lcom/getcapacitor/JSObject;

    invoke-direct {v0}, Lcom/getcapacitor/JSObject;-><init>()V

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V

    return-void
.end method

.method public location(Lcom/getcapacitor/PluginCall;)V
    .registers 4
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 35
    iget-object v0, p0, Lcom/quranoffline/preview/MushafiPrayer;->main:Landroid/os/Handler;

    new-instance v1, Lcom/quranoffline/preview/MushafiPrayer$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/quranoffline/preview/MushafiPrayer$$ExternalSyntheticLambda0;-><init>(Lcom/quranoffline/preview/MushafiPrayer;Lcom/getcapacitor/PluginCall;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .registers 4

    if-nez p2, :cond_17

    .line 95
    iget-object p2, p0, Lcom/quranoffline/preview/MushafiPrayer;->rotation:Landroid/hardware/Sensor;

    if-ne p2, p1, :cond_17

    new-instance p1, Lcom/getcapacitor/JSObject;

    invoke-direct {p1}, Lcom/getcapacitor/JSObject;-><init>()V

    const-string p2, "reliable"

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    move-result-object p1

    const-string p2, "heading"

    invoke-virtual {p0, p2, p1}, Lcom/quranoffline/preview/MushafiPrayer;->notifyListeners(Ljava/lang/String;Lcom/getcapacitor/JSObject;)V

    :cond_17
    return-void
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .registers 14

    .line 83
    iget-object v0, p0, Lcom/quranoffline/preview/MushafiPrayer;->rotation:Landroid/hardware/Sensor;

    if-eqz v0, :cond_e8

    iget-object v0, p1, Landroid/hardware/SensorEvent;->sensor:Landroid/hardware/Sensor;

    iget-object v1, p0, Lcom/quranoffline/preview/MushafiPrayer;->rotation:Landroid/hardware/Sensor;

    if-eq v0, v1, :cond_c

    goto/16 :goto_e8

    :cond_c
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/quranoffline/preview/MushafiPrayer;->lastHeading:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0xa0

    cmp-long v2, v2, v4

    if-gez v2, :cond_1b

    return-void

    :cond_1b
    iput-wide v0, p0, Lcom/quranoffline/preview/MushafiPrayer;->lastHeading:J

    .line 84
    iget v0, p1, Landroid/hardware/SensorEvent;->accuracy:I

    const/4 v1, 0x0

    const-string v2, "reliable"

    const-string v3, "heading"

    if-eqz v0, :cond_dc

    iget-object v0, p1, Landroid/hardware/SensorEvent;->values:[F

    array-length v0, v0

    const/4 v4, 0x4

    if-le v0, v4, :cond_39

    iget-object v0, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v0, v0, v4

    const v4, 0x3f19999a    # 0.6f

    cmpl-float v0, v0, v4

    if-lez v0, :cond_39

    goto/16 :goto_dc

    :cond_39
    const/16 v0, 0x9

    .line 85
    new-array v4, v0, [F

    new-array v0, v0, [F

    const/4 v5, 0x3

    new-array v6, v5, [F

    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    invoke-static {v4, p1}, Landroid/hardware/SensorManager;->getRotationMatrixFromVector([F[F)V

    .line 86
    invoke-virtual {p0}, Lcom/quranoffline/preview/MushafiPrayer;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object p1

    if-nez p1, :cond_51

    invoke-direct {p0}, Lcom/quranoffline/preview/MushafiPrayer;->closeCompass()V

    return-void

    .line 87
    :cond_51
    invoke-virtual {p1}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p1

    invoke-interface {p1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Display;->getRotation()I

    move-result p1

    const/16 v7, 0x81

    const/4 v8, 0x2

    const/4 v9, 0x1

    if-ne p1, v9, :cond_66

    move v10, v7

    move v7, v8

    goto :goto_72

    :cond_66
    const/16 v10, 0x82

    if-ne p1, v8, :cond_6b

    goto :goto_72

    :cond_6b
    if-ne p1, v5, :cond_70

    move v7, v10

    move v10, v9

    goto :goto_72

    :cond_70
    move v10, v8

    move v7, v9

    .line 89
    :goto_72
    invoke-static {v4, v7, v10, v0}, Landroid/hardware/SensorManager;->remapCoordinateSystem([FII[F)Z

    move-result p1

    if-nez p1, :cond_85

    new-instance p1, Lcom/getcapacitor/JSObject;

    invoke-direct {p1}, Lcom/getcapacitor/JSObject;-><init>()V

    invoke-virtual {p1, v2, v1}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    move-result-object p1

    invoke-virtual {p0, v3, p1}, Lcom/quranoffline/preview/MushafiPrayer;->notifyListeners(Ljava/lang/String;Lcom/getcapacitor/JSObject;)V

    return-void

    .line 90
    :cond_85
    invoke-static {v0, v6}, Landroid/hardware/SensorManager;->getOrientation([F[F)[F

    .line 91
    aget p1, v6, v9

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    float-to-double v4, p1

    const-wide v10, 0x3fe4cccccccccccdL    # 0.65

    cmpl-double p1, v4, v10

    if-gtz p1, :cond_cf

    aget p1, v6, v8

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    float-to-double v4, p1

    cmpl-double p1, v4, v10

    if-lez p1, :cond_a4

    goto :goto_cf

    .line 92
    :cond_a4
    aget p1, v6, v1

    float-to-double v0, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v0

    iget p1, p0, Lcom/quranoffline/preview/MushafiPrayer;->declination:F

    float-to-double v4, p1

    add-double/2addr v0, v4

    const-wide v4, 0x4076800000000000L    # 360.0

    add-double/2addr v0, v4

    rem-double/2addr v0, v4

    .line 93
    invoke-static {v0, v1}, Ljava/lang/Double;->isFinite(D)Z

    move-result p1

    if-eqz p1, :cond_ce

    new-instance p1, Lcom/getcapacitor/JSObject;

    invoke-direct {p1}, Lcom/getcapacitor/JSObject;-><init>()V

    invoke-virtual {p1, v2, v9}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    move-result-object p1

    const-string v2, "trueHeading"

    invoke-virtual {p1, v2, v0, v1}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;D)Lcom/getcapacitor/JSObject;

    move-result-object p1

    invoke-virtual {p0, v3, p1}, Lcom/quranoffline/preview/MushafiPrayer;->notifyListeners(Ljava/lang/String;Lcom/getcapacitor/JSObject;)V

    :cond_ce
    return-void

    .line 91
    :cond_cf
    :goto_cf
    new-instance p1, Lcom/getcapacitor/JSObject;

    invoke-direct {p1}, Lcom/getcapacitor/JSObject;-><init>()V

    invoke-virtual {p1, v2, v1}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    move-result-object p1

    invoke-virtual {p0, v3, p1}, Lcom/quranoffline/preview/MushafiPrayer;->notifyListeners(Ljava/lang/String;Lcom/getcapacitor/JSObject;)V

    return-void

    .line 84
    :cond_dc
    :goto_dc
    new-instance p1, Lcom/getcapacitor/JSObject;

    invoke-direct {p1}, Lcom/getcapacitor/JSObject;-><init>()V

    invoke-virtual {p1, v2, v1}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    move-result-object p1

    invoke-virtual {p0, v3, p1}, Lcom/quranoffline/preview/MushafiPrayer;->notifyListeners(Ljava/lang/String;Lcom/getcapacitor/JSObject;)V

    :cond_e8
    :goto_e8
    return-void
.end method

.method public startCompass(Lcom/getcapacitor/PluginCall;)V
    .registers 4
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 67
    iget-object v0, p0, Lcom/quranoffline/preview/MushafiPrayer;->main:Landroid/os/Handler;

    new-instance v1, Lcom/quranoffline/preview/MushafiPrayer$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lcom/quranoffline/preview/MushafiPrayer$$ExternalSyntheticLambda1;-><init>(Lcom/quranoffline/preview/MushafiPrayer;Lcom/getcapacitor/PluginCall;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public stopCompass(Lcom/getcapacitor/PluginCall;)V
    .registers 4
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 78
    iget-object v0, p0, Lcom/quranoffline/preview/MushafiPrayer;->main:Landroid/os/Handler;

    new-instance v1, Lcom/quranoffline/preview/MushafiPrayer$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p1}, Lcom/quranoffline/preview/MushafiPrayer$$ExternalSyntheticLambda4;-><init>(Lcom/quranoffline/preview/MushafiPrayer;Lcom/getcapacitor/PluginCall;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
