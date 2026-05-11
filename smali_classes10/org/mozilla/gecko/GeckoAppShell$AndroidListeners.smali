.class Lorg/mozilla/gecko/GeckoAppShell$AndroidListeners;
.super Ljava/lang/Object;
.source "GeckoAppShell.java"

# interfaces
.implements Landroid/hardware/SensorEventListener;
.implements Landroid/location/LocationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/GeckoAppShell;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "AndroidListeners"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 435
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/gecko/GeckoAppShell-IA;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/gecko/GeckoAppShell$AndroidListeners;-><init>()V

    return-void
.end method


# virtual methods
.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .locals 0

    .line 437
    return-void
.end method

.method public onLocationChanged(Landroid/location/Location;)V
    .locals 12

    .line 508
    invoke-virtual {p1}, Landroid/location/Location;->hasAltitude()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Landroid/location/Location;->getAltitude()D

    move-result-wide v0

    goto :goto_0

    :cond_0
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    :goto_0
    move-wide v6, v0

    .line 510
    invoke-virtual {p1}, Landroid/location/Location;->hasAccuracy()Z

    move-result v0

    const/high16 v1, 0x7fc00000    # Float.NaN

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Landroid/location/Location;->getAccuracy()F

    move-result v0

    move v8, v0

    goto :goto_1

    :cond_1
    move v8, v1

    .line 513
    :goto_1
    invoke-virtual {p1}, Landroid/location/Location;->hasVerticalAccuracy()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Landroid/location/Location;->getVerticalAccuracyMeters()F

    move-result v0

    move v9, v0

    goto :goto_2

    :cond_2
    move v9, v1

    .line 515
    :goto_2
    invoke-virtual {p1}, Landroid/location/Location;->hasSpeed()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p1}, Landroid/location/Location;->getSpeed()F

    move-result v0

    move v11, v0

    goto :goto_3

    :cond_3
    move v11, v1

    .line 517
    :goto_3
    invoke-virtual {p1}, Landroid/location/Location;->hasBearing()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {p1}, Landroid/location/Location;->getBearing()F

    move-result v1

    :cond_4
    move v10, v1

    .line 521
    nop

    .line 522
    invoke-virtual {p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v2

    .line 523
    invoke-virtual {p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v4

    .line 521
    invoke-static/range {v2 .. v11}, Lorg/mozilla/gecko/GeckoAppShell;->onLocationChanged(DDDFFFF)V

    .line 529
    return-void
.end method

.method public onProviderDisabled(Ljava/lang/String;)V
    .locals 0

    .line 532
    return-void
.end method

.method public onProviderEnabled(Ljava/lang/String;)V
    .locals 0

    .line 535
    return-void
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .locals 13

    .line 441
    iget-object v0, p1, Landroid/hardware/SensorEvent;->sensor:Landroid/hardware/Sensor;

    invoke-virtual {v0}, Landroid/hardware/Sensor;->getType()I

    move-result v0

    .line 442
    nop

    .line 443
    nop

    .line 445
    iget-wide v1, p1, Landroid/hardware/SensorEvent;->timestamp:J

    const-wide/16 v3, 0x3e8

    div-long v10, v1, v3

    .line 447
    const/4 v1, 0x3

    const/4 v2, 0x4

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    sparse-switch v0, :sswitch_data_0

    move v7, v6

    move v8, v7

    move v9, v8

    goto/16 :goto_2

    .line 478
    :sswitch_0
    const/16 v7, 0xb

    if-ne v0, v7, :cond_0

    .line 479
    const/4 v0, 0x6

    goto :goto_0

    .line 480
    :cond_0
    const/4 v0, 0x7

    .line 481
    :goto_0
    iget-object v7, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v7, v7, v5

    .line 482
    iget-object v8, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v8, v8, v4

    .line 483
    iget-object v9, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v9, v9, v3

    .line 484
    iget-object v12, p1, Landroid/hardware/SensorEvent;->values:[F

    array-length v12, v12

    if-lt v12, v2, :cond_1

    .line 485
    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v6, p1, v1

    move v5, v9

    move v9, v6

    move v6, v7

    move v7, v8

    move v8, v5

    move v5, v0

    goto/16 :goto_2

    .line 490
    :cond_1
    iget-object v1, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v1, v1, v5

    iget-object v2, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v2, v2, v5

    mul-float/2addr v1, v2

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float/2addr v2, v1

    iget-object v1, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v1, v1, v4

    iget-object v5, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v4, v5, v4

    mul-float/2addr v1, v4

    sub-float/2addr v2, v1

    iget-object v1, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v1, v1, v3

    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    aget p1, p1, v3

    mul-float/2addr v1, p1

    sub-float/2addr v2, v1

    .line 495
    cmpl-float p1, v2, v6

    if-lez p1, :cond_2

    float-to-double v1, v2

    invoke-static {v1, v2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v1

    double-to-float p1, v1

    move v6, p1

    :cond_2
    move v5, v9

    move v9, v6

    move v6, v7

    move v7, v8

    move v8, v5

    move v5, v0

    goto :goto_2

    .line 471
    :sswitch_1
    nop

    .line 472
    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    aget p1, p1, v5

    .line 473
    const/4 v2, 0x5

    move v5, v2

    move v7, v6

    move v8, v7

    move v9, v8

    move v6, p1

    goto :goto_2

    .line 464
    :sswitch_2
    nop

    .line 465
    iget-object v0, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v0, v0, v5

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v0

    double-to-float v0, v0

    .line 466
    iget-object v1, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v1, v1, v4

    float-to-double v4, v1

    invoke-static {v4, v5}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v4

    double-to-float v1, v4

    .line 467
    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    aget p1, p1, v3

    float-to-double v3, p1

    invoke-static {v3, v4}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v3

    double-to-float p1, v3

    .line 468
    move v8, p1

    move v7, v1

    move v5, v2

    move v9, v6

    move v6, v0

    goto :goto_2

    .line 451
    :sswitch_3
    if-ne v0, v4, :cond_3

    .line 452
    move v1, v4

    goto :goto_1

    .line 453
    :cond_3
    const/16 v2, 0xa

    if-ne v0, v2, :cond_4

    .line 454
    goto :goto_1

    .line 456
    :cond_4
    move v1, v5

    .line 458
    :goto_1
    iget-object v0, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v0, v0, v5

    .line 459
    iget-object v2, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v2, v2, v4

    .line 460
    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    aget p1, p1, v3

    .line 461
    move v8, p1

    move v5, v1

    move v7, v2

    move v9, v6

    move v6, v0

    .line 500
    :goto_2
    invoke-static/range {v5 .. v11}, Lorg/mozilla/gecko/GeckoAppShell;->onSensorChanged(IFFFFJ)V

    .line 501
    return-void

    :sswitch_data_0
    .sparse-switch
        0x1 -> :sswitch_3
        0x3 -> :sswitch_3
        0x4 -> :sswitch_2
        0x5 -> :sswitch_1
        0xa -> :sswitch_3
        0xb -> :sswitch_0
        0xf -> :sswitch_0
    .end sparse-switch
.end method

.method public onStatusChanged(Ljava/lang/String;ILandroid/os/Bundle;)V
    .locals 0

    .line 538
    return-void
.end method
