.class Lcom/quranoffline/preview/MushafiPrayer$1;
.super Ljava/lang/Object;
.source "MushafiPrayer.java"

# interfaces
.implements Landroid/location/LocationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/quranoffline/preview/MushafiPrayer;->findLocation(Lcom/getcapacitor/PluginCall;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/quranoffline/preview/MushafiPrayer;


# direct methods
.method constructor <init>(Lcom/quranoffline/preview/MushafiPrayer;)V
    .registers 2

    .line 49
    iput-object p1, p0, Lcom/quranoffline/preview/MushafiPrayer$1;->this$0:Lcom/quranoffline/preview/MushafiPrayer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLocationChanged(Landroid/location/Location;)V
    .registers 3

    .line 50
    # invokes: Lcom/quranoffline/preview/MushafiPrayer;->fresh(Landroid/location/Location;)Z
    invoke-static {p1}, Lcom/quranoffline/preview/MushafiPrayer;->access$0(Landroid/location/Location;)Z

    move-result v0

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/quranoffline/preview/MushafiPrayer$1;->this$0:Lcom/quranoffline/preview/MushafiPrayer;

    # invokes: Lcom/quranoffline/preview/MushafiPrayer;->finishLocation(Landroid/location/Location;)V
    invoke-static {v0, p1}, Lcom/quranoffline/preview/MushafiPrayer;->access$1(Lcom/quranoffline/preview/MushafiPrayer;Landroid/location/Location;)V

    :cond_b
    return-void
.end method

.method public onProviderDisabled(Ljava/lang/String;)V
    .registers 2

    return-void
.end method

.method public onProviderEnabled(Ljava/lang/String;)V
    .registers 2

    return-void
.end method

.method public onStatusChanged(Ljava/lang/String;ILandroid/os/Bundle;)V
    .registers 4

    return-void
.end method
