.class public Lorg/mozilla/gecko/GeckoAppShell;
.super Ljava/lang/Object;
.source "GeckoAppShell.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/GeckoAppShell$GeckoCrashHandler;,
        Lorg/mozilla/gecko/GeckoAppShell$AndroidListeners;,
        Lorg/mozilla/gecko/GeckoAppShell$ScreenCompat;,
        Lorg/mozilla/gecko/GeckoAppShell$AndroidSScreenCompat;,
        Lorg/mozilla/gecko/GeckoAppShell$JellyBeanMR1ScreenCompat;
    }
.end annotation


# static fields
.field private static final ADDITIONAL_SEARCH_HEADER_RAM_THRESHOLD_MEGABYTES:I = 0x400

.field public static final APP_PREFS_NAME:Ljava/lang/String; = "GeckoApp"

.field private static final COARSE_POINTER:I = 0x1

.field private static final FINE_POINTER:I = 0x2

.field private static final HIGH_MEMORY_DEVICE_THRESHOLD_MB:I = 0x300

.field private static final HOVER_CAPABLE_POINTER:I = 0x4

.field public static final LINK_TYPE_ETHERNET:I = 0x1

.field public static final LINK_TYPE_MOBILE:I = 0x9

.field public static final LINK_TYPE_UNKNOWN:I = 0x0

.field public static final LINK_TYPE_USB:I = 0x2

.field public static final LINK_TYPE_WIFI:I = 0x3

.field public static final LINK_TYPE_WIMAX:I = 0x4

.field private static final LOGTAG:Ljava/lang/String; = "GeckoAppShell"

.field private static final NO_POINTER:I = 0x0

.field private static final POINTING_DEVICE_MOUSE:I = 0x1

.field private static final POINTING_DEVICE_NONE:I = 0x0

.field private static final POINTING_DEVICE_PEN:I = 0x4

.field private static final POINTING_DEVICE_TOUCH:I = 0x2

.field public static final PREFS_OOM_EXCEPTION:Ljava/lang/String; = "OOMException"

.field public static final SENSOR_ACCELERATION:I = 0x1

.field public static final SENSOR_GAME_ROTATION_VECTOR:I = 0x7

.field public static final SENSOR_GYROSCOPE:I = 0x4

.field public static final SENSOR_LIGHT:I = 0x5

.field public static final SENSOR_LINEAR_ACCELERATION:I = 0x3

.field public static final SENSOR_ORIENTATION:I = 0x0

.field public static final SENSOR_PROXIMITY:I = 0x2

.field public static final SENSOR_ROTATION_VECTOR:I = 0x6

.field static final WAKE_LOCKS_COUNT:I = 0x2

.field static final WAKE_LOCK_AUDIO_PLAYING:Ljava/lang/String; = "audio-playing"

.field static final WAKE_LOCK_CPU:Ljava/lang/String; = "cpu"

.field static final WAKE_LOCK_SCREEN:Ljava/lang/String; = "screen"

.field static final WAKE_LOCK_STATE_LOCKED_BACKGROUND:I = 0x2

.field static final WAKE_LOCK_STATE_LOCKED_FOREGROUND:I = 0x1

.field static final WAKE_LOCK_STATE_UNLOCKED:I = 0x0

.field static final WAKE_LOCK_VIDEO_PLAYING:Ljava/lang/String; = "video-playing"

.field public static final WPL_STATE_IS_DOCUMENT:I = 0x20000

.field public static final WPL_STATE_IS_NETWORK:I = 0x40000

.field public static final WPL_STATE_START:I = 0x1

.field public static final WPL_STATE_STOP:I = 0x10

.field private static gAccelerometerSensor:Landroid/hardware/Sensor;

.field private static gGameRotationVectorSensor:Landroid/hardware/Sensor;

.field private static gGyroscopeSensor:Landroid/hardware/Sensor;

.field private static gLightSensor:Landroid/hardware/Sensor;

.field private static gLinearAccelerometerSensor:Landroid/hardware/Sensor;

.field private static gOrientationSensor:Landroid/hardware/Sensor;

.field private static gRotationVectorSensor:Landroid/hardware/Sensor;

.field private static volatile locationHighAccuracyEnabled:Z

.field private static volatile locationListeningRequested:Z

.field private static volatile locationPaused:Z

.field private static final sAndroidListeners:Lorg/mozilla/gecko/GeckoAppShell$AndroidListeners;

.field private static sAppNotes:Ljava/lang/String;

.field private static sApplicationContext:Landroid/content/Context;

.field private static sConnectivityManager:Landroid/net/ConnectivityManager;

.field private static sCrashHandler:Lorg/mozilla/geckoview/CrashHandler;

.field private static sCrashHandlerService:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "+",
            "Landroid/app/Service;",
            ">;"
        }
    .end annotation
.end field

.field private static sDensityDpiOverride:I

.field private static sDensityOverride:Ljava/lang/Float;

.field private static volatile sDisplayId:I

.field private static sIs24HourFormat:Ljava/lang/Boolean;

.field static final sScreenCompat:Lorg/mozilla/gecko/GeckoAppShell$ScreenCompat;

.field private static sScreenDepth:I

.field private static sScreenRefreshRate:Ljava/lang/Float;

.field private static sScreenSizeOverride:Landroid/graphics/Rect;

.field private static sTotalRam:I

.field private static sUseMaxScreenDepth:Z

.field private static sVibrationEndTime:J

.field private static sWakeLocks:Landroidx/collection/SimpleArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/collection/SimpleArrayMap<",
            "Ljava/lang/String;",
            "Landroid/os/PowerManager$WakeLock;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$sfgetsDisplayId()I
    .locals 1

    sget v0, Lorg/mozilla/gecko/GeckoAppShell;->sDisplayId:I

    return v0
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 186
    const/4 v0, 0x0

    sput-boolean v0, Lorg/mozilla/gecko/GeckoAppShell;->locationListeningRequested:Z

    .line 187
    sput-boolean v0, Lorg/mozilla/gecko/GeckoAppShell;->locationPaused:Z

    .line 541
    new-instance v1, Lorg/mozilla/gecko/GeckoAppShell$AndroidListeners;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lorg/mozilla/gecko/GeckoAppShell$AndroidListeners;-><init>(Lorg/mozilla/gecko/GeckoAppShell-IA;)V

    sput-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sAndroidListeners:Lorg/mozilla/gecko/GeckoAppShell$AndroidListeners;

    .line 1199
    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    sput-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sIs24HourFormat:Ljava/lang/Boolean;

    .line 1604
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1f

    if-lt v1, v3, :cond_0

    .line 1605
    new-instance v1, Lorg/mozilla/gecko/GeckoAppShell$AndroidSScreenCompat;

    invoke-direct {v1, v2}, Lorg/mozilla/gecko/GeckoAppShell$AndroidSScreenCompat;-><init>(Lorg/mozilla/gecko/GeckoAppShell-IA;)V

    sput-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sScreenCompat:Lorg/mozilla/gecko/GeckoAppShell$ScreenCompat;

    goto :goto_0

    .line 1607
    :cond_0
    new-instance v1, Lorg/mozilla/gecko/GeckoAppShell$JellyBeanMR1ScreenCompat;

    invoke-direct {v1, v2}, Lorg/mozilla/gecko/GeckoAppShell$JellyBeanMR1ScreenCompat;-><init>(Lorg/mozilla/gecko/GeckoAppShell-IA;)V

    sput-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sScreenCompat:Lorg/mozilla/gecko/GeckoAppShell$ScreenCompat;

    .line 1612
    :goto_0
    sput v0, Lorg/mozilla/gecko/GeckoAppShell;->sDisplayId:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 94
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static declared-synchronized appendAppNotesToCrashReport(Ljava/lang/String;)V
    .locals 3

    const-class v0, Lorg/mozilla/gecko/GeckoAppShell;

    monitor-enter v0

    .line 178
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sAppNotes:Ljava/lang/String;

    if-nez v1, :cond_0

    .line 179
    sput-object p0, Lorg/mozilla/gecko/GeckoAppShell;->sAppNotes:Ljava/lang/String;

    goto :goto_0

    .line 181
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lorg/mozilla/gecko/GeckoAppShell;->sAppNotes:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0xa

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lorg/mozilla/gecko/GeckoAppShell;->sAppNotes:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 183
    :goto_0
    monitor-exit v0

    return-void

    .line 177
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private static cancelVibrate()V
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 973
    const-wide/16 v0, 0x0

    sput-wide v0, Lorg/mozilla/gecko/GeckoAppShell;->sVibrationEndTime:J

    .line 975
    :try_start_0
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->vibrator()Landroid/os/Vibrator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Vibrator;->cancel()V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 978
    goto :goto_0

    .line 976
    :catch_0
    move-exception v0

    .line 977
    const-string v0, "GeckoAppShell"

    const-string v1, "No VIBRATE permission"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 979
    :goto_0
    return-void
.end method

.method private static crashByUncaughtException()V
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1781
    new-instance v0, Lorg/mozilla/gecko/GeckoAppShell$3;

    const-string v1, "UncaughtExceptionThread"

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/GeckoAppShell$3;-><init>(Ljava/lang/String;)V

    .line 1788
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 1789
    return-void
.end method

.method private static determineReliableLocation(Landroid/location/Location;Landroid/location/Location;)Landroid/location/Location;
    .locals 8

    .line 302
    nop

    .line 303
    invoke-virtual {p0}, Landroid/location/Location;->getElapsedRealtimeNanos()J

    move-result-wide v0

    invoke-virtual {p1}, Landroid/location/Location;->getElapsedRealtimeNanos()J

    move-result-wide v2

    sub-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(J)J

    move-result-wide v0

    const-wide v2, 0x165a0bc00L

    cmp-long v0, v0, v2

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-gtz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    .line 304
    :goto_0
    invoke-static {p0}, Lorg/mozilla/gecko/GeckoAppShell;->getLocationAccuracy(Landroid/location/Location;)F

    move-result v3

    invoke-static {p1}, Lorg/mozilla/gecko/GeckoAppShell;->getLocationAccuracy(Landroid/location/Location;)F

    move-result v4

    cmpg-float v3, v3, v4

    if-gez v3, :cond_1

    move v3, v1

    goto :goto_1

    :cond_1
    move v3, v2

    .line 305
    :goto_1
    invoke-virtual {p0}, Landroid/location/Location;->getElapsedRealtimeNanos()J

    move-result-wide v4

    invoke-virtual {p1}, Landroid/location/Location;->getElapsedRealtimeNanos()J

    move-result-wide v6

    cmp-long v4, v4, v6

    if-lez v4, :cond_2

    goto :goto_2

    :cond_2
    move v1, v2

    .line 306
    :goto_2
    if-eqz v0, :cond_4

    .line 307
    if-eqz v3, :cond_3

    goto :goto_3

    :cond_3
    move-object p0, p1

    :goto_3
    return-object p0

    .line 309
    :cond_4
    if-eqz v1, :cond_5

    goto :goto_4

    :cond_5
    move-object p0, p1

    :goto_4
    return-object p0
.end method

.method private static disableBatteryNotifications()V
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 1220
    invoke-static {}, Lorg/mozilla/gecko/GeckoBatteryManager;->disableNotifications()V

    .line 1221
    return-void
.end method

.method private static disableNetworkNotifications()V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 1247
    new-instance v0, Lorg/mozilla/gecko/GeckoAppShell$1;

    invoke-direct {v0}, Lorg/mozilla/gecko/GeckoAppShell$1;-><init>()V

    invoke-static {v0}, Lorg/mozilla/gecko/util/ThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1254
    return-void
.end method

.method private static disableSensor(I)V
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 698
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "sensor"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/SensorManager;

    .line 700
    packed-switch p0, :pswitch_data_0

    .line 745
    :pswitch_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Error! Can\'t disable unknown SENSOR type "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "GeckoAppShell"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 702
    :pswitch_1
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->gGameRotationVectorSensor:Landroid/hardware/Sensor;

    if-eqz p0, :cond_0

    .line 703
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->sAndroidListeners:Lorg/mozilla/gecko/GeckoAppShell$AndroidListeners;

    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->gGameRotationVectorSensor:Landroid/hardware/Sensor;

    invoke-virtual {v0, p0, v1}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;)V

    .line 704
    goto :goto_0

    .line 709
    :cond_0
    :pswitch_2
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->gRotationVectorSensor:Landroid/hardware/Sensor;

    if-eqz p0, :cond_1

    .line 710
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->sAndroidListeners:Lorg/mozilla/gecko/GeckoAppShell$AndroidListeners;

    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->gRotationVectorSensor:Landroid/hardware/Sensor;

    invoke-virtual {v0, p0, v1}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;)V

    .line 711
    goto :goto_0

    .line 728
    :pswitch_3
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->gLightSensor:Landroid/hardware/Sensor;

    if-eqz p0, :cond_2

    .line 729
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->sAndroidListeners:Lorg/mozilla/gecko/GeckoAppShell$AndroidListeners;

    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->gLightSensor:Landroid/hardware/Sensor;

    invoke-virtual {v0, p0, v1}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;)V

    goto :goto_0

    .line 740
    :pswitch_4
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->gGyroscopeSensor:Landroid/hardware/Sensor;

    if-eqz p0, :cond_2

    .line 741
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->sAndroidListeners:Lorg/mozilla/gecko/GeckoAppShell$AndroidListeners;

    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->gGyroscopeSensor:Landroid/hardware/Sensor;

    invoke-virtual {v0, p0, v1}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;)V

    goto :goto_0

    .line 734
    :pswitch_5
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->gLinearAccelerometerSensor:Landroid/hardware/Sensor;

    if-eqz p0, :cond_2

    .line 735
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->sAndroidListeners:Lorg/mozilla/gecko/GeckoAppShell$AndroidListeners;

    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->gLinearAccelerometerSensor:Landroid/hardware/Sensor;

    invoke-virtual {v0, p0, v1}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;)V

    goto :goto_0

    .line 722
    :pswitch_6
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->gAccelerometerSensor:Landroid/hardware/Sensor;

    if-eqz p0, :cond_2

    .line 723
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->sAndroidListeners:Lorg/mozilla/gecko/GeckoAppShell$AndroidListeners;

    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->gAccelerometerSensor:Landroid/hardware/Sensor;

    invoke-virtual {v0, p0, v1}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;)V

    goto :goto_0

    .line 716
    :cond_1
    :pswitch_7
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->gOrientationSensor:Landroid/hardware/Sensor;

    if-eqz p0, :cond_2

    .line 717
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->sAndroidListeners:Lorg/mozilla/gecko/GeckoAppShell$AndroidListeners;

    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->gOrientationSensor:Landroid/hardware/Sensor;

    invoke-virtual {v0, p0, v1}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;)V

    .line 747
    :cond_2
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method private static enableBatteryNotifications()V
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 1215
    invoke-static {}, Lorg/mozilla/gecko/GeckoBatteryManager;->enableNotifications()V

    .line 1216
    return-void
.end method

.method private static enableLocationHighAccuracy(Z)V
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 418
    sput-boolean p0, Lorg/mozilla/gecko/GeckoAppShell;->locationHighAccuracyEnabled:Z

    .line 419
    return-void
.end method

.method private static declared-synchronized enableLocationUpdates(Z)Z
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    const-class v0, Lorg/mozilla/gecko/GeckoAppShell;

    monitor-enter v0

    .line 336
    :try_start_0
    sput-boolean p0, Lorg/mozilla/gecko/GeckoAppShell;->locationListeningRequested:Z

    .line 337
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->updateLocationListeners()Z

    move-result p0

    .line 339
    if-nez p0, :cond_0

    sget-boolean v1, Lorg/mozilla/gecko/GeckoAppShell;->locationListeningRequested:Z

    if-eqz v1, :cond_0

    .line 341
    const/4 v1, 0x0

    sput-boolean v1, Lorg/mozilla/gecko/GeckoAppShell;->locationListeningRequested:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 343
    :cond_0
    monitor-exit v0

    return p0

    .line 335
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private static enableNetworkNotifications()V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 1242
    new-instance v0, Lorg/mozilla/gecko/GeckoAppShell$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/mozilla/gecko/GeckoAppShell$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0}, Lorg/mozilla/gecko/util/ThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1243
    return-void
.end method

.method private static enableSensor(I)V
    .locals 4
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 611
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "sensor"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/SensorManager;

    .line 613
    const/4 v1, 0x3

    const/4 v2, 0x0

    packed-switch p0, :pswitch_data_0

    .line 690
    :pswitch_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Error! Can\'t enable unknown SENSOR type "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "GeckoAppShell"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_0

    .line 615
    :pswitch_1
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->gGameRotationVectorSensor:Landroid/hardware/Sensor;

    if-nez p0, :cond_0

    .line 616
    const/16 p0, 0xf

    invoke-virtual {v0, p0}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object p0

    sput-object p0, Lorg/mozilla/gecko/GeckoAppShell;->gGameRotationVectorSensor:Landroid/hardware/Sensor;

    .line 618
    :cond_0
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->gGameRotationVectorSensor:Landroid/hardware/Sensor;

    if-eqz p0, :cond_1

    .line 619
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->sAndroidListeners:Lorg/mozilla/gecko/GeckoAppShell$AndroidListeners;

    sget-object v3, Lorg/mozilla/gecko/GeckoAppShell;->gGameRotationVectorSensor:Landroid/hardware/Sensor;

    invoke-virtual {v0, p0, v3, v2}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    .line 622
    :cond_1
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->gGameRotationVectorSensor:Landroid/hardware/Sensor;

    if-eqz p0, :cond_2

    .line 623
    goto/16 :goto_0

    .line 628
    :cond_2
    :pswitch_2
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->gRotationVectorSensor:Landroid/hardware/Sensor;

    if-nez p0, :cond_3

    .line 629
    const/16 p0, 0xb

    invoke-virtual {v0, p0}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object p0

    sput-object p0, Lorg/mozilla/gecko/GeckoAppShell;->gRotationVectorSensor:Landroid/hardware/Sensor;

    .line 631
    :cond_3
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->gRotationVectorSensor:Landroid/hardware/Sensor;

    if-eqz p0, :cond_4

    .line 632
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->sAndroidListeners:Lorg/mozilla/gecko/GeckoAppShell$AndroidListeners;

    sget-object v3, Lorg/mozilla/gecko/GeckoAppShell;->gRotationVectorSensor:Landroid/hardware/Sensor;

    invoke-virtual {v0, p0, v3, v2}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    .line 635
    :cond_4
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->gRotationVectorSensor:Landroid/hardware/Sensor;

    if-eqz p0, :cond_9

    .line 636
    goto/16 :goto_0

    .line 661
    :pswitch_3
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->gLightSensor:Landroid/hardware/Sensor;

    if-nez p0, :cond_5

    .line 662
    const/4 p0, 0x5

    invoke-virtual {v0, p0}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object p0

    sput-object p0, Lorg/mozilla/gecko/GeckoAppShell;->gLightSensor:Landroid/hardware/Sensor;

    .line 664
    :cond_5
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->gLightSensor:Landroid/hardware/Sensor;

    if-eqz p0, :cond_b

    .line 665
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->sAndroidListeners:Lorg/mozilla/gecko/GeckoAppShell$AndroidListeners;

    sget-object v2, Lorg/mozilla/gecko/GeckoAppShell;->gLightSensor:Landroid/hardware/Sensor;

    invoke-virtual {v0, p0, v2, v1}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    goto :goto_0

    .line 680
    :pswitch_4
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->gGyroscopeSensor:Landroid/hardware/Sensor;

    if-nez p0, :cond_6

    .line 681
    const/4 p0, 0x4

    invoke-virtual {v0, p0}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object p0

    sput-object p0, Lorg/mozilla/gecko/GeckoAppShell;->gGyroscopeSensor:Landroid/hardware/Sensor;

    .line 683
    :cond_6
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->gGyroscopeSensor:Landroid/hardware/Sensor;

    if-eqz p0, :cond_b

    .line 684
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->sAndroidListeners:Lorg/mozilla/gecko/GeckoAppShell$AndroidListeners;

    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->gGyroscopeSensor:Landroid/hardware/Sensor;

    invoke-virtual {v0, p0, v1, v2}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    goto :goto_0

    .line 670
    :pswitch_5
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->gLinearAccelerometerSensor:Landroid/hardware/Sensor;

    if-nez p0, :cond_7

    .line 671
    const/16 p0, 0xa

    invoke-virtual {v0, p0}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object p0

    sput-object p0, Lorg/mozilla/gecko/GeckoAppShell;->gLinearAccelerometerSensor:Landroid/hardware/Sensor;

    .line 673
    :cond_7
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->gLinearAccelerometerSensor:Landroid/hardware/Sensor;

    if-eqz p0, :cond_b

    .line 674
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->sAndroidListeners:Lorg/mozilla/gecko/GeckoAppShell$AndroidListeners;

    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->gLinearAccelerometerSensor:Landroid/hardware/Sensor;

    invoke-virtual {v0, p0, v1, v2}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    goto :goto_0

    .line 651
    :pswitch_6
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->gAccelerometerSensor:Landroid/hardware/Sensor;

    if-nez p0, :cond_8

    .line 652
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object p0

    sput-object p0, Lorg/mozilla/gecko/GeckoAppShell;->gAccelerometerSensor:Landroid/hardware/Sensor;

    .line 654
    :cond_8
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->gAccelerometerSensor:Landroid/hardware/Sensor;

    if-eqz p0, :cond_b

    .line 655
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->sAndroidListeners:Lorg/mozilla/gecko/GeckoAppShell$AndroidListeners;

    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->gAccelerometerSensor:Landroid/hardware/Sensor;

    invoke-virtual {v0, p0, v1, v2}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    goto :goto_0

    .line 641
    :cond_9
    :pswitch_7
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->gOrientationSensor:Landroid/hardware/Sensor;

    if-nez p0, :cond_a

    .line 642
    invoke-virtual {v0, v1}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object p0

    sput-object p0, Lorg/mozilla/gecko/GeckoAppShell;->gOrientationSensor:Landroid/hardware/Sensor;

    .line 644
    :cond_a
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->gOrientationSensor:Landroid/hardware/Sensor;

    if-eqz p0, :cond_b

    .line 645
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->sAndroidListeners:Lorg/mozilla/gecko/GeckoAppShell$AndroidListeners;

    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->gOrientationSensor:Landroid/hardware/Sensor;

    invoke-virtual {v0, p0, v1, v2}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    .line 692
    :cond_b
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method private static ensureConnectivityManager()V
    .locals 2

    .line 984
    sget-object v0, Lorg/mozilla/gecko/GeckoAppShell;->sConnectivityManager:Landroid/net/ConnectivityManager;

    if-nez v0, :cond_0

    .line 987
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "connectivity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    sput-object v0, Lorg/mozilla/gecko/GeckoAppShell;->sConnectivityManager:Landroid/net/ConnectivityManager;

    .line 989
    :cond_0
    return-void
.end method

.method public static declared-synchronized ensureCrashHandling(Ljava/lang/Class;)Lorg/mozilla/geckoview/CrashHandler;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Landroid/app/Service;",
            ">;)",
            "Lorg/mozilla/geckoview/CrashHandler;"
        }
    .end annotation

    const-class v0, Lorg/mozilla/gecko/GeckoAppShell;

    monitor-enter v0

    .line 154
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sCrashHandler:Lorg/mozilla/geckoview/CrashHandler;

    if-nez v1, :cond_0

    .line 155
    new-instance v1, Lorg/mozilla/gecko/GeckoAppShell$GeckoCrashHandler;

    invoke-direct {v1, p0}, Lorg/mozilla/gecko/GeckoAppShell$GeckoCrashHandler;-><init>(Ljava/lang/Class;)V

    sput-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sCrashHandler:Lorg/mozilla/geckoview/CrashHandler;

    .line 158
    :cond_0
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->sCrashHandler:Lorg/mozilla/geckoview/CrashHandler;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    .line 153
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method static getAllPointerCapabilities()I
    .locals 6

    .line 1366
    nop

    .line 1368
    invoke-static {}, Landroid/view/InputDevice;->getDeviceIds()[I

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v2, v1, :cond_2

    aget v4, v0, v2

    .line 1369
    invoke-static {v4}, Landroid/view/InputDevice;->getDevice(I)Landroid/view/InputDevice;

    move-result-object v4

    .line 1370
    if-eqz v4, :cond_1

    invoke-static {v4}, Lorg/mozilla/gecko/util/InputDeviceUtils;->isPointerTypeDevice(Landroid/view/InputDevice;)Z

    move-result v5

    if-nez v5, :cond_0

    .line 1371
    goto :goto_1

    .line 1374
    :cond_0
    invoke-static {v4}, Lorg/mozilla/gecko/GeckoAppShell;->getPointerCapabilities(Landroid/view/InputDevice;)I

    move-result v4

    or-int/2addr v3, v4

    .line 1368
    :cond_1
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1377
    :cond_2
    return v3
.end method

.method public static getAppName()Ljava/lang/String;
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1758
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 1759
    invoke-virtual {v0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    .line 1760
    iget v2, v1, Landroid/content/pm/ApplicationInfo;->labelRes:I

    .line 1761
    if-nez v2, :cond_0

    iget-object v0, v1, Landroid/content/pm/ApplicationInfo;->nonLocalizedLabel:Ljava/lang/CharSequence;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method public static declared-synchronized getAppNotes()Ljava/lang/String;
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        exceptionMode = "ignore"
    .end annotation

    const-class v0, Lorg/mozilla/gecko/GeckoAppShell;

    monitor-enter v0

    .line 174
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sAppNotes:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    .line 174
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public static getApplicationContext()Landroid/content/Context;
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1203
    sget-object v0, Lorg/mozilla/gecko/GeckoAppShell;->sApplicationContext:Landroid/content/Context;

    return-object v0
.end method

.method public static getAudioOutputFramesPerBuffer()I
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "any"
    .end annotation

    .line 1679
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "audio"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    .line 1680
    const/16 v1, 0x200

    if-nez v0, :cond_0

    .line 1681
    return v1

    .line 1683
    :cond_0
    const-string v2, "android.media.property.OUTPUT_FRAMES_PER_BUFFER"

    invoke-virtual {v0, v2}, Landroid/media/AudioManager;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1684
    if-nez v0, :cond_1

    .line 1685
    return v1

    .line 1687
    :cond_1
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public static getAudioOutputSampleRate()I
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "any"
    .end annotation

    .line 1700
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "audio"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    .line 1701
    const v1, 0xac44

    if-nez v0, :cond_0

    .line 1702
    return v1

    .line 1704
    :cond_0
    const-string v2, "android.media.property.OUTPUT_SAMPLE_RATE"

    invoke-virtual {v0, v2}, Landroid/media/AudioManager;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1705
    if-nez v0, :cond_1

    .line 1706
    return v1

    .line 1708
    :cond_1
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method private static getBitmapFromDrawable(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;
    .locals 5

    .line 1146
    instance-of v0, p0, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v0, :cond_0

    .line 1147
    check-cast p0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    .line 1150
    :cond_0
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    .line 1151
    const/4 v1, 0x1

    if-lez v0, :cond_1

    goto :goto_0

    :cond_1
    move v0, v1

    .line 1152
    :goto_0
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v2

    .line 1153
    if-lez v2, :cond_2

    move v1, v2

    .line 1155
    :cond_2
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 1156
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 1157
    invoke-virtual {v1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v2

    invoke-virtual {v1}, Landroid/graphics/Canvas;->getHeight()I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {p0, v4, v4, v2, v3}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 1158
    invoke-virtual {p0, v1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 1160
    return-object v0
.end method

.method public static declared-synchronized getCrashHandlerService()Ljava/lang/Class;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "+",
            "Landroid/app/Service;",
            ">;"
        }
    .end annotation

    const-class v0, Lorg/mozilla/gecko/GeckoAppShell;

    monitor-enter v0

    .line 169
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sCrashHandlerService:Ljava/lang/Class;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    .line 169
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method private static getCurrentBatteryInformation()[D
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 1225
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/gecko/GeckoBatteryManager;->getCurrentInformation(Landroid/content/Context;)[D

    move-result-object v0

    return-object v0
.end method

.method private static getCurrentNetworkInformation()[D
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 1237
    invoke-static {}, Lorg/mozilla/gecko/GeckoNetworkManager;->getInstance()Lorg/mozilla/gecko/GeckoNetworkManager;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/gecko/GeckoNetworkManager;->getCurrentInformation()[D

    move-result-object v0

    return-object v0
.end method

.method private static getDNSDomains()Ljava/lang/String;
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
        exceptionMode = "nsresult"
    .end annotation

    .line 1039
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->ensureConnectivityManager()V

    .line 1040
    sget-object v0, Lorg/mozilla/gecko/GeckoAppShell;->sConnectivityManager:Landroid/net/ConnectivityManager;

    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v0

    .line 1041
    const-string v1, ""

    if-nez v0, :cond_0

    .line 1042
    return-object v1

    .line 1045
    :cond_0
    sget-object v2, Lorg/mozilla/gecko/GeckoAppShell;->sConnectivityManager:Landroid/net/ConnectivityManager;

    invoke-virtual {v2, v0}, Landroid/net/ConnectivityManager;->getLinkProperties(Landroid/net/Network;)Landroid/net/LinkProperties;

    move-result-object v0

    .line 1046
    if-nez v0, :cond_1

    .line 1047
    return-object v1

    .line 1050
    :cond_1
    invoke-virtual {v0}, Landroid/net/LinkProperties;->getDomains()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getDefaultLocales()[Ljava/lang/String;
    .locals 5
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1738
    invoke-static {}, Landroid/os/LocaleList;->getDefault()Landroid/os/LocaleList;

    move-result-object v0

    .line 1739
    invoke-virtual {v0}, Landroid/os/LocaleList;->size()I

    move-result v1

    .line 1740
    new-array v2, v1, [Ljava/lang/String;

    .line 1741
    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_0

    .line 1742
    invoke-virtual {v0, v3}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/Locale;->toLanguageTag()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    .line 1741
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1744
    :cond_0
    return-object v2
.end method

.method private static declared-synchronized getDensity()F
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    const-class v0, Lorg/mozilla/gecko/GeckoAppShell;

    monitor-enter v0

    .line 858
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sDensityOverride:Ljava/lang/Float;

    if-eqz v1, :cond_0

    .line 859
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sDensityOverride:Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return v1

    .line 862
    :cond_0
    :try_start_1
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sScreenCompat:Lorg/mozilla/gecko/GeckoAppShell$ScreenCompat;

    sget v2, Lorg/mozilla/gecko/GeckoAppShell;->sDisplayId:I

    invoke-interface {v1, v2}, Lorg/mozilla/gecko/GeckoAppShell$ScreenCompat;->getDensity(I)F

    move-result v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return v1

    .line 857
    :catchall_0
    move-exception v1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method static getDisplayId()I
    .locals 1

    .line 1648
    sget v0, Lorg/mozilla/gecko/GeckoAppShell;->sDisplayId:I

    return v0
.end method

.method private static declared-synchronized getDpi()I
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    const-class v0, Lorg/mozilla/gecko/GeckoAppShell;

    monitor-enter v0

    .line 839
    :try_start_0
    sget v1, Lorg/mozilla/gecko/GeckoAppShell;->sDensityDpiOverride:I

    if-eqz v1, :cond_0

    .line 840
    sget v1, Lorg/mozilla/gecko/GeckoAppShell;->sDensityDpiOverride:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return v1

    .line 842
    :cond_0
    :try_start_1
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sScreenCompat:Lorg/mozilla/gecko/GeckoAppShell$ScreenCompat;

    sget v2, Lorg/mozilla/gecko/GeckoAppShell;->sDisplayId:I

    invoke-interface {v1, v2}, Lorg/mozilla/gecko/GeckoAppShell$ScreenCompat;->getDensityDpi(I)I

    move-result v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return v1

    .line 838
    :catchall_0
    move-exception v1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method private static getDrawableForExtension(Landroid/content/pm/PackageManager;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .locals 3

    .line 1169
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1170
    invoke-static {p1}, Lorg/mozilla/gecko/GeckoAppShell;->getMimeTypeFromExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1171
    const/4 v1, 0x0

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_2

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 1174
    const/4 p1, 0x0

    invoke-virtual {p0, v0, p1}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v0

    .line 1175
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-nez v2, :cond_0

    return-object v1

    .line 1177
    :cond_0
    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/pm/ResolveInfo;

    .line 1179
    if-nez p1, :cond_1

    return-object v1

    .line 1181
    :cond_1
    iget-object p1, p1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    .line 1183
    invoke-virtual {p1, p0}, Landroid/content/pm/ActivityInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0

    .line 1172
    :cond_2
    return-object v1
.end method

.method private static getExceptionStackTrace(Ljava/lang/Throwable;)Ljava/lang/String;
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        exceptionMode = "ignore"
    .end annotation

    .line 283
    invoke-static {p0}, Lorg/mozilla/geckoview/CrashHandler;->getRootException(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    move-result-object p0

    invoke-static {p0}, Lorg/mozilla/geckoview/CrashHandler;->getExceptionStackTrace(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getExtensionFromMimeType(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 760
    invoke-static {}, Landroid/webkit/MimeTypeMap;->getSingleton()Landroid/webkit/MimeTypeMap;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/webkit/MimeTypeMap;->getExtensionFromMimeType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getIconForExtension(Ljava/lang/String;I)[B
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 1109
    nop

    .line 1110
    if-gtz p1, :cond_0

    .line 1111
    const/16 p1, 0x10

    .line 1114
    :cond_0
    nop

    .line 1115
    const/4 v0, 0x1

    if-eqz p0, :cond_1

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-le v1, v0, :cond_1

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x2e

    if-ne v1, v2, :cond_1

    .line 1116
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 1119
    :cond_1
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 1120
    invoke-static {v1, p0}, Lorg/mozilla/gecko/GeckoAppShell;->getDrawableForExtension(Landroid/content/pm/PackageManager;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    .line 1121
    if-nez p0, :cond_2

    .line 1125
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget v1, Lorg/mozilla/geckoview/R$drawable;->ic_generic_file:I

    .line 1127
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v2

    .line 1124
    invoke-static {p0, v1, v2}, Landroidx/core/content/res/ResourcesCompat;->getDrawable(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    .line 1130
    :cond_2
    invoke-static {p0}, Lorg/mozilla/gecko/GeckoAppShell;->getBitmapFromDrawable(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 1131
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    if-ne v1, p1, :cond_3

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    if-eq v1, p1, :cond_4

    .line 1132
    :cond_3
    invoke-static {p0, p1, p1, v0}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 1135
    :cond_4
    mul-int/2addr p1, p1

    mul-int/lit8 p1, p1, 0x4

    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 1136
    invoke-virtual {p0, p1}, Landroid/graphics/Bitmap;->copyPixelsToBuffer(Ljava/nio/Buffer;)V

    .line 1138
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 1139
    :catch_0
    move-exception p0

    .line 1140
    const-string p1, "GeckoAppShell"

    const-string v0, "getIconForExtension failed."

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1141
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getIs24HourFormat()Z
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1753
    sget-object v0, Lorg/mozilla/gecko/GeckoAppShell;->sIs24HourFormat:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method private static getKeyboardLayout()Ljava/lang/String;
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 1094
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 1095
    invoke-virtual {v0}, Landroid/view/inputmethod/InputMethodManager;->getCurrentInputMethodSubtype()Landroid/view/inputmethod/InputMethodSubtype;

    move-result-object v0

    .line 1096
    if-nez v0, :cond_0

    .line 1097
    const/4 v0, 0x0

    return-object v0

    .line 1103
    :cond_0
    invoke-virtual {v0}, Landroid/view/inputmethod/InputMethodSubtype;->getLanguageTag()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static getLastKnownLocation(Landroid/location/LocationManager;)Landroid/location/Location;
    .locals 3

    .line 315
    nop

    .line 316
    invoke-virtual {p0}, Landroid/location/LocationManager;->getAllProviders()Ljava/util/List;

    move-result-object v0

    .line 318
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 319
    invoke-virtual {p0, v2}, Landroid/location/LocationManager;->getLastKnownLocation(Ljava/lang/String;)Landroid/location/Location;

    move-result-object v2

    .line 320
    if-nez v2, :cond_0

    .line 321
    goto :goto_0

    .line 324
    :cond_0
    if-nez v1, :cond_1

    .line 325
    nop

    .line 326
    move-object v1, v2

    goto :goto_0

    .line 328
    :cond_1
    invoke-static {v1, v2}, Lorg/mozilla/gecko/GeckoAppShell;->determineReliableLocation(Landroid/location/Location;Landroid/location/Location;)Landroid/location/Location;

    move-result-object v1

    .line 329
    goto :goto_0

    .line 330
    :cond_2
    return-object v1
.end method

.method private static getLocationAccuracy(Landroid/location/Location;)F
    .locals 1

    .line 294
    invoke-virtual {p0}, Landroid/location/Location;->getAccuracy()F

    move-result v0

    .line 295
    invoke-virtual {p0}, Landroid/location/Location;->hasAccuracy()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    cmpl-float p0, v0, p0

    if-lez p0, :cond_0

    goto :goto_0

    :cond_0
    const v0, 0x447a4000    # 1001.0f

    :goto_0
    return v0
.end method

.method private static getLocationManager(Landroid/content/Context;)Landroid/location/LocationManager;
    .locals 2

    .line 405
    :try_start_0
    const-string v0, "location"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/location/LocationManager;
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 406
    :catch_0
    move-exception p0

    .line 411
    const-string v0, "GeckoAppShell"

    const-string v1, "LOCATION_SERVICE not found?!"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 412
    const/4 p0, 0x0

    return-object p0
.end method

.method private static getMaxTouchPoints()I
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 1310
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 1311
    const-string v1, "android.hardware.touchscreen.multitouch.jazzhand"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1313
    const/4 v0, 0x5

    return v0

    .line 1314
    :cond_0
    const-string v1, "android.hardware.touchscreen.multitouch.distinct"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x2

    if-eqz v1, :cond_1

    .line 1316
    return v2

    .line 1317
    :cond_1
    const-string v1, "android.hardware.touchscreen.multitouch"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1319
    return v2

    .line 1320
    :cond_2
    const-string v1, "android.hardware.touchscreen"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1322
    const/4 v0, 0x1

    return v0

    .line 1324
    :cond_3
    const/4 v0, 0x0

    return v0
.end method

.method private static getMemoryUsage(Ljava/lang/String;)I
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 1766
    new-instance v0, Landroid/os/Debug$MemoryInfo;

    invoke-direct {v0}, Landroid/os/Debug$MemoryInfo;-><init>()V

    .line 1767
    invoke-static {v0}, Landroid/os/Debug;->getMemoryInfo(Landroid/os/Debug$MemoryInfo;)V

    .line 1768
    invoke-virtual {v0, p0}, Landroid/os/Debug$MemoryInfo;->getMemoryStat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1769
    const/4 v0, -0x1

    if-nez p0, :cond_0

    .line 1770
    return v0

    .line 1773
    :cond_0
    :try_start_0
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    .line 1774
    :catch_0
    move-exception p0

    .line 1775
    return v0
.end method

.method public static getMimeTypeFromExtension(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 1164
    invoke-static {}, Landroid/webkit/MimeTypeMap;->getSingleton()Landroid/webkit/MimeTypeMap;

    move-result-object v0

    .line 1165
    invoke-virtual {v0, p0}, Landroid/webkit/MimeTypeMap;->getMimeTypeFromExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getMimeTypeFromExtensions(Ljava/lang/String;)Ljava/lang/String;
    .locals 7
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 765
    new-instance v0, Ljava/util/StringTokenizer;

    const-string v1, ".,; "

    invoke-direct {v0, p0, v1}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 766
    nop

    .line 767
    const/4 p0, 0x0

    move-object v1, p0

    .line 768
    :goto_0
    invoke-virtual {v0}, Ljava/util/StringTokenizer;->hasMoreElements()Z

    move-result v2

    const-string v3, "*"

    if-eqz v2, :cond_5

    .line 769
    invoke-virtual {v0}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v2

    .line 770
    invoke-static {v2}, Lorg/mozilla/gecko/GeckoAppShell;->getMimeTypeFromExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 771
    if-nez v2, :cond_0

    goto :goto_0

    .line 772
    :cond_0
    const/16 v4, 0x2f

    invoke-virtual {v2, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    .line 773
    const/4 v5, 0x0

    invoke-virtual {v2, v5, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .line 774
    invoke-virtual {v5, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_2

    if-nez p0, :cond_1

    goto :goto_1

    :cond_1
    move-object v5, v3

    :goto_1
    move-object p0, v5

    .line 775
    :cond_2
    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v2, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    .line 776
    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_4

    if-nez v1, :cond_3

    move-object v3, v2

    :cond_3
    move-object v1, v3

    .line 777
    :cond_4
    goto :goto_0

    .line 778
    :cond_5
    if-nez p0, :cond_6

    move-object p0, v3

    .line 779
    :cond_6
    if-nez v1, :cond_7

    move-object v1, v3

    .line 780
    :cond_7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getNetworkLinkType()I
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 1016
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->ensureConnectivityManager()V

    .line 1017
    sget-object v0, Lorg/mozilla/gecko/GeckoAppShell;->sConnectivityManager:Landroid/net/ConnectivityManager;

    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v0

    .line 1018
    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 1019
    return v1

    .line 1022
    :cond_0
    invoke-virtual {v0}, Landroid/net/NetworkInfo;->getType()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    .line 1032
    const-string v0, "GeckoAppShell"

    const-string v2, "Ignoring the current network type."

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1033
    return v1

    .line 1024
    :sswitch_0
    const/4 v0, 0x1

    return v0

    .line 1028
    :sswitch_1
    const/4 v0, 0x4

    return v0

    .line 1026
    :sswitch_2
    const/4 v0, 0x3

    return v0

    .line 1030
    :sswitch_3
    const/16 v0, 0x9

    return v0

    nop

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_3
        0x1 -> :sswitch_2
        0x6 -> :sswitch_1
        0x9 -> :sswitch_0
    .end sparse-switch
.end method

.method private static getPointerCapabilities(Landroid/view/InputDevice;)I
    .locals 5

    .line 1336
    nop

    .line 1337
    invoke-virtual {p0}, Landroid/view/InputDevice;->getSources()I

    move-result p0

    .line 1344
    const/16 v0, 0x2002

    invoke-static {p0, v0}, Lorg/mozilla/gecko/GeckoAppShell;->hasInputDeviceSource(II)Z

    move-result v1

    const v2, 0x1000010

    const v3, 0x10004

    const v4, 0x100008

    if-nez v1, :cond_3

    .line 1345
    const/16 v1, 0x4002

    invoke-static {p0, v1}, Lorg/mozilla/gecko/GeckoAppShell;->hasInputDeviceSource(II)Z

    move-result v1

    if-nez v1, :cond_3

    .line 1346
    invoke-static {p0, v4}, Lorg/mozilla/gecko/GeckoAppShell;->hasInputDeviceSource(II)Z

    move-result v1

    if-nez v1, :cond_3

    .line 1347
    invoke-static {p0, v3}, Lorg/mozilla/gecko/GeckoAppShell;->hasInputDeviceSource(II)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 1349
    :cond_0
    const/16 v1, 0x1002

    invoke-static {p0, v1}, Lorg/mozilla/gecko/GeckoAppShell;->hasInputDeviceSource(II)Z

    move-result v1

    if-nez v1, :cond_2

    .line 1350
    invoke-static {p0, v2}, Lorg/mozilla/gecko/GeckoAppShell;->hasInputDeviceSource(II)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    goto :goto_2

    .line 1351
    :cond_2
    :goto_0
    const/4 v1, 0x1

    goto :goto_2

    .line 1348
    :cond_3
    :goto_1
    const/4 v1, 0x2

    .line 1354
    :goto_2
    invoke-static {p0, v0}, Lorg/mozilla/gecko/GeckoAppShell;->hasInputDeviceSource(II)Z

    move-result v0

    if-nez v0, :cond_4

    .line 1355
    invoke-static {p0, v4}, Lorg/mozilla/gecko/GeckoAppShell;->hasInputDeviceSource(II)Z

    move-result v0

    if-nez v0, :cond_4

    .line 1356
    invoke-static {p0, v3}, Lorg/mozilla/gecko/GeckoAppShell;->hasInputDeviceSource(II)Z

    move-result v0

    if-nez v0, :cond_4

    .line 1357
    invoke-static {p0, v2}, Lorg/mozilla/gecko/GeckoAppShell;->hasInputDeviceSource(II)Z

    move-result p0

    if-eqz p0, :cond_5

    .line 1358
    :cond_4
    or-int/lit8 v1, v1, 0x4

    .line 1361
    :cond_5
    return v1
.end method

.method static getPointingDeviceKinds()I
    .locals 6

    .line 1416
    nop

    .line 1418
    invoke-static {}, Landroid/view/InputDevice;->getDeviceIds()[I

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v2, v1, :cond_2

    aget v4, v0, v2

    .line 1419
    invoke-static {v4}, Landroid/view/InputDevice;->getDevice(I)Landroid/view/InputDevice;

    move-result-object v4

    .line 1420
    if-eqz v4, :cond_1

    invoke-static {v4}, Lorg/mozilla/gecko/util/InputDeviceUtils;->isPointerTypeDevice(Landroid/view/InputDevice;)Z

    move-result v5

    if-nez v5, :cond_0

    .line 1421
    goto :goto_1

    .line 1424
    :cond_0
    invoke-static {v4}, Lorg/mozilla/gecko/GeckoAppShell;->getPointingDeviceKinds(Landroid/view/InputDevice;)I

    move-result v4

    or-int/2addr v3, v4

    .line 1418
    :cond_1
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1427
    :cond_2
    return v3
.end method

.method private static getPointingDeviceKinds(Landroid/view/InputDevice;)I
    .locals 2

    .line 1389
    nop

    .line 1390
    invoke-virtual {p0}, Landroid/view/InputDevice;->getSources()I

    move-result p0

    .line 1398
    const/16 v0, 0x2002

    invoke-static {p0, v0}, Lorg/mozilla/gecko/GeckoAppShell;->hasInputDeviceSource(II)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1399
    const/4 v0, 0x1

    goto :goto_0

    .line 1398
    :cond_0
    const/4 v0, 0x0

    .line 1401
    :goto_0
    const/16 v1, 0x1002

    invoke-static {p0, v1}, Lorg/mozilla/gecko/GeckoAppShell;->hasInputDeviceSource(II)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1402
    or-int/lit8 v0, v0, 0x2

    .line 1404
    :cond_1
    const/16 v1, 0x4002

    invoke-static {p0, v1}, Lorg/mozilla/gecko/GeckoAppShell;->hasInputDeviceSource(II)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1405
    or-int/lit8 v0, v0, 0x4

    .line 1407
    :cond_2
    const v1, 0xc002

    invoke-static {p0, v1}, Lorg/mozilla/gecko/GeckoAppShell;->hasInputDeviceSource(II)Z

    move-result p0

    if-eqz p0, :cond_3

    .line 1408
    or-int/lit8 v0, v0, 0x4

    .line 1411
    :cond_3
    return v0
.end method

.method private static getProxyForURI(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 1288
    new-instance p0, Lorg/mozilla/gecko/util/ProxySelector;

    invoke-direct {p0}, Lorg/mozilla/gecko/util/ProxySelector;-><init>()V

    .line 1290
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/gecko/util/ProxySelector;->select(Ljava/lang/String;Ljava/lang/String;)Ljava/net/Proxy;

    move-result-object p0

    .line 1291
    sget-object p1, Ljava/net/Proxy;->NO_PROXY:Ljava/net/Proxy;

    invoke-virtual {p1, p0}, Ljava/net/Proxy;->equals(Ljava/lang/Object;)Z

    move-result p1

    const-string p2, "DIRECT"

    if-eqz p1, :cond_0

    .line 1292
    return-object p2

    .line 1295
    :cond_0
    invoke-virtual {p0}, Ljava/net/Proxy;->address()Ljava/net/SocketAddress;

    move-result-object p1

    check-cast p1, Ljava/net/InetSocketAddress;

    .line 1296
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/net/InetSocketAddress;->getHostString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, ":"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p1}, Ljava/net/InetSocketAddress;->getPort()I

    move-result p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1298
    sget-object p3, Lorg/mozilla/gecko/GeckoAppShell$4;->$SwitchMap$java$net$Proxy$Type:[I

    invoke-virtual {p0}, Ljava/net/Proxy;->type()Ljava/net/Proxy$Type;

    move-result-object p0

    invoke-virtual {p0}, Ljava/net/Proxy$Type;->ordinal()I

    move-result p0

    aget p0, p3, p0

    packed-switch p0, :pswitch_data_0

    .line 1305
    return-object p2

    .line 1302
    :pswitch_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "SOCKS "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1300
    :pswitch_1
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "PROXY "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method static getRotation()I
    .locals 2

    .line 1262
    sget-object v0, Lorg/mozilla/gecko/GeckoAppShell;->sScreenCompat:Lorg/mozilla/gecko/GeckoAppShell$ScreenCompat;

    sget v1, Lorg/mozilla/gecko/GeckoAppShell;->sDisplayId:I

    invoke-interface {v0, v1}, Lorg/mozilla/gecko/GeckoAppShell$ScreenCompat;->getRotation(I)I

    move-result v0

    return v0
.end method

.method private static getScreenAngle()I
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 1267
    invoke-static {}, Lorg/mozilla/gecko/GeckoScreenOrientation;->getInstance()Lorg/mozilla/gecko/GeckoScreenOrientation;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/gecko/GeckoScreenOrientation;->getAngle()S

    move-result v0

    return v0
.end method

.method public static declared-synchronized getScreenDepth()I
    .locals 5
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    const-class v0, Lorg/mozilla/gecko/GeckoAppShell;

    monitor-enter v0

    .line 901
    :try_start_0
    sget v1, Lorg/mozilla/gecko/GeckoAppShell;->sScreenDepth:I

    if-nez v1, :cond_1

    .line 902
    const/16 v1, 0x18

    sput v1, Lorg/mozilla/gecko/GeckoAppShell;->sScreenDepth:I

    .line 903
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    .line 904
    new-instance v2, Landroid/graphics/PixelFormat;

    invoke-direct {v2}, Landroid/graphics/PixelFormat;-><init>()V

    .line 905
    sget-object v3, Lorg/mozilla/gecko/GeckoAppShell;->sScreenCompat:Lorg/mozilla/gecko/GeckoAppShell$ScreenCompat;

    sget v4, Lorg/mozilla/gecko/GeckoAppShell;->sDisplayId:I

    invoke-interface {v3, v4}, Lorg/mozilla/gecko/GeckoAppShell$ScreenCompat;->getDisplay(I)Landroid/view/Display;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/Display;->getPixelFormat()I

    move-result v3

    invoke-static {v3, v2}, Landroid/graphics/PixelFormat;->getPixelFormatInfo(ILandroid/graphics/PixelFormat;)V

    .line 906
    iget v3, v2, Landroid/graphics/PixelFormat;->bitsPerPixel:I

    if-lt v3, v1, :cond_1

    .line 907
    sget-boolean v3, Lorg/mozilla/gecko/GeckoAppShell;->sUseMaxScreenDepth:Z

    if-eqz v3, :cond_0

    iget v1, v2, Landroid/graphics/PixelFormat;->bitsPerPixel:I

    :cond_0
    sput v1, Lorg/mozilla/gecko/GeckoAppShell;->sScreenDepth:I

    .line 911
    :cond_1
    sget v1, Lorg/mozilla/gecko/GeckoAppShell;->sScreenDepth:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return v1

    .line 900
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method private static getScreenOrientation()S
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 1258
    invoke-static {}, Lorg/mozilla/gecko/GeckoScreenOrientation;->getInstance()Lorg/mozilla/gecko/GeckoScreenOrientation;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/gecko/GeckoScreenOrientation;->getScreenOrientation()Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    move-result-object v0

    iget-short v0, v0, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->value:S

    return v0
.end method

.method private static declared-synchronized getScreenRefreshRate()F
    .locals 4
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    const-class v0, Lorg/mozilla/gecko/GeckoAppShell;

    monitor-enter v0

    .line 916
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sScreenRefreshRate:Ljava/lang/Float;

    if-eqz v1, :cond_0

    .line 917
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sScreenRefreshRate:Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return v1

    .line 920
    :cond_0
    :try_start_1
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sScreenCompat:Lorg/mozilla/gecko/GeckoAppShell$ScreenCompat;

    sget v2, Lorg/mozilla/gecko/GeckoAppShell;->sDisplayId:I

    invoke-interface {v1, v2}, Lorg/mozilla/gecko/GeckoAppShell$ScreenCompat;->getDisplay(I)Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Display;->getRefreshRate()F

    move-result v1

    .line 923
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1e

    if-ge v2, v3, :cond_1

    .line 925
    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    sput-object v2, Lorg/mozilla/gecko/GeckoAppShell;->sScreenRefreshRate:Ljava/lang/Float;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 927
    :cond_1
    monitor-exit v0

    return v1

    .line 915
    :catchall_0
    move-exception v1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method private static declared-synchronized getScreenSize()Landroid/graphics/Rect;
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    const-class v0, Lorg/mozilla/gecko/GeckoAppShell;

    monitor-enter v0

    .line 1636
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sScreenSizeOverride:Landroid/graphics/Rect;

    if-eqz v1, :cond_0

    .line 1637
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sScreenSizeOverride:Landroid/graphics/Rect;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    .line 1640
    :cond_0
    :try_start_1
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getScreenSizeIgnoreOverride()Landroid/graphics/Rect;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return-object v1

    .line 1635
    :catchall_0
    move-exception v1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method static getScreenSizeIgnoreOverride()Landroid/graphics/Rect;
    .locals 2

    .line 1631
    sget-object v0, Lorg/mozilla/gecko/GeckoAppShell;->sScreenCompat:Lorg/mozilla/gecko/GeckoAppShell$ScreenCompat;

    sget v1, Lorg/mozilla/gecko/GeckoAppShell;->sDisplayId:I

    invoke-interface {v0, v1}, Lorg/mozilla/gecko/GeckoAppShell$ScreenCompat;->getScreenSize(I)Landroid/graphics/Rect;

    move-result-object v0

    return-object v0
.end method

.method private static getShowPasswordSetting()Z
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 1191
    const/4 v0, 0x1

    :try_start_0
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string/jumbo v2, "show_password"

    .line 1190
    invoke-static {v1, v2, v0}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1192
    if-lez v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0

    .line 1193
    :catch_0
    move-exception v1

    .line 1194
    return v0
.end method

.method private static getSystemColors()[I
    .locals 6
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 1057
    const/16 v0, 0xc

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    .line 1072
    new-array v0, v0, [I

    .line 1074
    new-instance v2, Landroid/view/ContextThemeWrapper;

    .line 1075
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    const v4, 0x103003e

    invoke-direct {v2, v3, v4}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    .line 1077
    invoke-virtual {v2, v1}, Landroid/view/ContextThemeWrapper;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object v1

    .line 1079
    if-eqz v1, :cond_1

    .line 1080
    const/4 v2, 0x0

    move v3, v2

    :goto_0
    invoke-virtual {v1}, Landroid/content/res/TypedArray;->getIndexCount()I

    move-result v4

    if-ge v3, v4, :cond_0

    .line 1081
    invoke-virtual {v1, v3}, Landroid/content/res/TypedArray;->getIndex(I)I

    move-result v4

    .line 1082
    invoke-virtual {v1, v4, v2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v5

    .line 1083
    aput v5, v0, v4

    .line 1080
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1085
    :cond_0
    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    .line 1088
    :cond_1
    return-object v0

    :array_0
    .array-data 4
        0x1010036
        0x1010039
        0x1010038
        0x101003a
        0x1010212
        0x1010213
        0x1010099
        0x1010030
        0x1010031
        0x1010060
        0x1010061
        0x1010435
    .end array-data
.end method

.method private static getTotalRam(Landroid/content/Context;)I
    .locals 4

    .line 868
    sget v0, Lorg/mozilla/gecko/GeckoAppShell;->sTotalRam:I

    if-nez v0, :cond_0

    .line 869
    new-instance v0, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v0}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    .line 870
    nop

    .line 871
    const-string v1, "activity"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/ActivityManager;

    .line 872
    invoke-virtual {p0, v0}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    .line 873
    iget-wide v0, v0, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    const-wide/32 v2, 0x100000

    div-long/2addr v0, v2

    long-to-int p0, v0

    sput p0, Lorg/mozilla/gecko/GeckoAppShell;->sTotalRam:I

    .line 874
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "System memory: "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget v0, Lorg/mozilla/gecko/GeckoAppShell;->sTotalRam:I

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "MB."

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "GeckoAppShell"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 877
    :cond_0
    sget p0, Lorg/mozilla/gecko/GeckoAppShell;->sTotalRam:I

    return p0
.end method

.method private static declared-synchronized handleUncaughtException(Ljava/lang/Throwable;)V
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        exceptionMode = "ignore"
    .end annotation

    const-class v0, Lorg/mozilla/gecko/GeckoAppShell;

    monitor-enter v0

    .line 288
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sCrashHandler:Lorg/mozilla/geckoview/CrashHandler;

    if-eqz v1, :cond_0

    .line 289
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sCrashHandler:Lorg/mozilla/geckoview/CrashHandler;

    const/4 v2, 0x0

    invoke-virtual {v1, v2, p0}, Lorg/mozilla/geckoview/CrashHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 291
    :cond_0
    monitor-exit v0

    return-void

    .line 287
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private static hasHDRScreen()Z
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 932
    sget-object v0, Lorg/mozilla/gecko/GeckoAppShell;->sScreenCompat:Lorg/mozilla/gecko/GeckoAppShell$ScreenCompat;

    sget v1, Lorg/mozilla/gecko/GeckoAppShell;->sDisplayId:I

    invoke-interface {v0, v1}, Lorg/mozilla/gecko/GeckoAppShell$ScreenCompat;->getDisplay(I)Landroid/view/Display;

    move-result-object v0

    .line 933
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/Display;->isHdr()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static hasInputDeviceSource(II)Z
    .locals 0

    .line 1431
    and-int/2addr p0, p1

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static declared-synchronized isDeviceRamThresholdOkay()Z
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    const-class v0, Lorg/mozilla/gecko/GeckoAppShell;

    monitor-enter v0

    .line 882
    :try_start_0
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 883
    invoke-static {v1}, Lorg/mozilla/gecko/GeckoAppShell;->getTotalRam(Landroid/content/Context;)I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 v2, 0x400

    if-le v1, v2, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    monitor-exit v0

    return v1

    .line 881
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public static native isGpuProcessEnabled()Z
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method private static isHighMemoryDevice(Landroid/content/Context;)Z
    .locals 1

    .line 887
    invoke-static {p0}, Lorg/mozilla/gecko/GeckoAppShell;->getTotalRam(Landroid/content/Context;)I

    move-result p0

    const/16 v0, 0x300

    if-le p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static native isInteractiveWidgetDefaultResizesVisual()Z
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method public static isIsolatedProcess()Z
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1805
    invoke-static {}, Landroid/os/Process;->isIsolated()Z

    move-result v0

    return v0
.end method

.method private static isNetworkLinkKnown()Z
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 1005
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->ensureConnectivityManager()V

    .line 1007
    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sConnectivityManager:Landroid/net/ConnectivityManager;

    invoke-virtual {v1}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v1, :cond_0

    return v0

    .line 1010
    :cond_0
    nop

    .line 1011
    const/4 v0, 0x1

    return v0

    .line 1008
    :catch_0
    move-exception v1

    .line 1009
    return v0
.end method

.method private static isNetworkLinkUp()Z
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 993
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->ensureConnectivityManager()V

    .line 995
    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sConnectivityManager:Landroid/net/ConnectivityManager;

    invoke-virtual {v1}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v1

    .line 996
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v1, :cond_0

    goto :goto_0

    .line 999
    :cond_0
    nop

    .line 1000
    const/4 v0, 0x1

    return v0

    .line 996
    :cond_1
    :goto_0
    return v0

    .line 997
    :catch_0
    move-exception v1

    .line 998
    return v0
.end method

.method public static native isParentProcess()Z
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method public static isTablet()Z
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 1232
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/gecko/util/HardwareUtils;->isTablet(Landroid/content/Context;)Z

    move-result v0

    return v0
.end method

.method static synthetic lambda$enableNetworkNotifications$0()V
    .locals 1

    .line 1242
    invoke-static {}, Lorg/mozilla/gecko/GeckoNetworkManager;->getInstance()Lorg/mozilla/gecko/GeckoNetworkManager;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/gecko/GeckoNetworkManager;->enableNotifications()V

    return-void
.end method

.method public static native logGpuProcessLaunchFailure(Ljava/lang/String;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method public static maybeInitScreen()V
    .locals 2

    .line 1616
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-ge v0, v1, :cond_0

    .line 1617
    return-void

    .line 1620
    :cond_0
    new-instance v0, Lorg/mozilla/gecko/GeckoAppShell$2;

    invoke-direct {v0}, Lorg/mozilla/gecko/GeckoAppShell$2;-><init>()V

    invoke-static {v0}, Lorg/mozilla/gecko/util/ThreadUtils;->postToBackgroundThread(Ljava/lang/Runnable;)V

    .line 1628
    return-void
.end method

.method private static moveTaskToBack()V
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 751
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 752
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.MAIN"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 753
    const-string v2, "android.intent.category.HOME"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 754
    const/high16 v2, 0x10000000

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 755
    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 756
    return-void
.end method

.method public static native nativeAppendAppNotesToCrashReport(Ljava/lang/String;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
        stubName = "AppendAppNotesToCrashReport"
    .end annotation
.end method

.method private static native nativeNotifyObservers(Ljava/lang/String;Ljava/lang/String;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
        stubName = "NotifyObservers"
    .end annotation
.end method

.method private static native notifyAlertListener(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method public static notifyObservers(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 258
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->RUNNING:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {p0, p1, v0}, Lorg/mozilla/gecko/GeckoAppShell;->notifyObservers(Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/gecko/GeckoThread$State;)V

    .line 259
    return-void
.end method

.method public static notifyObservers(Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/gecko/GeckoThread$State;)V
    .locals 2

    .line 263
    invoke-static {p2}, Lorg/mozilla/gecko/GeckoThread;->isStateAtLeast(Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 264
    invoke-static {p0, p1}, Lorg/mozilla/gecko/GeckoAppShell;->nativeNotifyObservers(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 266
    :cond_0
    const-class v0, Ljava/lang/String;

    const-class v1, Ljava/lang/String;

    filled-new-array {v0, p0, v1, p1}, [Ljava/lang/Object;

    move-result-object p0

    const-class p1, Lorg/mozilla/gecko/GeckoAppShell;

    const-string v0, "nativeNotifyObservers"

    invoke-static {p2, p1, v0, p0}, Lorg/mozilla/gecko/GeckoThread;->queueNativeCallUntil(Lorg/mozilla/gecko/GeckoThread$State;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 275
    :goto_0
    return-void
.end method

.method private static notifyWakeLockChanged(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 1273
    const-string/jumbo v0, "unlocked"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1274
    const/4 p1, 0x0

    goto :goto_0

    .line 1275
    :cond_0
    const-string v0, "locked-foreground"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1276
    const/4 p1, 0x1

    goto :goto_0

    .line 1277
    :cond_1
    const-string v0, "locked-background"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 1278
    const/4 p1, 0x2

    .line 1282
    :goto_0
    invoke-static {p0, p1}, Lorg/mozilla/gecko/GeckoAppShell;->setWakeLockState(Ljava/lang/String;I)V

    .line 1283
    return-void

    .line 1280
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0
.end method

.method static onDisplayRemoved(I)V
    .locals 1

    .line 1644
    sget-object v0, Lorg/mozilla/gecko/GeckoAppShell;->sScreenCompat:Lorg/mozilla/gecko/GeckoAppShell$ScreenCompat;

    invoke-interface {v0, p0}, Lorg/mozilla/gecko/GeckoAppShell$ScreenCompat;->onDisplayRemoved(I)V

    .line 1645
    return-void
.end method

.method static native onLocationChanged(DDDFFFF)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "any"
        dispatchTo = "gecko"
    .end annotation
.end method

.method public static onNotificationClick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 811
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->isRunning()Z

    move-result v0

    const-string v1, "alertclickcallback"

    if-eqz v0, :cond_0

    .line 812
    invoke-static {p0, v1, p1, p2}, Lorg/mozilla/gecko/GeckoAppShell;->notifyAlertListener(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 814
    :cond_0
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    const-class v2, Ljava/lang/String;

    filled-new-array {p0, v1, v2, p1, p2}, [Ljava/lang/Object;

    move-result-object p0

    const-class p1, Lorg/mozilla/gecko/GeckoAppShell;

    const-string p2, "notifyAlertListener"

    invoke-static {v0, p1, p2, p0}, Lorg/mozilla/gecko/GeckoThread;->queueNativeCallUntil(Lorg/mozilla/gecko/GeckoThread$State;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 824
    :goto_0
    return-void
.end method

.method public static onNotificationClose(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 800
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 801
    const-string v0, "alertfinished"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1, p1}, Lorg/mozilla/gecko/GeckoAppShell;->notifyAlertListener(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 803
    :cond_0
    return-void
.end method

.method public static onNotificationShow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 790
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 791
    const-string v0, "alertshow"

    invoke-static {p0, v0, p1, p2}, Lorg/mozilla/gecko/GeckoAppShell;->notifyAlertListener(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 793
    :cond_0
    return-void
.end method

.method static native onSensorChanged(IFFFFJ)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "ui"
        dispatchTo = "gecko"
    .end annotation
.end method

.method public static native onSystemLocaleChanged()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method public static native onTimezoneChanged()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method public static pauseLocation()V
    .locals 1

    .line 394
    const/4 v0, 0x1

    sput-boolean v0, Lorg/mozilla/gecko/GeckoAppShell;->locationPaused:Z

    .line 395
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->updateLocationListeners()Z

    .line 396
    return-void
.end method

.method static native reportJavaCrash(Ljava/lang/Throwable;Ljava/lang/String;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method public static resumeLocation()V
    .locals 1

    .line 399
    const/4 v0, 0x0

    sput-boolean v0, Lorg/mozilla/gecko/GeckoAppShell;->locationPaused:Z

    .line 400
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->updateLocationListeners()Z

    .line 401
    return-void
.end method

.method public static setApplicationContext(Landroid/content/Context;)V
    .locals 0

    .line 1207
    sput-object p0, Lorg/mozilla/gecko/GeckoAppShell;->sApplicationContext:Landroid/content/Context;

    .line 1208
    return-void
.end method

.method public static setCommunicationAudioModeOn(Z)V
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "any"
    .end annotation

    .line 1714
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "audio"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    .line 1715
    if-nez v0, :cond_0

    .line 1716
    return-void

    .line 1720
    :cond_0
    const-string v1, "GeckoAppShell"

    if-eqz p0, :cond_1

    .line 1721
    :try_start_0
    const-string p0, "Setting communication mode ON"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1724
    invoke-virtual {v0}, Landroid/media/AudioManager;->startBluetoothSco()V

    .line 1725
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Landroid/media/AudioManager;->setBluetoothScoOn(Z)V

    goto :goto_0

    .line 1727
    :cond_1
    const-string p0, "Setting communication mode OFF"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1728
    invoke-virtual {v0}, Landroid/media/AudioManager;->stopBluetoothSco()V

    .line 1729
    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Landroid/media/AudioManager;->setBluetoothScoOn(Z)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1733
    :goto_0
    goto :goto_2

    .line 1731
    :catch_0
    move-exception p0

    goto :goto_1

    :catch_1
    move-exception p0

    .line 1732
    :goto_1
    const-string v0, "could not set communication mode"

    invoke-static {v1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1734
    :goto_2
    return-void
.end method

.method public static declared-synchronized setCrashHandlerService(Ljava/lang/Class;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Landroid/app/Service;",
            ">;)V"
        }
    .end annotation

    const-class v0, Lorg/mozilla/gecko/GeckoAppShell;

    monitor-enter v0

    .line 165
    :try_start_0
    sput-object p0, Lorg/mozilla/gecko/GeckoAppShell;->sCrashHandlerService:Ljava/lang/Class;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 166
    monitor-exit v0

    return-void

    .line 164
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized setDisplayDensityOverride(Ljava/lang/Float;)V
    .locals 2

    const-class v0, Lorg/mozilla/gecko/GeckoAppShell;

    monitor-enter v0

    .line 846
    if-nez p0, :cond_0

    .line 847
    monitor-exit v0

    return-void

    .line 849
    :cond_0
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sDensityOverride:Ljava/lang/Float;

    if-eqz v1, :cond_1

    .line 850
    const-string p0, "GeckoAppShell"

    const-string v1, "Tried to override screen density after it\'s already been set"

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 851
    monitor-exit v0

    return-void

    .line 853
    :cond_1
    :try_start_1
    sput-object p0, Lorg/mozilla/gecko/GeckoAppShell;->sDensityOverride:Ljava/lang/Float;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 854
    monitor-exit v0

    return-void

    .line 845
    :catchall_0
    move-exception p0

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method

.method public static declared-synchronized setDisplayDpiOverride(Ljava/lang/Integer;)V
    .locals 2

    const-class v0, Lorg/mozilla/gecko/GeckoAppShell;

    monitor-enter v0

    .line 827
    if-nez p0, :cond_0

    .line 828
    monitor-exit v0

    return-void

    .line 830
    :cond_0
    :try_start_0
    sget v1, Lorg/mozilla/gecko/GeckoAppShell;->sDensityDpiOverride:I

    if-eqz v1, :cond_1

    .line 831
    const-string p0, "GeckoAppShell"

    const-string v1, "Tried to override screen DPI after it\'s already been set"

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 832
    monitor-exit v0

    return-void

    .line 834
    :cond_1
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    sput p0, Lorg/mozilla/gecko/GeckoAppShell;->sDensityDpiOverride:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 835
    monitor-exit v0

    return-void

    .line 826
    :catchall_0
    move-exception p0

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method

.method public static setDisplayId(I)V
    .locals 1

    .line 1657
    sget v0, Lorg/mozilla/gecko/GeckoAppShell;->sDisplayId:I

    if-eq v0, p0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 1658
    :goto_0
    sput p0, Lorg/mozilla/gecko/GeckoAppShell;->sDisplayId:I

    .line 1660
    if-eqz v0, :cond_2

    .line 1661
    invoke-static {}, Lorg/mozilla/gecko/GeckoScreenOrientation;->getInstance()Lorg/mozilla/gecko/GeckoScreenOrientation;

    move-result-object p0

    invoke-virtual {p0}, Lorg/mozilla/gecko/GeckoScreenOrientation;->update()Z

    move-result p0

    if-eqz p0, :cond_1

    .line 1663
    return-void

    .line 1665
    :cond_1
    invoke-static {}, Lorg/mozilla/gecko/ScreenManagerHelper;->refreshScreenInfo()V

    .line 1667
    :cond_2
    return-void
.end method

.method public static setIs24HourFormat(Ljava/lang/Boolean;)V
    .locals 0

    .line 1748
    sput-object p0, Lorg/mozilla/gecko/GeckoAppShell;->sIs24HourFormat:Ljava/lang/Boolean;

    .line 1749
    return-void
.end method

.method public static declared-synchronized setScreenSizeOverride(Landroid/graphics/Rect;)V
    .locals 1

    const-class v0, Lorg/mozilla/gecko/GeckoAppShell;

    monitor-enter v0

    .line 1435
    :try_start_0
    sput-object p0, Lorg/mozilla/gecko/GeckoAppShell;->sScreenSizeOverride:Landroid/graphics/Rect;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1436
    monitor-exit v0

    return-void

    .line 1434
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private static setWakeLockState(Ljava/lang/String;I)V
    .locals 4

    .line 571
    sget-object v0, Lorg/mozilla/gecko/GeckoAppShell;->sWakeLocks:Landroidx/collection/SimpleArrayMap;

    const/4 v1, 0x2

    if-nez v0, :cond_0

    .line 572
    new-instance v0, Landroidx/collection/SimpleArrayMap;

    invoke-direct {v0, v1}, Landroidx/collection/SimpleArrayMap;-><init>(I)V

    sput-object v0, Lorg/mozilla/gecko/GeckoAppShell;->sWakeLocks:Landroidx/collection/SimpleArrayMap;

    .line 575
    :cond_0
    sget-object v0, Lorg/mozilla/gecko/GeckoAppShell;->sWakeLocks:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0, p0}, Landroidx/collection/SimpleArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager$WakeLock;

    .line 578
    const-string v2, "audio-playing"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    if-ne p1, v1, :cond_1

    .line 579
    return-void

    .line 582
    :cond_1
    const/4 v1, 0x1

    if-ne p1, v1, :cond_6

    if-nez v0, :cond_6

    .line 584
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "power"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/PowerManager;

    .line 586
    const-string v0, "cpu"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_1

    .line 588
    :cond_2
    const-string v0, "screen"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    const-string/jumbo v0, "video-playing"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_0

    .line 595
    :cond_3
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Unsupported wake-lock: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "GeckoAppShell"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 596
    return-void

    .line 591
    :cond_4
    :goto_0
    nop

    .line 592
    const v0, 0x2000000a

    invoke-virtual {p1, v0, p0}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object p1

    goto :goto_2

    .line 587
    :cond_5
    :goto_1
    invoke-virtual {p1, v1, p0}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object p1

    .line 599
    :goto_2
    invoke-virtual {p1}, Landroid/os/PowerManager$WakeLock;->acquire()V

    .line 600
    sget-object v0, Lorg/mozilla/gecko/GeckoAppShell;->sWakeLocks:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0, p0, p1}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    .line 601
    :cond_6
    if-eq p1, v1, :cond_7

    if-eqz v0, :cond_7

    .line 602
    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V

    .line 603
    sget-object p1, Lorg/mozilla/gecko/GeckoAppShell;->sWakeLocks:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {p1, p0}, Landroidx/collection/SimpleArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4

    .line 601
    :cond_7
    :goto_3
    nop

    .line 605
    :goto_4
    return-void
.end method

.method private static declared-synchronized updateLocationListeners()Z
    .locals 12

    const-class v1, Lorg/mozilla/gecko/GeckoAppShell;

    monitor-enter v1

    .line 349
    :try_start_0
    sget-boolean v0, Lorg/mozilla/gecko/GeckoAppShell;->locationListeningRequested:Z

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_0

    sget-boolean v0, Lorg/mozilla/gecko/GeckoAppShell;->locationPaused:Z

    if-nez v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v3

    .line 350
    :goto_0
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lorg/mozilla/gecko/GeckoAppShell;->getLocationManager(Landroid/content/Context;)Landroid/location/LocationManager;

    move-result-object v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 351
    if-nez v5, :cond_1

    .line 352
    monitor-exit v1

    return v3

    .line 355
    :cond_1
    if-nez v0, :cond_3

    .line 356
    :try_start_1
    sget-boolean v0, Lorg/mozilla/gecko/GeckoAppShell;->locationListeningRequested:Z

    if-nez v0, :cond_2

    .line 358
    sget-object v0, Lorg/mozilla/gecko/GeckoAppShell;->sAndroidListeners:Lorg/mozilla/gecko/GeckoAppShell$AndroidListeners;

    invoke-virtual {v5, v0}, Landroid/location/LocationManager;->removeUpdates(Landroid/location/LocationListener;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 360
    :cond_2
    monitor-exit v1

    return v2

    .line 363
    :cond_3
    :try_start_2
    const-string v0, "gps"

    invoke-virtual {v5, v0}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    const-string v0, "network"

    .line 364
    invoke-virtual {v5, v0}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-nez v0, :cond_4

    .line 365
    monitor-exit v1

    return v3

    .line 368
    :cond_4
    :try_start_3
    invoke-static {v5}, Lorg/mozilla/gecko/GeckoAppShell;->getLastKnownLocation(Landroid/location/LocationManager;)Landroid/location/Location;

    move-result-object v0

    .line 369
    if-eqz v0, :cond_5

    .line 370
    sget-object v4, Lorg/mozilla/gecko/GeckoAppShell;->sAndroidListeners:Lorg/mozilla/gecko/GeckoAppShell$AndroidListeners;

    invoke-virtual {v4, v0}, Lorg/mozilla/gecko/GeckoAppShell$AndroidListeners;->onLocationChanged(Landroid/location/Location;)V

    .line 373
    :cond_5
    new-instance v0, Landroid/location/Criteria;

    invoke-direct {v0}, Landroid/location/Criteria;-><init>()V

    .line 374
    invoke-virtual {v0, v3}, Landroid/location/Criteria;->setSpeedRequired(Z)V

    .line 375
    invoke-virtual {v0, v3}, Landroid/location/Criteria;->setBearingRequired(Z)V

    .line 376
    invoke-virtual {v0, v3}, Landroid/location/Criteria;->setAltitudeRequired(Z)V

    .line 377
    sget-boolean v4, Lorg/mozilla/gecko/GeckoAppShell;->locationHighAccuracyEnabled:Z

    if-eqz v4, :cond_6

    .line 378
    invoke-virtual {v0, v2}, Landroid/location/Criteria;->setAccuracy(I)V

    goto :goto_1

    .line 380
    :cond_6
    const/4 v4, 0x2

    invoke-virtual {v0, v4}, Landroid/location/Criteria;->setAccuracy(I)V

    .line 383
    :goto_1
    invoke-virtual {v5, v0, v2}, Landroid/location/LocationManager;->getBestProvider(Landroid/location/Criteria;Z)Ljava/lang/String;

    move-result-object v6
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 384
    if-nez v6, :cond_7

    .line 385
    monitor-exit v1

    return v3

    .line 388
    :cond_7
    :try_start_4
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v11

    .line 389
    sget-object v10, Lorg/mozilla/gecko/GeckoAppShell;->sAndroidListeners:Lorg/mozilla/gecko/GeckoAppShell$AndroidListeners;

    const-wide/16 v7, 0x64

    const/high16 v9, 0x3f000000    # 0.5f

    invoke-virtual/range {v5 .. v11}, Landroid/location/LocationManager;->requestLocationUpdates(Ljava/lang/String;JFLandroid/location/LocationListener;Landroid/os/Looper;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 390
    monitor-exit v1

    return v2

    .line 348
    :catchall_0
    move-exception v0

    :try_start_5
    monitor-exit v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    throw v0
.end method

.method public static declared-synchronized useMaxScreenDepth(Z)V
    .locals 1

    const-class v0, Lorg/mozilla/gecko/GeckoAppShell;

    monitor-enter v0

    .line 891
    :try_start_0
    sput-boolean p0, Lorg/mozilla/gecko/GeckoAppShell;->sUseMaxScreenDepth:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 892
    monitor-exit v0

    return-void

    .line 890
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private static vibrate(J)V
    .locals 4
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 943
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    const-wide/32 v2, 0xf4240

    mul-long/2addr v2, p0

    add-long/2addr v0, v2

    sput-wide v0, Lorg/mozilla/gecko/GeckoAppShell;->sVibrationEndTime:J

    .line 945
    :try_start_0
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->vibrator()Landroid/os/Vibrator;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Landroid/os/Vibrator;->vibrate(J)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 948
    goto :goto_0

    .line 946
    :catch_0
    move-exception p0

    .line 947
    const-string p0, "GeckoAppShell"

    const-string p1, "No VIBRATE permission"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 949
    :goto_0
    return-void
.end method

.method private static vibrate([JI)V
    .locals 7
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 956
    nop

    .line 957
    array-length v0, p0

    and-int/lit8 v0, v0, -0x2

    .line 958
    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_0

    .line 959
    aget-wide v4, p0, v3

    add-long/2addr v1, v4

    .line 958
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 962
    :cond_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    const-wide/32 v5, 0xf4240

    mul-long/2addr v1, v5

    add-long/2addr v3, v1

    sput-wide v3, Lorg/mozilla/gecko/GeckoAppShell;->sVibrationEndTime:J

    .line 964
    :try_start_0
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->vibrator()Landroid/os/Vibrator;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Landroid/os/Vibrator;->vibrate([JI)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 967
    goto :goto_1

    .line 965
    :catch_0
    move-exception p0

    .line 966
    const-string p0, "GeckoAppShell"

    const-string p1, "No VIBRATE permission"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 968
    :goto_1
    return-void
.end method

.method private static vibrator()Landroid/os/Vibrator;
    .locals 2

    .line 937
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string/jumbo v1, "vibrator"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Vibrator;

    return-object v0
.end method
